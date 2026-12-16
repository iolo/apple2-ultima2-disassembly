"""Run the English replay with memory probes in disposable worker copies."""

import json
import os
import subprocess
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from replay import CREATE, EXPECTED, ROOT, ROUTES

TS = Path(os.getenv("APPLE2TS", ROOT.parent / "apple2ts")).resolve()
OUT = ROOT / "build/ko-baseline"
K = ROOT / "korean"


def replace(src, old, new):
    if src.count(old) != 1:
        raise ValueError(old)
    return src.replace(old, new)


def worker(folder):
    emulator = (ROOT / "tools/emulator.cjs").read_text()
    source = (TS / "src/worker/memory.ts").read_text()
    for op in ["Get", "Set"]:
        start = source.index("export const mem" + op + " = ")
        pos = source.index("=> {", start) + 4
        source = (
            source[:pos]
            + f"\n globalThis.ko{op}(addr,address{op}Table[addr >>> 8]);\n"
            + source[pos:]
        )
    for needle, hook in [
        (
            "data.set(memory.subarray(memoryOffset, memoryOffset + pageLength), dataOffset)",
            "globalThis.koGet(currentAddress, memoryOffset-pageOffset)",
        ),
        (
            "memory.set(data.subarray(dataOffset, dataOffset + pageLength), shifted + pageOffset)",
            "globalThis.koSet(currentAddress, shifted)",
        ),
    ]:
        source = replace(source, needle, hook + "; " + needle)
    (folder / "memory.ts").write_text(source)
    emulator = replace(
        emulator,
        "fs.readFileSync(file, 'utf8')",
        "fs.readFileSync(file === root+'/src/worker/memory.ts' ? __dirname+'/memory.ts' : file, 'utf8')",
    )
    (folder / "emulator.cjs").write_text(emulator)
    trace = (ROOT / "tools/trace.cjs").read_text()
    probe = (ROOT / "tools/korean_probe.cjs").read_text()
    trace = replace(trace, "const pc = s.PC", "const pc = s.PC\n    inspect(pc)")
    trace = replace(
        trace,
        "if (cmd === 0xc8) phase = name",
        "mli(cmd,p,name); if (cmd === 0xc8) phase = name",
    )
    trace = replace(trace, "process.exit()", "finish(); process.exit()")
    (folder / "run.cjs").write_text(probe + "\n" + trace)


def main():
    routes = {case: ROUTES[case] for case in EXPECTED if case != "third"}
    routes["galaxy"] = routes["galaxy"][:-2] + ["19"]
    routes["used-save"] = CREATE[:3] + ["6:1b", "8"]
    routes["stats"] = ROUTES["village"][:3] + ["4:5a", "4:0d", "4:0d"]
    routes["empty-player"] = ["21", "3:1b", "10:50", "5:1b"]
    routes["boot-error"] = ["3"]
    routes["demo"] = ["21", "3:1b", "95:44"]
    with tempfile.TemporaryDirectory() as tmp:
        folder = Path(tmp)
        worker(folder)

        def run(case):
            dest = folder / case
            dest.mkdir()
            disk = (
                OUT / "ultima_ii_rewrite.hdv"
                if case in ("play", "empty-player")
                else folder / "play/saved.hdv"
            )
            if case == "boot-error":
                # Rename only the root directory entry on this disposable copy.
                data = bytearray((OUT / "ultima_ii_rewrite.hdv").read_bytes())
                off = data.index(b"MI.HELLO", 1024, 3072)
                data[off] = ord("N")
                disk = dest / "missing.hdv"
                disk.write_bytes(data)
            subprocess.run(
                ["node", folder / "run.cjs", disk, "--single", *routes[case]],
                cwd=dest,
                env=dict(os.environ, APPLE2TS=str(TS)),
                check=True,
                stdout=subprocess.DEVNULL,
            )
            hits = {
                r[2] + ":" + r[3] for r in json.loads((dest / "trace.json").read_text())
            }
            missing = set(EXPECTED.get(case, "").split()) - hits
            if missing:
                raise ValueError((case, missing))
            print(case, flush=True)
            record = json.loads((dest / "probe.json").read_text())
            checkpoint = {
                "used-save": "6587/6017",
                "empty-player": "4006/5025",
                "stats": "4006/a007",
                "demo": "6738/66e0",
                "boot-error": "100/16d",
            }.get(case)
            if checkpoint and checkpoint not in record["sites"]:
                raise ValueError((case, record["sites"]))
            return record

        results = {"play": run("play")}
        with ThreadPoolExecutor(3) as pool:
            cases = list(routes)[1:]
            results.update(zip(cases, pool.map(run, cases)))
        for filename, data in [
            ("observed", {c: r.pop("sites") for c, r in results.items()}),
            (
                "writes",
                {
                    "owners": json.loads(
                        (ROOT / "tools/korean_owners.json").read_text()
                    ),
                    "routes": routes,
                    "traces": results,
                },
            ),
        ]:
            (K / (filename + ".json")).write_text(json.dumps(data, indent=1) + "\n")


if __name__ == "__main__":
    main()
