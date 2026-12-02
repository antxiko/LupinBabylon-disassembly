# Secretos

Todo lo de esta página sale del código y lo que se puede comprobar está comprobado **en el juego ejecutado**
(`tests/test_ejecutado.py`).

## La clave de la pausa: SETDMODE (vidas sin fin)

En la pausa (**F1**), p02:8E12 espera la siguiente F1 mirando a la vez si se teclea una clave guardada en
p02:8E5D como fila y máscara de cada tecla: **S, E, T, D, M, O, D, E**. CTRL la empieza de nuevo. Tecleada entera,
cambia el bit 1 de C0DD (p02:8E4B: `xor`), y con ese bit puesto, cuando se acaban las vidas **vuelven a 8** en vez
de acabar la partida (p00:4498). Teclearla otra vez la quita.

*Comprobado: en el juego ejecutado, F1, S E T D M O D E y F1 dejan C0DD = 2.*

## Elegir la fase al continuar

Al elegir **CONTINUE** (después de un GAME OVER), p00:421F llama a p01:6BBC, que lee la fila 5 del teclado
(S T U V W X Y Z). Si está pulsada **V** (y ninguna de W, X, Y, Z), las teclas **S**, **T** y **U** dicen la fase en
binario, al revés (pulsada = 0): S vale 1, T vale 2 y U vale 4 cuando **no** se pulsan.

| teclas pulsadas con V | fase |
|---|---|
| S + T + U | 1 |
| T + U | 2 |
| S + U | 3 |
| U | 4 |
| S + T | 5 |
| T | 6 |
| S | 7 |

*Comprobado: p01:6BBC ejecutada con V y U pulsadas deja C036 = 3 (la fase 4).*

## Un modo de pruebas que nadie enciende

Con el **bit 0** de C0DD, Lupin se mueve 2 puntos por cuadro hacia donde diga el mando **sin mirar las paredes**
(p00:459F salta a p01:6BE8). Pero nadie pone ese bit: la clave solo cambia el 1. Es un resto de cuando se
probaban las fases.

Al lado hay tres entradas sueltas que nadie llama, `call 650Ah`, `call 61F9h` y `call 67AFh` (p01:6BD2):
directas a los dos juegos de premio y a la ruleta.

## Enemigos que no salen

Los tipos de enemigo **20 (la llama)** y **21 (la gota)** tienen dibujos (el banco 14) y rutina (la del pájaro,
p00:4CDB, en la tabla de p00:4C7C) pero no están en ninguna habitación de p01:7A20. Y en p00:59F4 hay la rutina de
**otro tipo** que ni siquiera está en la tabla.

## Músicas que no suenan

De las 32 canciones del motor, nadie pide la **1Ah**, la **1Ch** ni la **1Dh**: ninguna llamada a A006 las usa
(ni las fijas, ni la tabla de las fases de p00:49C8, ni p02:8E6F). La 1Dh usa las ocho voces a la vez.
