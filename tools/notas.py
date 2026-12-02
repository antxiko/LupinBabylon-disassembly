#!/usr/bin/env python3
"""Mete directivas C/L/B en src/pNN.notes, delante del bloque de zonas que
escribe tools/zonas.py. Una C o L de la misma direccion se sustituye (y se
avisa, para no pisar sin querer un comentario bueno); las B se anaden.

Uso: notas.py <banco> <fichero|->
"""
import os
import sys

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
MARCA = "# ---- zonas de datos:"


def clave(ln):
    p = ln.split(None, 2)
    if len(p) >= 2 and p[0] in ("C", "L"):
        return p[0], int(p[1], 0)
    return None


def main(argv):
    b = int(argv[1])
    ruta = os.path.join(RAIZ, "src", "p%02d.notes" % b)
    txt = open(ruta, encoding="utf-8").read()
    i = txt.find(MARCA)
    cab, zonas = (txt[:i], txt[i:]) if i >= 0 else (txt, "")
    viejas = cab.rstrip("\n").split("\n")
    nuevas = [ln.rstrip() for ln in (sys.stdin if argv[2] == "-" else open(argv[2], encoding="utf-8"))
              if ln.strip() and not ln.startswith("#")]
    claves = {clave(n): n for n in nuevas if clave(n)}
    out = []
    for v in viejas:
        k = clave(v)
        if k in claves:
            if v != claves[k]:
                print("sustituye:", v[:90])
            continue
        out.append(v)
    out += nuevas
    open(ruta, "w", encoding="utf-8", newline="\n").write("\n".join(out) + "\n\n" + zonas)
    print("p%02d: %d lineas metidas" % (b, len(nuevas)))


if __name__ == "__main__":
    main(sys.argv)
