#!/usr/bin/env python3
"""La regla banco -> direccion del MegaROM, compartida por todas las herramientas.

Es un cartucho de 128 KB con el mapper ASCII8: 16 bancos de 8 KB y cuatro
registros, uno por ranura -0x6000-0x67FF elige el banco de 0x4000-0x5FFF,
0x6800-0x6FFF el de 0x6000-0x7FFF, 0x7000-0x77FF el de 0x8000-0x9FFF y
0x7800-0x7FFF el de 0xA000-0xBFFF-.

Lo que dicen las escrituras (`paginas.py mide <rom>` las vuelve a contar):
  - INIT llama a p00:406C, que escribe 1 en 0x6841 y 2 en 0x7041, y nadie mas
    toca esas dos ranuras: el banco 1 vive en 0x6000 y el 2 en 0x8000 siempre.
  - 0x4000 no lo escribe nadie: queda el banco 0 del arranque.
  - La ranura 0xA000 la escriben p00:407D (la rutina p00:4079, con el banco que
    llega en A, que tambien guarda en la copia 0xC037) y la interrupcion
    (p00:4123 pone el 3, el de la musica; p00:412C repone el de la copia).
    Los bancos 3-15 se ejecutan o se leen ahi; solo el 3 tiene codigo.
Si alguna vez aparece un banco en dos ranuras, esta regla deja de valer para
ESE banco y habra que partirlo en dos modulos.

Uso como programa:
    paginas.py org <n>               imprime el org del banco n
    paginas.py lista                 imprime "n org" para los 16
    paginas.py corta <rom> <dir>     escribe <dir>/pNN.bin con cada banco
    paginas.py mide <rom>            cuenta las escrituras al mapper y las coteja
"""
import os
import re
import sys

TAM_PAGINA = 0x2000
N_PAGINAS = 16

R4, R6, R8, RA = 0x4000, 0x6000, 0x8000, 0xA000
# banco -> direccion de ejecucion. Medido, no supuesto: `paginas.py mide`.
ORG = {0: R4, 1: R6, 2: R8}
ORG.update({n: RA for n in range(3, 16)})
# Las escrituras al mapper que hace el programa: direccion -> (ranura, banco o
# None si va en A). Las cuenta `mide`, que falla si aparece otra.
ESCRITURAS = {
    0x406F: (R6, 1),      # INIT (p00:406C)
    0x4074: (R8, 2),      # INIT (p00:406C)
    0x407D: (RA, None),   # pone_banco_a000 (p00:4079, A = banco; tambien en la copia C037)
    0x4123: (RA, 3),      # la interrupcion: el banco 3, el de la musica
    0x412C: (RA, None),   # la interrupcion repone el de la copia C037
}
# Bytes que parecen `ld (nnnn),a` al mapper pero son datos (fuera del trazado:
# lo comprueba `make sanity`, que no deja salir datos como codigo).
NO_ES_CODIGO = {}


def org(p):
    """Direccion en la que se ejecuta el banco p."""
    return ORG[p]


def nombre(p):
    """Nombre del modulo del banco p: p00..p31."""
    return "p%02d" % p


def mide(rom):
    """Todos los bytes `32 nn nn` (ld (nnnn),a) a 0x6000-0x7FFF de los bancos
    con codigo, 0 a 3. Los de los bancos 4-15 son de graficos y datos: ninguno
    es codigo (`make sanity` lo coteja con el trazado)."""
    vistas = []
    for b in (0, 1, 2, 3):
        for o in range(b * TAM_PAGINA, (b + 1) * TAM_PAGINA - 2):
            if rom[o] == 0x32:
                w = rom[o + 1] | rom[o + 2] << 8
                if 0x6000 <= w < 0x8000:
                    vistas.append((o - b * TAM_PAGINA + ORG[b], w))
    return vistas


def main(argv):
    if len(argv) < 2:
        sys.exit(__doc__)
    if argv[1] == "org":
        print("%#06x" % org(int(argv[2], 10)))
    elif argv[1] == "lista":
        for p in range(N_PAGINAS):
            print("%d %#06x" % (p, org(p)))
    elif argv[1] == "corta":
        rom, dst = argv[2], argv[3]
        d = open(rom, "rb").read()
        if len(d) != TAM_PAGINA * N_PAGINAS:
            sys.exit("la ROM mide %d bytes y no %d" % (len(d), TAM_PAGINA * N_PAGINAS))
        os.makedirs(dst, exist_ok=True)
        for p in range(N_PAGINAS):
            with open(os.path.join(dst, nombre(p) + ".bin"), "wb") as f:
                f.write(d[p * TAM_PAGINA:(p + 1) * TAM_PAGINA])
        print("%d bancos de %d bytes en %s/" % (N_PAGINAS, TAM_PAGINA, dst))
    elif argv[1] == "mide":
        d = open(argv[2], "rb").read()
        vistas = mide(d)
        malas = 0
        ranura = {0x6000: R4, 0x6800: R6, 0x7000: R8, 0x7800: RA}
        for pc, w in vistas:
            r = ranura[w & 0xF800]
            ok = pc in ESCRITURAS and ESCRITURAS[pc][0] == r
            if pc in NO_ES_CODIGO:
                print("%04X  ld (%04X),a  NO es codigo: %s" % (pc, w, NO_ES_CODIGO[pc]))
                continue
            malas += not ok
            print("%04X  ld (%04X),a  -> ranura %#06x%s" % (
                pc, w, r, "" if ok else "   <- NO esperada"))
        print("%d escrituras al mapper en los bancos 0-3, %d fuera de la regla"
              % (len(vistas), malas))
        if malas:
            sys.exit(1)
    else:
        sys.exit(__doc__)


if __name__ == "__main__":
    main(sys.argv)
