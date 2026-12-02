# El juego

*Lupin III - Babylon no Ougon Densetsu* («La leyenda del oro de Babilonia») es la película de 1985 hecha juego de
acción para MSX2 por Toho, en su colección **Toho Cinefile-Soft Library**. Una mujer que vuelve a la Tierra con
el cometa Halley le pide a Lupin las **siete Rosetas** (ロゼッタ・ストーン, siete losas de piedra) para conseguir el
oro de Babilonia. Cada fase acaba al tocar su losa; con las siete, el final.

![El título](../imagenes/escena_titulo.png) ![La mujer de Babilonia](../imagenes/escena_mujer.png)

*El título (que sube por la pantalla moviendo el registro 23 del VDP, p02:838D) y la mujer de la presentación,
dibujados desde la ROM: mapas del banco 10 con las losetas de los bancos 11 y 12 (p02:8439, p02:844D).*

## Cómo se juega

| tecla | qué hace | dónde está en el código |
|---|---|---|
| cursores o mando | andar a los lados; abajo, agacharse | p00:40AA lee las dos, p00:44B6 la postura |
| **espacio** o botón A | saltar: cuanto más se aprieta, más alto (hasta 14 cuadros subiendo) | p00:466A, p00:45B6 |
| **GRAPH** o botón B | el chicle: se hincha el globo y, con otra pulsación, se lanza | p00:5DE3, p00:5E78 |
| arriba + GRAPH | cambiar de chicle | p00:5E10 |
| **F1** | pausa (y en la pausa se puede teclear la clave, ver [Secretos](SECRETOS.html)) | p00:40EE, p02:8E12 |

Lupin **coge carrerilla**: tras 17 cuadros andando hacia el mismo lado corre al doble (p00:46F5), y si se para o
da la vuelta corriendo, derrapa (p00:44D7).

## El marcador

- **STAGE**: la fase. **LIFE**: las vidas en corazones; se empieza con 3 (p00:42FB) y se puede llegar a 8.
- **GUM**: el chicle elegido, y el tamaño del globo dice cuántos quedan (p01:7131).
- **$**: el dinero, hasta 9.999 (p01:66FF).

## El chicle

Hay **cuatro chicles**, de cuatro colores (los tipos de sprite 18h-1Bh). El primero no se acaba nunca: el marcador
lo rellena a 4 cada vez (p01:7131). Los otros tres se gastan y se recargan con lo que sueltan los enemigos al
estallar: cada tipo suelta uno (p00:4C08), que se queda 300 cuadros en el suelo (p00:4BBB) y suma uno, hasta 4
(p01:6B78). Al acabarse uno se pasa al siguiente (p00:5E19).

El globo crece en la boca de Lupin mientras se tiene GRAPH, se suelta, y con otra pulsación sale volando 4 puntos
por cuadro (p00:5E78, p00:5EA9). El cuarto chicle **rebota en las paredes** (p02:8A34). A qué enemigo le hace qué
cada chicle se cuenta en [Personajes y enemigos](LOS-ENEMIGOS.html).

## El dinero, las vidas y la ruleta

Por las habitaciones salen **tesoros** (los tipos de sprite 1Fh-26h) cuando Lupin pasa por una columna o fila
concreta (p01:6AF6); se quedan 300 cuadros y valen 30, 25, 20, 15, 15, 10, 3 o 5 (p01:6B68). Al coger uno en una
habitación ya no salen más ni en ella ni en las de antes (C035/C0DE, p01:6AC2).

Lo que se coge se suma en tres sitios a la vez (p01:66FF): el dinero que se ve; **cada 30, una vida** (hasta 8,
con la música 12h); y **cada 100, la ruleta** (p01:67AF): unas fichas giran hasta que se pulsa el botón y llevan a
uno de los **dos juegos de premio** (p01:61F9 y p01:650A), 900 cuadros en los que cada acierto vale 1.

![El primer juego de premio](../imagenes/premio_1.png) ![El segundo](../imagenes/premio_2.png)

## La celda

Si Lupin se cae por abajo en las fases 1-6 (o en la 7 antes del laberinto), acaba en **la celda** (la fase 9 de
dentro, p00:5F6A): durante 600 cuadros caen cosas (p01:6018) y cada una que le toca le quita una vida; después
aparece la puerta (p01:60B4) y al llegar a ella vuelve a la habitación de la que cayó.

![La celda](../imagenes/celda.png)

## Las escenas

Al acabar cada fase vuelve la mujer y cuenta lo que pasa (p02:82F7, los textos en [Los textos](LOS-TEXTOS.html)).
Tras GAME OVER, el título ofrece **CONTINUE** (p02:82AA): se sigue en la misma fase.

![Una de las imágenes del final](../imagenes/escena_final_3.png)
