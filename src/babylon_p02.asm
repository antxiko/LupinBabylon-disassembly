; ==========================================================================
; LUPIN III 2 - BABYLON NO OUGON DENSETSU - Toho (1988) - MSX2 - MegaROM de 128 KB (ASCII8) - banco 02 (en 0x8000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x08000


; ----------------------------------------------------------------------
; DATOS tesoros_lista_7FCB: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36) (sigue del banco
;   1: el 2 va detras, en 8000h)
;   0x8000..0x804a  (74 bytes)
DATA_tesoros_lista_7FCB:
	defb 025h,002h,047h,080h,021h,003h,067h,070h,025h,004h,047h,080h,021h,005h,067h,070h	; 8000  %.G.!.gp%.G.!.gp
	defb 025h,006h,004h,047h,0a0h,025h,007h,047h,0b0h,025h,007h,04fh,0a0h,025h,007h,04fh	; 8010  %..G.%.G.%.O.%.O
	defb 0b0h,025h,007h,001h,08fh,028h,021h,019h,005h,047h,040h,025h,001h,047h,060h,025h	; 8020  .%...(!..G@%.G`%
	defb 002h,047h,080h,025h,003h,047h,0a0h,025h,004h,047h,0c0h,025h,005h,003h,027h,090h	; 8030  .G.%.G.%.G.%..'.
	defb 025h,007h,037h,080h,01fh,009h,047h,070h,022h,00bh	; 8040  %.7...Gp".

; ----------------------------------------------------------------------
; DATOS tesoros_habitaciones_804A: Las palabras de las listas de tesoros de
;   cada habitacion (p01:6A5A)
;   0x804a..0x8061  (23 bytes)
DATA_tesoros_habitaciones_804A:
	defb 00dh,07fh,00dh,07fh,05ch,080h,00dh,07fh,00dh,07fh,00dh,07fh,00dh,07fh,05ch,080h	; 804a  ....\.........\.
	defb 00dh,07fh,001h,037h,0a0h,01fh,007h	; 805a

; ----------------------------------------------------------------------
; DATOS tesoros_habitaciones_8061: Las palabras de las listas de tesoros de
;   cada habitacion (p01:6A5A)
;   0x8061..0x8091  (48 bytes)
DATA_tesoros_habitaciones_8061:
	defb 00dh,07fh,00dh,07fh,00dh,07fh,083h,080h,00dh,07fh,00dh,07fh,00dh,07fh,00dh,07fh	; 8061  ................
	defb 083h,080h,088h,080h,03fh,081h,03fh,081h,03fh,081h,03fh,081h,03fh,081h,03fh,081h	; 8071  ....?.?.?.?.?.?.
	defb 03fh,081h,001h,037h,0b8h,01fh,012h,002h,027h,070h,01fh,001h,03fh,0a0h,01fh,001h	; 8081  ?..7....'p..?...

; ----------------------------------------------------------------------
; DATOS tesoros_habitaciones_8091: Las palabras de las listas de tesoros de
;   cada habitacion (p01:6A5A)
;   0x8091..0x80ad  (28 bytes)
DATA_tesoros_habitaciones_8091:
	defb 00dh,07fh,00dh,07fh,0a3h,080h,00dh,07fh,00dh,07fh,00dh,07fh,00dh,07fh,00dh,07fh	; 8091  ................
	defb 0a8h,080h,001h,05fh,080h,024h,004h,001h,087h,0c0h,01fh,006h	; 80a1  ..._.$......

; ----------------------------------------------------------------------
; DATOS tesoros_habitaciones_80AD: Las palabras de las listas de tesoros de
;   cada habitacion (p01:6A5A)
;   0x80ad..0x80e3  (54 bytes)
DATA_tesoros_habitaciones_80AD:
	defb 03fh,081h,03fh,081h,03fh,081h,03fh,081h,0c7h,080h,0d4h,080h,0d9h,080h,03fh,081h	; 80ad  ?.?.?.?.......?.
	defb 0deh,080h,03fh,081h,03fh,081h,03fh,081h,03fh,081h,003h,0a7h,010h,01fh,001h,097h	; 80bd  ..?.?.?.?.......
	defb 030h,01fh,001h,087h,050h,01fh,001h,001h,057h,0b8h,020h,001h,001h,047h,070h,020h	; 80cd  0...P...W. ..Gp
	defb 001h,001h,068h,090h,01fh,001h	; 80dd

; ----------------------------------------------------------------------
; DATOS tesoros_habitaciones_80E3: Las palabras de las listas de tesoros de
;   cada habitacion (p01:6A5A)
;   0x80e3..0x80f1  (14 bytes)
DATA_tesoros_habitaciones_80E3:
	defb 0f1h,080h,0f1h,080h,0feh,080h,00bh,081h,018h,081h,025h,081h,032h,081h	; 80e3  ..........%.2.

; ----------------------------------------------------------------------
; DATOS tesoros_lista_80F1: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x80f1..0x813f  (78 bytes)
DATA_tesoros_lista_80F1:
	defb 003h,047h,038h,025h,001h,087h,068h,025h,003h,03fh,0a8h,025h,005h,003h,08fh,038h	; 80f1  .G8%..h%.?.%...8
	defb 025h,001h,047h,0b0h,022h,003h,08fh,0e8h,020h,005h,003h,047h,040h,025h,001h,047h	; 8101  %.G."... ..G@%.G
	defb 070h,021h,003h,08fh,0c0h,024h,005h,003h,087h,030h,025h,001h,03fh,0b0h,025h,003h	; 8111  p!...$...0%.?.%.
	defb 087h,0f0h,022h,005h,003h,07fh,020h,025h,001h,03fh,048h,020h,003h,03fh,080h,020h	; 8121  .."... %.?H .?.
	defb 005h,003h,03fh,008h,01fh,001h,077h,070h,021h,004h,037h,088h,025h,008h	; 8131  ..?...wp!.7.%.

; ----------------------------------------------------------------------
; DATOS tesoros_lista_813F: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x813f..0x8140  (1 bytes)
DATA_tesoros_lista_813F:
	defb 000h	; 813f

; ----------------------------------------------------------------------
; DATOS relleno_8200: E0 E0 1F E0 (un tesoro vacio) y ceros hasta 8200h, donde
;   empieza el codigo (p00:420B llama alli)
;   0x8140..0x8200  (192 bytes)
DATA_relleno_8200:
	defb 0e0h,0e0h,01fh,0e0h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8140  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8150  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8160  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8170  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8180  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8190  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81a0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81c0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81d0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81e0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 81f0  ................

; ======================================================================
; CODIGO 0x8200..0x8995  (1941 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Las escenas de antes de jugar: el logotipo de Toho, la presentacion (la mujer de Babilonia y su
; encargo), el titulo que sube y el menu START / CONTINUE (CONTINUE solo despues de un GAME OVER,
; C0B9 <> 0). Vuelve con D = 0 (START) o 1 (CONTINUE). Sin pulsar nada en 420 cuadros, la demostracion
; vuelve a empezar.
; ----------------------------------------------------------------------
escenas:
	ld a,000h		;8200   ; C0B2 = 0: los botones de antes
	ld (0c0b2h),a		;8202
	ld c,008h		;8205   ; la pagina 1 de la VRAM a 0 y las tablas de sprites alli (R11 = 1)
	ld b,002h		;8207   ; B = 2: con borrado
	call pagina_sprites		;8209
	ld a,003h		;820c   ; calla la musica
	call 04079h		;820e   ; el banco 3
	call 0a003h		;8211   ; A003: calla
	ld a,(0c0b9h)		;8214   ; despues de un GAME OVER: directo al titulo
	or a			;8217
	jr nz,titulo		;8218   ; (C0B9 <> 0)
	call logotipo		;821a   ; el logotipo de Toho (p02:82CF)
	push af			;821d   ; A: pulsado B
	ld b,000h		;821e
	call musica		;8220   ; la musica 0
	pop af			;8223
	or a			;8224   ; pulsado: al titulo
	jp nz,titulo		;8225   ; pulsado B: al titulo
	call presentacion		;8228   ; la presentacion (p02:8301)
	or a			;822b   ; pulsado
	jp nz,titulo		;822c   ; al titulo
	call sube_titulo		;822f   ; el titulo que sube (p02:838D)
	jp menu		;8232   ; al menu
titulo:
	ld ix,08ee0h		;8235   ; la imagen del titulo (p02:8EE0)...
	call carga_imagen		;8239
	call banco_y_palabra		;823c   ; ...su juego de losetas
	ld de,0a000h		;823f   ; desde A000
	ld (0c07bh),de		;8242   ; (C07B)
	ld de,00000h		;8246   ; en la VRAM 0000
	ld hl,0c900h		;8249   ; el mapa en C900
	ld a,018h		;824c   ; 24 filas
	ld (0c003h),a		;824e   ; (C003)
	call 047c1h		;8251   ; pinta (p00:47C1)
	call paleta_titulo		;8254   ; su paleta (p02:8403)
	call enciende		;8257   ; pantalla encendida
menu:
	ld hl,001a4h		;825a   ; 420 cuadros
	ld (0c0afh),hl		;825d   ; (C0AF)
	ld a,(0c0b9h)		;8260   ; despues de un GAME OVER: el cursor en CONTINUE
	or a			;8263
	jp nz,en_continue		;8264   ; al CONTINUE
	ld d,000h		;8267   ; D = 0: START
menu_bucle:
	ld a,(0c0b9h)		;8269
	or a			;826c
	jr nz,menu_boton		;826d   ; con CONTINUE: el tiempo no cuenta
	ld hl,(0c0afh)		;826f   ; se acabo el tiempo: otra vez desde el logotipo
	ld a,l			;8272
	or h			;8273
	jp z,escenas		;8274   ; (C0AF = 0)
menu_boton:
	push de			;8277
	call botones_nuevos		;8278   ; los botones nuevos (p02:86B5)
	pop de			;827b
	ld a,b			;827c   ; los nuevos
	and 001h		;827d   ; A: elegido
	jp nz,elegido		;827f
	ld a,(0c0b9h)		;8282   ; sin CONTINUE: no se mueve
	or a			;8285
	jr z,menu_bucle		;8286   ; sin CONTINUE
	ld a,c			;8288   ; arriba: START
	cp 001h		;8289   ; C = la direccion
	jr nz,menu_abajo		;828b   ; no es arriba
	ld a,d			;828d   ; ya en START?
	cp 000h		;828e
	jp z,menu_bucle		;8290   ; si: nada
	ld ix,091c0h		;8293   ; la paleta con START encendido (p02:91C0)
	call anima_paleta		;8297
	ld d,000h		;829a   ; D = 0
	jp menu_bucle		;829c
menu_abajo:
	cp 005h		;829f   ; abajo: CONTINUE
	jp nz,menu_bucle		;82a1   ; no es abajo
	ld a,d			;82a4
	cp 001h		;82a5   ; ya en CONTINUE?
	jp z,menu_bucle		;82a7   ; si: nada
en_continue:
	ld ix,091c9h		;82aa   ; la paleta con CONTINUE encendido (p02:91C9)
	call anima_paleta		;82ae
	ld d,001h		;82b1   ; D = 1
	jp menu_bucle		;82b3
elegido:
	push de			;82b6
	ld ix,08f05h		;82b7   ; parpadea 3 veces (p02:8F05)
	ld bc,00003h		;82bb   ; 3 pasos
	call paletas		;82be   ; la paleta que parpadea
	ld c,008h		;82c1   ; la VRAM y los sprites otra vez en la pagina 0
	ld b,000h		;82c3   ; B = 0: sin borrar, R11 = 0
	call pagina_sprites		;82c5
	pop de			;82c8   ; D: START o CONTINUE
	ld a,002h		;82c9   ; C0B9 = 2
	ld (0c0b9h),a		;82cb
	ret			;82ce   ; hecho

; ----------------------------------------------------------------------
; TOHO CINEFILE-SOFT LIBRARY PRESENTS (p02:8E96) y la paleta que aparece (p02:8F05); A = 1 si se
; pulsa B.
; ----------------------------------------------------------------------
logotipo:
	ld ix,08e96h		;82cf
	call carga_imagen		;82d3   ; la imagen
	call pinta_imagen		;82d6   ; pintada
	ld bc,000b4h		;82d9   ; 180 cuadros
	call espera		;82dc   ; espera 180 cuadros o B
	or a			;82df
	jp nz,pulsado		;82e0   ; B: salta
	ld ix,08f05h		;82e3   ; la paleta que aparece
	ld bc,00003h		;82e7   ; 3 pasos
	call paletas		;82ea
	or a			;82ed
	jp nz,pulsado		;82ee   ; B: salta
	ld a,000h		;82f1   ; A = 0
	ret			;82f3
pulsado:
	ld a,001h		;82f4   ; A = 1
	ret			;82f6

; ----------------------------------------------------------------------
; La escena del final de cada fase: la mujer de Babilonia (p02:8EBB) habla (las paginas de p02:90CD,
; 18 cuadros cada una) y luego la parte de la fase C0B9 (p02:90E3 y 91E1).
; ----------------------------------------------------------------------
escena_fase:
	ld bc,00003h		;82f7   ; 3 pasos de p02:9035
	ld ix,09035h		;82fa
	call paletas		;82fe

; ----------------------------------------------------------------------
; La presentacion: la mujer de Babilonia y su encargo (las siete Rosetas), con la paleta que va
; ensenando el texto pagina a pagina.
; ----------------------------------------------------------------------
presentacion:
	ld ix,08ebbh		;8301   ; la imagen de la mujer (p02:8EBB)
	call carga_imagen		;8305   ; la imagen
	call pinta_imagen		;8308   ; pintada
	call sprites_fuera		;830b   ; los sprites fuera
	ld a,(0c0b9h)		;830e   ; C0B9: 10h (GAME OVER) o mayor que 4 (el final de una fase)
	cp 010h		;8311   ; (10h)
	jr z,presenta_texto		;8313   ; GAME OVER: el texto
	cp 004h		;8315
	jp p,presenta_fin		;8317   ; 4 o mas: el final de la fase
presenta_texto:
	ld c,003h		;831a   ; tres paginas
L_831C:
	push bc			;831c
	ld bc,00012h		;831d   ; 18 cuadros
	ld ix,090cdh		;8320   ; la paleta de p02:90CD
	call paletas		;8324   ; la pagina siguiente del texto
	pop bc			;8327
	or a			;8328
	jp nz,pulsado		;8329   ; B: salta
	dec c			;832c
	jp nz,L_831C		;832d   ; las tres
presenta_fin:
	ld bc,00003h		;8330
	ld ix,08f9dh		;8333   ; la paleta de p02:8F9D
	call paletas		;8337   ; (p02:8F9D)
	or a			;833a
	jp nz,pulsado		;833b   ; B: salta
	ld a,(0c0b9h)		;833e   ; la de la escena C0B9: p02:90E3
	ld c,a			;8341   ; C0B9 x 2...
	ld b,000h		;8342
	ld iy,090e3h		;8344
	add iy,bc		;8348   ; ...la palabra de p02:90E3
	ld c,(iy+000h)		;834a
	ld b,(iy+001h)		;834d
	push bc			;8350
	pop ix		;8351
	call anima_paleta		;8353   ; su paleta
	ld a,(0c0b9h)		;8356   ; C0B9 x 2...
	ld c,a			;8359
	ld b,000h		;835a
	ld iy,091e1h		;835c   ; y su animacion: p02:91E1
	add iy,bc		;8360   ; ...la palabra de p02:91E1
	ld c,(iy+000h)		;8362
	ld b,(iy+001h)		;8365
	push bc			;8368
	pop ix		;8369
	call anima		;836b   ; su animacion
	or a			;836e
	jp nz,pulsado		;836f   ; B: salta
	ld bc,00000h		;8372
	call espera		;8375   ; espera
	or a			;8378
	jp nz,pulsado		;8379   ; B: salta
	ld bc,00003h		;837c
	ld ix,09035h		;837f   ; la paleta de p02:9035
	call paletas		;8383   ; 3 pasos
	or a			;8386
	jp nz,pulsado		;8387   ; B: salta
	ld a,000h		;838a   ; A = 0
	ret			;838c   ; hecho

; ----------------------------------------------------------------------
; El titulo sube por la pantalla (R23, el desplazamiento vertical), 64 pasos.
; ----------------------------------------------------------------------
sube_titulo:
	ld ix,08ee0h		;838d   ; la imagen del titulo (p02:8EE0)
	call carga_imagen		;8391   ; la imagen del titulo
	call pinta_imagen		;8394   ; pintada
	ld ix,00000h		;8397   ; desde 0
	ld b,040h		;839b   ; 64 pasos
	ld c,018h		;839d   ; 24 filas
	ld iy,0c900h		;839f   ; el mapa de C900
L_83A3:
	call baja_r23		;83a3   ; R23 un paso (p02:8708)
	jp L_83B4		;83a6
sube_espera:
	push bc			;83a9
	ld bc,00600h		;83aa   ; 600h vueltas de espera
L_83AD:
	dec bc			;83ad
	ld a,b			;83ae
	or c			;83af
	jp nz,L_83C9		;83b0   ; aun
	pop bc			;83b3
L_83B4:
	inc b			;83b4   ; B + 1: el paso
	push bc			;83b5
	ld c,017h		;83b6   ; R23 = B
	call 00047h		;83b8   ; BIOS WRTVDP - Writes data in the VDP-register
	pop bc			;83bb
	ld a,b			;83bc
	and 007h		;83bd   ; cada 8...
	jp nz,sube_espera		;83bf   ; ...una pausa
	dec c			;83c2   ; una fila menos
	jp z,paleta_titulo		;83c3   ; acabado: la paleta del titulo
	jp L_83A3		;83c6
L_83C9:
	ld hl,(0c0afh)		;83c9   ; C0AF = 0?
	ld a,l			;83cc
	or h			;83cd
	jp nz,L_83AD		;83ce   ; no: espera
	push ix		;83d1
	push iy		;83d3
	push bc			;83d5
	ld a,(0c0b1h)		;83d6   ; C0B1 + 1
	inc a			;83d9
	ld (0c0b1h),a		;83da
	ld bc,00000h		;83dd
	ld hl,0001eh		;83e0   ; 30 cuadros...
	ld ix,090d7h		;83e3   ; ...la paleta de p02:90D7
	and 001h		;83e7
	jp z,L_83F3		;83e9   ; pares
	ld hl,0000fh		;83ec   ; impares: 15 cuadros y p02:90DD
	ld ix,090ddh		;83ef
L_83F3:
	push hl			;83f3
	call paletas		;83f4   ; un paso
	pop hl			;83f7
	ld (0c0afh),hl		;83f8   ; (C0AF)
	pop bc			;83fb
	pop iy		;83fc
	pop ix		;83fe
	jp L_83AD		;8400   ; sigue
paleta_titulo:
	ld a,00ch		;8403   ; el banco 12
	call 04079h		;8405   ; el banco 12
	ld ix,091a5h		;8408   ; la paleta del titulo (p02:91A5)
	call anima_paleta		;840c   ; su paleta
	ld a,(0c0b9h)		;840f
	or a			;8412
	jp z,L_841D		;8413   ; sin CONTINUE: hecho
	ld ix,091b1h		;8416   ; con CONTINUE: la de p02:91B1
	call anima_paleta		;841a   ; la del CONTINUE
L_841D:
	ret			;841d   ; hecho

; ----------------------------------------------------------------------
; El banco (IX) a 0xA000 y DE = la palabra de A000 + (IX+1) (un desplazamiento en bytes).
; ----------------------------------------------------------------------
banco_y_palabra:
	ld a,(ix+000h)		;841e   ; el banco
	inc ix		;8421
	push ix		;8423
	call 04079h		;8425   ; a 0xA000
	pop ix		;8428
	ld d,000h		;842a   ; el desplazamiento
	ld e,(ix+000h)		;842c
	inc ix		;842f
	ld hl,0a000h		;8431   ; en la tabla de A000
	add hl,de			;8434
	ld e,(hl)			;8435   ; DE = la palabra
	inc hl			;8436
	ld d,(hl)			;8437
	ret			;8438   ; hecho

; ----------------------------------------------------------------------
; Una imagen (IX): pantalla apagada, 15 colores de paleta (p02:84C9) y el mapa de losetas
; comprimido (banco y palabra, p02:841E) a C600 (p01:6D00).
; ----------------------------------------------------------------------
carga_imagen:
	call apaga		;8439   ; pantalla apagada
	call paleta15		;843c   ; la paleta
	call banco_y_palabra		;843f   ; el banco y el mapa
	ld hl,0c600h		;8442   ; a C600
	push ix		;8445
	call 06d00h		;8447   ; descomprime
	pop ix		;844a
	ret			;844c   ; hecho

; ----------------------------------------------------------------------
; Pinta las 24 filas del mapa de C600 con el juego de losetas desde A000 del banco (IX) en la VRAM
; (IX+2, IX+3), pone el R23 (IX+4) y enciende la pantalla.
; ----------------------------------------------------------------------
pinta_imagen:
	call banco_y_palabra		;844d   ; el banco (y una palabra que no se usa)
	ld de,0a000h		;8450   ; las losetas desde A000
	ld (0c07bh),de		;8453
	ld e,(ix+000h)		;8457   ; la VRAM destino
	inc ix		;845a
	ld d,(ix+000h)		;845c
	inc ix		;845f
	ld hl,0c600h		;8461   ; el mapa de C600
	ld a,018h		;8464   ; 24 filas
	ld (0c003h),a		;8466
	push ix		;8469
	call 047c1h		;846b   ; pinta (p00:47C1)
	pop ix		;846e
	ld b,(ix+000h)		;8470   ; el R23...
	inc ix		;8473
	ld c,017h		;8475   ; ...registro 23
	call 00047h		;8477   ; BIOS WRTVDP - Writes data in the VDP-register
	call enciende		;847a   ; enciende
	ret			;847d   ; hecho
enciende:
	call 00044h		;847e   ; BIOS ENASCR - Displays the screen
	ret			;8481   ; hecho
apaga:
	call 00041h		;8482   ; BIOS DISSCR - Inhibits the screen display
	ret			;8485   ; hecho

; ----------------------------------------------------------------------
; Espera BC cuadros (C0AF); con el boton B se sale antes y A <> 0.
; ----------------------------------------------------------------------
espera:
	ld (0c0afh),bc		;8486   ; (C0AF)
L_848A:
	call botones_nuevos		;848a   ; los botones nuevos
	ld a,b			;848d
	and 002h		;848e   ; B?
	jp nz,L_849F		;8490   ; si: sale
	ld bc,(0c0afh)		;8493   ; queda tiempo?
	ld a,b			;8497
	or c			;8498
	jp nz,L_848A		;8499   ; si: espera
	ld a,000h		;849c   ; A = 0
	ret			;849e   ; hecho
L_849F:
	ld a,b			;849f   ; A = los botones
	ret			;84a0   ; hecho

; ----------------------------------------------------------------------
; D pasos (IX: E, D): cada BC cuadros, la paleta siguiente: E = 0, 15 colores enteros (p02:84C9); si
; no, una lista de colores (p02:84EB).
; ----------------------------------------------------------------------
paletas:
	ld e,(ix+000h)		;84a1   ; E: el modo
	inc ix		;84a4
	ld d,(ix+000h)		;84a6   ; D: los pasos
	inc ix		;84a9
L_84AB:
	push bc			;84ab
	push de			;84ac
	call espera		;84ad   ; espera BC cuadros
	pop de			;84b0
	pop bc			;84b1
	push bc			;84b2
	push de			;84b3
	ld a,e			;84b4   ; el modo
	or a			;84b5
	jr nz,L_84BD		;84b6   ; una lista
	call paleta15		;84b8   ; 15 colores
	jr L_84C0		;84bb
L_84BD:
	call paleta_lista		;84bd   ; la lista
L_84C0:
	pop de			;84c0
	pop bc			;84c1
	dec d			;84c2   ; un paso menos
	jp nz,L_84AB		;84c3   ; el siguiente
	ld a,000h		;84c6   ; A = 0
	ret			;84c8   ; hecho

; ----------------------------------------------------------------------
; Los colores 1-15 desde IX (2 bytes cada uno: RB, G), con SETPLT de la SUB-ROM (EXTROM 014Dh).
; ----------------------------------------------------------------------
paleta15:
	ld d,001h		;84c9   ; desde el color 1
	ld c,00fh		;84cb   ; 15 colores
L_84CD:
	ld a,(ix+000h)		;84cd   ; A = RB
	inc ix		;84d0
	ld e,(ix+000h)		;84d2   ; E = G
	inc ix		;84d5
	push de			;84d7
	push bc			;84d8
	push ix		;84d9
	ld ix,0014dh		;84db   ; SETPLT
	call 0015fh		;84df   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way | (EXTROM)
	pop ix		;84e2
	pop bc			;84e4
	pop de			;84e5
	inc d			;84e6   ; el color siguiente
	dec c			;84e7   ; uno menos
	jr nz,L_84CD		;84e8   ; el siguiente
	ret			;84ea   ; hecho

; ----------------------------------------------------------------------
; Una lista de colores: numero, RB, G..., hasta FF.
; ----------------------------------------------------------------------
paleta_lista:
	ld d,(ix+000h)		;84eb   ; el color
	ld a,d			;84ee
	cp 0ffh		;84ef   ; FF: se acabo
	inc ix		;84f1
	jp z,L_850E		;84f3
	ld a,(ix+000h)		;84f6   ; RB
	inc ix		;84f9
	ld e,(ix+000h)		;84fb   ; G
	inc ix		;84fe
	push ix		;8500
	ld ix,0014dh		;8502   ; SETPLT
	call 0015fh		;8506   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way
	pop ix		;8509
	jp paleta_lista		;850b   ; el siguiente
L_850E:
	ret			;850e   ; hecho

; ----------------------------------------------------------------------
; Una animacion de paleta (IX: E, D, BC y HL), por p02:852D.
; ----------------------------------------------------------------------
anima_paleta:
	ld e,(ix+000h)		;850f   ; E, D
	inc ix		;8512
	ld d,(ix+000h)		;8514
	inc ix		;8517
	ld c,(ix+000h)		;8519   ; C, B
	inc ix		;851c
	ld b,(ix+000h)		;851e
	inc ix		;8521
	ld l,(ix+000h)		;8523   ; L, H
	inc ix		;8526
	ld h,(ix+000h)		;8528
	inc ix		;852b
rectangulo:
	push bc			;852d
	push de			;852e
	push hl			;852f
	call arma_bloque		;8530   ; el bloque a C200 (p02:86C6)
	pop hl			;8533
	pop de			;8534
	pop bc			;8535
	push hl			;8536
	push de			;8537
	push bc			;8538
	push ix		;8539
	push iy		;853b
	ld hl,0c200h		;853d   ; desde C200...
	call copia_bloques		;8540   ; ...a la VRAM
	pop iy		;8543
	pop ix		;8545
	pop bc			;8547
	pop de			;8548
	pop hl			;8549
	push bc			;854a
	ex de,hl			;854b
	ld bc,00400h		;854c   ; la VRAM 400h mas alla (8 lineas)
	add hl,bc			;854f
	ex de,hl			;8550
	pop bc			;8551
	dec h			;8552   ; una fila menos
	jp nz,rectangulo		;8553   ; la siguiente
	ret			;8556   ; hecho
copia_bloques:
	ld a,008h		;8557   ; 8 lineas
	ld (0c0b1h),a		;8559
L_855C:
	push bc			;855c
	push de			;855d
	push hl			;855e
	call 0005ch		;855f   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;8562
	pop de			;8563
	ld bc,00080h		;8564   ; 80h bytes por linea
	add hl,bc			;8567
	ex de,hl			;8568
	add hl,bc			;8569
	ex de,hl			;856a
	pop bc			;856b
	ld a,(0c0b1h)		;856c
	dec a			;856f
	ld (0c0b1h),a		;8570   ; una linea menos
	jp nz,L_855C		;8573   ; la siguiente
	ret			;8576   ; hecho
anima:
	ld a,(ix+000h)		;8577   ; la ficha de la animacion: A...
	inc ix		;857a
	ld e,(ix+000h)		;857c   ; ...DE la VRAM...
	inc ix		;857f
	ld d,(ix+000h)		;8581
	inc ix		;8584
	ld c,(ix+000h)		;8586   ; ...BC el tamano...
	inc ix		;8589
	ld b,(ix+000h)		;858b
	inc ix		;858e
	ld l,(ix+000h)		;8590   ; ...HL los cuadros
	inc ix		;8593
	ld h,(ix+000h)		;8595
	inc ix		;8598
L_859A:
	push hl			;859a
	ld hl,0012ch		;859b   ; 300 cuadros (C0AD)
	ld (0c0adh),hl		;859e
	pop hl			;85a1
	ld (0c0b3h),a		;85a2   ; (C0B3)
	push bc			;85a5
	push de			;85a6
	push hl			;85a7
	push ix		;85a8
	call rectangulo		;85aa   ; el primer cuadro
	ld a,(0c0b3h)		;85ad
	and 080h		;85b0   ; el bit 7: repetir
	jp z,L_864A		;85b2   ; no: a esperar
	pop iy		;85b5
	pop hl			;85b7
	pop de			;85b8
	pop bc			;85b9
	push bc			;85ba
	push de			;85bb
	push hl			;85bc
	push iy		;85bd
	push de			;85bf
	push hl			;85c0
	call L_863B		;85c1
	ex de,hl			;85c4
	ld d,010h		;85c5   ; 16 lineas
L_85C7:
	push bc			;85c7
	push hl			;85c8
	push de			;85c9
	ld a,000h		;85ca   ; a 0 (BIGFIL)
	call 0016bh		;85cc   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	pop de			;85cf
	pop hl			;85d0
	ld bc,00080h		;85d1   ; la linea siguiente
	add hl,bc			;85d4
	pop bc			;85d5
	dec d			;85d6   ; una menos
	jr nz,L_85C7		;85d7   ; la siguiente
	pop hl			;85d9
	pop de			;85da
	call L_863B		;85db
	push bc			;85de
	ld c,l			;85df
	ld b,000h		;85e0
	push ix		;85e2
	pop iy		;85e4
	add iy,bc		;85e6
	pop bc			;85e8
L_85E9:
	push iy		;85e9
	push ix		;85eb
	push de			;85ed
	push hl			;85ee
	push de			;85ef
	push hl			;85f0
	push iy		;85f1
	ld bc,00004h		;85f3
	ld hl,00101h		;85f6   ; 1x1
	call rectangulo		;85f9   ; el cuadro
	pop ix		;85fc
	pop de			;85fe
	pop hl			;85ff
	ld bc,00400h		;8600   ; 400h mas alla
	add hl,bc			;8603
	ex de,hl			;8604
	ld bc,00004h		;8605
	ld hl,00101h		;8608
	call rectangulo		;860b   ; el otro
	pop de			;860e
	pop hl			;860f
	pop ix		;8610
	pop iy		;8612
	ld a,(iy+000h)		;8614   ; el byte de la lista
	inc ix		;8617
	inc iy		;8619
	ld bc,00004h		;861b
	add hl,bc			;861e
	ex de,hl			;861f
	dec l			;8620   ; una vuelta menos
	jp z,L_864A		;8621   ; acabadas
	cp 0aah		;8624   ; AAh: espera
	jr nz,L_8630		;8626
	ld a,(iy+000h)		;8628   ; 0: se acabo
	cp 000h		;862b
	jp z,L_864A		;862d
L_8630:
	ld bc,01000h		;8630   ; una espera
L_8633:
	dec bc			;8633
	ld a,b			;8634
	or c			;8635
	jr nz,L_8633		;8636   ; aun
	jp L_85E9		;8638   ; sigue
L_863B:
	push hl			;863b   ; HL = DE + H x 400h
	push bc			;863c
	ld c,h			;863d
	ex de,hl			;863e
	ld de,00400h		;863f   ; 400h por fila
L_8642:
	add hl,de			;8642
	dec c			;8643   ; H veces
	jr nz,L_8642		;8644
	ex de,hl			;8646
	pop bc			;8647
	pop hl			;8648
	ret			;8649   ; hecho
L_864A:
	ld hl,(0c0adh)		;864a   ; C0AD = 0?
	ld a,h			;864d
	or l			;864e
	jp z,L_8689		;864f   ; si: se acabo
	call botones_nuevos		;8652   ; los botones nuevos
	ld a,b			;8655
	and 001h		;8656
	jp nz,L_8689		;8658   ; A: se acabo
	ld a,b			;865b
	and 002h		;865c
	jp nz,L_86AF		;865e   ; B: sale ya
	ld hl,(0c0afh)		;8661   ; queda tiempo?
	ld a,h			;8664
	or l			;8665
	jp nz,L_864A		;8666   ; si
	ld hl,00012h		;8669   ; 18 cuadros
	ld (0c0afh),hl		;866c
	ld ix,090cfh		;866f   ; la paleta de p02:90CF
	ld a,(0c0b4h)		;8673
	inc a			;8676
	ld (0c0b4h),a		;8677   ; C0B4 + 1
	and 001h		;867a
	jp nz,L_8683		;867c   ; pares
	ld ix,090d3h		;867f   ; impares: p02:90D3
L_8683:
	call paleta_lista		;8683   ; la paleta
	jp L_864A		;8686   ; sigue
L_8689:
	pop ix		;8689
	pop hl			;868b
	ld a,(0c0b3h)		;868c
	and 080h		;868f   ; el bit 7?
	jr nz,L_8695		;8691
	dec h			;8693   ; H - 2
	dec h			;8694
L_8695:
	ld c,l			;8695
	ld b,000h		;8696
	add ix,bc		;8698
	add ix,bc		;869a   ; IX + 2 x L
	pop de			;869c
	pop bc			;869d
	ld a,(0c0b3h)		;869e
	and 07fh		;86a1   ; las vueltas
	dec a			;86a3   ; una menos
	jp m,L_86AC		;86a4   ; ninguna: se acabo
	or 080h		;86a7   ; otra con el bit 7
	jp L_859A		;86a9   ; repite
L_86AC:
	ld a,000h		;86ac   ; A = 0
	ret			;86ae   ; hecho
L_86AF:
	pop ix		;86af
	pop hl			;86b1
	pop de			;86b2
	pop bc			;86b3
	ret			;86b4   ; hecho

; ----------------------------------------------------------------------
; Lee el mando (p00:40AA) y deja en B los botones que se acaban de pulsar (los de antes en C0B2).
; ----------------------------------------------------------------------
botones_nuevos:
	push de			;86b5
	call 040aah		;86b6   ; el mando
	ld a,(0c0b2h)		;86b9   ; los de antes
	xor b			;86bc
	and b			;86bd   ; los que no estaban
	ld d,a			;86be   ; D = los nuevos
	ld a,b			;86bf
	ld (0c0b2h),a		;86c0   ; guarda los de ahora
	ld b,d			;86c3   ; B = los nuevos
	pop de			;86c4
	ret			;86c5   ; hecho
arma_bloque:
	ld de,0c200h		;86c6   ; a C200
	ld c,l			;86c9   ; C = las columnas
	ld hl,(0c07bh)		;86ca   ; las losetas (C07B)
L_86CD:
	ld a,(ix+000h)		;86cd   ; el numero de loseta
	inc ix		;86d0
	push hl			;86d2
	push bc			;86d3
L_86D4:
	or a			;86d4   ; cuenta hasta ella...
	jp z,L_86E2		;86d5   ; ...(0: esta)
	push de			;86d8
	ld de,00020h		;86d9   ; 32 bytes por loseta
	add hl,de			;86dc
	pop de			;86dd
	dec a			;86de   ; una menos
	jp L_86D4		;86df
L_86E2:
	push de			;86e2
	ld b,008h		;86e3   ; 8 lineas
L_86E5:
	ld c,004h		;86e5   ; de 4 bytes
L_86E7:
	ld a,(hl)			;86e7   ; copia
	ld (de),a			;86e8
	inc hl			;86e9
	inc de			;86ea
	dec c			;86eb
	jp nz,L_86E7		;86ec   ; los 4
	ex de,hl			;86ef
	push bc			;86f0
	ld bc,0007ch		;86f1   ; la linea siguiente de C200 (+7Ch)
	add hl,bc			;86f4
	ex de,hl			;86f5
	pop bc			;86f6
	dec b			;86f7   ; las 8
	jp nz,L_86E5		;86f8
	pop hl			;86fb
	ld bc,00004h		;86fc   ; la columna siguiente
	add hl,bc			;86ff
	ex de,hl			;8700
	pop bc			;8701
	pop hl			;8702
	dec c			;8703   ; una menos
	jp nz,L_86CD		;8704   ; la siguiente
	ret			;8707   ; hecho
baja_r23:
	push bc			;8708
	push ix		;8709
	pop de			;870b   ; DE = la VRAM
	push iy		;870c
	pop hl			;870e   ; HL = el mapa
	ld a,001h		;870f   ; una fila
	ld (0c003h),a		;8711
	call 047c1h		;8714   ; pinta (p00:47C1)
	ld bc,00020h		;8717   ; la fila siguiente del mapa
	add iy,bc		;871a
	ld bc,00400h		;871c   ; 400h mas alla en la VRAM
	add ix,bc		;871f
	push ix		;8721
	pop bc			;8723
	ld a,b			;8724
	cp 080h		;8725   ; pasada 8000h...
	jp m,L_872E		;8727
	ld ix,00000h		;872a   ; ...vuelve a 0
L_872E:
	pop bc			;872e
	ret			;872f   ; hecho

; ----------------------------------------------------------------------
; El final: la musica 0Dh, la imagen de p02:9869 y sus pasos (p02:875E, 8804, 8950, 8996).
; ----------------------------------------------------------------------
escena_final:
	ld b,00dh		;8730
	call musica		;8732   ; la musica 0Dh
	ld a,000h		;8735
	ld (0c0b2h),a		;8737   ; (C0B2)
	ld c,008h		;873a   ; la pagina 1 a 0 y los sprites alli
	ld b,002h		;873c
	call pagina_sprites		;873e
	call escena_fase		;8741   ; la mujer habla
	call final_sube		;8744   ; el texto sube
	call final_sprites		;8747   ; los sprites
	call final_letras		;874a   ; las letras
	call final_fin		;874d   ; el final
final_espera:
	call botones_nuevos		;8750   ; espera un boton
	ld a,b			;8753
	or a			;8754
	jp z,final_espera		;8755   ; ninguno
	ld a,000h		;8758
	ld (0c0b9h),a		;875a   ; C0B9 = 0
	ret			;875d   ; hecho: el cartucho vuelve a INIT
final_sube:
	ld ix,09869h		;875e   ; la imagen del final (p02:9869)
	call carga_imagen		;8762
	call pinta_imagen		;8765   ; pintada
	ld ix,07c00h		;8768   ; desde la VRAM 7C00h
	ld b,000h		;876c
	ld c,018h		;876e   ; 24 pasos
	ld iy,0cbe0h		;8770   ; el mapa desde CBE0
L_8774:
	call L_87D5		;8774   ; una fila (p02:87D5)
	jp L_8785		;8777
final_espera_r23:
	push bc			;877a
	ld bc,00600h		;877b   ; 600h vueltas
L_877E:
	dec bc			;877e
	ld a,b			;877f
	or c			;8780
	jp nz,L_879A		;8781   ; espera
	pop bc			;8784
L_8785:
	dec b			;8785   ; B - 1: el R23 un paso
	push bc			;8786
	ld c,017h		;8787   ; registro 23
	call 00047h		;8789   ; BIOS WRTVDP - Writes data in the VDP-register
	pop bc			;878c
	ld a,b			;878d
	and 007h		;878e   ; cada 8...
	jp nz,final_espera_r23		;8790   ; ...espera
	dec c			;8793   ; un paso menos
	jp z,L_87D4		;8794   ; acabado
	jp L_8774		;8797
L_879A:
	ld hl,(0c0afh)		;879a   ; C0AF = 0?
	ld a,l			;879d
	or h			;879e
	jp nz,L_877E		;879f   ; no: espera
	push ix		;87a2
	push iy		;87a4
	push bc			;87a6
	ld a,(0c0b1h)		;87a7   ; C0B1 + 1
	inc a			;87aa
	ld (0c0b1h),a		;87ab
	ld bc,00000h		;87ae
	ld hl,0001eh		;87b1   ; 30 cuadros...
	ld ix,098bch		;87b4   ; ...la paleta de p02:98BC
	and 001h		;87b8   ; pares
	jp z,L_87C4		;87ba
	ld hl,0000fh		;87bd   ; impares: 15 cuadros y p02:98C2
	ld ix,098c2h		;87c0
L_87C4:
	push hl			;87c4
	call paletas		;87c5   ; un paso
	pop hl			;87c8
	ld (0c0afh),hl		;87c9   ; (C0AF)
	pop bc			;87cc
	pop iy		;87cd
	pop ix		;87cf
	jp L_877E		;87d1   ; sigue
L_87D4:
	ret			;87d4   ; hecho
L_87D5:
	push bc			;87d5
	push ix		;87d6
	pop de			;87d8   ; DE = la VRAM
	push iy		;87d9
	pop hl			;87db   ; HL = el mapa
	ld a,001h		;87dc   ; una fila
	ld (0c003h),a		;87de
	call 047c1h		;87e1   ; pinta
	ld bc,00020h		;87e4   ; la fila de antes del mapa (- 20h)
	push iy		;87e7
	pop hl			;87e9
	or a			;87ea
	sbc hl,bc		;87eb
	push hl			;87ed
	pop iy		;87ee
	ld bc,00400h		;87f0   ; 400h antes en la VRAM
	push ix		;87f3
	pop hl			;87f5
	or a			;87f6
	sbc hl,bc		;87f7
	jp p,L_87FF		;87f9   ; por debajo de 0...
	ld hl,0041fh		;87fc   ; ...vuelve a 041Fh
L_87FF:
	push hl			;87ff
	pop ix		;8800
	pop bc			;8802
	ret			;8803   ; hecho
final_sprites:
	ld a,03fh		;8804   ; C0B3 = 3Fh
	ld (0c0b3h),a		;8806
	ld ix,0988eh		;8809   ; la lista de p02:988E
	ld c,(ix+000h)		;880d   ; cuantas
	ld a,000h		;8810
	ld (0c0b4h),a		;8812   ; C0B4 = 0
	inc ix		;8815
L_8817:
	push bc			;8817
	call carga_y_mapa		;8818   ; la imagen siguiente (p02:8852)
	push ix		;881b
	ld bc,00008h		;881d   ; 8 vueltas
L_8820:
	push bc			;8820
	call coloca_sprites		;8821   ; los sprites
	pop bc			;8824
	dec bc			;8825
	ld a,b			;8826
	or c			;8827
	jp nz,L_8820		;8828   ; las 8
	ld a,(0c0b3h)		;882b
	ld b,a			;882e
	ld c,002h		;882f   ; R2 = C0B3: la pagina que se ve
	call 00047h		;8831   ; BIOS WRTVDP - Writes data in the VDP-register
	ld a,(0c0b4h)		;8834
	or a			;8837
	call z,L_88A5		;8838   ; la primera vez: limpia
	ld a,(0c0b3h)		;883b
	xor 020h		;883e   ; la otra pagina (xor 20h)
	ld (0c0b3h),a		;8840
	ld a,(0c0b4h)		;8843
	inc a			;8846
	ld (0c0b4h),a		;8847   ; C0B4 + 1
	pop ix		;884a
	pop bc			;884c
	dec c			;884d   ; una menos
	jp nz,L_8817		;884e   ; la siguiente
	ret			;8851   ; hecho
carga_y_mapa:
	call banco_y_palabra		;8852   ; el banco y el mapa...
	ld hl,0c600h		;8855   ; ...a C600
	push ix		;8858
	call 06d00h		;885a   ; descomprime
	pop ix		;885d
	call banco_y_palabra		;885f   ; el banco de las losetas
	ld hl,0a000h		;8862   ; desde A000
	ld (0c07bh),hl		;8865
	ld hl,0c600h		;8868   ; el mapa
	ld c,018h		;886b   ; 24 filas
	ld de,00000h		;886d   ; desde la VRAM 0
L_8870:
	push bc			;8870
	push hl			;8871
	push de			;8872
	push ix		;8873
	ld a,(0c0b3h)		;8875   ; la pagina
	and 020h		;8878   ; la 0 o la 1
	jr z,L_8880		;887a
	ld a,d			;887c
	or 080h		;887d   ; + 8000h
	ld d,a			;887f
L_8880:
	ld a,001h		;8880   ; una fila
	ld (0c003h),a		;8882
	call 047c1h		;8885   ; pinta
	call coloca_sprites		;8888   ; los sprites
	pop ix		;888b
	pop hl			;888d
	ld bc,00400h		;888e   ; 400h mas alla
	add hl,bc			;8891
	ex de,hl			;8892
	pop hl			;8893
	ld bc,00020h		;8894   ; la fila siguiente del mapa
	add hl,bc			;8897
	pop bc			;8898
	dec c			;8899   ; una menos
	jp nz,L_8870		;889a   ; la siguiente
	ld b,000h		;889d
	ld c,017h		;889f   ; R23 = 0
	call 00047h		;88a1   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;88a4   ; hecho
L_88A5:
	ld bc,01600h		;88a5   ; la VRAM 6A00-7FFF a 0
	ld hl,06a00h		;88a8
	ld a,000h		;88ab
	call 0016bh		;88ad   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	call sprites_fuera		;88b0   ; sprites fuera
	call lupin_quieto		;88b3   ; Lupin
	ld c,008h		;88b6   ; sin borrar, R11 = 0
	ld b,000h		;88b8
	call pagina_sprites		;88ba
	ret			;88bd   ; hecho
coloca_sprites:
	ld a,(0c0b4h)		;88be   ; la primera vez no
	or a			;88c1
	ret z			;88c2
	ld de,07600h		;88c3   ; a la tabla de atributos
	ld ix,098a3h		;88c6   ; la lista de p02:98A3
	ld iy,0c0b5h		;88ca   ; en C0B5
	ld a,(0c0b4h)		;88ce   ; la ficha C0B4 - 1...
	dec a			;88d1
	ld c,a			;88d2
	add a,c			;88d3   ; ...x 3
	add a,c			;88d4
	ld c,a			;88d5
	ld b,000h		;88d6
	add ix,bc		;88d8
	ld c,(ix+000h)		;88da   ; X
	ld b,(ix+001h)		;88dd   ; Y
L_88E0:
	ld h,(ix+002h)		;88e0   ; el patron
	ld de,07600h		;88e3   ; a 7600h
	ld a,b			;88e6   ; X - 1
	sub 001h		;88e7
	jp c,L_8925		;88e9   ; se acabo
	ld b,a			;88ec
	ld a,c			;88ed
	sub 001h		;88ee   ; Y - 1
	jp c,L_8925		;88f0   ; se acabo
	ld c,a			;88f3
	call un_sprite		;88f4   ; el sprite de arriba a la izquierda
	inc h			;88f7   ; el patron + 4
	inc h			;88f8
	inc h			;88f9
	inc h			;88fa
	push bc			;88fb
	ld a,080h		;88fc   ; X al otro lado (80h - X + 80h)
	sub b			;88fe
	add a,080h		;88ff
	ld b,a			;8901
	call un_sprite		;8902   ; el de arriba a la derecha
	inc h			;8905
	inc h			;8906
	inc h			;8907
	inc h			;8908
	ld a,060h		;8909   ; Y al otro lado
	sub c			;890b
	add a,060h		;890c
	ld c,a			;890e
	call un_sprite		;890f   ; abajo a la derecha
	inc h			;8912
	inc h			;8913
	inc h			;8914
	inc h			;8915
	ld a,b			;8916
	sub 080h		;8917
	ld l,a			;8919
	ld a,080h		;891a   ; X de vuelta
	sub l			;891c
	ld b,a			;891d
	call un_sprite		;891e   ; abajo a la izquierda
	pop bc			;8921
	jp L_88E0		;8922   ; el siguiente paso
L_8925:
	ret			;8925   ; hecho

; ----------------------------------------------------------------------
; Un sprite en IY (Y = C, X = B, patron H) y sus 4 bytes a la VRAM DE.
; ----------------------------------------------------------------------
un_sprite:
	push iy		;8926
	push ix		;8928
	push bc			;892a
	push hl			;892b
	push de			;892c
	ld (iy+000h),c		;892d   ; Y
	ld (iy+001h),b		;8930   ; X
	ld (iy+002h),h		;8933   ; el patron
	ld (iy+003h),000h		;8936   ; el color 0
	push iy		;893a
	pop hl			;893c
	ld bc,00004h		;893d   ; 4 bytes
	call 0005ch		;8940   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop hl			;8943
	ld bc,00004h		;8944   ; el siguiente sprite
	add hl,bc			;8947
	ex de,hl			;8948
	pop hl			;8949
	pop bc			;894a
	pop ix		;894b
	pop iy		;894d
	ret			;894f   ; hecho
final_letras:
	ld ix,098ach		;8950   ; la lista de p02:98AC
	ld c,(ix+000h)		;8954   ; cuantas
	inc ix		;8957
L_8959:
	push bc			;8959
	ld l,(ix+000h)		;895a   ; la espera
	inc ix		;895d
	ld h,(ix+000h)		;895f
	inc ix		;8962
	ld (0c0afh),hl		;8964   ; (C0AF)
L_8967:
	ld hl,(0c0afh)		;8967   ; espera
	ld a,l			;896a
	or h			;896b
	jr nz,L_8967		;896c   ; aun
	call sprites_fuera		;896e   ; sprites fuera
	ld de,07600h		;8971   ; a 7600h
	ld iy,0c0b5h		;8974
	ld b,078h		;8978   ; X = 78h
	ld c,058h		;897a   ; Y = 58h
	ld a,(ix+000h)		;897c   ; el desplazamiento...
	ld e,a			;897f
	ld d,000h		;8980
	ld hl,07600h		;8982
	add hl,de			;8985
	ex de,hl			;8986   ; ...de la VRAM
	ld h,(ix+000h)		;8987   ; el patron
	inc ix		;898a
	call un_sprite		;898c   ; el sprite
	pop bc			;898f
	dec c			;8990   ; una menos
	jp nz,L_8959		;8991   ; la siguiente
	ret			;8994   ; hecho

; ----------------------------------------------------------------------
; DATOS resto_8995: Un `ret` detras del de p02:8994; sin referencia: ningun
;   operando del codigo apunta aqui y el trazado no tiene puntos ciegos, asi
;   que ningun camino llega
;   0x8995..0x8996  (1 bytes)
DATA_resto_8995:
	defb 0c9h	; 8995

; ======================================================================
; CODIGO 0x8996..0x89fa  (100 bytes)
; ======================================================================


final_fin:
	call sprites_fuera		;8996   ; sprites fuera
	ld a,000h		;8999
	ld (0c0b4h),a		;899b   ; C0B4 = 0
	ld hl,0003ch		;899e   ; 60 cuadros
	ld (0c0afh),hl		;89a1
L_89A4:
	ld hl,(0c0afh)		;89a4   ; espera
	ld a,l			;89a7
	or h			;89a8
	jr nz,L_89A4		;89a9
	ld a,03fh		;89ab   ; R2 = 3Fh: la pagina 1
	ld (0c0b3h),a		;89ad
	ld ix,0989fh		;89b0   ; la imagen de p02:989F
	call carga_y_mapa		;89b4
	ld a,(0c0b3h)		;89b7
	ld b,a			;89ba
	ld c,002h		;89bb   ; registro 2
	call 00047h		;89bd   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;89c0   ; hecho

; ----------------------------------------------------------------------
; Los atributos de los sprites (7600h, 128 bytes) a E0: fuera.
; ----------------------------------------------------------------------
sprites_fuera:
	ld hl,07600h		;89c1
	ld bc,00080h		;89c4   ; 128 bytes
	ld a,0e0h		;89c7   ; Y = E0
	call 0016bh		;89c9   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ret			;89cc   ; hecho
lupin_quieto:
	ld a,028h		;89cd   ; el tipo 28h
	ld (0c038h),a		;89cf
	xor a			;89d2
	ld (0c039h),a		;89d3   ; C039 = C04D = C055 = 0
	ld (0c04dh),a		;89d6
	ld (0c055h),a		;89d9
	call 06d6eh		;89dc   ; sus patrones
	ret			;89df   ; hecho

; ----------------------------------------------------------------------
; B <> 0: la pagina 1 de la VRAM (8000-FFFF) a 0 y R11 = 1 (las tablas de sprites alli); B = 0: R11 = 0.
; ----------------------------------------------------------------------
pagina_sprites:
	ld a,b			;89e0
	ld b,000h		;89e1
	or a			;89e3
	jp z,L_89F4		;89e4   ; sin borrar
	ld hl,08000h		;89e7   ; la pagina 1...
	ld bc,08000h		;89ea   ; ...32 KB a 0
	ld a,000h		;89ed
	call 0016bh		;89ef   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld b,001h		;89f2   ; R11 = 1
L_89F4:
	ld c,00bh		;89f4   ; registro 11
	call 00047h		;89f6   ; BIOS WRTVDP - Writes data in the VDP-register
	ret			;89f9   ; hecho

; ----------------------------------------------------------------------
; DATOS prueba_vdp_sin_uso: SCREEN 5, la pagina 0 a 00 y la 1 a 55h y un bucle
;   que cambia de pagina (R2 xor 20h) con una espera: una prueba de las dos
;   paginas; sin referencia: ningun operando del codigo apunta aqui y el
;   trazado no tiene puntos ciegos, asi que ningun camino llega
;   0x89fa..0x8a34  (58 bytes)
DATA_prueba_vdp_sin_uso:
	defb 03eh,005h,0cdh,05fh,000h,021h,000h,000h,001h,000h,080h,03eh,000h,0cdh,06bh,001h	; 89fa  >.._.!.....>..k.
	defb 021h,000h,080h,001h,000h,080h,03eh,055h,0cdh,06bh,001h,0cdh,045h,000h,03eh,03fh	; 8a0a  !.....>U.k..E.>?
	defb 0f5h,0cdh,02dh,08ah,001h,000h,000h,00bh,078h,0b1h,0c2h,021h,08ah,0f1h,0eeh,020h	; 8a1a  ..-.....x..!...
	defb 0c3h,01ah,08ah,047h,00eh,002h,0cdh,047h,000h,0c9h	; 8a2a  ...G...G..

; ======================================================================
; CODIGO 0x8a34..0x8c81  (589 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El chicle 3: rebota por las paredes probando las direcciones C0BB y C0BC (p00:5C25 y p01:6F60);
; acarreo si se sale.
; ----------------------------------------------------------------------
rebota:
	ld a,(0c0bbh)		;8a34   ; C0BB: la direccion
	or a			;8a37
	ret z			;8a38   ; 0: nada
	push iy		;8a39
	push ix		;8a3b
	push hl			;8a3d
	push de			;8a3e
	push bc			;8a3f
L_8A40:
	ld a,(0c0bch)		;8a40   ; la otra direccion
	ld b,a			;8a43
	ld a,(0c0bbh)		;8a44
	cp b			;8a47   ; las dos iguales
	jp z,L_8AA6		;8a48
	ld a,(0c0bbh)		;8a4b
	call L_8ADA		;8a4e   ; prueba la primera
	jp c,L_8A99		;8a51   ; fuera
	jr z,L_8A84		;8a54   ; choca: prueba la otra
	ld (iy+000h),c		;8a56   ; libre: Y...
	ld (iy+001h),b		;8a59   ; ...X
	call 05bbah		;8a5c   ; fuera de la pantalla?
	jp c,L_8A99		;8a5f
	ld a,(0c0bch)		;8a62   ; la otra
	call L_8ADA		;8a65
	jp c,L_8A99		;8a68   ; fuera
	jp z,L_8A80		;8a6b   ; choca
	ld a,(0c0bbh)		;8a6e
	ld b,a			;8a71
	ld a,(0c0bch)		;8a72   ; cambia las dos...
	ld (0c0bbh),a		;8a75
	ld a,b			;8a78
	add a,004h		;8a79   ; ...y gira 180 grados
	and 007h		;8a7b
	ld (0c0bch),a		;8a7d
L_8A80:
	or a			;8a80
	jp L_8A9E		;8a81   ; sin acarreo
L_8A84:
	ld a,(0c0bch)		;8a84
	ld b,a			;8a87
	ld a,(0c0bbh)		;8a88   ; cambia las dos
	ld (0c0bch),a		;8a8b
	ld a,b			;8a8e
	add a,004h		;8a8f   ; y gira la otra
	and 007h		;8a91
	ld (0c0bbh),a		;8a93
	jp L_8A80		;8a96
L_8A99:
	ld a,000h		;8a99   ; C0BB = 0: se acabo
	ld (0c0bbh),a		;8a9b
L_8A9E:
	pop bc			;8a9e
	pop de			;8a9f
	pop hl			;8aa0
	pop ix		;8aa1
	pop iy		;8aa3
	ret			;8aa5   ; hecho
L_8AA6:
	ld b,003h		;8aa6   ; 3 o 7 segun el lado
	ld a,(0c0bbh)		;8aa8
	cp 005h		;8aab
	jp c,L_8AB2		;8aad
	ld b,007h		;8ab0
L_8AB2:
	ld a,b			;8ab2
	ld (0c0bbh),a		;8ab3   ; las dos
	ld (0c0bch),a		;8ab6
	ld a,005h		;8ab9   ; 5: abajo
	call L_8ADA		;8abb
	jp c,L_8A99		;8abe   ; fuera
	jr z,L_8AD2		;8ac1   ; choca: abajo
	ld (iy+000h),c		;8ac3   ; libre
	ld (iy+001h),b		;8ac6
	call 05bbah		;8ac9   ; fuera de la pantalla?
	jp c,L_8A99		;8acc
	jp L_8A80		;8acf   ; sin acarreo
L_8AD2:
	ld a,005h		;8ad2   ; la otra, abajo
	ld (0c0bch),a		;8ad4
	jp L_8A40		;8ad7   ; otra vez
L_8ADA:
	ld hl,05c01h		;8ada   ; 4 puntos
L_8ADD:
	call 05c25h		;8add   ; la posicion
	ld a,0f0h		;8ae0
	cp b			;8ae2
	ret c			;8ae3   ; fuera: acarreo
	ld a,0b0h		;8ae4
	cp c			;8ae6
	ret c			;8ae7   ; fuera: acarreo
	push bc			;8ae8
	call 06f60h		;8ae9   ; choca? (Z)
	pop bc			;8aec
	scf			;8aed   ; sin acarreo
	ccf			;8aee
	ret			;8aef

; ----------------------------------------------------------------------
; GAME OVER: la musica 0Ch, Lupin cayendo (p02:8BB5, 8BC8) y el letrero (p02:91D2), 180 cuadros.
; ----------------------------------------------------------------------
game_over:
	ld b,00ch		;8af0
	call musica		;8af2   ; la musica 0Ch
	call 042a8h		;8af5   ; sprites fuera
	call 06f4fh		;8af8   ; a la VRAM
	ld b,004h		;8afb   ; el cuadro 4
	call lupin_cuadro		;8afd
	ld b,000h		;8b00   ; su sprite de arriba
	call lupin_cae		;8b02
	ld b,010h		;8b05   ; y el de abajo (+16)
	call lupin_cae		;8b07
	dec hl			;8b0a
	dec hl			;8b0b
	ld a,014h		;8b0c   ; el patron 14h
	call escribe_vram		;8b0e
	call 06d6eh		;8b11   ; sus patrones
	ld hl,0000ah		;8b14   ; 10 cuadros
	ld (0c0afh),hl		;8b17
L_8B1A:
	ld hl,(0c0afh)		;8b1a   ; espera
	ld a,l			;8b1d
	or h			;8b1e
	jr nz,L_8B1A		;8b1f
	ld b,005h		;8b21   ; el cuadro 5
	call lupin_cuadro		;8b23
	ld b,010h		;8b26
	call lupin_cae		;8b28
	ld b,0e8h		;8b2b   ; el sprite E8h: fuera
	call lupin_cae		;8b2d
	call 06d6eh		;8b30   ; sus patrones
	ld a,002h		;8b33
	ld (0c038h),a		;8b35   ; el tipo 2
	ld iy,0c100h		;8b38   ; los sprites de Lupin
	ld a,0e0h		;8b3c   ; los de abajo fuera
	ld (iy+00ch),a		;8b3e
	ld (iy+010h),a		;8b41
	ld (iy+014h),a		;8b44
game_over_cae:
	ld hl,05befh		;8b47   ; 4 puntos hacia abajo (direccion 5)
	ld a,005h		;8b4a
	call L_8ADD		;8b4c
	jp c,L_8B67		;8b4f   ; fuera: se acabo
	jp z,L_8B67		;8b52   ; choca: se acabo
	ld (iy+000h),c		;8b55   ; la Y nueva a sus tres sprites
	ld (iy+004h),c		;8b58
	ld (iy+008h),c		;8b5b
	push iy		;8b5e
	call 06f4fh		;8b60   ; a la VRAM
	pop iy		;8b63
	jr game_over_cae		;8b65   ; sigue
L_8B67:
	ld hl,0003ch		;8b67   ; 60 cuadros
	ld (0c0afh),hl		;8b6a
L_8B6D:
	ld hl,(0c0afh)		;8b6d   ; espera
	ld a,l			;8b70
	or h			;8b71
	jr nz,L_8B6D		;8b72
	call apaga		;8b74   ; pantalla apagada
	call sprites_fuera		;8b77   ; sprites fuera
	ld hl,00000h		;8b7a   ; la VRAM 0000-63FF a 0
	ld bc,06400h		;8b7d
	ld a,000h		;8b80
	call 0016bh		;8b82   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld a,00ch		;8b85
	call 04079h		;8b87   ; el banco 12
	ld hl,0a000h		;8b8a
	ld (0c07bh),hl		;8b8d   ; sus losetas
	ld ix,091d2h		;8b90   ; la paleta y el letrero de p02:91D2
	call anima_paleta		;8b94
	call enciende		;8b97   ; pantalla encendida
	ld hl,000b4h		;8b9a   ; 180 cuadros
	ld (0c0afh),hl		;8b9d
L_8BA0:
	ld hl,(0c0afh)		;8ba0   ; espera
	ld a,l			;8ba3
	or h			;8ba4
	jr nz,L_8BA0		;8ba5
	ld a,003h		;8ba7
	call 04079h		;8ba9   ; el banco 3
	call 0a003h		;8bac   ; calla
	ld a,010h		;8baf   ; C0B9 = 10h: GAME OVER
	ld (0c0b9h),a		;8bb1
	ret			;8bb4   ; hecho
lupin_cuadro:
	ld a,000h		;8bb5   ; C038 = C039 = C055 = 0
	ld (0c038h),a		;8bb7
	ld (0c039h),a		;8bba
	ld (0c055h),a		;8bbd
	ld a,b			;8bc0
	ld (0c04dh),a		;8bc1   ; C04D = B
	ld hl,07600h		;8bc4   ; HL = 7600h
	ret			;8bc7   ; hecho
lupin_cae:
	ld c,003h		;8bc8   ; 3 sprites
	ld a,b			;8bca
	cp 0e8h		;8bcb   ; E8h: Y fija
	jp z,L_8BD5		;8bcd
	ld a,(0c100h)		;8bd0   ; Y de Lupin + B
	add a,b			;8bd3
	ld b,a			;8bd4
L_8BD5:
	ld a,b			;8bd5
	push bc			;8bd6
	call escribe_vram		;8bd7   ; la Y
	inc hl			;8bda
	ld a,(0c101h)		;8bdb   ; X de Lupin
	call escribe_vram		;8bde   ; la X
	inc hl			;8be1   ; el siguiente sprite
	inc hl			;8be2
	inc hl			;8be3
	pop bc			;8be4
	dec c			;8be5   ; uno menos
	jp nz,L_8BD5		;8be6   ; el siguiente
	ret			;8be9   ; hecho

; ----------------------------------------------------------------------
; Escribe A en la VRAM HL con la SUB-ROM (EXTROM 0109h).
; ----------------------------------------------------------------------
escribe_vram:
	push hl			;8bea
	ld ix,00109h		;8beb   ; WRTVRM de la SUB-ROM
	call 0015fh		;8bef   ; BIOS EXTROM - Calls a routine in SUB-ROM. Most common way
	pop hl			;8bf2
	ret			;8bf3   ; hecho

; ----------------------------------------------------------------------
; Fase 7, habitaciones 3-8: prepara lo que cambia (p02:8C81: cuantos, la VRAM, la RAM).
; ----------------------------------------------------------------------
fase7_prepara:
	ld ix,08c81h		;8bf4   ; p02:8C81
	ld a,(ix+000h)		;8bf8   ; cuantos tramos
	ld (0c0b1h),a		;8bfb
	ld l,(ix+001h)		;8bfe   ; la VRAM del primero
	ld h,(ix+002h)		;8c01
	ld (0c0b2h),hl		;8c04
	ld l,(ix+003h)		;8c07   ; la loseta del mapa
	ld h,(ix+004h)		;8c0a
	ld (0c0b4h),hl		;8c0d
	ld a,010h		;8c10   ; C0B6 = 10h
	ld (0c0b6h),a		;8c12
	ld hl,0003ch		;8c15   ; 60 cuadros
	ld (0c0afh),hl		;8c18
	ret			;8c1b   ; hecho

; ----------------------------------------------------------------------
; El suelo que se deshace: a los 60 cuadros de entrar (C0AF, de p02:8BF4) y luego cada 5, borra un tramo
; de 8 lineas de la VRAM (p02:8C6D) y su loseta del mapa de choques, hasta C0B1 tramos.
; ----------------------------------------------------------------------
fase7_cambia:
	ld hl,(0c0afh)		;8c1c   ; C0AF = 0?
	ld a,l			;8c1f
	or h			;8c20
	ret nz			;8c21   ; no: nada
	ld a,(0c0b1h)		;8c22   ; quedan tramos?
	or a			;8c25
	ret z			;8c26   ; no
	ld c,008h		;8c27   ; 8 bytes
	cp 020h		;8c29
	jr nz,L_8C2F		;8c2b   ; el primero, 16
	ld c,010h		;8c2d
L_8C2F:
	ld hl,(0c0b2h)		;8c2f
	call borra_tramo		;8c32   ; borra
	ld a,(0c0b1h)		;8c35   ; uno menos
	dec a			;8c38
	ld (0c0b1h),a		;8c39
	jr z,L_8C4A		;8c3c   ; el ultimo
	ld hl,(0c0b2h)		;8c3e
	ld bc,00404h		;8c41   ; el de al lado
	add hl,bc			;8c44
	ld c,008h		;8c45
	call borra_tramo		;8c47   ; borra
L_8C4A:
	ld hl,(0c0b2h)		;8c4a
	ld bc,00004h		;8c4d   ; el siguiente (4 bytes mas alla)
	add hl,bc			;8c50
	ld (0c0b2h),hl		;8c51
	ld hl,(0c0b4h)		;8c54   ; la loseta del mapa de choques...
	ld a,000h		;8c57
	ld (hl),a			;8c59   ; ...a 0
	ld bc,00020h		;8c5a
	add hl,bc			;8c5d
	ld (hl),a			;8c5e   ; y la de abajo
	ld hl,(0c0b4h)		;8c5f
	inc hl			;8c62   ; la siguiente
	ld (0c0b4h),hl		;8c63
	ld hl,00005h		;8c66   ; 5 cuadros
	ld (0c0afh),hl		;8c69
	ret			;8c6c   ; hecho
borra_tramo:
	push bc			;8c6d
	ld bc,00004h		;8c6e   ; 4 bytes
	ld a,000h		;8c71   ; a 0
	push hl			;8c73
	call 0016bh		;8c74   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | (BIGFIL)
	pop hl			;8c77
	ld bc,00080h		;8c78   ; la linea siguiente
	add hl,bc			;8c7b
	pop bc			;8c7c
	dec c			;8c7d   ; una menos
	jr nz,borra_tramo		;8c7e   ; la siguiente
	ret			;8c80   ; hecho

; ----------------------------------------------------------------------
; DATOS fase7_tramos: Lo que borra la fase 7 (p02:8BF4): cuantos, la VRAM y la
;   loseta del mapa
;   0x8c81..0x8c87  (6 bytes)
DATA_fase7_tramos:
	defb 020h,000h,04ch,060h,0c8h,010h	; 8c81

; ======================================================================
; CODIGO 0x8c87..0x8dc3  (316 bytes)
; ======================================================================


laberinto_prepara:
	ld a,001h		;8c87
	ld (0c0b1h),a		;8c89   ; C0B1 = 1: elegir
	ld a,000h		;8c8c
	ld (0c0b2h),a		;8c8e   ; C0B2 = 0
	ret			;8c91   ; hecho

; ----------------------------------------------------------------------
; El laberinto de la fase 7 (C0B1: 1 elige, 2 pinta, 3 abre): pinta tramos de la VRAM (p02:8DC3,
; 8DD2 / 8DEE segun la habitacion) y los pone en el mapa de choques.
; ----------------------------------------------------------------------
laberinto:
	ld a,(0c0b1h)		;8c92   ; la fase
	or a			;8c95
	ret z			;8c96   ; 0: nada
	cp 001h		;8c97
	jp z,L_8CA7		;8c99   ; 1: elegir
	cp 002h		;8c9c
	jp z,L_8D1D		;8c9e   ; 2: pintar
	cp 003h		;8ca1
	jp z,L_8D62		;8ca3   ; 3: abrir
	ret			;8ca6   ; hecho
L_8CA7:
	ld a,(0c0b2h)		;8ca7   ; C0B2: cual
	ld c,a			;8caa
	ld b,000h		;8cab
	ld ix,08dc3h		;8cad   ; en p02:8DC3
	add ix,bc		;8cb1
	ld a,(ix+000h)		;8cb3
	cp 0ffh		;8cb6   ; FF: vuelta al principio
	jr nz,L_8CC1		;8cb8
	ld a,000h		;8cba
	ld (0c0b2h),a		;8cbc
	jr L_8CA7		;8cbf
L_8CC1:
	ld c,a			;8cc1   ; el tramo
	ld b,000h		;8cc2
	ld a,(0c034h)		;8cc4   ; la habitacion
	ld ix,08dd2h		;8cc7   ; pares: p02:8DD2
	and 001h		;8ccb
	jr z,L_8CD3		;8ccd
	ld ix,08deeh		;8ccf   ; impares: p02:8DEE
L_8CD3:
	add ix,bc		;8cd3
	ld (0c0b3h),ix		;8cd5   ; (C0B3)
	ld l,(ix+000h)		;8cd9   ; la VRAM
	ld h,(ix+001h)		;8cdc
	ld bc,00400h		;8cdf
	add hl,bc			;8ce2
	ld c,008h		;8ce3   ; 8 lineas
L_8CE5:
	push bc			;8ce5
	push hl			;8ce6
	ld a,0bbh		;8ce7   ; el color BBh
	ld bc,00010h		;8ce9   ; 16 bytes
	call 0016bh		;8cec   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	pop hl			;8cef
	ld bc,00080h		;8cf0   ; la linea siguiente
	add hl,bc			;8cf3
	pop bc			;8cf4
	dec c			;8cf5   ; una menos
	jr nz,L_8CE5		;8cf6   ; la siguiente
	ld l,(ix+002h)		;8cf8   ; la loseta del mapa
	ld h,(ix+003h)		;8cfb
	push hl			;8cfe
	pop iy		;8cff
	ld a,000h		;8d01   ; a 0 (4 losetas)
	ld (iy+020h),a		;8d03
	ld (iy+021h),a		;8d06
	ld (iy+022h),a		;8d09
	ld (iy+023h),a		;8d0c
	ld hl,00000h		;8d0f   ; C0AF = 0
	ld (0c0afh),hl		;8d12
L_8D15:
	ld a,(0c0b1h)		;8d15   ; C0B1 + 1
	inc a			;8d18
	ld (0c0b1h),a		;8d19
	ret			;8d1c   ; hecho
L_8D1D:
	ld hl,(0c0afh)		;8d1d   ; C0AF = 0?
	ld a,l			;8d20
	or h			;8d21
	ret nz			;8d22   ; no
	ld ix,(0c0b3h)		;8d23   ; el tramo
	ld l,(ix+000h)		;8d27
	ld h,(ix+001h)		;8d2a
	ld c,008h		;8d2d   ; 8 lineas
L_8D2F:
	push bc			;8d2f
	push hl			;8d30
	ld a,0bbh		;8d31   ; BBh
	ld bc,00010h		;8d33   ; 16 bytes
	call 0016bh		;8d36   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	pop hl			;8d39
	ld bc,00080h		;8d3a   ; la siguiente linea
	add hl,bc			;8d3d
	pop bc			;8d3e
	dec c			;8d3f   ; una menos
	jr nz,L_8D2F		;8d40   ; la siguiente
	ld l,(ix+002h)		;8d42   ; la loseta
	ld h,(ix+003h)		;8d45
	push hl			;8d48
	pop iy		;8d49
	ld a,000h		;8d4b   ; a 0
	ld (iy+000h),a		;8d4d
	ld (iy+001h),a		;8d50
	ld (iy+002h),a		;8d53
	ld (iy+003h),a		;8d56
	ld hl,00014h		;8d59   ; 20 cuadros
	ld (0c0afh),hl		;8d5c
	jp L_8D15		;8d5f   ; C0B1 + 1
L_8D62:
	ld hl,(0c0afh)		;8d62   ; C0AF = 0?
	ld a,l			;8d65
	or h			;8d66
	ret nz			;8d67   ; no
	ld a,007h		;8d68   ; el banco 7
	call 04079h		;8d6a
	ld ix,0a000h		;8d6d   ; su palabra A012...
	ld l,(ix+012h)		;8d71
	ld h,(ix+013h)		;8d74
	ld (0c07bh),hl		;8d77   ; ...el juego de losetas
	ld ix,(0c0b3h)		;8d7a   ; la VRAM
	ld e,(ix+000h)		;8d7e
	ld d,(ix+001h)		;8d81
	ld bc,00010h		;8d84   ; 2 x 4 losetas
	ld hl,00204h		;8d87
	ld ix,08e0ah		;8d8a   ; de p02:8E0A
	call rectangulo		;8d8e   ; las pinta
	ld ix,(0c0b3h)		;8d91   ; el mapa de choques
	ld l,(ix+002h)		;8d95
	ld h,(ix+003h)		;8d98
	ld ix,08e0ah		;8d9b   ; las losetas de p02:8E0A
	ld c,008h		;8d9f   ; 8
L_8DA1:
	ld a,(ix+000h)		;8da1
	ld (hl),a			;8da4   ; al mapa
	inc hl			;8da5
	inc ix		;8da6
	dec c			;8da8   ; una menos
	jr z,L_8DB6		;8da9
	ld a,c			;8dab   ; cada 4...
	and 003h		;8dac
	jr nz,L_8DA1		;8dae
	ld de,0001ch		;8db0   ; ...la fila siguiente
	add hl,de			;8db3
	jr L_8DA1		;8db4
L_8DB6:
	ld a,(0c0b2h)		;8db6   ; C0B2 + 1
	inc a			;8db9
	ld (0c0b2h),a		;8dba
	ld a,001h		;8dbd   ; C0B1 = 1
	ld (0c0b1h),a		;8dbf
	ret			;8dc2   ; hecho

; ----------------------------------------------------------------------
; DATOS laberinto_orden: El orden de los tramos del laberinto (p02:8CAD),
;   hasta FF
;   0x8dc3..0x8dd2  (15 bytes)
DATA_laberinto_orden:
	defb 004h,008h,018h,010h,014h,008h,00ch,000h,018h,010h,00ch,004h,000h,014h,0ffh	; 8dc3  ...............

; ----------------------------------------------------------------------
; DATOS laberinto_pares: Los tramos de las habitaciones pares: VRAM y loseta
;   (p02:8CC7)
;   0x8dd2..0x8dee  (28 bytes)
DATA_laberinto_pares:
	defb 014h,04ch,065h,0c8h,020h,044h,028h,0c8h,02ch,03ch,0ebh,0c7h,038h,034h,0aeh,0c7h	; 8dd2  .Le. D(.,<..84..
	defb 044h,02ch,071h,0c7h,050h,024h,034h,0c7h,05ch,01ch,0f7h,0c6h	; 8de2  D,q.P$4.\...

; ----------------------------------------------------------------------
; DATOS laberinto_impares: Los de las impares (p02:8CCF)
;   0x8dee..0x8e0a  (28 bytes)
DATA_laberinto_impares:
	defb 05ch,04ch,077h,0c8h,050h,044h,034h,0c8h,044h,03ch,0f1h,0c7h,038h,034h,0aeh,0c7h	; 8dee  \Lw.PD4.D<..84..
	defb 02ch,02ch,06bh,0c7h,020h,024h,028h,0c7h,014h,01ch,0e5h,0c6h	; 8dfe  ,,k. $(.....

; ----------------------------------------------------------------------
; DATOS laberinto_losetas: Las 8 losetas que pinta p02:8D8A
;   0x8e0a..0x8e12  (8 bytes)
DATA_laberinto_losetas:
	defb 003h,001h,003h,001h,007h,006h,007h,006h	; 8e0a  ........

; ======================================================================
; CODIGO 0x8e12..0x8e5d  (75 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La pausa: espera F1 y, mientras, mira la clave de p02:8E5D (fila y mascara de cada tecla: S, E, T,
; D, M, O, D, E); CTRL vuelve al principio de la clave. Tecleada entera, C0DD xor 2: las vidas
; infinitas (p00:4493).
; ----------------------------------------------------------------------
pausa:
	push iy		;8e12   ; guarda los registros
	push ix		;8e14
	push hl			;8e16
	push de			;8e17
	push bc			;8e18
L_8E19:
	ld iy,08e5dh		;8e19   ; el principio de la clave
pausa_bucle:
	ld a,006h		;8e1d   ; la fila 6
	call 00141h		;8e1f   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	ld b,a			;8e22   ; B = la fila 6
	and 020h		;8e23   ; F1: se acabo la pausa
	jp z,pausa_fin		;8e25
	ld a,b			;8e28
	and 002h		;8e29   ; CTRL: la clave desde el principio
	jp z,L_8E19		;8e2b
	ld a,(iy+000h)		;8e2e   ; la tecla que toca: su fila...
	cp 0ffh		;8e31   ; FF: la clave ya esta
	jr z,pausa_bucle		;8e33   ; (FF: ya tecleada: espera F1)
	call 00141h		;8e35   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	ld b,(iy+001h)		;8e38   ; ...y su mascara
	and b			;8e3b   ; pulsada?
	jr nz,pausa_bucle		;8e3c   ; no esta pulsada
	inc iy		;8e3e   ; la siguiente
	inc iy		;8e40   ; la siguiente
	ld a,(iy+000h)		;8e42   ; la fila...
	inc a			;8e45   ; FF: era la ultima...
	jr nz,pausa_bucle		;8e46   ; ...FF?
	ld b,(iy+001h)		;8e48   ; ...C0DD xor el byte de detras del FF (2)
	ld a,(0c0ddh)		;8e4b
	xor b			;8e4e   ; xor
	ld (0c0ddh),a		;8e4f
	jp pausa_bucle		;8e52   ; espera F1
pausa_fin:
	pop bc			;8e55
	pop de			;8e56
	pop hl			;8e57
	pop ix		;8e58
	pop iy		;8e5a
	ret			;8e5c   ; hecho

; ----------------------------------------------------------------------
; DATOS clave: La clave de la pausa (p02:8E19): fila y mascara de S, E, T, D,
;   M, O, D, E; FF y el bit que cambia en C0DD (2)
;   0x8e5d..0x8e6f  (18 bytes)
DATA_clave:
	defb 005h,001h,003h,004h,005h,002h,003h,002h,004h,004h,004h,010h,003h,002h,003h,004h	; 8e5d  ................
	defb 0ffh,002h	; 8e6d

; ======================================================================
; CODIGO 0x8e6f..0x8e96  (39 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La musica B (banco 3, A006) despues de callar y esperar 2 cuadros.
; ----------------------------------------------------------------------
musica:
	push bc			;8e6f
	ld a,003h		;8e70   ; el banco 3
	call 04079h		;8e72
	call 0a003h		;8e75   ; calla
	ld hl,00002h		;8e78   ; 2 cuadros
	ld (0c0afh),hl		;8e7b
L_8E7E:
	ld hl,(0c0afh)		;8e7e   ; espera
	ld a,l			;8e81
	or h			;8e82
	jr nz,L_8E7E		;8e83
	pop bc			;8e85
	ld a,b			;8e86   ; la musica B
	call 0a006h		;8e87   ; (A006)
	ret			;8e8a   ; hecho
parpadeo_titulo:
	ld ix,08f05h		;8e8b   ; la paleta de p02:8F05...
	ld bc,00003h		;8e8f   ; ...3 pasos
	call paletas		;8e92
	ret			;8e95   ; hecho

; ----------------------------------------------------------------------
; DATOS imagen_logotipo: El logotipo de Toho (p02:82CF): 15 colores, el mapa
;   (banco 10) y las losetas (banco 12), la VRAM y el R23
;   0x8e96..0x8ebb  (37 bytes)
DATA_imagen_logotipo:
	defb 000h,000h,070h,000h,050h,006h,001h,001h,002h,002h,014h,002h,014h,003h,025h,004h	; 8e96  ..p.P.........%.
	defb 001h,002h,011h,003h,012h,004h,070h,001h,060h,003h,071h,005h,077h,007h,00ah,000h	; 8ea6  ......p.`.q.w...
	defb 00ch,000h,000h,000h,000h	; 8eb6

; ----------------------------------------------------------------------
; DATOS imagen_mujer: La mujer de Babilonia (p02:8301): lo mismo
;   0x8ebb..0x8ee0  (37 bytes)
DATA_imagen_mujer:
	defb 000h,000h,003h,004h,004h,006h,015h,001h,027h,003h,037h,007h,001h,001h,035h,000h	; 8ebb  ........'.7...5.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,00ah,002h	; 8ecb  ................
	defb 00ch,000h,000h,000h,000h	; 8edb

; ----------------------------------------------------------------------
; DATOS imagen_titulo: El titulo (p02:8235): lo mismo, con las losetas del
;   banco 11
;   0x8ee0..0x8f05  (37 bytes)
DATA_imagen_titulo:
	defb 000h,000h,070h,000h,050h,006h,001h,001h,002h,002h,014h,002h,014h,003h,025h,004h	; 8ee0  ..p.P.........%.
	defb 001h,002h,011h,003h,012h,004h,070h,001h,060h,003h,071h,005h,077h,007h,00ah,004h	; 8ef0  ......p.`.q.w...
	defb 00bh,000h,000h,020h,040h	; 8f00

; ----------------------------------------------------------------------
; DATOS paleta_parpadeo: Los pasos de paleta del logotipo y del menu
;   (p02:82E3, p02:82B7)
;   0x8f05..0x8f9d  (152 bytes)
DATA_paleta_parpadeo:
	defb 000h,005h,000h,000h,070h,000h,050h,006h,001h,001h,002h,002h,014h,002h,014h,003h	; 8f05  ....p.P.........
	defb 025h,004h,001h,002h,011h,003h,012h,004h,070h,001h,060h,003h,071h,005h,077h,007h	; 8f15  %.......p.`.q.w.
	defb 000h,000h,040h,000h,030h,004h,001h,001h,002h,001h,003h,001h,003h,002h,013h,003h	; 8f25  ..@.0...........
	defb 001h,001h,010h,002h,011h,002h,040h,001h,050h,001h,041h,003h,055h,005h,000h,000h	; 8f35  ......@.P.A.U...
	defb 020h,000h,020h,002h,001h,000h,001h,001h,002h,001h,002h,002h,012h,002h,001h,000h	; 8f45   . .............
	defb 010h,001h,010h,001h,020h,000h,020h,001h,020h,001h,022h,002h,000h,000h,010h,000h	; 8f55  .... . . .".....
	defb 010h,001h,000h,000h,000h,001h,001h,000h,001h,001h,001h,000h,000h,000h,000h,001h	; 8f65  ................
	defb 000h,001h,010h,000h,010h,001h,010h,001h,011h,001h,000h,000h,000h,000h,000h,000h	; 8f75  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8f85  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 8f95  ........

; ----------------------------------------------------------------------
; DATOS paleta_mujer: Los pasos de paleta de la mujer (p02:8333)
;   0x8f9d..0x9035  (152 bytes)
DATA_paleta_mujer:
	defb 000h,005h,000h,000h,003h,004h,004h,006h,015h,001h,027h,003h,037h,007h,001h,001h	; 8f9d  ..........'.7...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 8fad  ................
	defb 000h,000h,003h,004h,004h,006h,015h,001h,027h,003h,037h,007h,001h,001h,001h,000h	; 8fbd  ........'.7.....
	defb 001h,000h,011h,000h,001h,000h,001h,000h,011h,000h,001h,000h,011h,001h,000h,000h	; 8fcd  ................
	defb 003h,004h,004h,006h,015h,001h,027h,003h,037h,007h,001h,001h,011h,000h,012h,001h	; 8fdd  ......'.7.......
	defb 022h,001h,012h,000h,011h,000h,021h,000h,021h,001h,022h,002h,000h,000h,003h,004h	; 8fed  ".....!.!.".....
	defb 004h,006h,015h,001h,027h,003h,037h,007h,001h,001h,013h,000h,024h,001h,034h,001h	; 8ffd  ....'.7.....$.4.
	defb 023h,001h,021h,001h,031h,002h,042h,003h,033h,003h,000h,000h,003h,004h,004h,006h	; 900d  #.!.1.B.3.......
	defb 015h,001h,027h,003h,037h,007h,001h,001h,035h,000h,046h,001h,067h,004h,047h,003h	; 901d  ..'.7...5.F.g.G.
	defb 041h,003h,062h,005h,075h,006h,077h,007h	; 902d  A.b.u.w.

; ----------------------------------------------------------------------
; DATOS paleta_mujer2: Los de p02:82FA y p02:837F
;   0x9035..0x90cd  (152 bytes)
DATA_paleta_mujer2:
	defb 000h,005h,000h,000h,003h,004h,004h,006h,015h,001h,027h,003h,037h,007h,001h,001h	; 9035  ..........'.7...
	defb 035h,000h,046h,001h,067h,004h,047h,003h,041h,003h,062h,005h,075h,006h,077h,007h	; 9045  5.F.g.G.A.b.u.w.
	defb 000h,000h,001h,002h,001h,003h,013h,001h,015h,001h,014h,005h,001h,001h,013h,000h	; 9055  ................
	defb 024h,001h,034h,001h,023h,001h,021h,001h,031h,002h,042h,003h,033h,003h,000h,000h	; 9065  $.4.#.!.1.B.3...
	defb 001h,001h,001h,002h,002h,001h,003h,001h,012h,003h,001h,001h,011h,000h,012h,001h	; 9075  ................
	defb 022h,001h,012h,000h,011h,000h,021h,000h,021h,001h,022h,002h,000h,000h,001h,000h	; 9085  ".....!.!.".....
	defb 001h,001h,001h,000h,002h,000h,001h,001h,001h,000h,001h,000h,001h,000h,011h,000h	; 9095  ................
	defb 001h,000h,001h,000h,011h,000h,001h,000h,011h,001h,000h,000h,000h,000h,000h,000h	; 90a5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 90b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h	; 90c5  ........

; ----------------------------------------------------------------------
; DATOS paleta_texto: Las paginas del texto de la presentacion (p02:8320)
;   0x90cd..0x90cf  (2 bytes)
DATA_paleta_texto:
	defb 001h,002h	; 90cd

; ----------------------------------------------------------------------
; DATOS paleta_texto2: Las de p02:866F
;   0x90cf..0x90d3  (4 bytes)
DATA_paleta_texto2:
	defb 005h,027h,003h,0ffh	; 90cf

; ----------------------------------------------------------------------
; DATOS paleta_texto3: Las de p02:867F
;   0x90d3..0x90d7  (4 bytes)
DATA_paleta_texto3:
	defb 005h,037h,007h,0ffh	; 90d3

; ----------------------------------------------------------------------
; DATOS paleta_titulo1: La paleta del titulo que sube (p02:83E3)
;   0x90d7..0x90dd  (6 bytes)
DATA_paleta_titulo1:
	defb 001h,001h,002h,027h,003h,0ffh	; 90d7

; ----------------------------------------------------------------------
; DATOS paleta_titulo2: La otra (p02:83EF)
;   0x90dd..0x90e3  (6 bytes)
DATA_paleta_titulo2:
	defb 001h,001h,002h,037h,007h,0ffh	; 90dd

; ----------------------------------------------------------------------
; DATOS escena_marco_tabla: Las palabras del bloque de cada escena C0B9
;   (p02:8344)
;   0x90e3..0x90f7  (20 bytes)
DATA_escena_marco_tabla:
	defb 0f7h,090h,0f7h,090h,0f7h,090h,0f7h,090h,0f7h,090h,0f7h,090h,0f7h,090h,0f7h,090h	; 90e3  ................
	defb 0f7h,090h,0f7h,090h	; 90f3

; ----------------------------------------------------------------------
; DATOS bloque_marco: El marco de la ventana del texto: un bloque de losetas
;   (p02:850F)
;   0x90f7..0x91a5  (174 bytes)
DATA_bloque_marco:
	defb 018h,008h,054h,000h,015h,008h,0e8h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h	; 90f7  ..T.............
	defb 0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0eah,0ech,000h,000h,000h,000h	; 9107  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ech	; 9117  ................
	defb 0ech,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9127  ................
	defb 000h,000h,000h,000h,0ech,0ech,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9137  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0ech,0ech,000h,000h,000h,000h,000h	; 9147  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0ech,0ech	; 9157  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9167  ................
	defb 000h,000h,000h,0ech,0ech,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9177  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0ech,0ebh,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h	; 9187  ................
	defb 0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0e9h,0edh	; 9197  ..............

; ----------------------------------------------------------------------
; DATOS bloque_titulo: El bloque START del titulo (p02:8408)
;   0x91a5..0x91b1  (12 bytes)
DATA_bloque_titulo:
	defb 034h,050h,018h,000h,006h,001h,0fch,0dch,0d0h,0e2h,0e1h,0d0h	; 91a5  4P..........

; ----------------------------------------------------------------------
; DATOS bloque_continue: El bloque CONTINUE (p02:8416)
;   0x91b1..0x91c0  (15 bytes)
DATA_bloque_continue:
	defb 034h,058h,024h,000h,009h,001h,000h,0d3h,0d1h,0d5h,0d0h,0d4h,0d5h,0f9h,0d7h	; 91b1  4X$............

; ----------------------------------------------------------------------
; DATOS cursor_start: El cursor en START (p02:8293)
;   0x91c0..0x91c9  (9 bytes)
DATA_cursor_start:
	defb 034h,050h,004h,000h,001h,003h,0fch,000h,000h	; 91c0  4P.......

; ----------------------------------------------------------------------
; DATOS cursor_continue: El cursor en CONTINUE (p02:82AA)
;   0x91c9..0x91d2  (9 bytes)
DATA_cursor_continue:
	defb 034h,050h,004h,000h,001h,003h,000h,000h,0fch	; 91c9  4P.......

; ----------------------------------------------------------------------
; DATOS bloque_game_over: GAME OVER (p02:8B90)
;   0x91d2..0x91e1  (15 bytes)
DATA_bloque_game_over:
	defb 02ch,02ch,024h,000h,009h,001h,0f8h,0e2h,0fah,0d7h,000h,0d1h,0fbh,0d7h,0e1h	; 91d2  ,,$............

; ----------------------------------------------------------------------
; DATOS escena_anima_tabla: Las palabras de la animacion de cada escena C0B9
;   (p02:835C)
;   0x91e1..0x91f5  (20 bytes)
DATA_escena_anima_tabla:
	defb 0f5h,091h,058h,097h,006h,093h,0cbh,093h,090h,094h,055h,095h,0f4h,095h,093h,096h	; 91e1  ..X.......U.....
	defb 0f5h,091h,0f5h,091h	; 91f1

; ----------------------------------------------------------------------
; DATOS escena_anima_91F5: Una animacion de escena: bloque y sus cuadros
;   (p02:8577)
;   0x91f5..0x9306  (273 bytes)
DATA_escena_anima_91F5:
	defb 004h,01ch,00ch,04ch,000h,013h,006h,000h,000h,000h,0a7h,000h,0a8h,000h,000h,000h	; 91f5  ...L............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,070h,084h,07fh,075h,0d9h,0cah	; 9205  ..........p..u..
	defb 0deh,087h,0aah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9215  ................
	defb 000h,0a7h,0a7h,000h,000h,000h,000h,000h,0a7h,000h,000h,000h,000h,000h,000h,000h	; 9225  ................
	defb 09bh,07fh,07bh,0a9h,0cah,0cbh,0dbh,0deh,088h,074h,072h,079h,09dh,09ch,0a9h,082h	; 9235  ..{......try....
	defb 085h,071h,099h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9245  .q..............
	defb 000h,0a7h,000h,000h,000h,000h,07fh,071h,088h,0aah,07eh,088h,07fh,091h,085h,089h	; 9255  .......q..~.....
	defb 0a9h,07dh,075h,071h,07bh,0a4h,072h,085h,080h,000h,0a7h,000h,000h,000h,000h,000h	; 9265  .}uq{.r.........
	defb 000h,000h,000h,000h,0a7h,000h,000h,000h,000h,000h,000h,000h,096h,089h,0a6h,082h	; 9275  ................
	defb 071h,098h,0a9h,0f4h,081h,088h,0dbh,0beh,0e7h,0c0h,0adh,0bdh,0c4h,0aeh,0deh,0a7h	; 9285  q...............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9295  ................
	defb 000h,000h,075h,08ah,081h,095h,072h,084h,088h,0aah,000h,000h,000h,000h,000h,000h	; 92a5  ..u...r.........
	defb 000h,000h,000h,000h,000h,000h,000h,0a7h,000h,000h,000h,0a8h,000h,000h,000h,000h	; 92b5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0a7h,074h,087h,075h,071h,0a9h,0d9h,0cah,0deh	; 92c5  ........t.uq....
	defb 0a9h,09bh,07fh,07bh,088h,07fh,091h,085h,0a9h,0dbh,0beh,000h,000h,000h,000h,000h	; 92d5  ...{............
	defb 000h,000h,000h,000h,0a7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0e7h,0c0h	; 92e5  ................
	defb 0adh,0bdh,0c4h,0aeh,0deh,09ch,07ah,075h,07bh,082h,08dh,07bh,071h,088h,0aah,000h	; 92f5  ......zu{..{q...
	defb 000h	; 9305

; ----------------------------------------------------------------------
; DATOS escena_anima_9306: Una animacion de escena: bloque y sus cuadros
;   (p02:8577)
;   0x9306..0x93cb  (197 bytes)
DATA_escena_anima_9306:
	defb 002h,01ch,00ch,04ch,000h,013h,006h,000h,0a8h,000h,000h,000h,000h,000h,000h,000h	; 9306  ...L............
	defb 0a7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d9h,0cah,0deh,0a9h,070h,084h	; 9316  ..............p.
	defb 07fh,088h,072h,079h,076h,09ch,07bh,0a6h,082h,0a9h,0cfh,0cch,0e0h,000h,000h,000h	; 9326  ..ryv.{.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0a7h,000h,000h,0a7h,000h,0a7h,000h,000h	; 9336  ................
	defb 0b1h,088h,0cfh,0d9h,0c1h,0b1h,0aeh,0c9h,071h,0a6h,075h,075h,0a9h,0dbh,0beh,0e7h	; 9346  ........q.uu....
	defb 0c0h,0adh,0bdh,000h,000h,000h,000h,000h,000h,000h,000h,0a7h,000h,000h,000h,000h	; 9356  ................
	defb 000h,000h,000h,000h,000h,000h,0c4h,0aeh,0deh,09ch,087h,096h,071h,089h,07bh,091h	; 9366  ............q.{.
	defb 07fh,09bh,0aah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9376  ................
	defb 000h,000h,000h,000h,000h,000h,000h,0a7h,000h,000h,000h,000h,075h,099h,096h,089h	; 9386  ............u...
	defb 0a9h,07ah,076h,08eh,09bh,097h,07bh,082h,0a9h,07ah,089h,077h,08ch,090h,075h,000h	; 9396  .zv...{..z.w..u.
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0a7h,000h,000h,0a8h,000h,000h,000h	; 93a6  ................
	defb 000h,000h,0a6h,07fh,096h,07bh,071h,088h,0aah,071h,07eh,071h,082h,0a9h,0d9h,0cah	; 93b6  .....{q..q~q....
	defb 0deh,0aah,000h,000h,000h	; 93c6

; ----------------------------------------------------------------------
; DATOS escena_anima_93CB: Una animacion de escena: bloque y sus cuadros
;   (p02:8577)
;   0x93cb..0x9490  (197 bytes)
DATA_escena_anima_93CB:
	defb 002h,01ch,00ch,04ch,000h,013h,006h,000h,000h,000h,000h,000h,0a7h,000h,000h,000h	; 93cb  ...L............
	defb 000h,000h,0a7h,0a7h,000h,000h,000h,000h,000h,000h,079h,088h,07ah,076h,088h,083h	; 93db  ..........y.zv..
	defb 072h,077h,081h,089h,0a9h,0cah,0cbh,0dbh,0deh,088h,071h,07dh,076h,000h,000h,000h	; 93eb  rw........q}v...
	defb 0a7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 93fb  ................
	defb 085h,081h,084h,075h,0a6h,082h,071h,098h,088h,0aah,000h,000h,000h,000h,000h,000h	; 940b  ...u..q.........
	defb 000h,000h,000h,0a7h,000h,000h,000h,0a7h,000h,000h,000h,000h,000h,000h,000h,000h	; 941b  ................
	defb 000h,000h,000h,000h,0a7h,000h,083h,072h,077h,081h,082h,089h,0a9h,083h,082h,092h	; 942b  .......rw.......
	defb 074h,07eh,09ah,07bh,071h,079h,083h,075h,0a9h,000h,000h,000h,000h,000h,000h,000h	; 943b  t~.{qy.u........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,0a7h,000h,000h,070h,084h,07fh,09ch	; 944b  ............p...
	defb 08eh,080h,072h,078h,082h,071h,098h,0aah,07eh,09dh,084h,076h,075h,07ch,098h,000h	; 945b  ..rx.q..~..vu|..
	defb 000h,000h,000h,000h,000h,000h,000h,0a8h,000h,000h,000h,000h,000h,000h,000h,000h	; 946b  ................
	defb 000h,000h,088h,0aah,076h,09ch,081h,078h,082h,0d9h,0cah,0deh,0a9h,076h,09ch,081h	; 947b  ....v..x.....v..
	defb 078h,082h,0adh,0adh,0aah	; 948b

; ----------------------------------------------------------------------
; DATOS escena_anima_9490: Una animacion de escena: bloque y sus cuadros
;   (p02:8577)
;   0x9490..0x9555  (197 bytes)
DATA_escena_anima_9490:
	defb 002h,01ch,00ch,04ch,000h,013h,006h,000h,000h,000h,000h,000h,0a7h,000h,0a7h,0a7h	; 9490  ...L............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,079h,088h,090h,079h,072h,075h	; 94a0  ..........y..yru
	defb 0a9h,0cah,0cbh,0dbh,0deh,088h,071h,07dh,076h,095h,0aah,000h,000h,000h,000h,000h	; 94b0  ......q}v.......
	defb 000h,000h,000h,0a7h,000h,000h,0a7h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94c0  ................
	defb 09bh,07fh,07bh,089h,079h,079h,082h,0a9h,084h,075h,071h,087h,090h,097h,085h,081h	; 94d0  ..{.yy...uq.....
	defb 071h,082h,071h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 94e0  q.q.............
	defb 000h,0a7h,000h,000h,000h,000h,07fh,088h,0aah,07eh,07bh,082h,0a9h,0f4h,0f3h,087h	; 94f0  .........~{.....
	defb 09dh,085h,071h,080h,083h,0a9h,0cah,0dah,0aeh,000h,000h,000h,000h,0a7h,000h,000h	; 9500  ..q.............
	defb 000h,000h,000h,000h,000h,000h,0a7h,000h,000h,0a7h,000h,000h,07ch,071h,07dh,071h	; 9510  ............|q}q
	defb 075h,0a9h,080h,076h,0a4h,072h,085h,080h,075h,081h,077h,07fh,08ah,085h,0a9h,000h	; 9520  u..v.r..u.w.....
	defb 000h,000h,000h,000h,0a7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9530  ................
	defb 000h,000h,09bh,07fh,07bh,089h,091h,07ah,091h,082h,0a9h,07dh,075h,071h,09ch,07ah	; 9540  ....{..z...}uq.z
	defb 08eh,095h,072h,088h,0aah	; 9550

; ----------------------------------------------------------------------
; DATOS escena_anima_9555: Una animacion de escena: bloque y sus cuadros
;   (p02:8577)
;   0x9555..0x95f4  (159 bytes)
DATA_escena_anima_9555:
	defb 001h,01ch,00ch,04ch,000h,013h,006h,000h,0a8h,000h,000h,000h,000h,000h,000h,000h	; 9555  ...L............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d9h,0cah,0deh,0a9h,079h,079h	; 9565  ..............yy
	defb 089h,0a9h,081h,076h,088h,075h,08fh,0abh,0c5h,0deh,0c5h,0d9h,0ach,000h,000h,000h	; 9575  ...v.u..........
	defb 0a7h,000h,000h,000h,000h,0a7h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9585  ................
	defb 088h,07bh,09dh,082h,09dh,095h,0aah,0dbh,0beh,0e7h,0c0h,0adh,0bdh,0c4h,0aeh,0deh	; 9595  .{..............
	defb 089h,070h,083h,000h,000h,000h,0a7h,0a7h,000h,000h,000h,000h,000h,0a7h,000h,000h	; 95a5  .p..............
	defb 000h,0a7h,0a7h,000h,000h,000h,0f0h,081h,0a9h,0cah,0cbh,0dbh,0deh,088h,074h,072h	; 95b5  ..............tr
	defb 079h,09dh,088h,084h,07eh,075h,070h,076h,096h,000h,000h,000h,000h,000h,000h,000h	; 95c5  y...~upv........
	defb 000h,000h,000h,0a7h,000h,000h,0a7h,000h,000h,000h,000h,000h,075h,085h,084h,098h	; 95d5  ............u...
	defb 088h,089h,0a9h,092h,072h,07ch,077h,095h,0aah,082h,092h,0adh,0adh,0aah,000h	; 95e5  ....r|w........

; ----------------------------------------------------------------------
; DATOS escena_anima_95F4: Una animacion de escena: bloque y sus cuadros
;   (p02:8577)
;   0x95f4..0x9693  (159 bytes)
DATA_escena_anima_95F4:
	defb 001h,01ch,00ch,04ch,000h,013h,006h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 95f4  ...L............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0cfh,0d9h,0c1h,0b1h,0aeh,0c9h	; 9604  ................
	defb 089h,0c6h,0e5h,0aeh,0d6h,0aeh,0b8h,085h,075h,073h,0a6h,082h,071h,000h,000h,000h	; 9614  ........us..q...
	defb 000h,000h,000h,000h,000h,000h,000h,0a7h,000h,000h,000h,000h,000h,000h,000h,000h	; 9624  ................
	defb 0a6h,07fh,09bh,0aah,088h,079h,07ah,099h,07fh,0dbh,0beh,0e7h,0c0h,0adh,0bdh,0c4h	; 9634  .....yz.........
	defb 0aeh,0deh,088h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9644  ................
	defb 000h,000h,000h,000h,000h,000h,070h,097h,075h,09ch,07bh,0a6h,07fh,096h,07bh,071h	; 9654  ......p.u.{...{q
	defb 088h,0aah,000h,000h,000h,000h,000h,000h,000h,000h,0a8h,000h,000h,000h,000h,000h	; 9664  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0d9h,0cah,0deh,0a9h	; 9674  ................
	defb 0cfh,0d9h,0c1h,0b1h,0aeh,0c9h,088h,070h,083h,09ch,074h,071h,075h,078h,082h	; 9684  .......p..tqux.

; ----------------------------------------------------------------------
; DATOS escena_anima_9693: Una animacion de escena: bloque y sus cuadros
;   (p02:8577)
;   0x9693..0x9758  (197 bytes)
DATA_escena_anima_9693:
	defb 002h,01ch,00ch,04ch,000h,013h,006h,000h,0a7h,000h,000h,000h,000h,000h,000h,000h	; 9693  ...L............
	defb 000h,000h,000h,000h,000h,000h,000h,0a7h,000h,000h,0dbh,0beh,0e7h,0c0h,0adh,0bdh	; 96a3  ................
	defb 0c4h,0aeh,0deh,089h,070h,083h,08ah,083h,081h,0aah,082h,092h,0a9h,000h,000h,0a7h	; 96b3  ....p...........
	defb 000h,000h,000h,0a7h,000h,000h,000h,000h,000h,000h,000h,000h,0a7h,000h,000h,000h	; 96c3  ................
	defb 071h,07eh,075h,084h,078h,099h,089h,0a9h,0cah,0dah,0aeh,07ch,071h,07dh,071h,075h	; 96d3  q~u.x......|q}qu
	defb 071h,0a6h,082h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 96e3  q...............
	defb 000h,000h,000h,000h,000h,000h,07bh,08eh,072h,09bh,0aah,092h,07bh,07eh,072h,084h	; 96f3  ......{.r...{~r.
	defb 0a6h,07fh,096h,0a9h,09bh,07fh,07bh,089h,0a9h,000h,000h,000h,000h,000h,000h,000h	; 9703  ......{.........
	defb 000h,000h,000h,000h,000h,0a7h,000h,000h,000h,000h,000h,000h,08eh,07fh,0f4h,0f3h	; 9713  ................
	defb 087h,09dh,0a9h,08eh,07fh,084h,078h,099h,089h,084h,096h,084h,071h,088h,0aah,000h	; 9723  ......x.....q...
	defb 000h,0a7h,000h,000h,0a8h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9733  ................
	defb 000h,000h,074h,087h,075h,071h,0d9h,0cah,0deh,0aah,09bh,07fh,07bh,09ch,07fh,07ch	; 9743  ..t.uq......{..|
	defb 078h,082h,0aah,000h,000h	; 9753

; ----------------------------------------------------------------------
; DATOS escena_anima_9758: Una animacion de escena: bloque y sus cuadros
;   (p02:8577)
;   0x9758..0x9869  (273 bytes)
DATA_escena_anima_9758:
	defb 004h,01ch,00ch,04ch,000h,013h,006h,000h,000h,0a7h,000h,000h,000h,000h,0a8h,000h	; 9758  ...L............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,070h,097h,075h,083h,072h,0a9h	; 9768  ..........p.u.r.
	defb 0d9h,0cah,0deh,0aah,070h,084h,07fh,09ch,070h,071h,07bh,082h,071h,000h,000h,000h	; 9778  ....p...pq{.q...
	defb 0a7h,000h,000h,0a7h,0a7h,000h,000h,000h,000h,000h,0a7h,000h,0a7h,000h,000h,000h	; 9788  ................
	defb 098h,09bh,0aah,082h,092h,0a9h,0cah,0cbh,0dbh,0deh,088h,074h,072h,079h,09dh,075h	; 9798  ...........try.u
	defb 0a9h,09bh,07fh,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 97a8  ................
	defb 000h,000h,000h,000h,000h,000h,07bh,09ch,090h,075h,073h,085h,093h,0a6h,082h,076h	; 97b8  ......{..us....v
	defb 07fh,0adh,0adh,0aah,09bh,07fh,07bh,089h,0a9h,0a7h,0a7h,000h,0a7h,000h,000h,000h	; 97c8  ......{.........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a7h,07bh,08bh,09dh,075h	; 97d8  ............{..u
	defb 072h,08eh,099h,07fh,08dh,07bh,085h,0a9h,075h,073h,096h,084h,078h,099h,089h,000h	; 97e8  r....{..us..x...
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,0a8h,000h,000h,000h,000h	; 97f8  ................
	defb 000h,000h,084h,096h,084h,071h,088h,0aah,07ah,095h,084h,096h,0a9h,0d9h,0cah,0deh	; 9808  .....q..z.......
	defb 0aah,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 9818  ................
	defb 0a7h,000h,000h,000h,000h,000h,000h,000h,070h,084h,07fh,09ch,0a9h,070h,071h,07ah	; 9828  ........p....pqz
	defb 084h,078h,099h,089h,095h,075h,0a6h,07fh,0adh,0adh,0aah,000h,000h,000h,000h,000h	; 9838  .x...u..........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,07ah,095h	; 9848  ..............z.
	defb 084h,096h,0a9h,07ah,095h,084h,096h,0adh,0adh,0aah,000h,000h,000h,000h,000h,000h	; 9858  ...z............
	defb 000h	; 9868

; ----------------------------------------------------------------------
; DATOS imagen_final: La imagen del final (p02:875E)
;   0x9869..0x988e  (37 bytes)
DATA_imagen_final:
	defb 000h,000h,070h,000h,004h,005h,001h,001h,003h,001h,014h,002h,014h,003h,025h,004h	; 9869  ..p...........%.
	defb 001h,002h,011h,003h,020h,001h,040h,002h,060h,003h,071h,005h,077h,007h,00ah,006h	; 9879  .... .@.`.q.w...
	defb 00dh,000h,000h,000h,000h	; 9889

; ----------------------------------------------------------------------
; DATOS final_imagenes: Las imagenes que pasa el final (p02:8809): cuantas y
;   banco/mapa/losetas
;   0x988e..0x989f  (17 bytes)
DATA_final_imagenes:
	defb 004h,00ah,008h,00dh,000h,00ah,00ah,00dh,000h,00ah,00ch,00dh,000h,00ah,00eh,00dh	; 988e  ................
	defb 000h	; 989e

; ----------------------------------------------------------------------
; DATOS final_ultima: La ultima (p02:89B0)
;   0x989f..0x98a3  (4 bytes)
DATA_final_ultima:
	defb 00ah,010h,00dh,000h	; 989f

; ----------------------------------------------------------------------
; DATOS final_sprites: Los pasos de los sprites del final (p02:88C6)
;   0x98a3..0x98ac  (9 bytes)
DATA_final_sprites:
	defb 040h,060h,000h,040h,060h,000h,040h,060h,000h	; 98a3  @`.@`.@`.

; ----------------------------------------------------------------------
; DATOS final_letras: Las letras del final (p02:8950)
;   0x98ac..0x98bc  (16 bytes)
DATA_final_letras:
	defb 005h,03ch,000h,010h,00ah,000h,014h,00ah,000h,018h,00ah,000h,014h,00ah,000h,010h	; 98ac  .<..............

; ----------------------------------------------------------------------
; DATOS paleta_final1: La paleta del final (p02:87B4)
;   0x98bc..0x98c2  (6 bytes)
DATA_paleta_final1:
	defb 001h,001h,002h,027h,003h,0ffh	; 98bc

; ----------------------------------------------------------------------
; DATOS paleta_final2: La otra (p02:87C0)
;   0x98c2..0x98c7  (5 bytes)
DATA_paleta_final2:
	defb 001h,001h,002h,037h,007h	; 98c2

; ----------------------------------------------------------------------
; DATOS relleno_final: Ceros y FF hasta el final del banco: nada lo lee
;   0x98c7..0xa000  (1849 bytes)
DATA_relleno_final:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98c7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98d7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98e7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 98f7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9907  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9917  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9927  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9937  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9947  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9957  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9967  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9977  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9987  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9997  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99a7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99b7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99c7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99d7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99e7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 99f7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a07  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a17  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a27  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a67  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9a97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9aa7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ab7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ac7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ad7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ae7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9af7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b07  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b17  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b27  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b67  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9b97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ba7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bb7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bc7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bd7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9be7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9bf7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c07  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c17  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c27  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c67  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9c97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ca7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cb7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cc7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cd7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ce7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9cf7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d07  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d17  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d27  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d67  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9d97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9da7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9db7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dc7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9dd7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9de7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9df7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e07  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e17  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e27  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e67  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9e97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ea7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9eb7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ec7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ed7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ee7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ef7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f07  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f17  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f27  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f37  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f47  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f57  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f67  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f77  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f87  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9f97  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fa7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fb7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fc7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fd7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9fe7  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 9ff7  .........
