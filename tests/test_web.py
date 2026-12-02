"""La web (docs/): las cifras de la portada son las medidas, cada pagina tiene su pareja, lo enlazado existe, no hay
nombres de otros juegos de la serie, y lo que cuentan Curiosidades lo dice la ROM."""
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DOCS = os.path.join(RAIZ, "docs")
sys.path.insert(0, os.path.join(RAIZ, "tools"))


def paginas():
    out = []
    for base in (DOCS, os.path.join(DOCS, "es")):
        for f in sorted(os.listdir(base)):
            if f.endswith(".md"):
                out.append(os.path.join(base, f))
    return out


def dir_rom(rom, banco, a):
    return rom[banco * 0x2000 + (a & 0x1FFF)]


class LaWeb(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        import formatos as F
        cls.rom = F.carga_rom()

    def test_las_cifras_son_las_medidas(self):
        import contenido_web as W
        code = data = 0
        for b in range(16):
            with open(os.path.join(RAIZ, "work", "p%02d.trace.json" % b)) as f:
                t = json.load(f)
            for k, a, z in t["blocks"]:
                if k == "c":
                    code += z - a
                else:
                    data += z - a
        self.assertEqual((W.CODIGO, W.DATOS), (code, data))
        self.assertEqual(code + data, 131072)
        ins = com = rut = 0
        for b in range(16):
            for ln in open(os.path.join(RAIZ, "src", "babylon_p%02d.asm" % b), encoding="utf-8"):
                if re.match(r"^[A-Za-z_]\w*:", ln) and not ln.startswith("DATA_"):
                    rut += 1
                if b > 3:
                    continue
                m = re.match(r"^\t.*;([0-9a-f]{4})(.*)$", ln)
                if m and not ln.startswith(("\tdefb", "\tdefw")):
                    ins += 1
                    com += ";" in m.group(2)
        self.assertEqual((W.RUTINAS, W.INSTRUCCIONES, W.COMENTARIOS), (rut, ins, com))
        self.assertGreaterEqual(100.0 * com / ins, 40.0)

    def test_cada_pagina_tiene_pareja(self):
        import contenido_web as W
        for bloque in W.PAGINAS:
            for en, es, *_ in bloque:
                self.assertTrue(os.path.exists(os.path.join(DOCS, en.replace(".html", ".md"))), en)
                self.assertTrue(os.path.exists(os.path.join(DOCS, "es", es.replace(".html", ".md"))), es)

    def test_lo_enlazado_existe(self):
        for ruta in paginas():
            texto = open(ruta, encoding="utf-8").read()
            for m in re.finditer(r"\]\(([^)#]+\.(?:png|gif|mp3))\)", texto):
                destino = os.path.normpath(os.path.join(os.path.dirname(ruta), m.group(1)))
                self.assertTrue(os.path.exists(destino), "%s -> %s" % (ruta, m.group(1)))

    def test_sin_nombres_de_otros_juegos(self):
        prohibidos = ("Cagliostro", "Clarisse", "Konami", "Malaya", "Pony Canyon", "Higemaru", "Capcom", "Golvellius", "Compile", "Alcazar",
                      "Activision", "Snatcher", "Rastan", "Taito", "consola", "console")
        extra = [os.path.join(RAIZ, f) for f in ("README.md", "README.es.md", "AVISO-LEGAL.md", "LEGAL-NOTICE.md",
                                                 "LICENSE")]
        extra += [os.path.join(RAIZ, "tools", f) for f in ("contenido_web.py", "make_web.py", "jekyll.py")]
        extra += [os.path.join(DOCS, "index.html"), os.path.join(DOCS, "es", "index.html")]
        for ruta in paginas() + [x for x in extra if os.path.exists(x)]:
            texto = open(ruta, encoding="utf-8").read()
            for p in prohibidos:
                self.assertNotIn(p, texto, "%s: %s" % (ruta, p))

    def test_lo_que_dicen_las_curiosidades(self):
        import formatos as F
        r = self.rom
        # la errata: un A7h (el ゛) encima de la タ de ロゼッタ en la segunda linea de p02:9306
        cab, filas = F.ficha_texto(r, 0x9306)
        self.assertIn("ロゼッダ", F.lineas_texto(filas)[1])
        # p00:5B7A: 7 palabras de las fases 1-7 y luego la tabla 5B88, de palabras 0020h
        t = [dir_rom(r, 0, 0x5B7A + 2 * i) | dir_rom(r, 0, 0x5B7B + 2 * i) << 8 for i in range(10)]
        self.assertEqual(t[:7], [0x5B88] * 7)
        self.assertEqual(t[7:], [0x0020] * 3)
        # la tabla de tesoros de la fase 7: las palabras 17-19 son la lista de 8083h
        w = [dir_rom(r, 2, 0x8061 + 2 * i) | dir_rom(r, 2, 0x8062 + 2 * i) << 8 for i in range(20)]
        self.assertEqual(w[17:], [0x3701, 0x1FB8, 0x0212])
        # tres nop en p00:46FC y el `ld d,e` de p01:6F75
        self.assertEqual(bytes(dir_rom(r, 0, a) for a in range(0x46FC, 0x46FF)), bytes(3))
        self.assertEqual(dir_rom(r, 1, 0x6F75), 0x53)
        # el resto del banco 5: un mapa RLE de 612 bytes en BED0h
        self.assertEqual(len(F.descomprime(r, 5, 0xBED0)[0]), 612)


if __name__ == "__main__":
    unittest.main()
