# Under the hood

## Rebuilding the ROM

```
make            # trace, listing, make verify (the ROM byte for byte), sanity and tests
make imagenes   # the pictures, GIFs and MP3s of the website
make web        # the website with Jekyll and the link check
```

The ROM is not in the repository: it is needed as `babylon.rom` (sha256 `fc196d14...c103`). `make verify`
reassembles the 16 listings with pasmo and the ROM comes out **identical byte for byte**.

## The cartridge

A **128 KB** MegaROM with the **8 KB ASCII** mapper: 16 banks and four registers (6000h, 6800h, 7000h and 7800h,
one per 8 KB slot). INIT (p00:4011) puts bank 1 at 6000h and bank 2 at 8000h and they are never touched again; for
the whole game only slot A000h changes, through p00:4079, which keeps a copy at C037. The interrupt (p00:4119, on
H.TIMI) puts bank 3, the music one, steps the engine and restores the copy's bank. INIT also puts the cartridge in
page 2 with WSLREG (without checking whether the slot is expanded).

| bank | where | what |
|---|---|---|
| 0 | 4000h | the game: Lupin, the enemies, the gum, the rooms |
| 1 | 6000h | sprites, collisions, marker, treasures, cell, roulette, bonus games and the tables |
| 2 | 8000h | the scenes (intro, title, end of stage, GAME OVER, ending), the pause and the texts |
| 3 | A000h | the music engine and the 32 songs |
| 4-8 | A000h | the rooms and the stage tiles |
| 9, 14, 15 | A000h | the sprite pictures and colours |
| 10 | A000h | the scene maps |
| 11-13 | A000h | the scene tiles (12 also has the letters) |

## The three turns

The main loop (p00:4244) shares the time in **three turns** with a timer each (C091, C093, C095; the interrupt
counts down the 16 timers from C091): 0, Lupin and the room, every frame; 1, the enemies, every pass; 2, nothing.

## The formats

- **Stages** (p01:78B8): bank, tile set, first room. **Rooms**: RLE of p01:6D00 (00-7F as is, 80-BF repeat the next
  one, C0-FE repeat a string up to FF, FF end), 32×21 tiles. The walls: every tile that is not 0 and not in the
  free range of its stage (p01:7045).
- **Sprites** (p01:6D6E): per type, a list of frames per direction; each frame, n picture numbers (+80h if
  mirrored); the pictures (32 bytes) and their colours (16) through the tables at A000h and A138h of the bank.
- **Enemies** (p01:7A20, 7BEB, 7D5D): five kinds per room, where each one appears and when.
- **Treasures** (p01:7ECF): per room, n and n records of 4 bytes (Y, X, type, column or row).
- **Music** (bank 3): see [The music](THE-MUSIC.html). The commands: E0 volume envelope, E1 pitch envelope, E2
  attenuation, E3 PSG envelope, E4 remove it, E5 direct period, E6 long length, E7 slide, E8/E9 repeat, EA/EB call
  and return, EC jump, ED fine tune, EE transpose, EF end.
- **Scenes** (p02:8439): 15 colours, the map (bank 10) and the tiles; the texts, p02:8577 records.

## What is explained

| | bytes | |
|---|---|---|
| traced code | 15,176 | 11.6 % |
| identified data | 115,896 | 88.4 % |
| **explained** | **131,072** | **100 %** |

Every data byte is inside a zone saying what it is and who reads it (`tools/zonas.py` writes them into the notes;
`tools/presupuesto.py` checks none is left). The trace has no blind spots: the indirect jumps are nine tables stuck
behind `call 70ABh / jp (hl)`, the four directions of p01:6927 and the two tables of the music engine
(`tools/cartucho_datos.py`).

## How it was checked

- The first room (VRAM bytes), Lupin (patterns and colours), the marker, the first page of the intro
  text, the SETDMODE code and the stage choice,
  **in the cartridge run** by our own emulator (`tools/lupin.py`, `tests/test_ejecutado.py`).
- The 14 songs, against openMSX: 0 different frames (`tests/test_musica.py`).
- The front page figures and the website links, in `tests/test_web.py`.

## The tools

`tools/cartucho.py` traces the whole cartridge keeping track of the banks; `tools/z80trace.py` and
`tools/mkasm.py` make the listing of each bank; `tools/formatos.py` decodes the data; `tools/zonas.py` writes the
zones; `tools/lupin.py` runs the cartridge; `tools/musica.py` plays its engine; `tools/gif_juego.py`,
`tools/imagenes.py` and `tools/graficos.py` make the pictures.
