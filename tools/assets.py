"""Lossless text sources. Picture scanlines exclude the interleaved screen holes."""

import re

from disk import ROOT

WIDTH = {"map": 64, "floors": 16, "objects": 32, "font": 8, "table": 16, "player": 16}


def scan(y):
    return (y % 8) * 1024 + (y // 8 % 8) * 128 + (y // 64) * 40


def picture_ranges():
    for y in range(192):
        yield scan(y), 40
    for base in range(0, 8064, 128):
        yield base + 120, 8


def decode(kind, data):
    if kind == "tiles":
        return (
            "\n".join(
                " ".join(data[p : p + 2].hex() for p in range(i, 2048, 128))
                for i in range(0, 128, 2)
            )
            + "\n"
        )
    if kind == "monsters":
        return (
            "\n".join(
                " ".join(
                    f"{data[j]},{data[j + 1] & 31},{data[j + 1] >> 5}"
                    for j in range(i, i + 16, 2)
                )
                for i in range(0, 2048, 16)
            )
            + "\n"
        )
    if kind == "talk":
        return (
            "".join(
                chr(b - 128)
                if 160 <= b < 255 and b != 220
                else f"\\{b:02x}" + ("\n" if b == 0 else "")
                for b in data
            )
            + "\n"
        )
    if kind == "picture":
        return "\n".join(data[p : p + n].hex(" ") for p, n in picture_ranges()) + "\n"
    if kind == "title":
        p, lines = 0, []
        while 0x2000 <= int.from_bytes(data[p : p + 2], "little") < 0x4000:
            end = data.index(0, p + 2)
            lines.append(data[p : p + 2][::-1].hex() + " " + data[p + 2 : end].hex(" "))
            p = end + 1
        return "\n".join(lines) + "\ntail " + data[p:].hex(" ") + "\n"
    width = WIDTH[kind]
    return (
        "\n".join(data[p : p + width].hex(" ") for p in range(0, len(data), width))
        + "\n"
    )


def encode(kind, text):
    if kind == "tiles":
        tiles = [bytes.fromhex(row) for row in text.splitlines()]
        if len(tiles) != 64 or any(len(tile) != 32 for tile in tiles):
            raise ValueError("expected 64 tiles with 16 pairs each")
        return b"".join(tile[i : i + 2] for i in range(0, 32, 2) for tile in tiles)
    if kind == "monsters":
        data = bytearray()
        for point in text.split():
            x, y, pattern = map(int, point.split(","))
            if not (0 <= y < 32 and 0 <= pattern < 8):
                raise ValueError(point)
            data.extend((x, pattern * 32 + y))
        return bytes(data)
    if kind == "talk":
        out = bytearray()
        for token in re.findall(r"\\[\da-fA-F]{2}|.", text):
            if len(token) == 3:
                out.append(int(token[1:], 16))
            elif token == "\\" or not 32 <= ord(token) < 127:
                raise ValueError(token)
            else:
                out.append(ord(token) + 128)
        return bytes(out)
    if kind == "picture":
        data = bytearray(8184)
        for (p, n), line in zip(picture_ranges(), text.splitlines(), strict=True):
            row = bytes.fromhex(line)
            if len(row) != n:
                raise ValueError(f"picture offset {p}")
            data[p : p + n] = row
        return bytes(data)
    if kind == "title":
        *lines, tail = text.splitlines()
        if not tail.startswith("tail "):
            raise ValueError("missing title tail")
        data = bytearray()
        for line in lines:
            address, raw = line.split(" ", 1)
            run = bytes.fromhex(raw)
            if not 0x2000 <= int(address, 16) < 0x4000:
                raise ValueError("title destination outside HGR page 1")
            if 0 in run:
                raise ValueError("zero terminates a run")
            data.extend(int(address, 16).to_bytes(2, "little") + run + b"\0")
        return bytes(data) + bytes.fromhex(tail[5:])
    rows = [bytes.fromhex(line) for line in text.splitlines()]
    if (
        not rows
        or any(len(row) != WIDTH[kind] for row in rows[:-1])
        or len(rows[-1]) > WIDTH[kind]
    ):
        raise ValueError(f"{kind}: expected {WIDTH[kind]} bytes per full row")
    return b"".join(rows)


def identify(disk, path):
    name = path.split("/")[-1]
    if name == "PRODOS":
        if str(disk) == "3":
            return "asm", "src/GALACTIC.PRODOS.s"
        return "system", f"system/{disk}/PRODOS"
    kind = {
        "PLAYER": "player",
        "SHAPES": "tiles",
        "MONSTERS.": "monsters",
        "HTXT": "font",
        "TABLES.903C.OBJ": "table",
        "UL": "title",
        "II": "title",
        "FL": "title",
        "WII": "title",
    }.get(name)
    kind = {"TLK": "talk", "AP": "map", "ON": "objects", "PIC": "picture"}.get(
        name.split(".")[0], kind
    )
    if kind == "map" and name[-1] in "45":
        kind = "floors"
    if kind:
        folder = (
            str(disk)
            if kind in ("talk", "map", "floors", "objects", "player")
            else "shared"
        )
        return kind, f"assets/{folder}/{name.rstrip('.')}.txt"
    return "asm", f"src/{name}.s"


def preview(kind, data, dest):
    if kind == "picture":
        rows = [data[scan(y) : scan(y) + 40] for y in range(192)]
    elif kind == "font":
        rows = [
            data[group * 128 + y : group * 128 + 128 : 8]
            for group in range(16)
            for y in range(8)
        ]
    elif kind == "tiles":
        rows = [
            data[y * 128 + g : y * 128 + g + 16]
            for g in range(0, 128, 16)
            for y in range(16)
        ]
    elif kind == "monsters":
        # Point occupancy only. Preserve all style bits in the text source.
        rows = [bytearray(35) for _ in range(96)]
        for i, offset in enumerate([*range(256, 2048, 256), 128, 192, 224, 240, 248]):
            for p in range(offset, 2048, 2):
                x = data[p]
                if not x:
                    break
                y = data[p + 1] & 31
                col = i % 4 * 60 + x
                if x < 60:
                    rows[i // 4 * 32 + y][col // 7] |= 1 << (col % 7)
    else:
        return
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_text(
        f"P1\n{len(rows[0]) * 7} {len(rows)}\n"
        + "".join(
            " ".join(str(b >> bit & 1) for b in row for bit in range(7)) + "\n"
            for row in rows
        )
    )


if __name__ == "__main__":
    import json

    seen = {}
    for layout in sorted((ROOT / "layout").glob("*.json")):
        disk = layout.stem
        for path, entry in json.loads(layout.read_text())["entries"].items():
            if "sha256" not in entry:
                continue
            kind, source = identify(disk, path)
            raw = (ROOT / "build/extract" / disk / path).read_bytes()
            if seen.setdefault(source, raw) != raw:
                raise ValueError(source)
            if kind == "asm":
                continue
            dest = ROOT / source
            dest.parent.mkdir(parents=True, exist_ok=True)
            content = raw if kind == "system" else decode(kind, raw).encode()
            if kind != "system" and encode(kind, content.decode()) != raw:
                raise ValueError(path)
            if dest.exists() and dest.read_bytes() != content:
                raise ValueError(f"refusing to overwrite {dest}")
            dest.write_bytes(content)
