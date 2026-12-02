# The graphics

Everything on this page is **drawn from the ROM** with the decoded formats (`tools/graficos.py`,
`tools/imagenes.py`, `tools/formatos.py`), not captured. The enlarged sheets (×3) link the real one, at 1:1.

| what | where it is | who draws it |
|---|---|---|
| the rooms | RLE maps in banks 4-8 | p01:6D00 decompresses them, p00:47BC paints them |
| the stage tiles | at the start of each group in banks 4-8 | p00:47F1 |
| the sprites | pictures and colours in banks 9, 14 and 15 | p01:6D6E (and p00:4AB1 mirrors those of bank 15) |
| the scene pictures | maps in bank 10, tiles in 11, 12 and 13 | p02:8439, p02:844D |
| the letters | bank 12 | p01:71B0 (and the scenes, as tiles) |
| the roulette | two big blocks in bank 9 | p01:6858 |

## The sprites

[![The sprites](imagenes/sprites_x3.png)](imagenes/sprites.png)

*The 42 sprite types (C038) with all their frames, with the palette of stage 1. Each frame is several 16×16
sprites in mode 2 (colours per line): one on top of another where more colours are needed (Lupin has 5). Those of
bank 15 facing the other way come from a mirrored copy made in RAM at the start (D000, p00:4AB1).*

## The stage tiles

| stage | | stage | |
|---|---|---|---|
| 1 | [![](imagenes/losetas_fase_1_x3.png)](imagenes/losetas_fase_1.png) | 5 | [![](imagenes/losetas_fase_5_x3.png)](imagenes/losetas_fase_5.png) |
| 2 | [![](imagenes/losetas_fase_2_x3.png)](imagenes/losetas_fase_2.png) | 6 | [![](imagenes/losetas_fase_6_x3.png)](imagenes/losetas_fase_6.png) |
| 3 | [![](imagenes/losetas_fase_3_x3.png)](imagenes/losetas_fase_3.png) | 7 | [![](imagenes/losetas_fase_7_x3.png)](imagenes/losetas_fase_7.png) |
| 4 | [![](imagenes/losetas_fase_4_x3.png)](imagenes/losetas_fase_4.png) | cell | [![](imagenes/losetas_fase_10_x3.png)](imagenes/losetas_fase_10.png) |

*Sets of 8×8 SCREEN 5 dots (32 bytes per tile), with the palette of their stage (p01:7778). The two bonus games use
those of internal stages 8 and 9 ([bonus 1](imagenes/losetas_fase_8.png), [bonus 2](imagenes/losetas_fase_9.png)).*

## The scenes

![The Toho logo](imagenes/escena_logotipo.png) ![The woman from Babylon](imagenes/escena_mujer.png)

![The title (two screens: it rises)](imagenes/escena_titulo.png) ![The ending](imagenes/escena_final.png)

*Each scene is a map of 32×24 tiles (the title and the ending, 32×48: they rise by moving VDP register 23)
compressed with the same RLE as the rooms (bank 10) and painted with the tiles of banks 11 (the title), 12 (the
logo and the woman) and 13 (the ending), with the palette of its record (p02:8E96, 8EBB, 8EE0, 9869). The woman is
shown with the last palette of her steps (p02:9017).*

The five pictures the ending goes through (p02:988E):

![](imagenes/escena_final_1.png) ![](imagenes/escena_final_2.png) ![](imagenes/escena_final_3.png)
![](imagenes/escena_final_4.png) ![](imagenes/escena_final_5.png)

## The letters

[![The letters](imagenes/letras_x3.png)](imagenes/letras.png)

*The 256 letters of bank 12 (A000h + 32 × letter): from 70h to CFh the kana, from D0h on the Latin ones in their
own order (T, O, H, C, I, N...: not the alphabet's), the digits, the heart of the lives and the pieces of the text
frame. From 00h to 6Fh they are scene tiles.*
