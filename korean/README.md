# Ultima II for Apple II · 한국어판

Build the [approved translation](review.md) for a 128 KiB Apple IIe. The [packet](packet.md) and [glossary](glossary.md) cover the wording. The Korean build uses the English single-volume assembly and leaves the three-disk project unchanged.

![Create a character](evidence/ko-play-40.png) ![Dialogue](evidence/ko-village-80.5.png)

## Build and play

Use the tool versions in [baseline.json](baseline.json), including a2kit, ca65, ld65, Python 3 and Node. Install the TypeScript dependency in a sibling Apple2TS checkout or set APPLE2TS to its absolute path. From the project root, start with an unplayed English build/ultima_ii_rewrite.hdv and a fresh build/ko-baseline directory. If the supplied English image is absent, generate it with python3 tools/single.py. Keep played media outside build/.

```sh
python3 tools/single.py --output build/ko-baseline
python3 tools/korean.py check
python3 tools/korean.py budget
python3 tools/korean.py build
cp -n build/korean/ultima_ii_korean.hdv "$HOME/ultima-ii-play.hdv"
```

Mount the **writable copy** as SmartPort drive 1 in slot 7. Keep the volume name U2. Press Esc then C, enter attributes and a Latin name, and confirm with Y. After creation press Esc to return to the intro, then Esc and P to play. Q saves the character and world. Use a separate fresh copy per character. The commands, answers, name entry and English TEXT screens retain their original keys and encoding.

The 819,200-byte image has SHA-256 `560319be69227f1c746c4211f22f0a6e4d98a494fbbc695c04e10c96f9dfb936`. A second clean build matched byte for byte. Budget performs a trial pack and CPU checks. Build also writes the HDV. Both require approval of the current review digest. The output includes runtime.lst, runtime.map, labels.json, stage/, pool.json, layout.json, changes.json, budget.json, glyphs.json, glyphs.bin and contact.pbm. The packaging pass pins directory dates and checks all 151 files through a2kit and a separate block walker. It checks linked directories, sapling indexes, ownership, bitmap, type, auxiliary address, EOF and payload. Both STARS copies are identical.

```sh
python3 tools/korean.py build --output build/ko-repeat
cmp build/korean/ultima_ii_korean.hdv build/ko-repeat/ultima_ii_korean.hdv
python3 -m unittest discover -s tests -v
python3 tools/korean_replay.py
python3 tools/verify.py
```

## Reproduce the English evidence

Start in the repository root with ca65, ld65, a2kit, Python 3 and Node on PATH. Use the Apple2TS checkout identified in [baseline.json](baseline.json) at ../apple2ts or set APPLE2TS to its directory. Install the worker dependencies there. Keep the supplied unplayed build/ultima_ii_rewrite.hdv in place. Use a fresh build/ko-baseline directory. The commands below regenerate the English evidence, keeping emulator saves on disposable copies.

```sh
python3 tools/verify.py
python3 tools/single.py --output build/ko-baseline
python3 tools/replay.py --single build/ko-baseline/ultima_ii_rewrite.hdv
python3 tools/korean_trace.py
python3 tools/korean.py extract
python3 tools/korean.py check
python3 tools/korean.py review
python3 -m unittest discover -s tests -v
```

The baseline records the reference run at 6a94177. The English floppy comparisons and 118 asset round trips passed. All 132 files on the HDV matched by data, type, auxiliary value and EOF. The fresh volume differed from the supplied image at 554 directory timestamp bytes. The comparison rejects differences outside live timestamp fields, including any allocation change. Both bitmaps report 856 free blocks. Creation and Q on the play route write PLAYER, then AP.20, ON.20 and PLAYER. Cold reload confirms IOLO at (20,21). The other standard routes use injected game state as described in [replay.md](../docs/replay.md).

The probe instruments temporary copies of the Node harness and transpiled memory module. [writes.json](writes.json) records physical page ranges, switch counts, minimum stack pointer, MLI calls and fixed owners. Its first two phases cover the boot and MI.SYSTEM. Later phases start on OPEN, including repeated loads. The minimum S after those two phases was $DE on the victory route. Sampling does not bound worst-case stack use. The observed machine byte $B2 satisfies the MI.SYSTEM test at $2166. The two auxiliary stack-page bytes read back FF FF. The device-list snapshot is 04 E0 60 F1 71 BF and the slot-3 drive-2 vector is $FF00. Neither observation grants permission to reuse /RAM. No auxiliary bytes count toward available memory. Page coverage alone cannot establish ownership.

