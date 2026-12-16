# Ultima II for Apple II · rewrite edition

This reconstruction builds the three supplied 143,360-byte ProDOS disks. Two isolated builds matched each other and all three originals, including the unused space. Twelve distinct files assemble from ca65 source, including the small GALACTIC system loader. The larger ULTIMA2 ProDOS system remains a 15,485-byte dependency in `system/1/PRODOS`.

## Build and compare

Run from the project root with Python 3.10+ and cc65's `ca65` and `ld65` on PATH. No Python packages are required. Tested with Python 3.14.4 and cc65 V2.19 revision a162565ec.

```sh
python3 tools/build.py
python3 tools/verify.py --compare build
python3 tools/verify.py
```

The first command needs only `src/`, `assets/`, `tools/`, `system/` and `layout/`. It writes `build/ultima_ii_rewrite_disk{1,2,3}.dsk`, module listings and binaries, monochrome PBM previews and a coverage report. Use `--strict` to reject any altered payload or image and `--output DIR` to change the destination.

The second command reports differences against `org/` by offset, block and owner. The third runs two strict builds in fresh temporary trees, compares the results, then reads the originals, checks all 840 block allocations, and exercises 118 asset round trips and edits in 11 formats. The baseline digests are in [PLAN.md](PLAN.md) and [the replay receipt](docs/replay-hashes.json).

For an independent extraction, install a2kit (tested with 4.5.0) and da65, then run `python3 tools/disk.py`. It verifies hashes and writes catalogs, raw files, versions and regenerated manifests under `build/extract/`. It also repacks the extraction without assembly. Optional `python3 tools/assets.py` after extraction restores missing asset sources and refuses to replace differing files.

## Boot from one 800K image

With a2kit 4.5.0 and the normal build tools on PATH, run the following.

```sh
python3 tools/single.py
```

Copy `build/ultima_ii_rewrite.hdv` to a writable location outside the build directory before playing. The build replaces its output. Each copy holds one character and that character’s world changes. Mount the copy as SmartPort drive 1 (tested in slot 7 on an enhanced IIe in Apple2TS) and boot it. Press Escape to reach the menu and choose C to create a character. After saving, press Escape to return to the intro, then Escape and P to play. Keep a fresh copy for a new character.

The raw image has 1,600 ProDOS blocks of 512 bytes. Keep the volume name `U2`. The program runs from the root, with Player files in `/U2/PLY` and Galactic files in `/U2/SPACE`. The [layout guide](docs/recovery.md#single-volume-layout) explains how the new paths fit the original code. Only the separate Galactic floppy copier and its custom boot loader are omitted. The original three-disk build remains available.

To test a fresh image with the Apple2TS setup below, run `python3 tools/replay.py --single build/ultima_ii_rewrite.hdv`. It boots an in-memory copy and checks creation, movement, save and reload, village, dungeon, Galactic landing and ending routines. The later scenarios use injected states.

The [Korean edition](korean/README.md) has a separate build, translation catalog, approved wording and Apple2TS replay results.

## Try an edit

In [TLK.21](assets/2/TLK.21.txt), replace `Grendel` with `Visitor`. Run `python3 tools/build.py --output build/edited`. Only the Player disk should change. Use that disk for character creation, since a previously saved disk contains its own dialogue. Restore the seven letters and run the strict build. Keep encoded file lengths fixed. Resizing files or shifting code can break the recorded allocation or absolute references.

## Trace and replay

With a local [Apple2TS](https://github.com/ct6502/apple2ts) checkout and its TypeScript dependency installed, run the following after an unmodified build. The default checkout is a sibling named `apple2ts`.

```sh
APPLE2TS=/path/to/apple2ts python3 tools/replay.py
```

The harness boots disposable media, compares original and rebuilt runs, and tests the dialogue edit in a temporary copy. [Scenarios and limitations](docs/replay.md) distinguish keyboard play from injected test states. This is not a complete playthrough.

Start with [the memory map and source guide](docs/recovery.md) to follow a southward step from keyboard to disk. [Asset formats](docs/assets.md) covers graphics, maps, saves, dialogue and sound. [Coverage](docs/coverage.json) counts emitted bytes. There are still 140 unclassified bytes in game modules and 1,249 in the GALACTIC system program. Many numeric labels and field meanings remain provisional.
