"""Run the Apple2TS worker against fresh in-memory media and compare with reference runs."""

import argparse
import json
import os
import shutil
import subprocess
import tempfile
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

from disk import ROOT, digest, reference

from assets import preview

OUT = ROOT / "build/replay"
CREATE = [
    "21",
    "2:1b",
    "12:43",
    *[f"0.2:{ord(c):x}" for c in "15\r" * 6 + "M11IOLO\r"],
    "5:59",
    "14:1b",
    "3:1b",
    "26:50",
    "1:2f",
    "18:51",
]
RELOAD = ["21", "3:1b", "23:50"]
ROUTES = {
    "third": ["35"],
    "play": CREATE,
    "village": RELOAD + ["2:village", "30:45", "0.5:npc", "1:0d"],
    "dungeon": RELOAD + ["2:dungeon", "30:45", "2:torch"],
    "galaxy": RELOAD
    + ["28:launch", "2:48", "1:35", "1:34", "15:35", "5:4c", "1:swap", "18:1b"],
    "victory": RELOAD + ["39:end"],
}
# Verify opcode signatures as well as PCs, especially for the three $8900 overlays.
EXPECTED = {
    "third": "d158:a90085 d18d:6c6200 800:4c7b0b b7b:d858a2 809:10fb2c",
    "play": "2000:4c8820 15e:2027b7 b706:4c65b7 6245:201b72 6000:58a2ff 6000:200697 5000:200697 5194:e60120 677a:ad374e",
    "village": "8384:38e980 5ae9:a8a900",
    "dungeon": "8900:a50285 8f42:a5f618 89d7:20f48f",
    "galaxy": "8900:20f98b 8d22:adaf4e 9050:200fb7",
    "victory": "705f:200cb7 8900:200640 8a1f:18a501",
}


def check(condition, context):
    if not condition:
        raise ValueError(context)


def run(folder, case, disks):
    dest = folder / case
    dest.mkdir(parents=True)
    single = len(disks) == 1
    route = ROUTES[case]
    if single:
        game = disks[0] if case == "play" else folder / "play/saved.hdv"
        player, third = "--single", ""
        if case == "galaxy":
            # Let landing finish without swapping media or pressing ESC.
            route = route[:-2] + ["19"]
    else:
        game, player, third = disks
    if case == "third":
        game = third
    if not single and case not in ("third", "play"):
        player = folder / "play/saved.woz"
    env = dict(
        os.environ,
        APPLE2TS=str(Path(os.getenv("APPLE2TS", ROOT.parent / "apple2ts")).resolve()),
        GALACTIC=str(third),
    )
    with (dest / "log").open("w") as log:
        subprocess.run(
            ["node", ROOT / "tools/trace.cjs", game, player, *route],
            cwd=dest,
            stdout=log,
            env=env,
            check=True,
            timeout=180,
        )
    hits = {r[2] + ":" + r[3] for r in json.loads((dest / "trace.json").read_text())}
    missing = set(EXPECTED[case].split()) - hits
    check(not missing, (case, missing))

    def ram(t):
        return (dest / f"{int(t * 1e6)}.ram").read_bytes()

    if case == "play":
        check(
            ram(88.2)[:2] == bytes([20, 20]) and ram(89.2)[:2] == bytes([20, 21]),
            "movement",
        )
        check((dest / "log").read_text().count(" cb baf0 ") == 4, "write count")
    elif case != "third":
        mem = ram(47)
        check(
            mem[0x4E00:0x4E04] == b"\xc9\xcf\xcc\xcf" and mem[:2] == bytes([20, 21]),
            "reload",
        )
    if case == "galaxy":
        check(
            ram(118)[0x4E13:0x4E15] == b"\x01\x00"
            and "M/ON.10" in (dest / "log").read_text(),
            "landing",
        )
    times = {
        "third": 35,
        "play": 89.2,
        "galaxy": 118,
        "village": 80.5,
        "dungeon": 81,
        "victory": 86,
    }
    mem = ram(times[case])
    if case != "third":
        preview("picture", mem[8192:16384], dest / "screen.pbm")
    else:
        lines = []
        for y in range(24):
            p = 1024 + y % 8 * 128 + y // 8 * 40
            lines.append(
                "".join(
                    chr((v & 63) + 64 if v & 127 < 32 else v & 127)
                    for v in mem[p : p + 40]
                )
            )
        (dest / "screen.txt").write_text("\n".join(lines) + "\n")
    print(folder.name, case, flush=True)
    return {file.name: digest(file.read_bytes()) for file in sorted(dest.iterdir())}


def main():
    OUT.mkdir(parents=True, exist_ok=True)
    root = Path(tempfile.mkdtemp(dir=OUT))
    print(root, flush=True)
    parser = argparse.ArgumentParser()
    parser.add_argument("--single", type=Path, help="exercise one raw 800K HDV")
    args = parser.parse_args()
    if args.single:
        for case in ROUTES:
            if case != "third":
                run(root, case, [args.single.resolve()])
        print("Single-volume replays passed.")
        return
    originals, rebuilt = [], []
    for i in range(1, 4):
        name, data = reference(i)
        original = root / name
        original.write_bytes(data)
        originals.append(original)
        rebuilt.append(ROOT / "build" / name)
    receipt = {}
    with ThreadPoolExecutor(max_workers=3) as pool:
        for label, disks in [("original", originals), ("rebuilt", rebuilt)]:
            folder = root / label
            receipt[label] = {"disks": [digest(p.read_bytes()) for p in disks]}
            receipt[label]["play"] = run(folder, "play", disks)
            tasks = {
                c: pool.submit(run, folder, c, disks) for c in ROUTES if c != "play"
            }
            for case, task in tasks.items():
                receipt[label][case] = task.result()
    for key, expected in receipt["original"].items():
        check(expected == receipt["rebuilt"][key], f"difference in {key}")
    # Change exactly seven letters in a private build, then replay the same conversation.
    with tempfile.TemporaryDirectory() as tmp:
        copy = Path(tmp)
        for name in ["assets", "layout", "src", "system", "tools"]:
            shutil.copytree(ROOT / name, copy / name)
        talk = copy / "assets/2/TLK.21.txt"
        talk.write_text(talk.read_text().replace("Grendel", "Visitor", 1))
        subprocess.run(["python3", copy / "tools/build.py"], check=True)
        edit = root / "edit"
        variant = copy / "build" / rebuilt[1].name
        run(edit, "play", [rebuilt[0], variant, rebuilt[2]])
        result = run(edit, "village", [rebuilt[0], variant, rebuilt[2]])
        check(
            result["screen.pbm"] != receipt["original"]["village"]["screen.pbm"],
            "unchanged screen",
        )
        check(
            b"\xd6\xe9\xf3\xe9\xf4\xef\xf2"
            in (edit / "village/80500000.ram").read_bytes()[0x4F00:0x5000],
            "edit absent",
        )
        receipt["edit"] = {
            "screen": result["screen.pbm"],
            "disk": digest(variant.read_bytes()),
        }
    (root / "receipt.json").write_text(json.dumps(receipt, indent=2) + "\n")
    print("Replays match. Edited dialogue changed the screen.")


if __name__ == "__main__":
    main()
