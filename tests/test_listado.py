#!/usr/bin/env python3
"""El listado comentado: cada banco de codigo con al menos el 40 % de sus
instrucciones comentadas y ninguna rutina floja (menos de 1 de cada 10)."""
import os
import re
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def rutinas(b):
    out, nombre, n, c = [], "(cabecera)", 0, 0
    for ln in open(os.path.join(RAIZ, "src", "babylon_p%02d.asm" % b), encoding="utf-8"):
        m = re.match(r"^([A-Za-z_][A-Za-z_0-9]*):", ln)
        if m:
            if n:
                out.append((nombre, n, c))
            nombre, n, c = m.group(1), 0, 0
            continue
        m = re.match(r"^\t(.*?);([0-9a-f]{4})(.*)$", ln.rstrip())
        if m and "defb" not in m.group(1):
            n += 1
            c += bool(m.group(3).strip())
    if n:
        out.append((nombre, n, c))
    return out


class Listado(unittest.TestCase):

    def test_cada_banco_al_40_por_ciento(self):
        for b in range(4):
            r = rutinas(b)
            n = sum(x[1] for x in r)
            c = sum(x[2] for x in r)
            self.assertGreaterEqual(c / n, 0.40, "banco %d: %d de %d" % (b, c, n))

    def test_ninguna_rutina_floja(self):
        for b in range(4):
            flojas = [x[0] for x in rutinas(b) if x[1] >= 10 and x[2] * 10 < x[1]]
            self.assertEqual(flojas, [], "banco %d" % b)


if __name__ == "__main__":
    unittest.main()
