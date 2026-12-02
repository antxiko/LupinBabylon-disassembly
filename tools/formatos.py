#!/usr/bin/env python3
"""Los formatos de los datos del cartucho, leidos en el codigo que los usa.

Cada decodificador sigue byte a byte a la rutina del juego que lee ese dato,
y dice donde empieza y donde acaba lo que ha leido: eso es lo que luego se
declara en las notas como datos explicados (tools/zonas.py).

FASES (p01:78B8, 4 bytes por fase; p00:4313 la lee con C036 = fase 0-9):
    banco del mapa, palabra del juego de losetas, palabra de la habitacion 0, 0.
    Las fases 0-6 son las siete del juego; la 7 y la 8, las dos escenas de
    p01:61F9 y p01:650A; la 9, la habitacion de p00:5F6A.

HABITACIONES (p00:4313): en el banco de la fase, la palabra (habitacion +
    base) de la tabla de A000 apunta a los datos comprimidos, que p01:6D00
    descomprime en C660 (32 x 22 losetas, un byte cada una):
        00-7F        esa loseta
        80-BF n      (n & 3F) + 1 veces el byte siguiente
        C0-FE ... FF (n & 3F) + 1 veces la tira de bytes hasta el FF
        FF           se acabo
    La habitacion 0 no existe: la palabra de la base es el juego de losetas.

LOSETAS (p00:47F1): 8x8 puntos de SCREEN 5, 32 bytes (8 lineas de 4), la
    loseta n en (juego + 32 n). p00:47BC pinta las 22 filas de 32 desde la
    linea 24 de la VRAM (0x0C00).

PALETAS (p00:435E): por fase, la palabra de p01:7778 apunta a 15 colores de
    2 bytes (RB, 0G) que van del color 1 al 15 por el puerto 0x9A.
"""
import os

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TAM = 0x2000
ORG = {0: 0x4000, 1: 0x6000, 2: 0x8000}


def carga_rom():
    return open(os.path.join(RAIZ, "babylon.rom"), "rb").read()


def byte(rom, banco, a):
    """El byte de la direccion a del banco, en su ranura (0-2 fijas, 3-15 en A000)."""
    return rom[banco * TAM + (a - ORG.get(banco, 0xA000))]


def palabra(rom, banco, a):
    return byte(rom, banco, a) | byte(rom, banco, a + 1) << 8


def trozo(rom, banco, a, n):
    o = banco * TAM + (a - ORG.get(banco, 0xA000))
    return rom[o:o + n]


# ------------------------------------------------------------------ fases
N_FASES = 10


def fase(rom, n):
    """(banco, palabra del juego de losetas, palabra base de las habitaciones)."""
    b = trozo(rom, 1, 0x78B8 + 4 * n, 4)
    return b[0], b[1], b[2]


def directorio(rom, banco):
    """Las palabras de la tabla de A000 de un banco de mapas: hasta la primera
    direccion que apunta (la tabla acaba donde empiezan los datos)."""
    n = (palabra(rom, banco, 0xA000) - 0xA000) // 2
    return [palabra(rom, banco, 0xA000 + 2 * i) for i in range(n)]


def habitaciones(rom, n):
    """Las habitaciones de la fase n: [(numero, direccion)], de la 1 a la que
    toque. Una fase acaba donde empieza la siguiente que use el mismo banco
    (o al final de la tabla del banco)."""
    banco, jl, base = fase(rom, n)
    tabla = directorio(rom, banco)
    otras = sorted({fase(rom, m)[2] for m in range(N_FASES)
                    if fase(rom, m)[0] == banco and fase(rom, m)[2] > base})
    fin = otras[0] if otras else len(tabla)
    return [(h, tabla[base + h]) for h in range(1, fin - base)]


def descomprime(rom, banco, a):
    """Como p01:6D00: (bytes, direccion tras el FF)."""
    out = bytearray()
    while True:
        v = byte(rom, banco, a)
        a += 1
        if v < 0x80:
            out.append(v)
            continue
        if v == 0xFF:
            return bytes(out), a
        n = (v & 0x3F) + 1
        if not v & 0x40:
            out += bytes([byte(rom, banco, a)]) * n
            a += 1
        else:
            ini = a
            tira = bytearray()
            while byte(rom, banco, a) != 0xFF:
                tira.append(byte(rom, banco, a))
                a += 1
            out += bytes(tira) * n
            a += 1


