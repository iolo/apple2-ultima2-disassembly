# Ultima II for Apple II — disassembly and rebuild plan

Recover the **rewrite edition supplied in `org/`** for educational study.
Deliver annotated 6502 source, editable assets with lossless encoders, and
a scripted build of all three disks. Aim for byte-identical images. Report
source coverage, disk equality, and observed gameplay separately.

## Implementation status

The [build and verification guide](README.md) links to the source map, formats,
coverage and [replay evidence](docs/replay.md). Checks below refer to this
specific release. Unknown bytes and state-assisted scenarios are recorded
separately. A complete semantic review remains open.

## Baseline

Each image is 143,360 bytes. Read-only inspection with `a2kit catalog -d IMAGE`
and `a2kit catalog -d IMAGE -f M` on disks 2 and 3 found these ProDOS volumes.

| Image under `org/` | Volume | Starting points |
| --- | --- | --- |
| `ultima_ii_rewrite_disk1.dsk` | `/ULTIMA2` | `MI.SYSTEM`, `MI.HELLO`, `CREATE`, `ULTIMA.II.OBJ`, shared routines and seven `PIC.*` files |
| `ultima_ii_rewrite_disk2.dsk` | `/PLAYER` | `PLAYER`, `END`, `TLK.*`, and 20 pairs of `M/AP.*` and `M/ON.*` |
| `ultima_ii_rewrite_disk3.dsk` | `/GALACTIC` | `STARTUP`, `PRODOS`, `TLK.*`, and 21 pairs of `M/AP.*` and `M/ON.*` |

Reference SHA-256 values from `sha256sum org/*.dsk` in disk order

```text
3fb755d0c300a3ea18a8c059e7f0d5e75d3ec5026c2d7c00b4658d9ac7fc0329  org/ultima_ii_rewrite_disk1.dsk
3810043ada8dd16c1f341835d423054c8cb8366c8fce054174c4e112144138de  org/ultima_ii_rewrite_disk2.dsk
743e2c2cd147956d2b539050313a951fde1105d30f9cefa137b790f1dfdc64c6  org/ultima_ii_rewrite_disk3.dsk
```

Keep `org/` unchanged. Use disposable copies for boots and saves. Consult
the rewrite manual, reference card, and map for terminology and test routes.
Use the PRD's earlier projects for tooling ideas. Check walkthrough claims
against this edition, especially since the first link names Ultima I.

## Milestones

### 1. Inventory the disks and reproduce the baseline

- [x] Write a Python inventory tool that verifies the image hashes, records
  tool versions, and extracts every file recursively with its volume, path,
  type, auxiliary value, length, timestamps, block list, and payload hash.
- [x] Establish image sector order and map each of the 280 blocks per disk.
  Account for boot blocks, directories, bitmap, index blocks, file contents,
  slack, and free space. Flag overlapping allocations and unexplained bytes.
- [x] Compare repeated names such as `SHAPES`, `DNGDRAW.OBJ`, and `STARS.OBJ`
  before sharing payloads. Investigate both `PRODOS` files independently.
  Disk 1's is 15,485 bytes and disk 3's is 4,608 bytes.
- [x] Repack extracted files and recorded layout into empty images. Require
  three exact matches before replacing payloads with assembled source.
  This test establishes that the packer preserves the original layout.

### 2. Trace startup and establish the memory map

- [x] Record a reference boot with Apple2TS or MAME. Save the machine model,
  ROM identity, drive setup, input sequence, disk prompts, and checkpoints.
  Check disk 3's startup behavior independently.
- [x] Trace the boot handoff, file opens, reads, writes, and transfers of
  control. Identify the roles of `MI.SYSTEM`, `MI.HELLO`, `BIOS.SUBS`,
  `STD.SUBS.OBJ`, `CREATE`, and `ULTIMA.II.OBJ` from observed calls.
- [x] Document file offsets, loaded ranges, entry points, banks, zero-page
  use, relocation, and code overwritten between phases. The catalog suggests
  `$8900` for `DNGDRAW.OBJ`, `STARS.OBJ`, and `END`. Verify which module is
  resident at each call before assigning symbols.

**Exit check** — Follow a reproducible path from boot to the first interactive
screen and identify the disk bytes behind each game entry point on that path.

### 3. Establish a repeatable source recovery workflow

- [x] Start with one traced routine in the startup path. Use da65 for a
  draft listing, then write curated ca65 source and an ld65 layout. Compare
  the assembled range with its original bytes and rebuild the containing disk.
- [x] Expand through the loader, shared I/O, character creation, main command
  loop, movement, encounters, dungeon rendering, space travel, and ending.
  Follow calls and dispatch tables. Identify inline parameters, embedded
  strings, data tables, and self-modifying operands before decoding further.
- [x] Name routines and state from evidence. Comment inputs, outputs, flags,
  side effects, and non-obvious decisions. Link each module to its disk path,
  runtime context, and relevant trace or caller in `docs/`.
- [x] Compare each module on every change. Track unresolved ranges by offset
  and size. Identify any external system components explicitly and keep
  temporary binary fallbacks out of the completed game source.

**Exit check** — Every game executable builds from reviewed source. A coverage
report distinguishes instructions, understood data, and unexplained bytes.

### 4. Recover assets alongside their readers

- [x] Trace how the game selects and indexes the 4,096-byte `AP.*` files,
  256-byte `ON.*` files, `TLK.*`, and `PLAYER`. Document field meanings,
  text encoding, control bytes, and changes made by saves.
- [x] Decode `SHAPES`, `MONSTERS.`, `HTXT`, and `PIC.*` using the drawing
  routines. Explain the 8,184-byte picture lengths before filling any gaps
  in previews. Preserve original packing, phase bits, and unused fields.
- [x] Locate sound generation and distinguish stored sequences from timing
  implemented in code. Document the routines and extract any sound data.
- [x] Store editable representations in `assets/` and codecs in `tools/`.
  Generate previews separately. Test decode → encode equality for every
  asset and a controlled edit per format that reaches the rebuilt disk.

**Exit check** — Unedited assets reproduce their exact payloads. Demonstrate
a visible text or graphics edit in the emulator, then revert the test edit.

### 5. Verify the independent build and gameplay

- [x] Provide a single build command, proposed as `python3 tools/build.py`.
  Assemble `src/`, encode `assets/`, and use manifests in `layout/` to write
  three images under `build/`. Document tool versions and any required
  system binaries or preserved non-game bytes.
- [x] Build twice in clean directories with `org/`, extraction caches, and
  prior outputs unavailable. Compare the two runs, then verify against
  the originals separately. Report differing offsets by disk, block, file,
  and owner. Explain any remaining differences before claiming equivalence.
- [x] Replay the reference inputs on fresh copies of the rebuilt images.
  Compare startup, character creation, movement, dialogue, dungeon entry,
  disk changes, space travel, save/reload after restart, and ending. Record
  which scenarios ran, the image hashes, and any differences or untested paths.
- [x] Publish build and verification instructions in `README.md`, with the
  memory map, asset formats, coverage report, and reproducible emulator
  scenarios in `docs/`. Keep generated listings, traces, and test saves
  separate from maintained source.

**Completion** — A reader can trace a gameplay action to documented source,
change an asset, rebuild all three volumes, and reproduce the verification
results. Claim byte identity only for disks matching the baseline hashes.
