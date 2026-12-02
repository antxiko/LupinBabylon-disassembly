#!/usr/bin/env python3
"""Lo que se ha MEDIDO del cartucho, clavado para que no se deshaga solo.

Estas comprobaciones necesitan la ROM. Si no esta, NO se saltan: se hacen
sobre la ROM que sale de reensamblar el listado publicado (src/*.asm) con
pasmo, que es la misma byte a byte (make verify lo comprueba).

Cada una corresponde a una afirmacion de las notas o de la web, y todas leen
el binario: ninguna compara una constante contra si misma.
"""
import hashlib
import os
import re
import subprocess
import sys
import tempfile
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))

from paginas import ORG, TAM_PAGINA, N_PAGINAS, ESCRITURAS, NO_ES_CODIGO, mide  # noqa: E402

ROM = os.path.join(RAIZ, "babylon.rom")
SHA = "fc196d14088481b8068c0b7d2f8ab89ab5c13dc851beda40147c9d172b11c103"


def carga_rom():
    """La ROM de la raiz o, si no esta, la del listado reensamblado."""
    if os.path.exists(ROM):
        return open(ROM, "rb").read()
    trozos = []
    with tempfile.TemporaryDirectory() as tmp:
        for p in range(N_PAGINAS):
            asm = os.path.join(RAIZ, "src", "babylon_p%02d.asm" % p)
            out = os.path.join(tmp, "p%02d.bin" % p)
            subprocess.run(["pasmo", "--bin", asm, out], check=True, capture_output=True)
            trozos.append(open(out, "rb").read())
    return b"".join(trozos)


class Cartucho(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        cls.rom = carga_rom()

    def pb(self, banco, addr, n):
        o = banco * TAM_PAGINA + (addr - ORG[banco])
        return self.rom[o:o + n]

    def w(self, banco, addr):
        b = self.pb(banco, addr, 2)
        return b[0] | b[1] << 8

    def test_rom_entera(self):
        self.assertEqual(len(self.rom), 16 * 8192)
        self.assertEqual(hashlib.sha256(self.rom).hexdigest(), SHA)

    def test_cabecera_e_init(self):
        self.assertEqual(self.pb(0, 0x4000, 4), b"AB\x11\x40")

    def test_init_fija_los_bancos(self):
        # p00:406C di / ld a,1 / ld (6841h),a / ld a,2 / ld (7041h),a / ld a,3
        # y p00:4079 ld (C037h),a / di / ld (7841h),a / ei / ret
        self.assertEqual(self.pb(0, 0x406C, 13), bytes.fromhex("f33e013241683e023241703e03"))
        self.assertEqual(self.pb(0, 0x4079, 9), bytes.fromhex("3237c0f33241 78fbc9".replace(" ", "")))

    def test_ascii8_y_regla_de_org(self):
        vistas = mide(self.rom)
        self.assertEqual(sorted(pc for pc, _ in vistas), sorted(set(ESCRITURAS) | set(NO_ES_CODIGO)))
        for b in range(4):
            trozo = self.rom[b * TAM_PAGINA:(b + 1) * TAM_PAGINA]
            for reg in (b"\x32\x00\x50", b"\x32\x00\x90", b"\x32\x00\xb0"):
                self.assertNotIn(reg, trozo)

    def test_interrupcion_en_h_timi(self):
        # p00:405A ld a,C3h / ld (FD9Fh),a / ld hl,4119h / ld (FDA0h),hl
        self.assertEqual(self.pb(0, 0x405A, 11), bytes.fromhex("3ec3329ffd21194122a0fd"))
        # p00:4121 el banco 3, call A009, el banco de la copia C037
        self.assertEqual(self.pb(0, 0x4121, 14), bytes.fromhex("3e03325678cd09a03a37c0325778"))

    def test_makefile_y_paginas_dicen_lo_mismo(self):
        mk = open(os.path.join(RAIZ, "Makefile"), encoding="utf-8").read()
        for p in range(N_PAGINAS):
            m = re.search(r"^ORG_%02d = (0x[0-9a-f]+)$" % p, mk, re.M)
            self.assertEqual(int(m.group(1), 16), ORG[p], "banco %d" % p)

    def test_tablas_de_saltos_pegadas(self):
        # `ld hl,tabla / call 70ABh / jp (hl)` con la tabla justo detras: 9 en el banco 0
        n = re.findall(rb"\x21(..)\xcd\xab\x70\xe9", self.rom[:TAM_PAGINA], re.S)
        self.assertEqual(len(n), 9)
        # p01:70AB: HL = palabra A de la tabla HL
        self.assertEqual(self.pb(1, 0x70AB, 14), bytes.fromhex("d5875f3e008f5719 5e2356ebd1c9".replace(" ", "")))

    def test_clave_de_la_pausa(self):
        # p02:8E5D: (fila, mascara) de S E T D M O D E, FF y el bit 2
        self.assertEqual(self.pb(2, 0x8E5D, 18), bytes.fromhex("050103040502030204040410030203 04ff02".replace(" ", "")))
        # p02:8E4B: ld a,(C0DDh) / xor b / ld (C0DDh),a
        self.assertEqual(self.pb(2, 0x8E4B, 7), bytes.fromhex("3addc0a832ddc0"))
        # p00:4498: con C0DD bit 1, las vidas a 8
        self.assertEqual(self.pb(0, 0x4498, 11), bytes.fromhex("3addc0e6022809 3e08327fc0".replace(" ", ""))[:11])

    def test_eleccion_de_fase(self):
        # p01:6BBC: con D <> 0, SNSMAT de la fila 5; >= F0h y < 7 a C036
        self.assertEqual(self.pb(1, 0x6BBC, 22), bytes.fromhex("7ab7cace6b3e05cd4101fef0d8e60ffe07d03236c0c9"))
        # y p00:421F la llama solo al continuar (D <> 0)
        self.assertEqual(self.pb(0, 0x4217, 11), bytes.fromhex("7ab728077b3236c0cdbc6b"))

    def test_fases(self):
        # p01:78B8: 10 fases (banco, losetas, base, 0)
        f = [tuple(self.pb(1, 0x78B8 + 4 * n, 3)) for n in range(10)]
        self.assertEqual([x[0] for x in f], [7, 4, 5, 6, 8, 6, 7, 8, 5, 5])

    def test_musica(self):
        # A00C apunta a la cabecera A480; el banco 3 lleva el motor
        self.assertEqual(self.w(3, 0xA00C), 0xA480)
        self.assertEqual(self.pb(3, 0xA000, 12), bytes.fromhex("c30ea0c317a0c32aa0c3b5a0"))


if __name__ == "__main__":
    unittest.main()
