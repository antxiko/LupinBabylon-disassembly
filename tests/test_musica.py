#!/usr/bin/env python3
"""Las musicas: el motor del cartucho ejecutado en nuestro emulador (tools/musica.py) da, cuadro a cuadro, el
mismo estado del PSG que grabo openMSX con el juego de verdad (tools/lanza_psg.ps1 + omsx_psg.tcl): aqui se
guarda el sha1 de esos estados (tests/datos/psg_openmsx.json) y se rehace el nuestro."""
import hashlib
import json
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import coteja_psg as C  # noqa: E402
import musica  # noqa: E402


class Musica(unittest.TestCase):

    def test_igual_que_openmsx(self):
        datos = json.load(open(os.path.join(RAIZ, "tests", "datos", "psg_openmsx.json")))
        self.assertEqual(sorted(int(n) for n in datos), sorted(p[0] for p in musica.PIEZAS))
        for n, d in datos.items():
            est = C.estados(d["ini"], C.nuestros(int(n), d["cuadros"]))
            self.assertEqual(hashlib.sha1(repr(est).encode()).hexdigest(), d["sha"], "pieza %s" % n)

    def test_los_mp3(self):
        for n, f, es, en, d in musica.PIEZAS:
            self.assertTrue(os.path.exists(os.path.join(RAIZ, "docs", "musica", f + ".mp3")), f)


if __name__ == "__main__":
    unittest.main()
