"""English HDV inventory, Korean wording review and approved single-volume build."""

import argparse
import html
import json
import os
import re
import subprocess
import tempfile
import unicodedata
from collections import Counter
from hashlib import sha256
from itertools import product
from pathlib import Path

from disk import ROOT, digest

import assets

K = ROOT / "korean"
BASE = ROOT / "build/ko-baseline"
IMAGE = "ultima_ii_rewrite.hdv"
LOAD = {
    "MI.SYSTEM": 0x2000,
    "MI.HELLO": 0x6000,
    "CREATE": 0x6000,
    "STD.SUBS.OBJ": 0x4000,
    "BIOS.SUBS": 0x9700,
    "ULTIMA.II.OBJ": 0x5000,
    "PLY/STARS.OBJ": 0x8900,
    "PLY/END": 0x8900,
}
PHASE = dict(
    zip(
        LOAD,
        ["boot", "intro", "creation", "shared", "bios", "play", "flight", "ending"],
    )
)
READERS = {
    0x0100: "print_boot",
    0x6738: "title_text",
    0x6587: "print_form",
    0x4006: "print_inline",
}
CALLS = READERS | {
    0x9700: "print_ax",
    0x970F: "print_number",
    0x98D1: "write_character",
    0x9712: "put_char",
    0x998F: "draw_glyph",
    0x4012: "item_name",
    0x400F: "print_name",
    0x400C: "print_sex",
    0x5AE9: "say_line",
    0x5AF4: "scan_message",
}


def require(ok, context):
    if not ok:
        raise ValueError(context)


def dumps(obj):
    return json.dumps(obj, ensure_ascii=False, separators=(",", ":"))


def lines(rows):
    return "".join(dumps(r) + "\n" for r in rows)


