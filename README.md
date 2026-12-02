# Lupin III - Babylon no Ougon Densetsu - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Lupin III - Babylon no Ougon Densetsu** (ルパン三世 バビロンの黄金伝説, "The Legend
of the Gold of Babylon", Toho, 1988) for the MSX2: a 128 KB MegaROM with the 8 KB ASCII mapper.

- `src/babylon_p00.asm` ... `p15.asm`: the sixteen banks, commented, reassembling the ROM byte for byte
  (`make verify`). Every byte explained: 15,176 bytes of code and 115,896 of data, 55.1% of the instructions
  commented, no routine below 10%.
- The 7 stages drawn room by room from the ROM, with their enemies and treasures; the enemies played in GIF with
  our own emulator; the 14 songs from its engine, identical to openMSX frame by frame; every text translated;
  every graphic in the ROM.
- The secrets taken from the code and checked in the running game: the SETDMODE pause code (endless lives) and
  choosing the stage when continuing.

The website: **https://antxiko.github.io/LupinBabylon-disassembly/**

## Rebuilding it

The cartridge image is not distributed. Put yours in the root as `babylon.rom` (sha1 `c4a919f3...`) and run
`make`. The details, in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to Toho and its rights holders; Lupin III, to Monkey Punch. The `LICENSE` covers only the tools,
comments, analysis and documentation in this repository. See [LEGAL-NOTICE](LEGAL-NOTICE.md).
