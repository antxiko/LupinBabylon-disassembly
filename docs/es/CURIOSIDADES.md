# Curiosidades

## Los fallos

- **Una errata**: al acabar la fase 1 la mujer dice **ロゼッダ** (con ゛ sobre la タ) en vez de ロゼッタ, como en
  todas las demás veces (p02:9306, segunda línea: la fila de los ゛ lleva un A7h encima de esa letra).
- **Tablas leídas de la BIOS**: el tiempo de espera de cada habitación sale de p00:5B7A, que solo tiene las
  palabras de las fases 1-7. En las fases 8-10 de dentro (los dos juegos de premio y la celda) se lee la palabra
  que sigue, 0020h, y el tiempo sale de los bytes de la BIOS de 0020h en adelante (p00:5B66). Lo mismo con los
  enemigos de p01:7A20 y los tesoros de p01:7ECF; en esas fases el turno de los enemigos no corre, y no pasa nada.
- **Los tesoros de la fase 7**: su tabla de habitaciones (p02:8061) tiene 17 palabras, de la 0 a la 16. En las
  habitaciones 17, 18 y 19, p01:6A5A lee lo que sigue, que es la lista de 8083h, como si fueran punteros: 3701h,
  1FB8h y 0212h.
- **Un cuadro de más**: al empezar la partida, p00:42D4 carga a Lupin con C055 tal como lo dejaron las escenas
  (4), y p01:6D8F cuenta cuatro cuadros desde la lista de la dirección 0 y se pasa a la de detrás: el primer
  cuadro de Lupin es el de otra lista, hasta que se mueve (comprobado en el juego ejecutado).
- **Un byte que no se lee**: cada tipo de sprite tiene dos bytes en la tabla de choques de p01:6FDA, pero p01:6F75
  pisa el segundo (`ld d,e`) antes de usarlo.
- **Tres `nop`** en mitad del paso de Lupin (p00:46FC): lo que quedó de algo que se quitó.

## Restos de una versión anterior

Al final de varios bancos hay cosas que no apunta nadie (ninguna palabra de las tablas ni operando del código):

- **Banco 5**: el final de un mapa de habitación y otro casi entero (BED0h-BFCAh, 612 de los 672 bytes), con el
  mismo RLE: habitaciones que no están en ninguna fase.
- **Banco 7**: una copia vieja del código del chicle del banco 0 (lo que hay desde p00:5F0B), con otras
  direcciones: de cuando ese código estaba en otro sitio.
- **Banco 8**: más de 4 KB de losetas de 8×8 que no usa ninguna fase (unas 140, con letras al final).
- **Bancos 9 y 15**: colores de sprite (grupos de 16 bytes) que ninguna palabra de la tabla de colores apunta.

Y dentro del código, rutinas que nadie llama: una división (p00:4164), BC × 6 (p00:4839), un fundido a negro de
la paleta en 7 pasos (p01:723F), una copia de los sprites (p01:6838), una prueba de las dos páginas del VDP
(p02:89FA) y los trozos de [Secretos](SECRETOS.html).

## Más

- Toda la RAM del motor de música va en F100-F21F, **justo encima de la pila** (INIT la pone en F100, p00:4011).
- La ventana de los textos **sube línea a línea**: cada paso borra 16 líneas y vuelve a pintar el bloque dos filas
  más abajo en el texto (p02:85C7, p02:8689).
- Lupin corre: tras 17 cuadros andando, el paso es doble (p00:46F5).
