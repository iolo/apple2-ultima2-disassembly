# Editing the rewrite assets

[tools/assets.py](../tools/assets.py) is the inverse codec for each text format. File names under assets/2 and assets/3 are volume-specific. AP and ON live inside M on disk. Shared sources stay under assets/shared. The ProDOS name MONSTERS. ends in a dot. All addresses below are hexadecimal, lengths and dimensions decimal.

## Maps, objects and speech

The Earth map in the paper reference shows gates linking eras. The signs in cmd_enter give the game's labels for the first five regions, from Legends through 2112 AD. Index the actual files by the two digits written by load_area, rather than inferring a suffix from a geographical name. It adds $30 to $4E13 and $4E14, patching $674F/50 and $675A/5B. The same digits select TLK via $6776/77. Prefix changes distinguish matching names on PLAYER and GALACTIC.

* AP is 4096 bytes at $1000. For surface locations each text row holds 64 hex cells, west to east. [lookup_tile](../src/STD.SUBS.OBJ.s) computes $1000 + 64y + x. UPDATE converts a cell to a tile offset with (cell >> 1) AND $FE. The high bit in its temporary viewport marks cells it can skip. In AP.20, cell (25,5) holds $24, so $12 reaches the dungeon branch after conversion. Cell (38,46) holds $14 for the village. Coordinates are zero-based.
* Suffixes ending in 4 or 5 are towers and dungeons. Each 16 rows of 16 bytes form a floor. [floor_cell](../src/DNGDRAW.OBJ.s) uses $1000 + 256 × $F6 + 16y + x. sample_depths saves the high nibble for geometry and the low three bits for the monster index.
* ON is a page at $4D00. Each text row is a 32-slot column of the same records. Rows start at offsets $00 X, $20 Y, $40 combat strength/HP, $60 active tile, $80 underlying map cell or dungeon floor, $A0 action, $C0 and $E0 alternate X/Y. Interpretation varies with actor type. find_object scans from slot 31 down, using X=0 for a miss. In ON.21 slot 8 has action $81. transact dispatches values at least $80 to npc_dialogue, which subtracts $80 before calling say_line.
* TLK is 256 bytes at $4F00. Printable characters encode as ASCII with bit 7 set. A backslash and two hex digits specify a literal byte. Physical line breaks are for editing. Preserve the leading \00, the NUL separators, \8d carriage returns and trailing bytes. say_line counts boundaries from one, then sends bytes through $9712 until the next zero. Changing a line length requires adjusting padding and keeping the 256-byte total. Preserve the number and order of messages.

## PLAYER and persistence

The supplied PLAYER is an empty 256-byte page. Each text row holds 16 bytes. CREATE checks byte zero and rejects a used page. The keyboard route in [replay.md](replay.md) used 15 for all six BCD attributes, male, human and fighter. The saved name begins C9 CF CC CF 00. Decimal-mode bonuses yielded strength $35 and intelligence $20.

| Offset | Meaning and evidence |
|---|---|
| $00–0F | High-bit name area. CREATE limits input to 12 characters. |
| $10–12 | Sex key, class index and race index. The avatar calculation doubles class and adds $78. |
| $13–14 | Region and location. Start at 02 00. Locations 1 through 5 are village, town, castle, tower and dungeon. |
| $15–1A | Strength, agility, stamina, charisma, wisdom, intelligence in form order. |
| $1B–23 | HP, food, experience and gold. show_stats uses $1B/1C, $1D/1E, $20/21 and $22/23. Food arithmetic also uses $1F. |
| $24–25, $27 | Saved X/Y and latest normalized command. |
| $2C, $2E | Launch survival check requires at least 5 at $2C. Ignite consumes one torch at $2E. |
| $33–35, $37 | Launch flag and departure X/Y, then planet index at $37. |
| $38–39, $AF | Gate pair offset and counter, then BCD rocket fuel at $AF. |

Q requires outdoors, Earth and an avatar on foot. save_area writes AP, ON, PLAYER in that order. In the recorded run the post-creation and post-Q RAM pages differed at $1D–1F (04 00 00 to 03 99 51), $25 (14 to 15), $27 (00 to D1) and $39 (00 to FB). Time continues between writes and snapshots. Reload independently checked the name and position. Fields without verified semantics remain byte-editable.

## Display data

* PIC files use the native HGR order at $2000. For a visible line y the offset is (y mod 8) × 1024 + (floor(y/8) mod 8) × 128 + floor(y/64) × 40. The first 192 text rows contain the 40 visible bytes each. The next 63 rows hold eight hole bytes each. The last visible byte is at offset $1FF7. The final eight-byte hole is absent, so 7680 + 504 = 8184 bytes. No visible dots need filling. The intro demo references OUT, TWN, CAS, DNG, SPA and MIN. No matching RUS call was identified.
* HTXT contains 256 glyphs, one row of eight bytes per glyph. draw_glyph in BIOS.SUBS multiplies the character by eight, adds $AB00, and patches an absolute indexed load. The catalog gives $5000 but the caller overrides it. Below $20 it can choose the next glyph on an odd column. The inverse flag changes the XOR mask.
* SHAPES has 64 tiles, one line each. Each of the 16 four-digit groups is a left and right HGR byte in display order. The original address is $0800 + 128 × row + 2 × tile + side. draw_row patches its source page and operand low bytes to select each pair.
* MONSTERS. replaces SHAPES at $0800. Each decimal x,y,style triple becomes x and (style << 5) OR y. A zero x ends a drawn list. Every unused pair is retained. draw_monster selects page $08 + monster at distance one. More distant figures use offsets $80, $C0, $E0, $F0, $F8 and $FC in page $08. monster_square scales coordinates by four. $8E65 selects solid, alternating, phase-set or erased dots. The preview shows point occupancy for seven near lists and five nonempty far lists.
* UL, II, FL and WII load at $1000, $1A40, $8000 and $8C00. Each line contains a destination address followed by nonzero bytes. The encoder stores the address little endian and appends a zero. xor_runs stops at a destination with high byte zero. The tail line preserves that sentinel and all residue. The moving logo is embedded separately at MI.HELLO +$908, 108 rows of 20 bytes, read by draw_logo.
* TABLES.903C.OBJ is a hex stream. $903C starts bit masks, $9154 byte positions, $927D and $933D reversed HGR row addresses, $93FD phase positions modulo seven. MI.HELLO uses the row arrays. STD.SUBS.OBJ has its own display tables starting around $473C.

PBM previews read bits 0–6 left to right. Bit 7 remains in the editable byte and affects phase on hardware. The previews omit artifact color. The build and replay checks compare bytes independently of the previews.

## Sound

The speaker toggles on accesses to $C030. Search for speaker in src/. For example, [STD.SUBS.OBJ](../src/STD.SUBS.OBJ.s) $4449 wraps sound_sweep at $4453. The caller supplies $FC/$FD. Two countdown loops use $44BC/BD and exchange delay counts over the sweep. MI.HELLO $67D1 has a related effect and draw_logo gates clicks on the pseudo-random value. The loader error sound at $B9EA alternates ROM delays. STARS also clicks in its rendering loop. These timings and constants remain editable in assembly. No separate sampled audio or verified note stream was found. The tests do not measure audible fidelity.
