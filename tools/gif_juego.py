#!/usr/bin/env python3
"""GIF jugados: el cartucho ejecutado en nuestro emulador (tools/lupin.py), unos segundos en una habitacion.

Una partida (el guion de lupin.a_la_partida), copiada recien empezada para cada habitacion, y para ir a ella lo mismo que hace el juego al
salir por la derecha: C036 = la fase, C034 = la habitacion - 1 y C013 = 2; en el turno de Lupin, p00:4842 lo
lleva a p00:4880, que sube C034 y monta la habitacion entrando por la izquierda (p00:48DD: el mapa, la paleta,
los enemigos de p01:7A20). Antes se pone la clave de la pausa (C0DD = 2, lo que deja p02:8E4F al teclear
SETDMODE): las vidas se rellenan y la grabacion no se corta. Lupin entra a Y = 60h, anda un poco a la derecha
(GTSTCK 0 = 3, cuadros 20-69, lo justo para pasar las columnas que hacen salir a los enemigos, p00:5CF2) y
luego se queda quieto saltando cada 2 segundos (la barra espaciadora). Solo se graba la habitacion (las lineas 24-199): el marcador no se repinta.

Uso: gif_juego.py <carpeta>          los de la web (SALAS)
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402
from lupin import Lupin, INIT, a_la_partida  # noqa: E402

RECORTE = (0, 24, 256, 200)


def a_la_habitacion(p, fase, hab):
    """La habitacion hab (1-...) de la fase (1-7), como la monta el juego. Las del laberinto de la fase 7
    (desde la 11) por donde se llega a ellas: C013 = 5 (p00:48B1, la siguiente subiendo)."""
    p.mem[0xC036] = fase - 1
    p.mem[0xC034] = hab - 1
    p.mem[0xC100] = 0x60
    p.mem[0xC013] = 5 if (fase == 7 and hab > 10) else 2
    p.hasta(0x48DD)                 # p00:4842 -> 4880 -> 48A8 -> monta_todo
    p.hasta(0x4244)


def graba(p, ruta, cuadros=480, cada=3):
    fotos = []
    for k in range(cuadros):
        p.palanca[0] = 3 if 20 <= k < 70 else 0
        if k % 120 == 100:
            p.botones.add(0)
        elif k % 120 == 106:
            p.botones.discard(0)
        p.cuadros(1)
        if k % cada == 0:
            fotos.append(p.foto().crop(RECORTE))
    p.palanca.clear()
    p.botones.clear()
    fotos[0].save(ruta, save_all=True, append_images=fotos[1:], duration=int(1000 * cada / 60), loop=0)
    return len(fotos)


# (nombre, fase, habitacion): una por tipo de enemigo, donde sale (p01:7A20), y la losa de cada fase
SALAS = [
    ("f1_h1", 1, 1),     # 9 el maton
    ("f1_h3", 1, 3),     # 11 y 16
    ("f1_h4", 1, 4),     # 8 la mujer de rojo
    ("f1_h6", 1, 6),     # 1 y 16
    ("f1_h8", 1, 8),     # 23 la losa y 15 el forzudo
    ("f2_h1", 2, 1),     # 1, 13 y 16
    ("f2_h2", 2, 2),     # 4, 4 y 6
    ("f2_h4", 2, 4),     # 3, 19 y 15
    ("f2_h6", 2, 6),     # 2 y 13
    ("f2_h9", 2, 9),     # 2 y 17
    ("f2_h14", 2, 14),   # 18 y 12
    ("f3_h12", 3, 12),   # 2, 5 y 23
    ("f4_h8", 4, 8),     # 2 y 14
    ("f5_h1", 5, 1),     # 2
    ("f6_h2", 6, 2),     # 7 y 14
    ("f6_h5", 6, 5),     # 7, 11, 14 y 6
    ("f7_h3", 7, 3),     # 10, 14 y 6
    ("f7_h19", 7, 19),   # 22 y 23: el final
]


def todos(carpeta, solo=None):
    rom = F.carga_rom()
    p = Lupin(rom)
    p.arranca_cartucho(INIT)
    a_la_partida(p)
    p.mem[0xC0DD] = 2
    import copy
    inicio = copy.deepcopy(p)
    for nom, fase, hab in SALAS:
        if solo and nom not in solo:
            continue
        p = copy.deepcopy(inicio)       # cada habitacion desde la partida recien empezada
        a_la_habitacion(p, fase, hab)
        n = graba(p, os.path.join(carpeta, "sala_%s.gif" % nom))
        print(nom, n, "cuadros", flush=True)


if __name__ == "__main__":
    todos(sys.argv[1], sys.argv[2:])
