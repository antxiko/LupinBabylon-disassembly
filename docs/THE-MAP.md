# The map

Each stage is **a strip of rooms** the size of a screen (256×168 dots: 32×21 tiles of 8×8, plus a blank row).
Leaving on the right, the next room (p00:4880, up to the last one in the table at p00:493F); on the left, the
previous one (p00:4858); you cannot leave the first. Falling off the bottom, to the cell (p00:48D5). Each stage
ends in the room of its **tablet** (enemy type 23): touching it clears the stage (p00:4CAD).

The maps below are **drawn from the ROM**: each room decompressed (p01:6D00) and painted with its tiles as the game
does (p00:47BC; `tools/formatos.py`). The first room is byte for byte the VRAM the running game leaves
(`tests/test_ejecutado.py`). Above each one a band gives its number and its enemies (p01:7A20; D/I: they come in on
the right or on the left, p00:5C35); the red square is the cell where an enemy with a fixed place appears and the
yellow one with **$**, a treasure (p01:7ECF).

Each small picture (at 1/4) links the **real-resolution** one, at 1:1.

| stage | bank | rooms | the tablet | treasures |
|---|---|---|---|---|
| 1 | 7 | 8 | room 8 | 2 |
| 2 | 4 | 23 | room 23 | 35 |
| 3 | 5 | 12 | room 12 | 29 |
| 4 | 6 | 12 | room 12 | 6 |
| 5 | 8 | 6 | room 6 | 18 |
| 6 | 6 | 8 | room 8 | 2 |
| 7 | 7 | 19 | room 19 (with the woman) | 4 |

*From the stage table (p01:78B8: bank, tile set, first room) and the enemy tables. Stages 4 and 6 share bank 6;
1 and 7, bank 7.*

### Stage 1

[![Stage 1](imagenes/fase_1_peq.png)](imagenes/fase_1.png)

### Stage 2

[![Stage 2](imagenes/fase_2_peq.png)](imagenes/fase_2.png)

### Stage 3

[![Stage 3](imagenes/fase_3_peq.png)](imagenes/fase_3.png)

### Stage 4

[![Stage 4](imagenes/fase_4_peq.png)](imagenes/fase_4.png)

### Stage 5

[![Stage 5](imagenes/fase_5_peq.png)](imagenes/fase_5.png)

### Stage 6

[![Stage 6](imagenes/fase_6_peq.png)](imagenes/fase_6.png)

### Stage 7

[![Stage 7](imagenes/fase_7_peq.png)](imagenes/fase_7.png)

From room 10 on, stage 7 is **a maze going up** (p00:490F): leaving by a side takes you back to 10, and what
leads to the next one is standing on the very top floor of the screen (p01:6FCD, C013 = 5; p00:48B1 enters on the
left in odd rooms and on the right in even ones). In some rooms the scenery changes with time: from 3 to 8, a second after you
enter the floor starts to crumble, a piece every 5 frames (p02:8C1C) and in the maze sections appear and disappear (p02:8C92).
Room 19, at the very top, holds the tablet and the woman: touching her is the ending.

[![The maze of stage 7](imagenes/fase_7_laberinto_peq.png)](imagenes/fase_7_laberinto.png)

*The maze, from 10 (bottom) to 19 (top).*