[observed.json](observed.json) indexes a reader PC and calling JSR in hexadecimal. Additional suffixes give the current TLK page and decimal ordinal, or an item index. The first context gives video switches and six hex bytes for left, right, top, bottom, column and row. BIOS clears HGR while TEXT is still visible, then selects full graphics using $C052, $C054, $C057 and $C050. No observed translated call ran in mixed or TEXT mode. The boot-error fixture renames MI.HELLO only in a disposable root directory. It reaches the TEXT error and continue prompts. The empty-player and used-save routes exercise HGR errors. Other extra routes cover D and both Z panels. The recorded 689 inline returns restored S and resumed immediately after the original NUL. Every observed site resolved, with 171 distinct IDs including selections. Other sites have static evidence only.

## Edit and check

[Source](source.jsonl) is generated. The 1,042 records include 666 review entries, with 331 inline messages, 57 indexed names, 20 local answers, 70 ON-selected lines, 184 map signs and four picture regions. File offsets and PCs are decimal in fields. IDs use hexadecimal PCs, hexadecimal item indexes, decimal TLK ordinals or decimal map coordinates. Raw strings include their NUL. The leading boundary, unselected fragments, empty separators and opaque tails reconstruct each TLK page. References identify callers and readers, split pointer bytes, ON object slots, or artwork coordinates. The two STARS files must match. The English Galactic copier is absent.

The three HGR readers at $6738, $6587 and $4006 take the JSR return address, advance $FE/FF, force bit 7 after testing for zero, then push the address of the NUL for RTS. The $4006 vector jumps to $4080. The other scanner starts at $5AF4 with the pointer already set for pub or oracle answers. The $5AE9 path supplies $4F00 for NPCs. $4012 reads item pointers from $42F2+Y and $432B+Y for indexes $13 through $4B. Player names and numbers stay dynamic. The conditional n at $6422 belongs to the English article before axe. Direct BIOS writes also draw borders, the floor plan and heading symbols.

Edit only the ko field of [ko.jsonl](ko.jsonl) for wording. Each row binds to a digest of its entire source record. CR goes to the next row at the left edge, LF preserves the column, and BEL rings. Prices, names and equipment are separate calls. The host checks 173 compositions, including cursor positions, maximum fields and scrolling. The status inventory preview packs translated widths. The build updates the BIOS width estimates at $A0E1 and $A0EA. The preview PNGs decode original HGR bytes and static map tiles without color or moving objects. Map lettering is drawn over the viewport. AP cells and collisions retain their English values.

Review hashes concatenate source.jsonl, ko.jsonl, glossary.md and the packet body before inserting the digest line. The packet includes PNG hashes. The build and budget entry points enforce freshness and explicit approval. Changes to covered material require a new review.

## Linked layout and reader

