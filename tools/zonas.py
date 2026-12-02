#!/usr/bin/env python3
"""Las zonas de datos de los bancos, sacadas de los decodificadores de
tools/formatos.py y de las tablas que lee el codigo: cada tramo con lo que es
y la rutina del juego que lo lee. Se escriben como directivas D en un bloque al
final de cada src/pNN.notes (entre las dos marcas de abajo); lo demas de las
notas no se toca.

Las tablas que no tienen un tamano escrito en ningun sitio se miden "hasta la
siguiente": empiezan donde las apunta el codigo y acaban donde empieza la
siguiente que apunta el codigo (ANCLAS). Lo que no apunta nadie va aparte, con
lo que es y por que nadie lo lee (SUELTOS).

Uso: zonas.py escribe     reescribe el bloque de cada banco
     zonas.py lista       las imprime
"""
import os
import sys
from collections import defaultdict

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

RAIZ = os.path.dirname(AQUI)
INI = "# ---- zonas de datos: las escribe tools/zonas.py, no tocar a mano ----"
FIN = "# ---- fin de las zonas de tools/zonas.py ----"
SIN_REF = ("; sin referencia: ningun operando del codigo apunta aqui y el trazado no tiene "
           "puntos ciegos, asi que ningun camino llega")

# (banco, ini, fin, nombre, explicacion): lo que no lee nadie, leido a mano
SUELTOS = [
    (0, 0x4000, 0x4011, "cabecera", "Cabecera del cartucho: \"AB\", INIT = 4011h, STATEMENT, DEVICE y TEXT a 0 y "
     "reservado; el primer byte de INIT (01h de `ld bc,0031h`) es el 4010"),
    (0, 0x4164, 0x418B, "divide_sin_uso", "Una division de 8 bits (B / C: cociente en B, resto en C) como la "
     "de p00:4082 para multiplicar" + SIN_REF),
    (0, 0x418B, 0x4200, "relleno_4200", "Ceros hasta 4200h, donde sigue el codigo (p00:4069 salta alli)"),
    (0, 0x42F5, 0x42FB, "resto_42F5", "`ld a,1 / ld (0C058h),a / ret`" + SIN_REF),
    (0, 0x4469, 0x4473, "resto_4469", "`ld a,8 / ld (0C04Dh),a / call 6D6Eh / ret / ret`: Lupin con la direccion 8"
     + SIN_REF),
    (0, 0x4839, 0x4842, "por6_sin_uso", "`push hl / ld h,b / ld l,c / add hl,bc / add hl,hl / ld b,h / ld c,l / "
     "pop hl / ret`: BC x 6" + SIN_REF),
    (0, 0x570E, 0x571A, "resto_570E", "`add a,1Ch / ld c,a / ld a,(iy+0) / add a,4 / cp c / jp c,5D7Fh`: el "
     "`jr` de p00:570C lo salta y nadie mas llega (la misma cuenta que p00:581A)"),
    (0, 0x59F4, 0x5A67, "ia_sin_uso", "La rutina de un tipo de enemigo que no esta en la tabla de p00:4C7C "
     "(recien salido, direccion; sube con la tabla de p00:46D1 y anima con C055)" + SIN_REF),
    (0, 0x5AE4, 0x5AE5, "resto_5AE4", "Un `ret` detras del `jp 4011h` de p00:5AE1" + SIN_REF),
    (0, 0x5D18, 0x5D3E, "hacia_sin_uso", "Dos trozos que eligen direccion 3/7 o 1/5 hacia Lupin segun su X o su Y"
     + SIN_REF),
    (0, 0x5FFF, 0x6000, "ld_bc_partido", "`ld bc,0`, que empieza aqui y acaba en p01:6000: en la fase 6 Lupin vuelve "
     "de la celda a 0,0 (es codigo; el trazado por bancos no la ve entera)"),
    (1, 0x6000, 0x6002, "ld_bc_partido_fin", "Los dos ceros del `ld bc,0` de p00:5FFF"),
    (1, 0x6838, 0x6844, "copia_sin_uso", "`ld hl,0C180h / ld de,0C100h / ld bc,80h / ldir / ret`: los sprites desde "
     "una copia" + SIN_REF),
    (1, 0x6BD2, 0x6BE8, "pruebas_sin_uso", "`call 650Ah / ret`, `call 61F9h / ret`, `call 67AFh / ret` y un trozo "
     "de cuenta: entradas directas a los dos juegos de premio y a la ruleta, restos de pruebas" + SIN_REF),
    (1, 0x6BFB, 0x6D00, "relleno_6D00", "Ceros hasta 6D00h (el descompresor empieza alli)"),
    (1, 0x70A4, 0x70AB, "resto_70A4", "`srl a` tres veces y `ret`: A / 8" + SIN_REF),
    (1, 0x723F, 0x728D, "fundido_sin_uso", "Un fundido a negro: copia la paleta de la fase a C0BD y la oscurece en "
     "7 pasos de 5 cuadros (p00:4367 la pone)" + SIN_REF),
    (1, 0x72A7, 0x7400, "relleno_7400", "Ceros hasta 7400h, donde empiezan las tablas de los sprites"),
    (2, 0x8140, 0x8200, "relleno_8200", "E0 E0 1F E0 (un tesoro vacio) y ceros hasta 8200h, donde empieza el codigo "
     "(p00:420B llama alli)"),
    (2, 0x8995, 0x8996, "resto_8995", "Un `ret` detras del de p02:8994" + SIN_REF),
    (2, 0x89FA, 0x8A34, "prueba_vdp_sin_uso", "SCREEN 5, la pagina 0 a 00 y la 1 a 55h y un bucle que cambia de "
     "pagina (R2 xor 20h) con una espera: una prueba de las dos paginas" + SIN_REF),
]


