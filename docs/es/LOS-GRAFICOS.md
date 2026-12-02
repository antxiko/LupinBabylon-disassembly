# Los gráficos

Todo lo de esta página está **dibujado desde la ROM** con los formatos descifrados (`tools/graficos.py`,
`tools/imagenes.py`, `tools/formatos.py`), no capturado. Las hojas ampliadas (×3) enlazan la real, a 1:1.

| qué | dónde está | quién lo pinta |
|---|---|---|
| las habitaciones | mapas RLE en los bancos 4-8 | p01:6D00 los descomprime, p00:47BC los pinta |
| las losetas de las fases | al principio de cada grupo de los bancos 4-8 | p00:47F1 |
| los sprites | dibujos y colores en los bancos 9, 14 y 15 | p01:6D6E (y p00:4AB1 hace los del banco 15 en espejo) |
| las imágenes de las escenas | mapas en el banco 10, losetas en 11, 12 y 13 | p02:8439, p02:844D |
| las letras | banco 12 | p01:71B0 (y las escenas, como losetas) |
| la ruleta | dos bloques grandes del banco 9 | p01:6858 |

## Los sprites

[![Los sprites](../imagenes/sprites_x3.png)](../imagenes/sprites.png)

*Los 42 tipos de sprite (C038) con todos sus cuadros, con la paleta de la fase 1. Cada cuadro son varios sprites
de 16×16 en modo 2 (colores por línea): uno encima de otro donde hacen falta más colores (Lupin lleva 5). Los
del banco 15 mirando al otro lado salen de una copia en espejo que se hace en la RAM al empezar (D000, p00:4AB1).*

## Las losetas de las fases

| fase | | fase | |
|---|---|---|---|
| 1 | [![](../imagenes/losetas_fase_1_x3.png)](../imagenes/losetas_fase_1.png) | 5 | [![](../imagenes/losetas_fase_5_x3.png)](../imagenes/losetas_fase_5.png) |
| 2 | [![](../imagenes/losetas_fase_2_x3.png)](../imagenes/losetas_fase_2.png) | 6 | [![](../imagenes/losetas_fase_6_x3.png)](../imagenes/losetas_fase_6.png) |
| 3 | [![](../imagenes/losetas_fase_3_x3.png)](../imagenes/losetas_fase_3.png) | 7 | [![](../imagenes/losetas_fase_7_x3.png)](../imagenes/losetas_fase_7.png) |
| 4 | [![](../imagenes/losetas_fase_4_x3.png)](../imagenes/losetas_fase_4.png) | celda | [![](../imagenes/losetas_fase_10_x3.png)](../imagenes/losetas_fase_10.png) |

*Juegos de 8×8 puntos de SCREEN 5 (32 bytes cada loseta), con la paleta de su fase (p01:7778). Los dos juegos de
premio usan los de las fases 8 y 9 de dentro ([premio 1](../imagenes/losetas_fase_8.png), [premio 2](../imagenes/losetas_fase_9.png)).*

## Las escenas

![El logotipo de Toho](../imagenes/escena_logotipo.png) ![La mujer de Babilonia](../imagenes/escena_mujer.png)

![El título (dos pantallas: sube)](../imagenes/escena_titulo.png) ![El final](../imagenes/escena_final.png)

*Cada escena es un mapa de 32×24 losetas (el título y el final, de 32×48: suben moviendo el registro 23 del VDP)
comprimido con el mismo RLE de las habitaciones (banco 10) y pintado con las losetas de los bancos 11 (el título),
12 (el logotipo y la mujer) y 13 (el final), con la paleta de su ficha (p02:8E96, 8EBB, 8EE0, 9869). La mujer se
ve con la última paleta de sus pasos (p02:9017).*

Las cinco imágenes que pasa el final (p02:988E):

![](../imagenes/escena_final_1.png) ![](../imagenes/escena_final_2.png) ![](../imagenes/escena_final_3.png)
![](../imagenes/escena_final_4.png) ![](../imagenes/escena_final_5.png)

## Las letras

[![Las letras](../imagenes/letras_x3.png)](../imagenes/letras.png)

*Las 256 letras del banco 12 (A000h + 32 × letra): de 70h a CFh los kana, de D0h en adelante las latinas en su
orden (T, O, H, C, I, N...: no el del alfabeto), las cifras, el corazón de las vidas y las piezas del marco de
los textos. De 00h a 6Fh son losetas de las escenas.*
