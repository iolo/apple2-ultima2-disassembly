"""Link approved Ultima II text and runtime, then stage a new single volume."""

import json
import re
import subprocess
import tempfile
from collections import Counter
from pathlib import Path

from disk import ROOT, digest

import assets

K = ROOT / "korean"
OUT = ROOT / "build/korean"
HDV = "ultima_ii_korean.hdv"
BASE = 0xA120
GAME = "ULTIMA.II.OBJ"
STD = "STD.SUBS.OBJ"
BIOS = "BIOS.SUBS"
STARS = "PLY/STARS.OBJ"


def check(ok, msg):
    if not ok:
        raise ValueError(msg)


def save(path, data):
    path.write_text(json.dumps(data, indent=2, ensure_ascii=False) + "\n")


def word(n):
    return n.to_bytes(2, "little")


def value(d, p):
    return int.from_bytes(d[p : p + 2], "little")


def glyph_addr(i):
    return (
        0xD400 if i < 384 else 0xB300 - 384 * 8 if i < 512 else 0x9500 - 512 * 8
    ) + i * 8


def font_data(chars, out):
    font = K / "font"
    meta = json.loads((font / "source.json").read_text())
    check(
        digest((font / "source.json").read_bytes())
        == "73032bf19040f31b871ac0e0d671b5decc309d64122af324a3621a9640f7daaf",
        "font pin",
    )
    for path, sha in meta["files"].items():
        check(digest((font / path).read_bytes()) == sha, path)
    glyphs = {}
    for block in (font / "GalmuriMono7.bdf").read_text().split("STARTCHAR ")[1:]:
        code = int(block.split("ENCODING ")[1].splitlines()[0])
        if not 0xAC00 <= code <= 0xD7A3 or chr(code) not in chars:
            continue
        ch = chr(code)
        w, h, x, y = map(int, block.split("BBX ")[1].splitlines()[0].split())
        bits = block.split("BITMAP\n")[1].split("ENDCHAR")[0].splitlines()
        check(len(bits) == h, ch)
        rows = bytearray(8)
        for j, line in enumerate(bits):
            for i in range(w):
                if int(line, 16) & (1 << (8 * ((w + 7) // 8) - 1 - i)):
                    row = 7 - y - h + j
                    check(0 <= row < 8 and 0 <= x + i < 7, "glyph bounds " + ch)
                    rows[row] |= 1 << (x + i)
        check(any(rows) and ch not in glyphs, ch)
        glyphs[ch] = bytes(rows)
    check(
        set(chars) == glyphs.keys(), "missing glyphs " + str(set(chars) - glyphs.keys())
    )
    packed = b"".join(glyphs[c] for c in chars)
    (out / "glyphs.bin").write_bytes(packed)
    save(
        out / "glyphs.json",
        [
            {
                "char": c,
                "id": i,
                "address": glyph_addr(i),
                "offset": 8 * i,
                "encoded": encode(c, chars).hex(),
                "rows": glyphs[c].hex(),
            }
            for i, c in enumerate(chars)
        ],
    )
    # PBM uses black for a set bit. One blank byte and line per cell.
    lines = ["P1", f"256 {9 * ((len(chars) + 31) // 32)}"]
    for j in range(0, len(chars), 32):
        for y in range(9):
            lines.append(
                " ".join(
                    str(
                        (glyphs[chars[i]][y] >> x) & 1
                        if i < len(chars) and y < 8
                        else 0
                    )
                    for i in range(j, j + 32)
                    for x in range(8)
                )
            )
    (out / "contact.pbm").write_text("\n".join(lines) + "\n")
    return packed, glyphs


def encode(text, chars):
    data = bytearray()
    for c in text:
        if c in "\x07\n\r" or " " <= c < "`":
            data.append(ord(c))
        else:
            i = chars.index(c)
            if i < 158:
                data.append(96 + i)
            else:
                page, low = divmod(i - 158, 256)
                data.extend([254 + page, low])
    return bytes(data)


def decode(data, chars):
    result = ""
    it = iter(data)
    for b in it:
        if b < 96:
            check(b >= 32 or b in (7, 10, 13), "control")
            result += chr(b)
        else:
            i = b - 96
            if b >= 254:
                v = next(it, None)
                check(v is not None, "truncated pair")
                i = 158 + 256 * (b - 254) + v
            check(i < len(chars), "glyph range")
            result += chars[i]
    return result


def record(data):
    n = len(data)
    check(0 < n < 512, n)
    return (bytes([n]) if n < 256 else bytes([0, n - 256])) + data


def link(out, redirects, size, form):
    check(0x1100 <= size < 0x1200, "font split")
    check(len(redirects) < 256, "redirect range")
    (out / "runtime.inc").write_text(
        f"FONT_SIZE={size}\nGLYPH_COUNT={size // 8}\nFORM_SIZE={form}\nREDIRECT_COUNT={len(redirects)}\nPUB=$5c30\nCLUE=$60a8\n"
    )
    offsets = []
    pool = bytearray()
    for rec in redirects:
        offsets.append(len(pool))
        pool += rec
    (out / "overflow.bin").write_bytes(pool)
    for name, sign in [("lo", "<"), ("hi", ">")]:
        (out / (name + ".inc")).write_text(
            "".join(f".byte {sign}(overflow+{i})\n" for i in offsets)
        )
    subprocess.run(
        [
            "ca65",
            "-I",
            out,
            "--bin-include-dir",
            out,
            "-l",
            "runtime.lst",
            "-o",
            "runtime.o",
            K / "runtime.s",
        ],
        cwd=out,
        check=True,
    )
    subprocess.run(
        [
            "ld65",
            "-C",
            ROOT / "src/module.cfg",
            "-Ln",
            "runtime.lbl",
            "-m",
            "runtime.map",
            "-o",
            "runtime.bin",
            "runtime.o",
        ],
        cwd=out,
        check=True,
    )
    labels = {
        key: int(addr, 16)
        for addr, key in re.findall(
            r"al ([0-9A-Fa-f]+) \.(\w+)", (out / "runtime.lbl").read_text()
        )
    }
    code = (out / "runtime.bin").read_bytes()
    check(
        labels["install"] == BASE
        and labels["overflow"] + len(pool) == BASE + len(code),
        "link",
    )
    save(out / "labels.json", labels)
    return code, labels, [labels["overflow"] + i for i in offsets]


def artwork(fs, rows, t, glyphs):
    for r in rows:
        if r["kind"] not in ("picture", "subtitle"):
            continue
        path = r["path"]
        x, y, w, h = r["refs"]
        original = fs[path]
        sparse = path == "II"
        if sparse:
            page = bytearray(8192)
            for line in assets.decode("title", original).splitlines()[:-1]:
                addr, values = line.split(" ", 1)
                for i, b in enumerate(bytes.fromhex(values)):
                    page[int(addr, 16) - 8192 + i] ^= b
        else:
            page = original
        text = t[r["id"]]
        pad = (w - len(text)) // 2
        for dy in range(h):
            p = assets.scan(y + dy) + x
            row = dy - (h - 8) // 2
            for dx in range(w):
                c = text[dx - pad] if 0 <= dx - pad < len(text) else " "
                bits = glyphs[c][row] if c != " " and 0 <= row < 8 else 0
                page[p + dx] = (page[p + dx] & 128) | bits
        if sparse:
            runs = bytearray()
            for m in re.finditer(b"[^\x00]+", page):
                runs += word(0x2000 + m.start()) + m[0] + b"\0"
            runs += b"\0\0"
            check(len(runs) <= len(original), "II stream")
            original[:] = runs.ljust(len(original), b"\0")


def area_data(fs, rows, t, chars, records, manifest):
    files = {}
    for path in sorted(p for p in fs if "/TLK." in p):
        prefix, number = path.split("/TLK.")
        tag = bytes([int(number[0]), int(number[1]), int(prefix == "SPACE")])
        page = bytearray(tag + bytes(5))
        for i in range(1, 6):
            key = path + "/" + str(i)
            if key in records:
                page[i + 2] = len(page)
                manifest[key]["address"] = 0x4F00 + len(page)
                page += records[key]
        check(len(page) <= 256, path)
        fs[path][:] = page.ljust(256, b"\0")
        signs = bytearray(tag)
        ap = prefix + "/M/AP." + number
        for r in rows:
            key = r["id"]
            if r["path"] != ap or key not in t:
                continue
            x, y = r["refs"]
            line = bytearray([0, y, x, len(r["en"])])
            count = sum(c != " " for c in r["en"])
            check(len(t[key]) <= count * 2, key)
            v = t[key].ljust(count * 2)
            for cell, c in zip(bytes.fromhex(r["raw"]), r["en"], strict=True):
                if c == " ":
                    line.append(0)
                    continue
                pair, v = v[:2], v[2:]
                line.append(((cell >> 2) * 2) | (128 if pair.strip() else 0))
                if pair.strip():
                    for ch in pair:
                        line += word(
                            0xAB00 + 8 * (128 + ord(ch))
                            if ch < "`"
                            else glyph_addr(chars.index(ch))
                        )
            line[0] = len(line)
            manifest[key] = {
                "address": 0x8700 + len(signs),
                "size": len(line),
                "text": t[key],
            }
            signs += line
        check(len(signs) < 512, ap)
        files[prefix + "/KO." + number] = (signs.ljust(512, b"\0"), 0x8700)
    return files


def compile_game(fs, rows, t, out):
    fs = {k: bytearray(v) for k, v in fs.items()}
    chars = "".join(
        c for c, n in Counter(c for v in t.values() for c in v if c > "~").most_common()
    )
    font, glyphs = font_data(chars, out)
    records = {}
    redirects = []
    manifest = {}
    for r in rows:
        k = r["id"]
        if k not in t or r["kind"] in ("picture", "subtitle", "sign"):
            continue
        data = encode(t[k], chars)
        check(decode(data, chars) == t[k], k)
        rec = record(data)
        records[k] = rec
        entry = manifest[k] = {
            "size": len(rec),
            "payload": data.hex(),
            "text": t[k],
            "resume": r["resume"],
        }
        if r["kind"] in ("print_inline", "print_form", "title_text"):
            size = len(r["raw"]) // 2
            check(2 <= size <= 255 or k == "CREATE/60B2", k)
            entry["caller"] = r["refs"][0]
            if len(rec) + 1 > size:
                if rec not in redirects:
                    redirects.append(rec)
                entry["redirect"] = redirects.index(rec)
    code, labels, addresses = link(
        out,
        redirects,
        len(font),
        len(bytes.fromhex(next(r["raw"] for r in rows if r["id"] == "CREATE/60B2"))),
    )
    extras = area_data(fs, rows, t, chars, records, manifest)
    extras.update({"KO": (code, BASE), "KO.FONT": (font, 0x2000)})
    for r in rows:
        k = r["id"]
        if k not in manifest or "caller" not in manifest[k]:
            continue
        entry = manifest[k]
        size = len(r["raw"]) // 2
        block = bytearray([size if size < 256 else 0])
        if "redirect" in entry:
            block.append(entry["redirect"])
            entry["address"] = addresses[entry["redirect"]]
            handler = "redirect"
        else:
            block += records[k]
            entry["address"] = entry["caller"] + 4
            handler = "inline_ko"
        p = r["offset"]
        fs[r["path"]][p - 2 : p + size] = word(labels[handler]) + block.ljust(
            size, b"\0"
        )
    # Repack split pointers and the two bounded 10-entry local answer tables.
    for kind, path, base, start, end, count in [
        ("item", STD, 0x4000, 0x150, 0x305, 57),
        ("pub", GAME, 0x5000, 0xC30, 0xD0E, 10),
        ("clue", GAME, 0x5000, 0x10A8, 0x1269, 10),
    ]:
        pool = bytearray()
        pointers = []
        for r in rows:
            if r["kind"] == kind:
                k = r["id"]
                address = (
                    base + start + len(pool) + (0 if kind == "item" else 2 * count)
                )
                manifest[k]["address"] = address
                pointers.append(address)
                pool += records[k]
        check(len(pointers) == count, kind)
        index = bytes(i & 255 for i in pointers) + bytes(i >> 8 for i in pointers)
        if kind == "item":
            fs[path][end : end + len(index)] = index
        else:
            pool = index + pool
        check(len(pool) <= end - start, (kind, len(pool)))
        fs[path][start:end] = pool.ljust(end - start, b"\0")

    def hook(path, addr, base, name):
        fs[path][addr - base : addr - base + 3] = b"\x4c" + word(labels[name])

    hook(STD, 0x4102, 0x4000, "item")
    for addr, name in [
        (0x5AE9, "talk"),
        (0x5AF4, "local"),
        (0x6730, "start_area"),
        (0x676F, "area"),
    ]:
        hook(GAME, addr, 0x5000, name)
    hook("UPDATE.OBJ", 0xAA93, 0xA900, "signs")
    hook(BIOS, 0x99AE, 0x9700, "glyph")
    for p in (0x475, 0x478):
        check(fs[BIOS][p] == 129, "LC setup")
        fs[BIOS][p] = 130
    fs[GAME][0x1422:0x1425] = b"\xea" * 3
    for i in range(1, 16):
        selector = 0x13 + i if i <= 9 else 0x1D + i - 9
        fs[BIOS][0x9E1 + i] = len(t[f"{STD}/item-{selector:02X}"]) + 4
    # Retry a missing/short runtime before transferring control. Keep init PC.
    boot = b"\x20\x06\xb7" + word(BASE) + b"KO\0"
    boot += bytes([0xB0, 256 - len(boot) - 2])
    for i, n in enumerate(word(len(code))):
        boot += bytes([0xAD, 0xF6 + i, 0xBA, 0xC9, n, 0xD0, 256 - len(boot) - 7])
    boot += b"\x20" + word(BASE)
    check(len(boot) <= 28, "intro")
    fs["MI.HELLO"][9:37] = boot.ljust(28, b"\xea")
    fs["SPACE/STARS.OBJ"][:] = fs[STARS]
    artwork(fs, rows, t, glyphs)
    save(out / "pool.json", manifest)
    return fs, extras, labels, manifest


def inventory(data, pin=False):
    """Walk ProDOS seedling, sapling and linked directory blocks."""
    check(len(data) == 819200 and data[1029:1031] == b"U2", "volume")
    owners = {0: "boot", 1: "boot", 6: "bitmap"}
    files = {}
    dirs = {}

    def claim(b, path):
        check(0 < b < 1600 and b not in owners, (path, b))
        owners[b] = path

    def directory(path, block):
        prev = 0
        live = 0
        chain = []
        start = block * 512 + 4
        expected = value(data, start + 33)
        while block:
            claim(block, path)
            chain.append(block)
            p = block * 512
            check(value(data, p) == prev, "directory backlink")
            for pos in range(p + 4, p + 512 - 38, 39):
                kind = data[pos] >> 4
                if not kind:
                    continue
                if pin:
                    data[pos + 24 : pos + 28] = bytes.fromhex("90350000")
                    if kind < 14:
                        data[pos + 33 : pos + 37] = bytes.fromhex("90350000")
                if pos == start:
                    check(kind == (14 if path else 15), "header")
                    continue
                live += 1
                name = path + data[pos + 1 : pos + 1 + (data[pos] & 15)].decode("ascii")
                key = value(data, pos + 17)
                blocks = value(data, pos + 19)
                if kind == 13:
                    directory(name + "/", key)
                    check(len(dirs[name + "/"]["blocks"]) == blocks, name)
                    continue
                size = int.from_bytes(data[pos + 21 : pos + 24], "little")
                count = (size + 511) // 512
                check(
                    kind in (1, 2) and blocks == count + kind - 1 and name not in files,
                    name,
                )
                chunks = [key]
                if kind == 2:
                    claim(key, name + " index")
                    chunks = [
                        data[key * 512 + i] + 256 * data[key * 512 + 256 + i]
                        for i in range(256)
                    ]
                    check(not any(chunks[count:]), name)
                    chunks = chunks[:count]
                for n in chunks:
                    claim(n, name)
                files[name] = {
                    "entry": pos,
                    "type": data[pos + 16],
                    "aux": value(data, pos + 31),
                    "eof": size,
                    "index": key if kind == 2 else None,
                    "blocks": chunks,
                }
            prev, block = block, value(data, p + 2)
        check(expected == live, (path, expected, live))
        dirs[path] = {
            "blocks": chain,
            "entries": live,
            "slots_left": 13 * len(chain) - 1 - live,
        }

    directory("", 2)
    for b in range(1600):
        check(
            bool(data[3072 + b // 8] & (128 >> (b % 8))) == (b not in owners),
            ("bitmap", b),
        )
    return {"files": files, "directories": dirs, "free_blocks": 1600 - len(owners)}


def contents(data, entry):
    return b"".join(data[b * 512 : (b + 1) * 512] for b in entry["blocks"])[
        : entry["eof"]
    ]


def write_fixed(data, entry, payload):
    check(len(payload) == entry["eof"], "fixed file length")
    for i, b in enumerate(entry["blocks"]):
        chunk = payload[i * 512 : i * 512 + 512]
        data[b * 512 : b * 512 + len(chunk)] = chunk


def package(original, fs, extras, out):
    import single

    changes = {}
    with tempfile.TemporaryDirectory() as tmp:
        folder = Path(tmp)
        single.package(folder)
        img = folder / "game.po"
        data = bytearray((folder / "ultima_ii_rewrite.hdv").read_bytes())
        before = inventory(data)
        check(before["files"].keys() == original.keys(), "input paths")
        for name, entry in before["files"].items():
            check(contents(data, entry) == original[name], name)
            if fs[name] != original[name]:
                write_fixed(data, entry, fs[name])
                changes[name] = {
                    "before": digest(original[name]),
                    "after": digest(fs[name]),
                    "ranges": [
                        m.span()
                        for m in re.finditer(
                            b"\x01+",
                            bytes(
                                a != b
                                for a, b in zip(original[name], fs[name], strict=True)
                            ),
                        )
                    ],
                }
        img.write_bytes(data)
        for name, (payload, addr) in extras.items():
            subprocess.run(
                ["a2kit", "put", "-d", img, "-f", name, "-t", "bin", "-a", str(addr)],
                input=payload,
                check=True,
                capture_output=True,
            )
            changes[name] = {"added": digest(payload)}
        data = bytearray(img.read_bytes())
        layout = inventory(data, True)
        img.write_bytes(data)
        check(layout["files"].keys() == fs.keys() | extras.keys(), "output paths")
        for name, entry in layout["files"].items():
            if name in extras:
                payload, addr = extras[name]
                check((entry["type"], entry["aux"]) == (6, addr), name)
            else:
                payload = fs[name]
                check(entry == before["files"][name], name)
            f = json.loads(
                subprocess.check_output(
                    ["a2kit", "get", "-d", img, "-f", name, "-t", "any"],
                    stderr=subprocess.PIPE,
                )
            )
            for key, field in [("fs_type", "type"), ("aux", "aux"), ("eof", "eof")]:
                check(
                    int.from_bytes(bytes.fromhex(f[key]), "little") == entry[field],
                    (name, key),
                )
            extracted = b"".join(
                bytes.fromhex(f["chunks"][str(i)]) for i in range(len(entry["blocks"]))
            )
            check(contents(data, entry) == payload == extracted[: entry["eof"]], name)
    save(out / "layout.json", layout)
    save(out / "changes.json", changes)
    return data, layout


def budget(labels, extras, layout, sha, data):
    def bank(start, end, ranges):
        gaps = []
        p = start
        for a, b, owner in sorted(ranges):
            check(p <= a < b <= end, (owner, hex(p), hex(a), hex(b), hex(end)))
            if a > p:
                gaps.append([p, a])
            p = b
        if p < end:
            gaps.append([p, end])
        return {
            "owners": sorted(ranges),
            "gaps": gaps,
            "largest_gap": max((b - a for a, b in gaps), default=0),
        }

    end = BASE + len(extras["KO"][0])
    system = [
        (0, 0x100, "native ZP including borrowed FE/FF"),
        (0x100, 0x197, "launcher"),
        (0x197, 0x200, "stack"),
        (0x200, 0x800, "system, paths and TEXT"),
        (0xB700, 0xBB00, "MI.SYSTEM"),
        (0xBB00, 0xBF00, "MLI OPEN"),
        (0xBF00, 0xC000, "ProDOS"),
    ]
    common = system + [
        (0x9500, 0x9620, "last 36 glyphs"),
        (0x9700, BASE, "BIOS"),
        (BASE, labels["code_end"], "runtime and scratch"),
        (labels["code_end"], end, "redirect index and data"),
        (0xAB00, 0xB300, "HTXT"),
        (0xB300, 0xB700, "128 glyphs"),
    ]
    view = [(0x2000, 0x4000, "HGR1")]
    intro = [(0x6000, 0x723D, "MI.HELLO")]
    tables = [(0x903C, 0x9500, "tables")]
    play = view + [
        (0x800, 0x1000, "SHAPES or MONSTERS"),
        (0x1000, 0x2000, "AP"),
        (0x4000, 0x4AE3, "STD"),
        (0x4B00, 0x5000, "views, ON, PLAYER, TLK"),
        (0x5000, 0x8689, "game"),
        (0x8700, 0x8900, "KO area"),
        (0xA900, 0xAAA3, "UPDATE"),
    ]
    phases = {
        "boot": system
        + [(0x800, 0x2000, "boot"), (0x2000, 0x5C7D, "ProDOS then MI.SYSTEM")],
        "install": common + intro + [(0x2000, 0x3120, "font stage before HGR")],
        "intro": common
        + intro
        + view
        + tables
        + [
            (0x1000, 0x2000, "UL and II"),
            (0x4000, 0x6000, "HGR2"),
            (0x8000, 0x903C, "FL and WII"),
        ],
        "create": common
        + view
        + [(0x6000, 0x663D, "CREATE"), (0x4E00, 0x4F00, "PLAYER")],
    }
    for phase, name, limit in [
        ("play", "DNGDRAW", 0x9015),
        ("dungeon", "DNGDRAW", 0x9015),
        ("flight", "STARS", 0x906B),
        ("ending", "END", 0x8A3C),
    ]:
        phases[phase] = (
            common
            + play
            + [(0x8900, limit, name), (max(0x903C, limit), 0x9500, "remaining tables")]
        )
    return {
        "approval": sha,
        "sha256": digest(data),
        "units": "half-open bytes; unassigned gaps are not allocations",
        "main": {k: bank(0, 0xC000, v) for k, v in phases.items()},
        "banks": {
            "aux": "all 65536 reserved including both LC windows, no /RAM changes",
            "lc1": bank(0xD000, 0xE000, [(0xD000, 0xE000, "ProDOS")]),
            "lc2": bank(
                0xD000,
                0xE000,
                [
                    (0xD000, 0xD400, "reserved including QUIT"),
                    (0xD400, 0xE000, "384 glyphs after install"),
                ],
            ),
            "shared": bank(0xE000, 0x10000, [(0xE000, 0x10000, "ProDOS")]),
        },
        "font": len(extras["KO.FONT"][0]),
        "staging": 4384,
        "alignment": "page-aligned 512-byte sign file, no runtime padding",
        "runtime": len(extras["KO"][0]),
        "runtime_margin": 0xA900 - end,
        "scratch": labels["code_end"] - labels["loaded"],
        "code": labels["loaded"] - BASE,
        "redirect_index": labels["overflow"] - labels["code_end"],
        "overflow": end - labels["overflow"],
        "stack_reserved": 105,
        "disk": {
            "used": 1600 - layout["free_blocks"],
            "free": layout["free_blocks"],
            "extra": 856 - layout["free_blocks"],
            "root_slots": layout["directories"][""]["slots_left"],
        },
    }


def build(original, rows, t, sha, out, apply):
    out = out.resolve()
    check(not out.is_relative_to(ROOT / "org"), "originals")
    out.mkdir(parents=True, exist_ok=True)
    fs, extras, labels, manifest = compile_game(original, rows, t, out)
    check(BASE + len(extras["KO"][0]) <= 0xA900, "runtime overlap")
    for name, payload in list(fs.items()) + [(k, v[0]) for k, v in extras.items()]:
        f = out / "stage" / name
        f.parent.mkdir(exist_ok=True, parents=True)
        f.write_bytes(payload)
    data, layout = package(original, fs, extras, out)
    report = budget(labels, extras, layout, sha, data)
    groups = {}
    for r in rows:
        if r["id"] not in manifest:
            continue
        rec = manifest[r["id"]]
        kind = r["kind"]
        if "caller" in rec:
            path = "inline/" + r["path"]
            capacity = len(bytes.fromhex(r["raw"]))
            g = groups.setdefault(path, {"capacity": 0, "records": 0, "selectors": 0})
            g["capacity"] += capacity
            g["selectors"] += 1 + int("redirect" in rec)
            if "redirect" not in rec:
                g["records"] += rec["size"]
        else:
            if kind == "sign":
                path, capacity, index = r["path"].replace("/M/AP.", "/KO."), 512, 4
            elif kind == "talk":
                path, capacity, index = r["path"], 256, 8
            else:
                path = kind
                capacity, index = {
                    "item": (0x305 - 0x150 + 114, 114),
                    "pub": (0xD0E - 0xC30, 20),
                    "clue": (0x1269 - 0x10A8, 20),
                }[kind]
            g = groups.setdefault(
                path, {"capacity": capacity, "records": 0, "selectors": index}
            )
            g["records"] += rec["size"]
    for path, g in groups.items():
        g["padding"] = g["capacity"] - g["selectors"] - g["records"]
        check(g["padding"] >= 0, path)
    report["fixed_pools"] = groups
    report["cpu"] = json.loads(
        subprocess.check_output(["node", ROOT / "tools/korean_cpu.cjs", out], cwd=ROOT)
    )
    save(out / "budget.json", report)
    print(
        report["runtime"],
        "runtime bytes,",
        report["runtime_margin"],
        "remaining",
        report["disk"],
    )
    if apply:
        dest = out / HDV
        if dest.exists() and dest.read_bytes() != data:
            check(
                (out / "last-build.sha256").exists()
                and digest(dest.read_bytes())
                == (out / "last-build.sha256").read_text().strip(),
                "Unrecognized or played HDV. Choose a fresh --output directory.",
            )
        dest.write_bytes(data)
        (out / "last-build.sha256").write_text(report["sha256"] + "\n")
        print(dest, report["sha256"])
