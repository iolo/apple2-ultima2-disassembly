"""Run the English and Korean HDVs with the same worker on disposable media."""

import json
import os
import subprocess
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from disk import ROOT, digest
from korean_build import HDV, OUT, check, contents, inventory, save, write_fixed
from korean_trace import TS, replace
from replay import CREATE, RELOAD, ROUTES

import assets
from korean import BASE, IMAGE, K

EVIDENCE = K / "evidence"
EN = BASE / IMAGE
KO = OUT / HDV
FLIGHT = ["28:launch", "2:48", "1:36", "1:32", "15:33", "5:4c", "19", "2:landed"]
CASES = {
    "play": CREATE,
    "village": ROUTES["village"],
    "dungeon": ROUTES["dungeon"],
    "galaxy": ROUTES["galaxy"][:-2] + ["19"],
    "victory": ROUTES["victory"],
    "space": RELOAD + FLIGHT + ["2:town", "8:45", "0.5:speaker", "1:0d"],
    "twice": RELOAD
    + FLIGHT
    + ["28:launch", "2:48", "1:36", "1:36", "15:36", "5:4c", "19", "2:landed"],
    "stats": RELOAD + ["4:5a", "4:0d", "4:0d"],
    "demo": ["21", "3:1b", "8:44", "10", "10", "10", "10", "10"],
    "used": CREATE[:3] + ["6:1b", "8"],
    "empty": ["21", "3:1b", "10:50", "5:1b"],
    "retry": RELOAD + ["2:village", "6:45", "15:0d", "0.5:npc", "1:0d"],
    "boot-error": ["3"],
    "reload": RELOAD,
    "change": RELOAD + ["10:change"],
}
MUTABLE = ["PLY/PLAYER", "PLY/M/AP.20", "PLY/M/ON.20"]


def harness(folder):
    emulator = (ROOT / "tools/emulator.cjs").read_text()
    (folder / "emulator.cjs").write_text(
        replace(emulator, "'APPLE2EE'", "process.env.KO_MODEL")
    )
    trace = (ROOT / "tools/trace.cjs").read_text()
    trace = replace(
        trace,
        "if (ch === 'dungeon' || ch === 'village')",
        """if(ch==='landed'){
      landing=true
    } else if(ch==='change'){
      m[0x1064]=8
      m[0x4dff]=42
      m[0x4e2e]=7
      m[0x4e36]=1
      key(81)
    } else if(ch==='town'){
      m[0]=32; m[1]=32; m[0x11]=0x78; key(32)
    } else if(ch==='speaker'){
      m[0]=m[0x4d1c]; m[1]=m[0x4d3c]+1; key(84)
    } else if (ch === 'dungeon' || ch === 'village')""",
    )
    trace = replace(
        trace,
        "const pc = s.PC",
        """if(landing && s.PC===0x7b93){
      // Position the cursor one iteration before grass, then use the real landing check.
      m[0]=m[0x4e13]===3?49:34
      m[1]=m[0x4e13]===3?8:18
      key(32)
      landing=false
    }
    const pc = s.PC
    if(pc===0x7bcc) console.log('landed',m[0],m[1])
    if(pc===0xaaa2 && phase==='KO.32' && m[1]===62 && !sign){
      if(SWITCHES.PAGE2.isSet || SWITCHES.TEXT.isSet || SWITCHES.MIXED.isSet) throw Error('sign mode')
      snapshot('sign');sign=true
    }
    if(pc===0xbf00 && word(0x101+s.StackPtr)===0xba1c && SWITCHES.BSRREADRAM.isSet) throw Error('MLI bank')
    if(pc===0xbf00 && phase==='TLK.21' && process.env.KO_FAIL && !failed && m[0x4f00]===2){
      m[0x4f00]=99;failed=true
    }
    if(pc===0x9712 || pc===0x998f) minSP=Math.min(minSP,s.StackPtr)""",
    )
    trace = replace(
        trace,
        "let next = 0",
        """let next=0, sign=false, landing=false, failed=false, minSP=255
const frames={}
const crypto=require('node:crypto')
const hash=v=>crypto.createHash('sha256').update(v).digest('hex')""",
    )
    trace = replace(
        trace,
        "  snapshot(next)",
        """  snapshot(next)
  frames[next]={text:SWITCHES.TEXT.isSet,mixed:SWITCHES.MIXED.isSet,
    page:SWITCHES.PAGE2.isSet?2:1,pc:hex(s.PC),phase,
    font:hash(Buffer.concat([m.slice(0xc400,0xd000),m.slice(0xb300,0xb700),m.slice(0x9500,0x9620)])),
    ht:hash(m.slice(0xab00,0xb300)),minSP,failed}""",
    )
    trace = replace(
        trace,
        "process.exit()",
        """fs.writeFileSync('frames.json',JSON.stringify(frames));process.exit()""",
    )
    (folder / "run.cjs").write_text(trace)


