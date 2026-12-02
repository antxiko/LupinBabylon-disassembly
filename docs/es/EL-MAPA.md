# El mapa

Cada fase es **una tira de habitaciones** del tamaño de una pantalla (256×168 puntos: 32×21 losetas de 8×8, más
una fila en blanco). Al salir por la derecha, la habitación siguiente (p00:4880, hasta la última de la tabla de
p00:493F); por la izquierda, la anterior (p00:4858); de la primera no se sale. Al caer por abajo, a la celda
(p00:48D5). Cada fase acaba en la habitación de su **losa** (el tipo de enemigo 23): tocarla da la fase por
superada (p00:4CAD).

Los mapas de abajo están **dibujados desde la ROM**: cada habitación descomprimida (p01:6D00) y pintada con sus
losetas como lo hace el juego (p00:47BC; `tools/formatos.py`). La primera habitación es byte a byte la VRAM que
deja el juego ejecutado (`tests/test_ejecutado.py`). Encima de cada una va una franja con su número y sus
enemigos (p01:7A20; D/I: sale por la derecha o por la izquierda, p00:5C35); el cuadro rojo es la casilla donde
sale un enemigo con sitio fijo y el amarillo con **$**, un tesoro (p01:7ECF).

Cada imagen pequeña (a 1/4) enlaza la de **resolución real**, a 1:1.

| fase | banco | habitaciones | la losa | tesoros |
|---|---|---|---|---|
| 1 | 7 | 8 | hab. 8 | 2 |
| 2 | 4 | 23 | hab. 23 | 35 |
| 3 | 5 | 12 | hab. 12 | 29 |
| 4 | 6 | 12 | hab. 12 | 6 |
| 5 | 8 | 6 | hab. 6 | 18 |
| 6 | 6 | 8 | hab. 8 | 2 |
| 7 | 7 | 19 | hab. 19 (con la mujer) | 4 |

*De la tabla de las fases (p01:78B8: banco, juego de losetas, primera habitación) y de las de enemigos. Las fases
4 y 6 comparten el banco 6; la 1 y la 7, el 7.*

### Fase 1

[![Fase 1](../imagenes/fase_1_peq.png)](../imagenes/fase_1.png)

### Fase 2

[![Fase 2](../imagenes/fase_2_peq.png)](../imagenes/fase_2.png)

### Fase 3

[![Fase 3](../imagenes/fase_3_peq.png)](../imagenes/fase_3.png)

### Fase 4

[![Fase 4](../imagenes/fase_4_peq.png)](../imagenes/fase_4.png)

### Fase 5

[![Fase 5](../imagenes/fase_5_peq.png)](../imagenes/fase_5.png)

### Fase 6

[![Fase 6](../imagenes/fase_6_peq.png)](../imagenes/fase_6.png)

### Fase 7

[![Fase 7](../imagenes/fase_7_peq.png)](../imagenes/fase_7.png)

De la habitación 10 en adelante la fase 7 es **un laberinto hacia arriba** (p00:490F): salir por un lado devuelve
a la 10, y lo que lleva a la siguiente es pisar el suelo de arriba del todo de la pantalla (p01:6FCD, C013 = 5;
p00:48B1 entra por la izquierda en las impares y por la derecha en las pares). En algunas habitaciones el decorado
cambia con el tiempo: de la 3 a la 8, al segundo de entrar el suelo empieza a deshacerse, un trozo cada 5 cuadros (p02:8C1C) y en el laberinto
aparecen y desaparecen tramos (p02:8C92). La 19, arriba del todo, guarda la losa y a la mujer: tocarla es el final.

[![El laberinto de la fase 7](../imagenes/fase_7_laberinto_peq.png)](../imagenes/fase_7_laberinto.png)

*El laberinto, de la 10 (abajo) a la 19 (arriba).*