def tabla_hasta(anclas, fin):
    """[(ini, fin, nombre, texto)] de las anclas: cada una hasta la siguiente."""
    a = sorted(anclas)
    out = []
    for k, (ini, nom, txt) in enumerate(a):
        f = a[k + 1][0] if k + 1 < len(a) else fin
        if f > ini:
            out.append((ini, f, nom, txt))
    return out


def zonas(rom):
    z = defaultdict(list)

    def pon(b, i, f, nom, txt):
        z[b].append((i, f, nom, txt))

    for b, i, f, n, t in SUELTOS:
        pon(b, i, f, n, t)

    # ---- banco 0: tablas pequenas
    T0 = [
        (0x428B, 0x4291, "turnos_rutinas", "Las tres rutinas de los turnos (p00:4284): Lupin, enemigos, nada"),
        (0x4291, 0x4297, "turnos_cuadros", "Los cuadros entre vuelta y vuelta de cada turno, en big endian (p00:4275): 1, 0 y 1"),
        (0x452B, 0x4534, "velocidad_andar", "Lo que suma C00C por direccion del mando (p00:4512): 0 quieto o agachado, 1 andando"),
        (0x4534, 0x453D, "postura_mando", "La postura por direccion del mando (p00:44BE): 0 quieto, 3 derecha, 5 agachado, 7 izquierda"),
        (0x45AC, 0x45B6, "salto_rutinas", "Las 5 fases del salto (p00:45A5)"),
        (0x46B8, 0x46D1, "salto_sube", "Lo que sube Lupin en cada cuadro del salto (p00:45CB, C00E de 0 a 24)"),
        (0x46D1, 0x46EA, "salto_baja", "Lo que baja en cada cuadro de la caida (p00:4632); 46D2 es el punto que mira p00:460F"),
        (0x4743, 0x4755, "paso_lupin", "dX por direccion del mando (p00:46EF; la palabra: L = 0, H = 1 o FF)"),
        (0x484C, 0x4858, "habitacion_rutinas", "Las 6 ordenes de C013 (p00:4845)"),
        (0x493F, 0x4946, "ultima_habitacion", "La ultima habitacion + 1 de las fases 1-7 (p00:4886)"),
        (0x49C8, 0x49D2, "musica_fases", "La musica de cada fase 0-9 (p00:49B9)"),
        (0x4A39, 0x4A42, "lado_mando", "El lado de Lupin por direccion del mando (p00:4A16): 0 derecha, 1 izquierda"),
        (0x4A70, 0x4A74, "pasos_lupin", "Los cuadros del paso: 2, 1, 3, 1 (p00:4A5F)"),
        (0x4C08, 0x4C23, "recarga_tipo", "La recarga (1-3, el chicle) que suelta cada tipo de enemigo (p00:4BE2)"),
        (0x4C7C, 0x4CAC, "enemigos_rutinas", "Las 24 rutinas de los tipos de enemigo (p00:4C75)"),
        (0x4CAC, 0x4CAD, "suelo_enemigo", "El punto que miran debajo los enemigos (p00:4CE6 y otros: 1)"),
        (0x4E3B, 0x4E45, "mujer_rutinas", "Las 5 fases de la mujer del tipo 12 (p00:4E34)"),
        (0x50F4, 0x5100, "poli_rutinas", "Las 6 fases del policia del tipo 16 (p00:50ED)"),
        (0x534A, 0x5352, "buho_rutinas", "Los 4 giros del buho del tipo 2 segun C004 (p00:5343)"),
        (0x566C, 0x5672, "medusa_rutinas", "Las 3 fases de la medusa del tipo 4 (p00:5665)"),
        (0x5B04, 0x5B1F, "sprites_tipo", "Cuantos sprites lleva cada tipo (p00:4B54, p00:5AEA)"),
        (0x5B4A, 0x5B62, "mascara_anima", "La mascara de la animacion de cada tipo (p00:5B2A)"),
        (0x5B62, 0x5B66, "cuadros_anima", "Los cuadros 0, 1, 0, 2 (p00:5B3E)"),
        (0x5B7A, 0x5B88, "tiempos_fases", "Las palabras de los tiempos de las fases 1-7 (p00:5B69); las 8-10 leen detras"),
        (0x5B88, 0x5BBA, "tiempos_habitaciones", "El tiempo de espera de cada habitacion: 20h en todas (p00:5B73); "
         "las fases 8-10 cogen aqui su palabra, 0020h, y leen la BIOS"),
        (0x5BDD, 0x5BEF, "paso1", "dY, dX de 1 punto por direccion (p00:5C25)"),
        (0x5BEF, 0x5C01, "paso2", "Lo mismo de 2 puntos"),
        (0x5C01, 0x5C13, "paso4", "Lo mismo de 4 puntos"),
        (0x5C13, 0x5C25, "paso8", "Lo mismo de 8 puntos"),
        (0x5DCF, 0x5DE3, "chicle_rutinas", "Las 10 fases del chicle (p00:5DC8)"),
    ]
    for i, f, n, t in T0:
        pon(0, i, f, n, t)

    # ---- banco 1: las tablas del juego
    pon(1, 0x61ED, 0x61F9, "escena_coches", "Doce bytes que p01:614E y p01:61B3 copian a C120 / C12C (tres sprites)")
    pon(1, 0x6464, 0x6474, "premio1_lupin", "Los 16 bytes de los sprites del juego de premio 1 (p01:621E)")
    pon(1, 0x6474, 0x64E4, "premio1_balanceo", "Lo que sube y baja Lupin en el juego de premio 1 (p01:62A1, 70h pasos)")
    pon(1, 0x64E4, 0x650A, "premio1_onda", "La onda de las cosas del juego de premio 1 (p01:63AC, 25h pasos)")
    pon(1, 0x6797, 0x67AF, "premio2_lupin", "Los 24 bytes de los sprites del juego de premio 2 (p01:652F)")
    pon(1, 0x6928, 0x6930, "mueve4_rutinas", "Las 4 direcciones de p01:691F")
    pon(1, 0x69BF, 0x6A07, "ruleta_fichas", "Las 36 parejas de fichas de la ruleta (p01:6989, C05C de 0 a 23h)")
    pon(1, 0x6A07, 0x6A1F, "ruleta_patrones", "Los 4 patrones de cada ficha (p01:699C)")
    pon(1, 0x6A1F, 0x6A3F, "ruleta_sprites", "32 bytes que p01:68BC copia a C160")
    pon(1, 0x6B68, 0x6B78, "tesoro_valor", "Lo que vale cada tesoro, tipos 1Fh-26h (p01:6AEC): 30, 25, 20, 15, 15, 10, 3, 5")
    pon(1, 0x6DB0, 0x6DDC, "sprite_banco", "El banco de los dibujos de cada tipo de sprite (p01:6D76)")
    pon(1, 0x6E9E, 0x6EE0, "sprite_posiciones", "Las 33 palabras de las posiciones de los sprites de cada tipo (p01:6E6C)")
    pon(1, 0x6EE0, 0x6F4F, "sprite_posiciones_listas", "b y b pares (dY, dX) de cada tipo (p01:6E72)")
    pon(1, 0x6FDA, 0x7020, "choque_filas", "Las filas que mira p01:6F60 de cada tipo (el primer byte; el segundo no se lee)")
    pon(1, 0x7045, 0x7059, "tramo_libre", "Las losetas que no son pared de cada fase: la primera y la ultima + 1 (p01:7022)")
    pon(1, 0x71A6, 0x71B0, "cifras", "Las letras de las cifras 0-9 (p01:7197): F7, EE-F6")
    pon(1, 0x728D, 0x7299, "texto_stage", "STAGE- (FE) LIFE: letras del banco 12 (p01:71E5)")
    pon(1, 0x7299, 0x729D, "texto_gum", "GUM (p01:71EE)")
    pon(1, 0x729D, 0x72A7, "texto_dinero", "S-000000: el dinero del marcador (p01:71F7)")
    pon(1, 0x7400, 0x7454, "sprite_tipos", "Las 42 palabras de los tipos de sprite: su tabla de direcciones (p01:6D84)")
    pon(1, 0x7454, F.FIN_DIRECCIONES, "sprite_direcciones", "Las tablas de direcciones de cada tipo: la lista de "
        "cuadros de cada direccion (p01:6D8C)")
    pon(1, F.FIN_DIRECCIONES, 0x7710, "sprite_cuadros", "Los cuadros de cada direccion: n (+80h espejo) y n numeros "
        "de dibujo, todos del mismo tamano en cada lista (p01:6D93)")
    pon(1, 0x7710, 0x7744, "hueco_patrones", "La VRAM de los patrones de cada hueco de sprite (p01:6DF6)")
    pon(1, 0x7744, 0x7778, "hueco_colores", "La VRAM de los colores de cada hueco (p01:6E2E)")
    pon(1, 0x7778, 0x778C, "paletas", "Las palabras de las paletas de las 10 fases (p00:4361)")
    pon(1, 0x778C, 0x78B8, "paletas_datos", "Las 10 paletas: 15 colores de 2 bytes (RB, 0G) (p00:4375)")
    pon(1, 0x78B8, 0x78E0, "fases", "Las 10 fases: banco del mapa, juego de losetas, base de las habitaciones, 0 (p00:4318)")
    pon(1, 0x78E0, 0x7A20, "espejo_dibujos", "Las 160 direcciones de RAM de los dibujos en espejo, D000 + 32 k (p01:6DEA)")
    pon(1, 0x7A20, 0x7A2E, "enemigos_fases", "Las palabras de los enemigos de las fases 1-7 (p00:49E4)")
    an = [(F.palabra(rom, 1, 0x7A20 + 2 * k), "enemigos_fase%d" % (k + 1),
           "Los 5 tipos de enemigo de cada habitacion de la fase %d, FF nadie (p00:49F5)" % (k + 1)) for k in range(7)]
    for i, f, n, t in tabla_hasta(an, 0x7BEB):
        pon(1, i, f, n, t)
    pon(1, 0x7BEB, 0x7BF9, "salida_fases", "Las palabras de donde salen los enemigos, fases 1-7 (p00:5C38)")
    an = [(F.palabra(rom, 1, 0x7BEB + 2 * k), "salida_fase%d" % (k + 1),
           "Donde sale cada uno de los 4 primeros enemigos de cada habitacion de la fase %d (p00:5C4C)" % (k + 1))
          for k in range(7)]
    for i, f, n, t in tabla_hasta(an, 0x7D5D):
        pon(1, i, f, n, t)
    pon(1, 0x7D5D, 0x7D6B, "cuando_fases", "Las palabras de cuando salen los enemigos, fases 1-7 (p00:5CB3)")
    an = [(F.palabra(rom, 1, 0x7D5D + 2 * k), "cuando_fase%d" % (k + 1),
           "Cuando sale cada enemigo de cada habitacion de la fase %d: 3 bits de condicion y 5 de columna "
           "(p00:5CC7)" % (k + 1)) for k in range(7)]
    for i, f, n, t in tabla_hasta(an, 0x7ECF):
        pon(1, i, f, n, t)
    # los tesoros: palabra por fase -> palabra por habitacion -> n y n fichas de 4
    pon(1, 0x7ECF, 0x7EDD, "tesoros_fases", "Las palabras de los tesoros de las fases 1-7 (p01:6A51)")
    hab, listas = set(), set()
    for k in range(7):
        p = F.palabra(rom, 1, 0x7ECF + 2 * k)
        hab.add(p)
    hab = sorted(hab)
    for k, p in enumerate(hab):
        # la tabla de habitaciones de la fase acaba en la primera lista que apunta
        q = p
        while True:
            l = F.palabra(rom, 1 if q < 0x8000 else 2, q)
            listas.add(l)
            q += 2
            if q >= min(x for x in listas):
                break
            if k + 1 < len(hab) and q >= hab[k + 1]:
                break
    for p in hab:
        pass
    # cada lista: n y n x 4
    trozos = []
    for p in hab:
        trozos.append((p, "tesoros_habitaciones", "Las palabras de las listas de tesoros de cada habitacion (p01:6A5A)"))
    for l in sorted(listas):
        trozos.append((l, "tesoros_lista", "n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la columna o fila "
                       "que los hace salir (p01:6A65, 6AF6, 6B36)"))
    for i, f, n, t in tabla_hasta(trozos, 0x8140):
        if i < 0x8000:
            if f > 0x8000:
                pon(1, i, 0x8000, n + "_%04X" % i, t)
                pon(2, 0x8000, f, n + "_%04X" % i, t + " (sigue del banco 1: el 2 va detras, en 8000h)")
            else:
                pon(1, i, f, n + "_%04X" % i, t)
        else:
            pon(2, i, f, n + "_%04X" % i, t)

    # ---- banco 2: las escenas
    for i, f, n, t in escenas(rom):
        pon(2, i, f, n, t)

    # ---- banco 3: la musica
    h, (tc, td, tt, tv) = F.cabecera_musica(rom)
    n = F.n_canciones(rom)
    pon(3, 0xA1DB, 0xA1EB, "musica_tipos", "Las 8 rutinas por los 3 bits altos del byte de la voz (p03:A0E5): "
        "nota (00-7F), duracion (80-DF), orden (E0-FF)")
    pon(3, 0xA24C, 0xA26C, "musica_ordenes", "Las 16 rutinas de las ordenes E0-EF (p03:A26F)")
    pon(3, 0xA362, 0xA36A, "musica_bits", "El bit de cada una de las 8 voces (p03:A056)")
    pon(3, 0xA36A, 0xA382, "musica_periodos", "Los periodos del PSG de las 12 notas de la octava mas grave "
        "(p03:A206; cada octava, la mitad)")
    pon(3, 0xA00C, 0xA00E, "musica_cabecera_ptr", "La palabra de la cabecera de la musica (p00:4054)")
    pon(3, h, h + 8, "musica_cabecera", "Las 4 tablas de la musica que A000 copia a F100: canciones, duraciones, "
        "envolventes de tono y de volumen")
    pon(3, tc, tc + 2 * n, "musica_canciones", "Las %d canciones y sonidos (p03:A037)" % n)
    cov = set()
    for k in range(n):
        fichas, (i, e) = F.cancion(rom, k)
        cov |= set(range(i, e))
        for ch, p in fichas:
            cov |= F.voz(rom, p)[0]
    tramos, ini = [], None
    for x in range(min(cov), max(cov) + 2):
        if x in cov and ini is None:
            ini = x
        elif x not in cov and ini is not None:
            tramos.append((ini, x))
            ini = None
    for i, f in tramos:
        pon(3, i, f, "musica_voces_%04X" % i, "Las listas de voces de las canciones y sus voces: notas, duraciones "
            "y ordenes E0-EF (tools/formatos.py cancion y voz las recorren como p03:A02A y p03:A0D2)")
    for (i, f), (i2, f2) in zip(tramos, tramos[1:]):
        if f < i2:
            pon(3, f, i2, "musica_sin_leer_%04X" % f, "%d byte(s) entre dos voces que ninguna lee: la de delante "
                "acaba en EF antes" % (i2 - f))
    pon(3, td, tt, "musica_duraciones", "Las duraciones de los bytes 80-A5 (p03:A234)")
    nt = (F.palabra(rom, 3, tt) - tt) // 2
    pon(3, tt, tt + 2 * nt, "musica_env_tono", "Las %d envolventes de tono (p03:A3F2)" % nt)
    pon(3, tt + 2 * nt, tv, "musica_env_tono_datos", "Sus datos: tiempo y ajuste, por parejas (p03:A421)")
    nv = (F.palabra(rom, 3, tv) - tv) // 2
    pon(3, tv, tv + 2 * nv, "musica_env_volumen", "Las %d envolventes de volumen (p03:A3DB)" % nv)
    ultima = max(F.palabra(rom, 3, tv + 2 * k) for k in range(nv))
    a = ultima + 1
    while F.byte(rom, 3, a) != 0xFF:
        a += 2
    pon(3, tv + 2 * nv, a + 2, "musica_env_volumen_datos", "Sus datos: el tiempo y luego volumen y tiempo hasta "
        "un tiempo FF (p03:A406)")
    pon(3, a + 2, 0xC000, "relleno_final", "FF hasta el final del banco: nada lo lee")

    # ---- bancos 4-8: mapas
    for b in (4, 5, 6, 7, 8):
        mapas_banco(rom, b, pon)
    # ---- bancos de sprites
    for b in (9, 14, 15):
        sprites_banco(rom, b, pon)
    # ---- escenas: mapas (banco 10) y losetas (11, 12, 13)
    escenas_bancos(rom, pon)
    return z


