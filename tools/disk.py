"""Block and byte ownership for the three DOS-order ProDOS disks."""

import json
import subprocess
from hashlib import sha256
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
HASHES = [
    "3fb755d0c300a3ea18a8c059e7f0d5e75d3ec5026c2d7c00b4658d9ac7fc0329",
    "3810043ada8dd16c1f341835d423054c8cb8366c8fce054174c4e112144138de",
    "743e2c2cd147956d2b539050313a951fde1105d30f9cefa137b790f1dfdc64c6",
]
SECTORS = [0, *range(14, 0, -1), 15]


def digest(data):
    return sha256(data).hexdigest()


def offsets(block):
    track, pair = divmod(block, 8)
    return [track * 4096 + 256 * s for s in SECTORS[2 * pair : 2 * pair + 2]]


def read(image, block):
    return b"".join(image[p : p + 256] for p in offsets(block))


def pack(info, files):
    out = bytearray(143360)
    for i, row in enumerate(info["blocks"]):
        data = b""
        if row["kind"] == "file":
            start = row["offset"]
            data = files[row["owner"]][start : start + 512]
            if len(data) != row["used"]:
                raise ValueError(row)
        data += bytes.fromhex(row.get("preserved", ""))
        if len(data) > 512:
            raise ValueError(i)
        for p in offsets(i):
            out[p : p + 256] = data[:256].ljust(256, b"\0")
            data = data[256:]
    return bytes(out)


def inventory(image):
    blocks = [None] * 280
    files, entries = {}, {}
    word = lambda b, i: int.from_bytes(b[i : i + 2], "little")
    name = lambda b: b[1 : 1 + (b[0] & 15)].decode("ascii")
    header = read(image, 2)[4:]
    volume = name(header)

    def claim(i, kind, owner="", **fields):
        if not 0 <= i < 280 or blocks[i]:
            raise ValueError(("allocation conflict", i, owner))
        row = blocks[i] = dict(kind=kind, owner=owner, **fields)
        data = read(image, i)
        # Only bytes outside live file extents can enter the layout.
        tail = data[fields.get("used", 0) :].rstrip(b"\0")
        if tail:
            row["preserved"] = tail.hex()
        return data

    def directory(key, prefix):
        chain = []
        while key:
            b = claim(key, "directory", prefix or "/")
            if word(b, 0) != (chain[-1] if chain else 0):
                raise ValueError("broken directory chain")
            chain.append(key)
            for j in range(int(len(chain) == 1), 13):
                e = b[4 + 39 * j : 43 + 39 * j]
                mode = e[0] >> 4
                if not mode:
                    continue
                path = prefix + name(e)
                k = word(e, 17)
                size = int.from_bytes(e[21:24], "little")
                meta = entries[path] = {
                    "type": e[16],
                    "aux": word(e, 31),
                    "length": size,
                    "created": e[24:28].hex(),
                    "modified": e[33:37].hex(),
                    "entry": [key, 4 + 39 * j],
                }
                if mode == 13:
                    ids = directory(k, path + "/")
                else:
                    if mode == 2:
                        index = claim(k, "index", path)
                        meta["index"] = k
                        ids = [
                            index[n] + 256 * index[n + 256]
                            for n in range((size + 511) // 512)
                        ]
                    elif mode == 1:
                        ids = [k]
                    else:
                        raise ValueError(mode)
                    data = b"".join(
                        claim(
                            i,
                            "file",
                            path,
                            offset=n * 512,
                            used=min(512, size - 512 * n),
                        )
                        for n, i in enumerate(ids)
                    )[:size]
                    files[path] = data
                    meta["sha256"] = digest(data)
                meta["blocks"] = ids
                if len(ids) + (mode == 2) != word(e, 19):
                    raise ValueError(path)
            key = word(b, 2)
        return chain

    for i in range(2):
        claim(i, "boot")
    bitmap = claim(word(header, 35), "bitmap")
    directory(2, "")
    for i in range(280):
        if bitmap[i // 8] & (128 >> (i % 8)):
            claim(i, "free")
        if not blocks[i]:
            raise ValueError(("unexplained block", i))
    return {
        "volume": volume,
        "sha256": digest(image),
        "entries": entries,
        "blocks": blocks,
    }, files


def reference(i):
    path = ROOT / "org" / f"ultima_ii_rewrite_disk{i}.dsk"
    data = path.read_bytes()
    if digest(data) != HASHES[i - 1]:
        raise ValueError(path)
    return path.name, data


if __name__ == "__main__":
    out = ROOT / "build" / "extract"
    out.mkdir(parents=True, exist_ok=True)
    versions = {
        tool: subprocess.check_output(
            [tool, flag], stderr=subprocess.STDOUT, text=True
        ).strip()
        for tool, flag in [
            ("python3", "-V"),
            ("a2kit", "--version"),
            ("ca65", "-V"),
            ("ld65", "-V"),
            ("da65", "-V"),
        ]
    }
    (out / "versions.json").write_text(json.dumps(versions, indent=2))
    for i in range(1, 4):
        filename, data = reference(i)
        info, files = inventory(data)
        info["filename"] = filename
        for path, payload in files.items():
            dest = out / str(i) / path
            dest.parent.mkdir(parents=True, exist_ok=True)
            dest.write_bytes(payload)
        rebuilt = pack(info, {p: (out / str(i) / p).read_bytes() for p in files})
        if rebuilt != data:
            raise ValueError(filename)
        print(info["volume"], len(files), digest(rebuilt))
        (out / f"{i}.json").write_text(json.dumps(info, indent=2) + "\n")
