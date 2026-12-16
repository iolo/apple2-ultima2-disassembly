# Apple2TS verification

Use `python3 tools/build.py --strict`, then `python3 tools/replay.py`. The test uses the local TypeScript worker directly via Node, adapting the emulator bridge and cycle stepping from the earlier apple2-ultima1-disassembly project. It does not launch an interactive server. Set APPLE2TS to the checkout directory if needed.

Tested on Node 26.15.0, Apple2TS 3.8.0 checkout 889e54b9, enhanced IIe (APPLE2EE), Disk II slot 6, game in drive 1 and Player in drive 2. Slots 4 and 5 are disabled. The $D000–FFFF ROM slice SHA-256 was `68fada1511919d3dc9e884231c5fd6974ec41de447f3196e3a58ffcad4e1bb9a`. The host random stream starts at 1986. The harness steps instructions and updates vertical blank every 17,030 cycles. Cycle schedules are emulator-specific.

Each invocation prints a new directory below build/replay/. The [recorded hashes](replay-hashes.json) include all input image digests, MLI logs, trace files, 64 KiB RAM snapshots, screens and saved WOZ media. The script compares each session's outputs between fresh original and rebuilt runs. The saved WOZ omits the optional CRC. Original files are never mounted for writing. Raw diagnostic data stays in build/.

Each trace.json row is a first observation of a mapped address and first two opcode bytes. Fields are cycle, most recent OPEN name, PC, first three bytes, switch state and mapped page base. An OPEN name can outlive its load. Use PC, opcode and preceding READ together to identify the executing module. The log records pre-call parameter bytes and final registers of interest at each checkpoint.

## Single-volume replay

Run these commands from the repository root with a2kit and the Apple2TS checkout available.

```sh
python3 tools/single.py
python3 tools/replay.py --single build/ultima_ii_rewrite.hdv
```

The worker mounts only the HDV on SmartPort slot 7, drive 1. Start with an unused image because **play** creates IOLO. The worker writes the modified image to `play/saved.hdv` inside the run directory. Each later case boots a fresh copy of that save and checks IOLO’s position at (20,21) before injecting any test state.

All five cases passed on the enhanced IIe configuration. In **galaxy**, the worker waits after the landing command without mounting another disk or sending Escape. The MLI log shows the prefix change to `/U2/SPACE` followed by opens of `M/AP.10` and `M/ON.10`. The HDV omits the standalone copier, so **third** is skipped. The original/rebuilt hash comparison, dialogue edit and cycle observations below apply to the three-floppy run.

## Keyboard-only paths

* **play** boots the program. At 21 million cycles send ESC, at 23 million send C. ESC is latched during the intro and the menu is reached at cycle 24,236,213. At 35 million type 15 followed by Return six times, then M11IOLO and Return, allowing 200,000 cycles per key. Answer Y, wait five million cycles, then ESC at the Program Master prompt. Both volumes remain present. Wait 14 million, press ESC again, wait three million and press P. After 26 million press slash, wait one million, press Q and allow 18 million for disk activity.
* The drive opened MI.SYSTEM at cycle 6,590,458. $2088 ran at 7,601,777 and the relocated launcher $015E at 7,693,177. MI.HELLO entered $6000 at 9,173,765, CREATE reused it at 25,984,347, and $9B28 waited for player input at 28,781,473. The creation write occurred at 41,531,184. The game entered $5000 at 70,957,445. UPDATE ran at 77,324,472. The step reached $5194 at 88,207,690. Q wrote 4096, 256 and 256 bytes starting at 90,505,238, 96,838,578 and 103,453,679 cycles respectively.
* **Reload** starts a fresh worker with the saved Player WOZ for each later probe. ESC at 21 million and P at 24 million reproduce IOLO at (20,21) by 47 million. No RAM restoration or guest patch precedes that check.
* **third** boots GALACTIC in drive 1. At cycle 4,600,073 the custom block service ran at $D158. At 11,719,514 JMP ($0062) transferred to $0800, then $0B7B. By 11,792,951 it was polling $0809 in the Ultima II/III scenario copier. The test stops at 35 million without initiating a copy.

## Probes with explicit state changes

These cases begin after the reload check. The exact mutations are in [trace.cjs](../tools/trace.cjs) and waits in [replay.py](../tools/replay.py). Each scenario starts from its own copy of the same save.

| Case | Setup and inputs | Observed result |
|---|---|---|
| village | Set X/Y to (38,46), pass, E. After loading, position one cell south of slot 8. T then Return. | AP.21, ON.21, TLK.21 loaded. $8384 and $5AE9 printed Grendel's speech. |
| dungeon | Set X/Y to (25,5), pass, E. Supply one torch at $4E2E and press I. | AP.25, ON.25 and MONSTERS. loaded. $8900 entered DNGDRAW at cycle 72,773,789. The dark view changed to a corridor at $89D7. |
| galaxy | Set avatar $11 to $28, fuel to $20 and $4E2C to 5. L, H, 545, L. On the Galactic prompt replace drive 1 with disk 3 and press ESC. | STARS entered $8900 at 66,517,174. Hyperwarp reached $8D22, then Mercury. Prefix selection retried, AP.10 and ON.10 loaded and DNGDRAW returned. |
| victory | Set PC to the chain instruction $705F. | END entered $8900 at 48,339,632, displayed the victory text, loaded AP.30 and reached $8A1F at 74,302,081. |

All six original/rebuilt cases matched. The edited test made a new Player disk from a temporary TLK.21 source, created a fresh save and repeated village. The PBM changed from “Grendel the Bum says” to “Visitor the Bum says”. The repository source stayed unchanged. Compare original/village/screen.pbm and edit/village/screen.pbm within the run directory.

The keyboard reference and rewrite manual supplied command terminology. The first walkthrough in PRD.md concerns another game. No walkthrough route is assumed. The tests leave natural travel to those locations, acquiring equipment, defeating Minax, other conversations, full disk copying, all demo frames, exact sound and physical hardware unverified.

## Recorded page 1 output

Each panel is a monochrome conversion of the corresponding screen.pbm. The two dialogue panels use the same speaker, inputs and checkpoint.

| After the south step | Torch lit | Mercury landing |
|---|---|---|
| ![Outdoor map](screens/play.png) | ![Corridor](screens/dungeon.png) | ![Mercury](screens/galaxy.png) |

| Original dialogue | Edited dialogue | Ending probe |
|---|---|---|
| ![Grendel](screens/village.png) | ![Visitor](screens/edited.png) | ![Victory text](screens/victory.png) |
