# Secrets

Everything on this page comes from the code, and what can be checked has been checked **in the running game**
(`tests/test_ejecutado.py`).

## The pause code: SETDMODE (endless lives)

In the pause (**F1**), p02:8E12 waits for the next F1 while watching whether a code is typed, kept at p02:8E5D as
row and mask of each key: **S, E, T, D, M, O, D, E**. CTRL starts it again. Once typed, it flips bit 1 of C0DD
(p02:8E4B: `xor`), and with that bit set, when the lives run out **they go back to 8** instead of ending the game
(p00:4498). Typing it again removes it.

*Checked: in the running game, F1, S E T D M O D E and F1 leave C0DD = 2.*

## Choosing the stage when continuing

On choosing **CONTINUE** (after a GAME OVER), p00:421F calls p01:6BBC, which reads row 5 of the keyboard (S T U V W
X Y Z). If **V** is held (and none of W, X, Y, Z), the keys **S**, **T** and **U** give the stage in binary,
inverted (held = 0): S is worth 1, T 2 and U 4 when **not** held.

| keys held with V | stage |
|---|---|
| S + T + U | 1 |
| T + U | 2 |
| S + U | 3 |
| U | 4 |
| S + T | 5 |
| T | 6 |
| S | 7 |

*Checked: p01:6BBC run with V and U held leaves C036 = 3 (stage 4).*

## A test mode nobody switches on

With **bit 0** of C0DD, Lupin moves 2 dots per frame wherever the joystick says **without looking at the walls**
(p00:459F jumps to p01:6BE8). But nobody sets that bit: the code only flips bit 1. It is a leftover from testing
the stages.

Next to it there are three loose entries nobody calls, `call 650Ah`, `call 61F9h` and `call 67AFh` (p01:6BD2):
straight into the two bonus games and the roulette.

## Enemies that never appear

Enemy types **20 (the flame)** and **21 (the drop)** have pictures (bank 14) and a routine (the bird's, p00:4CDB,
in the table at p00:4C7C) but are in no room of p01:7A20. And at p00:59F4 there is the routine of **another kind**
that is not even in the table.

## Songs that never play

Of the engine's 32 songs, nobody asks for **1Ah**, **1Ch** or **1Dh**: no call to A006 uses them (neither the
fixed ones, nor the stage table at p00:49C8, nor p02:8E6F). 1Dh uses all eight voices at once.
