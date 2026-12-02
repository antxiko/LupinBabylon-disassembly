"""Los formatos contra el cartucho ejecutado (tools/lupin.py, con el guion de a_la_partida, anclado al listado).

- Habitacion: lo que p00:47BC deja en la VRAM (0C00h, 176 lineas) es lo que da formatos.vram_mapa.
- Sprites: p00:42D4 carga a Lupin (tipo 0, direccion 0, el cuadro C055) en el hueco 0: sus patrones en 7800h y
  sus colores en 7400h son los de formatos.cuadros / formatos.dibujo.
- Textos: el marcador (p01:71E5) escribe STAGE, LIFE, GUM y el dinero con las letras del banco 12.
- La clave de la pausa: F1 y S E T D M O D E dejan C0DD = 2 (p02:8E12); con eso p00:4498 rellena las vidas.
- La eleccion de fase al continuar: p01:6BBC con D = 1 y V + U pulsadas deja C036 = 3.
"""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))

import formatos as F  # noqa: E402
from lupin import Lupin, INIT, a_la_partida  # noqa: E402

TECLA = {"S": (5, 0x01), "E": (3, 0x04), "T": (5, 0x02), "D": (3, 0x02), "M": (4, 0x04), "O": (4, 0x10)}


class Ejecutado(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rom = F.carga_rom()
        cls.p = Lupin(cls.rom)
        cls.p.arranca_cartucho(INIT)
        a_la_partida(cls.p)
        cls.vram = bytes(cls.p.vdp.vram)
        cls.mem = bytes(cls.p.mem)

    def test_la_habitacion_es_la_del_mapa(self):
        self.assertEqual((self.p.mem[0xC036], self.p.mem[0xC034]), (0, 1))
        self.assertEqual(self.vram[0xC00:0xC00 + 22 * 8 * 0x80], F.vram_mapa(self.rom, 0, 1))

    def test_lupin_en_la_vram(self):
        # p00:42D4 la llama con C038 = 0 y C04D = 0; C055 es lo que haya (4 tras las escenas): p01:6D8F
        # cuenta C055 cuadros desde la lista de la direccion 0 y se pasa a la de detras
        self.assertEqual((self.mem[0xC038], self.mem[0xC04D]), (0, 0))
        n, esp, dib = F.cuadro_de(self.rom, 0, 0, self.mem[0xC055])
        pats = b"".join(F.dibujo(self.rom, 15, k, esp)[0] for k in dib)
        cols = b"".join(F.dibujo(self.rom, 15, k, esp)[1] for k in dib)
        self.assertEqual(self.vram[0x7800:0x7800 + 32 * n], pats)
        self.assertEqual(self.vram[0x7400:0x7400 + 16 * n], cols)

    def test_el_marcador(self):
        def letra(c, vram_dir):
            for y in range(8):
                self.assertEqual(self.vram[vram_dir + 0x80 * y:vram_dir + 0x80 * y + 4],
                                 F.trozo(self.rom, 12, 0xA000 + 32 * c + 4 * y, 4))
        # STAGE・ en 0008h y LIFE en la linea siguiente (FE: +400h)
        txt = F.trozo(self.rom, 1, 0x728D, 12)
        self.assertEqual(F.texto(txt), "STAGE・\nLIFE")
        for i, c in enumerate(txt[:6]):
            letra(c, 0x0008 + 4 * i)
        for i, c in enumerate(txt[7:11]):
            letra(c, 0x0408 + 4 * i)
        self.assertEqual(F.texto(F.trozo(self.rom, 1, 0x7299, 4)), "GUM")
        # la fase: C036 + EEh, el "1"
        letra(0xEE, 0x0020)

    def test_clave_de_la_pausa(self):
        p = self.p
        self.assertEqual(p.mem[0xC0DD], 0)
        p.teclas[6] = 0xDF                      # F1
        p.hasta(0x40FB)                         # la pausa espera a que se suelte
        p.teclas.clear()
        p.hasta(0x8E1D)                         # p02:8E12: el bucle de la pausa
        for k in "SETDMODE":
            fila, m = TECLA[k]
            p.teclas[fila] = 0xFF ^ m
            p.cuadros(2)
            p.teclas.clear()
            p.cuadros(2)
        self.assertEqual(p.mem[0xC0DD], 2)
        p.teclas[6] = 0xDF
        p.hasta(0x4107)                         # sale de la pausa
        p.teclas.clear()

    def test_texto_de_la_presentacion(self):
        # p02:8577 pinta la primera pagina (6 filas de 19 losetas del banco 12) en la VRAM 0C1Ch y espera en
        # p02:864A: lo que hay alli es lo que da formatos.ficha_texto
        q = Lupin(self.rom)
        q.arranca_cartucho(INIT)
        q.hasta(0x864A, 3000)
        cab, filas = F.ficha_texto(self.rom, 0x91F5)
        n, vram, bpl, l, h = cab
        self.assertEqual((vram, l, h), (0x0C1C, 19, 6))
        v = q.vdp.vram
        for f in range(h):
            for c, t in enumerate(filas[f]):
                for y in range(8):
                    o = vram + 0x400 * f + 0x80 * y + 4 * c
                    self.assertEqual(bytes(v[o:o + 4]), F.trozo(self.rom, 12, 0xA000 + 32 * t + 4 * y, 4),
                                     "fila %d columna %d" % (f, c))
        self.assertEqual(F.lineas_texto(filas)[0], "あなたがルパンね。")

    def test_eleccion_de_fase(self):
        q = Lupin(self.rom)
        q.arranca_cartucho(INIT)
        q.cuadros(5)
        q.teclas[5] = 0xF3                      # V y U pulsadas (bits 3 y 2 a 0): 0011 = 3
        q.llama(0x6BBC, d=1)
        self.assertEqual(q.mem[0xC036], 3)


if __name__ == "__main__":
    unittest.main()
