"""Package the rewrite as one writable ProDOS block device using a2kit."""

import argparse
import json
import subprocess
import tempfile
from pathlib import Path

from build import assemble, build
from disk import ROOT


def package(out):
    work = out / "single"
    build(work)
    modules = work / "patched"
    replacements = {
        name: assemble(ROOT / "src" / (name + ".s"), modules, single_disk=True)[0]
        for name in ("CREATE", "BIOS.SUBS", "STARS.OBJ")
    }
    with tempfile.TemporaryDirectory() as tmp:
        image = Path(tmp) / "game.po"

        def kit(*args, data=None):
            result = subprocess.run(["a2kit", *args], input=data, capture_output=True)
            if result.returncode:
                raise RuntimeError(f"a2kit {args}: {result.stderr.decode()}")
            return result.stdout

        kit("mkdsk", "-t", "po", "-o", "prodos", "-k", "3.5in-apple-800",
            "-v", "U2", "-d", image)
        for disk, prefix in enumerate(("", "PLY/", "SPACE/"), 1):
            layout = json.loads((ROOT / "layout" / f"{disk}.json").read_text())
            source = work / layout["filename"]
            if prefix:
                kit("mkdir", "-d", image, "-f", prefix.rstrip("/"))
            for name in layout["entries"]:
                if disk == 3 and name in ("PRODOS", "STARTUP"):
                    continue  # standalone floppy copier
                target = prefix + name
                if name == "M":
                    kit("mkdir", "-d", image, "-f", target)
                    continue
                file = json.loads(kit("get", "-d", source, "-f", name, "-t", "any"))
                if name in replacements:
                    payload = replacements[name]
                    if len(payload) != layout["entries"][name]["length"]:
                        raise ValueError(name)
                    # a2kit represents even the final partial block as 512 bytes.
                    file["chunks"] = {
                        str(i // 512): payload[i : i + 512].ljust(512, b"\0").hex().upper()
                        for i in range(0, len(payload), 512)
                    }
                kit("put", "-d", image, "-f", target, "-t", "any",
                    data=json.dumps(file).encode())
                saved = json.loads(kit("get", "-d", image, "-f", target, "-t", "any"))
                for field in ("fs_type", "aux", "eof", "chunks"):
                    if saved[field] != file[field]:
                        raise ValueError((target, field))
        raw = image.read_bytes()
        if len(raw) != 1600 * 512:
            raise ValueError("unexpected image size")
        dest = out / "ultima_ii_rewrite.hdv"
        dest.write_bytes(raw)
        print(dest)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("--output", type=Path, default=ROOT / "build")
    package(parser.parse_args().output)