def transfer(source, dest, output):
    raw = source.read_bytes()
    data = bytearray(dest.read_bytes())
    a, b = inventory(raw), inventory(data)
    for path in MUTABLE:
        payload = contents(raw, a["files"][path])
        write_fixed(data, b["files"][path], payload)
        check(contents(data, b["files"][path]) == payload, path)
    check(inventory(data) == b, "changed layout")
    output.write_bytes(data)


def run(folder, name):
    lang, case = name.split("-", 1)
    path = folder / name
    path.mkdir(exist_ok=True)
    disk = EN if lang == "en" else KO
    if case == "boot-error":
        data = bytearray(disk.read_bytes())
        data[data.index(b"MI.HELLO", 1024, 3072)] = ord("N")
        disk = path / "missing.hdv"
        disk.write_bytes(data)
    elif case == "reload":
        other = "en" if lang == "ko" else "ko"
        transfer(
            folder / (other + "-change") / "saved.hdv", disk, path / "transferred.hdv"
        )
        disk = path / "transferred.hdv"
    elif case not in ("play", "demo", "empty"):
        disk = folder / (lang + "-play") / "saved.hdv"
    env = dict(
        os.environ,
        APPLE2TS=str(TS),
        KO_MODEL="APPLE2EU" if lang == "eu" else "APPLE2EE",
    )
    if case == "retry":
        env["KO_FAIL"] = "1"
    with (path / "log").open("w") as log:
        subprocess.run(
            ["node", folder / "run.cjs", disk, "--single", *CASES[case]],
            cwd=path,
            env=env,
            stdout=log,
            check=True,
            timeout=240,
        )
    print(name, flush=True)


def execute(folder):
    harness(folder)
    with ThreadPoolExecutor(3) as pool:
        list(pool.map(lambda lang: run(folder, lang + "-play"), ["ko", "en", "eu"]))
        list(pool.map(lambda lang: run(folder, lang + "-change"), ["ko", "en"]))
        cases = ["eu-stats"] + [
            "ko-" + case for case in CASES if case not in ("play", "change")
        ]
        cases += [
            "en-" + case
            for case in [
                "reload",
                "village",
                "dungeon",
                "galaxy",
                "victory",
                "boot-error",
                "space",
                "twice",
            ]
        ]
        list(pool.map(lambda name: run(folder, name), cases))


# Keys identify the run, million-cycle checkpoint and expected contiguous cells.
SHOTS = {
    "demo": [(42, "오리진")],
    "play": [(35, "만들기"), (40, "전사"), (62.2, "만들기"), (89.2, "생명력")],
    "empty": [(34, "디스크에")],
    "used": [(35, "저장")],
    "stats": [(51, "레벨"), (55, "소지품")],
    "dungeon": [(81, "횃불")],
    "village": [(80.5, "그렌델")],
    "retry": [(71.5, "그렌델")],
    "galaxy": [(75, "연료"), (118, "누르시오")],
    "space": [(131.5, "퍼킨스")],
    "twice": [(148, "연료"), (193, "명령")],
    "victory": [(86, "엑소더스")],
    "reload": [(47, "생명력")],
}


