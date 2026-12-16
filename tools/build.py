"""Independent build. All original-media access lives in disk.py's inventory or verify.py."""

import argparse
import json
import re
import subprocess
from pathlib import Path

from disk import HASHES, ROOT, digest, pack

from assets import encode, identify, preview


def coverage(listing, size):
    """Count emitted bytes, including ca65 continuation rows, in file order."""
    result = {"instructions": 0, "data": 0, "unresolved": 0, "ranges": []}
    offset = 0
    for line in listing.read_text().splitlines():
        if not re.match(r"^[\dA-F]{6}  1  [\dA-F]{2}", line):
            continue
        count = len(line[11:23].split())
        code = line[24:].strip()
        if code:
            kind = "instructions"
            if code.startswith((".", "high_text ")):
                kind = "unresolved" if "; ?" in code else "data"
            if kind == "unresolved" and (
                not result["ranges"] or sum(result["ranges"][-1]) != offset
            ):
                result["ranges"].append([offset, 0])
        if kind == "unresolved":
            result["ranges"][-1][1] += count
        result[kind] += count
        offset += count
    if offset != size:
        raise ValueError(f"listing coverage {listing}: {offset} != {size}")
    return result


def assemble(source, directory, *, single_disk=False):
    directory.mkdir(exist_ok=True, parents=True)
    name = source.stem
    listing = directory / (name + ".lst")
    obj = directory / (name + ".o")
    binary = directory / name
    flags = ["-D", "SINGLE_DISK"] if single_disk else []
    subprocess.run(
        ["ca65", *flags, "--list-bytes", "255", "-l", listing, "-o", obj, source], check=True
    )
    subprocess.run(
        ["ld65", "-C", ROOT / "src/module.cfg", "-o", binary, obj], check=True
    )
    data = binary.read_bytes()
    return data, coverage(listing, len(data))


def build(out, strict=False):
    if (ROOT / "org") in [out.resolve(), *out.resolve().parents]:
        raise ValueError("originals are read-only")
    out.mkdir(parents=True, exist_ok=True)
    sources, report = {}, {}
    for disk in "123":
        layout = json.loads((ROOT / "layout" / f"{disk}.json").read_text())
        files = {}
        for path, entry in layout["entries"].items():
            if "sha256" not in entry:
                continue
            kind, source = identify(disk, path)
            if source not in sources:
                file = ROOT / source
                if kind == "asm":
                    data, report[file.stem] = assemble(file, out / "modules")
                elif kind == "system":
                    data = file.read_bytes()
                else:
                    data = encode(kind, file.read_text())
                    preview(kind, data, out / "previews" / (file.stem + ".pbm"))
                sources[source] = data
            payload = files[path] = sources[source]
            if len(payload) != entry["length"]:
                raise ValueError(
                    f"{source}: expected {entry['length']}, got {len(payload)}"
                )
            if digest(payload) != entry["sha256"]:
                if strict or kind == "system":
                    raise ValueError(f"{source} differs from baseline")
                print("changed", disk, path)
        image = pack(layout, files)
        if strict and digest(image) != HASHES[int(disk) - 1]:
            raise ValueError(layout["volume"])
        (out / layout["filename"]).write_bytes(image)
        print(layout["volume"], digest(image))
    (out / "coverage.json").write_text(json.dumps(report, indent=2) + "\n")


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, default=ROOT / "build")
    parser.add_argument(
        "--strict", action="store_true", help="reject any baseline differences"
    )
    args = parser.parse_args()
    build(args.output, args.strict)
