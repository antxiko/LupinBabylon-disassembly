# Lupin III - Babylon no Ougon Densetsu - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Lupin III - Babylon no Ougon Densetsu** (ルパン三世 バビロンの黄金伝説, «La leyenda
del oro de Babilonia», Toho, 1988) para MSX2: un MegaROM de 128 KB con mapper ASCII de 8 KB.

- `src/babylon_p00.asm` ... `p15.asm`: los dieciséis bancos, comentados, que reensamblan byte a byte la ROM
  (`make verify`). Cada byte explicado: 15.176 bytes de código y 115.896 de datos, el 55,1 % de las instrucciones
  comentadas, ninguna rutina por debajo del 10 %.
- Las 7 fases dibujadas habitación a habitación desde la ROM, con sus enemigos y tesoros; los enemigos jugados en
  GIF con nuestro emulador; las 14 músicas de su motor, idénticas a openMSX cuadro a cuadro; todos los textos
  traducidos; todos los gráficos de la ROM.
- Los secretos sacados del código y comprobados en el juego ejecutado: la clave SETDMODE de la pausa (vidas sin
  fin) y la elección de fase al continuar.

La web: **https://antxiko.github.io/LupinBabylon-disassembly/es/**

## Volver a montarlo

La imagen del cartucho no se distribuye. Pon la tuya en la raíz como `babylon.rom` (sha1 `c4a919f3...`) y
ejecuta `make`. El detalle, en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de Toho y de sus titulares; Lupin III, de Monkey Punch. La licencia de `LICENSE` cubre solo las
herramientas, los comentarios, el análisis y la documentación de este repositorio. Ver
[AVISO-LEGAL](AVISO-LEGAL.md).