def ram(path, t):
    return (path / f"{int(t * 1e6)}.ram").read_bytes()


def capture(name, mem, page, word, glyphs):
    from korean import png

    base = 8192 * page
    rows = [mem[base + assets.scan(y) : base + assets.scan(y) + 40] for y in range(192)]
    for y in range(24):
        cells = [bytes(row[x] for row in rows[8 * y : 8 * y + 8]) for x in range(40)]
        for x in range(41 - len(word)):
            if cells[x : x + len(word)] == [glyphs[c] for c in word]:
                image = png(rows)
                (EVIDENCE / (name + ".png")).write_bytes(image)
                return {
                    "word": word,
                    "column": x,
                    "row": y,
                    "page": page,
                    "sha256": digest(image),
                }
    raise ValueError((name, word))


def io(path):
    ops = []
    current = None
    for line in (path / "log").read_text().splitlines():
        fields = line.split()
        if len(fields) < 6 or fields[1] != "MLI":
            continue
        cmd = fields[3]
        if cmd == "c8":
            current = fields[6]
            if current == "KO" or current.startswith("KO."):
                continue
            ops.append("open " + current)
        if cmd == "c6":
            ops.append("prefix " + fields[6])
        if cmd == "cb":
            ops.append("write " + current + " " + fields[5][4:12])
    return ops


def diff(a, b):
    return {
        f"{i:02x}": [x, y] for i, (x, y) in enumerate(zip(a, b, strict=True)) if x != y
    }


