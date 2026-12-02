# La música

El motor de sonido está en el **banco 3** (p03:A000): ocho voces, cuatro de música (80h-83h) y cuatro de sonidos,
que comparten los tres canales del PSG; la de sonido tapa a la de música en su canal (p03:A108). Cada canción es
una lista de voces y cada voz una tira de notas (00h-7Fh), duraciones (80h-DFh) y órdenes (E0h-EFh: envolventes,
repeticiones, llamadas, saltos; ver [Por dentro](POR-DENTRO.html)). Hay **32 canciones** (p03:A488): 14 músicas
que suenan en el juego, los sonidos, y tres que no pide nadie (ver [Secretos](SECRETOS.html)).

Estos MP3 **no son una grabación**: son el propio motor del cartucho **ejecutado** en nuestro emulador
(`tools/musica.py`, con `tools/motor_musica.py`), apuntando cuadro a cuadro lo que escribe en el PSG y
sintetizándolo. Cotejado con **openMSX** (un Sony HB-F900 a 60 Hz, `tools/lanza_psg.ps1`): las 14, **3.052
cuadros cada una, 0 distintos** (`tests/test_musica.py` guarda la huella de lo que grabó openMSX y la compara).
Las que dan la vuelta se tocan dos veces y se apagan.

| nº | qué | dónde la pide el juego | dura | |
|---|---|---|---|---|
| 00h | La presentacion y el titulo | p02:821E (p02:8E6F con B = 0) | 4:47 (vuelve a 0:52) | [MP3](../musica/00-presentacion.mp3) |
| 02h | Las fases 1 y 4 | p00:49C8 (fases 1 y 4) | 1:44 (vuelve a 0:44) | [MP3](../musica/02-fases-1-y-4.mp3) |
| 03h | La fase 2 | p00:49C8 (fase 2) | 1:37 (vuelve a 0:25) | [MP3](../musica/03-fase-2.mp3) |
| 04h | La fase 3 | p00:49C8 (fase 3) | 1:04 | [MP3](../musica/04-fase-3.mp3) |
| 01h | La fase 5 | p00:49C8 (fase 5) | 0:47 (vuelve a 0:07) | [MP3](../musica/01-fase-5.mp3) |
| 06h | La fase 6 | p00:49C8 (fase 6) | 0:32 | [MP3](../musica/06-fase-6.mp3) |
| 05h | La fase 7 | p00:49C8 (fase 7) y p00:4870 (al volver a la habitación 9) | 0:13 | [MP3](../musica/05-fase-7.mp3) |
| 07h | La celda y el laberinto | p00:49C8 (la celda) y p00:49C2/48A3 (la fase 7 desde la habitación 9/10) | 0:25 | [MP3](../musica/07-celda-y-laberinto.mp3) |
| 1Eh | La ruleta | p01:67D7 | 0:01 | [MP3](../musica/1E-ruleta.mp3) |
| 09h | El juego de premio 1 | p01:623B | 0:24 (vuelve a 0:08) | [MP3](../musica/09-premio-1.mp3) |
| 08h | El juego de premio 2 | p01:6542 | 0:17 | [MP3](../musica/08-premio-2.mp3) |
| 1Bh | Fase superada | p00:4CC3 y p00:5AD9 | 0:11 (vuelve a 0:03) | [MP3](../musica/1B-fase-superada.mp3) |
| 0Ch | GAME OVER | p02:8AF0 | 0:03, sin vuelta | [MP3](../musica/0C-game-over.mp3) |
| 0Dh | El final | p02:8730 | 0:21 | [MP3](../musica/0D-final.mp3) |

*La música de cada fase sale de la tabla de p00:49C8 (una por fase, de la 1 a la 10 de dentro).*