def files(image):
    # a2kit selects the block codec from the extension.
    with tempfile.TemporaryDirectory() as tmp:
        disk = Path(tmp) / "game.po"
        disk.write_bytes(image.read_bytes())
        for n, prefix in enumerate(["", "PLY/", "SPACE/"], 1):
            for name in json.loads((ROOT / f"layout/{n}.json").read_text())["entries"]:
                if name == "M" or n == 3 and name in ("STARTUP", "PRODOS"):
                    continue
                path = prefix + name
                f = json.loads(
                    subprocess.check_output(
                        ["a2kit", "get", "-d", disk, "-f", path, "-t", "any"],
                        stderr=subprocess.PIPE,
                    )
                )
                size = int.from_bytes(bytes.fromhex(f["eof"]), "little")
                data = b"".join(
                    bytes.fromhex(f["chunks"][str(i)])
                    for i in range((size + 511) // 512)
                )[:size]
                kind, source = assets.identify(n, name)
                if kind not in ("asm", "system"):
                    require(
                        assets.encode(kind, (ROOT / source).read_text()) == data, path
                    )
                yield path, data, (f["fs_type"], f["aux"], size)


def english(raw):
    return "".join(chr(b & 127) for b in raw)


def catalog(fs):
    rows = []

    def add(
        path,
        key,
        off,
        raw,
        en,
        kind,
        disposition,
        phase="area",
        refs=None,
        resume=None,
        window=None,
    ):
        if window is None:
            if path in ("MI.HELLO", "CREATE") or key == "5025":
                window = "HGR 0..39 x 0..23"
            elif path == "BIOS.SUBS" and 0x9E15 <= int(key, 16) <= 0xA08F:
                window = "HGR status 1..38 x 1..18"
            elif (
                path == "STD.SUBS.OBJ"
                and key in ("4502", "4523", "4545", "455F")
                or path == "PLY/STARS.OBJ"
                and key in ("893E", "894E", "895E", "896E")
            ):
                window = "HGR counters 31..39 x 20..23"
            elif kind in ("print_inline", "clue", "pub", "talk"):
                window = "HGR log 0..29 x 20..23"
        rows.append(
            {
                "id": path + "/" + key,
                "path": path,
                "offset": off,
                "phase": PHASE.get(path, phase),
                "raw": raw.hex(),
                "en": en,
                "controls": [ord(c) for c in en if ord(c) < 32],
                "kind": kind,
                "refs": refs or [],
                "window": window or "HGR caller $20-25",
                "resume": resume,
                "disposition": disposition,
            }
        )

    for path, base in LOAD.items():
        data = fs[path]
        name = path.split("/")[-1]
        folder = (
            "patched" if name in ("BIOS.SUBS", "STARS.OBJ", "CREATE") else "modules"
        )
        binary = BASE / "single" / folder / name
        require(binary.read_bytes() == data, path)
        listing = Path(str(binary) + ".lst").read_text()
        spans = []
        for m in re.finditer(
            r"^00(....)  1  20 (..) (..) +jsr (\w+)", listing, re.MULTILINE
        ):
            pc, lo, hi, label = m.groups()
            target = int(hi + lo, 16)
            pc = int(pc, 16)
            off = pc - base
            if path == "MI.SYSTEM" and pc < 0x200:
                off = pc - 0x100 + 0x1F5
            if label not in CALLS.values():
                continue
            require(
                CALLS[target] == label
                and data[off : off + 3] == bytes([32, target % 256, target // 256]),
                m[0],
            )
            key = f"{pc:04X}"
            if target in READERS:
                start = off + 3
                end = data.index(0, start) + 1
                spans.append(range(start, end))
                raw = data[start:end]
                en = english(raw[:-1])
                mode = (
                    "TEXT"
                    if target == 256
                    else "translate"
                    if re.search("[a-zA-Z]", en)
                    else "format"
                )
                add(
                    path,
                    key,
                    start,
                    raw,
                    en,
                    label,
                    mode,
                    refs=[pc, target],
                    resume=pc + 3 + len(raw),
                    window="TEXT ROM" if target == 256 else None,
                )
            else:
                special = path == "ULTIMA.II.OBJ" and pc == 0x6422
                add(
                    path,
                    key,
                    off - 2 if special else off,
                    data[off - 2 : off + 3] if special else data[off : off + 3],
                    "n" if special else "",
                    label,
                    "article" if special else "native",
                    refs=[pc, target],
                    resume=pc + 3,
                )
        for m in re.finditer(
            r'^00(....)  1  [A-F0-9]{2} .*?\.byte "([A-Z0-9./]+)",0',
            listing,
            re.MULTILINE,
        ):
            pc = int(m[1], 16)
            raw = m[2].encode() + b"\0"
            off = pc - base
            require(data[off : off + len(raw)] == raw, m[0])
            add(path, f"path-{pc:04X}", off, raw, m[2], "path", "loader", window="MLI")
        for m in re.finditer(
            r'^00(....)  1  [A-F0-9]{2} .*high_text "', listing, re.MULTILINE
        ):
            pc = int(m[1], 16)
            offset = pc - base if pc >= base else pc + 0xF5
            require(any(offset in r for r in spans), m[0])
        if path == "STD.SUBS.OBJ":
            off = 0x150
            for i in range(0x13, 0x4C):
                a, b = 0x2F2 + i, 0x32B + i
                require(data[a] + 256 * data[b] == base + off, i)
                end = data.index(0, off) + 1
                add(
                    path,
                    f"item-{i:02X}",
                    off,
                    data[off:end],
                    english(data[off : end - 1]),
                    "item",
                    "translate",
                    refs=[base + a, base + b],
                    resume=0x411C,
                )
                off = end
            require(off == 0x305, off)
        if path == "ULTIMA.II.OBJ":
            for label, off, caller in [
                ("pub", 0xC30, 0x5C2A),
                ("clue", 0x10A8, 0x609F),
            ]:
                require(data[off] == 0, label)
                for i in range(1, 11):
                    start = off + 1
                    off = data.index(0, start)
                    add(
                        path,
                        f"{label}-{i}",
                        start,
                        data[start : off + 1],
                        english(data[start:off]),
                        label,
                        "translate",
                        refs=[caller, i],
                        resume=caller + 3,
                    )

    for path, data in sorted(fs.items()):
        if "/TLK." in path:
            require(data[0] == 0 and len(data) == 256, path)
            on = fs[path.replace("TLK.", "M/ON.")]
            actions = on[160:192]
            count = max(actions) - 128
            require(128 not in actions and count > 0, path)
            add(path, "head", 0, data[:1], "", "boundary", "format")
            off = 1
            for i in range(1, count + 1):
                end = data.index(0, off) + 1
                refs = [j for j, v in enumerate(actions) if v == 128 + i]
                en = english(data[off : end - 1])
                require(all(b >= 160 or b == 141 for b in data[off : end - 1]), path)
                add(
                    path,
                    str(i),
                    off,
                    data[off:end],
                    en,
                    "talk",
                    "translate" if refs and en else "format",
                    refs=refs,
                    resume=0x838A,
                )
                off = end
            if off < len(data):
                add(
                    path,
                    "tail",
                    off,
                    data[off:],
                    "",
                    "unselected",
                    "opaque",
                    refs=[i for i, b in enumerate(data) if i >= off and b == 0],
                )
        if "/M/AP." in path and path[-1] in "123":
            for y in range(64):
                line = "".join(
                    chr(65 + (b >> 2) - 32) if 128 <= b < 232 else " "
                    for b in data[y * 64 : y * 64 + 64]
                )
                # Preserve isolated bars, initials and the diagonal OZYMANDIAS.
                # The exit next to the launch sign has a separate destination.
                if path == "PLY/M/AP.41" and y == 0:
                    line = line[:46] + "| " + line[48:]
                for m in re.finditer(r"[A-Z]+(?: {1,2}[A-Z]+)*", line):
                    x = m.start()
                    off = 64 * y + x
                    word = m[0]
                    live = (
                        len(word) > 1
                        and not re.fullmatch("[I ]+|QQ", word)
                        or word == "N"
                        and path == "PLY/M/AP.32"
                    )
                    add(
                        path,
                        f"{x}-{y}",
                        off,
                        data[off : off + len(word)],
                        word,
                        "sign",
                        "translate" if live else "tile",
                        refs=[x, y],
                        window="14x16 per AP cell",
                    )
    for path, x, y, w, en in [
        ("PIC.CAS", 8, 0, 24, "LORD BRITISH"),
        ("PIC.TWN", 6, 32, 26, "SWASHBUCKLERS"),
        ("PIC.TWN", 6, 64, 26, "PUB AND PIZZA"),
    ]:
        raw = b"".join(
            fs[path][assets.scan(j) + x : assets.scan(j) + x + w]
            for j in range(y, y + 16)
        )
        add(
            path,
            str(y),
            assets.scan(y) + x,
            raw,
            en,
            "picture",
            "translate",
            "intro",
            [x, y, w, 16],
            window="HGR bytes x scanlines",
        )
    # The subtitle shares a sparse XOR stream with the roman numeral.
    add(
        "II",
        "subtitle",
        0,
        fs["II"],
        "REVENGE OF THE ENCHANTRESS",
        "subtitle",
        "translate",
        "intro",
        [18, 148, 22, 44],
        window="HGR bytes x scanlines",
    )
    for path in (
        "PIC.OUT",
        "PIC.DNG",
        "PIC.MIN",
        "PIC.SPA",
        "PIC.RUS",
        "UL",
        "II",
        "FL",
        "WII",
        "MI.HELLO",
        "PRODOS",
    ):
        off = 0x908 if path == "MI.HELLO" else 0
        size = 2160 if off else len(fs[path])
        why = (
            "TEXT"
            if path == "PRODOS"
            else "unused"
            if path == "PIC.RUS"
            else "scene"
            if path.startswith("PIC.")
            else "logo"
        )
        add(
            path,
            "asset",
            off,
            b"",
            "",
            "asset",
            why,
            "boot" if why == "TEXT" else "intro",
            refs=[size, digest(fs[path][off : off + size])],
            window="TEXT ROM" if why == "TEXT" else "HGR artwork",
        )
    require(len({r["id"] for r in rows}) == len(rows), "duplicate ID")
    for row in rows:
        path, off = row["path"], row["offset"]
        raw = bytes.fromhex(row["raw"])
        if row["kind"] == "picture":
            x, y, w, h = row["refs"]
            require(
                raw
                == b"".join(
                    fs[path][assets.scan(j) + x : assets.scan(j) + x + w]
                    for j in range(y, y + h)
                ),
                path,
            )
        else:
            require(raw == fs[path][off : off + len(raw)], row["id"])
        if row["kind"] in (*READERS.values(), "talk", "pub", "clue", "item"):
            flags = bytes(b & 128 for b in raw[:-1])
            require(
                bytes(ord(c) | f for c, f in zip(row["en"], flags, strict=True)) + b"\0"
                == raw,
                row["id"],
            )
            if row["kind"] in READERS.values():
                # Emulate PLA/PLA, increment-before-read, push NUL address, RTS.
                ptr = row["refs"][0] + 2
                while True:
                    ptr = (ptr + 1) & 65535
                    if not fs[path][off + ptr - row["refs"][0] - 3]:
                        break
                require(ptr + 1 == row["resume"], row["id"])
    for path in fs:
        if "/TLK." in path:
            require(
                b"".join(bytes.fromhex(r["raw"]) for r in rows if r["path"] == path)
                == fs[path],
                path,
            )
    return rows


def source():
    entries = list(files(ROOT / "build" / IMAGE))
    fresh = list(files(BASE / IMAGE))
    require(entries == fresh, "HDV payload or metadata mismatch")
    fs = {k: v for k, v, _ in entries}
    require(fs["PLY/STARS.OBJ"] == fs["SPACE/STARS.OBJ"], "STARS")
    rows = catalog(fs)
    require(lines(rows) == lines(catalog(fs)), "unstable catalog")
    return rows, fs


def reconcile(rows):
    sites = {}
    for row in rows:
        if row["kind"] in CALLS.values():
            pc, target = row["refs"]
            sites.setdefault(f"{target:x}/{pc:x}", []).append(row)
    hits = set()
    observed = json.loads((K / "observed.json").read_text())
    for case, route in observed.items():
        for site, info in route.items():
            addr, pc, *args = site.split("/")
            matches = sites.get(addr + "/" + pc, [])
            require(len(matches) == 1, (case, site))
            row = matches[0]
            hits.add(row["id"])
            if row["kind"] in READERS.values():
                require(
                    info.get("returns") == info["hits"]
                    and info["resume"] == row["resume"],
                    site + " continuation",
                )
            if row["disposition"] == "TEXT":
                require(info["first"].startswith("TEXT "), site)
            if row["disposition"] == "translate":
                require(
                    info["first"].startswith("HGR ") and "exception" not in info, site
                )
            if addr == "4012":
                hits.add(f"STD.SUBS.OBJ/item-{int(args[0]):02X}")
            if addr == "5ae9":
                hits.add("PLY/" + args[0] + "/" + args[1])
    require(hits <= {r["id"] for r in rows}, "unknown selection")
    return hits


def free(data):
    require(len(data) == 819200, "HDV length")
    return sum(b.bit_count() for b in data[3072:3272])


def baseline(rows, fs):
    import replay

    ts = Path(os.getenv("APPLE2TS", ROOT.parent / "apple2ts")).resolve()

    def version(*cmd):
        return subprocess.check_output(cmd, stderr=subprocess.STDOUT, text=True).strip()

    supplied, fresh = [(p / IMAGE).read_bytes() for p in (ROOT / "build", BASE)]
    changed = [i for i, (a, b) in enumerate(zip(supplied, fresh)) if a != b]
    # Walk directory chains, allowing only live creation/modification fields.
    allowed = set()
    seen = set()

    def directory(block):
        while block:
            require(block not in seen and block < 1600, block)
            seen.add(block)
            p = 512 * block
            for a in range(p + 4, p + 512 - 38, 39):
                kind = supplied[a] >> 4
                if kind:
                    allowed.update(range(a + 24, a + 28))
                    if kind < 14:
                        allowed.update(range(a + 33, a + 37))
                if kind == 13:
                    directory(int.from_bytes(supplied[a + 17 : a + 19], "little"))
            block = int.from_bytes(supplied[p + 2 : p + 4], "little")

    directory(2)
    require(set(changed) <= allowed, "non-timestamp HDV difference")
    return {
        "revision": version("git", "rev-parse", "HEAD"),
        "apple2ts": version("git", "-C", ts, "rev-parse", "HEAD"),
        "model": "APPLE2EE SmartPort 7",
        "tools": {
            t: version(t, "--version")
            for t in ["python3", "ca65", "ld65", "a2kit", "node"]
        },
        "inputs": {
            str(p.relative_to(ROOT)): digest(p.read_bytes())
            for p in sorted((ROOT / "org").glob("*.dsk"))
        },
        "supplied": digest(supplied),
        "fresh": digest(fresh),
        "directory_timestamp_bytes_changed": len(changed),
        "free_blocks": [free(d) for d in (supplied, fresh)],
        "payloads": {p: digest(d) for p, d in fs.items()},
        "signatures": {k: v for k, v in replay.EXPECTED.items() if k != "third"},
        "replay": "IOLO (20,20) to (20,21), four writes, cold reload, village, dungeon, landing 01/00, END $8A1F",
        "classification": Counter(r["disposition"] for r in rows),
        "observed_ids": sorted(reconcile(rows)),
    }


def extract():
    rows, fs = source()
    record = baseline(rows, fs)
    (K / "source.jsonl").write_text(lines(rows))
    (K / "baseline.json").write_text(json.dumps(record, indent=2) + "\n")
    print(record["classification"], len(record["observed_ids"]), "observed")


def validate(rows, drafts):
    wanted = {r["id"]: r for r in rows if r["disposition"] == "translate"}
    texts = {}
    for d in drafts:
        k = d["id"]
        require(
            set(d) == {"id", "source", "ko"} and k in wanted and k not in texts,
            f"{k}: duplicate, unknown or locked",
        )
        r = wanted[k]
        require(d["source"] == digest(dumps(r).encode()), k + " stale")
        v = d["ko"]
        require(
            isinstance(v, str) and v.strip() and unicodedata.is_normalized("NFC", v), k
        )
        require(
            all(
                "가" <= c <= "힣"
                or " " <= c <= "~"
                and c not in "{}%"
                or c in "\r\n\x07\b"
                for c in v
            ),
            k,
        )
        require([ord(c) for c in v if ord(c) < 32] == r["controls"], k + " controls")
        for token in ["'D'", "'C'", "'P'", "'X'", "ESC", "Y/N", "M/F", "ENILNO"]:
            require(token not in r["en"] or token in v, k + " " + token)
        numbers = re.findall("[0-9]+", r["en"])
        # Korean puts quantities before the price, and uses digits on signs.
        expected = {
            "MI.HELLO/6102": ["2"],
            "ULTIMA.II.OBJ/5D0E": ["100"],
            "ULTIMA.II.OBJ/5D32": [],
            "ULTIMA.II.OBJ/5E8D": ["5"],
            "ULTIMA.II.OBJ/5FC2": ["5"],
        }.get(k, numbers)
        if r["kind"] == "sign":
            names = [
                "ZERO",
                "ONE",
                "TWO",
                "THREE",
                "FOUR",
                "FIVE",
                "SIX",
                "SEVEN",
                "EIGHT",
                "NINE",
            ]
            expected = [str(names.index(w)) for w in r["en"].split() if w in names]
        require(re.findall("[0-9]+", v) == expected, k + " quantities")
        texts[k] = v
    require(wanted.keys() == texts.keys(), ("missing", wanted.keys() - texts.keys()))
    return texts


def layout(text, width, x=0, height=4):
    """BIOS $98D1. Coordinates relative to left edge, one cell per syllable."""
    rows = [" " * x]
    for c in text:
        if c == "\x07":
            continue
        if c == "\b":
            rows[-1] = rows[-1][:-1]
            continue
        if c == "\n":
            rows.append(" " * len(rows[-1]))
        elif c == "\r":
            if width != 40 or len(rows[-1]) != 39:
                rows.append("")
        else:
            if len(rows[-1]) >= width:
                rows.append("")
            rows[-1] += c
    return rows, max(0, len(rows) - height)


def width(r):
    if r["kind"] == "sign":
        return 2 * len(r["en"])
    if r["kind"] in ("picture", "subtitle"):
        return r["refs"][2]
    if "counters" in r["window"]:
        return 9
    if "status" in r["window"]:
        return 38
    return 40 if "0..39" in r["window"] else 30


def compositions(t):
    def game(*keys):
        return "".join(t["ULTIMA.II.OBJ/" + key] for key in keys)

    def item(i):
        return t[f"STD.SUBS.OBJ/item-{i:02X}"]

    def bios(k):
        return t["BIOS.SUBS/" + k]

    def stars(k):
        return t["PLY/STARS.OBJ/" + k]

    def create(k):
        return t["CREATE/" + k]

    name = "ABCDEFGHIJKL"
    form, _ = layout(
        create("605B") + create("607B") + "90" + create("60B2"), 40, height=24
    )
    require(len(form) == 23 and len(form[2]) == 35, "CREATE rows")

    def insert(y, x, v):
        require(len(form[y]) <= x and x + len(v) <= 40, ("CREATE", y, x, form[y]))
        form[y] = form[y].ljust(x) + v

    for y in range(4, 10):
        insert(y, 26, "99")
    for y, v in enumerate([create("6308"), create("6389"), create("641A"), name], 11):
        insert(y, 20, v)
    insert(16, 29, "Y")
    yield "CREATE", 40, 24, "\r".join(form)
    # Menu positions come from explicit column stores and line feeds.
    menu = [""] * 24
    for key, x, y in [
        ("6252", 15, 0),
        ("6265", 16, 2),
        ("6276", 16, 4),
        ("6287", 14, 6),
        ("62E3", 5, 11),
        ("62F2", 6, 13),
        ("6315", 6, 15),
        ("633D", 6, 17),
        ("6363", 5, 19),
        ("629E", 5, 22),
        ("62C4", 11, 23),
    ]:
        menu[y] = " " * x + t["MI.HELLO/" + key].strip("\n")
    menu[19] += "P"
    yield "menu", 40, 24, "\r".join(menu)
    for k in ["4502", "4523", "4545", "455F"]:
        yield "counter " + k, 9, 1, t["STD.SUBS.OBJ/" + k].lstrip("\n") + "9999"
    for k in ["893E", "894E", "895E", "896E"]:
        require(len(stars(k)) == 5, k)
        yield "flight " + k, 9, 1, stars(k) + "99"
    yield (
        "warp",
        30,
        4,
        stars("8D4D") + "9" + stars("8D6A") + "9" + stars("8D7A") + "9" + stars("8D8A"),
    )
    for sex, race, job in product(("Male", "Female"), range(68, 72), range(72, 76)):
        yield (
            "level",
            37,
            1,
            bios("9E15") + "99 " + t[SEX[sex]] + " " + item(race) + " " + item(job),
        )
    for start, stop, col, key, tail in [
        (19, 29, 26, "9E4B", "9E67"),
        (29, 36, 29, "9E79", "9E94"),
        (36, 46, 28, "9EA3", "9EBE"),
    ]:
        for i in range(start, stop):
            left = bios(key).lstrip("\r") + item(i)
            require(len(left) < col, key)
            yield "equipment", 38, 1, left.ljust(col - 1) + bios(tail) + "99"
    attributes = bios("9ECE").lstrip("\r").split("\r")
    for line in attributes:
        for x in (10, 23, 35):
            require(not line[x : x + 2].strip(), "attribute collision")
            line = line[:x].ljust(x) + "99" + line[x + 2 :]
        yield "attributes", 38, 1, line
    for lo, hi, key, x, limit in [(20, 29, "9F8C", 13, 5), (30, 36, None, 12, 3)]:
        line = " " * (x - 1)
        result = []
        for i in range(lo, hi):
            field = item(i) + (bios(key) if key else "-") + "99 "
            if len(line) + len(field) > 38:
                result.append(line)
                line = " "
            line += field
        yield "inventory", 38, limit, "\r".join(result + [line])
    for i in range(16):
        left = " " + item(46 + i) + bios("A048") + "99"
        require(len(left) < 20, "item column")
        right = item(37 + i) + bios("A07A") + "99" if i < 9 else ""
        yield "items", 38, 1, left.ljust(20) + right
    yield "death", 30, 4, name + game("5440")
    yield "sleep", 30, 4, game("50B8") + game("50E0") * 20
    yield "king", 30, 4, game("83B6") + name + game("83CF", "83F7") + "0300"
    yield "food", 30, 4, game("5D0E") + "9999" + game("5D32", "5D5F")
    yield "horse", 30, 4, game("64A9") + "9999" + game("64EC") + "Y" + game("6539")
    yield "battle", 30, 4, game("7111") + "99" + game("7148") + "99"
    for k in ("5DE9", "5DF8"):
        yield "cleric", 30, 4, game("5DD6", k) + name + game("5E06") + "6"
    yield "wizard", 30, 4, name + game("5F31") + "6"
    for i in range(1, 7):
        yield (
            "spell",
            30,
            4,
            game("5E7C") + item(36 + i) + game("5E8D") + "9999" + game("5EA3", "5EDF"),
        )
    for i in range(10):
        yield "ready", 30, 4, game("7FD1") + str(i) + "\r" + item(19 + i) + game("8081")
        yield "magic", 30, 4, game("7D47") + str(i) + "\r" + game("7D64") + item(36 + i)
        yield "cast", 30, 4, game("73FA") + item(36 + i) + game("746D")
    for start, count, menu, yes, price, prompt in [
        (19, 8, "6387", "640C", "6432", "6451"),
        (29, 6, "6269", "62FA", "630F", "632F"),
    ]:
        for i in range(1, count + 1):
            yield (
                "shop",
                30,
                4,
                game(menu)
                + str(i)
                + "\r"
                + game(yes)
                + " "
                + item(start + i)
                + game(price)
                + "9999"
                + game(prompt)
                + "Y",
            )
    for key in (
        "8F0B",
        "8F19",
        "8F29",
        "8F37",
        "8F44",
        "8F54",
        "8F63",
        "8F72",
        "8F82",
        "8F90",
    ):
        yield "orbit", 30, 4, stars("8ECC") + stars(key)
    for i in range(7):
        yield "wear", 30, 4, game("8532") + str(i) + "\r" + item(29 + i) + game("85BE")
    for i in range(1, 7):
        yield (
            "wizard shop",
            30,
            4,
            game("5FB1")
            + item(36 + i)
            + game("5FC2")
            + "9999"
            + game("5FD8", "6000", "6018"),
        )
    yield "victory", 30, 4, t["PLY/END/899A"] + t["PLY/END/89F9"]


def previews(rows, t):
    screens = []
    for label, w, h, v in compositions(t):
        panel, scrolls = layout(v, w, height=h)
        require(not scrolls or w == 30, (label, panel))
        for line in v.split("\r"):
            require(len(line.replace("\x07", "")) <= w, (label, line))
        screens.append((label, w, scrolls, panel))
    observed = json.loads((K / "observed.json").read_text())
    for r in rows:
        if r["id"] not in t:
            continue
        v = t[r["id"]]
        w = width(r)
        if r["kind"] in ("title_text", "print_form"):
            pc, reader = r["refs"]
            key = f"{reader:x}/{pc:x}"
            context = next(
                (route[key]["first"] for route in observed.values() if key in route),
                None,
            )
            # Unobserved opening shortcut and alternative creation choices.
            x, y = (
                bytes.fromhex(context.split()[-1])[-2:]
                if context
                else ((13, 12) if pc == 0x605D else (20, 11))
            )
            rendered, overflow = layout(v, w, x, 24 - y)
            require(
                not overflow and len(rendered) == 1 + v.count("\r") + v.count("\n"),
                r["id"] + " cursor",
            )

        require(
            max(map(len, v.replace("\x07", "").replace("\n", "\r").split("\r"))) <= w,
            r["id"],
        )
    return screens


SEX = {"Male": "STD.SUBS.OBJ/40D6", "Female": "STD.SUBS.OBJ/40DF"}


def measure(rows, t):
    """Illustrative per-module pools. Counts do not assert any RAM ownership."""
    live = set()
    art = set()
    pools = {}
    for r in rows:
        if r["id"] not in t:
            continue
        v = t[r["id"]]
        baked = r["kind"] in ("picture", "subtitle")
        (art if baked or r["kind"] == "sign" else live).update(c for c in v if c > "~")
        if baked:
            continue
        p = pools.setdefault(
            r["path"],
            {"messages": 0, "header": 2, "offsets": 0, "selectors": 0, "payload": 0},
        )
        p["messages"] += 1
        p["offsets"] += 2
        p["selectors"] += 2
        p["payload"] += encoded_size(v) + 2
    for p in pools.values():
        p["bytes"] = sum(p.values()) - p["messages"]
    # AP signs are live overlays, so include their syllables in resident cost.
    signs = {
        c for r in rows if r["kind"] == "sign" for c in t.get(r["id"], "") if c > "~"
    }
    font = 8 * len(live | signs)

    def cost(*names):
        return sum(pools.get(n, {}).get("bytes", 0) for n in names)

    shared = cost("BIOS.SUBS", "STD.SUBS.OBJ", "ULTIMA.II.OBJ")
    area = {
        path: cost(path, path.replace("M/AP.", "TLK."))
        for path in pools
        if "/M/AP." in path
    }
    peak = max(area.values())
    phases = {
        "intro": cost("MI.HELLO"),
        "creation": cost("CREATE"),
        "play": shared + peak,
        "dungeon": shared,
        "flight": shared + peak + cost("PLY/STARS.OBJ"),
        "ending": shared + peak + cost("PLY/END"),
    }
    return {
        "model": "ASCII/control 1, syllable 2, length 2, selector 2, offset 2, pool count 2. No deduplication. AP overlay uses current area plus TLK. Flight and ending conservatively retain the largest area.",
        "dynamic_syllables": len(live),
        "sign_only": len(signs - live),
        "live_syllables": font // 8,
        "baked_only": sorted(art - live - signs),
        "font_bytes": font,
        "pools": pools,
        "area_bytes": area,
        "total_pool_bytes": sum(p["bytes"] for p in pools.values()),
        "phase_font_and_pools": {k: font + v for k, v in phases.items()},
        "unknown": [
            "reader and hooks",
            "alignment",
            "staging overlap",
            "stack and scratch",
            "ProDOS allocation overhead",
            "artwork repacking",
            "safe bank placement",
        ],
    }


def encoded_size(v):
    return sum(1 if c <= "~" else 2 for c in v)


def png(scanlines):
    """Render source pixels from HGR byte rows, with b0 on the left."""
    import struct
    import zlib

    def chunk(tag, data):
        return (
            struct.pack(">I", len(data))
            + tag
            + data
            + struct.pack(">I", zlib.crc32(tag + data))
        )

    header = struct.pack(
        ">IIBBBBB", 7 * len(scanlines[0]), len(scanlines), 8, 0, 0, 0, 0
    )
    pixels = b"".join(
        b"\0" + bytes(255 * ((b >> bit) & 1) for b in line for bit in range(7))
        for line in scanlines
    )
    return (
        b"\x89PNG\r\n\x1a\n"
        + chunk(b"IHDR", header)
        + chunk(b"IDAT", zlib.compress(pixels))
        + chunk(b"IEND", b"")
    )


def pictures(fs):
    for name in (
        "II",
        "UL",
        "FL",
        "WII",
        *sorted(k for k in fs if k.startswith("PIC.")),
    ):
        data = fs[name]
        if not name.startswith("PIC."):
            page = bytearray(8192)
            for line in assets.decode("title", data).splitlines()[:-1]:
                addr, values = line.split(" ", 1)
                for i, b in enumerate(bytes.fromhex(values)):
                    page[int(addr, 16) - 8192 + i] ^= b
            data = page
        yield (
            name,
            png([data[assets.scan(i) : assets.scan(i) + 40] for i in range(192)]),
        )
    data = fs["MI.HELLO"][0x908 : 0x908 + 2160]
    yield "dragon", png([data[i : i + 20] for i in range(0, 2160, 20)])
    tiles = fs["SHAPES"]
    for path in sorted(fs):
        if "/M/AP." not in path or path[-1] not in "123":
            continue
        raster = []
        for y in range(64):
            for line in range(16):
                row = bytearray()
                for cell in fs[path][y * 64 : y * 64 + 64]:
                    offset = 128 * line + 2 * (cell >> 2)
                    row.extend(tiles[offset : offset + 2])
                raster.append(row)
        yield path.replace("/", "-"), png(raster)


def revision(body):
    h = sha256()
    for name in ("source.jsonl", "ko.jsonl", "glossary.md"):
        h.update((K / name).read_bytes())
    h.update(body.encode())
    return h.hexdigest()


def packet(rows, t, screens, sizing, images):
    def cell(v):
        return (
            "<pre>"
            + html.escape(v.replace("\x07", "♪").replace("\r", "↵\n")).replace(
                "\n", "<br>"
            )
            + "</pre>"
        )

    body = [
        "# 울티마 II 한글판 번역 검토",
        "",
        f"{len(t)}건입니다. 수정할 때는 ID와 새 문구를 함께 적어 주세요. [번역 기준](glossary.md)도 검토 대상입니다.",
        "↵는 줄 첫 칸으로 이동하는 줄바꿈입니다. 표시 없는 줄바꿈은 열을 유지합니다. ♪는 경고음입니다. 공백도 한 칸입니다.",
        "표의 크기는 원본 바이트, 한글 예상 바이트(길이 필드 제외), 가장 긴 줄의 칸 수, 창 너비 순입니다. HGR 한 칸은 7×8입니다.",
        "지도 간판은 글자 타일 하나에 한글 두 칸으로 계산했습니다. 좌표는 왼쪽 위가 (0,0)입니다.",
        "",
        "## 조합 미리보기",
        "",
        f"{len(screens)}가지 조합을 확인했습니다. 같은 유형은 가장 긴 예를 표시합니다. 99와 9999는 너비 시험용입니다. 마지막 네 줄이 대화창에 남습니다.",
        "",
    ]
    for label in dict.fromkeys(x[0] for x in screens):
        _, w, n, panel = max(
            (x for x in screens if x[0] == label), key=lambda x: sum(map(len, x[3]))
        )
        cursor = len(panel[-1])
        panel = [line.rstrip() for line in panel]
        body.extend(
            [
                f"**{label}** · {w}칸 · 마지막 열 위치 {cursor} · 창 높이 초과 {n}줄",
                "",
                "```",
                *panel,
                "```",
                "",
            ]
        )
    body.extend(
        [
            "## 그림과 지도",
            "",
            "원본을 흑백으로 표시했습니다. 한글 글꼴을 적용하기 전입니다. 움직이는 용과 작품 로고, 로마 숫자는 보존합니다. II의 하단 부제와 PIC.CAS, PIC.TWN의 글씨는 번역합니다. PIC.RUS는 시범에서 불러오지 않습니다. 마지막 장면은 AP.30과 END의 출력입니다.",
            "",
        ]
    )
    for name, data in images.items():
        body.extend([f"[{name}](art/{name}.png) · `{digest(data)}`", ""])
        if name in ("II", "PIC.CAS", "PIC.TWN"):
            body.extend([f"![{name}](art/{name}.png)", ""])
    body.extend(
        [
            "## 문구별 대조",
            "",
            "같은 문구라도 호출 위치에 따라 ID가 다릅니다. TLK 번호는 1부터 시작합니다. 지도 ID의 끝은 x-y입니다. 두 STARS.OBJ는 같은 번역을 사용합니다.",
            "",
        ]
    )
    current = None
    for r in rows:
        k = r["id"]
        if k not in t:
            continue
        if current != r["path"]:
            if current:
                body.extend(["</table>", ""])
            current = r["path"]
            body.extend(
                [
                    "### " + current,
                    "",
                    "<table><tr><th>ID / 화면</th><th>영어</th><th>한국어</th><th>크기</th></tr>",
                ]
            )
        v = t[k]
        peak = max(map(len, re.split("[\r\n]", v.replace("\x07", ""))))
        size = f"{len(r['raw']) // 2} / {encoded_size(v)} / {peak} / {width(r)}"
        body.append(
            f"<tr><td>{k}<br>{r['kind']} · {r['window']}</td><td>{cell(r['en'])}</td><td>{cell(v)}</td><td>{size}</td></tr>"
        )
    body.extend(
        [
            "</table>",
            "",
            "## 보존 및 제외",
            "",
            "TEXT 부팅과 오류는 영문을 유지합니다. 파일 경로, 제어 문자와 빈칸, 선택되지 않는 대화 뒷부분, 기호와 지도 약자도 보존합니다. 영문 관사 an의 n은 한국어 문구에서 생략합니다. 이름, 숫자, 키 입력은 원래 처리기를 사용합니다. 복사 프로그램은 단일 디스크에 없습니다.",
            "",
        ]
    )
    for why in sorted({r["disposition"] for r in rows} - {"translate"}):
        group = [r for r in rows if r["disposition"] == why]
        body.extend(
            [
                f"**{why}** ({len(group)})",
                "",
                ", ".join(
                    "`"
                    + r["id"]
                    + (
                        " " + r["en"].strip()
                        if why in ("TEXT", "tile", "loader")
                        else ""
                    )
                    + "`"
                    for r in group
                ),
                "",
            ]
        )
    body.extend(
        [
            "## 예상 용량",
            "",
            f"글꼴 {sizing['live_syllables']}자, {sizing['font_bytes']}바이트. 전체 메시지와 색인 {sizing['total_pool_bytes']}바이트. 그림 전용 글자 {len(sizing['baked_only'])}자.",
            "메모리 배치와 임시 공간은 검토 후 실제 링크로 확인합니다. 문구 승인은 용량 부족 시 대안에 대한 승인을 포함하지 않습니다.",
            "",
        ]
    )
    text = "\n".join(body)
    sha = revision(text)
    return sha, text.replace("\n", f"\n\nReview SHA-256 {sha}\n", 1)


def require_approval(sha, output, images):
    require(
        (K / "packet.md").is_file()
        and (K / "packet.md").read_bytes() == output.encode(),
        "review packet stale",
    )
    for name, data in images.items():
        require(
            (K / "art" / f"{name}.png").read_bytes() == data, name + " preview stale"
        )
    require((K / "review.md").is_file(), "missing human review")
    review = (K / "review.md").read_text().splitlines()
    require(
        [line for line in review if line.startswith("Approved SHA-256 ")]
        == [f"Approved SHA-256 {sha}"],
        "explicit human approval required for " + sha,
    )


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "command", choices=["extract", "check", "review", "build", "budget"]
    )
    parser.add_argument("--output", type=Path, default=ROOT / "build/korean")
    args = parser.parse_args()
    command = args.command
    if command == "extract":
        return extract()
    rows, fs = source()
    require(
        lines(rows).encode() == (K / "source.jsonl").read_bytes(),
        "stale English catalog",
    )
    reconcile(rows)
    t = validate(rows, map(json.loads, (K / "ko.jsonl").read_text().splitlines()))
    screens = previews(rows, t)
    sizing = measure(rows, t)
    print(
        len(t),
        "translations,",
        len(screens),
        "compositions,",
        sizing["live_syllables"],
        "live syllables,",
        sizing["font_bytes"],
        "font bytes",
    )
    images = dict(pictures(fs))
    sha, output = packet(rows, t, screens, sizing, images)
    if command == "review":
        (K / "art").mkdir(exist_ok=True)
        for name, data in images.items():
            (K / "art" / f"{name}.png").write_bytes(data)
        (K / "estimate.json").write_text(
            json.dumps(sizing, ensure_ascii=False, indent=2) + "\n"
        )
        (K / "packet.md").write_text(output)
    elif command in ("build", "budget"):
        require_approval(sha, output, images)
        import korean_build

        korean_build.build(fs, rows, t, sha, args.output, command == "build")
    print("Review SHA-256", sha)


if __name__ == "__main__":
    main()
