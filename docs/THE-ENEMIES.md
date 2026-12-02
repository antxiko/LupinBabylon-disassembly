# Characters and enemies

Each room has up to **5 enemies** (p01:7A20, five bytes per room) that come out when their condition says so
(p00:5CA9: at once, when Lupin passes a column, when the room's timer runs out or when another enemy signals) and
where their place says (p00:5C35). What each kind does is decided by its routine, from a table of 24 (p00:4C7C).
A beaten enemy **blows up** (sprite type 27h, p00:4B7A) and drops a gum refill (p00:4BBB).

The GIFs are **the game run by our own emulator** (`tools/gif_juego.py`): Lupin enters the room the way the game
does it (p00:4880), walks a little and then stays jumping; with the pause code on so the game does not end. Only
the room is shown: the marker is not repainted.

| type | who | what it does | routine |
|---|---|---|---|
| 1 | the bird | comes and goes and drops to the floor; gum 0 stuns it and on the second hit it stays still until it blows up; gums 1 and 2 kill it | p00:4CDB |
| 2 | the owl | flies diagonally bouncing off walls; if it touches Lupin it knocks him down and blows up | p00:52B2 |
| 3 | the robot | comes and goes; gum 0 kills it on the fourth hit, 1 and 2 on the first | p00:5747 |
| 4, 19 | the pink critter | when Lupin jumps, it jumps too and lands on him | p00:55D6 |
| 5 | the thing hanging from the ceiling | goes down and up; if Lupin passes underneath, it grabs him | p00:56F2 |
| 6 | the eyes | float towards Lupin; touching him they grab him and lift him 30 dots; gum 0 kills them on the fifth hit | p00:57DD |
| 7 | the LP-3 lorry | drives to the right carrying Lupin on top to the next room | p00:5A67 |
| 8 | the woman in red | runs to the left; if she touches Lupin, **she takes half his money** (once) | p00:4DD0 |
| 9 | the thug | comes and goes; gum 0 stops him for 32 frames | p00:590D |
| 10 | the police car | like the thug, slowly | p00:59A7 |
| 11, 18 | the mushroom | 11 bobs up and down in place, 18 goes from side to side | p00:5571, p00:558F |
| 12 | the woman in pink | waits for Lupin, stops, **turns into a blue ninja** and attacks | p00:4E2F |
| 13 | the sledge man | slides down; catches Lupin with his second sprite and carries him off; blows up after 5 hits | p00:5374 |
| 14 | the fireball | drops to the floor; only gum 2 breaks it | p00:4F3F |
| 15 | the strongman | walks towards Lupin and, when he reaches him, grabs him and throws him; gum 0 only works on his legs | p00:4F67 |
| 16 | the policeman | walks towards Lupin, jumps whatever is in the way and catches him | p00:50DF |
| 17 | the pink lump | catches Lupin with its second sprite and carries him; only gum 2 kills it | p00:548B |
| 22 | the woman from Babylon | in the last room of stage 7: touching her is the ending (p00:5ACF) | p00:5AC5 |
| 23 | the tablet | one of the seven Rosetta stones: touching it ends the stage | p00:4CAD |

*Types 20 (the flame) and 21 (the drop) have a sprite and a routine (the bird's) but appear in no room: see
[Secrets](SECRETS.html). Type 0 is Lupin's.*

![All the sprites](imagenes/sprites.png)

*Every sprite type with all its frames, drawn from the ROM (p01:6D6E: the bank from p01:6DB0, the frames from
p01:7400 and the positions from p01:6E9E). The enlarged version is in [The graphics](THE-GRAPHICS.html).*

## Stage 1

![Room 1: the thug](imagenes/sala_f1_h1.gif) ![Room 3: the mushrooms and the policeman](imagenes/sala_f1_h3.gif)

![Room 4: the woman in red](imagenes/sala_f1_h4.gif) ![Room 6: the bird and the policeman](imagenes/sala_f1_h6.gif)

![Room 8: the strongman and the tablet](imagenes/sala_f1_h8.gif)

## Stage 2

![Room 1](imagenes/sala_f2_h1.gif) ![Room 2: the pink critter and the eyes](imagenes/sala_f2_h2.gif)

![Room 4: the robot and the strongman](imagenes/sala_f2_h4.gif) ![Room 6: the owl and the sledge](imagenes/sala_f2_h6.gif)

![Room 9: the pink lump](imagenes/sala_f2_h9.gif) ![Room 14: the woman who turns into a ninja](imagenes/sala_f2_h14.gif)

## Stages 3 to 7

![Stage 3, room 12: the thing hanging from the ceiling](imagenes/sala_f3_h12.gif) ![Stage 4, room 8: the fireball](imagenes/sala_f4_h8.gif)

![Stage 5, room 1: the owls](imagenes/sala_f5_h1.gif) ![Stage 6, room 2: the lorry](imagenes/sala_f6_h2.gif)

![Stage 6, room 5](imagenes/sala_f6_h5.gif) ![Stage 7, room 3: the police car](imagenes/sala_f7_h3.gif)

![Stage 7, room 19: the woman and the last tablet](imagenes/sala_f7_h19.gif)