def verify(folder):
    EVIDENCE.mkdir(exist_ok=True)
    budget = json.loads((OUT / "budget.json").read_text())
    glyphs = {
        g["char"]: bytes.fromhex(g["rows"])
        for g in json.loads((OUT / "glyphs.json").read_text())
    }
    check(digest(KO.read_bytes()) == budget["sha256"], "stale HDV")
    font = digest((OUT / "glyphs.bin").read_bytes())
    ht = digest((OUT / "stage/HTXT").read_bytes())
    results = {
        "english": digest(EN.read_bytes()),
        "korean": budget["sha256"],
        "events": CASES,
        "runs": {},
        "comparison": {},
        "captures": {},
    }
    for path in sorted(p for p in folder.iterdir() if p.is_dir()):
        lang, case = path.name.split("-", 1)
        frames = json.loads((path / "frames.json").read_text())
        disk = (path / "saved.hdv").read_bytes()
        layout = inventory(disk)
        log = (path / "log").read_text().splitlines()
        check('"7":"smartport"' in log[0], path.name)
        ops = io(path)
        check(layout["free_blocks"] == (856 if lang == "en" else 824), path.name)
        results["runs"][path.name] = {
            "rom": log[1].split()[-1],
            "saved": digest(disk),
            "free": layout["free_blocks"],
            "min_draw_sp": min(f["minSP"] for f in frames.values()),
        }
        if case == "boot-error":
            check(frames["3000000"]["text"], "TEXT")
            continue
        if lang != "en":
            for ts, f in frames.items():
                check(
                    (f["font"], f["ht"]) == (font, ht), (path.name, ts, "font or HTXT")
                )
            for t, word in SHOTS.get(case, []):
                f = frames[str(int(t * 1e6))]
                check(not (f["text"] or f["mixed"]), (path.name, t))
                name = f"{path.name}-{t}"
                results["captures"][name] = capture(
                    name, ram(path, t), f["page"], word, glyphs
                )
        if case in ("play", "change"):
            base = (EN if lang == "en" else KO).read_bytes()
            check(inventory(base) == layout, "save changed allocation")
            changed = [
                p
                for p, entry in layout["files"].items()
                if contents(base, entry) != contents(disk, entry)
            ]
            check(set(changed) <= set(MUTABLE) and "PLY/PLAYER" in changed, changed)
            if case == "change":
                check(set(changed) == set(MUTABLE), changed)
            results["runs"][path.name]["changed_files"] = changed
        if case == "play":
            check(
                ram(path, 88.2)[:2] == bytes([20, 20])
                and ram(path, 89.2)[:2] == bytes([20, 21]),
                "movement",
            )
            check(
                [op.split()[1] for op in ops if op.startswith("write")]
                == ["PLAYER", "M/AP.20", "M/ON.20", "PLAYER"],
                "save",
            )
        if "47000000" in frames:
            m = ram(path, 47)
            check(
                m[0x4E00:0x4E04] == bytes.fromhex("c9cfcccf")
                and m[:2] == bytes([20, 21]),
                "cold start",
            )
            if case == "reload":
                check(
                    [m[i] for i in (0x1064, 0x4DFF, 0x4E2E, 0x4E36)] == [8, 42, 7, 1],
                    "transfer",
                )
                check(
                    disk == (path / "transferred.hdv").read_bytes(),
                    "reload changed media",
                )
        if case == "retry":
            check(
                ops.count("open TLK.21") == 2 and frames["55000000"]["failed"], "retry"
            )
        if case in ("space", "twice"):
            check("landed 49 10" in log and "prefix /U2/SPACE" in ops, "Mars")
            if case == "twice":
                check(
                    "landed 34 20" in log and ops.count("prefix /U2/PLY") == 2, "Earth"
                )
            elif lang == "ko":
                results["captures"]["sign"] = capture(
                    "sign", (path / "sign.ram").read_bytes(), 1, "메리", glyphs
                )
        if case == "galaxy":
            check(
                ram(path, 118)[0x4E13:0x4E15] == b"\x01\0" and "open M/ON.10" in ops,
                "landing",
            )
    for path in sorted(folder.glob("en-*")):
        case = path.name[3:]
        other = folder / ("ko-" + case)
        ops = io(path)
        check(ops == io(other), (case, "MLI"))
        if case == "boot-error":
            text = ram(path, 3)[1024:2048]
            check(text == ram(other, 3)[1024:2048], "boot text")
            results["text_sha256"] = digest(text)
            continue
        t = sum(float(e.split(":")[0]) for e in CASES[case])
        a, b = ram(path, round(t, 1)), ram(other, round(t, 1))
        delta = diff(a[0x4E00:0x4F00], b[0x4E00:0x4F00])
        check(delta.keys() <= {"1e", "1f", "39", "2a"}, (case, delta))
        if case not in ("galaxy", "victory"):
            check(a[:2] == b[:2], (case, "position"))
        disks = [(d / "saved.hdv").read_bytes() for d in (path, other)]
        files = [inventory(data)["files"] for data in disks]
        changes = {}
        for p, allowed in zip(
            MUTABLE, [{"1e", "1f", "39", "2a"}, set(), {"1f", "3f", "9f"}], strict=True
        ):
            changes[p] = diff(*(contents(data, f[p]) for data, f in zip(disks, files)))
            check(changes[p].keys() <= allowed, (case, p, changes[p]))
        results["comparison"][case] = {
            "mli": ops,
            "final_player": delta,
            "xy": [list(a[:2]), list(b[:2])],
            "saved": changes,
        }
    check(
        results["runs"]["eu-play"]["rom"] != results["runs"]["ko-play"]["rom"],
        "same ROM",
    )
    save(EVIDENCE / "budget.json", budget)
    save(EVIDENCE / "results.json", results)
    print(len(results["runs"]), "runs,", len(results["captures"]), "captures passed")


if __name__ == "__main__":
    folder = Path(tempfile.mkdtemp(dir=OUT))
    print(folder, flush=True)
    execute(folder)
    verify(folder)
