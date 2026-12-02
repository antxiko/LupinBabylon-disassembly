# The game

*Lupin III - Babylon no Ougon Densetsu* ("The Legend of the Gold of Babylon") is the 1985 film turned into an
action game for the MSX2 by Toho, in its **Toho Cinefile-Soft Library**. A woman who comes back to Earth with
Halley's comet asks Lupin for the **seven Rosetta stones** (ロゼッタ・ストーン, seven stone tablets) to get the gold
of Babylon. Each stage ends when you touch its tablet; with all seven, the ending.

![The title](imagenes/escena_titulo.png) ![The woman from Babylon](imagenes/escena_mujer.png)

*The title (which rises up the screen by moving VDP register 23, p02:838D) and the woman of the intro, drawn from
the ROM: maps in bank 10 with the tiles of banks 11 and 12 (p02:8439, p02:844D).*

## How to play

| key | what it does | where it is in the code |
|---|---|---|
| cursors or joystick | walk left and right; down, crouch | p00:40AA reads both, p00:44B6 the posture |
| **space** or button A | jump: the longer it is held, the higher (up to 14 frames rising) | p00:466A, p00:45B6 |
| **GRAPH** or button B | the gum: the bubble blows up and, with another press, flies | p00:5DE3, p00:5E78 |
| up + GRAPH | change gum | p00:5E10 |
| **F1** | pause (and in the pause you can type the code, see [Secrets](SECRETS.html)) | p00:40EE, p02:8E12 |

Lupin **gathers speed**: after 17 frames walking the same way he runs at double pace (p00:46F5), and if he stops
or turns while running, he skids (p00:44D7).

## The marker

- **STAGE**: the stage. **LIFE**: the lives as hearts; you start with 3 (p00:42FB) and can reach 8.
- **GUM**: the chosen gum, and the size of the bubble says how many are left (p01:7131).
- **$**: the money, up to 9,999 (p01:66FF).

## The gum

There are **four gums**, in four colours (sprite types 18h-1Bh). The first never runs out: the marker refills it
to 4 every time (p01:7131). The other three are used up and refilled with what enemies drop when they blow up:
each kind drops one (p00:4C08), which stays 300 frames on the floor (p00:4BBB) and adds one, up to 4 (p01:6B78).
When one runs out, the next is chosen (p00:5E19).

The bubble grows in Lupin's mouth while GRAPH is held, is released, and on another press flies off 4 dots per
frame (p00:5E78, p00:5EA9). The fourth gum **bounces off walls** (p02:8A34). What each gum does to each enemy is in
[Characters and enemies](THE-ENEMIES.html).

## Money, lives and the roulette

**Treasures** (sprite types 1Fh-26h) appear in the rooms when Lupin goes past a certain column or row
(p01:6AF6); they stay 300 frames and are worth 30, 25, 20, 15, 15, 10, 3 or 5 (p01:6B68). Once you take one in a
room, no more appear in it or in the earlier ones (C035/C0DE, p01:6AC2).

What you take is added in three places at once (p01:66FF): the money you see; **every 30, a life** (up to 8, with
song 12h); and **every 100, the roulette** (p01:67AF): some tiles spin until you press the button and lead to one
of the **two bonus games** (p01:61F9 and p01:650A), 900 frames in which each hit is worth 1.

![The first bonus game](imagenes/premio_1.png) ![The second](imagenes/premio_2.png)

## The cell

If Lupin falls off the bottom in stages 1-6 (or in 7 before the maze), he ends up in **the cell** (internal stage
9, p00:5F6A): for 600 frames things fall (p01:6018) and each one that hits him takes a life; then the door
appears (p01:60B4) and reaching it takes him back to the room he fell from.

![The cell](imagenes/celda.png)

## The scenes

After each stage the woman comes back and tells what is happening (p02:82F7, the texts in [The texts](THE-TEXTS.html)).
After GAME OVER, the title offers **CONTINUE** (p02:82AA): you go on in the same stage.

![One of the ending pictures](imagenes/escena_final_3.png)
