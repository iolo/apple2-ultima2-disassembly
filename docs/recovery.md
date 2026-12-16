# Disk ownership and source guide

## File offsets to disk offsets

Each of [1](../layout/1.json), [2](../layout/2.json) and [3](../layout/3.json) has an entries object keyed by volume-relative path. Timestamps retain the four ProDOS date/time bytes in disk order. Type and aux are integers. The entry pair gives directory block and offset. The file block list excludes the sapling index. In an index, low bytes occupy the first 256 positions and high bytes the second 256.

For file offset f, select block b = blocks[f // 512]. Divide b by 8 for track and remainder. The remainder chooses a pair in DOS image order `(0,14) (13,12) (11,10) (9,8) (7,6) (5,4) (3,2) (1,15)`. The second sector starts at byte 256 within the block. The absolute image offset is track × 4096 + sector × 256 + f % 256. This places the block 2 header at $0B04. Bitmap bits are read most significant first. A set bit claims a free block. A second claim or unclaimed block fails inventory.

| Volume | Boot | Directory | Bitmap | Index | File | Free | Slack bytes inside file blocks |
|---|---:|---:|---:|---:|---:|---:|---:|
| ULTIMA2 | 2 | 4 | 1 | 22 | 234 | 17 | 4,454 |
| PLAYER | 2 | 8 | 1 | 24 | 207 | 38 | 8,260 |
| GALACTIC | 2 | 8 | 1 | 27 | 225 | 17 | 8,041 |

The packer starts from zeros. Each block's preserved hex begins **after** its live bytes, with trailing zeros implicit. Boot sectors, metadata, slack and free space remain opaque at the byte level. All regular file bytes come from the build. Directory fields in the catalog describe the preserved records. They are not a filesystem editor.

SHA-256 comparison permits one source each for SHAPES and DNGDRAW.OBJ on all three volumes, and MONSTERS. and STARS.OBJ on 2 and 3. TLK.32 and TLK.41 differ by volume. The two PRODOS files have different entry signatures and loading protocols.

## Single-volume layout

[The optional 800K build](../tools/single.py) stages the three standard images under `build/single/`. It creates a fresh ProDOS filesystem with a2kit and reads each file back to verify its type, auxiliary type, length and data blocks. The HDV uses linear block order, so block *b* begins at byte *512 × b*. The allocation table above and the baseline hashes apply only to the three floppy images.

| Source volume | HDV destination | Contents |
|---|---|---|
| `/ULTIMA2` | `/U2` | Boot system, launcher and program files |
| `/PLAYER` | `/U2/PLY` | Character, writable world files and overlays |
| `/GALACTIC` | `/U2/SPACE` | Off-world files and overlays, excluding the copier’s PRODOS and STARTUP |

The build defines `SINGLE_DISK` when reassembling CREATE, BIOS.SUBS and both copies of STARS.OBJ. The Player and Galactic prefixes retain their original lengths, so relative names such as `M/AP.10` still resolve to separate files. CREATE follows the shorter `/U2` string with five NOPs to preserve the carry flag from SET_PREFIX and the addresses that follow. If a character already exists, Escape returns to the menu without replacing it.

## Runtime addresses

The table uses inclusive ranges. Main RAM is the default. For a direct load, subtract the start address to get a file offset. The first data block is listed in volume order. Use `build/modules/NAME.lst` for address-to-source lookup. Each assembly unit is independently linked as raw bytes. Multiple .org sections change the assembler PC while output remains contiguous.

| Disk / file | First block | Address | Evidence and lifetime |
|---|---:|---|---|
| 1 PRODOS | 7 | $2000–5C7C | Boot sector code at $0801 leads to JMP $2006. The system searches for a .SYSTEM and hands off at $2000. System services remain accessible via $BF00. |
| 1 MI.SYSTEM | 39 | $2000–268B | JMP install at $2088. ROM MOVE copies +$1F5..28B to $0100–0196 and +$28C..68B to $B700–BAFF. The launcher at $015E is file +$253. The resident API survives HGR page 1 taking over $2000. |
| 1 MI.HELLO | 44 | $6000–723C | Entered from the launcher. Loads HTXT at $AB00–B2FF, BIOS.SUBS at $9700, and TABLES.903C.OBJ at $903C–94FF. ESC reaches menu $6245. |
| 1 BIOS.SUBS | 256 | $9700–A11F | Intro JSR $971B initializes the window, page 1 and graphics. $9724 polls and $970C waits. $9727 retries the Player prefix. |
| 1 CREATE | 68 | $6000–663C | C at $638F chains over the intro. On success it reloads MI.HELLO after ESC. |
| 1 STD.SUBS.OBJ | 55 | $4000–4AE2 | P at $6399 replaces the intro's second HGR page with shared routines. $4006 prints inline text and $4015 resolves a map cell. |
| 1 UPDATE.OBJ | 62 | $A900–AAA2 | Main code calls $A900. $4B00 and $4C00 hold current and prior viewport data. |
| 1 ULTIMA.II.OBJ | 73 | $5000–8688 | Chained after SHAPES. Replaces menu, CREATE and some title buffers. Calls $9727 and loads PLAYER. |
| 1/2/3 DNGDRAW.OBJ | 63/231/239 | $8900–9014 | Loaded before play, called from $58E9. Entry A5 02 85. Reinstalled after flight. |
| 2/3 STARS.OBJ | 236/244 | $8900–906A | prepare_launch loads this file. JSR $8900 at $7B55 sees 20 F9 8B. Its tail overlaps the first 47 bytes of the earlier tables. |
| 2 END | 241 | $8900–8A3B | $705F chains END, entry 20 06 40. Loads AP.30 and loops at $8A1F. |
| 3 PRODOS | 249 | $2000–31FF | [Custom loader](../src/GALACTIC.PRODOS.s) copies +$200..11FF to $D000–DFFF using $C08B twice. $D158 reads the root. $D18D jumps through $62/63 to STARTUP. |
| 3 STARTUP | 259 | $0800–0D16 | JMP $0B7B draws the scenario copier. Its batch loops select language-card RAM for $D024/$D027 and restore ROM via $C081. The inline word points to the block number at $00. |

MI.SYSTEM makes calls through $BA1A. The caller's return address identifies three inline bytes after JSR $BF00. In the log, command C6 selects a prefix, C4 gets file info, C8 opens, D1 obtains EOF, CA reads, CB writes, D0 sets EOF and CC closes. READ and WRITE parameter bytes 2–3 give the buffer and 4–5 give the count, little endian. The trace samples before entry, so the transferred count may be stale. $B703 takes a zero-terminated path, $B706 prepends a destination word, $B709 prepends address and length, $B70C chains a file and $B70F changes prefix. capture_call and next_inline alter operands to consume those parameters. The loader on disk 3 uses its own sector I/O instead.

## Follow a step

In [ULTIMA.II.OBJ.s](../src/ULTIMA.II.OBJ.s), wait_command at $50F6 tests bit 7 of $C000. process_key calls $9736 to acknowledge and normalize the latch, then stores it at $4E27. Slash ($AF) reaches south at $5194, file +$194. INC $01 tentatively moves the player. A comes from $14, the southern tile cached by [UPDATE](../src/UPDATE.OBJ.s) before drawing the avatar. test_terrain at $69C7 returns zero to allow the step. Otherwise DEC $01 rolls it back. The trace shows (20,20) becoming (20,21).

Letters take a separate path. dispatch subtracts $C1, doubles the result and patches $5234/35 from commands at $5236. Q reaches cmd_quit and save_area. The object loop uses X as a slot, $17/18 as deltas and $FA to preserve the slot. nearby_check tests both distances and a random threshold before dispatch by tile. random_byte uses $DE/DF and incoming carry. $20–25 hold window bounds and cursor coordinates. $F4/5 are map inputs, $06/7 return the cell pointer, $FE/FF walk inline strings. These addresses are reused by phase, notably $02/03 for dungeon facing and $FB for torch time.

## What coverage measures

The first draft was made with `da65 -S 0x2000 build/extract/1/MI.SYSTEM > build/draft.s`. The maintained units follow branches, dispatch words, phase-specific origins and inline argument lengths. Generated lists and runtime traces stay in build/. Labels of the form Lxxxx preserve addresses whose precise role needs more work.

[Coverage JSON](coverage.json) records decimal file offset/length pairs. Across the eleven distinct non-system units there are 19,657 bytes represented by instructions, 13,235 by classified data and 140 unresolved. STD.SUBS.OBJ +$394 is a lone FF and +$69C has seven bytes resembling an incomplete routine. BIOS.SUBS +$37C contains 132 zeros before the page-aligned delay routine. The GALACTIC system unit adds 3,183 instruction bytes, 176 classified data bytes and 1,249 unresolved, including old contents of buffer pages and unused tails. ULTIMA2 PRODOS is outside these totals.

The counter follows emitted ca65 listing rows. Directives and high_text count as data, including opcode bytes used for overlapping instruction paths. A question mark immediately after the comment delimiter flags unresolved bytes. This measures source classification, not dynamic execution or a complete semantic review. The roles of some parameters, inactive branches and residual bytes still need evidence.
