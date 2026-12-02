#!/usr/bin/env python3
"""Las imagenes de la web dibujadas desde la ROM con tools/formatos.py (nada de capturas).

Los mapas: cada fase es una tira de habitaciones de izquierda a derecha (p00:4858 y p00:4880 bajan y suben
C034). Cada habitacion se pinta como p00:47BC (formatos.pinta_mapa) y encima lleva una franja con su numero,
sus enemigos (p01:7A20, con el sitio de p01:7BEB: D derecha, I izquierda, o su casilla de 16x16 marcada en el
dibujo) y sus tesoros (p01:7ECF, el tipo y el sitio). La fase 7 sigue de la 10 a la 19 hacia arriba: en esas
habitaciones el suelo de arriba del todo lleva a la siguiente (p01:6FCD, C013 = 5) y salir por un lado devuelve a
la 10 (p00:490F): van en una columna aparte, la 19 arriba.

Cada mapa se guarda a 1:1 (fase_N.png) y reducido a 1/4 con Image.BOX (fase_N_peq.png) para la pagina.

Uso: imagenes.py <carpeta>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

FRANJA = 14


def enemigos(rom, n, h):
    p = F.palabra(rom, 1, 0x7A20 + 2 * n)
    tipos = list(F.trozo(rom, 1, p + 5 * h, 5))
    s = F.palabra(rom, 1, 0x7BEB + 2 * n)
    sitios = list(F.trozo(rom, 1, s + 4 * h, 4)) + [None]
    return [(t, sitios[k]) for k, t in enumerate(tipos) if t != 0xFF]


def tesoros(rom, n, h):
    p = F.palabra(rom, 1, 0x7ECF + 2 * n)
    q = F.palabra(rom, 1 if p < 0x8000 else 2, p + 2 * h)
    if not 0x7EDD <= q < 0x8140:
        # la tabla de la fase 7 solo tiene 17 palabras (habitaciones 0-16): en las 17-19 p01:6A5A lee lo que
        # sigue, la lista de 8083h, como si fueran punteros (3701h, 1FB8h, 0212h): no se dibuja
        return []
    k = F.byte(rom, 1 if q < 0x8000 else 2, q)
    out = []
    for i in range(k):
        a = q + 1 + 4 * i
        t = tuple(F.byte(rom, 1 if a + j < 0x8000 else 2, a + j) for j in range(4))
        if t[0] < 0xE0:          # Y = E0: un tesoro vacio, fuera de la pantalla (la lista de 7F0Dh)
            out.append(t)
    return out


def habitacion(rom, n, h):
    from PIL import Image, ImageDraw
    im = F.pinta_mapa(rom, n, h)
    out = Image.new("RGB", (256, 176 + FRANJA), (24, 24, 40))
    out.paste(im, (0, FRANJA))
    d = ImageDraw.Draw(out)
    txt = "%d" % h
    for t, s in enemigos(rom, n, h):
        lado = "D" if s == 0 else "I" if s == 1 else ""
        txt += "  %d%s" % (t, lado)
        if s not in (0, 1, None):
            y, x = 16 * (s >> 4), 16 * (s & 15)
            d.rectangle((x, FRANJA + y, x + 15, FRANJA + y + 15), outline=(255, 64, 64))
            d.text((x + 2, FRANJA + y + 2), str(t), fill=(255, 64, 64))
    for y, x, tipo, c in tesoros(rom, n, h):
        yy = y + 1 - 24
        d.rectangle((x, FRANJA + yy, x + 15, FRANJA + yy + 15), outline=(255, 230, 0))
        d.text((x + 2, FRANJA + yy + 2), "$", fill=(255, 230, 0))
    if any(t == 23 for t, s in enemigos(rom, n, h)):
        txt += "  LOSA"
    d.text((3, 2), txt, fill=(255, 255, 255))
    return out


def mapa_fase(rom, n, habs, vertical=False):
    from PIL import Image
    ims = [habitacion(rom, n, h) for h in habs]
    if vertical:
        out = Image.new("RGB", (256, len(ims) * (176 + FRANJA)))
        for k, im in enumerate(reversed(ims)):
            out.paste(im, (0, k * (176 + FRANJA)))
    else:
        out = Image.new("RGB", (len(ims) * 256, 176 + FRANJA))
        for k, im in enumerate(ims):
            out.paste(im, (k * 256, 0))
    return out


def guarda(im, carpeta, nombre):
    from PIL import Image
    im.save(os.path.join(carpeta, nombre + ".png"))
    im.resize((im.width // 4, im.height // 4), Image.BOX).save(os.path.join(carpeta, nombre + "_peq.png"))


def todos(carpeta):
    rom = F.carga_rom()
    for n in range(7):
        hs = [h for h, a in F.habitaciones(rom, n)]
        if n == 6:
            guarda(mapa_fase(rom, n, [h for h in hs if h <= 9]), carpeta, "fase_7")
            guarda(mapa_fase(rom, n, [h for h in hs if h >= 10], vertical=True), carpeta, "fase_7_laberinto")
        else:
            guarda(mapa_fase(rom, n, hs), carpeta, "fase_%d" % (n + 1))
    for n, nom in ((7, "premio_1"), (8, "premio_2"), (9, "celda")):
        F.pinta_mapa(rom, n, 1).save(os.path.join(carpeta, nom + ".png"))


if __name__ == "__main__":
    todos(sys.argv[1])
