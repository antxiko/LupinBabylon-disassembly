# Personajes y enemigos

Cada habitación tiene hasta **5 enemigos** (p01:7A20, cinco bytes por habitación) que salen cuando lo dice su
condición (p00:5CA9: en el acto, cuando Lupin pasa una columna, cuando acaba el tiempo de la habitación o cuando
otro enemigo avisa) y por donde diga su sitio (p00:5C35). Lo que hace cada tipo lo decide su rutina, de una tabla
de 24 (p00:4C7C). Un enemigo vencido **estalla** (el tipo de sprite 27h, p00:4B7A) y suelta la recarga de un
chicle (p00:4BBB).

Los GIF son **el juego ejecutado por nuestro emulador** (`tools/gif_juego.py`): Lupin entra en la habitación como
lo hace el juego (p00:4880), anda un poco y se queda saltando; con la clave de la pausa puesta para que no se
acabe la partida. Solo se ve la habitación: el marcador no se repinta.

| tipo | quién | qué hace | rutina |
|---|---|---|---|
| 1 | el pájaro | va y viene y cae al suelo; el chicle 0 lo atonta y al segundo golpe se queda quieto hasta estallar; los chicles 1 y 2 lo matan | p00:4CDB |
| 2 | el búho | vuela en diagonal rebotando en las paredes; si toca a Lupin lo tira y estalla | p00:52B2 |
| 3 | el robot | va y viene; el chicle 0 lo mata al cuarto golpe, el 1 y el 2 al primero | p00:5747 |
| 4, 19 | el bicho rosa | cuando Lupin salta, salta él también y le cae encima | p00:55D6 |
| 5 | lo que cuelga del techo | baja y sube; si Lupin pasa debajo, lo agarra | p00:56F2 |
| 6 | los ojos | flotan hacia Lupin; al tocarlo lo agarran y lo suben 30 puntos; el chicle 0 los mata al quinto golpe | p00:57DD |
| 7 | el camión LP-3 | avanza a la derecha y lleva a Lupin encima hasta la habitación siguiente | p00:5A67 |
| 8 | la mujer de rojo | corre a la izquierda; si toca a Lupin, **le quita la mitad del dinero** (una vez) | p00:4DD0 |
| 9 | el matón | va y viene; el chicle 0 lo para 32 cuadros | p00:590D |
| 10 | el coche de policía | como el matón, despacio | p00:59A7 |
| 11, 18 | la seta | la 11 sube y baja en su sitio, la 18 va de lado a lado | p00:5571, p00:558F |
| 12 | la mujer de rosa | espera a Lupin, se para, **se convierte en un ninja azul** y ataca | p00:4E2F |
| 13 | el del trineo | baja deslizándose; atrapa a Lupin con su segundo sprite y se lo lleva; a los 5 golpes estalla | p00:5374 |
| 14 | la bola de fuego | baja hasta el suelo; solo la rompe el chicle 2 | p00:4F3F |
| 15 | el forzudo | anda hacia Lupin y, al alcanzarlo, lo agarra y lo lanza; el chicle 0 solo le hace algo en las piernas | p00:4F67 |
| 16 | el policía | anda hacia Lupin, salta lo que encuentra y lo atrapa | p00:50DF |
| 17 | el bulto rosa | atrapa a Lupin con su segundo sprite y lo lleva; solo lo mata el chicle 2 | p00:548B |
| 22 | la mujer de Babilonia | en la última habitación de la fase 7: tocarla es el final (p00:5ACF) | p00:5AC5 |
| 23 | la losa | una de las siete Rosetas: tocarla acaba la fase | p00:4CAD |

*Los tipos 20 (la llama) y 21 (la gota) tienen sprite y rutina (la del pájaro) pero no salen en ninguna
habitación: ver [Secretos](SECRETOS.html). El tipo 0 es el de Lupin.*

![Todos los sprites](../imagenes/sprites.png)

*Todos los tipos de sprite con todos sus cuadros, dibujados desde la ROM (p01:6D6E: el banco de p01:6DB0, los
cuadros de p01:7400 y las posiciones de p01:6E9E). La versión ampliada está en [Los gráficos](LOS-GRAFICOS.html).*

## Fase 1

![Habitación 1: el matón](../imagenes/sala_f1_h1.gif) ![Habitación 3: las setas y el policía](../imagenes/sala_f1_h3.gif)

![Habitación 4: la mujer de rojo](../imagenes/sala_f1_h4.gif) ![Habitación 6: el pájaro y el policía](../imagenes/sala_f1_h6.gif)

![Habitación 8: el forzudo y la losa](../imagenes/sala_f1_h8.gif)

## Fase 2

![Habitación 1](../imagenes/sala_f2_h1.gif) ![Habitación 2: el bicho rosa y los ojos](../imagenes/sala_f2_h2.gif)

![Habitación 4: el robot y el forzudo](../imagenes/sala_f2_h4.gif) ![Habitación 6: el búho y el trineo](../imagenes/sala_f2_h6.gif)

![Habitación 9: el bulto rosa](../imagenes/sala_f2_h9.gif) ![Habitación 14: la mujer que se convierte en ninja](../imagenes/sala_f2_h14.gif)

## Fases 3 a 7

![Fase 3, habitación 12: lo que cuelga del techo](../imagenes/sala_f3_h12.gif) ![Fase 4, habitación 8: la bola de fuego](../imagenes/sala_f4_h8.gif)

![Fase 5, habitación 1: los búhos](../imagenes/sala_f5_h1.gif) ![Fase 6, habitación 2: el camión](../imagenes/sala_f6_h2.gif)

![Fase 6, habitación 5](../imagenes/sala_f6_h5.gif) ![Fase 7, habitación 3: el coche de policía](../imagenes/sala_f7_h3.gif)

![Fase 7, habitación 19: la mujer y la última losa](../imagenes/sala_f7_h19.gif)
