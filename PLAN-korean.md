# Ultima II for Apple II — Korean implementation plan

Build a Korean edition of the [single-volume rewrite](README.md#boot-from-one-800k-image) for a 128 KiB Apple //e. The [PRD](PRD-korean.md) names Ultima I in its heading and one walkthrough. Its goal, input image and game materials identify Ultima II. Use Ultima I for engineering and language conventions and the Ultima II walkthrough for progression checks.

**Feasibility is conditional.** Disk space looks ample and the game already draws 7×8 cells. The open question is where the decoder, font and currently needed messages can coexist with ProDOS and the game. Start with extraction and English memory measurements. Require a measured fit before committing to the runtime design.

**Stop at any measured RAM or disk shortfall.** Report the failing phase, bank and address range or disk allocation, available capacity, required capacity and exact deficit in bytes or blocks. Include alignment, contiguous-space constraints, peak temporary use, proposed alternatives and tradeoffs. Wait for explicit user confirmation of an alternative before proceeding. Do not silently cut text, reclaim /RAM, change media or raise hardware requirements. Unknown ownership stays unavailable pending investigation.

## Evidence and precedent

Planning checks at `6a94177` used the supplied build and an independent `python3 tools/single.py --output DIR` in a temporary directory.

| Observation | Implication |
| --- | --- |
| Both HDVs contain 1,600 × 512 bytes. Bitmap block 6 has 856 set bits across its first 200 bytes. | 744 blocks used, **438,272 raw bytes free** before new indexes, directories and block rounding. Count again after packaging and saving. |
| Local `build/ultima_ii_rewrite.hdv` SHA-256 is `c4a9943978b19b5bbb1b3ad346afe2c581b97a4c094016d3c761cc8f84afee91`. The fresh build differed at 277 bytes in directory timestamp positions. | Record each input hash. Compare file data, metadata and allocation separately. Pin timestamps for reproducible Korean images. Keep strict English floppy comparisons. |
| [BIOS.SUBS](src/BIOS.SUBS.s) indexes HTXT at $AB00–B2FF by character × 8. All 256 slots together occupy 2,048 bytes. | Preserve Latin, control graphics and tiles. Even replacing the entire table would accommodate only 256 syllables. |
| [Dialogue](docs/assets.md) uses nine PLY and eight SPACE TLK pages of 256 bytes each. | 4,352 bytes of fixed file extents, one page at $4F00 at a time. Spare HDV blocks cannot enlarge that window. |

Follow the [Ultima I Korean release](https://github.com/iolo/apple2-ultima1-disassembly/blob/0ac43c20caafe720c4278531f6dcb1587c143f1e/korean/README.md) and its [plan](https://github.com/iolo/apple2-ultima1-disassembly/blob/0ac43c20caafe720c4278531f6dcb1587c143f1e/PLAN-korean.md). Keep the English disassembly authoritative, generate Korean changes separately, use the same catalog and approval workflow, and test from linked bytes through real boot and saves.

Ultima I used 540 live syllables (4,320 bytes), 16 art-only syllables and 786 linked messages. Its LC bank 2, inactive text rows and $7CA8 placement were specific to that game. Here $7CA8 lies inside ULTIMA.II.OBJ. Even a 1,024-syllable trial font takes only 16 data blocks but needs 8,192 accessible bytes if resident. Neither example establishes the Ultima II requirement. Measure the actual corpus.

All Korean paths and commands below are proposed. Steps 1–3 end with human approval. Steps 4–7 produce and verify the patch.

## 1. Extract, classify and measure the English game

- [ ] Preserve `org/`, the supplied HDV and any played copies. Record tool versions, Apple2TS revision, input hashes and baseline checkpoints in `korean/baseline.json`. Run from the repository root with a fresh output directory.

  ```sh
  python3 tools/verify.py
  python3 tools/single.py --output build/ko-baseline
  python3 tools/replay.py --single build/ko-baseline/ultima_ii_rewrite.hdv
  ```

- [ ] Implement `python3 tools/korean.py extract` against the actual HDV files, [asset codecs](tools/assets.py) and linked listings, including SINGLE_DISK replacements. Reconcile with the [load map](docs/recovery.md) and Apple2TS traces. Classify each destination by actual display mode, including mixed screens. Lock all TEXT output in English, including boot and errors. Exclude the omitted Galactic copier. Inventory HGR artwork separately from dynamic text.
- [ ] Write deterministic `korean/source.jsonl` with stable module/caller or path/table/slot IDs, file offset, runtime phase, original bytes, English, controls, references, window, resume PC and disposition. Keep observed selections in `observed.json` and translations separate. Check these families explicitly.

  | Reader or source | Required checks |
  | --- | --- |
  | [MI.HELLO](src/MI.HELLO.s) title_text, [CREATE](src/CREATE.s) print_form, [STD.SUBS.OBJ](src/STD.SUBS.OBJ.s) $4006 | Three separate inline loops use $FE/FF, stop at zero, force bit 7 and rebuild the return address. Include raw bytes, embedded spacing and tail calls. |
  | [ULTIMA.II.OBJ](src/ULTIMA.II.OBJ.s) say_line | Follow ON actions through npc_dialogue to one-based NUL boundaries. Retain leading zero, $8D, empty slots and opaque tails. Distinguish PLY and SPACE even for TLK.32 and TLK.41. |
  | $9712, direct draw_glyph calls, item lists, STARS.OBJ and END | Trace generated numbers, sex, player name, mutable fields, prompts, signs, key echoes and symbols. Separate displayed words from parser keys, paths and tile indexes. |
  | Intro, PIC assets, map lettering and ending | Record frame, region, source and reachability. Include translatable graphical lettering in review. Explain retained artwork and unused assets. |

- [ ] Repeat extraction, round-trip original bytes, verify all indexes and resume PCs, and reconcile traced output with static sites. Report counts and unresolved sites. A macro count cannot establish coverage.
- [ ] Add `tools/korean_trace.py` to log physical reads, writes, bank switches, stack depth and MLI buffers by phase. Combine traces with fixed ownership in `korean/writes.json`. Include startup, creation, return to menu, play, area changes, dungeon, flight, landing, ending, errors and save/reload. Inspect MI.SYSTEM's $C009/$C008 sequence, BIOS $C081, ProDOS and /RAM ownership. Unobserved writes alone cannot prove a free range.

**Exit** when every candidate has a disposition, the English catalog reproduces its inputs and plausible storage regions have documented owners and lifetimes.

## 2. Translate in context and estimate fit

- [ ] Seed `korean/glossary.md` from the [approved Ultima I glossary](https://github.com/iolo/apple2-ultima1-disassembly/blob/0ac43c20caafe720c4278531f6dcb1587c143f1e/korean/glossary.md). Reuse 그대, 로드 브리티시, 몬데인 and matching equipment and attribute terms. Carry forward concise action messages and speaker registers. Document differences for eras, planets, technology, clues and commands against this release.
- [ ] Draft NFC UTF-8 `korean/ko.jsonl` by ID. Cover shared words, intro and creation, status and commands, combat, shops, dialogue, dungeon, space and ending. Keep English keys, Latin name entry and accepted answers usable. No Korean input method. Preserve puzzle meaning, quantities and directions.
- [ ] Implement `check` for missing, duplicate, stale or locked edits, invalid controls and substitutions. Preview composed messages with longest names, numbers, choices, particles and cursor positions. Measure bytes, cells and window bounds separately. Include scrolling and prompts that share a row.
- [ ] Run a host-only sizing pass before review. Count unique live and artwork-only syllables, encoded payloads, references, indexes and peak simultaneous resources per phase. Flag uncertain sizes explicitly. Apply the capacity stop rule immediately if a deficit is established.

**Exit** with complete drafts, composed previews and a preliminary budget. No game patch yet.

## 3. Request and confirm human review

- [ ] Run `python3 tools/korean.py review` to produce `korean/packet.md` with IDs, English, Korean, screen context, substitutions, art previews and intentional exclusions. Hash source, translation, glossary and packet body in that order as in Ultima I.
- [ ] Ask the user for corrections by ID or explicit approval of the packet digest. Record reviewer, date, decision and SHA-256 in `korean/review.md`. Regenerate and request approval again after covered changes. Block patch builds on missing or stale approval.

**Exit** only with explicit approval of this Ultima II revision. Approval of wording does not authorize a capacity workaround.

## 4. Prove storage and rendering feasibility

- [ ] Reuse Ultima I's pinned GalmuriMono7 source and SIL OFL license after verifying hashes. Subset approved NFC syllables deterministically. Check every pixel against 7×8 bounds, row orientation, bit order and phase. Keep native Latin rows. Emit `glyphs.json`, `glyphs.bin` and a contact sheet. Bake art-only glyphs into reviewed regions.
- [ ] Trial-link a small ca65 reader and renderer. Prefer a resident decoder and font with bounded message pools loaded at existing phase or area transitions. Measure candidate ranges before placement. Account for both intro graphics pages, $4000 shared code during play, $8900 overlays, HTXT, resident loader, stack, zero page, staging buffers and ProDOS. Verify auxiliary ownership and safe bank restoration before counting any auxiliary bytes.
- [ ] Implement `python3 tools/korean.py budget` and emit `build/korean/budget.json`. For each phase and physical bank list half-open ranges, owners, largest contiguous gap, linked sizes, peak load overlap, stack allowance and remaining margin. Count font as 8 × live syllables. Include pool headers, pointers, redirects, scratch space, code and padding. Trial-pack files including allocation overhead and root directory slots.
- [ ] Exercise one intro string, one gameplay inline call and a TLK selection across a bank switch in isolated tests. Verify return PC, cursor, original glyph data, stack, bank state and canaries after drawing and I/O.

**Exit** with measured non-overlapping placement, successful probes and no deficit. A positive disk balance cannot offset a RAM shortfall.

## 5. Integrate readers and graphics

- [ ] Prefer a length-delimited binary pool addressed by source ID. Resolve inline calls by module and caller PC where slots are too short for references. Preserve the original continuation independently of translated length. Intercept before ORA #$80. Keep TLK selection keyed by prefix, area and ordinal so binary operands never enter the NUL scanner.
- [ ] Specify Latin, controls and Hangul ordinals together with a host decoder and 6502 reader. Reject ambiguous, truncated or out-of-range streams and invalid references. Test zero-valued operands and boundary glyph IDs. Leave filenames, command dispatch, player data and ordinary key echoes on their original paths.
- [ ] Feed selected rows into the BIOS drawing path with native wrapping, $87/$88/$8A/$8D handling, odd-column symbols, $DD inverse mask and scrolling intact. Document register, flag, pointer and switch contracts. Restore state before MLI calls and on errors. Reload or invalidate pools after overlay and prefix changes.
- [ ] Compare native execution of every linked message and live glyph with host output. Check HGR bytes, adjacent pixels, cursor, stack, resume PC, bank state and untouched HTXT. Test repeated loads and failure recovery. Re-run the budget on final linked bytes.

## 6. Package the single writable image

- [ ] Add `python3 tools/korean.py build` using [single.py](tools/single.py). Apply verified changes to staged files after SINGLE_DISK assembly. Keep /U2, /U2/PLY and /U2/SPACE, both STARS copies and original loader semantics. Preserve fixed load extents. Leave English build defaults intact.
- [ ] Produce `build/korean/ultima_ii_korean.hdv`, listings, pool map, layout and owner-level change report. Read every file back with a2kit. Verify type, aux, EOF, contents, directory entries, indexes, bitmap and exact 819,200-byte size. Compare two clean builds and rerun English verification.

## 7. Verify gameplay and publish evidence

- [ ] Run `python3 -m unittest discover -s tests -v` and `python3 tools/korean_replay.py`. Extend the [existing replay](docs/replay.md) on disposable SmartPort slot 7 copies. Use the 128 KiB enhanced IIe baseline. Test an unenhanced //e separately before claiming coverage of both.
- [ ] Exercise keyboard boot, menu, creation, movement, Q and cold reload. Separately label injected village, dungeon, Galactic landing and ending scenarios. Add dialogue in both prefixes, repeated overlay swaps, errors and recovery. Match approved glyph rows on the active HGR page, inspect screenshots and verify English TEXT screens.
- [ ] Compare equivalent gameplay state, MLI paths and writes against English. Track timing-dependent differences individually. Test English-to-Korean and reverse reload by transferring only verified mutable files between disposable images, including PLAYER and changed AP/ON files. Check name, position, inventory, quest state and world changes. Never replace the user's played HDV.
- [ ] Record hashes, budgets, test inputs, captures, compatibility results and limits in `korean/evidence/` and `korean/README.md`. Include font licensing, build commands and writable-copy instructions. Distinguish isolated probes, injected states, keyboard play and any physical hardware testing.

**Done** when the approved edition rebuilds reproducibly, fits the target, passes the documented gameplay and save checks, and leaves the English reconstruction verifiable.