def escenas(rom):
    """Las tablas del banco 2 que leen las escenas: cada una hasta la
    siguiente que apunta el codigo."""
    an = [
        (0x8C81, "fase7_tramos", "Lo que borra la fase 7 (p02:8BF4): cuantos, la VRAM y la loseta del mapa"),
        (0x8C87, None, None),
        (0x8DC3, "laberinto_orden", "El orden de los tramos del laberinto (p02:8CAD), hasta FF"),
        (0x8DD2, "laberinto_pares", "Los tramos de las habitaciones pares: VRAM y loseta (p02:8CC7)"),
        (0x8DEE, "laberinto_impares", "Los de las impares (p02:8CCF)"),
        (0x8E0A, "laberinto_losetas", "Las 8 losetas que pinta p02:8D8A"),
        (0x8E12, None, None),
        (0x8E5D, "clave", "La clave de la pausa (p02:8E19): fila y mascara de S, E, T, D, M, O, D, E; FF y el bit "
         "que cambia en C0DD (2)"),
        (0x8E6F, None, None),
        (0x8E96, "imagen_logotipo", "El logotipo de Toho (p02:82CF): 15 colores, el mapa (banco 10) y las losetas "
         "(banco 12), la VRAM y el R23"),
        (0x8EBB, "imagen_mujer", "La mujer de Babilonia (p02:8301): lo mismo"),
        (0x8EE0, "imagen_titulo", "El titulo (p02:8235): lo mismo, con las losetas del banco 11"),
        (0x8F05, "paleta_parpadeo", "Los pasos de paleta del logotipo y del menu (p02:82E3, p02:82B7)"),
        (0x8F9D, "paleta_mujer", "Los pasos de paleta de la mujer (p02:8333)"),
        (0x9035, "paleta_mujer2", "Los de p02:82FA y p02:837F"),
        (0x90CD, "paleta_texto", "Las paginas del texto de la presentacion (p02:8320)"),
        (0x90CF, "paleta_texto2", "Las de p02:866F"),
        (0x90D3, "paleta_texto3", "Las de p02:867F"),
        (0x90D7, "paleta_titulo1", "La paleta del titulo que sube (p02:83E3)"),
        (0x90DD, "paleta_titulo2", "La otra (p02:83EF)"),
        (0x90E3, "escena_marco_tabla", "Las palabras del bloque de cada escena C0B9 (p02:8344)"),
        (0x90F7, "bloque_marco", "El marco de la ventana del texto: un bloque de losetas (p02:850F)"),
        (0x91A5, "bloque_titulo", "El bloque START del titulo (p02:8408)"),
        (0x91B1, "bloque_continue", "El bloque CONTINUE (p02:8416)"),
        (0x91C0, "cursor_start", "El cursor en START (p02:8293)"),
        (0x91C9, "cursor_continue", "El cursor en CONTINUE (p02:82AA)"),
        (0x91D2, "bloque_game_over", "GAME OVER (p02:8B90)"),
        (0x91E1, "escena_anima_tabla", "Las palabras de la animacion de cada escena C0B9 (p02:835C)"),
    ]
    for k in range(10):
        an.append((F.palabra(rom, 2, 0x91E1 + 2 * k), "escena_anima_%04X" % F.palabra(rom, 2, 0x91E1 + 2 * k),
                   "Una animacion de escena: bloque y sus cuadros (p02:8577)"))
    an += [
        (0x9869, "imagen_final", "La imagen del final (p02:875E)"),
        (0x988E, "final_imagenes", "Las imagenes que pasa el final (p02:8809): cuantas y banco/mapa/losetas"),
        (0x989F, "final_ultima", "La ultima (p02:89B0)"),
        (0x98A3, "final_sprites", "Los pasos de los sprites del final (p02:88C6)"),
        (0x98AC, "final_letras", "Las letras del final (p02:8950)"),
        (0x98BC, "paleta_final1", "La paleta del final (p02:87B4)"),
        (0x98C2, "paleta_final2", "La otra (p02:87C0)"),
    ]
    vistos = {}
    for a, n, t in an:
        if a not in vistos or vistos[a][0] is None:
            vistos[a] = (n, t)
    lista = sorted((a, n, t) for a, (n, t) in vistos.items())
    out = []
    for k, (a, n, t) in enumerate(lista):
        if n is None:
            continue
        fin = lista[k + 1][0] if k + 1 < len(lista) else fin_escenas(rom)
        out.append((a, fin, n, t))
    out.append((fin_escenas(rom), 0xA000, "relleno_final", "Ceros y FF hasta el final del banco: nada lo lee"))
    return out


