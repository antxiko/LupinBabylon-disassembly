# The music

The sound engine is in **bank 3** (p03:A000): eight voices, four for music (80h-83h) and four for sound effects,
sharing the three PSG channels; an effect voice covers the music voice in its channel (p03:A108). Each song is a
list of voices and each voice a string of notes (00h-7Fh), lengths (80h-DFh) and commands (E0h-EFh: envelopes,
repeats, calls, jumps; see [Under the hood](UNDER-THE-HOOD.html)). There are **32 songs** (p03:A488): 14 pieces of
music heard in the game, the effects, and three nobody asks for (see [Secrets](SECRETS.html)).

These MP3s are **not a recording**: they are the cartridge's own engine **run** in our emulator (`tools/musica.py`,
with `tools/motor_musica.py`), noting frame by frame what it writes to the PSG and synthesising it. Checked
against **openMSX** (a Sony HB-F900 at 60 Hz, `tools/lanza_psg.ps1`): all 14, **3,052 frames each, 0 different**
(`tests/test_musica.py` keeps the fingerprint of what openMSX recorded and compares it). Those that loop are
played twice and faded.

| no. | what | where the game asks for it | length | |
|---|---|---|---|---|
| 00h | Intro and title | p02:821E (p02:8E6F with B = 0) | 4:47 (loops at 0:52) | [MP3](musica/00-presentacion.mp3) |
| 02h | Stages 1 and 4 | p00:49C8 (stages 1 and 4) | 1:44 (loops at 0:44) | [MP3](musica/02-fases-1-y-4.mp3) |
| 03h | Stage 2 | p00:49C8 (stage 2) | 1:37 (loops at 0:25) | [MP3](musica/03-fase-2.mp3) |
| 04h | Stage 3 | p00:49C8 (stage 3) | 1:04 | [MP3](musica/04-fase-3.mp3) |
| 01h | Stage 5 | p00:49C8 (stage 5) | 0:47 (loops at 0:07) | [MP3](musica/01-fase-5.mp3) |
| 06h | Stage 6 | p00:49C8 (stage 6) | 0:32 | [MP3](musica/06-fase-6.mp3) |
| 05h | Stage 7 | p00:49C8 (stage 7) and p00:4870 (on going back to room 9) | 0:13 | [MP3](musica/05-fase-7.mp3) |
| 07h | The cell and the maze | p00:49C8 (the cell) and p00:49C2/48A3 (stage 7 from room 9/10) | 0:25 | [MP3](musica/07-celda-y-laberinto.mp3) |
| 1Eh | The roulette | p01:67D7 | 0:01 | [MP3](musica/1E-ruleta.mp3) |
| 09h | Bonus game 1 | p01:623B | 0:24 (loops at 0:08) | [MP3](musica/09-premio-1.mp3) |
| 08h | Bonus game 2 | p01:6542 | 0:17 | [MP3](musica/08-premio-2.mp3) |
| 1Bh | Stage clear | p00:4CC3 and p00:5AD9 | 0:11 (loops at 0:03) | [MP3](musica/1B-fase-superada.mp3) |
| 0Ch | GAME OVER | p02:8AF0 | 0:03, no loop | [MP3](musica/0C-game-over.mp3) |
| 0Dh | The ending | p02:8730 | 0:21 | [MP3](musica/0D-final.mp3) |

*The music of each stage comes from the table at p00:49C8 (one per stage, from 1 to internal 10).*
