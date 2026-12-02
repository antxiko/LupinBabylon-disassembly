#!/usr/bin/env python3
"""Coteja el PSG que escribe el juego en openMSX (tools/lanza_psg.ps1 + omsx_psg.tcl) con tools/musica.py.

Desde la peticion de la pieza (`S n` de la sonda), cada cuadro del motor (`F`) y sus escrituras (`W r v`) dan el
ESTADO de los registros 0-13 del PSG al acabar ese cuadro; se compara con el estado que da el mismo motor
ejecutado en nuestro emulador (tools/motor_musica.py), partiendo del mismo estado del chip. Cuenta los cuadros
distintos.

Uso:  coteja_psg.py work/psg_NN/psg.txt [cuadros]
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import motor_musica as M  # noqa: E402
import musica  # noqa: E402


def lee(ruta):
    """(numero, estado inicial, [escrituras por cuadro]) desde la primera peticion."""
    num, psg, cuadros = None, [0] * 16, []
    for ln in open(ruta):
        p = ln.split()
        if not p:
            continue
        if p[0] == "W":
            r, v = int(p[1]) & 15, int(p[2])
            if num is not None and cuadros:
                cuadros[-1].append((r, v))
            elif num is None:
                psg[r] = v
        elif p[0] == "S" and num is None:
            num, ini = int(p[1]), list(psg)
        elif p[0] == "F" and num is not None:
            cuadros.append([])
    return num, ini, cuadros


def estados(ini, cuadros):
    psg, out = list(ini), []
    for c in cuadros:
        for r, v in c:
            psg[r & 15] = v
        out.append(tuple(psg[:14]))
    return out


def nuestros(num, n):
    rom = open(os.path.join(os.path.dirname(AQUI), musica.CFG["rom"]), "rb").read()
    z = M.arranca(musica.CFG, rom, num)
    return [M.cuadro(z) for _ in range(n)]


def coteja(ruta, maximo=None):
    num, ini, omsx = lee(ruta)
    if maximo:
        omsx = omsx[:maximo]
    a = estados(ini, omsx)
    b = estados(ini, nuestros(num, len(omsx)))
    malos = [k for k in range(len(a)) if a[k] != b[k]]
    print("pieza %d: %d cuadros cotejados, %d distintos%s" % (
        num, len(a), len(malos), (" (el primero en el %d)" % malos[0]) if malos else ""))
    return num, len(a), len(malos)


if __name__ == "__main__":
    coteja(sys.argv[1], int(sys.argv[2]) if len(sys.argv) > 2 else None)
