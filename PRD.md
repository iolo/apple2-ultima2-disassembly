# apple2-ultima2-disassembly

## GOAL

Reverse the Apple II game "Ultima II" for educational purposes. The goal is to produce a
human-readable disassembled source code, extract assets, and provide a build script to generate a disk image from the
disassembled source code and extracted assets.

## Source

- org/ultima_ii_rewrite_disk1.dsk
- org/ultima_ii_rewrite_disk2.dsk
- org/ultima_ii_rewrite_disk3.dsk

## Output

- human readable disassembled source code
- extracted assets(texts, images, sounds, etc.)
- build script to generate an (possibly) identical disk image from the disassembled source code and extracted assets

## Tools

- Cross assembler/disassembler for 6502
  - ca65/cl65 (part of cc65)
- Apple II emulator as you prefer
  - MAME with Apple II driver and lua scripting.
  - Apple2ts with Apple2ts-server mcp server
- Disk image tools(as you prefer)
  - a2kit
  - AppleCommander
- Python, Node or other scripting language as you prefer for automation and asset extraction.
- and a2skills

## References

- Original materials in the `org` directory
- User Walkthroughs
  - https://wiki.ultimacodex.com/wiki/Ultima_I_walkthrough
  - https://gamefaqs.gamespot.com/appleii/582346-ultima-ii-the-revenge-of-the-enchantress/faqs/20699
- My earlier disassembly projects for Apple II games
  - https://github.com/iolo/apple2-carmen-world-disasm
  - https://github.com/iolo/apple2-mask-of-sun-disasm
  - https://github.com/iolo/apple2-oregon-trail-disasm
  - https://github.com/iolo/apple2-rescue-raiders-disasm
  - https://github.com/iolo/apple2-stella7-disasm
  - https://github.com/iolo/apple2-sundog-disasm
  - https://github.com/iolo/apple2-ultima1-disassembly


