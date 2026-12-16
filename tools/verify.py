"""Check two isolated builds, physical differences, and fixed-size asset edits."""

import argparse
import json
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path

from disk import ROOT, SECTORS, digest, inventory, pack, reference

from assets import decode, encode, identify


def differences(info, expected, actual):
    if len(actual) != len(expected):
        yield {"expected_size": len(expected), "actual_size": len(actual)}
    for p, (a, b) in enumerate(zip(expected, actual)):
        if a == b:
            continue
        track, sector = divmod(p // 256, 16)
        pair, side = divmod(SECTORS.index(sector), 2)
        block = 8 * track + pair
        within = side * 256 + p % 256
        row = info["blocks"][block]
        kind = row["kind"]
        if kind == "file" and within >= row["used"]:
            kind = "slack"
        yield {
            "disk": info["volume"],
            "offset": p,
            "block": block,
            "within": within,
            "kind": kind,
            "owner": row["owner"],
            "expected": a,
            "actual": b,
            "file_offset": row["offset"] + within if kind == "file" else None,
        }


def clean_build(folder):
    for name in ["tools", "src", "layout", "assets", "system"]:
        shutil.copytree(
            ROOT / name, folder / name, ignore=shutil.ignore_patterns("__pycache__")
        )
    subprocess.run(
        [
            sys.executable,
            "-I",
            "-c",
            'import sys,runpy; sys.path.insert(0,"tools"); runpy.run_path("tools/build.py",run_name="__main__")',
            "--strict",
        ],
        cwd=folder,
        check=True,
    )
    return folder / "build"


def check(condition, detail):
    if not condition:
        raise ValueError(detail)


def verify():
    with tempfile.TemporaryDirectory() as tmp:
        a, b = [clean_build(Path(tmp) / name) for name in ["a", "b"]]
        for file in a.glob("*.dsk"):
            check(file.read_bytes() == (b / file.name).read_bytes(), file.name)
        check(
            (a / "coverage.json").read_bytes() == (b / "coverage.json").read_bytes(),
            "coverage",
        )
        compare(a)
        formats = set()
        count = 0
        for disk in "123":
            name, raw = reference(int(disk))
            layout, files = inventory(raw)
            layout["filename"] = name
            check(
                layout == json.loads((ROOT / "layout" / f"{disk}.json").read_text()),
                disk,
            )
            check(pack(layout, files) == raw, "inventory round trip")
            for path, payload in files.items():
                kind, source = identify(disk, path)
                if kind in ("asm", "system"):
                    continue
                count += 1
                text = (ROOT / source).read_text()
                check(
                    decode(kind, payload) == text and encode(kind, text) == payload,
                    path,
                )
                if kind in formats:
                    continue
                formats.add(kind)
                # Edit a real text field, not the preserved layout.
                if kind == "talk":
                    changed = text.replace("The", "One", 1)
                elif kind == "monsters":
                    changed = text.replace("29,12,0", "28,12,0", 1)
                elif kind == "title":
                    changed = text[:5] + f"{int(text[5:7], 16) ^ 1:02x}" + text[7:]
                else:
                    changed = f"{int(text[:2], 16) ^ 1:02x}" + text[2:]
                modified = encode(kind, changed)
                check(modified != payload and len(modified) == len(payload), kind)
                image = pack(layout, {**files, path: modified})
                check(inventory(image)[1] == {**files, path: modified}, path)
                check(
                    all(
                        r["owner"] == path and r["kind"] == "file"
                        for r in differences(layout, raw, image)
                    ),
                    path,
                )
        check(
            formats
            == {
                "map",
                "floors",
                "talk",
                "objects",
                "player",
                "picture",
                "tiles",
                "monsters",
                "font",
                "title",
                "table",
            },
            formats,
        )
        print(count, "asset round trips, controlled edits:", ", ".join(sorted(formats)))


def compare(folder):
    failed = False
    for i in range(1, 4):
        name, expected = reference(i)
        actual = (folder / name).read_bytes()
        if actual != expected:
            failed = True
            info, _ = inventory(expected)
            for row in differences(info, expected, actual):
                print(json.dumps(row))
        else:
            print("exact", name, digest(actual))
    check(not failed, "images differ")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--compare", type=Path, help="compare existing images only")
    args = parser.parse_args()
    if args.compare:
        compare(args.compare)
    else:
        verify()
