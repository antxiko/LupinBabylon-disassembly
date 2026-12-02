"""Los decodificadores de tools/formatos.py contra lo que dice el codigo."""
import os
import subprocess
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402


class Formatos(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.rom = F.carga_rom()

    def test_habitaciones_de_32x21(self):
        # p01:6D00 descomprime cada mapa a 672 bytes (21 filas de 32): las 7 fases y las 3 de dentro
        cuantas = []
        for n in range(F.N_FASES):
            hs = F.habitaciones(self.rom, n)
            cuantas.append(len(hs))
            for h, a in hs:
                self.assertEqual(len(F.mapa(self.rom, n, h)[0]), 672, "fase %d hab %d" % (n, h))
        self.assertEqual(cuantas, [8, 23, 12, 12, 6, 8, 19, 1, 1, 1])

    def test_ultima_habitacion_de_p00_493F(self):
        # p00:4886: la ultima habitacion + 1 a la que se llega andando; la fase 7 sigue por el laberinto
        tope = F.trozo(self.rom, 0, 0x493F, 7)
        for n in range(6):
            self.assertEqual(tope[n] - 1, len(F.habitaciones(self.rom, n)), "fase %d" % n)
        self.assertEqual(tope[6] - 1, 18)

    def test_sprites(self):
        # 42 tipos; Lupin (tipo 0) en el banco 15 con 5 sprites; la losa (tipo 23) en el 9
        self.assertEqual(F.banco_sprite(self.rom, 0), 15)
        self.assertEqual(len(F.desplazamientos(self.rom, 0)) + 1, 5)
        self.assertEqual(F.banco_sprite(self.rom, 23), 9)
        for t in range(F.N_TIPOS):
            for a in F.direcciones(self.rom, t):
                for n, esp, dib in F.cuadros(self.rom, a):
                    self.assertLessEqual(n, 8)
                    if esp:   # los cuadros en espejo solo salen del banco 15 (p00:4AB1)
                        self.assertEqual(F.banco_sprite(self.rom, t), 15, "tipo %d" % t)

    def test_musica(self):
        self.assertEqual(F.n_canciones(self.rom), 32)
        for k in range(32):
            fichas, _ = F.cancion(self.rom, k)
            for c, p in fichas:
                self.assertIn(F.voz(self.rom, p)[1], ("EF", "vuelta"))

    def test_todo_explicado(self):
        r = subprocess.run([sys.executable, os.path.join(RAIZ, "tools", "presupuesto.py"),
                            os.path.join(RAIZ, "work"), os.path.join(RAIZ, "src")],
                           capture_output=True, text=True)
        self.assertIn("100.00 %", r.stdout)


if __name__ == "__main__":
    unittest.main()
