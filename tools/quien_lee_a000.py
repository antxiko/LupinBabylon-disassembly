#!/usr/bin/env python3
"""Cada instruccion trazada con un operando de 16 bits en 0xA000-0xBFFF, con
el banco (o bancos) que el trazado del cartucho entero sabe que hay en esa
ranura cuando se ejecuta. Es lo que dice que entrada del directorio de que
banco de datos lee cada rutina.

Uso: quien_lee_a000.py <rom>
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from cartucho import Cartucho  # noqa: E402

TAM = 0x2000


def main(argv):
    rom = open(argv[1], "rb").read()
    c = Cartucho(rom)
    c.traza()
    filas = []
    for (b, pc) in sorted(c.inicios_abs):
        if b > 2:
            continue
        o = b * TAM + (pc & (TAM - 1))
        op = rom[o]
        if op in (0xDD, 0xFD, 0xED):
            o += 1
        w = rom[o + 1] | rom[o + 2] << 8
        if not 0xA000 <= w < 0xC000 or rom[o] not in (
                0x01, 0x11, 0x21, 0x2A, 0x3A, 0x22, 0x32, 0x4B, 0x5B, 0x6B, 0x7B):
            continue
        r3 = sorted({r[3] for r in c.ranuras_en[(b, pc & (TAM - 1))]}, key=str)
        filas.append((w, b, pc, r3))
    for w, b, pc, r3 in sorted(filas):
        print("%04X  p%02d:%04X  banco en A000: %s" % (w, b, pc, " ".join(str(x) for x in r3)))


if __name__ == "__main__":
    main(sys.argv)
