#!/usr/bin/env python3
"""Las hojas de graficos de la web, desde la ROM (tools/formatos.py): todos los dibujos del cartucho.

- sprites_tipo_NN.png: cada tipo de sprite (p01:6D6E) con todos sus cuadros, en el orden de sus listas, con la
  paleta de la fase 1 (los sprites usan la paleta de la fase en la que salen). Y una hoja de todos juntos.
- losetas_fase_N.png: el juego de losetas de cada fase (p00:47F1), 16 por fila.
- escena_*.png: las imagenes de las escenas (p02:8439/844D): mapa del banco 10 con las losetas de 11-13.
- letras.png: las 256 letras del banco 12 (p01:71B0).
Las hojas ampliadas (x3, NEAREST) enlazan la real 1:1.

Uso: graficos.py <carpeta>
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

FONDO = (40, 40, 60)


def hoja_sprites(rom, pal):
    from PIL import Image, ImageDraw
    filas = []
    for t in range(F.N_TIPOS):
        ims = []
        for a in F.direcciones(rom, t):
            for c in F.cuadros(rom, a):
                im, _, _ = F.pinta_cuadro(rom, t, c, pal)
                ims.append(im)
        filas.append(ims)
    ancho = max(sum(i.width + 4 for i in f) for f in filas) + 24
    alto = sum(max([i.height for i in f] + [8]) + 4 for f in filas)
    o = Image.new("RGB", (ancho, alto), FONDO)
    d = ImageDraw.Draw(o)
    y = 0
    for t, f in enumerate(filas):
        d.text((0, y), "%d" % t, fill=(255, 255, 255))
        x = 24
        for im in f:
            o.paste(im, (x, y), im)
            x += im.width + 4
        y += max([i.height for i in f] + [8]) + 4
    return o


def hoja_losetas(rom, n):
    from PIL import Image
    banco, jl = F.juego_losetas(rom, n)
    tabla = F.directorio(rom, banco)
    inicios = sorted(set(tabla) | {0xC000})
    fin = min(x for x in inicios if x > jl)
    cuantas = (fin - jl) // 32
    pal = [F.rgb(c) for c in F.paleta(rom, n)]
    filas = (cuantas + 15) // 16
    o = Image.new("RGB", (16 * 9, filas * 9), FONDO)
    px = o.load()
    for k in range(cuantas):
        x0, y0 = (k % 16) * 9, (k // 16) * 9
        for y in range(8):
            for x in range(4):
                v = F.byte(rom, banco, jl + 32 * k + 4 * y + x)
                px[x0 + 2 * x, y0 + y] = pal[v >> 4]
                px[x0 + 2 * x + 1, y0 + y] = pal[v & 15]
    return o


def guarda(im, carpeta, nombre):
    from PIL import Image
    im.save(os.path.join(carpeta, nombre + ".png"))
    im.resize((im.width * 3, im.height * 3), Image.NEAREST).save(os.path.join(carpeta, nombre + "_x3.png"))


def todos(carpeta):
    rom = F.carga_rom()
    guarda(hoja_sprites(rom, F.paleta(rom, 0)), carpeta, "sprites")
    for n in range(10):
        if False:
            continue
        guarda(hoja_losetas(rom, n), carpeta, "losetas_fase_%d" % (n + 1))
    for ix, nom in F.FICHAS_ESCENA.items():
        b = F.trozo(rom, 2, ix + 30, 3)
        filas = len(F.mapa_escena(rom, b[1])) // 32
        # la mujer aparece con los pasos de paleta de p02:8F9D: se pinta con el ultimo (p02:9017), el que se ve
        pal = F.paleta_lista(rom, 2, 0x9017 if nom == "mujer" else ix)
        F.pinta_escena(rom, b[1], b[2], pal, filas).save(
            os.path.join(carpeta, "escena_%s.png" % nom))
    pal_final = F.paleta_lista(rom, 2, 0x9869)
    for k in range(5):
        b = F.trozo(rom, 2, 0x988F + 4 * k, 3)
        F.pinta_escena(rom, b[1], b[2], pal_final).save(os.path.join(carpeta, "escena_final_%d.png" % (k + 1)))
    guarda(F.pinta_letras(rom), carpeta, "letras")


if __name__ == "__main__":
    todos(sys.argv[1])
