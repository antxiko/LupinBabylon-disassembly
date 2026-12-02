# Por dentro

## Rehacer la ROM

```
make            # trazado, listado, make verify (la ROM byte a byte), sanity y tests
make imagenes   # las imagenes, los GIF y los MP3 de la web
make web        # la web con Jekyll y la comprobacion de enlaces
```

La ROM no va en el repositorio: hace falta como `babylon.rom` (sha256 `fc196d14...c103`). `make verify` reensambla
los 16 listados con pasmo y la ROM sale **idéntica byte a byte**.

## El cartucho

Un MegaROM de **128 KB** con el mapper **ASCII de 8 KB**: 16 bancos y cuatro registros (6000h, 6800h, 7000h y
7800h, uno por ranura de 8 KB). INIT (p00:4011) pone el banco 1 en 6000h y el 2 en 8000h y no se vuelven a tocar;
toda la vida del juego cambia solo la ranura A000h, por p00:4079, que guarda una copia en C037. La interrupción
(p00:4119, en H.TIMI) pone el banco 3, el de la música, da un paso al motor y repone el de la copia. INIT pone
también el cartucho en la página 2 con WSLREG (sin mirar si el slot está expandido).

| banco | dónde | qué |
|---|---|---|
| 0 | 4000h | el juego: Lupin, los enemigos, el chicle, las habitaciones |
| 1 | 6000h | sprites, choques, marcador, tesoros, celda, ruleta, juegos de premio y las tablas |
| 2 | 8000h | las escenas (presentación, título, fin de fase, GAME OVER, final), la pausa y los textos |
| 3 | A000h | el motor de música y las 32 canciones |
| 4-8 | A000h | las habitaciones y las losetas de las fases |
| 9, 14, 15 | A000h | los dibujos y colores de los sprites |
| 10 | A000h | los mapas de las escenas |
| 11-13 | A000h | las losetas de las escenas (en el 12 también las letras) |

## Los tres turnos

El bucle principal (p00:4244) reparte el tiempo en **tres turnos** con un temporizador cada uno (C091, C093,
C095; los 16 temporizadores de C091 los descuenta la interrupción): 0, Lupin y la habitación, cada cuadro; 1, los
enemigos, cada vuelta; 2, nada.

## Los formatos

- **Fases** (p01:78B8): banco, juego de losetas, primera habitación. **Habitaciones**: RLE de p01:6D00 (00-7F tal
  cual, 80-BF repetir el siguiente, C0-FE repetir una tira hasta FF, FF fin), 32×21 losetas. Las paredes: toda
  loseta que no sea 0 ni esté en el tramo libre de su fase (p01:7045).
- **Sprites** (p01:6D6E): por tipo, una lista de cuadros por dirección; cada cuadro, n números de dibujo (+80h si va
  en espejo); los dibujos (32 bytes) y sus colores (16) por las tablas de A000h y A138h del banco.
- **Enemigos** (p01:7A20, 7BEB, 7D5D): cinco tipos por habitación, dónde sale cada uno y cuándo.
- **Tesoros** (p01:7ECF): por habitación, n y n fichas de 4 bytes (Y, X, tipo, columna o fila).
- **Música** (banco 3): ver [La música](LA-MUSICA.html). Las órdenes: E0 envolvente de volumen, E1 de tono, E2
  atenuación, E3 envolvente del PSG, E4 quitarla, E5 periodo directo, E6 duración larga, E7 desliz, E8/E9 repetir,
  EA/EB llamar y volver, EC saltar, ED ajuste fino, EE transponer, EF fin.
- **Escenas** (p02:8439): 15 colores, el mapa (banco 10) y las losetas; los textos, fichas de p02:8577.

## Lo explicado

| | bytes | |
|---|---|---|
| código trazado | 15.176 | 11,6 % |
| datos identificados | 115.896 | 88,4 % |
| **explicado** | **131.072** | **100 %** |

Cada byte de datos está dentro de una zona con lo que es y quién la lee (`tools/zonas.py` las escribe en las notas;
`tools/presupuesto.py` comprueba que no queda ninguno). El trazado no tiene puntos ciegos: los saltos indirectos
son nueve tablas pegadas detrás de `call 70ABh / jp (hl)`, las cuatro direcciones de p01:6927 y las dos tablas del
motor de música (`tools/cartucho_datos.py`).

## Cómo se ha comprobado

- La primera habitación (bytes de la VRAM), Lupin (patrones y colores), el marcador, la primera página del texto
  de la presentación, la clave SETDMODE y la elección de fase, **en el cartucho ejecutado** por nuestro emulador (`tools/lupin.py`, `tests/test_ejecutado.py`).
- Las 14 músicas, contra openMSX: 0 cuadros distintos (`tests/test_musica.py`).
- Las cifras de la portada y los enlaces de la web, en `tests/test_web.py`.

## Las herramientas

`tools/cartucho.py` traza el cartucho entero llevando la cuenta de los bancos; `tools/z80trace.py` y
`tools/mkasm.py` hacen el listado de cada banco; `tools/formatos.py` descifra los datos; `tools/zonas.py` escribe
las zonas; `tools/lupin.py` ejecuta el cartucho; `tools/musica.py` toca su motor; `tools/gif_juego.py`,
`tools/imagenes.py` y `tools/graficos.py` hacen las imágenes.