[estimate.json](estimate.json) records the pre-review sizing model. The final [budget](evidence/budget.json) gives half-open ranges, phase ownership, fixed pool usage and gaps. Unknown space stays reserved. The placement uses the application memory and LC bank 2 areas in the [ProDOS Technical Reference, figure 5-1](https://prodos8.com/docs/techref/writing-a-prodos-system-program/). All auxiliary memory, /RAM, LC1, the shared high bank and the QUIT area remain reserved.

| Resource | Inclusive placement | Bytes |
|---|---|---:|
| KO reader, installer and drawing hooks | Main $A120–A55F | 1,088 |
| Scratch including eight glyph rows | Main $A560–A577 | 24 |
| 44 split pointers and shared records | Main $A578–A7F2 | 635 |
| Margin before UPDATE | Main $A7F3–A8FF | 269 |
| Glyphs 0–383 | LC2 $D400–DFFF | 3,072 |
| Glyphs 384–511 | Main $B300–B6FF | 1,024 |
| Glyphs 512–547 | Main $9500–961F | 288 |
| Font stage before HGR initialization | Main $2000–311F | 4,384 |
| One TLK and one sign page | Main $4F00–4FFF and $8700–88FF | 768 |

The [GalmuriMono7 source and hashes](font/source.json) are pinned at 71e1cacf1437a11220307120e63e30bc275312d4 under the [SIL Open Font License 1.1](font/LICENSE.txt). Keep the license with the font and derived subset. Each syllable uses eight top-down rows with bit zero on the left. There are 523 dynamic syllables and 25 additional sign syllables. All picture syllables occur in this set. The art pass changes only the reviewed rectangles in decoded pictures and re-encodes the sparse II stream. English HTXT stays intact.

MI.HELLO loads KO and the installer loads HTXT, BIOS and KO.FONT before either HGR page is needed. A second intro after CREATE repeats installation. The staging copy and destination coexist during installation. Play replaces page two with shared code, caches and data. The $8900 overlays share no bytes with the sign area. The largest TLK uses 183 of 256 bytes and the largest sign page uses 408 of 512. The disk uses 776 blocks including 32 additional blocks and leaves 824 free after saving. The root has 24 vacant entries.

[The reader](runtime.s) takes a byte count followed by a binary payload. Zero as the count introduces a second byte plus 256. Bytes $20–5F and BEL, LF and CR feed native $9712 with bit 7 set. Bytes $60–FD select ordinals 0–157. FE and FF take an unrestricted low byte added to 158 and 414 respectively. The host round-trips all payloads. Invalid controls, truncated pairs, bad ordinals and invalid selectors fail validation or set the native invalid flag. Native backspace and odd-column symbols retain their direct BIOS paths.

An inline JSR is followed by its original span including the old NUL, then the record or a redirect index. Zero span selects the 443-byte CREATE form. The reader patches the stacked continuation independently of the payload, preserves X, restores saved processor status before returning Y and A zero with Z set and N clear. It uses self-modifying operands in main RAM and requires the game's single-threaded calling convention. The glyph hook reserves $7F, copies eight rows with interrupts masked, and restores ROM reads and disabled LC writes via $C082 before returning to BIOS. The BIOS retains window wrapping, inverse masks and scrolling. The sign hook saves $FE/FF, cursor and mask and clips against the wrapped viewport and cached letter tiles.

Area selection invalidates the previous pair first. Both pages carry region, location and a PLY/SPACE flag. The five one-based TLK offsets start after the tag. Each sign row carries span, y, x, count, then tile selectors and optional pairs of glyph addresses. Failed area reads or tag mismatches leave the pair inactive and wait for a key to retry. Startup retries a failed runtime or font load. Use verified media. The loader trusts packaged file extents and internal sign pointers, and persistent media errors can leave it retrying.

## Verification scope

[Replay results](evidence/results.json) record event durations in millions of cycles, ROM and disk hashes, normalized MLI operations, state differences and [capture hashes](evidence/). The CPU harness runs every linked message (478), sign (184) and glyph (548) in isolation. It checks HGR bytes including untouched neighbors, caller continuation, stack canaries, bank restoration, cursor, HTXT, invalid streams and bottom-window scrolling. The isolated minimum S was $ED starting at $FD. These probes and replay samples do not prove the worst possible stack depth.

* **Keyboard** runs create IOLO, move from (20,20) to (20,21), save, and cold boot on enhanced and unenhanced Apple2TS IIe models. Both show the two stats panels. Demo, empty player and used-save tests run on the enhanced model. A missing MI.HELLO fixture produces identical English TEXT memory in both editions.
* **Injected** runs set positions, equipment, actor proximity or the ending entry PC. They exercise village dialogue, dungeon torch use, STARS, Galactic landing, Mars dialogue and signs, return to Earth and the ending. The two Mars routes position the landing cursor just before grass and press a key through the game. One recovery run corrupts the TLK tag in memory once and checks the second read and subsequent dialogue. The replay compares approved rows on the active HGR page. Captures show monochrome pixels without composite color simulation.
* **Save exchange** tests change a tile, an object target, torch count and ring eligibility in RAM before Q. Only PLY/PLAYER, PLY/M/AP.20 and PLY/M/ON.20 move between disposable volumes. Both directions preserve the name, position, inventory, quest flag and world markers on cold boot. This covers area 20. Other played areas may contain additional mutable files.
* **Timing** differs at equal cycle counts. Results list English then Korean bytes at hexadecimal offsets. PLAYER $1E/$1F track food, $2A encounter generation and $39 the gate timer. ON $1F/$3F/$9F track the last actor's coordinates and underlying tile. The moving landing cursor and ending animation also have different sampled coordinates. MLI comparisons omit added KO resource reads and retain the English prefix, open and write sequence.

The final run passed 27 sessions and 26 glyph-matched captures. Physical hardware and an uninterrupted start-to-finish playthrough remain untested.