def fin_escenas(rom):
    """Donde acaba lo ultimo de las escenas (la paleta de p02:98C2): lo que
    sigue es relleno."""
    a = 0xA000
    while F.byte(rom, 2, a - 1) in (0x00, 0xFF):
        a -= 1
    return a


def mapas_banco(rom, b, pon):
    tabla = F.directorio(rom, b)
    fs = [n for n in range(F.N_FASES) if F.fase(rom, n)[0] == b]
    pon(b, 0xA000, 0xA000 + 2 * len(tabla), "directorio", "Las palabras del banco: juego de losetas y "
        "habitaciones de las fases %s (p00:4330, p00:434B)" % ", ".join(str(n + 1) for n in fs))
    hechos = {}
    for n in fs:
        _, jl, base = F.fase(rom, n)
        for h, a in F.habitaciones(rom, n):
            d, (i, f) = F.mapa(rom, n, h)
            hechos.setdefault((i, f), []).append("%d.%d" % (n + 1, h))
    for (i, f), hs in sorted(hechos.items()):
        pon(b, i, f, "mapa_%04X" % i, "El mapa de la habitacion %s: RLE de p01:6D00 (80-BF racha, C0-FE tira "
            "hasta FF, FF fin), 32 x 21 losetas" % ", ".join(hs))
    inicios = sorted({i for i, f in hechos} | {tabla[F.fase(rom, n)[1]] for n in fs})
    for n in fs:
        _, jl, base = F.fase(rom, n)
        a = tabla[jl]
        fin = min(x for x in inicios if x > a)
        maxt = max(max(F.mapa(rom, n, h)[0]) for h, _ in F.habitaciones(rom, n))
        pon(b, a, fin, "losetas_fase%d" % (n + 1), "El juego de losetas de la fase %d: %d losetas de 8x8 (32 bytes, "
            "p00:47F1); las habitaciones usan hasta la %02Xh" % (n + 1, (fin - a) // 32, maxt))


RESTOS_MAPAS = {
    5: ("resto_habitaciones", "el final de un mapa RLE (BEB2) y otro casi entero (BED0-BFCA, 612 de los 672 bytes) "
        "que ninguna palabra del directorio apunta: habitaciones de una version anterior"),
    7: ("resto_codigo", "una copia vieja del codigo del chicle del banco 0 (p00:5F0B en adelante, con otras "
        "direcciones)"),
    8: ("resto_losetas", "unas 140 losetas de 8x8 (con letras al final) que no usa ninguna fase"),
    9: ("resto_colores", "colores de sprite (grupos de 16 bytes) que ninguna palabra de A138 apunta"),
    15: ("resto_colores", "colores de sprite (grupos de 16 bytes) que ninguna palabra de A138 apunta"),
}

GRANDES = {(9, 0x21): (0x300, 0x180), (9, 0x22): (0x1C0, 0xE0), (14, 0x76): (0xC0, 0x60)}


def sprites_banco(rom, b, pon):
    pon(b, 0xA000, 0xA138, "dibujos_tabla", "Las 156 palabras de los dibujos de sprite (p01:6DDE; 0 sin dibujo)")
    pon(b, 0xA138, 0xA270, "colores_tabla", "Las 156 palabras de sus colores (p01:6E42)")
    zon = []
    for k in range(156):
        p = F.palabra(rom, b, 0xA000 + 2 * k)
        c = F.palabra(rom, b, 0xA138 + 2 * k)
        tp, tc = GRANDES.get((b, k), (32, 16))
        if p:
            zon.append((p, p + tp))
        if c:
            zon.append((c, c + tc))
    zon.sort()
    tramos = []
    for i, f in zon:
        if tramos and i <= tramos[-1][1]:
            tramos[-1][1] = max(tramos[-1][1], f)
        else:
            tramos.append([i, f])
    for i, f in tramos:
        pon(b, i, f, "dibujos_%04X" % i, "Dibujos de sprite (32 bytes) y sus colores (16 bytes por linea, modo 2) "
            "que apuntan las dos tablas%s" % (" (los bloques grandes de la ruleta y de p01:6123 incluidos)"
                                             if b in (9, 14) else ""))


def escenas_bancos(rom, pon):
    """Banco 10: los mapas de las escenas; 11, 12 y 13: sus losetas."""
    offs = sorted({F.byte(rom, 2, ix + 31) for ix in (0x8E96, 0x8EBB, 0x8EE0, 0x9869)} |
                  {F.byte(rom, 2, 0x988F + 4 * k + 1) for k in range(5)})
    n = max(offs) // 2 + 1
    pon(10, 0xA000, 0xA000 + 2 * n, "escenas_directorio", "Las %d palabras de los mapas de las escenas: el "
        "logotipo, la mujer, el titulo, el final y sus 5 imagenes (p02:8431, con el byte de la ficha)" % n)
    usados = {}
    for k in range(n):
        a = F.palabra(rom, 10, 0xA000 + 2 * k)
        d, fin = F.descomprime(rom, 10, a)
        usados.setdefault((a, fin), []).append(k)
    for (a, f), ks in sorted(usados.items()):
        pon(10, a, f, "mapa_escena_%04X" % a, "El mapa comprimido (RLE de p01:6D00) de la escena %s: 32 x 24 "
            "losetas de los bancos 11-13" % ", ".join(str(k) for k in ks))
    for b in (11, 12, 13):
        pon(b, 0xA000, fin_losetas(rom, b), "losetas", "Las losetas de las escenas (32 bytes cada una desde A000, "
            "p02:8450)%s" % (": en el banco 12 tambien las letras (70h-FEh, p01:71B0)" if b == 12 else ""))


def fin_losetas(rom, b):
    a = 0xC000
    while F.byte(rom, b, a - 1) in (0xFF,):
        a -= 1
    return (a + 31) & ~31 if b != 12 else 0xA000 + 32 * 0xFF


def colas(rom, z):
    for b in range(3, 16):
        if not z.get(b):
            continue
        fin = max(f for i, f, n, t in z[b])
        if fin >= 0xC000:
            continue
        cola = bytes(F.byte(rom, b, x) for x in range(fin, 0xC000))
        if set(cola) <= {0x00, 0xFF}:
            z[b].append((fin, 0xC000, "relleno_final", "Relleno hasta el final del banco: %d bytes, solo 00 y FF; "
                         "nada lo lee" % len(cola)))
        elif b in RESTOS_MAPAS:
            nom, forma = RESTOS_MAPAS[b]
            z[b].append((fin, 0xC000, nom, "Resto detras de lo ultimo del banco: %s; despues FF. No lo apunta "
                         "ninguna palabra ni operando del codigo" % forma))


def main(argv):
    rom = F.carga_rom()
    z = zonas(rom)
    colas(rom, z)
    if argv[1:] == ["lista"]:
        for b in sorted(z):
            for i, f, nom, txt in sorted(z[b]):
                print("p%02d %04X-%04X %s" % (b, i, f, nom))
        return
    for b in range(16):
        p = os.path.join(RAIZ, "src", "p%02d.notes" % b)
        txt = open(p, encoding="utf-8").read() if os.path.exists(p) else ""
        if INI in txt:
            # solo el bloque de las zonas: lo de antes y lo de detras se queda
            i, f = txt.index(INI), txt.index(FIN) + len(FIN)
            txt = (txt[:i].rstrip("\n") + "\n" + txt[f:].lstrip("\n")).rstrip("\n") + "\n"
        if z.get(b):
            txt += "\n" + INI + "\n"
            for i, f, nom, t in sorted(z[b]):
                txt += "D %#06x %#06x %s  %s\n" % (i, f, nom, t)
            txt += FIN + "\n"
        open(p, "w", encoding="utf-8", newline="\n").write(txt)


if __name__ == "__main__":
    main(sys.argv)
