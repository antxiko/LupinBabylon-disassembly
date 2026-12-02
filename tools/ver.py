#!/usr/bin/env python3
"""El listado de un banco, compacto, para leerlo: `direccion instruccion ; comentario`, sin los bytes.
Herramienta de mano.

Uso:  ver.py <banco> <desde> <hasta>     (hex)
"""
import os
import re
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
LINEA = re.compile(r"^\t(\S.*?)\t+;([0-9a-f]{4})(?:\s+;\s*(.*))?$")


def lineas(b):
    out = []
    for ln in open(os.path.join(RAIZ, "src", "babylon_p%02d.asm" % b), encoding="utf-8"):
        ln = ln.rstrip("\n")
        m = LINEA.match(ln)
        if m:
            out.append((int(m.group(2), 16), re.sub(r"\s+", " ", m.group(1)), m.group(3) or ""))
        elif re.match(r"^[A-Za-z_]\w*:", ln):
            out.append((None, ln, ""))
    return out


def main(b, a, z):
    a, z = int(a, 16), int(z, 16)
    dentro = False
    for ad, ins, c in lineas(int(b)):
        if ad is not None:
            dentro = a <= ad < z
        if dentro:
            if ad is None:
                print(ins)
            else:
                print("%04X %s%s" % (ad, ins, ("  ; " + c[:60]) if c else ""))


if __name__ == "__main__":
    main(*sys.argv[1:4])
