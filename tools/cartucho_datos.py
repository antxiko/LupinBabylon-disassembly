"""Lo que tools/cartucho.py necesita saber de ESTE cartucho, medido en la ROM.

Separado del trazador para que el trazador no lleve nada de ningun juego.
"""
N = None

# Copias en RAM de los registros del mapper. Solo la ranura 0xA000 tiene copia:
# p00:4079 escribe A en 0xC037 y en 0x7841; la interrupcion (p00:412C) la relee.
# Las otras tres no cambian nunca (tools/paginas.py): direcciones que nadie lee.
COPIA = (0x10000, 0x10001, 0x10002, 0xC037)

# (pc, bancos en 4000/6000/8000/A000, porque)
SEMILLAS = [
    # INIT llama primero a p00:406C, que pone 1 en 0x6000, 2 en 0x8000 y 3 en
    # 0xA000 (y en la copia): el resto de INIT corre ya con esos bancos.
    (0x4011, (0, 1, 2, 3), "INIT de la cabecera (p00:4002)"),
    (0x4119, (0, 1, 2, N), "interrupcion: p00:405A pone `jp 0x4119` en H.TIMI"),
]

# Rutinas que ponen en una ranura el banco que llega en A: dir -> ranura.
PONE_BANCO = {0x4079: 3}

# Llamadas que vuelven con otros bancos puestos: dir -> {ranura: banco}.
CAMBIA_BANCOS = {}

# Llamadas que vuelven con la ranura repuesta desde la copia.
VUELVE_CON_COPIA = {}

TABLA_EN_LINEA = set()
# Donde hay codigo en este cartucho (a afinar con el informe).
CODIGO_EN = (0x4000, 0xC000)

ENCOLA = set()


def _tabla(banco, org, ini, n):
    """Las n palabras de una tabla de saltos del banco, leida en la ROM."""
    from os.path import dirname, join
    rom = open(join(dirname(dirname(__file__)), "babylon.rom"), "rb").read()
    o = banco * 0x2000 - org
    return sorted({rom[o + ini + 2 * i] | rom[o + ini + 2 * i + 1] << 8 for i in range(n)})


def _pegada(banco, org, jp):
    """La tabla de saltos que va pegada detras de un `jp (hl)`: el patron de
    este cartucho es `ld hl,tabla / call p01:70AB / jp (hl)` (70AB devuelve en
    HL la palabra A de la tabla). Acaba donde empieza el primero de sus
    destinos que va detras de ella: el codigo va pegado a la tabla."""
    from os.path import dirname, join
    rom = open(join(dirname(dirname(__file__)), "babylon.rom"), "rb").read()
    o = banco * 0x2000 - org
    ini = k = jp + 1
    dest = []
    while True:
        delante = [t for t in dest if t >= ini]
        if delante and k >= min(delante):
            break
        t = rom[o + k] | rom[o + k + 1] << 8
        if not 0x4000 <= t < 0xA000:
            break
        dest.append(t)
        k += 2
    return sorted(set(dest)), k


# los `jp (hl)` con la tabla pegada detras, en el banco 0
SALTOS_PEGADOS = (0x428A, 0x45AB, 0x484B, 0x4C7B, 0x4E3A, 0x50F3, 0x5349, 0x566B, 0x5DCE)

TABLAS = {(0, jp): _pegada(0, 0x4000, jp)[0] for jp in SALTOS_PEGADOS}
# el motor de musica, p03:A0E5: los 3 bits altos del byte de la voz (x2)
# indexan las 8 palabras de p03:A1DB (p03:A3AF las lee) y `jp (iy)`
# p01:691F: la tabla de 4 palabras pegada al `jp (hl)` de p01:6927 (mueve IY
# en una de 4 direcciones); el `jp (hl)` de p01:6964 vuelve a la misma entrada
# en cada vuelta del bucle (HL no cambia)
TABLAS[(1, 0x6927)] = TABLAS[(1, 0x6964)] = _tabla(1, 0x6000, 0x6928, 4)
# p03:A26C: las ordenes E0-FF de la musica, el nibble bajo (x2) en las 16 de A24C
TABLAS[(3, 0xA278)] = _tabla(3, 0xA000, 0xA24C, 16)
TABLAS[(3, 0xA0ED)] = _tabla(3, 0xA000, 0xA1DB, 8)
NO_VUELVE = set()
TEXTO_EN_LINEA = set()
VARIABLES = {}
ZONAS_TABLA = [(0, jp + 1, _pegada(0, 0x4000, jp)[1],
                "tabla de saltos de %d palabras de p00:%04X (`call 70AB / jp (hl)`)"
                % ((_pegada(0, 0x4000, jp)[1] - jp - 1) // 2, jp)) for jp in SALTOS_PEGADOS]
ZONAS_TABLA.append((1, 0x6928, 0x6930, "tabla de 4 palabras que salta p01:6927 (las cuatro direcciones)"))
ZONAS_TABLA.append((3, 0xA24C, 0xA26C, "tabla de 16 palabras que salta p03:A278 (ordenes de musica E0-FF)"))
ZONAS_TABLA.append((3, 0xA1DB, 0xA1EB, "tabla de 8 palabras que salta p03:A0ED (bytes de musica por sus 3 bits altos)"))

# Bytes de una instruccion partida entre dos bancos (tools/check_bancos.py): el
# trazado por bancos no la ve entera. (banco, desplazamiento en el banco).
PARTIDAS = {
    (0, 0x1FFF): "p00:5FFF empieza `ld bc,0`, que acaba en p01:6001",
    (1, 0x0000): "p01:6000 es parte del `ld bc,0` de p00:5FFF",
    (1, 0x0001): "p01:6001 es el ultimo byte del `ld bc,0` de p00:5FFF",
}
