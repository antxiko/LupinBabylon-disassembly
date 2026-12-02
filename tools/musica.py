#!/usr/bin/env python3
"""Las musicas del cartucho, EJECUTANDO su propio motor (tools/motor_musica.py, generico).

El motor esta en el banco 3 (A006 pide, A009 es el paso de cada cuadro, que la interrupcion p00:4119 llama
poniendo el banco 3 en 0xA000). Como en INIT (p00:4051-4057), antes se copia la cabecera (A000 con HL = la
palabra de A00C, A480) y se calla todo (A003). El motor escribe el PSG por la BIOS (WRTPSG, 0x0093):
motor_musica.py apunta esas escrituras cuadro a cuadro.

Solo las musicas (las canciones con voces 80h-83h); los sonidos no se publican. Donde suena cada una, leido en
el codigo: las llamadas a A006 con A fijo, la tabla de p00:49C8 (una por fase) y p02:8E6F con B fijo.

Uso:  musica.py mp3 <n> <fichero>     el MP3 de la musica n
      musica.py todas <carpeta>       los MP3 de PIEZAS
      musica.py registros <n> [cuadros]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import motor_musica as M  # noqa: E402

# (numero, fichero, es, en, donde)
PIEZAS = [
    (0x00, "00-presentacion", "La presentacion y el titulo", "Intro and title", "p02:821E (p02:8E6F con B = 0)"),
    (0x02, "02-fases-1-y-4", "Las fases 1 y 4", "Stages 1 and 4", "p00:49C8 (fases 1 y 4)"),
    (0x03, "03-fase-2", "La fase 2", "Stage 2", "p00:49C8 (fase 2)"),
    (0x04, "04-fase-3", "La fase 3", "Stage 3", "p00:49C8 (fase 3)"),
    (0x01, "01-fase-5", "La fase 5", "Stage 5", "p00:49C8 (fase 5)"),
    (0x06, "06-fase-6", "La fase 6", "Stage 6", "p00:49C8 (fase 6)"),
    (0x05, "05-fase-7", "La fase 7", "Stage 7", "p00:49C8 (fase 7) y p00:4870 (al volver a la habitacion 9)"),
    (0x07, "07-celda-y-laberinto", "La celda y el laberinto", "The cell and the maze",
     "p00:49C8 (la celda) y p00:49C2/48A3 (la fase 7 desde la habitacion 9/10)"),
    (0x1E, "1E-ruleta", "La ruleta", "The roulette", "p01:67D7"),
    (0x09, "09-premio-1", "El juego de premio 1", "Bonus game 1", "p01:623B"),
    (0x08, "08-premio-2", "El juego de premio 2", "Bonus game 2", "p01:6542"),
    (0x1B, "1B-fase-superada", "Fase superada", "Stage clear", "p00:4CC3 y p00:5AD9"),
    (0x0C, "0C-game-over", "GAME OVER", "GAME OVER", "p02:8AF0"),
    (0x0D, "0D-final", "El final", "The ending", "p02:8730"),
]

CFG = dict(
    rom="babylon.rom",
    org=0x4000,
    mapper="ascii8",
    bancos0=((0x4000, 0), (0x6000, 1), (0x8000, 2), (0xA000, 3)),
    init=[(0xA000, {"h": 0xA4, "l": 0x80}), (0xA003, {})],
    frame=0xA009,
    pide=0xA006,
    ram=(0xF100, 0xF220),
    hz=60,
    banco_frame=3,
    banco_pide=3,
    piezas=[(n, f + ".mp3", es) for n, f, es, en, d in PIEZAS],
)

if __name__ == "__main__":
    M.main(CFG, sys.argv[1:])