def mapa(rom, n, h):
    """Las losetas de la habitacion h de la fase n (lo que queda en C660) y
    el tramo leido."""
    banco, _, base = fase(rom, n)
    a = directorio(rom, banco)[base + h]
    datos, fin = descomprime(rom, banco, a)
    return datos, (a, fin)


def juego_losetas(rom, n):
    """(banco, direccion) del juego de losetas de la fase n."""
    banco, jl, _ = fase(rom, n)
    return banco, directorio(rom, banco)[jl]


def paleta(rom, n):
    """Los 16 colores (r, g, b) de 0-7 de la fase n; el 0 lo deja en negro
    (p00:435E empieza en el 1)."""
    a = palabra(rom, 1, 0x7778 + 2 * n)
    pal = [(0, 0, 0)]
    for i in range(15):
        rb, g = byte(rom, 1, a + 2 * i), byte(rom, 1, a + 2 * i + 1)
        pal.append(((rb >> 4) & 7, g & 7, rb & 7))
    return pal


def rgb(c):
    return tuple(v * 255 // 7 for v in c)


def pinta_mapa(rom, n, h):
    """La habitacion como la deja p00:47BC en la VRAM: 256x176 puntos."""
    from PIL import Image
    datos, _ = mapa(rom, n, h)
    banco, jl = juego_losetas(rom, n)
    pal = [rgb(c) for c in paleta(rom, n)]
    im = Image.new("RGB", (256, 176))
    px = im.load()
    for f in range(22):
        for c in range(32):
            t = datos[f * 32 + c] if f * 32 + c < len(datos) else 0
            for y in range(8):
                for x in range(4):
                    v = byte(rom, banco, jl + 32 * t + 4 * y + x)
                    px[c * 8 + 2 * x, f * 8 + y] = pal[v >> 4]
                    px[c * 8 + 2 * x + 1, f * 8 + y] = pal[v & 15]
    return im


# ------------------------------------------------------------------ sprites
# SPRITES (p01:6D6E con C038 = tipo, C04D = direccion, C055 = cuadro):
#   banco de los dibujos: p01:6DB0[tipo]
#   p01:7400[tipo] -> palabra por direccion (C04D & 7) -> los cuadros de esa
#   direccion, seguidos, todos del mismo tamano: [n | 80h si en espejo] y n
#   numeros de dibujo. El dibujo k: 32 bytes en la palabra k de A000 del
#   banco (o, con el bit 7, en la RAM D000 + 32 k: el dibujo k del banco 15
#   en espejo, p00:4AB1); sus 16 bytes de color, en la palabra k de A138.
#   Donde va cada sprite (p01:6E69): p01:6E9E[tipo] -> b y b pares (dY, dX)
#   desde el sprite anterior; el patron de cada uno, 4 mas que el anterior.
N_TIPOS = 42


def banco_sprite(rom, t):
    return byte(rom, 1, 0x6DB0 + t)


N_POSICIONES = 33      # p01:6E9E: 33 palabras (tipos 0-20h), luego sus listas


def direcciones(rom, t):
    """Las palabras de direccion del tipo t: hasta la tabla del tipo
    siguiente en la memoria, o hasta los cuadros (p01:74DC, la primera
    lista de cuadros: ahi acaban las tablas de direcciones)."""
    p = palabra(rom, 1, 0x7400 + 2 * t)
    todas = sorted({palabra(rom, 1, 0x7400 + 2 * k) for k in range(N_TIPOS)})
    fin = next((x for x in todas if x > p), FIN_DIRECCIONES)
    return [palabra(rom, 1, a) for a in range(p, fin, 2)]


FIN_DIRECCIONES = 0x74DC


def inicios_cuadros(rom):
    """Todos los sitios donde empieza una lista de cuadros."""
    s = set()
    for t in range(N_TIPOS):
        s.update(direcciones(rom, t))
    return sorted(s)


def cuadros(rom, a):
    """Los cuadros que empiezan en a: [(n, espejo, [dibujos])], hasta la
    siguiente lista (o el final de la zona, 7710)."""
    ini = inicios_cuadros(rom)
    fin = next((x for x in ini if x > a), 0x7710)
    out = []
    while a < fin:
        c = byte(rom, 1, a)
        n = (c & 0x7F)
        out.append((n, bool(c & 0x80), [byte(rom, 1, a + 1 + i) for i in range(n)]))
        a += n + 1
    return out


def desplazamientos(rom, t):
    """Los (dY, dX) de p01:6E9E. Los tipos 21h-29h no tienen: sus sprites
    los coloca su rutina (aqui, uno encima de otro)."""
    if t >= N_POSICIONES:
        return [(0, 0)] * 8
    a = palabra(rom, 1, 0x6E9E + 2 * t)
    b = byte(rom, 1, a)
    return [(sb(byte(rom, 1, a + 1 + 2 * i)), sb(byte(rom, 1, a + 2 + 2 * i))) for i in range(b)]


def sb(v):
    return v - 256 if v > 127 else v


def dibujo(rom, banco, k, espejo=False):
    """El patron k (32 bytes) y sus 16 colores."""
    if espejo:
        pat = trozo(rom, 15, palabra(rom, 15, 0xA000 + 2 * k), 32)
        pat = bytes(int('{:08b}'.format(v)[::-1], 2) for v in pat)
        pat = pat[16:] + pat[:16]
    else:
        pat = trozo(rom, banco, palabra(rom, banco, 0xA000 + 2 * k), 32)
    col = trozo(rom, banco, palabra(rom, banco, 0xA138 + 2 * k), 16)
    return pat, col


def pinta_cuadro(rom, t, cuadro, pal):
    """Los sprites del cuadro compuestos como los pone el VDP (modo 2: el
    color de cada linea; los que se solapan se juntan con OR si el bit CC
    del color lo pide, si no manda el de delante). Devuelve (imagen RGBA,
    dx minima, dy minima)."""
    from PIL import Image
    n, espejo, dib = cuadro
    banco = banco_sprite(rom, t)
    pos = [(0, 0)]
    des = desplazamientos(rom, t)
    for i in range(n - 1):
        dy, dx = des[i] if i < len(des) else (0, 0)
        pos.append((pos[-1][0] + dy, pos[-1][1] + dx))
    y0 = min(p[0] for p in pos); x0 = min(p[1] for p in pos)
    y1 = max(p[0] for p in pos) + 16; x1 = max(p[1] for p in pos) + 16
    w, h = x1 - x0, y1 - y0
    # el modo 2 de verdad: OR de los que llevan CC sobre el de delante
    im = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    px_ = im.load()
    capas = []
    for i in range(n):
        pat, col = dibujo(rom, banco, dib[i], espejo)
        capas.append((pos[i][0] - y0, pos[i][1] - x0, pat, col))
    for y in range(h):
        for x in range(w):
            v = None
            for i, (py, ppx, pat, col) in enumerate(capas):
                yy, xx = y - py, x - ppx
                if not (0 <= yy < 16 and 0 <= xx < 16):
                    continue
                q = pat[yy + (16 if xx >= 8 else 0)]
                if not q >> (7 - (xx & 7)) & 1:
                    continue
                c = col[yy]
                if v is None:
                    if not c & 0x40:
                        v = c & 15
                elif c & 0x40:
                    v |= c & 15
            if v:
                px_[x, y] = rgb(pal[v]) + (255,)
    return im, x0, y0


# ------------------------------------------------------------------ musica
# MUSICA (banco 3, el motor de p03:A000): la palabra de A00C apunta a la
# cabecera (A480): canciones, duraciones, envolventes de tono y de volumen.
# Cada cancion: fichas de 3 bytes (voz, puntero) hasta un byte con los bits
# 2-3 puestos. Cada voz: 00-7F nota, 80-DF duracion, E0-EF orden (y sus
# parametros: LARGO_ORDEN), EF se acabo.
LARGO_ORDEN = {0x0: 2, 0x1: 2, 0x2: 2, 0x3: 4, 0x4: 1, 0x5: 3, 0x6: 3, 0x7: 5,
               0x8: 2, 0x9: 1, 0xA: 3, 0xB: 1, 0xC: 3, 0xD: 2, 0xE: 2, 0xF: 1}
MB = 3


def cabecera_musica(rom):
    h = palabra(rom, MB, 0xA00C)
    return h, [palabra(rom, MB, h + 2 * i) for i in range(4)]


def n_canciones(rom):
    """Las entradas de la tabla de canciones: hasta la primera lista."""
    _, (tc, _, _, _) = cabecera_musica(rom)
    listas = []
    k = 0
    while True:
        a = tc + 2 * k
        if listas and a >= min(listas):
            return k
        listas.append(palabra(rom, MB, a))
        k += 1


def _rel(rom, a):
    return (a + 3 + palabra(rom, MB, a + 1)) & 0xFFFF


def voz(rom, a):
    """Recorre la voz como el motor (p03:A0D2), siguiendo llamadas y saltos."""
    leidos, pila, visto = set(), [], set()
    while True:
        if a in visto and byte(rom, MB, a) == 0xEC:
            return leidos, "vuelta"
        visto.add(a)
        v = byte(rom, MB, a)
        if v < 0xE0:
            leidos.add(a)
            a += 1
            continue
        o = v & 15
        leidos.update(range(a, a + LARGO_ORDEN[o]))
        if o == 0xF:
            return leidos, "EF"
        if o == 0xA:
            pila.append(a + 3)
            a = _rel(rom, a)
        elif o == 0xB:
            a = pila.pop() if pila else a + 1
        elif o == 0xC:
            t = _rel(rom, a)
            if t in visto:
                return leidos, "vuelta"
            a = t
        else:
            a += LARGO_ORDEN[o]


def cancion(rom, n):
    _, (tc, _, _, _) = cabecera_musica(rom)
    ini = a = palabra(rom, MB, tc + 2 * n)
    fichas = []
    while not byte(rom, MB, a) & 0x0C:
        fichas.append((byte(rom, MB, a), palabra(rom, MB, a + 1)))
        a += 3
    return fichas, (ini, a + 1)


# ------------------------------------------------------------------ letras
# LETRAS (banco 12, A000 + 32 c, 8x8 de SCREEN 5; p01:71B0): 70-9F hiragana,
# A0-CF katakana, D0-FB las latinas en su orden (no el del alfabeto), las
# cifras y el corazon. FE salta de linea y FF acaba (p01:710E).
LATINAS = {0xD0: "T", 0xD1: "O", 0xD2: "H", 0xD3: "C", 0xD4: "I", 0xD5: "N", 0xD7: "E", 0xD8: "F",
           0xDC: "S", 0xDF: "B", 0xE1: "R", 0xE2: "A", 0xE3: "Y", 0xE4: "P", 0xE6: "L", 0xAD: "-",
           0xF7: "0", 0xF8: "G", 0xF9: "U", 0xFA: "M", 0xFB: "V", 0xFC: "♥", 0x00: " "}
LATINAS.update({0xEE + i: str(i + 1) for i in range(9)})
KANA = ("あいうえおかきくけこさしすせそた" "ちつてとなにぬねのはひふへほまみ" "むめもやゆよらりるれろわをんぁぃ"
        "ぅぇぉゃゅょっ゛゜、。「」・ー？" "!アイウエオカキクケコサシスセソ" "タチツテトナニヌネノハヒフヘホマ")
LATINAS.update({0x70 + i: k for i, k in enumerate(KANA)})
LATINAS.update({0xD6: "ヨ", 0xD9: "ル", 0xDA: "レ", 0xDB: "ロ", 0xDD: "ヲ", 0xDE: "ン", 0xE0: "ィ", 0xE5: "ュ",
                0xE7: "ッ"})
LATINAS[0xAD] = "・"


def texto(bs):
    out = []
    for b in bs:
        if b == 0xFF:
            break
        out.append("\n" if b == 0xFE else LATINAS.get(b, "?"))
    return "".join(out)


def cuadro_de(rom, t, d, c):
    """El cuadro c de la direccion d del tipo t como lo busca p01:6D8F: desde
    el principio de la lista de esa direccion, c saltos del tamano del primero
    (n + 1), aunque se pase a la lista de detras (C055 no se limita)."""
    a = palabra(rom, 1, palabra(rom, 1, 0x7400 + 2 * t) + 2 * (d & 7))
    paso = (byte(rom, 1, a) & 0x7F) + 1
    a += paso * c
    v = byte(rom, 1, a)
    n = v & 0x7F
    return n, bool(v & 0x80), [byte(rom, 1, a + 1 + i) for i in range(n)]


def vram_mapa(rom, n, h):
    """Los bytes que p00:47BC deja en la VRAM desde 0C00h: 22 filas de losetas
    (la ultima sale de C900, que en el juego esta a 0: la loseta 0), 0x80 bytes
    por linea."""
    datos, _ = mapa(rom, n, h)
    datos = datos + bytes(32)
    banco, jl = juego_losetas(rom, n)
    out = bytearray(22 * 8 * 0x80)
    for f in range(22):
        for c in range(32):
            t = datos[f * 32 + c]
            for y in range(8):
                o = (f * 8 + y) * 0x80 + 4 * c
                out[o:o + 4] = trozo(rom, banco, jl + 32 * t + 4 * y, 4)
    return bytes(out)


# ------------------------------------------------------------------ escenas
# ESCENAS (p02:8439 + 844D): la ficha IX = 15 colores (30 bytes), el banco y
# el byte de la palabra del mapa (banco 10), el banco de las losetas (11-13,
# desde A000), un byte, la VRAM y el R23. El mapa: 32 x 24 losetas.
FICHAS_ESCENA = {0x8E96: "logotipo", 0x8EBB: "mujer", 0x8EE0: "titulo", 0x9869: "final"}


def paleta_lista(rom, banco, a):
    pal = [(0, 0, 0)]
    for i in range(15):
        rb, g = byte(rom, banco, a + 2 * i), byte(rom, banco, a + 2 * i + 1)
        pal.append(((rb >> 4) & 7, g & 7, rb & 7))
    return pal


def mapa_escena(rom, off):
    a = palabra(rom, 10, 0xA000 + off)
    return descomprime(rom, 10, a)[0]


def pinta_escena(rom, off, banco_losetas, pal, filas=24):
    from PIL import Image
    datos = mapa_escena(rom, off) + bytes(32 * 32)
    p = [rgb(c) for c in pal]
    im = Image.new("RGB", (256, 8 * filas))
    px = im.load()
    for f in range(filas):
        for c in range(32):
            t = datos[f * 32 + c]
            for y in range(8):
                for x in range(4):
                    v = byte(rom, banco_losetas, 0xA000 + 32 * t + 4 * y + x)
                    px[c * 8 + 2 * x, f * 8 + y] = p[v >> 4]
                    px[c * 8 + 2 * x + 1, f * 8 + y] = p[v & 15]
    return im


FICHAS_TEXTO = (0x91F5, 0x9306, 0x93CB, 0x9490, 0x9555, 0x95F4, 0x9693, 0x9758)
FIN_TEXTOS = 0x9869


def ficha_texto(rom, a):
    """Una ficha de texto de p02:8577: A (los pasos: la ventana sube una linea en cada uno), DE la VRAM, BC los
    bytes por linea, L columnas (19) y H filas (6: tres lineas, cada una con sus ゛ y ゜ encima), y detras todas
    las filas del texto, hasta la ficha siguiente. Devuelve (cabecera, filas)."""
    n, e, d, c, b, l, h = trozo(rom, 2, a, 7)
    sig = min(x for x in FICHAS_TEXTO + (FIN_TEXTOS,) if x > a)
    filas = [trozo(rom, 2, p, l) for p in range(a + 7, sig - l + 1, l)]
    return (n, (d << 8) | e, (b << 8) | c, l, h), filas


def lineas_texto(filas):
    """Las lineas de una pagina: cada linea de letras con sus ゛ y ゜ en la fila de encima."""
    out = []
    for f in range(1, len(filas), 2):
        arriba, fila = filas[f - 1], filas[f]
        s = ""
        for x, v in enumerate(fila):
            ch = LATINAS.get(v, "?")
            m = arriba[x]
            if m == 0xA7:
                ch = DAKUTEN.get(ch, ch + "゛")
            elif m == 0xA8:
                ch = HANDAKUTEN.get(ch, ch + "゜")
            s += ch
        out.append(s.rstrip())
    return out


DAKUTEN = dict(zip("かきくけこさしすせそたちつてとはひふへほカキクケコサシスセソタチツテトハヒフヘホウ",
                   "がぎぐげござじずぜぞだぢづでどばびぶべぼガギグゲゴザジズゼゾダヂヅデドバビブベボヴ"))
HANDAKUTEN = dict(zip("はひふへほハヒフヘホ", "ぱぴぷぺぽパピプペポ"))


def pinta_letras(rom):
    """Las 256 letras del banco 12 (8x8, blanco sobre negro), 16 por fila."""
    from PIL import Image
    o = Image.new("RGB", (16 * 9, 16 * 9), (40, 40, 60))
    px = o.load()
    for c in range(256):
        x0, y0 = (c % 16) * 9, (c // 16) * 9
        for y in range(8):
            for x in range(4):
                v = byte(rom, 12, 0xA000 + 32 * c + 4 * y + x)
                for k, n in ((0, v >> 4), (1, v & 15)):
                    px[x0 + 2 * x + k, y0 + y] = (255, 255, 255) if n else (0, 0, 0)
    return o
