; ==========================================================================
; LUPIN III 2 - BABYLON NO OUGON DENSETSU - Toho (1988) - MSX2 - MegaROM de 128 KB (ASCII8) - banco 00 (en 0x4000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: Cabecera del cartucho: "AB", INIT = 4011h, STATEMENT, DEVICE
;   y TEXT a 0 y reservado; el primer byte de INIT (01h de `ld bc,0031h`) es
;   el 4010
;   0x4000..0x4011  (17 bytes)
DATA_cabecera:
	defb 041h,042h,011h,040h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4000  AB.@............
	defb 001h	; 4010

; ======================================================================
; CODIGO 0x4011..0x4164  (339 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; INIT (la cabecera apunta aqui). Pone los bancos del mapper, el cartucho tambien en la pagina 2,
; SCREEN 5 con sprites de 16x16, el motor de musica del banco 3, engancha la interrupcion en
; H.TIMI y salta al bucle de arriba del todo (p00:4200).
; ----------------------------------------------------------------------
init:
	ld sp,0f100h		;4011   ; la pila bajo F100 (F100-F10C son del motor de musica)
	call pon_bancos		;4014   ; bancos 1 en 0x6000, 2 en 0x8000 y 3 en 0xA000
	call 00138h		;4017   ; BIOS RSLREG - Reads the primary slot register | RSLREG: los slots de las cuatro paginas
	and 0cfh		;401a   ; borra el slot de la pagina 2...
	ld b,a			;401c
	and 00ch		;401d   ; ...y le pone el de la pagina 1 (bits 2-3 a 4-5): el cartucho tambien en 8000-BFFF
	rla			;401f   ; dos a la izquierda
	rla			;4020
	or b			;4021   ; junto con lo demas
	call 0013bh		;4022   ; BIOS WSLREG - Writes value to the primary slot register | WSLREG (no mira si el slot esta expandido)
	ld a,005h		;4025   ; SCRMOD = 5...
	ld (0fcafh),a		;4027   ; (SCRMOD)
	call 0005fh		;402a   ; BIOS CHGMOD - Switches to given screen mode | ...y CHGMOD: SCREEN 5
	ld hl,00000h		;402d   ; GRPNAM = 0: la pantalla desde el principio de la VRAM
	ld (0f3c7h),hl		;4030   ; (GRPNAM)
	ld hl,07600h		;4033   ; GRPATR = 7600h: los atributos de los sprites
	ld (0f3cdh),hl		;4036   ; (GRPATR)
	ld hl,07800h		;4039   ; GRPPAT = 7800h: sus patrones
	ld (0f3cfh),hl		;403c   ; (GRPPAT)
	ld bc,0e201h		;403f   ; R1 = E2h: pantalla encendida, interrupcion de cuadro y sprites de 16x16
	call 00047h		;4042   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00107h		;4045   ; R7 = 1: el borde, color 1
	call 00047h		;4048   ; BIOS WRTVDP - Writes data in the VDP-register
	ld bc,00009h		;404b   ; R9 = 0: 192 lineas
	call 00047h		;404e   ; BIOS WRTVDP - Writes data in the VDP-register
	call 0a003h		;4051   ; la musica (banco 3): calla los tres canales
	ld hl,(0a00ch)		;4054   ; la palabra de A00C apunta a la cabecera del motor...
	call 0a000h		;4057   ; ...que A000 copia a F100-F107 (tablas de canciones, envolventes y efectos)
	ld a,0c3h		;405a   ; `jp 4119h` en H.TIMI (FD9F): la interrupcion de cada cuadro
	ld (0fd9fh),a		;405c   ; el `jp`...
	ld hl,interrupcion		;405f   ; ...a la interrupcion
	ld (0fda0h),hl		;4062
	xor a			;4065   ; CLIKSW = 0: sin clic al pulsar teclas
	ld (0f3dbh),a		;4066   ; (CLIKSW)
	jp arranque		;4069   ; al bucle de arriba

; ----------------------------------------------------------------------
; Pone el banco 1 en 0x6000 y el 2 en 0x8000 (no se vuelven a tocar) y el 3 (la musica) en 0xA000.
; ----------------------------------------------------------------------
pon_bancos:
	di			;406c   ; sin interrupciones mientras se tocan los registros
	ld a,001h		;406d   ; registro 6800-6FFF del ASCII8: el banco de 0x6000
	ld (06841h),a		;406f   ; (6841h)
	ld a,002h		;4072   ; registro 7000-77FF: el banco de 0x8000
	ld (07041h),a		;4074   ; (7041h)
	ld a,003h		;4077   ; y el 3 en 0xA000, por la entrada de abajo

; ----------------------------------------------------------------------
; Pone el banco A en 0xA000 (registro 7800-7FFF) y lo apunta en C037, que es lo que la interrupcion
; repone despues de tocar la musica del banco 3. Todo el cartucho cambia de banco por aqui.
; ----------------------------------------------------------------------
pon_banco:
	ld (0c037h),a		;4079   ; la copia para la interrupcion
	di			;407c   ; la interrupcion no puede entrar entre medias
	ld (07841h),a		;407d   ; el registro del mapper, con las interrupciones cortadas
	ei			;4080   ; ya se puede
	ret			;4081

; ----------------------------------------------------------------------
; BC = B x C (8 bits por 8), por sumas y desplazamientos. Conserva AF, DE y HL.
; ----------------------------------------------------------------------
multiplica:
	push af			;4082
	push de			;4083
	push hl			;4084
	ld e,008h		;4085   ; ocho bits
	ld a,b			;4087   ; el multiplicador en A, que va soltando sus bits por la derecha
	ld b,000h		;4088   ; B = 0: BC es el multiplicando de 16 bits
	ld hl,00000h		;408a   ; HL = el resultado
L_408D:
	rra			;408d   ; el bit de abajo...
	jp nc,L_4092		;408e   ; bit a 0: no se suma
	add hl,bc			;4091   ; ...si esta, suma el multiplicando
L_4092:
	sla c		;4092   ; el multiplicando, una vez mas grande
	rl b		;4094   ; (16 bits)
	dec e			;4096   ; los ocho bits
	jp nz,L_408D		;4097
	ld b,h			;409a   ; BC = HL
	ld c,l			;409b
	pop hl			;409c
	pop de			;409d
	pop af			;409e
	ret			;409f

; ----------------------------------------------------------------------
; Lee el mando: C = direccion (0-8, la de los cursores o la del mando 1), B = botones (bit 0 espacio
; o boton A, bit 1 GRAPH o boton B). Si F1 esta pulsada, antes se queda en la pausa (p00:40EE).
; ----------------------------------------------------------------------
lee_mando:
	ld a,006h		;40a0   ; fila 6 de la matriz: F1 en el bit 5
	call 00141h		;40a2   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	and 020h		;40a5   ; pulsada (0): la pausa
	call z,pausa		;40a7   ; F1: la pausa
lee_mando_sin_pausa:
	ld a,000h		;40aa   ; GTSTCK 0: los cursores
	call 000d5h		;40ac   ; BIOS GTSTCK - Returns the joystick status
	ld c,a			;40af   ; C = los cursores
	push bc			;40b0
	ld a,001h		;40b1   ; GTSTCK 1: el mando 1
	call 000d5h		;40b3   ; BIOS GTSTCK - Returns the joystick status
	pop bc			;40b6
	or c			;40b7   ; la de los dos que se este pulsando
	and 00fh		;40b8   ; la direccion, 0-8
	ld c,a			;40ba
	ld b,000h		;40bb   ; B = 0: los botones
	ld a,000h		;40bd   ; GTTRIG 0: la barra espaciadora...
	push bc			;40bf
	call 000d8h		;40c0   ; BIOS GTTRIG - Returns current trigger status
	pop bc			;40c3
	and 001h		;40c4   ; bit 0
	or b			;40c6
	ld b,a			;40c7
	push bc			;40c8
	ld a,001h		;40c9   ; ...GTTRIG 1: el boton A del mando: los dos al bit 0
	call 000d8h		;40cb   ; BIOS GTTRIG - Returns current trigger status
	pop bc			;40ce
	and 001h		;40cf   ; tambien al bit 0
	or b			;40d1
	ld b,a			;40d2
	ld a,006h		;40d3   ; fila 6, bit 2: GRAPH...
	push bc			;40d5
	call 00141h		;40d6   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	pop bc			;40d9
	and 004h		;40da   ; GRAPH (0 = pulsada)
	jr nz,L_40E2		;40dc   ; no pulsada
	ld a,002h		;40de   ; ...al bit 1
	or b			;40e0
	ld b,a			;40e1
L_40E2:
	push bc			;40e2
	ld a,003h		;40e3   ; GTTRIG 3: el boton B del mando, tambien al bit 1
	call 000d8h		;40e5   ; BIOS GTTRIG - Returns current trigger status
	pop bc			;40e8
	and 002h		;40e9   ; al bit 1
	or b			;40eb
	ld b,a			;40ec
	ret			;40ed   ; C = direccion, B = botones

; ----------------------------------------------------------------------
; La pausa (F1): calla la musica, deja C0DF a 1 (la interrupcion solo cuenta un temporizador),
; espera a que se suelte F1 y entra en p02:8E12, que espera la siguiente F1 mientras mira si se
; teclea la clave escondida. Al salir repone la pantalla y espera 15 cuadros.
; ----------------------------------------------------------------------
pausa:
	ld a,003h		;40ee   ; el banco 3 y su A003: calla la musica
	call pon_banco		;40f0
	call 0a003h		;40f3   ; A003: calla la musica
	ld a,001h		;40f6   ; C0DF = 1: la interrupcion solo descuenta el primer temporizador
	ld (0c0dfh),a		;40f8
L_40FB:
	ld a,006h		;40fb   ; espera a que se suelte F1
	call 00141h		;40fd   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	and 020h		;4100   ; F1 aun pulsada?
	jr z,L_40FB		;4102   ; si: espera
	call 08e12h		;4104   ; la pausa de verdad, con la clave (p02:8E12)
	call musica_fase		;4107   ; vuelve a poner el banco de la musica de la fase y su cancion
	ld a,00fh		;410a   ; 15 cuadros de espera (el temporizador C091)...
	ld (0c091h),a		;410c
L_410F:
	ld a,(0c091h)		;410f
	or a			;4112
	jr nz,L_410F		;4113   ; hasta que llegue a 0
	ld (0c0dfh),a		;4115   ; C0DF = 0: la interrupcion vuelve a contar los 16
	ret			;4118   ; sigue el juego

; ----------------------------------------------------------------------
; La interrupcion de cada cuadro (H.TIMI). Pone el banco 3 en 0xA000, da un paso a la musica,
; repone el banco que hubiera (la copia de C037) y descuenta los 16 temporizadores de C091-C0B0
; (en la pausa, solo el primero).
; ----------------------------------------------------------------------
interrupcion:
	push af			;4119   ; guarda todos los registros
	push bc			;411a
	push de			;411b
	push hl			;411c
	push ix		;411d
	push iy		;411f
	ld a,003h		;4121   ; el banco 3, la musica...
	ld (07856h),a		;4123   ; (7856h: el registro de 0xA000)
	call 0a009h		;4126   ; ...un paso del motor (A009)
	ld a,(0c037h)		;4129   ; repone el banco de la copia
	ld (07857h),a		;412c   ; al registro
	ld b,010h		;412f   ; 16 temporizadores de 16 bits desde C091
	ld ix,0c091h		;4131
	ld a,(0c0dfh)		;4135   ; en la pausa (C0DF), solo el primero
	or a			;4138
	jr z,L_413D		;4139
	ld b,001h		;413b   ; en la pausa: solo uno
L_413D:
	push bc			;413d
	call descuenta		;413e   ; el temporizador de IX, uno menos
	pop bc			;4141
	djnz L_413D		;4142
	pop iy		;4144   ; repone los registros
	pop ix		;4146
	pop hl			;4148
	pop de			;4149
	pop bc			;414a
	pop af			;414b
	ret			;414c   ; vuelve a la BIOS

; ----------------------------------------------------------------------
; Resta 1 a la palabra de IX si no es 0, y pasa a la siguiente.
; ----------------------------------------------------------------------
descuenta:
	ld c,(ix+000h)		;414d   ; la palabra
	ld b,(ix+001h)		;4150   ; BC = la palabra
	ld a,c			;4153   ; ya en 0: se queda
	or b			;4154
	jp z,L_415F		;4155
	dec bc			;4158   ; uno menos
	ld (ix+000h),c		;4159
	ld (ix+001h),b		;415c
L_415F:
	inc ix		;415f   ; IX a la siguiente palabra
	inc ix		;4161
	ret			;4163   ; IX apunta al siguiente

; ----------------------------------------------------------------------
; DATOS divide_sin_uso: Una division de 8 bits (B / C: cociente en B, resto en
;   C) como la de p00:4082 para multiplicar; sin referencia: ningun operando
;   del codigo apunta aqui y el trazado no tiene puntos ciegos, asi que ningun
;   camino llega
;   0x4164..0x418b  (39 bytes)
DATA_divide_sin_uso:
	defb 0f5h,0d5h,0e5h,061h,068h,001h,000h,000h,0afh,0b4h,0cah,087h,041h,0afh,0b5h,0cah	; 4164  ...ah.......A...
	defb 087h,041h,04ch,026h,000h,006h,008h,029h,07ch,091h,0dah,083h,041h,02ch,067h,010h	; 4174  .AL&...)|...A,g.
	defb 0f6h,04ch,045h,0e1h,0d1h,0f1h,0c9h	; 4184

; ----------------------------------------------------------------------
; DATOS relleno_4200: Ceros hasta 4200h, donde sigue el codigo (p00:4069 salta
;   alli)
;   0x418b..0x4200  (117 bytes)
DATA_relleno_4200:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 418b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 419b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41ab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41bb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41cb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41db  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 41eb  ................
	defb 000h,000h,000h,000h,000h	; 41fb

; ======================================================================
; CODIGO 0x4200..0x428b  (139 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El bucle de arriba del todo: limpia la RAM y los sprites, la musica, las escenas del banco 2
; (presentacion, titulo y menu) y monta la fase. Despues de GAME OVER vuelve a p00:4203.
; ----------------------------------------------------------------------
arranque:
	call limpia_todo		;4200   ; sprites fuera y la RAM C000-CFFF a 0
de_nuevo:
	ld a,003h		;4203   ; el banco 3: calla la musica
	call pon_banco		;4205   ; (A003)
	call 0a003h		;4208
	call 08200h		;420b   ; las escenas del principio (p02:8200): presentacion, titulo, CONTINUE...
	ld a,(0c036h)		;420e   ; guarda la fase en E por si se continua
	ld e,a			;4211
	push de			;4212   ; D, el que dice si se continua, a la pila
	call limpia_vram		;4213   ; la VRAM y la RAM C000-DFFF a 0 (D se conserva en la pila)
	pop de			;4216   ; D otra vez
	ld a,d			;4217   ; D = 0: partida nueva
	or a			;4218
	jr z,empieza_fase		;4219   ; partida nueva: desde la fase 0
	ld a,e			;421b   ; D <> 0 (CONTINUE): la fase que se llevaba...
	ld (0c036h),a		;421c
	call 06bbch		;421f   ; ...o en la que se elija con el teclado (p01:6BBC, la eleccion de fase escondida)
empieza_fase:
	call musica_fase		;4222   ; la musica de la fase
	call 00041h		;4225   ; BIOS DISSCR - Inhibits the screen display | pantalla apagada mientras se monta
	call partida_nueva		;4228   ; las variables de la partida y la primera pantalla (p00:42FB)
	call 070e1h		;422b   ; el marcador entero (p01:70E1)
	call espejo		;422e   ; los patrones de los sprites en espejo, del banco 15 a la RAM D000 (p00:4AB1)
	call 00044h		;4231   ; BIOS ENASCR - Displays the screen
	call pon_lupin		;4234   ; Lupin en su sitio (p00:42D4)
	ld a,0ffh		;4237   ; C000 = FF: el turno, que empieza en el 0
	ld (0c000h),a		;4239   ; (C000)
	ld ix,0c08fh		;423c   ; el puntero de los temporizadores de los turnos
	ld (0c001h),ix		;4240

; ----------------------------------------------------------------------
; El bucle principal: tres turnos (C000 = 0, 1, 2) con un temporizador cada uno (C091, C093,
; C095). Cada vuelta lee el mando y busca el siguiente turno cuyo temporizador haya llegado a 0;
; lo recarga con su tabla (p00:4291) y salta a su rutina (p00:428B): 0 Lupin y la fase, 1 los
; enemigos, 2 nada.
; ----------------------------------------------------------------------
bucle_principal:
	ld hl,bucle_principal		;4244   ; la vuelta: cada turno vuelve aqui con su ret
	push hl			;4247   ; a la pila: el ret de cada turno vuelve al bucle
	call mando		;4248   ; cada vuelta
	ld ix,(0c001h)		;424b   ; el ultimo temporizador mirado
L_424F:
	inc ix		;424f   ; el temporizador siguiente...
	inc ix		;4251
	ld a,(0c000h)		;4253   ; ...y el turno siguiente (0, 1, 2 y vuelta)
	inc a			;4256
	cp 003h		;4257   ; hasta el 2
	jp c,L_4262		;4259
	ld a,000h		;425c   ; del 2, al 0
	ld ix,0c091h		;425e   ; del 2 se vuelve al primero, C091
L_4262:
	ld (0c000h),a		;4262
	ld a,(ix+000h)		;4265   ; ese temporizador aun no ha llegado a 0: el siguiente
	or (ix+001h)		;4268
	jp nz,L_424F		;426b   ; aun no: el siguiente turno
	ld (0c001h),ix		;426e   ; este es el turno: se apunta el temporizador...
	ld a,(0c000h)		;4272   ; ...y se recarga con lo que dice p00:4291 (cuadros, en big endian: 1, 0 y 1)
	ld hl,04291h		;4275
	call 070abh		;4278   ; la palabra del turno
	ld (ix+000h),h		;427b   ; en big endian: H primero
	ld (ix+001h),l		;427e
	ld a,(0c000h)		;4281   ; y se salta a la rutina del turno, de p00:428B
	ld hl,0428bh		;4284
	call 070abh		;4287   ; su rutina
	jp (hl)			;428a   ; a ella (vuelve a 4244h)

; ----------------------------------------------------------------------
; DATOS turnos_rutinas: Las tres rutinas de los turnos (p00:4284): Lupin,
;   enemigos, nada
;   0x428b..0x4291  (6 bytes)
DATA_turnos_rutinas:
	defb 080h,043h,0d9h,04ah,075h,047h	; 428b

; ----------------------------------------------------------------------
; DATOS turnos_cuadros: Los cuadros entre vuelta y vuelta de cada turno, en
;   big endian (p00:4275): 1, 0 y 1
;   0x4291..0x4297  (6 bytes)
DATA_turnos_cuadros:
	defb 000h,001h,000h,000h,000h,001h	; 4291

; ======================================================================
; CODIGO 0x4297..0x42f5  (94 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Sprites fuera (CLRSPR) y la RAM C000-CFFF a 0. p00:42A8 deja la tabla de sprites de C114 a E0.
; ----------------------------------------------------------------------
limpia_todo:
	call 00069h		;4297   ; BIOS CLRSPR - Initialises all sprites | CLRSPR
	ld hl,0c000h		;429a   ; C000-CFFF
	ld bc,01000h		;429d
llena_ceros:
	xor a			;42a0   ; BC bytes desde HL a 0
	ld (hl),a			;42a1
	inc hl			;42a2
	dec bc			;42a3
	ld a,c			;42a4
	or b			;42a5
	jr nz,llena_ceros		;42a6   ; hasta que BC llegue a 0
sprites_fuera:
	ld hl,0c114h		;42a8   ; los 6Ch bytes de los sprites de C114 (27 sprites x 4)...
	ld bc,0006ch		;42ab
	ld a,0e0h		;42ae   ; ...a E0: la Y que los deja fuera de la pantalla
	call llena		;42b0   ; (p00:5D0D)
	ret			;42b3

; ----------------------------------------------------------------------
; Las 32 KB de VRAM de 0000 y la RAM C000-DFFF a 0.
; ----------------------------------------------------------------------
limpia_vram:
	xor a			;42b4   ; BIGFIL: 32 KB de VRAM a 0
	ld hl,00000h		;42b5
	ld bc,08000h		;42b8   ; 32 KB
	call 0016bh		;42bb   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld bc,01fffh		;42be   ; y la RAM C000-DFFE
	ld hl,0c000h		;42c1
	jr llena_ceros		;42c4   ; a 0

; ----------------------------------------------------------------------
; Lee el mando a C04F (direccion 0-8) y C050 (botones, bits 0 y 1).
; ----------------------------------------------------------------------
mando:
	call lee_mando		;42c6   ; C = direccion, B = botones
	ld a,c			;42c9
	ld (0c04fh),a		;42ca   ; (C04F)
	ld a,b			;42cd
	and 003h		;42ce   ; los dos botones
	ld (0c050h),a		;42d0   ; (C050)
	ret			;42d3

; ----------------------------------------------------------------------
; Lupin (el tipo de sprite 0, direccion 0) en el hueco de sprites 0, en C100 con Y = 8;
; luego vuelca los atributos (p01:6F4F).
; ----------------------------------------------------------------------
pon_lupin:
	ld a,000h		;42d4   ; C038 = 0: el tipo de sprite de Lupin; C039 = 0: los primeros patrones de la VRAM
	ld (0c038h),a		;42d6
	ld (0c039h),a		;42d9
	ld a,000h		;42dc   ; C04D = 0: direccion
	ld (0c04dh),a		;42de
	ld a,000h		;42e1
	ld iy,0c100h		;42e3   ; IY = el sprite de Lupin
	call 06d6eh		;42e7   ; sus patrones y colores a la VRAM
	ld (iy+000h),008h		;42ea   ; Y = 8 y patron 0
	ld (iy+002h),000h		;42ee
vuelca_sprites:
	jp 06f4fh		;42f2   ; los atributos de C100-C17F a la VRAM (p01:6F4F)

; ----------------------------------------------------------------------
; DATOS resto_42F5: `ld a,1 / ld (0C058h),a / ret`; sin referencia: ningun
;   operando del codigo apunta aqui y el trazado no tiene puntos ciegos, asi
;   que ningun camino llega
;   0x42f5..0x42fb  (6 bytes)
DATA_resto_42F5:
	defb 03eh,001h,032h,058h,0c0h,0c9h	; 42f5

; ======================================================================
; CODIGO 0x42fb..0x4469  (366 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Las variables de una partida: tres vidas, C013 = 2 (p00:4842 monta la primera habitacion
; entrando por la izquierda), C034 = 0 y se ve la pagina 0.
; ----------------------------------------------------------------------
partida_nueva:
	ld a,003h		;42fb   ; C07F = 3: las vidas (los corazones de LIFE)
	ld (0c07fh),a		;42fd   ; (C07F)
	ld a,002h		;4300   ; C013 = 2: la orden para p00:4842: entrar en la habitacion de al lado
	ld (0c013h),a		;4302   ; (C013)
	ld a,000h		;4305   ; C034 = 0: la habitacion (p00:4880 la sube a 1)
	ld (0c034h),a		;4307
	ld bc,01f02h		;430a   ; R2 = 1Fh: se ve la pagina 0 de la VRAM
	call 00047h		;430d   ; BIOS WRTVDP - Writes data in the VDP-register
	jp cambia_habitacion		;4310   ; a montarla

; ----------------------------------------------------------------------
; Monta la habitacion C034 de la fase C036 (p01:78B8, 4 bytes por fase: banco, juego de losetas,
; base de las habitaciones). Descomprime el mapa a C660 (p01:6D00), guarda una copia de
; C600-C8FF en CA00 para los choques, pinta las 22 filas de losetas (p00:47BC) y pone la paleta.
; ----------------------------------------------------------------------
monta_habitacion:
	ld a,(0c036h)		;4313   ; 4 bytes por fase
	add a,a			;4316
	add a,a			;4317
	ld ix,078b8h		;4318   ; la tabla de las fases
	ld c,a			;431c
	ld b,000h		;431d
	add ix,bc		;431f   ; IX = la ficha de la fase
	ld a,(ix+000h)		;4321   ; el banco del mapa en 0xA000
	call pon_banco		;4324   ; a 0xA000
	ld a,(0c034h)		;4327   ; la habitacion + la base de la fase: su palabra en la tabla de A000
	add a,(ix+002h)		;432a   ; + la base
	ld hl,0a000h		;432d
	call 070abh		;4330   ; la palabra de esa habitacion
	ex de,hl			;4333   ; DE = el mapa comprimido
	ld hl,0c660h		;4334   ; descomprime a C660: 32 x 21 losetas (p01:6D00)
	call 06d00h		;4337
	ld hl,0c600h		;433a   ; la copia para los choques (CA00-CCFF)
	ld de,0ca00h		;433d
	ld bc,00300h		;4340   ; 300h bytes
	ldir		;4343
	ld a,(ix+001h)		;4345   ; la palabra del juego de losetas...
	ld hl,0a000h		;4348
	call 070abh		;434b   ; la palabra del juego de losetas
	ld (0c07bh),hl		;434e   ; ...a C07B: de donde p00:47F1 saca los dibujos
	ld hl,0c660h		;4351   ; pinta desde C660 en la VRAM 0C00 (linea 24)
	ld de,00c00h		;4354   ; desde la linea 24
	xor a			;4357   ; C058 = 0
	ld (0c058h),a		;4358
	call pinta_habitacion		;435b   ; pinta

; ----------------------------------------------------------------------
; La paleta de la fase (p01:7778): 15 colores de 2 bytes que van del color 1 al 15 por el
; puerto 0x9A (el 0 se queda negro).
; ----------------------------------------------------------------------
pon_paleta:
	ld a,(0c036h)		;435e
	ld hl,07778h		;4361
	call 070abh		;4364   ; la paleta de la fase
	ld bc,00110h		;4367   ; R16 = 1: empieza en el color 1
	call 00047h		;436a   ; BIOS WRTVDP - Writes data in the VDP-register | (WRTVDP)
	ld a,(00007h)		;436d   ; el puerto de datos del VDP de la BIOS (0007h) + 2 = el de la paleta
	add a,002h		;4370
	ld c,a			;4372   ; C = el puerto de la paleta
	ld b,00fh		;4373   ; 15 colores
L_4375:
	ld a,(hl)			;4375   ; RB (rojo y azul)
	out (c),a		;4376   ; al puerto
	inc hl			;4378
	ld a,(hl)			;4379   ; y 0G (verde)
	out (c),a		;437a
	inc hl			;437c
	djnz L_4375		;437d   ; los 15
	ret			;437f

; ----------------------------------------------------------------------
; El turno 0, cada cuadro: Lupin (mando, saltos, armas), los objetos de la habitacion, los atributos
; de los sprites a la VRAM, las vidas, lo especial de la fase 7 y los cambios de habitacion.
; ----------------------------------------------------------------------
turno_lupin:
	call lupin		;4380   ; Lupin: mando, movimiento y golpes
	call arma		;4383   ; el arma en uso (el disparo, el cohete, la bomba)
	call 06a3fh		;4386   ; los objetos de la habitacion (p01:6A3F)
	call 06b78h		;4389   ; la recarga que suelta un enemigo (p01:6B78)
	call 06f4fh		;438c   ; los atributos de los sprites a la VRAM
	call mira_vidas		;438f   ; sin vidas: GAME OVER (o, con la clave, se rellenan)
	call fase7_decorado		;4392   ; la fase 7: el decorado que cambia (p00:4399)
	call cambia_habitacion		;4395   ; el cambio de habitacion que pida C013
	ret			;4398

; ----------------------------------------------------------------------
; En la fase 7 (C036 = 6) algunas habitaciones cambian el decorado con el tiempo: de la 3 a la 8,
; p02:8C1C; de la 11 en adelante (menos la 19), p02:8C92; desde la 10 (menos la 19) C0E0 = 1 y los
; choques de Lupin miran otra caja (p01:6FAC).
; ----------------------------------------------------------------------
fase7_decorado:
	ld a,(0c036h)		;4399   ; solo en la fase 7
	cp 006h		;439c
	ret nz			;439e   ; las demas fases: nada
	ld a,(0c034h)		;439f
	cp 003h		;43a2   ; habitaciones 0-2: nada
	ret c			;43a4   ; (0-2)
	cp 009h		;43a5
	jr nc,L_43B1		;43a7   ; de la 9 en adelante
	call 08c1ch		;43a9   ; 3-8: p02:8C1C...
	xor a			;43ac   ; ...y C0E0 = 0
	ld (0c0e0h),a		;43ad
	ret			;43b0
L_43B1:
	ret z			;43b1   ; la 9: nada; la 10: solo C0E0 = 1
	cp 00ah		;43b2
	jr z,c0e0_a_1		;43b4   ; la 10
	cp 013h		;43b6   ; la 19: nada; las demas, p02:8C92 y C0E0 = 1
	ret z			;43b8   ; (13h)
	call 08c92h		;43b9   ; p02:8C92
c0e0_a_1:
	ld a,001h		;43bc   ; C0E0 = 1
	ld (0c0e0h),a		;43be
	ret			;43c1

; ----------------------------------------------------------------------
; Lupin cada cuadro (IY = C100, su sprite): la direccion del mando, lo que le pase (C051: bit 0
; tocado, 1 agarrado, 2 cayendo, 3 rebote, 4 subiendo), el salto, el arma, el paso, la
; animacion y los choques con los enemigos.
; ----------------------------------------------------------------------
lupin:
	ld iy,0c100h		;43c2
	ld bc,00000h		;43c6   ; C038/C039 = 0: el tipo de sprite de Lupin y su hueco en la VRAM
	ld (0c038h),bc		;43c9   ; (BC = 0)
	ld a,(0c04fh)		;43cd   ; la direccion del mando, la que se usa
	ld (0c04dh),a		;43d0
	ld a,(0c051h)		;43d3   ; C051 bit 3: el rebote al ser tocado...
	bit 3,a		;43d6   ; bit 3?
	jr z,L_43E5		;43d8   ; no
	ld a,001h		;43da   ; ...es un salto obligado (C050 = boton)...
	ld (0c050h),a		;43dc
	ld a,(iy+003h)		;43df   ; ...en la direccion que llevaba
	ld (0c04dh),a		;43e2
L_43E5:
	ld a,(0c051h)		;43e5   ; bit 2: cae
	bit 2,a		;43e8   ; bit 2?
	jp nz,cae		;43ea   ; cae (p00:4473)
	bit 4,a		;43ed   ; bit 4: sube
	jp nz,sube		;43ef   ; sube (p00:448C)
	call mira_si_cae		;43f2   ; el salto (p00:45FD) y su arco (p00:459A)
	call salto		;43f5
	call postura		;43f8   ; la postura y el impulso (p00:44B6)
	call anda		;43fb   ; andar: la direccion de C04D
	call cuadro_lupin		;43fe   ; el arma: elegirla, dispararla y su postura
	ld a,(0c051h)		;4401   ; C051 bit 1 (agarrado) se borra cada cuadro: quien agarra lo vuelve a poner
	and 0fdh		;4404   ; sin el bit 1
	ld (0c051h),a		;4406   ; (C051)
	ld iy,0c100h		;4409   ; los sprites de Lupin en su sitio (p01:6E69)
	call 06e69h		;440d
	ld a,(0c051h)		;4410   ; tocado (bit 0): el parpadeo
	and 001h		;4413   ; bit 0: tocado?
	jr nz,parpadeo		;4415   ; si: el parpadeo
	ret			;4417   ; no: hecho

; ----------------------------------------------------------------------
; Lupin tocado: parpadea (C059 bit 0, a cuadros alternos la Y E0 lo saca de la pantalla). La primera
; vez (C059 bit 7 a 0) quita una vida y pone 80 cuadros (C09B) de invulnerabilidad; al acabar,
; C051 y C059 vuelven a 0.
; ----------------------------------------------------------------------
parpadeo:
	xor a			;4418   ; C038 = 0 (Lupin)
	ld (0c038h),a		;4419
	ld iy,0c100h		;441c   ; IY = Lupin
	ld (iy+002h),000h		;4420   ; su patron 0
	ld a,(0c09bh)		;4424   ; la invulnerabilidad (C09B) aun corre?
	or a			;4427   ; la invulnerabilidad aun corre
	jr z,quita_vida		;4428
	ld a,(0c059h)		;442a   ; el parpadeo: C059 bit 0 cambia cada cuadro...
	and 001h		;442d   ; el bit 0...
	xor 001h		;442f   ; ...cambia
	push af			;4431
	or 080h		;4432   ; ...con el bit 7 puesto (ya se quito la vida)
	ld (0c059h),a		;4434   ; (C059)
	pop af			;4437
	ret nz			;4438   ; en los cuadros pares se ve
	ld a,0e0h		;4439   ; en los cuadros impares la Y del patron a E0: no se ve
	ld (iy+002h),a		;443b
	ret			;443e   ; hecho
quita_vida:
	ld a,(0c059h)		;443f   ; ya se quito la vida: ha acabado la invulnerabilidad
	bit 7,a		;4442   ; el bit 7: la vida ya quitada?
	jr nz,fin_parpadeo		;4444   ; si: fin del parpadeo
	ld a,050h		;4446   ; 80 cuadros de invulnerabilidad
	ld (0c09bh),a		;4448   ; (C09B)
	ld a,(0c07fh)		;444b   ; una vida menos...
	dec a			;444e
	ld (0c07fh),a		;444f   ; (C07F)
	call 0721ah		;4452   ; ...borra su corazon del marcador
	ld a,003h		;4455   ; la musica 19h (el golpe)
	call pon_banco		;4457   ; (A006: suena)
	ld a,019h		;445a
	call 0a006h		;445c
	jr parpadeo		;445f   ; y a parpadear
fin_parpadeo:
	xor a			;4461   ; C051 = 0 y C059 = 0: otra vez normal
	ld (0c051h),a		;4462   ; (C051)
	ld (0c059h),a		;4465   ; (C059)
	ret			;4468

; ----------------------------------------------------------------------
; DATOS resto_4469: `ld a,8 / ld (0C04Dh),a / call 6D6Eh / ret / ret`: Lupin
;   con la direccion 8; sin referencia: ningun operando del codigo apunta aqui
;   y el trazado no tiene puntos ciegos, asi que ningun camino llega
;   0x4469..0x4473  (10 bytes)
DATA_resto_4469:
	defb 03eh,008h,032h,04dh,0c0h,0cdh,06eh,06dh,0c9h,0c9h	; 4469  >.2M..nm..

; ======================================================================
; CODIGO 0x4473..0x452b  (184 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; C051 bit 2: Lupin cae 4 puntos por cuadro hasta salir por abajo; entonces C013 = 3 (p00:48D5).
; ----------------------------------------------------------------------
cae:
	ld a,(iy+000h)		;4473   ; Y + 4
	add a,004h		;4476   ; 4 puntos abajo
sube_o_baja:
	ld (iy+000h),a		;4478
	call 06e69h		;447b   ; sus sprites en su sitio
	call fuera_pantalla		;447e   ; se ha salido de la pantalla?
	ret nc			;4481   ; dentro: sigue
	xor a			;4482   ; si: C051 = 0 y C013 = 3, la caida (p00:4842)
	ld (0c051h),a		;4483
	ld a,003h		;4486
	ld (0c013h),a		;4488   ; (C013)
	ret			;448b
sube:
	ld a,(iy+000h)		;448c   ; C051 bit 4: Y - 4 cada cuadro
	sub 004h		;448f   ; 4 puntos arriba
	jr sube_o_baja		;4491

; ----------------------------------------------------------------------
; Sin vidas (C07F = 0): GAME OVER (p02:8AF0) y vuelta al principio sin el titulo (C0B9 = 10h). Con
; la clave de la pausa puesta (C0DD bit 1, p02:8E12) las vidas vuelven a 8.
; ----------------------------------------------------------------------
mira_vidas:
	ld a,(0c07fh)		;4493   ; quedan vidas?
	or a			;4496   ; 0: sin vidas
	ret nz			;4497   ; quedan
	ld a,(0c0ddh)		;4498   ; la clave de la pausa: C0DD bit 1
	and 002h		;449b
	jr z,game_over		;449d   ; sin la clave: GAME OVER
	ld a,008h		;449f   ; 8 vidas otra vez...
	ld (0c07fh),a		;44a1   ; (C07F)
	call 07201h		;44a4   ; ...y sus corazones en el marcador
	ret			;44a7
game_over:
	call 08af0h		;44a8   ; la escena de GAME OVER (p02:8AF0)
	ld sp,0f100h		;44ab   ; la pila de nuevo
	ld a,010h		;44ae   ; C0B9 = 10h: p02:8200 se salta la presentacion y va al CONTINUE
	ld (0c0b9h),a		;44b0   ; (C0B9)
	jp de_nuevo		;44b3   ; al bucle de arriba

; ----------------------------------------------------------------------
; La postura de Lupin segun el mando (p00:4534: 0 quieto, 3 derecha, 5 agachado, 7 izquierda) y su
; impulso: C00C cuenta los cuadros andando en la misma direccion (lo que sume p00:452B, hasta 28h;
; desde 17 corre, p00:46F5) y C00D el derrape al parar o dar la vuelta corriendo (C00C / 2 cuadros).
; ----------------------------------------------------------------------
postura:
	ld a,(0c04dh)		;44b6   ; la direccion del mando...
	and 00fh		;44b9   ; (0-8)
	ld c,a			;44bb
	ld b,000h		;44bc
	ld hl,04534h		;44be   ; ...a postura con la tabla de p00:4534
	add hl,bc			;44c1
	ld a,(hl)			;44c2   ; la postura de esa direccion
	cp (iy+003h)		;44c3   ; la misma que lleva (IY+3): sigue andando
	jr z,sigue_andando		;44c6   ; si: sigue andando
	or a			;44c8   ; 0: parar
	jr z,$+116		;44c9   ; (453D)
	cp 005h		;44cb   ; 5: agacharse
	jp z,agacharse		;44cd   ; (4579)
	ld a,(0c00ch)		;44d0   ; dar la vuelta despacio (C00C < 17): en el acto
	cp 011h		;44d3
	jr c,da_la_vuelta		;44d5   ; rapido: el derrape
	ld a,(0c00dh)		;44d7   ; corriendo: el derrape, C00D = C00C / 2 la primera vez...
	or a			;44da
	jr nz,derrapa		;44db   ; ya derrapando
	call mitad_c00c		;44dd   ; la primera vez: C00C / 2
derrapa:
	sub 002h		;44e0   ; ...y de dos en dos hasta 0
	jr z,da_la_vuelta		;44e2   ; a 0: da la vuelta
	jr nc,guarda_derrape		;44e4   ; aun derrapa
da_la_vuelta:
	ld a,001h		;44e6   ; C054 = 1: hay que cambiar los patrones de Lupin
	ld (0c054h),a		;44e8   ; (C054)
	ld a,(iy+003h)		;44eb   ; estaba agachado (5)?
	cp 005h		;44ee
	jr nz,postura_nueva		;44f0
	ld a,(iy+000h)		;44f2   ; se levanta: Y - 6
	sub 006h		;44f5   ; 6 puntos arriba
	ld (iy+000h),a		;44f7
postura_nueva:
	ld a,(0c04fh)		;44fa   ; la postura = la direccion del mando (C04F), tambien a C04E
	ld (iy+003h),a		;44fd   ; (IY+3)
	ld (0c04eh),a		;4500   ; (C04E)
	ld a,000h		;4503   ; C00C = 0: sin impulso
	ld (0c00ch),a		;4505   ; (C00C)
guarda_derrape:
	ld (0c00dh),a		;4508   ; C00D = lo que quede de derrape
	ld a,(iy+003h)		;450b   ; y C04D = la postura
	ld (0c04dh),a		;450e   ; (C04D)
	ret			;4511   ; hecho

; ----------------------------------------------------------------------
; Misma postura: C00C + la velocidad de p00:452B (0 quieto o agachado, 1 andando), hasta 28h.
; ----------------------------------------------------------------------
sigue_andando:
	ld hl,0452bh		;4512   ; la tabla de las velocidades
	ld c,a			;4515
	ld b,000h		;4516
	add hl,bc			;4518
	ld c,(hl)			;4519   ; la de esta direccion
	ld a,(0c00ch)		;451a   ; C00C + eso...
	add a,c			;451d   ; C = la velocidad de la direccion
	cp 029h		;451e   ; ...mientras no pase de 28h
	jr nc,L_4525		;4520   ; ya en 28h: no sube
	ld (0c00ch),a		;4522   ; (C00C)
L_4525:
	ld a,000h		;4525   ; sin derrape
	ld (0c00dh),a		;4527   ; (C00D)
	ret			;452a

; ----------------------------------------------------------------------
; DATOS velocidad_andar: Lo que suma C00C por direccion del mando (p00:4512):
;   0 quieto o agachado, 1 andando
;   0x452b..0x4534  (9 bytes)
DATA_velocidad_andar:
	defb 000h,000h,001h,001h,001h,000h,001h,001h,001h	; 452b  .........

; ----------------------------------------------------------------------
; DATOS postura_mando: La postura por direccion del mando (p00:44BE): 0
;   quieto, 3 derecha, 5 agachado, 7 izquierda
;   0x4534..0x453d  (9 bytes)
DATA_postura_mando:
	defb 000h,000h,003h,003h,005h,005h,005h,007h,007h	; 4534  .........

; ======================================================================
; CODIGO 0x453d..0x45ac  (111 bytes)
; ======================================================================


para:
	ld a,(0c00ch)		;453d   ; despacio (C00C < 17): para en el acto
	cp 011h		;4540
	jr c,parado		;4542   ; despacio: quieto ya
	ld a,(0c00dh)		;4544   ; corriendo: el derrape, C00D = C00C / 2 la primera vez
	or a			;4547
	jr nz,L_454D		;4548
	call mitad_c00c		;454a   ; la primera vez
L_454D:
	dec a			;454d   ; un cuadro menos de derrape
	jr nz,derrapando		;454e   ; aun derrapa
parado:
	ld a,001h		;4550   ; C054 = 1: cambiar los patrones
	ld (0c054h),a		;4552   ; (C054)
	ld a,(iy+003h)		;4555   ; estaba agachado: se levanta 6 puntos
	cp 005h		;4558
	jr nz,quieto		;455a   ; no estaba agachado
	ld a,(iy+000h)		;455c
	sub 006h		;455f   ; Y - 6
	ld (iy+000h),a		;4561
quieto:
	ld bc,00000h		;4564   ; postura 0, C00C = C00D = 0
	ld (iy+003h),c		;4567   ; (IY+3 = 0)
	ld (0c00ch),bc		;456a   ; (C00C, C00D)
	ret			;456e
derrapando:
	ld (0c00dh),a		;456f   ; C00D = el derrape que queda; C04D = la postura
	ld a,(iy+003h)		;4572   ; la postura...
	ld (0c04dh),a		;4575   ; ...a C04D
	ret			;4578

; ----------------------------------------------------------------------
; Agacharse (direccion 5, abajo): sin saltar, postura 5, sin impulso y la Y 6 puntos mas abajo.
; ----------------------------------------------------------------------
agacharse:
	ld a,(0c053h)		;4579   ; saltando (C053 <> 0): no
	or a			;457c
	ret nz			;457d   ; en un salto no
	ld (iy+003h),005h		;457e   ; postura 5: agachado
	ld a,001h		;4582   ; C054 = 1
	ld (0c054h),a		;4584   ; (C054)
	xor a			;4587   ; C00C = 0
	ld (0c00ch),a		;4588   ; (C00C)
	ld a,(iy+000h)		;458b   ; Y + 6
	add a,006h		;458e
	ld (iy+000h),a		;4590   ; (IY+0)
	ret			;4593
mitad_c00c:
	ld a,(0c00ch)		;4594   ; A = C00C / 2
	srl a		;4597   ; la mitad
	ret			;4599

; ----------------------------------------------------------------------
; El salto, segun la fase de C053 (tabla de p00:45AC): 0 en el suelo (p00:466A), 1 sube con el boton
; pulsado (45B6), 2 sigue subiendo y frena (4697), 3 cae (461C), 4 espera a soltar el boton (46AD).
; C00E es el cuadro dentro de la fase. Con C0DD bit 0 (nadie lo pone: restos de pruebas) Lupin se
; mueve sin mirar paredes (p01:6BE8).
; ----------------------------------------------------------------------
salto:
	ld a,(0c0ddh)		;459a   ; C0DD bit 0: el modo de pruebas que nadie enciende
	and 001h		;459d
	jp nz,06be8h		;459f   ; (p01:6BE8)
	ld a,(0c053h)		;45a2   ; la fase del salto
	ld hl,045ach		;45a5   ; su rutina en p00:45AC
	call 070abh		;45a8
	jp (hl)			;45ab   ; a ella

; ----------------------------------------------------------------------
; DATOS salto_rutinas: Las 5 fases del salto (p00:45A5)
;   0x45ac..0x45b6  (10 bytes)
DATA_salto_rutinas:
	defb 06ah,046h,0b6h,045h,097h,046h,01ch,046h,0adh,046h	; 45ac  jF.E.F.F.F

; ======================================================================
; CODIGO 0x45b6..0x46b8  (258 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; C053 = 1: sube mientras se tenga el boton, lo que diga p00:46B8 para el cuadro C00E; al soltarlo o
; a los 14 cuadros pasa a la fase 2 con C00E = 12.
; ----------------------------------------------------------------------
salto_sube:
	ld a,(0c050h)		;45b6   ; se ha soltado el boton: a la fase 2
	and 001h		;45b9   ; (bit 0)
	jr z,a_fase2		;45bb   ; suelto
	ld a,(0c00eh)		;45bd   ; C00E + 1
	inc a			;45c0
	ld (0c00eh),a		;45c1   ; (C00E)
	cp 00eh		;45c4   ; a partir de 14 cuadros, la fase 2
	jr nc,a_fase2		;45c6   ; ya 14
salto_paso:
	ld c,a			;45c8   ; lo que sube en este cuadro (p00:46B8)
	ld b,000h		;45c9
	ld hl,046b8h		;45cb   ; la tabla de la subida
	add hl,bc			;45ce
	ld a,(iy+000h)		;45cf
	sub (hl)			;45d2   ; Y - eso
	ld c,a			;45d3   ; C = la Y nueva
	ld b,(iy+001h)		;45d4   ; B = la X
	push hl			;45d7
	call 06f60h		;45d8   ; choca con el techo? (p01:6F60: Z = si)
	pop hl			;45db   ; HL a la tabla
	ld c,(hl)			;45dc   ; C = lo que sube
	jr nz,salto_y		;45dd   ; libre: sube
	ld a,(iy+000h)		;45df   ; choca: la cabeza justo bajo el techo (Y - 7 multiplo de 8)...
	sub 007h		;45e2   ; (Y - 7) & 7
	and 007h		;45e4
	jp z,a_caer		;45e6   ; ...ya pegada: a caer (p00:46A3)
	ld c,a			;45e9   ; lo que falta para pegarse
salto_y:
	ld a,(iy+000h)		;45ea   ; Y - lo que toque
	sub c			;45ed
	ld (iy+000h),a		;45ee   ; la Y
	ret			;45f1   ; hecho
a_fase2:
	ld a,002h		;45f2   ; C053 = 2 y C00E = 12
	ld (0c053h),a		;45f4   ; (C053)
	ld a,00ch		;45f7   ; 12 (C00E): la tabla sigue desde ahi
	ld (0c00eh),a		;45f9
	ret			;45fc   ; hecho

; ----------------------------------------------------------------------
; En el suelo, quieto o andando: si debajo no hay suelo (p00:4755 con p00:46D2), a caer (C053 = 3).
; Agarrado (C051 bit 1), saltando o agachado no se mira.
; ----------------------------------------------------------------------
mira_si_cae:
	ld a,(0c051h)		;45fd   ; agarrado: no
	and 002h		;4600
	ret nz			;4602   ; agarrado: no
	ld a,(0c053h)		;4603   ; ya en un salto
	and 003h		;4606   ; el salto en marcha?
	ret nz			;4608   ; si: no
	ld a,(iy+003h)		;4609   ; agachado: no
	cp 005h		;460c
	ret z			;460e   ; agachado
	ld hl,046d2h		;460f   ; suelo justo debajo? (p00:4755, Z = si)
	call mira_suelo		;4612   ; (tabla p00:46D2: 1 punto)
	ret z			;4615   ; si: sigue en el suelo
	ld a,003h		;4616   ; no: C053 = 3, a caer
	ld (0c053h),a		;4618   ; (C053 = 3)
	ret			;461b

; ----------------------------------------------------------------------
; C053 = 3: cae con la velocidad de p00:46D1 para el cuadro C00E (hasta 20) hasta tocar suelo.
; Agarrado, se queda donde este (C053 = 0).
; ----------------------------------------------------------------------
salto_cae:
	ld a,(0c051h)		;461c   ; agarrado: se acaba
	and 002h		;461f
	jp nz,salto_cero		;4621   ; agarrado
	ld a,(0c00eh)		;4624   ; C00E + 1 hasta 20
	inc a			;4627
	cp 014h		;4628   ; hasta 20
	jr nc,L_462F		;462a
	ld (0c00eh),a		;462c   ; (C00E)
L_462F:
	ld c,a			;462f   ; lo que baja en este cuadro
	ld b,000h		;4630
	ld hl,046d1h		;4632   ; la tabla de la caida
	add hl,bc			;4635
	call mira_suelo		;4636   ; suelo? (Z: justo encima: aterriza)
	jr z,aterriza		;4639   ; justo encima: aterriza
	ld a,c			;463b   ; Y + lo que baja (o lo que falte para pegarse al suelo)
	add a,(iy+000h)		;463c
	cp 0b8h		;463f   ; entre B8h y C7h: se ha caido por abajo (p00:4731, C013 = 3)
	jr c,pon_y		;4641   ; por arriba: la Y sin mas
	cp 0c8h		;4643
	jp c,sale_abajo		;4645   ; (C013 = 3)
pon_y:
	ld (iy+000h),a		;4648   ; la Y nueva
	ret			;464b
aterriza:
	ld a,004h		;464c   ; C053 = 4 (espera a soltar el boton), C00E = 0
	ld (0c053h),a		;464e   ; (C053 = 4)
	ld a,000h		;4651
	ld (0c00eh),a		;4653   ; (C00E)
	ld a,001h		;4656   ; C054 = 1: cambiar los patrones
	ld (0c054h),a		;4658   ; (C054)
	ld a,(0c04eh)		;465b   ; la postura de antes del salto (C04E)
	ld (iy+003h),a		;465e   ; postura
	ld a,(0c051h)		;4661   ; C051 bit 3 (el rebote) a 0
	and 0f7h		;4664   ; sin el bit 3
	ld (0c051h),a		;4666
	ret			;4669

; ----------------------------------------------------------------------
; C053 = 0: con el boton A (C050 bit 0) empieza el salto: C053 = 1 y C00E = 0, o FF si va
; corriendo (C00C = 40): un cuadro mas de subida.
; ----------------------------------------------------------------------
salta:
	ld a,(0c050h)		;466a   ; el boton A?
	and 001h		;466d
	ret z			;466f   ; no: nada
	ld a,001h		;4670   ; C053 = 1: sube
	ld (0c053h),a		;4672   ; (C053)
	ld a,(0c00ch)		;4675   ; C00E = 0, o FF si va corriendo al maximo
	cp 028h		;4678   ; corriendo a tope (28h)?
	ld a,000h		;467a
	jr c,L_4680		;467c
	ld a,0ffh		;467e   ; si: FF, un cuadro mas
L_4680:
	ld (0c00eh),a		;4680   ; (C00E)
	ld a,001h		;4683   ; C054 = 1
	ld (0c054h),a		;4685
	ld a,(iy+003h)		;4688   ; agachado: se levanta 6 puntos
	cp 005h		;468b
	ret nz			;468d   ; de pie: hecho
	ld a,(iy+000h)		;468e
	sub 006h		;4691   ; 6 arriba
	ld (iy+000h),a		;4693
	ret			;4696

; ----------------------------------------------------------------------
; C053 = 2: sigue con la tabla de p00:46B8 (C00E hasta 21); luego, a caer.
; ----------------------------------------------------------------------
salto_frena:
	ld a,(0c00eh)		;4697   ; C00E + 1
	inc a			;469a
	ld (0c00eh),a		;469b   ; (C00E)
	cp 016h		;469e   ; menos de 22: sigue subiendo con la tabla
	jp c,salto_paso		;46a0   ; sigue
a_caer:
	xor a			;46a3   ; C00E = 0 y C053 = 3: cae
	ld (0c00eh),a		;46a4
	ld a,003h		;46a7
	ld (0c053h),a		;46a9   ; (C053)
	ret			;46ac
espera_soltar:
	ld a,(0c050h)		;46ad   ; C053 = 4 hasta soltar el boton
	and 001h		;46b0
	ret nz			;46b2   ; aun pulsado: espera
salto_cero:
	xor a			;46b3   ; C053 = 0: en el suelo
	ld (0c053h),a		;46b4   ; (C053 = 0)
	ret			;46b7

; ----------------------------------------------------------------------
; DATOS salto_sube: Lo que sube Lupin en cada cuadro del salto (p00:45CB, C00E
;   de 0 a 24)
;   0x46b8..0x46d1  (25 bytes)
DATA_salto_sube:
	defb 004h,006h,006h,006h,006h,004h,004h,004h,004h,003h,003h,003h,003h,002h,002h,002h	; 46b8  ................
	defb 002h,001h,001h,001h,001h,000h,001h,000h,001h	; 46c8  .........

; ----------------------------------------------------------------------
; DATOS salto_baja: Lo que baja en cada cuadro de la caida (p00:4632); 46D2 es
;   el punto que mira p00:460F
;   0x46d1..0x46ea  (25 bytes)
DATA_salto_baja:
	defb 000h,001h,001h,001h,001h,002h,002h,002h,002h,003h,003h,003h,003h,004h,004h,004h	; 46d1  ................
	defb 004h,006h,006h,006h,006h,006h,006h,006h,006h	; 46e1  .........

; ======================================================================
; CODIGO 0x46ea..0x4743  (89 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Andar: el paso de la direccion (p00:4743, la palabra de cada direccion: H = dX, L = 0) si no choca
; (p01:6F60); corriendo (C00C >= 17 sin derrape) el paso es doble.
; Al llegar a un borde de la pantalla, C013 pide la habitacion de al lado (1 izquierda, 2 derecha)
; o la caida (3).
; ----------------------------------------------------------------------
anda:
	ld a,(0c04dh)		;46ea   ; la direccion
	and 00fh		;46ed   ; la direccion 0-8
	ld hl,04743h		;46ef   ; H = dX (1 a la derecha, -1 a la izquierda)
	call 070abh		;46f2   ; HL = la palabra (p01:70AB)
	ld a,(0c00ch)		;46f5   ; corriendo (C00C >= 17) y sin derrape (C00D = 0): el paso doble
	cp 011h		;46f8   ; C00C < 17: andando
	jr c,paso		;46fa
	nop			;46fc   ; (tres nop: restos de algo quitado)
	nop			;46fd
	nop			;46fe
	ld a,(0c00dh)		;46ff
	or a			;4702
	jr nz,paso		;4703   ; derrapando: el paso normal
	sla h		;4705   ; dX x 2
	sla l		;4707
paso:
	ld a,(iy+001h)		;4709   ; X + dX
	add a,h			;470c   ; X + dX
	cp 0f8h		;470d   ; a partir de F8h: se ha salido por la izquierda
	jp nc,sale_izquierda		;470f   ; (FFh-F8h: por la izquierda)
	cp 0f0h		;4712   ; de F0h a F7h: por la derecha
	jp nc,sale_derecha		;4714   ; (F0h-F7h: por la derecha)
	add a,l			;4717   ; choca? (p01:6F60, Z = si)
	ld b,a			;4718
	ld c,(iy+000h)		;4719   ; C = la Y
	push hl			;471c
	call 06f60h		;471d   ; choca? (p01:6F60)
	pop hl			;4720
	jr nz,pon_x		;4721   ; libre: se mueve
	ld a,000h		;4723   ; choca: sin impulso (C00C = 0) y no se mueve
	ld (0c00ch),a		;4725   ; sin impulso
	ld h,a			;4728   ; H = 0: no se mueve
pon_x:
	ld a,(iy+001h)		;4729   ; la X nueva
	add a,h			;472c   ; X + dX
	ld (iy+001h),a		;472d
	ret			;4730
sale_abajo:
	ld a,003h		;4731   ; C013 = 3: se cae de la habitacion
	ld (0c013h),a		;4733   ; (C013)
	ret			;4736
sale_izquierda:
	ld a,001h		;4737   ; C013 = 1: la habitacion de la izquierda
	ld (0c013h),a		;4739   ; (C013)
	ret			;473c
sale_derecha:
	ld a,002h		;473d   ; C013 = 2: la de la derecha
	ld (0c013h),a		;473f   ; (C013)
	ret			;4742

; ----------------------------------------------------------------------
; DATOS paso_lupin: dX por direccion del mando (p00:46EF; la palabra: L = 0, H
;   = 1 o FF)
;   0x4743..0x4755  (18 bytes)
DATA_paso_lupin:
	defb 000h,000h,000h,000h,000h,001h,000h,001h,000h,001h,000h,000h,000h,0ffh,000h,0ffh	; 4743  ................
	defb 000h,0ffh	; 4753

; ======================================================================
; CODIGO 0x4755..0x4839  (228 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Mira el suelo con la Y + (HL) (p01:6F60). Libre: NZ y C = (HL). Choca: C = lo que falta para que
; Lupin quede justo encima (7 - Y & 7), con Z si ya lo esta.
; ----------------------------------------------------------------------
mira_suelo:
	push hl			;4755
	ld a,(hl)			;4756   ; la Y + lo de la tabla
	add a,(iy+000h)		;4757   ; Y + el byte de la tabla
	add a,000h		;475a
	ld c,a			;475c
	ld b,(iy+001h)		;475d   ; con la X de ahora
	call 06f60h		;4760   ; choca? (p01:6F60)
	pop hl			;4763
	jp nz,no_cabe		;4764   ; libre
	ld a,(iy+000h)		;4767   ; choca: C = 7 - (Y & 7); Z si es 0
	ld c,a			;476a
	ld a,007h		;476b
	sub c			;476d
	and 007h		;476e   ; lo que falta para el borde de la loseta
	ld c,a			;4770
	ret			;4771   ; Z si ya esta justo encima
no_cabe:
	ld c,(hl)			;4772   ; libre: C = el byte de la tabla, NZ
	inc a			;4773   ; NZ
	ret			;4774
turno_nada:
	ret			;4775   ; el turno 2 no hace nada

; ----------------------------------------------------------------------
; El chicle: su fase (p00:5DAF) y, si su cuadro cambio (C054 = 1), sus patrones al hueco 1.
; ----------------------------------------------------------------------
arma:
	call arma_lupin		;4776   ; el chicle (p00:5DAF)
	call paso_anda		;4779   ; la animacion de andar
	ld a,(0c054h)		;477c   ; ha cambiado el cuadro del globo?
	and 001h		;477f
	ret z			;4781   ; no
	ld a,001h		;4782   ; C039 = 1: el hueco del globo...
	ld (0c039h),a		;4784
	call 06d6eh		;4787   ; ...los del globo (C038 = el tipo del chicle)
	xor a			;478a   ; C054 = 0
	ld (0c054h),a		;478b   ; (C054)
	ret			;478e

; ----------------------------------------------------------------------
; La animacion de andar: con Lupin a la vista y sin usar el arma (C056 < 7 y C043 <> 3), C05D
; cuenta los pasos y cada dos mueve la Y un punto arriba y abajo (el balanceo).
; ----------------------------------------------------------------------
paso_anda:
	ld a,(iy+000h)		;478f   ; fuera de la pantalla: nada
	cp 0e0h		;4792   ; Y = E0: fuera
	ret z			;4794
	ld a,(0c056h)		;4795   ; usando el arma: nada
	cp 007h		;4798
	ret nc			;479a   ; (C056 < 7: el chicle en marcha)
	ld a,(0c043h)		;479b   ; con el arma 3: nada
	cp 003h		;479e
	ret z			;47a0   ; (arma 3)
	ld a,(0c05dh)		;47a1   ; C05D + 1
	inc a			;47a4
	ld (0c05dh),a		;47a5   ; (C05D)
	and 001h		;47a8   ; cada dos cuadros...
	ret z			;47aa   ; en los pares nada
	ld a,(0c05dh)		;47ab   ; ...sube (Y - 2 + 1) o baja (Y + 1) segun el bit 1
	and 002h		;47ae
	jr z,L_47B8		;47b0   ; bit 1 a 0: baja
	dec (iy+000h)		;47b2   ; Y - 2...
	dec (iy+000h)		;47b5
L_47B8:
	inc (iy+000h)		;47b8   ; ...+ 1
	ret			;47bb

; ----------------------------------------------------------------------
; Pinta 22 filas de 32 losetas desde HL en la VRAM desde DE (0x80 por linea): cada fila se arma
; en C200 (8 lineas de 128 bytes) y va de un golpe con LDIRVM.
; ----------------------------------------------------------------------
pinta_habitacion:
	ld a,016h		;47bc   ; 22 filas
	ld (0c003h),a		;47be   ; (C003: las filas)
pinta_fila:
	ld a,020h		;47c1   ; 32 losetas por fila
	ld (0c004h),a		;47c3   ; (C004: las columnas)
	push de			;47c6
	ld de,0c200h		;47c7   ; la fila se arma en C200
L_47CA:
	call pinta_loseta		;47ca   ; una loseta (p00:47F1)
	inc hl			;47cd   ; la loseta siguiente del mapa
	inc de			;47ce   ; la siguiente, 4 bytes mas alla
	inc de			;47cf
	inc de			;47d0
	inc de			;47d1
	ld a,(0c004h)		;47d2   ; una columna menos
	dec a			;47d5
	ld (0c004h),a		;47d6
	jp nz,L_47CA		;47d9   ; la siguiente
	pop de			;47dc
	call fila_a_vram		;47dd   ; la fila a la VRAM (1 KB)
	ex de,hl			;47e0   ; DE + 400h: la siguiente fila de la VRAM
	ld bc,00400h		;47e1
	add hl,bc			;47e4
	ex de,hl			;47e5
	ld a,(0c003h)		;47e6   ; una fila menos
	dec a			;47e9
	ld (0c003h),a		;47ea
	jp nz,pinta_fila		;47ed   ; la siguiente fila
	ret			;47f0

; ----------------------------------------------------------------------
; Copia la loseta (HL) del juego de C07B (32 bytes: 8 lineas de 4) a DE, de 0x80 en 0x80.
; ----------------------------------------------------------------------
pinta_loseta:
	push hl			;47f1
	push de			;47f2
	ld c,(hl)			;47f3   ; BC = loseta x 32
	ld b,000h		;47f4   ; la loseta (0-7Fh)...
	sla c		;47f6   ; ...x 32 (5 desplazamientos)
	rl b		;47f8
	sla c		;47fa
	rl b		;47fc
	sla c		;47fe
	rl b		;4800
	sla c		;4802
	rl b		;4804
	sla c		;4806
	rl b		;4808
	ld hl,(0c07bh)		;480a   ; HL = C07B + eso
	add hl,bc			;480d
	ld a,008h		;480e   ; 8 lineas
	ld (0c005h),a		;4810   ; (C005: las lineas)
L_4813:
	ld bc,00004h		;4813   ; 4 bytes (8 puntos)...
	ldir		;4816   ; 4 bytes de la linea
	ld bc,0007ch		;4818   ; ...y DE a la linea siguiente (+80h)
	ex de,hl			;481b   ; DE + 7Ch: la linea siguiente de la fila
	add hl,bc			;481c
	ex de,hl			;481d
	ld a,(0c005h)		;481e
	dec a			;4821
	ld (0c005h),a		;4822
	jp nz,L_4813		;4825   ; las 8
	pop de			;4828
	pop hl			;4829
	ret			;482a

; ----------------------------------------------------------------------
; Pasa la fila de C200 (400h bytes) a la VRAM en DE.
; ----------------------------------------------------------------------
fila_a_vram:
	push hl			;482b
	push de			;482c
	ld hl,0c200h		;482d   ; la fila armada
	ld bc,00400h		;4830
	call 0005ch		;4833   ; BIOS LDIRVM - Block transfers to VRAM from memory | LDIRVM
	pop de			;4836
	pop hl			;4837
	ret			;4838

; ----------------------------------------------------------------------
; DATOS por6_sin_uso: `push hl / ld h,b / ld l,c / add hl,bc / add hl,hl / ld
;   b,h / ld c,l / pop hl / ret`: BC x 6; sin referencia: ningun operando del
;   codigo apunta aqui y el trazado no tiene puntos ciegos, asi que ningun
;   camino llega
;   0x4839..0x4842  (9 bytes)
DATA_por6_sin_uso:
	defb 0e5h,060h,069h,009h,029h,044h,04dh,0e1h,0c9h	; 4839  .`i.)DM..

; ======================================================================
; CODIGO 0x4842..0x484c  (10 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Lo que pida C013 (tabla de p00:484C): 0 nada, 1 la habitacion de la izquierda, 2 la de la
; derecha, 3 Lupin se ha caido por abajo, 4 fase superada, 5 la siguiente del laberinto de la
; fase 7 (p00:48B1).
; ----------------------------------------------------------------------
cambia_habitacion:
	ld a,(0c013h)		;4842   ; la orden
	ld hl,0484ch		;4845
	call 070abh		;4848   ; su rutina en p00:484C
	jp (hl)			;484b   ; a ella

; ----------------------------------------------------------------------
; DATOS habitacion_rutinas: Las 6 ordenes de C013 (p00:4845)
;   0x484c..0x4858  (12 bytes)
DATA_habitacion_rutinas:
	defb 00eh,049h,058h,048h,080h,048h,0d5h,048h,0d0h,048h,0b1h,048h	; 484c  .IXH.H.H.H.H

; ======================================================================
; CODIGO 0x4858..0x493f  (231 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La habitacion de la izquierda (C034 - 1; de la 1 no se sale), con Lupin en X = E8h.
; ----------------------------------------------------------------------
a_la_izquierda:
	ld a,(0c034h)		;4858   ; C034 - 1
	dec a			;485b
	ret z			;485c   ; de la 1 no se sale
	ld (0c034h),a		;485d
	cp 009h		;4860   ; la 9 de la fase 7: la musica 5
	jr nz,entra_derecha		;4862   ; no es la 9: entra
	ld a,(0c036h)		;4864
	cp 006h		;4867   ; solo en la fase 7
	jr nz,entra_derecha		;4869
	ld a,003h		;486b
	call pon_banco		;486d
	ld a,005h		;4870
	call 0a006h		;4872   ; (A006)
entra_derecha:
	ld a,0e8h		;4875   ; Lupin en el borde derecho
	ld (0c101h),a		;4877   ; (C101 = E8h)
	call laberinto_fase7		;487a   ; el laberinto de la fase 7 (p00:490F)
	jp monta_todo		;487d

; ----------------------------------------------------------------------
; La habitacion de la derecha (C034 + 1, hasta la ultima de p00:493F), con Lupin en X = 0.
; ----------------------------------------------------------------------
a_la_derecha:
	ld a,(0c036h)		;4880   ; la tabla de p00:493F: la ultima habitacion + 1 de cada fase
	ld c,a			;4883
	ld b,000h		;4884
	ld hl,0493fh		;4886   ; la tabla de habitaciones por fase
	add hl,bc			;4889
	ld a,(0c034h)		;488a   ; C034 + 1
	inc a			;488d
	cp (hl)			;488e   ; pasada la ultima: no se sale
	ret nc			;488f   ; no hay mas: no se sale
	ld (0c034h),a		;4890   ; (C034)
	cp 00ah		;4893   ; la 10 de la fase 7: la musica 7
	jr nz,entra_izquierda		;4895   ; no es la 10
	ld a,(0c036h)		;4897
	cp 006h		;489a
	jr nz,entra_izquierda		;489c
	ld a,003h		;489e
	call pon_banco		;48a0
	ld a,007h		;48a3
	call 0a006h		;48a5   ; (A006)
entra_izquierda:
	xor a			;48a8   ; Lupin en el borde izquierdo
	ld (0c101h),a		;48a9   ; (C101 = 0)
	call laberinto_fase7		;48ac
	jr monta_todo		;48af

; ----------------------------------------------------------------------
; C013 = 5 (p01:6FCD, una loseta de las que llevan a otra habitacion en la fase 7): la habitacion
; siguiente, hasta la 19, con Lupin en Y = 77h y X = 10h (impares) o E0h (pares).
; ----------------------------------------------------------------------
laberinto:
	ld a,(0c034h)		;48b1   ; C034 + 1, hasta 13h
	inc a			;48b4
	cp 014h		;48b5   ; hasta 13h
	ret nc			;48b7
	ld (0c034h),a		;48b8   ; (C034)
	and 001h		;48bb   ; las impares por la izquierda, las pares por la derecha
	ld a,010h		;48bd   ; impares: X = 10h
	jr z,L_48C3		;48bf
	ld a,0e0h		;48c1   ; pares: X = E0h
L_48C3:
	ld (0c101h),a		;48c3   ; (C101)
	ld a,077h		;48c6   ; Y = 77h
	ld (0c100h),a		;48c8
	call 08c87h		;48cb   ; p02:8C87: C0B1 = 1, C0B2 = 0
	jr monta_todo		;48ce
fase_superada:
	call siguiente_fase		;48d0   ; la escena y la fase siguiente (p00:4946)
	jr monta_todo		;48d3

; ----------------------------------------------------------------------
; Lupin se ha caido por abajo: en las fases 1-6 (y en la 7 antes de la habitacion 10) acaba en la
; celda (p00:5F6A, la fase 9); en el laberinto de la 7 vuelve a la habitacion 10.
; ----------------------------------------------------------------------
se_cae:
	call laberinto_fase7		;48d5   ; p00:490F: acarreo si no es el laberinto
	jr nc,monta_todo		;48d8   ; el laberinto: otra vez la habitacion
	call a_la_celda		;48da   ; la celda

; ----------------------------------------------------------------------
; Monta la habitacion nueva con la pantalla apagada: sprites fuera, el mapa y la paleta (p00:4313),
; el arma del marcador, los enemigos de la habitacion, lo que cambia con el tiempo y donde vuelve
; Lupin si lo tocan (C07D).
; ----------------------------------------------------------------------
monta_todo:
	call 00041h		;48dd   ; BIOS DISSCR - Inhibits the screen display | pantalla apagada
	call sprites_fuera		;48e0   ; sprites fuera
	call monta_habitacion		;48e3   ; el mapa y la paleta
	call 07131h		;48e6   ; el arma elegida en el marcador
	ld a,000h		;48e9   ; C013 = 0: hecho
	ld (0c013h),a		;48eb   ; (C013)
	call limpia_enemigos		;48ee   ; las variables de los enemigos a 0
	call enemigos_habitacion		;48f1   ; los 5 tipos de enemigo de la habitacion (C046)
	call 00044h		;48f4   ; BIOS ENASCR - Displays the screen | pantalla encendida
	call temporizador_hab		;48f7   ; el temporizador de la habitacion (C0A3)
	call c102_cero		;48fa   ; C102 = 0
	call fase7_tiempo		;48fd   ; la fase 7: lo que cambia con el tiempo
	ld bc,(0c100h)		;4900   ; C07D = donde entra Lupin
	ld (0c07dh),bc		;4904   ; (C07D)
	ld a,(0c035h)		;4908   ; C0DE = C035
	ld (0c0deh),a		;490b   ; (C0DE)
nada:
	ret			;490e   ; C013 = 0: nada

; ----------------------------------------------------------------------
; En la fase 7, de la habitacion 10 en adelante (el laberinto), salir por un lado devuelve a la 10
; con Lupin en Y = 7Fh, X = 0. Vuelve con acarreo si no es el laberinto (fases 1-6 o habitacion < 10).
; ----------------------------------------------------------------------
laberinto_fase7:
	ld a,(0c036h)		;490f   ; solo la fase 7 (con acarreo en las anteriores)
	cp 006h		;4912
	ret nz			;4914   ; (acarreo si es anterior)
	ld a,(0c034h)		;4915   ; antes de la 10: acarreo
	cp 00ah		;4918
	ret c			;491a   ; (acarreo)
	call 08c87h		;491b   ; p02:8C87
	ld a,00ah		;491e   ; C034 = 10
	ld (0c034h),a		;4920   ; (C034)
	ld bc,0007fh		;4923   ; Y = 7Fh, X = 0
	ld (0c100h),bc		;4926   ; (C100/C101)
	xor a			;492a   ; sin acarreo
	ret			;492b

; ----------------------------------------------------------------------
; En la fase 7, de la habitacion 3 a la 8, prepara lo que cambia con el tiempo (p02:8BF4).
; ----------------------------------------------------------------------
fase7_tiempo:
	ld a,(0c036h)		;492c
	cp 006h		;492f
	ret nz			;4931   ; solo la fase 7
	ld a,(0c034h)		;4932
	cp 003h		;4935
	ret c			;4937   ; antes de la 3: nada
	cp 009h		;4938
	ret nc			;493a   ; desde la 9: nada
	call 08bf4h		;493b   ; p02:8BF4
	ret			;493e

; ----------------------------------------------------------------------
; DATOS ultima_habitacion: La ultima habitacion + 1 de las fases 1-7
;   (p00:4886)
;   0x493f..0x4946  (7 bytes)
DATA_ultima_habitacion:
	defb 009h,018h,00dh,00dh,007h,009h,013h	; 493f

; ======================================================================
; CODIGO 0x4946..0x49c8  (130 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Fase superada: la escena del final de la fase (p02:82F7 con C0B9 = 2 x fase + 4), la VRAM y el mapa
; a 0, C036 + 1, el marcador, la musica y Lupin en la habitacion 1, X = Y = 0.
; ----------------------------------------------------------------------
siguiente_fase:
	call sprites_fuera		;4946   ; sprites fuera...
	call 06f4fh		;4949   ; ...tambien en la VRAM
	ld a,(0c036h)		;494c   ; C0B9 = 2 x fase + 4: la escena de esta fase
	add a,a			;494f
	add a,004h		;4950   ; + 4
	ld (0c0b9h),a		;4952
	call 082f7h		;4955   ; la escena (p02:82F7)
	ld a,003h		;4958   ; calla la musica
	call pon_banco		;495a
	call 0a003h		;495d   ; (A003)
	xor a			;4960   ; la VRAM 0000-5FFF a 0
	ld hl,00000h		;4961
	ld bc,06000h		;4964   ; 24 KB (BIGFIL)
	call 0016bh		;4967   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld hl,0c600h		;496a   ; C600-CBFF a 0
	ld bc,00600h		;496d
L_4970:
	xor a			;4970   ; (llena C600-CBFF de ceros)
	ld (hl),a			;4971
	inc hl			;4972
	dec bc			;4973
	ld a,b			;4974
	or c			;4975
	jr nz,L_4970		;4976   ; hasta que BC = 0
	ld a,(0c036h)		;4978   ; la fase siguiente
	inc a			;497b
	ld (0c036h),a		;497c   ; (C036)
	call 070e1h		;497f   ; el marcador
	call musica_fase		;4982   ; su musica
	ld bc,00000h		;4985   ; Lupin en Y = 0, X = 0
	ld (0c100h),bc		;4988   ; (C100/C101)
	ld bc,00001h		;498c   ; C034 = 1, C035 = 0
	ld (0c034h),bc		;498f   ; (C034/C035)
	ret			;4993
c102_cero:
	xor a			;4994   ; C102 = 0
	ld (0c102h),a		;4995   ; (C102)
	ret			;4998

; ----------------------------------------------------------------------
; La musica de la fase (p00:49C8, una por fase); en la fase 7 desde la habitacion 9, la 7; en la celda
; (fase 9) la de la fase de la que se vino (C007).
; ----------------------------------------------------------------------
musica_fase:
	ld a,003h		;4999   ; el banco 3
	call pon_banco		;499b
	ld a,(0c036h)		;499e
	cp 006h		;49a1
	jr nz,L_49AC		;49a3   ; no es la fase 7
	ld a,(0c034h)		;49a5   ; la 7 desde la habitacion 9
	cp 009h		;49a8
	jr nc,L_49C2		;49aa   ; desde la 9: la musica 7
L_49AC:
	ld a,(0c036h)		;49ac
	cp 009h		;49af
	jr nz,L_49B6		;49b1   ; no es la celda
	ld a,(0c007h)		;49b3   ; la celda: la fase de antes
L_49B6:
	ld c,a			;49b6   ; la de p00:49C8
	ld b,000h		;49b7
	ld hl,049c8h		;49b9   ; la tabla de las musicas
	add hl,bc			;49bc
	ld a,(hl)			;49bd
	call 0a006h		;49be   ; a sonar (A006)
	ret			;49c1
L_49C2:
	ld a,007h		;49c2
	call 0a006h		;49c4   ; (A006)
	ret			;49c7

; ----------------------------------------------------------------------
; DATOS musica_fases: La musica de cada fase 0-9 (p00:49B9)
;   0x49c8..0x49d2  (10 bytes)
DATA_musica_fases:
	defb 002h,003h,004h,002h,001h,006h,005h,009h,008h,007h	; 49c8  ..........

; ======================================================================
; CODIGO 0x49d2..0x4a39  (103 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Las 30 variables de los enemigos (C014-C031) y C056 a 0.
; ----------------------------------------------------------------------
limpia_enemigos:
	ld hl,0c014h		;49d2   ; C014...
	ld a,000h		;49d5
	ld b,01eh		;49d7   ; ...30 bytes
L_49D9:
	ld (hl),a			;49d9
	inc hl			;49da
	djnz L_49D9		;49db
	ld (0c056h),a		;49dd   ; C056 = 0
	ret			;49e0

; ----------------------------------------------------------------------
; Los 5 tipos de enemigo de la habitacion: la palabra de la fase en p01:7A20, 5 bytes por
; habitacion (FF: nadie), a C046.
; ----------------------------------------------------------------------
enemigos_habitacion:
	ld a,(0c036h)		;49e1
	ld hl,07a20h		;49e4   ; la tabla de los enemigos
	call 070abh		;49e7   ; la palabra de la fase
	ld a,(0c034h)		;49ea   ; C034 x 5
	ld c,a			;49ed
	add a,a			;49ee
	add a,a			;49ef
	add a,c			;49f0   ; x 5
	ld c,a			;49f1
	ld b,000h		;49f2
	add hl,bc			;49f4   ; HL = los 5 de la habitacion
	ld de,0c046h		;49f5   ; a C046
	ld bc,00005h		;49f8   ; 5 bytes
	ldir		;49fb
	ret			;49fd

; ----------------------------------------------------------------------
; El cuadro de Lupin: C04D = el lado (p00:4A39 con la ultima direccion, C04E: 0 derecha, 1 izquierda)
; + 2 si esta en el aire o agachado. Si hay que redibujarlo (C054), sus patrones a la VRAM.
; ----------------------------------------------------------------------
cuadro_lupin:
	ld c,000h		;49fe
	ld a,(0c053h)		;4a00   ; en un salto: + 2
	and 003h		;4a03   ; C053 (el salto)
	or a			;4a05
	jr z,L_4A0A		;4a06   ; en el suelo
	set 1,c		;4a08   ; + 2
L_4A0A:
	ld a,(iy+003h)		;4a0a   ; agachado: + 2
	cp 005h		;4a0d   ; agachado?
	jr nz,L_4A13		;4a0f
	set 1,c		;4a11   ; + 2
L_4A13:
	ld a,(0c04eh)		;4a13   ; el lado, de p00:4A39
	ld hl,04a39h		;4a16
	add a,l			;4a19
	ld l,a			;4a1a
	ld a,000h		;4a1b
	adc a,h			;4a1d
	ld h,a			;4a1e
	ld a,(hl)			;4a1f   ; 0 o 1
	or c			;4a20   ; + 2 si toca
	ld (0c04dh),a		;4a21   ; (C04D)
	ld a,(0c054h)		;4a24   ; hay que redibujarlo?
	or a			;4a27
	jr z,$+26		;4a28   ; no: hecho
	xor a			;4a2a   ; C055 = 0 y C054 = 0
	ld (0c055h),a		;4a2b
	ld (0c054h),a		;4a2e
	dec a			;4a31   ; C05C = FF: el contador de pasos
	ld (0c05ch),a		;4a32
	call 06d6eh		;4a35   ; los patrones a la VRAM (p01:6D6E)
	ret			;4a38

; ----------------------------------------------------------------------
; DATOS lado_mando: El lado de Lupin por direccion del mando (p00:4A16): 0
;   derecha, 1 izquierda
;   0x4a39..0x4a42  (9 bytes)
DATA_lado_mando:
	defb 000h,000h,000h,000h,000h,001h,001h,001h,001h	; 4a39  .........

; ======================================================================
; CODIGO 0x4a42..0x4a70  (46 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Andando (C04D = 0 o 1, con postura), cada 4 cuadros el paso siguiente: 2, 1, 3, 1 (p00:4A70).
; ----------------------------------------------------------------------
pasos:
	ld a,(0c04dh)		;4a42   ; en el aire o agachado: no
	cp 002h		;4a45   ; 0 o 1 (en el suelo)
	ret nc			;4a47
	ld a,(iy+003h)		;4a48   ; quieto: no
	or a			;4a4b
	ret z			;4a4c   ; quieto: nada
	ld a,(0c05ch)		;4a4d   ; C05C + 1
	inc a			;4a50
	ld (0c05ch),a		;4a51   ; (C05C)
	ld c,a			;4a54
	and 003h		;4a55   ; cada 4
	ret nz			;4a57   ; tres de cada cuatro: nada
	ld a,c			;4a58   ; (C05C / 4) & 3...
	srl a		;4a59
	srl a		;4a5b
	and 003h		;4a5d
	ld hl,04a70h		;4a5f   ; la tabla de los pasos
	add a,l			;4a62
	ld l,a			;4a63
	ld a,h			;4a64
	adc a,000h		;4a65
	ld h,a			;4a67
	ld a,(hl)			;4a68   ; el paso
	ld (0c055h),a		;4a69   ; el cuadro
	call 06d6eh		;4a6c   ; a la VRAM
	ret			;4a6f

; ----------------------------------------------------------------------
; DATOS pasos_lupin: Los cuadros del paso: 2, 1, 3, 1 (p00:4A5F)
;   0x4a70..0x4a74  (4 bytes)
DATA_pasos_lupin:
	defb 002h,001h,003h,001h	; 4a70

; ======================================================================
; CODIGO 0x4a74..0x4c08  (404 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El enemigo de IY (caja BC) toca a Lupin o a su arma? Z: nada. Acarreo: toca a Lupin (si no
; parpadea). NZ sin acarreo: le da el arma (C118, caja 0F0F).
; ----------------------------------------------------------------------
toca:
	ld a,(0c051h)		;4a74   ; Lupin tocado (parpadeando): solo el arma
	and 001h		;4a77
	jr nz,toca_arma		;4a79   ; Lupin parpadeando: solo el arma
	ld ix,0c100h		;4a7b   ; IX = Lupin, su caja (0E1Eh)
	ld de,00e1eh		;4a7f   ; 0E de alto y 1E de ancho (Lupin)
	call toca_x		;4a82   ; se tocan en X? (p00:5D3E)
	or a			;4a85
	jr z,toca_arma		;4a86   ; no: el arma
	call toca_y		;4a88   ; y en Y? (p00:5D5D)
	or a			;4a8b
	jr z,toca_arma		;4a8c   ; no: el arma
	scf			;4a8e   ; toca a Lupin
	ret			;4a8f
toca_arma:
	ld a,(0c056h)		;4a90   ; el arma no esta en marcha (C056 >= 7): nada
	cp 007h		;4a93
	jr nc,nada_toca		;4a95   ; el chicle no vuela
	ld a,(0c118h)		;4a97   ; el disparo de C118 fuera: nada
	cp 0e0h		;4a9a
	jr z,nada_toca		;4a9c   ; (Y = E0)
	ld ix,0c118h		;4a9e   ; IX = el disparo, su caja
	ld de,00f0fh		;4aa2   ; la caja del globo
	call toca_x		;4aa5   ; en X?
	or a			;4aa8
	ret z			;4aa9   ; no: Z
	call toca_y		;4aaa   ; y en Y?
	or a			;4aad   ; A <> 0: NZ, el arma
	ret			;4aae
nada_toca:
	xor a			;4aaf   ; Z: nada
	ret			;4ab0

; ----------------------------------------------------------------------
; Los 155 patrones de sprite del banco 15 (las palabras de A000), en espejo, a la RAM D000-E35F
; (32 bytes cada uno, p01:7059): los cuadros mirando a la izquierda salen de aqui (p01:78E0).
; ----------------------------------------------------------------------
espejo:
	ld a,00fh		;4ab1   ; el banco 15
	call pon_banco		;4ab3   ; (banco 15)
	ld iy,0d000h		;4ab6   ; a D000
	ld a,000h		;4aba   ; el patron 0
L_4ABC:
	ld (0c003h),a		;4abc
	ld hl,0a000h		;4abf   ; la palabra de A000: el patron
	call 070abh		;4ac2   ; su palabra en A000
	push hl			;4ac5
	pop ix		;4ac6   ; IX = el patron
	call 07059h		;4ac8   ; en espejo (p01:7059)
	ld bc,00020h		;4acb   ; el siguiente, 32 bytes mas alla
	add iy,bc		;4ace   ; IY + 32
	ld a,(0c003h)		;4ad0
	inc a			;4ad3   ; hasta 9Bh
	cp 09bh		;4ad4   ; 9Bh: los 155
	jr nz,L_4ABC		;4ad6
	ret			;4ad8

; ----------------------------------------------------------------------
; El turno 1: los enemigos de la habitacion (p00:4B08) y los atributos a la VRAM.
; ----------------------------------------------------------------------
turno_enemigos:
	ld a,(0c05eh)		;4ad9   ; C05E: los cuadros de los enemigos
	inc a			;4adc   ; (C05E)
	ld (0c05eh),a		;4add
	call enemigos		;4ae0
	call vuelca_sprites		;4ae3   ; los atributos a la VRAM
	ret			;4ae6

; ----------------------------------------------------------------------
; Un enemigo que aun no esta (Y = E0): si la habitacion lo pide (p00:5CA9), sale donde diga
; p00:5C35 con sus patrones.
; ----------------------------------------------------------------------
aparece:
	ld a,000h		;4ae7
	ld (0c055h),a		;4ae9   ; (C055)
	ld (0c04dh),a		;4aec   ; (C04D)
	call toca_salir		;4aef   ; toca salir? (p00:5CA9, NZ: aun no)
	jr nz,siguiente_enemigo		;4af2   ; no: el siguiente
	push de			;4af4
	push ix		;4af5
	call 06d6eh		;4af7   ; sus patrones y colores
	call donde_sale		;4afa   ; donde sale (p00:5C35)
	call patron_enemigo		;4afd   ; su patron
	call 06e69h		;4b00   ; sus sprites en su sitio
	pop ix		;4b03
	pop de			;4b05
	jr siguiente_enemigo		;4b06

; ----------------------------------------------------------------------
; Los 5 enemigos de C046 (FF: se acaba la lista): IY recorre sus sprites desde C120, C039 su hueco
; de patrones (desde el 2), C089 su byte de estado (desde C028) y C014 cual es (0-4).
; ----------------------------------------------------------------------
enemigos:
	ld ix,0c046h		;4b08   ; los tipos de la habitacion
	ld iy,0c120h		;4b0c   ; sus sprites
	ld de,0c028h		;4b10   ; su byte de estado
	ld (0c089h),de		;4b13   ; (C089)
	ld a,002h		;4b17   ; el hueco de patrones 2 (0 y 1 son de Lupin)
	ld (0c039h),a		;4b19   ; (C039 = 2)
	xor a			;4b1c
	ld (0c014h),a		;4b1d   ; (C014 = 0)
enemigo:
	ld a,(ix+000h)		;4b20   ; el tipo
	ld (0c038h),a		;4b23   ; (C038)
	inc a			;4b26   ; FF: se acabo
	ret z			;4b27   ; (FF)
	ld a,(iy+003h)		;4b28   ; IY+3 >= F0: estallando
	cp 0f0h		;4b2b
	jp nc,estalla		;4b2d   ; (F0-FF)
	ld a,(0c038h)		;4b30   ; el bit 7: ya muerto
	bit 7,a		;4b33
	jr nz,siguiente_enemigo		;4b35   ; muerto: el siguiente
	ld a,(iy+000h)		;4b37   ; Y = E0: aun no ha salido
	cp 0e0h		;4b3a
	jp z,aparece		;4b3c   ; sin salir
	push iy		;4b3f
	push ix		;4b41
	call ai		;4b43   ; lo que haga su tipo (p00:4C72)
	pop ix		;4b46
	pop iy		;4b48
siguiente_enemigo:
	inc ix		;4b4a   ; el siguiente tipo
	ld a,(0c038h)		;4b4c   ; el tipo sin el bit 7
	and 07fh		;4b4f   ; cuantos sprites lleva el tipo (p00:5B04)...
	ld c,a			;4b51
	ld b,000h		;4b52
	ld hl,05b04h		;4b54   ; los sprites del tipo
	add hl,bc			;4b57
	ld a,(hl)			;4b58
	ld c,a			;4b59
	sla c		;4b5a   ; ...x 4 bytes
	sla c		;4b5c   ; (x 4)
	add iy,bc		;4b5e   ; IY al siguiente
	ld c,a			;4b60
	ld a,(0c039h)		;4b61   ; C039 + los sprites: el siguiente hueco de patrones
	add a,c			;4b64
	ld (0c039h),a		;4b65   ; (C039)
	ld a,(0c014h)		;4b68   ; C014 + 1
	inc a			;4b6b
	ld (0c014h),a		;4b6c   ; (C014)
	ld de,(0c089h)		;4b6f   ; C089 + 1
	inc de			;4b73
	ld (0c089h),de		;4b74   ; (C089)
	jr enemigo		;4b78   ; el siguiente de la lista

; ----------------------------------------------------------------------
; El enemigo estalla (IY+3 de F0 a F6, un cuadro de cada dos de C05E) con el tipo de sprite 27h;
; al acabar suelta su recarga (p00:4BBB) y desaparece.
; ----------------------------------------------------------------------
estalla:
	and 00fh		;4b7a   ; el cuadro de la explosion
	ld (0c055h),a		;4b7c   ; (C055)
	ld a,(0c05eh)		;4b7f   ; en los cuadros impares no avanza
	and 001h		;4b82
	jp nz,siguiente_enemigo		;4b84   ; (C05E impar)
	ld (0c04dh),a		;4b87   ; (C04D = 0)
	ld a,(iy+003h)		;4b8a   ; el siguiente cuadro
	inc a			;4b8d
	cp 0f7h		;4b8e   ; ya ha acabado (F7)
	jr nc,ya_estallo		;4b90   ; (F7: acabado)
	ld (iy+003h),a		;4b92   ; (IY+3)
	ld a,027h		;4b95   ; el tipo 27h (la explosion)...
	ld (0c038h),a		;4b97
	push ix		;4b9a
	call 06d6eh		;4b9c   ; sus patrones
	pop ix		;4b9f
	ld a,(ix+000h)		;4ba1   ; ...y vuelve el del enemigo
	ld (0c038h),a		;4ba4
	jp siguiente_enemigo		;4ba7   ; el siguiente
ya_estallo:
	call suelta_recarga		;4baa   ; suelta la recarga
	ld (iy+000h),0e0h		;4bad   ; fuera de la pantalla, para siempre (IY+3 = E0)
	ld (iy+003h),0e0h		;4bb1   ; (IY+3 = E0)
	call temporizador_hab		;4bb5   ; el temporizador de la habitacion
	jp siguiente_enemigo		;4bb8   ; el siguiente

; ----------------------------------------------------------------------
; Si el hueco de la recarga (C17C) esta libre, deja en el sitio del enemigo la recarga de su tipo
; (p00:4C08: 1, 2 o 3, el arma) durante 300 cuadros (C0A7; la recoge p01:6B78).
; ----------------------------------------------------------------------
suelta_recarga:
	ld a,(0c17ch)		;4bbb   ; ocupado: nada
	cp 0e0h		;4bbe
	ret nz			;4bc0
	ld a,(iy+000h)		;4bc1   ; Y y X del enemigo
	ld (0c17ch),a		;4bc4   ; (C17C)
	ld a,(iy+001h)		;4bc7
	ld (0c17dh),a		;4bca   ; (C17D)
	ld a,07ch		;4bcd   ; el patron 7Ch
	ld (0c17eh),a		;4bcf   ; (C17E)
	ld bc,(0c038h)		;4bd2   ; guarda C038/C039
	push bc			;4bd6
	ld a,019h		;4bd7   ; el hueco de patrones 19h
	ld (0c039h),a		;4bd9   ; (C039 = 19h)
	ld a,b			;4bdc
	and 07fh		;4bdd   ; el tipo sin el bit 7
	ld c,a			;4bdf
	ld b,000h		;4be0
	ld hl,04c08h		;4be2   ; la recarga de su tipo (p00:4C08) a C17F...
	add hl,bc			;4be5   ; la recarga de su tipo
	ld a,(hl)			;4be6
	ld (0c17fh),a		;4be7
	add a,018h		;4bea   ; ...y su sprite (18h + recarga)
	ld (0c038h),a		;4bec
	ld a,003h		;4bef   ; el cuadro 3
	ld (0c055h),a		;4bf1   ; (C055 = 3)
	xor a			;4bf4
	ld (0c04dh),a		;4bf5
	call 06d6eh		;4bf8   ; sus patrones
	pop bc			;4bfb   ; repone C038/C039
	ld (0c038h),bc		;4bfc
	ld bc,0012ch		;4c00   ; 300 cuadros
	ld (0c0a7h),bc		;4c03   ; (C0A7)
	ret			;4c07

; ----------------------------------------------------------------------
; DATOS recarga_tipo: La recarga (1-3, el chicle) que suelta cada tipo de
;   enemigo (p00:4BE2)
;   0x4c08..0x4c23  (27 bytes)
DATA_recarga_tipo:
	defb 001h,002h,003h,001h,002h,003h,001h,002h,003h,001h,002h,003h,001h,001h,002h,002h	; 4c08  ................
	defb 003h,003h,001h,002h,003h,001h,002h,003h,001h,002h,003h	; 4c18  ...........

; ======================================================================
; CODIGO 0x4c23..0x4c7c  (89 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El enemigo muere con el sonido 15h (p00:4C2F con el 16h): empieza a estallar (IY+3 = F0).
; ----------------------------------------------------------------------
muere_15:
	ld a,003h		;4c23
	call pon_banco		;4c25
	ld a,015h		;4c28   ; (15h)
	call 0a006h		;4c2a
	jr empieza_estallar		;4c2d
muere_16:
	ld a,003h		;4c2f
	call pon_banco		;4c31
	ld a,016h		;4c34   ; (16h)
	call 0a006h		;4c36
empieza_estallar:
	ld c,(iy+000h)		;4c39   ; sus sprites fuera (p00:5AE5) sin perder la posicion
	ld b,(iy+001h)		;4c3c   ; guarda Y, X y patron
	ld a,(iy+002h)		;4c3f
	push af			;4c42
	push bc			;4c43
	call esconde_enemigo		;4c44   ; (p00:5AE5)
	pop bc			;4c47
	pop af			;4c48
	ld (iy+000h),c		;4c49   ; repone Y...
	ld (iy+001h),b		;4c4c   ; ...X...
	ld (iy+002h),a		;4c4f   ; ...y patron
	ld (iy+003h),0f0h		;4c52   ; IY+3 = F0: el primer cuadro de la explosion
	ld a,(0c038h)		;4c56
	push af			;4c59
	ld a,027h		;4c5a   ; el tipo 27h
	ld (0c038h),a		;4c5c   ; (C038 = 27h)
	xor a			;4c5f
	ld (0c04dh),a		;4c60   ; (C04D = 0, C055 = 0)
	ld (0c055h),a		;4c63
	push ix		;4c66
	call 06d6eh		;4c68   ; sus patrones a la VRAM
	pop ix		;4c6b
	pop af			;4c6d
	ld (0c038h),a		;4c6e   ; repone el tipo
	ret			;4c71

; ----------------------------------------------------------------------
; Lo que hace cada tipo de enemigo: la tabla de p00:4C7C, una rutina por tipo (C038 = 0-17h).
; ----------------------------------------------------------------------
ai:
	ld a,(0c038h)		;4c72
	ld hl,04c7ch		;4c75   ; la tabla de las rutinas
	call 070abh		;4c78
	jp (hl)			;4c7b   ; a la suya

; ----------------------------------------------------------------------
; DATOS enemigos_rutinas: Las 24 rutinas de los tipos de enemigo (p00:4C75)
;   0x4c7c..0x4cac  (48 bytes)
DATA_enemigos_rutinas:
	defb 06eh,055h,0dbh,04ch,0b2h,052h,047h,057h,0d6h,055h,0f2h,056h,0ddh,057h,067h,05ah	; 4c7c  nU.L.RGW.U.V.WgZ
	defb 0d0h,04dh,00dh,059h,0a7h,059h,071h,055h,02fh,04eh,074h,053h,03fh,04fh,067h,04fh	; 4c8c  .M.Y.YqU/NtS?OgO
	defb 0dfh,050h,08bh,054h,08fh,055h,0d6h,055h,0dbh,04ch,0dbh,04ch,0c5h,05ah,0adh,04ch	; 4c9c  .P.T.U.U.L.L.Z.L

; ----------------------------------------------------------------------
; DATOS suelo_enemigo: El punto que miran debajo los enemigos (p00:4CE6 y
;   otros: 1)
;   0x4cac..0x4cad  (1 bytes)
DATA_suelo_enemigo:
	defb 001h	; 4cac

; ======================================================================
; CODIGO 0x4cad..0x4e3b  (398 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Tipo 23 (17h, la losa de piedra, una de las siete Rosetas): si Lupin la toca, fase superada
; (C013 = 4, musica 1Bh); en la fase 7, el final (p00:5ACF). Si le da el arma, el arma vuelve.
; ----------------------------------------------------------------------
tipo23_losa:
	ld bc,00f0fh		;4cad   ; la caja de la losa
	call toca		;4cb0   ; toca? (p00:4A74)
	ret z			;4cb3   ; nada
	jr nc,losa_arma		;4cb4   ; la toca el arma
	ld a,(0c036h)		;4cb6   ; en la fase 7: el final
	cp 006h		;4cb9
	jp z,el_final		;4cbb   ; (p00:5ACF)
	ld a,003h		;4cbe   ; la musica 1Bh...
	call pon_banco		;4cc0
	ld a,01bh		;4cc3
	call 0a006h		;4cc5   ; (A006)
	ld a,004h		;4cc8   ; ...y C013 = 4: fase superada
	ld (0c013h),a		;4cca   ; (C013)
	ret			;4ccd
losa_arma:
	ld a,003h		;4cce   ; el sonido 0Eh y el arma vuelve
	call pon_banco		;4cd0
	ld a,00eh		;4cd3
	call 0a006h		;4cd5   ; (A006)
	jp estalla_globo		;4cd8

; ----------------------------------------------------------------------
; Tipos 1, 20 y 21 (el pajaro, la llama, la gota): va y viene (p00:57A3 con el paso de p00:5BEF) y
; cae al suelo (p00:4755). El arma 0 lo atonta (al segundo golpe se queda quieto y acaba
; estallando); las armas 1 y 2 lo matan.
; ----------------------------------------------------------------------
tipo1_ave:
	ld a,(iy+003h)		;4cdb   ; recien salido (E0): mirando a la derecha (3)
	cp 0e0h		;4cde
	jr nz,ave_cae		;4ce0   ; ya salido
	ld (iy+003h),003h		;4ce2
ave_cae:
	ld hl,04cach		;4ce6   ; suelo debajo? (p00:4755 con la tabla de p00:4CAC)
	call mira_suelo		;4ce9
	jr z,ave_anda		;4cec   ; justo encima: anda
	ld a,(iy+000h)		;4cee   ; no: Y + 8
	add a,008h		;4cf1
	ld (iy+000h),a		;4cf3
	ld a,002h		;4cf6   ; C05A = 2: avisa a los que esperan este suceso (p00:5CD8)
	ld (0c05ah),a		;4cf8   ; (C05A)
ave_anda:
	ld a,(0c0a9h)		;4cfb   ; atontado (C0A9 corre): no se mueve
	or a			;4cfe
	jr nz,ave_toca		;4cff   ; atontado
	ld de,(0c089h)		;4d01   ; su byte de estado: los golpes recibidos
	ld a,(de)			;4d05   ; los golpes
	cp 002h		;4d06   ; menos de 2: anda
	jr c,ave_paso		;4d08   ; (< 2)
	ld a,(0c020h)		;4d0a   ; C020 + 1: los cuadros atontado...
	inc a			;4d0d
	ld (0c020h),a		;4d0e
	cp 004h		;4d11   ; a los 4, otra vez normal (p00:4D84)
	jr z,despierta		;4d13   ; (4)
	cp 002h		;4d15   ; a los 2, atontado de nuevo (p00:4D55)
	jr z,atonta		;4d17   ; (2)
ave_paso:
	ld hl,05befh		;4d19   ; un paso (p00:57A3, 2 puntos); fuera de la pantalla: desaparece
	call paso_enemigo		;4d1c
	jp c,esconde_enemigo		;4d1f   ; (p00:5AE5)
	call anima0		;4d22   ; la animacion
	call 06e69h		;4d25   ; sus sprites en su sitio
ave_toca:
	call cruce		;4d28   ; se da la vuelta si se cruza con otro (p00:4DB3)
	ld bc,00e0eh		;4d2b   ; toca? (caja 0E0Eh)
	call toca		;4d2e
	ret z			;4d31   ; nada
	jr c,hiere_y_gira		;4d32   ; a Lupin: lo hiere (p00:4D76)
	ld a,(0c043h)		;4d34   ; el arma: segun cual (C043)
	cp 002h		;4d37   ; la 2: estalla
	jp z,muere_15		;4d39
	cp 001h		;4d3c   ; la 1: estalla y el arma vuelve
	jr z,muere		;4d3e   ; (1)
	call estalla_globo		;4d40   ; la 0: el arma vuelve...
	call atonta		;4d43   ; ...y lo atonta
	ld a,(de)			;4d46   ; un golpe mas en su estado
	inc a			;4d47
	ld (de),a			;4d48   ; (C089)
	ld a,003h		;4d49
	call pon_banco		;4d4b   ; el sonido 13h
	ld a,013h		;4d4e
	call 0a006h		;4d50   ; (A006)
	jr gira		;4d53

; ----------------------------------------------------------------------
; Atontado: 4 cuadros quieto (C0A9) y su patron en la VRAM a 9 (BIGFIL de 7480h, 16 bytes: los
; colores del primer enemigo).
; ----------------------------------------------------------------------
atonta:
	ld a,004h		;4d55   ; C0A9 = 4
	ld (0c0a9h),a		;4d57
	ld a,009h		;4d5a   ; los colores a 9
	ld hl,07480h		;4d5c   ; los colores del hueco 2 (7480h)
	ld bc,00010h		;4d5f
	call 0016bh		;4d62   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address) | (BIGFIL)
	ld de,(0c089h)		;4d65   ; DE = su byte de estado otra vez
	ret			;4d69
muere:
	ld de,(0c089h)		;4d6a   ; su estado a 0, estalla (p00:4C23) y el arma vuelve
	xor a			;4d6e
	ld (de),a			;4d6f   ; (C089)
	call muere_15		;4d70
	jp estalla_globo		;4d73
hiere_y_gira:
	call hiere_lupin		;4d76   ; Lupin herido (p00:4D8C)
gira:
	ld a,(iy+003h)		;4d79   ; la direccion contraria (+4)
	add a,004h		;4d7c   ; +4: la vuelta
	and 007h		;4d7e
	ld (iy+003h),a		;4d80
	ret			;4d83
despierta:
	xor a			;4d84   ; su estado a 0 y C020 = 0...
	ld (de),a			;4d85   ; (C089)
	ld (0c020h),a		;4d86   ; (C020)
	jp muere_15		;4d89   ; ...y estalla

; ----------------------------------------------------------------------
; Lupin herido (si no lo estaba ya): C051 = 9 (tocado y rebote), un salto (C053 = 1, C00E = 0)
; en la direccion del enemigo, o en la contraria a la que mira Lupin si el enemigo no tiene.
; ----------------------------------------------------------------------
hiere_lupin:
	ld a,(0c051h)		;4d8c   ; ya tocado o algo (menos el bit de agarrado): nada
	and 0fdh		;4d8f
	ret nz			;4d91   ; (ret nz: ya estaba)
	ld a,009h		;4d92   ; C051 = 9: tocado (bit 0) y rebote (bit 3)
	ld (0c051h),a		;4d94   ; (C051)
	ld a,001h		;4d97   ; C053 = 1: salto
	ld (0c053h),a		;4d99   ; (C053)
	ld a,000h		;4d9c   ; C00E = 0
	ld (0c00eh),a		;4d9e   ; (C00E)
	ld a,(iy+003h)		;4da1   ; la direccion del enemigo...
	and 007h		;4da4   ; la del enemigo...
	jr nz,L_4DAF		;4da6   ; ...si tiene
	ld a,(0c101h)		;4da8   ; ...o la de Lupin + 4
	add a,004h		;4dab
	and 007h		;4dad
L_4DAF:
	ld (0c103h),a		;4daf   ; a la postura de Lupin (C103)
	ret			;4db2

; ----------------------------------------------------------------------
; Si el enemigo de IY se cruza con el de 8 bytes mas alla (cajas 0E0E y 0E1E), se da la vuelta.
; ----------------------------------------------------------------------
cruce:
	push iy		;4db3
	pop ix		;4db5   ; IX = IY + 8: el siguiente
	ld bc,00008h		;4db7
	add ix,bc		;4dba
	ld bc,00e0eh		;4dbc
	ld de,00e1eh		;4dbf
	call toca_x		;4dc2   ; en X?
	or a			;4dc5
	ret z			;4dc6   ; no
	call toca_y		;4dc7   ; en Y?
	or a			;4dca
	ret z			;4dcb   ; no
	call gira		;4dcc   ; se tocan: gira
	ret			;4dcf

; ----------------------------------------------------------------------
; Tipo 8 (la mujer de rojo): corre a la izquierda (7) con el paso de p00:5BEF; si toca a Lupin le quita
; la mitad del dinero (C05F, C061 y C063) una vez (C01C = 1); al salir por el borde desaparece.
; ----------------------------------------------------------------------
tipo8_mujer_roja:
	ld a,007h		;4dd0   ; siempre a la izquierda
	ld (iy+003h),a		;4dd2   ; (7: izquierda)
	ld hl,05befh		;4dd5   ; un paso; fuera de la pantalla: se va
	call paso_enemigo		;4dd8   ; 2 puntos
	jr c,se_va		;4ddb   ; fuera: se va
	ld a,(0c01ch)		;4ddd   ; ya pegada (C01C): solo la animacion
	or a			;4de0
	jr nz,mujer_roja_anima		;4de1   ; ya ha robado
	ld bc,00e1eh		;4de3   ; toca? (caja 0E1Eh)
	call toca		;4de6
	jr z,mujer_roja_anima		;4de9
	jr nc,mujer_roja_anima		;4deb   ; el arma no le hace nada
	ld a,003h		;4ded   ; toca a Lupin: el sonido 19h...
	call pon_banco		;4def
	ld a,019h		;4df2
	call 0a006h		;4df4   ; (A006)
	ld hl,(0c05fh)		;4df7   ; ...y el dinero (C05F, C061, C063) a la mitad
	srl h		;4dfa   ; la mitad (16 bits)
	rr l		;4dfc
	ld (0c05fh),hl		;4dfe
	ld hl,(0c061h)		;4e01   ; tambien C061...
	srl h		;4e04
	rr l		;4e06
	ld (0c061h),hl		;4e08
	ld hl,(0c063h)		;4e0b   ; ...y C063
	srl h		;4e0e
	rr l		;4e10
	ld (0c063h),hl		;4e12
	ld a,001h		;4e15   ; C01C = 1: ya ha robado
	ld (0c01ch),a		;4e17   ; (C01C = 1)
	call 070feh		;4e1a   ; el dinero en el marcador
mujer_roja_anima:
	call anima0		;4e1d
	call 06e69h		;4e20   ; sus sprites
	ret			;4e23
se_va:
	ld a,(ix+000h)		;4e24   ; bit 7 del tipo: ya no vuelve a salir
	or 080h		;4e27   ; (bit 7)
	ld (ix+000h),a		;4e29   ; sus sprites fuera
	jp esconde_enemigo		;4e2c

; ----------------------------------------------------------------------
; Tipo 12 (la mujer de rosa que se convierte en ninja azul): sus 5 fases en C01C (tabla de p00:4E3B):
; 0 espera a Lupin, 1 se queda quieta (32 cuadros), 2 cambia, 3 ninja que ataca, 4 se va.
; ----------------------------------------------------------------------
tipo12_mujer:
	ld a,(0c01ch)		;4e2f   ; la fase (0-4)
	and 007h		;4e32
	ld hl,04e3bh		;4e34   ; la tabla de p00:4E3B
	call 070abh		;4e37
	jp (hl)			;4e3a   ; a la suya

; ----------------------------------------------------------------------
; DATOS mujer_rutinas: Las 5 fases de la mujer del tipo 12 (p00:4E34)
;   0x4e3b..0x4e45  (10 bytes)
DATA_mujer_rutinas:
	defb 045h,04eh,07ch,04eh,09bh,04eh,0e6h,04eh,02eh,04fh	; 4e3b  EN|N.N.N.O

; ======================================================================
; CODIGO 0x4e45..0x50f4  (687 bytes)
; ======================================================================


mujer_espera:
	ld a,(0c101h)		;4e45   ; Lupin a menos de 40h en X?
	ld c,a			;4e48
	ld a,(iy+001h)		;4e49
	sub c			;4e4c   ; la distancia en X
	cp 040h		;4e4d
	jr c,mujer_para		;4e4f   ; cerca: se para
	ld bc,00e1eh		;4e51   ; toca?
	call toca		;4e54
	ret z			;4e57   ; nada
	ld a,003h		;4e58
	call pon_banco		;4e5a
	call estalla_globo		;4e5d   ; le da el arma: el sonido 13h
	ld a,013h		;4e60
	call 0a006h		;4e62   ; (A006)
mujer_para:
	ld a,001h		;4e65   ; la direccion 1 y el cuadro 0
	ld (0c04dh),a		;4e67   ; (C04D = 1)
	xor a			;4e6a
	ld (0c055h),a		;4e6b
	call 06d6eh		;4e6e   ; sus patrones
	ld a,001h		;4e71   ; C01C = 1, 32 cuadros (C01D)
	ld (0c01ch),a		;4e73
	ld a,020h		;4e76   ; 32 cuadros
	ld (0c01dh),a		;4e78
	ret			;4e7b   ; hecho
mujer_quieta:
	ld hl,05bddh		;4e7c   ; un paso con la tabla de p00:5BDD
	call desliza		;4e7f
	call 06e69h		;4e82   ; sus sprites
	ld a,(0c01dh)		;4e85   ; C01D - 1
	dec a			;4e88
	ld (0c01dh),a		;4e89
	jr z,mujer_cambia		;4e8c   ; a 0: cambia
	ld bc,00e1eh		;4e8e   ; toca?
	call toca		;4e91
	ret z			;4e94
	jp nc,muere		;4e95   ; el arma: muere
	jp hiere_lupin		;4e98   ; a Lupin: herido
mujer_cambia:
	ld a,(0c01ch)		;4e9b   ; ya en la fase 2?
	cp 002h		;4e9e   ; (fase 2: ya cambio)
	jr z,ninja_aparece		;4ea0
	ld a,002h		;4ea2   ; C01C = 2 y el sonido 13h
	ld (0c01ch),a		;4ea4   ; (C01C = 2)
	ld a,003h		;4ea7
	call pon_banco		;4ea9
	ld a,013h		;4eac
	call 0a006h		;4eae   ; (A006)
	ld a,002h		;4eb1   ; la direccion 2: el ninja
	ld (0c04dh),a		;4eb3   ; (C04D = 2)
	ld a,000h		;4eb6
	ld (0c055h),a		;4eb8   ; (C055 = 0)
	call 06d6eh		;4ebb   ; sus patrones
	ld a,004h		;4ebe   ; C0A3 = 4
	ld (0c0a3h),a		;4ec0   ; (C0A3 = 4)
	ret			;4ec3
ninja_aparece:
	ld a,(0c0a3h)		;4ec4   ; espera a que C0A3 llegue a 0
	or a			;4ec7
	ret nz			;4ec8   ; aun no
	ld a,002h		;4ec9   ; la direccion 2, el cuadro 1
	ld (0c04dh),a		;4ecb
	ld a,001h		;4ece
	ld (0c055h),a		;4ed0
	call 06d6eh		;4ed3   ; sus patrones
	ld a,004h		;4ed6   ; C0A3 = 4, mirando a la izquierda (7), C01C = 3
	ld (0c0a3h),a		;4ed8
	ld a,007h		;4edb
	ld (iy+003h),a		;4edd
	ld a,003h		;4ee0
	ld (0c01ch),a		;4ee2   ; (C01C = 3)
	ret			;4ee5
ninja:
	ld a,(0c0a3h)		;4ee6   ; C0A3 aun corre: solo mira si toca
	or a			;4ee9
	jr nz,ninja_toca		;4eea   ; solo mira si toca
	ld hl,04cach		;4eec   ; suelo?
	call mira_suelo		;4eef
	jr z,ninja_paso		;4ef2   ; justo encima: anda
	ld a,(iy+000h)		;4ef4   ; no: Y + 4
	add a,004h		;4ef7
	ld (iy+000h),a		;4ef9
ninja_paso:
	ld hl,05befh		;4efc   ; un paso; fuera de la pantalla: se va
	call paso_enemigo		;4eff
	jp c,ninja_fuera		;4f02   ; fuera: se va
	call 06e69h		;4f05
	ld a,003h		;4f08   ; la direccion 3 (el ninja corriendo)
	ld (0c04dh),a		;4f0a
	call anima		;4f0d   ; la animacion
ninja_toca:
	ld bc,00e1eh		;4f10
	call toca		;4f13
	ret z			;4f16   ; nada
	jp c,hiere_lupin		;4f17   ; a Lupin: herido
	call estalla_globo		;4f1a   ; el arma: vuelve y el ninja pasa a la fase 4
	ld a,004h		;4f1d
	ld (0c01ch),a		;4f1f   ; (C01C = 4)
	ret			;4f22
ninja_fuera:
	ld a,(ix+000h)		;4f23   ; ya no vuelve (bit 7) y sus sprites fuera
	or 080h		;4f26   ; (bit 7)
	ld (ix+000h),a		;4f28
	jp esconde_enemigo		;4f2b
ninja_cae:
	ld a,(iy+000h)		;4f2e   ; Y + 4 y fuera si sale de la pantalla
	add a,004h		;4f31
	ld (iy+000h),a		;4f33   ; (Y + 4)
	call 06e69h		;4f36
	call fuera_pantalla		;4f39   ; fuera de la pantalla?
	jr c,ninja_fuera		;4f3c   ; si: se va
	ret			;4f3e

; ----------------------------------------------------------------------
; Tipo 14 (la bola de fuego): baja (direccion 3 con la tabla de p00:5BEF) y desaparece al tocar
; suelo o la pantalla; si toca a Lupin, lo hiere; solo el arma 2 la rompe.
; ----------------------------------------------------------------------
tipo14_bola:
	ld a,003h		;4f3f
	ld (iy+003h),a		;4f41   ; (direccion 3)
	ld hl,05befh		;4f44   ; 2 puntos
	call paso_enemigo		;4f47
	jr nc,bola_toca		;4f4a   ; dentro: mira si toca
	ld (iy+000h),0e0h		;4f4c   ; se ha salido: fuera
bola_toca:
	ld bc,0080eh		;4f50
	call toca		;4f53   ; caja 080Eh
	ret z			;4f56   ; nada
	ld (iy+000h),0e0h		;4f57   ; a Lupin: herido (y la bola fuera)
	jp c,hiere_lupin		;4f5b   ; a Lupin
	ld a,(0c043h)		;4f5e   ; el arma 2: estalla
	cp 002h		;4f61
	jp nz,estalla_globo		;4f63   ; las otras armas: el globo estalla
	ret			;4f66

; ----------------------------------------------------------------------
; Tipo 15 (el forzudo): anda hacia Lupin; cuando lo alcanza lo agarra (C051 = 1) y lo lanza por el
; aire hacia el otro lado (p00:4FD5, el sprite de C110). El arma 1 o la 2 lo dejan parado (el estado
; 30h, cae y desaparece); el arma 0 solo si le da en las piernas (la Y del disparo >= la suya + 6).
; ----------------------------------------------------------------------
tipo15_forzudo:
	ld a,(iy+003h)		;4f67   ; recien salido: mirando a la izquierda (7)
	cp 0e0h		;4f6a
	jr nz,L_4F72		;4f6c   ; ya salido
	ld (iy+003h),007h		;4f6e
L_4F72:
	cp 030h		;4f72   ; 30h: parado por el arma
	jp z,forzudo_parado		;4f74   ; (30h)
	ld a,(0c0abh)		;4f77   ; lanzando a Lupin (C0AB corre)
	or a			;4f7a
	jr nz,forzudo_toca		;4f7b   ; lanzando
	ld (iy+010h),0e0h		;4f7d   ; el sprite de Lupin lanzado (C110) fuera
	call mira_a_lupin		;4f81   ; se vuelve hacia Lupin (p00:507C)
	ld a,(iy+003h)		;4f84   ; el bit 4: va a lanzar
	and 010h		;4f87
	jr nz,lanza		;4f89   ; (bit 4)
	ld c,(iy+003h)		;4f8b   ; la direccion de antes
	push bc			;4f8e
	call paso_enemigo		;4f8f   ; un paso; fuera de la pantalla: se va
	pop bc			;4f92
	jp c,gira_y_lado		;4f93   ; fuera
	ld a,(iy+003h)		;4f96   ; ha girado?
	cp c			;4f99
	jr z,forzudo_anima		;4f9a   ; igual: sigue
	rr a		;4f9c   ; el lado: 0 derecha, 1 izquierda
	rr a		;4f9e   ; el bit 2 (izquierda)...
	and 001h		;4fa0
	ld (0c04dh),a		;4fa2   ; ...al lado
	call 06d6eh		;4fa5   ; sus patrones
forzudo_anima:
	call 06e69h		;4fa8
	call anima		;4fab   ; la animacion
forzudo_toca:
	ld bc,0171eh		;4fae   ; toca? (caja 171Eh, mas grande)
	call toca		;4fb1
	ret z			;4fb4   ; nada
	jr nc,forzudo_arma		;4fb5   ; el arma
	ld a,(0c103h)		;4fb7   ; a Lupin: lo agarra y lo empuja hacia el lado del forzudo (p00:57A3 con IY = Lupin)
	push af			;4fba   ; guarda la direccion de Lupin
	ld a,(iy+003h)		;4fbb
	ld iy,0c100h		;4fbe   ; IY = Lupin
	ld (iy+003h),a		;4fc2   ; la direccion del forzudo
	ld hl,05c13h		;4fc5   ; 8 puntos
	call paso_enemigo		;4fc8
	pop af			;4fcb   ; la de Lupin otra vez
	ld (iy+003h),a		;4fcc
	ld a,001h		;4fcf   ; C051 = 1: tocado
	ld (0c051h),a		;4fd1   ; (C051)
	ret			;4fd4
lanza:
	ld a,(0c04dh)		;4fd5   ; el cuadro de lanzar (bit 1 de la direccion)
	or 002h		;4fd8   ; el cuadro de lanzar
	ld (0c04dh),a		;4fda
	cp 002h		;4fdd   ; a un lado o al otro: X + 16 o - 16...
	ld a,010h		;4fdf   ; derecha: + 16
	jr z,L_4FE5		;4fe1
	ld a,0f0h		;4fe3   ; izquierda: - 16
L_4FE5:
	add a,(iy+001h)		;4fe5
	ld (iy+011h),a		;4fe8   ; (IY+11h: X de la mano)
	ld a,(iy+000h)		;4feb
	ld (iy+010h),a		;4fee   ; (IY+10h: Y)
	ld a,(iy+002h)		;4ff1
	add a,010h		;4ff4   ; el patron 4 mas alla
	ld (iy+012h),a		;4ff6
	call 06d6eh		;4ff9   ; sus patrones
	ld a,004h		;4ffc   ; C0AB = 4
	ld (0c0abh),a		;4ffe   ; (C0AB)
	ret			;5001
forzudo_arma:
	ld a,(0c043h)		;5002   ; el arma 1: se para (30h)
	cp 001h		;5005
	jr z,forzudo_pegado		;5007   ; (1)
	cp 002h		;5009   ; el arma 2: tambien
	jr z,L_502B		;500b   ; (2)
	ld a,(iy+000h)		;500d   ; el arma 0: solo si el disparo va por debajo de su Y + 6
	add a,006h		;5010   ; Y + 6
	ld c,a			;5012
	ld a,(0c118h)		;5013   ; la Y del globo
	cp c			;5016
	jp c,forzudo_rebota		;5017   ; por encima: rebota
forzudo_pegado:
	ld (iy+003h),030h		;501a   ; estado 30h y el sonido 17h
	ld a,003h		;501e   ; (30h)
	call pon_banco		;5020
	ld a,017h		;5023
	call 0a006h		;5025   ; (A006)
	jp estalla_globo		;5028
L_502B:
	ld (iy+003h),030h		;502b   ; (30h)
	ld a,003h		;502f
	call pon_banco		;5031
	ld a,017h		;5034
	call 0a006h		;5036   ; (A006)
	ret			;5039
forzudo_rebota:
	ld a,003h		;503a   ; el sonido 0Eh y el arma vuelve
	call pon_banco		;503c
	ld a,00eh		;503f
	call 0a006h		;5041   ; (A006)
	jp estalla_globo		;5044
forzudo_parado:
	ld a,(iy+000h)		;5047   ; Y + 4 (cae) y el sprite de la mano fuera
	add a,004h		;504a
	ld (iy+000h),a		;504c
	call 06e69h		;504f   ; sus sprites
	ld (iy+010h),0e0h		;5052   ; la mano fuera
	call fuera_pantalla		;5056   ; fuera de la pantalla: se va
	ret nc			;5059   ; dentro
	ld a,(ix+000h)		;505a
	or 080h		;505d   ; (bit 7)
	ld (ix+000h),a		;505f
	jp esconde_enemigo		;5062   ; sus sprites fuera
gira_y_lado:
	ld a,(iy+003h)		;5065   ; la direccion contraria y el lado (0/1) a C04D
	add a,004h		;5068   ; la contraria
	and 007h		;506a
	ld (iy+003h),a		;506c
	rr a		;506f   ; el bit 2: el lado
	rr a		;5071
	and 001h		;5073
	ld (0c04dh),a		;5075   ; (C04D)
	call 06d6eh		;5078   ; sus patrones
	ret			;507b

; ----------------------------------------------------------------------
; Vuelve al enemigo hacia Lupin (si estan a la misma altura) y le pone el lado y la direccion.
; ----------------------------------------------------------------------
mira_a_lupin:
	xor a			;507c
	ld (0c055h),a		;507d   ; (C055 = 0)
	ld c,(iy+000h)		;5080   ; a la misma Y que Lupin: p00:50AE
	ld a,(0c100h)		;5083   ; la Y de Lupin
	cp c			;5086
	jr z,mira_x		;5087   ; la misma: mira hacia el
	ld hl,04cach		;5089   ; suelo?
	call mira_suelo		;508c   ; suelo?
	ld hl,05bddh		;508f   ; 1 punto
	ld a,(iy+003h)		;5092
	jr z,L_5099		;5095   ; justo encima: sigue
	add a,004h		;5097   ; si no, la contraria
L_5099:
	and 007h		;5099
	ld (iy+003h),a		;509b   ; (IY+3)
	rr a		;509e
	rr a		;50a0
	and 001h		;50a2
	ld (0c04dh),a		;50a4   ; (C04D)
	call 06d6eh		;50a7   ; sus patrones
	ld hl,05bddh		;50aa   ; 1 punto
	ret			;50ad

; ----------------------------------------------------------------------
; A la misma altura: mira hacia Lupin; si esta a menos de 18h, el bit 4 (va a agarrarlo).
; ----------------------------------------------------------------------
mira_x:
	ld a,(0c101h)		;50ae   ; la X de Lupin
	ld c,(iy+001h)		;50b1
	cp c			;50b4
	jr c,L_50CA		;50b5   ; Lupin a la izquierda
	sub c			;50b7
	cp 018h		;50b8   ; a menos de 18h?
	ld a,000h		;50ba
	ld (0c04dh),a		;50bc   ; lado 0: derecha
	ld a,003h		;50bf   ; direccion 3
	jr c,L_50D9		;50c1   ; cerca: el bit 4
L_50C3:
	ld (iy+003h),a		;50c3
	ld hl,05c01h		;50c6   ; 4 puntos
	ret			;50c9
L_50CA:
	ld b,a			;50ca   ; a la izquierda: la distancia al reves
	ld a,c			;50cb
	ld c,b			;50cc
	sub c			;50cd
	cp 012h		;50ce   ; a menos de 12h?
	ld a,001h		;50d0
	ld (0c04dh),a		;50d2   ; lado 1
	ld a,007h		;50d5   ; direccion 7
	jr nc,L_50C3		;50d7
L_50D9:
	or 010h		;50d9   ; + el bit 4: va a agarrarlo
	ld (iy+003h),a		;50db
	ret			;50de

; ----------------------------------------------------------------------
; Tipo 16 (el policia de azul): sus fases en C01E (tabla de p00:50F4): 0 anda hacia Lupin, 1 salta,
; 2 cae, 3 lo atrapa, 4 atontado, 5 se cae.
; ----------------------------------------------------------------------
tipo16_poli:
	ld a,(iy+003h)		;50df   ; recien salido: mirando a la izquierda
	cp 0e0h		;50e2
	jr nz,L_50EA		;50e4   ; ya salido
	ld (iy+003h),007h		;50e6   ; (7)
L_50EA:
	ld a,(0c01eh)		;50ea   ; la fase
	ld hl,050f4h		;50ed   ; la tabla de p00:50F4
	call 070abh		;50f0
	jp (hl)			;50f3   ; a la suya

; ----------------------------------------------------------------------
; DATOS poli_rutinas: Las 6 fases del policia del tipo 16 (p00:50ED)
;   0x50f4..0x5100  (12 bytes)
DATA_poli_rutinas:
	defb 000h,051h,0edh,051h,01ch,052h,052h,052h,06dh,052h,078h,052h	; 50f4  .Q.Q.RRRmRxR

; ======================================================================
; CODIGO 0x5100..0x534a  (586 bytes)
; ======================================================================


poli_anda:
	call hacia_lupin		;5100   ; hacia Lupin (p00:5280)
	ld c,a			;5103   ; C = la direccion hacia Lupin
	ld a,(iy+003h)		;5104
	and 007h		;5107
	cp c			;5109   ; la misma: no gira
	jr z,L_5118		;510a
	ld a,(iy+003h)		;510c
	and 0f0h		;510f   ; gira conservando los bits altos
	or c			;5111
	ld (iy+003h),a		;5112
	call 06d6eh		;5115   ; sus patrones
L_5118:
	ld a,(0c0abh)		;5118   ; atontado: no se mueve
	or a			;511b
	jp nz,poli_golpe		;511c   ; atontado
	ld hl,05befh		;511f   ; un paso hacia su direccion
	ld a,(iy+003h)		;5122
	call paso_dir		;5125   ; B, C = la posicion nueva
	call fuera_pantalla		;5128   ; fuera de la pantalla?
	jp c,poli_fuera		;512b   ; se ha salido
	push bc			;512e
	call 06f60h		;512f   ; choca con algo delante?
	pop bc			;5132
	jr nz,poli_pos		;5133   ; libre: anda
	ld a,001h		;5135   ; si: C01E = 1, a saltarlo
	ld (0c01eh),a		;5137   ; (C01E = 1)
	ld b,(iy+001h)		;513a   ; la posicion de antes
	ld c,(iy+000h)		;513d
poli_pos:
	ld (iy+000h),c		;5140
	ld (iy+001h),b		;5143   ; (IY+1)
	xor a			;5146
	ld (0c01fh),a		;5147   ; (C01F = 0)
	ld hl,04cach		;514a   ; suelo?
	call mira_suelo		;514d   ; suelo?
	jr z,poli_anima		;5150   ; si: sigue
	ld a,002h		;5152   ; no: C01E = 2, a caer
	ld (0c01eh),a		;5154   ; (C01E = 2)
	ld a,(iy+003h)		;5157
	and 007h		;515a
	cp 003h		;515c   ; mirando a la derecha: C05A = 1 (avisa)
	jr nz,poli_anima		;515e   ; no
	ld a,001h		;5160
	ld (0c05ah),a		;5162   ; (C05A = 1)
poli_anima:
	call anima		;5165
poli_toca:
	call 06e69h		;5168   ; sus sprites
	push iy		;516b
	ld bc,0000ch		;516d   ; IY + 12: su otro sprite
	add iy,bc		;5170   ; su segundo sprite
	ld bc,00e1ch		;5172
	call atrapa		;5175   ; atrapa a Lupin? (p00:54D9)
	pop iy		;5178
	ld a,(0c05bh)		;517a   ; no
	or a			;517d
	jr z,poli_golpe		;517e   ; no
	xor a			;5180   ; lo atrapa: C01E = 3
	ld (0c05bh),a		;5181
	ld (0c01eh),a		;5184   ; (C01E = 3)
	ld a,(iy+003h)		;5187   ; la direccion + 10h
	add a,010h		;518a
	cp 070h		;518c   ; hasta 70h
	jr nc,L_5193		;518e
	ld (iy+003h),a		;5190
L_5193:
	ld a,003h		;5193
	ld (0c01eh),a		;5195   ; (C01E = 3)
	dec a			;5198
	ld (0c04dh),a		;5199   ; el cuadro de atrapar
	xor a			;519c
	ld (0c055h),a		;519d   ; (C055 = 0)
	call 06d6eh		;51a0   ; sus patrones
	ld a,003h		;51a3   ; el sonido 0Fh
	call pon_banco		;51a5
	ld a,00fh		;51a8
	call 0a006h		;51aa   ; (A006)
	ld a,008h		;51ad   ; C0AB = 8
	ld (0c0abh),a		;51af   ; (C0AB)
poli_golpe:
	ld bc,00e1eh		;51b2   ; caja 0E1Eh
	call toca		;51b5
	ret z			;51b8   ; nada
	jp c,hiere_lupin		;51b9   ; toca a Lupin: lo hiere
	ld a,004h		;51bc   ; el arma: C01E = 4 (atontado) y el sonido 17h
	ld (0c01eh),a		;51be   ; (C01E = 4)
	ld a,003h		;51c1
	call pon_banco		;51c3
	ld a,017h		;51c6
	call 0a006h		;51c8   ; (A006)
	ld a,(0c043h)		;51cb   ; el arma 2: estalla
	cp 002h		;51ce
	jp nz,estalla_globo		;51d0
	ret			;51d3
poli_fuera:
	ld a,(ix+000h)		;51d4   ; ya no vuelve y C01C = 8
	or 080h		;51d7   ; (bit 7)
	ld (ix+000h),a		;51d9
	ld a,008h		;51dc
	ld (0c01ch),a		;51de   ; (C01C)
	ld a,001h		;51e1
	ld (0c05ah),a		;51e3   ; (C05A = 1)
	xor a			;51e6
	ld (0c01eh),a		;51e7   ; (C01E = 0)
	jp esconde_enemigo		;51ea   ; sus sprites fuera
poli_salta:
	ld a,(0c01fh)		;51ed   ; C01F + 1, hasta 17
	inc a			;51f0
	cp 011h		;51f1
	jr nc,L_51F8		;51f3
	ld (0c01fh),a		;51f5   ; (C01F)
L_51F8:
	ld c,a			;51f8
	ld b,000h		;51f9
	ld hl,046b8h		;51fb   ; la tabla de la subida
	add hl,bc			;51fe
	ld a,(iy+000h)		;51ff
	sub (hl)			;5202   ; Y - eso
	ld (iy+000h),a		;5203
	ld hl,05befh		;5206
	ld a,(iy+003h)		;5209
	call paso_dir		;520c   ; un paso
	call 06f60h		;520f   ; choca?
	jp z,poli_toca		;5212   ; si
poli_fin_fase:
	xor a			;5215   ; C01E = 0
	ld (0c01eh),a		;5216   ; (C01E = 0)
	jp poli_golpe		;5219
poli_cae:
	ld a,(0c01fh)		;521c   ; C01F + 1, hasta 17
	inc a			;521f
	cp 011h		;5220
	jr nc,L_5227		;5222
	ld (0c01fh),a		;5224   ; (C01F)
L_5227:
	ld c,a			;5227   ; baja con la tabla p00:46D1
	ld b,000h		;5228
	ld hl,046d1h		;522a   ; la tabla de la caida
	add hl,bc			;522d
	call mira_suelo		;522e   ; suelo?
	jr z,poli_aterriza		;5231   ; justo encima: aterriza
	ld a,(iy+000h)		;5233
	add a,c			;5236   ; Y + lo que baja
	ld (iy+000h),a		;5237
	call 06e69h		;523a
L_523D:
	call fuera_pantalla		;523d   ; fuera?
	jp c,poli_fuera		;5240   ; si
	ld a,001h		;5243
	ld (0c05bh),a		;5245   ; (C05B = 1)
	jp poli_toca		;5248
poli_aterriza:
	ld a,008h		;524b   ; C09F = 8
	ld (0c09fh),a		;524d   ; (C09F)
	jr poli_fin_fase		;5250
poli_atrapa:
	ld a,(0c0abh)		;5252   ; aun lanzando: nada
	or a			;5255
	jp nz,poli_golpe		;5256   ; aun lanzando
	ld (0c01eh),a		;5259   ; C01E = 0 y el cuadro 0
	ld (0c04dh),a		;525c   ; (C04D, C055 = 0)
	ld (0c055h),a		;525f
	call 06d6eh		;5262   ; sus patrones
	ld a,005h		;5265   ; C01E = 5
	ld (0c01eh),a		;5267   ; (C01E = 5)
	jp poli_golpe		;526a
poli_baja:
	ld a,(iy+000h)		;526d   ; Y + 4
	add a,004h		;5270   ; Y + 4
	ld (iy+000h),a		;5272
	jp L_523D		;5275   ; fuera?
poli_otra:
	ld a,001h		;5278   ; C05B = 1
	ld (0c05bh),a		;527a
	jp poli_anda		;527d   ; a andar

; ----------------------------------------------------------------------
; La direccion hacia Lupin en X: 3 (derecha) o 7 (izquierda), 0 si esta a menos de 40h (bit 7 de la
; direccion: ya decidido); C05B = 1 si esta al otro lado.
; ----------------------------------------------------------------------
hacia_lupin:
	xor a			;5280
	ld (0c04dh),a		;5281   ; (C04D = 0)
	ld (0c055h),a		;5284   ; (C055 = 0)
	ld (0c05bh),a		;5287   ; (C05B = 0)
	ld a,(iy+003h)		;528a
	and 0f0h		;528d   ; los bits altos de la direccion
	cp 060h		;528f   ; 60h o mas: ya decidido
	jr nc,L_52A7		;5291
	ld a,(0c101h)		;5293   ; la X de Lupin
	ld c,a			;5296
	ld a,(iy+001h)		;5297
	sub c			;529a   ; la distancia
	sub 040h		;529b   ; mas de 40h?
	ret z			;529d   ; justo 40h: 0
	jr c,L_52A7		;529e
	sub 040h		;52a0
	ld a,007h		;52a2   ; a la derecha: 7
	ret nc			;52a4
	xor a			;52a5
	ret			;52a6   ; (0)
L_52A7:
	ld a,001h		;52a7
	ld (0c04dh),a		;52a9   ; (C04D = 1)
	ld (0c05bh),a		;52ac   ; (C05B = 1)
	ld a,003h		;52af   ; a la izquierda: 3
	ret			;52b1

; ----------------------------------------------------------------------
; Tipo 2 (el buho): vuela en diagonal rebotando en las paredes (p00:52FC: dos direcciones a la vez, con
; la tabla de p00:534A), hiere a Lupin al tocarlo (y lo tira) y muere con cualquier arma.
; ----------------------------------------------------------------------
tipo2_buho:
	ld a,(iy+003h)		;52b2   ; recien salido: direccion 3
	cp 0e0h		;52b5
	jr nz,L_52BD		;52b7   ; ya salido
	ld (iy+003h),003h		;52b9   ; (3)
L_52BD:
	call buho_rebote		;52bd   ; un paso; si se sale de la pantalla, fuera
	jr c,buho_fuera		;52c0   ; fuera
	ld hl,05bddh		;52c2   ; la animacion del aleteo
	call desliza		;52c5   ; sigue la direccion
	call anima0		;52c8   ; el aleteo
	call 06e69h		;52cb   ; sus sprites
	ld bc,00e0eh		;52ce   ; toca?
	call toca		;52d1   ; caja 0E0Eh
	ret z			;52d4   ; nada
	ld de,(0c089h)		;52d5
	jp nc,buho_arma		;52d9   ; le da el arma
	ld a,005h		;52dc   ; toca a Lupin: C051 = 5 (tocado y cae) y el buho estalla
	ld (0c051h),a		;52de
	jp muere_15		;52e1   ; (estalla)
buho_arma:
	ld a,(0c043h)		;52e4   ; el arma 2: estalla con un sonido; las otras, con el otro
	cp 002h		;52e7
	jp z,muere_15		;52e9   ; (15h)
	jp muere		;52ec   ; (el otro)
buho_fuera:
	ld (iy+001h),0e0h		;52ef   ; X = E0: fuera, 60 cuadros (C0A3) hasta el siguiente
	ld a,03ch		;52f3   ; 60 cuadros
	ld (0c0a3h),a		;52f5
	call esconde_enemigo		;52f8   ; sus sprites fuera
	ret			;52fb

; ----------------------------------------------------------------------
; El paso en diagonal: prueba la direccion y la de 90 grados al lado; segun cual choque (C004 bits
; 0 y 1) gira 90 grados a un lado o al otro (tabla de p00:534A).
; ----------------------------------------------------------------------
buho_rebote:
	ld a,(iy+003h)		;52fc
	and 007h		;52ff   ; solo las direcciones impares (diagonales)
	ret z			;5301   ; la 0: nada
	ld hl,05bddh		;5302   ; 1 punto
	call paso_dir		;5305   ; la posicion nueva
	ld a,0f0h		;5308
	cp b			;530a
	ret c			;530b   ; fuera
	ld a,0d0h		;530c
	cp c			;530e
	ret c			;530f   ; fuera
	call 06f60h		;5310   ; choca?
	ld a,000h		;5313   ; no: 0
	jp nz,L_531A		;5315
	ld a,001h		;5318   ; si: 1
L_531A:
	ld (0c004h),a		;531a   ; C004 bit 0: choca de frente
	ld a,(iy+003h)		;531d   ; la direccion - 2 (90 grados a la izquierda)
	sub 002h		;5320   ; - 2: 90 grados
	and 007h		;5322
	ld hl,05befh		;5324   ; 2 puntos
	call paso_dir		;5327   ; la de al lado
	ld a,0f0h		;532a
	cp b			;532c
	ret c			;532d   ; fuera
	ld a,0d0h		;532e
	cp c			;5330
	ret c			;5331   ; fuera
	call 06f60h		;5332   ; choca?
	jp nz,L_5340		;5335   ; no
	ld a,(0c004h)		;5338   ; choca tambien: C004 bit 1
	or 002h		;533b   ; (bit 1)
	ld (0c004h),a		;533d
L_5340:
	ld a,(0c004h)		;5340   ; segun C004, la tabla de p00:534A
	ld hl,0534ah		;5343   ; segun los dos bits
	call 070abh		;5346
	jp (hl)			;5349   ; a la que toque

; ----------------------------------------------------------------------
; DATOS buho_rutinas: Los 4 giros del buho del tipo 2 segun C004 (p00:5343)
;   0x534a..0x5352  (8 bytes)
DATA_buho_rutinas:
	defb 052h,053h,05ch,053h,05ch,053h,05dh,053h	; 534a  RS\S\S]S

; ======================================================================
; CODIGO 0x5352..0x566c  (794 bytes)
; ======================================================================


gira_izq:
	ld a,(iy+003h)		;5352   ; direccion - 2
	sub 002h		;5355
	and 007h		;5357   ; (8 direcciones)
	ld (iy+003h),a		;5359
sigue_recto:
	ret			;535c
gira_der:
	ld a,(iy+003h)		;535d   ; direccion + 2 hasta que no choque
	add a,002h		;5360
	and 007h		;5362   ; (8)
	ld (iy+003h),a		;5364
	ld hl,05befh		;5367   ; 2 puntos
	call paso_dir		;536a
	call 06f60h		;536d   ; choca?
	jr z,gira_der		;5370   ; si: otra vez
	xor a			;5372
	ret			;5373

; ----------------------------------------------------------------------
; Tipo 13 (el de azul en el trineo): baja deslizandose; si toca a Lupin, lo hiere; el arma 2 lo mata
; y las otras lo frenan; a los 5 golpes estalla. Cuando choca, para y luego sube y vuelve.
; ----------------------------------------------------------------------
tipo13_trineo:
	ld a,(iy+003h)		;5374   ; recien salido: direccion 0
	cp 0e0h		;5377
	jr nz,L_537F		;5379   ; ya salido
	ld (iy+003h),000h		;537b   ; (0)
L_537F:
	ld bc,00e1fh		;537f   ; toca? (caja 0E1Fh)
	push ix		;5382
	call toca		;5384   ; caja 0E1Fh
	pop ix		;5387
	jr z,trineo_mueve		;5389   ; nada
	jp c,empuja_lupin		;538b   ; a Lupin
	ld a,(0c043h)		;538e   ; el arma 1: estalla
	cp 001h		;5391
	jp z,muere		;5393   ; (1)
	cp 002h		;5396   ; el arma 2: estalla con el otro sonido
	jp z,muere_16		;5398   ; (2)
	ld de,(0c089h)		;539b   ; el arma 0: un golpe mas en su estado
	ld a,(de)			;539f   ; los golpes
	inc a			;53a0
	cp 005h		;53a1   ; a los 5: estalla
	ld (de),a			;53a3   ; (C089)
	jr nc,trineo_muere		;53a4   ; 5: estalla
	ld a,003h		;53a6   ; el sonido 14h
	call pon_banco		;53a8
	ld a,014h		;53ab
	call 0a006h		;53ad   ; (A006)
	call estalla_globo		;53b0   ; el arma vuelve
	ld a,(iy+000h)		;53b3   ; Y - 16: el golpe lo echa atras
	sub 010h		;53b6   ; (Y - 16)
	ld (iy+000h),a		;53b8
	ld (iy+003h),003h		;53bb   ; direccion 3
	ld hl,05c01h		;53bf   ; 4 puntos
	call paso_enemigo		;53c2   ; un paso atras
	ld a,004h		;53c5   ; C01C = 4
	ld (0c01ch),a		;53c7
	jr nc,trineo_mueve		;53ca   ; dentro
trineo_fuera:
	ld a,(ix+000h)		;53cc
	or 080h		;53cf   ; (bit 7)
	ld (ix+000h),a		;53d1
	jp esconde_enemigo		;53d4   ; sus sprites fuera
trineo_muere:
	xor a			;53d7   ; estado a 0 y estalla
	ld (de),a			;53d8   ; (C089)
	call estalla_globo		;53d9
	jp muere_16		;53dc   ; estalla
trineo_mueve:
	xor a			;53df   ; C01D = 0
	ld (0c01dh),a		;53e0   ; (C01D)
	ld a,(iy+003h)		;53e3   ; parado (direccion 0): baja
	or a			;53e6
	jr z,trineo_paso		;53e7   ; baja
	ld a,(0c01ch)		;53e9   ; C01C - 1
	dec a			;53ec
	ld (0c01ch),a		;53ed   ; (C01C)
	jr nz,trineo_paso		;53f0   ; aun no
	ld a,(iy+003h)		;53f2
	cp 003h		;53f5   ; en la direccion 3
	jr nz,trineo_para		;53f7
	ld a,(iy+000h)		;53f9
	sub 010h		;53fc   ; Y - 16...
	ld (iy+000h),a		;53fe
	ld (iy+003h),007h		;5401   ; ...direccion 7...
	ld a,00ch		;5405   ; ...y 12 cuadros
	ld (0c01ch),a		;5407
	jr trineo_paso		;540a   ; a mover
trineo_para:
	xor a			;540c
	ld (iy+003h),a		;540d   ; (direccion 0)
trineo_paso:
	ld hl,05befh		;5410   ; 2 puntos
	call paso_enemigo		;5413   ; un paso; fuera de la pantalla: se va
	jr c,trineo_fuera		;5416   ; fuera
	ld hl,04cach		;5418   ; suelo?
	call mira_suelo		;541b   ; suelo?
	jr z,trineo_toca		;541e   ; si: sigue
	ld a,(iy+000h)		;5420   ; no: Y + 4
	add a,004h		;5423
	ld (iy+000h),a		;5425   ; Y + 4
trineo_toca:
	call 06e69h		;5428   ; sus sprites
	call anima0		;542b   ; la animacion
	ld bc,(0c0adh)		;542e   ; C0AD: el tiempo hasta que vuelve a atrapar
	ld a,b			;5432
	or c			;5433
	ld (0c05bh),a		;5434   ; (C05B)
	ld bc,0000ch		;5437   ; el segundo sprite (IY+12)
	add iy,bc		;543a   ; IY + 12
	ld bc,00e1ch		;543c   ; caja 0E1Ch
	call atrapa		;543f   ; atrapa a Lupin? (p00:54D9)
	ld a,(0c05bh)		;5442
	or a			;5445
	ret z			;5446   ; no
	ld bc,00078h		;5447   ; si: 120 cuadros
	ld (0c0adh),bc		;544a   ; (C0AD)
	xor a			;544e
	ld (0c05bh),a		;544f
	ret			;5452   ; hecho

; ----------------------------------------------------------------------
; Lupin delante del enemigo: se lo lleva por delante (C051 bit 1, X de Lupin = la suya - 30); al
; minuto (60 cuadros de C01D), C051 = 11h y Lupin cae (p00:4C2F).
; ----------------------------------------------------------------------
empuja_lupin:
	ld a,(0c100h)		;5453   ; Lupin delante (su Y + 1Ch)?
	add a,01ch		;5456   ; + 1Ch
	ld c,a			;5458
	ld a,(iy+000h)		;5459
	add a,004h		;545c   ; Y + 4
	cp c			;545e
	jr nc,lo_lleva		;545f   ; delante: se lo lleva
	call hiere_de_lado		;5461   ; no: lo hiere (p00:5D7F)
	jp trineo_mueve		;5464   ; a mover
lo_lleva:
	ld a,(0c051h)		;5467   ; C051 bit 1: agarrado
	or 002h		;546a
	ld (0c051h),a		;546c   ; (C051)
	ld a,(iy+000h)		;546f   ; Lupin 30 puntos por encima...
	sub 01eh		;5472   ; Y - 30
	ld (0c100h),a		;5474   ; (la Y de Lupin)
	ld a,(0c01dh)		;5477   ; C01D + 1 hasta 60
	inc a			;547a
	ld (0c01dh),a		;547b   ; (C01D)
	cp 03ch		;547e
	jp c,trineo_mueve		;5480   ; aun no
	ld a,011h		;5483   ; C051 = 11h: tocado y sube
	ld (0c051h),a		;5485   ; (C051 = 11h)
	jp muere_16		;5488   ; estalla

; ----------------------------------------------------------------------
; Tipo 17: atrapa a Lupin con su segundo sprite (p00:54D9) y lo lleva; el arma 2 lo mata, las
; otras lo hieren.
; ----------------------------------------------------------------------
tipo17_tiburon:
	ld bc,00e1fh		;548b   ; caja 0E1Fh
	push ix		;548e
	call toca		;5490   ; toca? (caja 0E1Fh)
	pop ix		;5493
	jr z,tiburon_mueve		;5495   ; nada
	ld de,(0c089h)		;5497
	jp c,empuja_lupin		;549b   ; a Lupin: se lo lleva
	ld a,(ix+000h)		;549e   ; le da el arma: ya no vuelve
	or 080h		;54a1
	ld (ix+000h),a		;54a3   ; (bit 7)
	ld a,(0c043h)		;54a6   ; la 2: estalla
	cp 002h		;54a9
	jp nz,muere		;54ab   ; las otras
	jp muere_15		;54ae
tiburon_mueve:
	call anima0		;54b1   ; la animacion
	ld bc,(0c0adh)		;54b4   ; C0AD: el tiempo hasta que vuelve a atrapar
	ld a,b			;54b8
	or c			;54b9
	ld (0c05bh),a		;54ba   ; (C05B)
	ld bc,00004h		;54bd   ; el segundo sprite
	add iy,bc		;54c0   ; IY + 4: la mano
	ld bc,00e0eh		;54c2   ; caja 0E0Eh
	call atrapa		;54c5   ; atrapa?
	ld a,(0c05bh)		;54c8
	or a			;54cb
	ret z			;54cc   ; no
	ld bc,000b4h		;54cd   ; si: 180 cuadros
	ld (0c0adh),bc		;54d0   ; (C0AD)
	xor a			;54d4
	ld (0c05bh),a		;54d5   ; (C05B = 0)
	ret			;54d8

; ----------------------------------------------------------------------
; El sprite de IY+4 es la mano: si esta libre (Y = E0) y Lupin la toca (caja BC), la pone sobre
; Lupin (Y + 12, X, el patron + 4, 7) y C05B = 1. Si ya agarra, la mueve hacia el enemigo y la quita
; al tocarlo.
; ----------------------------------------------------------------------
atrapa:
	ld a,(iy+004h)		;54d9   ; la mano esta fuera?
	cp 0e0h		;54dc
	jr nz,mano_vuelve		;54de   ; fuera: puede agarrar
	ld a,(0c05bh)		;54e0   ; ya agarro antes: nada
	or a			;54e3
	jp nz,c05b_cero		;54e4
	ld ix,0c100h		;54e7   ; toca a Lupin?
	ld de,00e1fh		;54eb   ; caja de Lupin
	call toca_y		;54ee   ; en Y?
	or a			;54f1
	ld (0c05bh),a		;54f2   ; (C05B)
	ret z			;54f5   ; no
	ld a,(iy+000h)		;54f6   ; la mano en Lupin
	sub c			;54f9
	add a,00ch		;54fa   ; + 12
	ld (iy+004h),a		;54fc   ; su Y
	ld a,(iy+001h)		;54ff
	ld (iy+005h),a		;5502   ; su X
	ld a,(iy+002h)		;5505
	add a,004h		;5508   ; el patron + 4
	ld (iy+006h),a		;550a
	ld (iy+007h),007h		;550d   ; direccion 7
	ld a,001h		;5511   ; C05B = 1: agarrado
	ld (0c05bh),a		;5513   ; (C05B = 1)
	ret			;5516
mano_vuelve:
	xor a			;5517   ; C05B = 0
	ld (0c05bh),a		;5518
	ld bc,00004h		;551b   ; la mano (IY+4)
	add iy,bc		;551e   ; (IY+4)
	ld bc,00602h		;5520   ; caja 0602h
	call toca		;5523
	jr z,mano_paso		;5526   ; nada: sigue
	ld (iy+000h),0e0h		;5528   ; si: la mano fuera
	jp c,hiere_lupin		;552c   ; ...y si es a Lupin, herido
	ld a,(0c043h)		;552f   ; la 2: nada
	cp 002h		;5532   ; el arma 2
	jp nz,mano_arma		;5534   ; (las otras)
	ret			;5537
mano_arma:
	ld a,003h		;5538   ; el sonido 0Eh y el arma vuelve
	call pon_banco		;553a
	ld a,00eh		;553d
	call 0a006h		;553f
	jp estalla_globo		;5542
mano_paso:
	ld a,(0c038h)		;5545   ; la mano con el tipo 14h
	push af			;5548
	ld a,014h		;5549   ; el tipo 14h...
	ld (0c038h),a		;554b
	ld hl,05c01h		;554e   ; un paso con la tabla de p00:5C01 (4 puntos)
	call paso_enemigo		;5551   ; ...un paso
	jr nc,L_555A		;5554   ; dentro
	ld (iy+000h),0e0h		;5556   ; fuera: Y = E0
L_555A:
	pop af			;555a
	ld (0c038h),a		;555b   ; el tipo de antes
	ld a,(iy+003h)		;555e   ; en la direccion 3: la mano fuera
	cp 003h		;5561   ; (direccion 3)
	ret nz			;5563
	ld (iy+000h),0e0h		;5564   ; la mano fuera
	ret			;5568
c05b_cero:
	xor a			;5569   ; C05B = 0
	ld (0c05bh),a		;556a
	ret			;556d
tipo0_nada:
	or a			;556e   ; el tipo 0 (el de Lupin) no hace nada
	or a			;556f
	ret			;5570

; ----------------------------------------------------------------------
; Tipo 11 (la seta rosa): sube un punto si no tiene suelo, anima y si toca a Lupin lo hiere; con un
; arma, estalla.
; ----------------------------------------------------------------------
tipo11_seta:
	ld hl,04cach		;5571   ; la tabla del suelo
	call mira_suelo		;5574   ; suelo?
	jr z,L_557C		;5577   ; si: quieta
	inc (iy+000h)		;5579   ; no: Y + 1
L_557C:
	call anima0		;557c
	call 06e69h		;557f   ; sus sprites
	ld bc,00e0eh		;5582   ; toca?
	call toca		;5585   ; caja 0E0Eh
	ret z			;5588   ; nada
	jp nc,seta_arma		;5589   ; el arma: estalla
	jp hiere_y_gira		;558c   ; Lupin: herido

; ----------------------------------------------------------------------
; Tipo 18 (la otra seta): anda de lado a lado (tabla de p00:5BDD) dando la vuelta en los bordes.
; ----------------------------------------------------------------------
tipo18_seta:
	ld a,(iy+003h)		;558f   ; recien salida: direccion 1
	cp 0e0h		;5592
	jr nz,L_559B		;5594   ; ya salida
	ld a,001h		;5596
	ld (iy+003h),a		;5598   ; (direccion 1)
L_559B:
	ld hl,05bddh		;559b   ; 1 punto
	call paso_enemigo		;559e
	jr c,seta_gira		;55a1   ; fuera: gira
	ld a,(iy+000h)		;55a3   ; por encima de Y = 10h: gira
	cp 010h		;55a6
	jr nc,seta_toca		;55a8   ; mas abajo: sigue
seta_gira:
	ld a,(iy+003h)		;55aa
	add a,004h		;55ad   ; la contraria
	and 007h		;55af
	ld (iy+003h),a		;55b1
seta_toca:
	call anima0		;55b4   ; la animacion
	call 06e69h		;55b7   ; sus sprites
	ld bc,00e0eh		;55ba   ; caja 0E0Eh
	call toca		;55bd
	ret z			;55c0   ; nada
	ld de,(0c089h)		;55c1
	jp nc,seta_arma		;55c5   ; el arma
	jp hiere_lupin		;55c8   ; a Lupin
seta_arma:
	ld a,(0c043h)		;55cb   ; el arma 2: estalla; las otras la matan con sonido
	cp 002h		;55ce
	jp nz,muere		;55d0   ; (las otras)
	jp muere_15		;55d3   ; (la 2)

; ----------------------------------------------------------------------
; Tipos 4 y 19 (la medusa): en su fase (C01C/IY+3 bits 4-5) baja hacia Lupin; si lo toca le
; quita un arma... (p00:56E2, el sonido 19h y C051 = 5). El arma 0 dos veces o la 1/2 la matan.
; ----------------------------------------------------------------------
tipo4_medusa:
	ld a,(iy+003h)		;55d6   ; recien salida: 20h
	cp 0e0h		;55d9
	jr nz,L_55E1		;55db   ; ya salida
	ld (iy+003h),020h		;55dd   ; (20h)
L_55E1:
	push ix		;55e1
	ld bc,00f0fh		;55e3   ; caja 0F0Fh
	call toca		;55e6
	pop ix		;55e9
	jr z,medusa_mueve		;55eb   ; nada
	jr c,medusa_toca		;55ed   ; a Lupin
	ld a,(0c043h)		;55ef   ; el arma 1: estalla
	cp 001h		;55f2
	jr z,medusa_muere		;55f4   ; (1)
	cp 002h		;55f6   ; la 2: el otro
	jp z,medusa_2		;55f8   ; (2)
	ld de,(0c089h)		;55fb   ; la 0: un golpe mas
	ld a,(de)			;55ff   ; los golpes
	inc a			;5600
	cp 002h		;5601   ; al segundo, muere
	jp nc,medusa_muere		;5603
	ld (de),a			;5606
	ld a,003h		;5607   ; el sonido 13h
	call pon_banco		;5609
	ld a,013h		;560c
	call 0a006h		;560e
	call estalla_globo		;5611
	ld a,001h		;5614   ; la direccion 1, el cuadro 0
	ld (0c04dh),a		;5616
	xor a			;5619
	ld (0c055h),a		;561a
	call 06d6eh		;561d
	ret			;5620
medusa_muere:
	ld a,(ix+000h)		;5621   ; ya no vuelve y estalla
	or 080h		;5624
	ld (ix+000h),a		;5626
	jp muere		;5629
medusa_toca:
	ld a,(0c100h)		;562c   ; Lupin debajo (entre su Y + 4 y su Y + 24h)?
	add a,01ch		;562f
	ld c,a			;5631
	ld a,(iy+000h)		;5632
	add a,004h		;5635
	cp c			;5637
	jr nc,medusa_hiere		;5638
	add a,020h		;563a
	cp c			;563c
	jr nc,medusa_lado		;563d
	call cae_encima		;563f   ; si: le cae encima (p00:56E2)
	jr medusa_mueve		;5642
medusa_hiere:
	call hiere_lupin		;5644
	jr medusa_mueve		;5647
medusa_2:
	ld a,(ix+000h)		;5649   ; ya no vuelve y estalla con el otro sonido
	or 080h		;564c
	ld (ix+000h),a		;564e
	jp empieza_estallar		;5651
medusa_lado:
	call hiere_de_lado		;5654   ; de lado: herido (p00:5D7F)
medusa_mueve:
	ld a,(0c038h)		;5657   ; el tipo 13h: no se mueve
	cp 013h		;565a
	jr z,$+22		;565c
	ld b,(iy+003h)		;565e   ; la fase, de IY+3 bits 4-5 (p01:7095)...
	call 07095h		;5661
	ld a,b			;5664   ; ...en la tabla de p00:566C
	ld hl,0566ch		;5665
	call 070abh		;5668
	jp (hl)			;566b

; ----------------------------------------------------------------------
; DATOS medusa_rutinas: Las 3 fases de la medusa del tipo 4 (p00:5665)
;   0x566c..0x5672  (6 bytes)
DATA_medusa_rutinas:
	defb 072h,056h,08dh,056h,0b9h,056h	; 566c

; ======================================================================
; CODIGO 0x5672..0x570e  (156 bytes)
; ======================================================================


medusa_espera:
	call anima0		;5672
	call 06e69h		;5675
	ld a,(0c053h)		;5678   ; Lupin saltando (C053 = 1)?
	cp 001h		;567b
	ret nz			;567d
	ld a,(0c0a9h)		;567e   ; C0A9 ya corre: nada
	or a			;5681
	ret nz			;5682
	ld (iy+003h),010h		;5683   ; si: la fase 1 y C0A9 = 5
	ld a,005h		;5687
	ld (0c0a9h),a		;5689
	ret			;568c
medusa_sube:
	ld a,c			;568d   ; 12 cuadros subiendo (la tabla de p00:46B8)
	inc a			;568e
	cp 00dh		;568f
	jr c,medusa_paso		;5691
	ld (iy+003h),020h		;5693   ; luego la fase 2
	ret			;5697
medusa_paso:
	or 010h		;5698   ; la fase 1 (subiendo)
	ld (iy+003h),a		;569a
	and 00fh		;569d   ; el cuadro de la subida
	ld c,a			;569f
	ld b,000h		;56a0
	ld hl,046b8h		;56a2   ; la tabla del salto de Lupin
	add hl,bc			;56a5
	ld a,(iy+000h)		;56a6
	sub (hl)			;56a9   ; Y - lo que toque
medusa_y:
	ld (iy+000h),a		;56aa   ; la Y
	ld a,001h		;56ad   ; el cuadro 1
	ld (0c04dh),a		;56af
	call anima		;56b2   ; la animacion
	call 06e69h		;56b5   ; sus sprites
	ret			;56b8
medusa_baja:
	ld a,c			;56b9   ; 14 cuadros bajando (p00:46D1)
	inc a			;56ba
	cp 00fh		;56bb
	jr c,L_56C4		;56bd
	or 020h		;56bf
	ld (iy+003h),a		;56c1
L_56C4:
	and 00fh		;56c4
	ld c,a			;56c6
	ld b,000h		;56c7
	ld hl,046d1h		;56c9
	add hl,bc			;56cc
	call mira_suelo		;56cd   ; suelo?
	jr z,medusa_suelo		;56d0
	ld a,(iy+000h)		;56d2
	add a,c			;56d5
	jr medusa_y		;56d6
medusa_suelo:
	ld (iy+003h),000h		;56d8   ; en el suelo: fase 0 y C05A = 4 (avisa)
	ld a,004h		;56dc
	ld (0c05ah),a		;56de
	ret			;56e1
cae_encima:
	ld a,003h		;56e2   ; el sonido 19h y C051 = 5: Lupin tocado y aplastado
	call pon_banco		;56e4
	ld a,019h		;56e7
	call 0a006h		;56e9
	ld a,005h		;56ec
	ld (0c051h),a		;56ee
	ret			;56f1

; ----------------------------------------------------------------------
; Tipo 5 (la colmena que gotea): quieta en el techo; si Lupin pasa debajo, le hiere.
; ----------------------------------------------------------------------
tipo5_colmena:
	ld a,(iy+003h)		;56f2   ; recien salida: direccion 1
	cp 0e0h		;56f5
	jr nz,L_56FE		;56f7
	ld a,001h		;56f9
	ld (iy+003h),a		;56fb
L_56FE:
	ld bc,00f0fh		;56fe   ; toca?
	call toca		;5701
	jr z,$+38		;5704
	jp nc,estalla_globo		;5706   ; el arma: vuelve
	ld a,(0c100h)		;5709   ; Lupin...
	jr $+14		;570c

; ----------------------------------------------------------------------
; DATOS resto_570E: `add a,1Ch / ld c,a / ld a,(iy+0) / add a,4 / cp c / jp
;   c,5D7Fh`: el `jr` de p00:570C lo salta y nadie mas llega (la misma cuenta
;   que p00:581A)
;   0x570e..0x571a  (12 bytes)
DATA_resto_570E:
	defb 0c6h,01ch,04fh,0fdh,07eh,000h,0c6h,004h,0b9h,0dah,07fh,05dh	; 570e  ..O.~......]

; ======================================================================
; CODIGO 0x571a..0x59f4  (730 bytes)
; ======================================================================


colmena_agarra:
	ld a,(0c051h)		;571a   ; C051 bit 1: agarrado, Lupin 29 puntos por encima
	or 002h		;571d
	ld (0c051h),a		;571f
	ld a,(iy+000h)		;5722
	sub 01dh		;5725
	ld (0c100h),a		;5727
colmena_paso:
	ld hl,05bddh		;572a
	call paso_enemigo		;572d   ; un paso; si choca o sale...
	jr c,L_5739		;5730
	ld a,(iy+000h)		;5732   ; ...o pasa de Y = 40h...
	cp 040h		;5735
	jr nc,colmena_pos		;5737
L_5739:
	ld a,(iy+003h)		;5739   ; ...gira
	add a,004h		;573c
	and 007h		;573e
	ld (iy+003h),a		;5740
colmena_pos:
	call 06e69h		;5743
	ret			;5746

; ----------------------------------------------------------------------
; Tipo 3 (el robot): va y viene; si toca a Lupin, lo hiere; el arma 1 lo mata, la 2 tambien y la
; 0 tres veces.
; ----------------------------------------------------------------------
tipo3_robot:
	ld a,(iy+003h)		;5747   ; recien salido: direccion 7
	cp 0e0h		;574a
	jr nz,L_5752		;574c
	ld (iy+003h),007h		;574e
L_5752:
	ld hl,05bddh		;5752   ; un paso; fuera: se va
	call paso_enemigo		;5755
	jp c,esconde_enemigo		;5758
	push ix		;575b
	call anima0		;575d
	call 06e69h		;5760
	ld bc,00e0eh		;5763   ; toca?
	call toca		;5766
	pop ix		;5769
	ret z			;576b
	jp c,hiere_y_gira		;576c   ; Lupin: herido y gira
	ld a,(0c043h)		;576f   ; el arma 1: estalla
	cp 001h		;5772
	jp z,robot_muere		;5774
	cp 002h		;5777   ; la 2: el otro
	jp z,medusa_2		;5779
	ld de,(0c089h)		;577c   ; la 0: un golpe mas
	ld a,(de)			;5780
	inc a			;5781
	cp 004h		;5782   ; al cuarto, muere
	jp z,robot_muere		;5784
	ld (de),a			;5787
	ld a,003h		;5788   ; el sonido 13h y el arma vuelve
	call pon_banco		;578a
	ld a,013h		;578d
	call 0a006h		;578f
	call estalla_globo		;5792
	jp gira		;5795
robot_muere:
	ld a,(ix+000h)		;5798
	or 080h		;579b
	ld (ix+000h),a		;579d
	jp muere		;57a0

; ----------------------------------------------------------------------
; Un paso del enemigo de IY en su direccion (IY+3) con la tabla HL (p00:5BDD de 1 punto, 5BEF de 2,
; 5C01 de 4, 5C13 de 8). Si se sale de la pantalla (X > F0h o Y > D7h): acarreo. Si choca
; (p01:6F60) da la vuelta y no se mueve.
; ----------------------------------------------------------------------
paso_enemigo:
	ld a,(iy+003h)		;57a3   ; la direccion
	and 007h		;57a6
	call paso_dir		;57a8   ; B = X + dX, C = Y + dY
	ld a,0f0h		;57ab   ; fuera por los lados?
	cp b			;57ad
	jr c,fuera		;57ae
	ld a,0d7h		;57b0   ; fuera por abajo?
	cp c			;57b2
	jr c,fuera		;57b3
	push bc			;57b5
	call 06f60h		;57b6   ; choca?
	pop bc			;57b9
	jr nz,pon_pos		;57ba
	ld a,(iy+003h)		;57bc   ; si: la direccion contraria (+4), conservando los bits altos
	and 0f0h		;57bf
	ld e,a			;57c1
	ld a,(iy+003h)		;57c2
	add a,004h		;57c5
	and 007h		;57c7
	or e			;57c9
	ld (iy+003h),a		;57ca
	ld b,(iy+001h)		;57cd   ; y se queda donde estaba
	ld c,(iy+000h)		;57d0
pon_pos:
	ld (iy+000h),c		;57d3   ; la posicion nueva; sin acarreo
	ld (iy+001h),b		;57d6
	or a			;57d9
	ret			;57da
fuera:
	scf			;57db   ; acarreo: se ha salido
	ret			;57dc

; ----------------------------------------------------------------------
; Tipo 6 (los ojos): flota y se acerca a Lupin; al tocarlo lo agarra y lo sube 30 puntos (C051
; bit 1). El arma 1 o la 2 lo matan, la 0 cinco veces.
; ----------------------------------------------------------------------
tipo6_ojos:
	ld a,(iy+003h)		;57dd   ; recien salido: direccion 3
	cp 0e0h		;57e0
	jr nz,L_57E8		;57e2
	ld (iy+003h),003h		;57e4
L_57E8:
	ld bc,00e0eh		;57e8   ; toca?
	call toca		;57eb
	jr z,ojos_mueve		;57ee
	jr c,ojos_lupin		;57f0
	ld a,(0c043h)		;57f2   ; el arma 1: estalla
	cp 001h		;57f5
	jp z,muere		;57f7
	cp 002h		;57fa   ; la 2: el otro
	jp z,muere_15		;57fc
	ld de,(0c089h)		;57ff   ; la 0: un golpe mas, al quinto muere
	ld a,(de)			;5803
	inc a			;5804
	cp 005h		;5805
	jp z,muere		;5807
	ld (de),a			;580a
	ld a,003h		;580b
	call pon_banco		;580d
	ld a,013h		;5810
	call 0a006h		;5812
	call estalla_globo		;5815
	jr ojos_mueve		;5818
ojos_lupin:
	ld a,(0c100h)		;581a   ; Lupin bajo el (su Y + 1Ch)?
	add a,01ch		;581d   ; + 1Ch: la Y de sus pies
	ld c,a			;581f
	ld a,(iy+000h)		;5820
	add a,004h		;5823   ; la Y de los ojos + 4
	cp c			;5825
	jr nc,ojos_agarra		;5826   ; por debajo de los pies: lo agarra
	add a,020h		;5828   ; + 20h
	cp c			;582a
	jr nc,ojos_hiere		;582b   ; lejos: lo hiere de lado
	call cae_encima		;582d   ; entre medias: le cae encima
	jr ojos_mueve		;5830
ojos_agarra:
	ld a,(0c051h)		;5832   ; C051 bit 1: agarrado
	or 002h		;5835
	ld (0c051h),a		;5837
	ld a,(iy+000h)		;583a   ; Lupin 30 puntos por encima
	sub 01eh		;583d
	ld (0c100h),a		;583f
	ld a,(iy+003h)		;5842   ; segun la direccion, empuja a Lupin 2 puntos a un lado
	cp 005h		;5845
	jp z,ojos_baja		;5847
	cp 001h		;584a
	jp z,ojos_baja		;584c
	cp 007h		;584f
	ld c,002h		;5851
	jr nz,mueve_lupin_x		;5853
	ld c,0feh		;5855
mueve_lupin_x:
	ld a,(0c101h)		;5857
	add a,c			;585a
	ld (0c101h),a		;585b
	jr ojos_mueve		;585e
ojos_hiere:
	call hiere_de_lado		;5860
ojos_mueve:
	ld a,(iy+003h)		;5863   ; direccion 5 o 1: sube o baja (p00:58D4, 58F8)
	cp 005h		;5866
	jp z,ojos_baja		;5868
	cp 001h		;586b
	jp z,ojos_sube		;586d
	ld a,(0c018h)		;5870   ; C018: cuadros parado
	or a			;5873
	jp nz,ojos_espera		;5874
	ld hl,05befh		;5877   ; un paso; fuera: se va
	call paso_enemigo		;587a
	jp c,esconde_enemigo		;587d
	call anima0		;5880
	call 06e69h		;5883
	ld ix,0c100h		;5886   ; Lupin cerca (caja 0E0E / 011E)?
	ld bc,00e0eh		;588a
	ld de,0011eh		;588d
	call toca_x		;5890
	or a			;5893
	ret z			;5894
	ld a,010h		;5895   ; si: 16 cuadros quieto (C018)
	ld (0c018h),a		;5897
	ld a,(0c019h)		;589a   ; C019 + 1, a los 5 gira hacia Lupin
	inc a			;589d
	ld (0c019h),a		;589e
	cp 005h		;58a1
	ret nz			;58a3
	ld (iy+003h),a		;58a4
	ld a,(0c101h)		;58a7
	ld (iy+001h),a		;58aa
	xor a			;58ad
	ld (0c019h),a		;58ae
	ret			;58b1
ojos_espera:
	ld hl,05befh		;58b2
	call paso_enemigo		;58b5
	jp c,esconde_enemigo		;58b8
	call anima0		;58bb
	call 06e69h		;58be
	ld a,(0c018h)		;58c1   ; C018 - 1
	dec a			;58c4
	ld (0c018h),a		;58c5
	ret nz			;58c8
	ld a,(iy+003h)		;58c9   ; al acabar, gira
	add a,004h		;58cc
	and 007h		;58ce
	ld (iy+003h),a		;58d0
	ret			;58d3
ojos_baja:
	ld a,(iy+000h)		;58d4   ; cabe 16 mas abajo?
	add a,010h		;58d7
	ld c,a			;58d9
	ld b,(iy+001h)		;58da
	call 06f60h		;58dd
	jp nz,ojos_y		;58e0
	ld (iy+003h),001h		;58e3   ; no: direccion 1, a subir
ojos_y:
	inc (iy+000h)		;58e7   ; Y + 1
	ld a,(0c019h)		;58ea
	inc a			;58ed
ojos_cuenta:
	ld (0c019h),a		;58ee
	call anima0		;58f1
	call 06e69h		;58f4
	ret			;58f7
ojos_sube:
	dec (iy+000h)		;58f8   ; Y - 1
	ld a,(0c019h)		;58fb
	dec a			;58fe
	jr nz,ojos_cuenta		;58ff
	ld bc,00000h		;5901   ; al acabar: C018 = C019 = 0, direccion 7
	ld (0c018h),bc		;5904
	ld (iy+003h),007h		;5908
	ret			;590c

; ----------------------------------------------------------------------
; Tipo 9 (el maton): va y viene; si Lupin lo toca, este lo derriba (p00:4D8C); el arma 1/2 lo
; matan, la 0 lo para 32 cuadros (C09D) y a la vez lo hace girar.
; ----------------------------------------------------------------------
tipo9_maton:
	ld a,(iy+003h)		;590d   ; 30h: muriendo, cae (p00:598C)
	cp 030h		;5910
	jp z,maton_cae		;5912
	ld a,(iy+003h)		;5915   ; recien salido: direccion 7
	cp 0e0h		;5918
	jr nz,L_5920		;591a
	ld (iy+003h),007h		;591c
L_5920:
	ld a,(0c09dh)		;5920   ; parado (C09D corre): solo mira si toca
	or a			;5923
	jr nz,maton_toca		;5924
	ld hl,05c01h		;5926   ; un paso con la tabla de 4 puntos
	ld a,(iy+003h)		;5929
	call paso_enemigo		;592c
	jr nc,maton_anima		;592f
	ld a,(iy+003h)		;5931   ; si se sale: gira y para 32 cuadros
	add a,004h		;5934
	and 007h		;5936
	ld (iy+003h),a		;5938
	ld a,020h		;593b
	ld (0c09dh),a		;593d
maton_anima:
	ld a,(iy+003h)		;5940   ; el lado segun la direccion (al reves)
	rra			;5943
	rra			;5944
	xor 001h		;5945
	and 001h		;5947
	ld (0c04dh),a		;5949
	xor a			;594c
	ld (0c055h),a		;594d
	call 06e69h		;5950
	call anima		;5953
	ld hl,04cach		;5956   ; suelo?
	call mira_suelo		;5959
	jr z,maton_toca		;595c
	ld a,(iy+003h)		;595e   ; no: gira
	add a,004h		;5961
	and 007h		;5963
	ld (iy+003h),a		;5965
maton_toca:
	ld bc,00e1fh		;5968   ; caja 0E1Fh
toca_comun:
	call toca		;596b
	ret z			;596e
	jp c,hiere_lupin		;596f   ; Lupin: herido
	ld a,(0c043h)		;5972   ; el arma 2: ...
	cp 002h		;5975
	jp z,maton_muere		;5977
	call estalla_globo		;597a   ; el arma vuelve
maton_muere:
	ld a,003h		;597d   ; el sonido 14h y el estado 30h: cae
	call pon_banco		;597f
	ld a,014h		;5982
	call 0a006h		;5984
	ld (iy+003h),030h		;5987
	ret			;598b
maton_cae:
	ld a,(iy+000h)		;598c   ; Y + 4 hasta salir de la pantalla
	add a,004h		;598f
	ld (iy+000h),a		;5991
	call 06e69h		;5994
	call fuera_pantalla		;5997
	ret nc			;599a
	ld a,(ix+000h)		;599b   ; ya no vuelve y sus sprites fuera
	or 080h		;599e
	ld (ix+000h),a		;59a0
	call esconde_enemigo		;59a3
	ret			;59a6

; ----------------------------------------------------------------------
; Tipo 10 (el coche de policia): igual que el maton pero con la tabla de 1 punto y caja 1F1Fh;
; parado 8 cuadros cuando gira.
; ----------------------------------------------------------------------
tipo10_coche:
	ld a,(iy+003h)		;59a7
	cp 0e0h		;59aa
	jr nz,L_59B2		;59ac
	ld (iy+003h),007h		;59ae   ; recien salido: direccion 7
L_59B2:
	ld a,(0c09dh)		;59b2   ; parado: solo mira si toca
	or a			;59b5
	jr nz,coche_parado		;59b6
	ld hl,05bddh		;59b8   ; un paso
	call paso_enemigo		;59bb
	jr nc,coche_anima		;59be
	ld a,(iy+003h)		;59c0   ; se sale: gira
	add a,004h		;59c3
	and 007h		;59c5
	ld (iy+003h),a		;59c7
coche_anima:
	call 06e69h		;59ca   ; sus sprites
	ld hl,04cach		;59cd   ; suelo?
	call mira_suelo		;59d0
	jr z,coche_toca		;59d3   ; si: mira si toca
	ld a,(iy+003h)		;59d5   ; no: la direccion contraria...
	add a,004h		;59d8
	and 007h		;59da
	ld (iy+003h),a		;59dc
	ld a,008h		;59df   ; ...y 8 cuadros parado (C09D)
	ld (0c09dh),a		;59e1
coche_toca:
	call anima0		;59e4
	ld bc,01f1fh		;59e7   ; caja 1F1Fh
	jp toca_comun		;59ea
coche_parado:
	ld a,01eh		;59ed   ; C0AF = 30
	ld (0c0afh),a		;59ef
	jr coche_toca		;59f2

; ----------------------------------------------------------------------
; DATOS ia_sin_uso: La rutina de un tipo de enemigo que no esta en la tabla de
;   p00:4C7C (recien salido, direccion; sube con la tabla de p00:46D1 y anima
;   con C055); sin referencia: ningun operando del codigo apunta aqui y el
;   trazado no tiene puntos ciegos, asi que ningun camino llega
;   0x59f4..0x5a67  (115 bytes)
DATA_ia_sin_uso:
	defb 0fdh,07eh,003h,0feh,0e0h,020h,004h,0afh,0fdh,077h,003h,0e6h,0f0h,020h,044h,03ch	; 59f4  .~... ...w... D<
	defb 0feh,011h,030h,003h,0fdh,077h,003h,04fh,006h,000h,021h,0d1h,046h,009h,0cdh,055h	; 5a04  ..0..w.O..!.F..U
	defb 047h,028h,022h,0fdh,07eh,000h,081h,0fdh,077h,000h,0fdh,077h,004h,001h,008h,008h	; 5a14  G(".~...w..w....
	defb 0cdh,074h,04ah,0c8h,03eh,0e0h,0fdh,077h,000h,0fdh,077h,004h,0d2h,0d1h,05eh,03eh	; 5a24  .tJ.>..w..w...^>
	defb 005h,032h,051h,0c0h,0c9h,03eh,001h,032h,055h,0c0h,0f6h,080h,0fdh,077h,003h,0cdh	; 5a34  .2Q..>.2U....w..
	defb 06eh,06dh,0c9h,0fdh,07eh,003h,03ch,0feh,013h,030h,00ch,0fdh,077h,003h,0e6h,003h	; 5a44  nm..~.<..0..w...
	defb 032h,055h,0c0h,0cdh,06eh,06dh,0c9h,03eh,0e0h,0fdh,077h,000h,0fdh,077h,004h,0fdh	; 5a54  2U..nm.>..w..w..
	defb 077h,003h,0c9h	; 5a64

; ======================================================================
; CODIGO 0x5a67..0x5ae4  (125 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Tipo 7 (el camion LP-3): avanza a la derecha (de 3 a 7: X + 1 si no choca); si atrapa a Lupin lo
; lleva encima (C051 bit 1, Y - 30) cada dos cuadros; en la habitacion 8 para en X = 48h. Al salir
; por la derecha de la pantalla con Lupin, C013 = 2 (la habitacion siguiente).
; ----------------------------------------------------------------------
tipo7_camion:
	ld a,(iy+003h)		;5a67   ; recien salido: direccion 3
	cp 0e0h		;5a6a
	jr nz,L_5A72		;5a6c
	ld (iy+003h),003h		;5a6e
L_5A72:
	ld a,(iy+003h)		;5a72   ; 7 -> 0
	cp 007h		;5a75
	jr nz,L_5A7D		;5a77
	ld (iy+003h),000h		;5a79
L_5A7D:
	call 06e69h		;5a7d
	ld bc,02410h		;5a80   ; toca? (caja 2410h)
	call toca		;5a83
	jr z,camion_borde		;5a86
	ld a,(0c051h)		;5a88   ; Lupin encima: agarrado y 30 puntos arriba
	or 002h		;5a8b
	ld (0c051h),a		;5a8d
	ld a,(iy+000h)		;5a90
	sub 01eh		;5a93
	ld (0c100h),a		;5a95
	ld a,(0c05eh)		;5a98   ; cada dos cuadros
	and 001h		;5a9b
	jr nz,camion_borde		;5a9d
	ld a,(0c034h)		;5a9f   ; en la habitacion 8...
	cp 008h		;5aa2
	jr nz,camion_paso		;5aa4
	ld a,(iy+001h)		;5aa6   ; ...no pasa de X = 48h
	cp 048h		;5aa9
	ret nc			;5aab
camion_paso:
	ld hl,05bddh		;5aac   ; un paso (1 punto)
	call paso_enemigo		;5aaf
	ld a,(0c101h)		;5ab2   ; y Lupin con el
	inc a			;5ab5
	ld (0c101h),a		;5ab6
camion_borde:
	ld a,(iy+001h)		;5ab9   ; en X >= C0h...
	cp 0c0h		;5abc
	ret c			;5abe
	ld a,002h		;5abf   ; ...C013 = 2: la habitacion de la derecha
	ld (0c013h),a		;5ac1
	ret			;5ac4

; ----------------------------------------------------------------------
; Tipo 22 (la mujer del final, en la ultima habitacion de la fase 7): si Lupin la toca, el final.
; ----------------------------------------------------------------------
tipo22_final:
	ld bc,00f10h		;5ac5
	call toca		;5ac8   ; toca? (caja 0F10h)
	ret z			;5acb
	jp nc,estalla_globo		;5acc   ; le da el arma: vuelve

; ----------------------------------------------------------------------
; El final: la musica 1Bh, la escena del final (p02:8730) y el cartucho empieza de nuevo (jp 4011h).
; ----------------------------------------------------------------------
el_final:
	ld a,002h		;5acf   ; C0B9 = 2
	ld (0c0b9h),a		;5ad1
	ld a,003h		;5ad4   ; la musica 1Bh
	call pon_banco		;5ad6
	ld a,01bh		;5ad9
	call 0a006h		;5adb
	call 08730h		;5ade   ; la escena del final (p02:8730)
	jp init		;5ae1   ; y otra vez desde INIT

; ----------------------------------------------------------------------
; DATOS resto_5AE4: Un `ret` detras del `jp 4011h` de p00:5AE1; sin
;   referencia: ningun operando del codigo apunta aqui y el trazado no tiene
;   puntos ciegos, asi que ningun camino llega
;   0x5ae4..0x5ae5  (1 bytes)
DATA_resto_5AE4:
	defb 0c9h	; 5ae4

; ======================================================================
; CODIGO 0x5ae5..0x5b04  (31 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los sprites del enemigo (los de p00:5B04 para su tipo) a Y = E0: fuera de la pantalla.
; ----------------------------------------------------------------------
esconde_enemigo:
	push iy		;5ae5
	ld a,(0c038h)		;5ae7
	ld hl,05b04h		;5aea   ; cuantos sprites tiene su tipo
	ld c,a			;5aed
	ld b,000h		;5aee
	add hl,bc			;5af0
	ld b,(hl)			;5af1
	ld a,0e0h		;5af2
L_5AF4:
	ld (iy+000h),a		;5af4   ; Y = E0
	inc iy		;5af7
	inc iy		;5af9
	inc iy		;5afb
	inc iy		;5afd
	djnz L_5AF4		;5aff
	pop iy		;5b01
	ret			;5b03

; ----------------------------------------------------------------------
; DATOS sprites_tipo: Cuantos sprites lleva cada tipo (p00:4B54, p00:5AEA)
;   0x5b04..0x5b1f  (27 bytes)
DATA_sprites_tipo:
	defb 005h,002h,002h,002h,002h,002h,002h,006h,004h,005h,008h,002h,005h,005h,001h,005h	; 5b04  ................
	defb 005h,003h,002h,002h,001h,002h,005h,005h,002h,002h,002h	; 5b14  ...........

; ======================================================================
; CODIGO 0x5b1f..0x5b4a  (43 bytes)
; ======================================================================


anima0:
	ld a,000h		;5b1f   ; C04D = 0
	ld (0c04dh),a		;5b21

; ----------------------------------------------------------------------
; Un cuadro de la animacion del enemigo cada 4 de C05E: (C05E / 4) & la mascara de su tipo
; (p00:5B4A) en la tabla 0, 1, 0, 2 (p00:5B62) a C055, y sus patrones a la VRAM.
; ----------------------------------------------------------------------
anima:
	ld a,(0c038h)		;5b24
	ld c,a			;5b27
	ld b,000h		;5b28
	ld hl,05b4ah		;5b2a   ; la mascara del tipo
	add hl,bc			;5b2d
	ld c,(hl)			;5b2e
	ld a,(0c05eh)		;5b2f   ; solo uno de cada 4 cuadros
	and 003h		;5b32
	ret nz			;5b34
	ld a,(0c05eh)		;5b35
	rra			;5b38
	rra			;5b39
	and c			;5b3a
	ld c,a			;5b3b
	ld b,000h		;5b3c
	ld hl,05b62h		;5b3e   ; el cuadro de p00:5B62
	add hl,bc			;5b41
	ld a,(hl)			;5b42
	ld (0c055h),a		;5b43
	call 06d6eh		;5b46   ; sus patrones a la VRAM
	ret			;5b49

; ----------------------------------------------------------------------
; DATOS mascara_anima: La mascara de la animacion de cada tipo (p00:5B2A)
;   0x5b4a..0x5b62  (24 bytes)
DATA_mascara_anima:
	defb 003h,003h,001h,003h,001h,000h,001h,000h,001h,003h,001h,001h,001h,001h,000h,001h	; 5b4a  ................
	defb 003h,001h,001h,001h,001h,001h,001h,001h	; 5b5a  ........

; ----------------------------------------------------------------------
; DATOS cuadros_anima: Los cuadros 0, 1, 0, 2 (p00:5B3E)
;   0x5b62..0x5b66  (4 bytes)
DATA_cuadros_anima:
	defb 000h,001h,000h,002h	; 5b62

; ======================================================================
; CODIGO 0x5b66..0x5b7a  (20 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; C0A3 = el tiempo de espera de la habitacion (p00:5B7A por fase, una palabra por habitacion: 20h
; en todas). Las fases 8-10 no tienen tabla: su palabra (0020h) apunta a la BIOS y se lee de alli.
; ----------------------------------------------------------------------
temporizador_hab:
	ld a,(0c036h)		;5b66
	ld hl,05b7ah		;5b69
	call 070abh		;5b6c
	ld a,(0c034h)		;5b6f   ; la habitacion - 1
	dec a			;5b72
	call 070abh		;5b73
	ld (0c0a3h),hl		;5b76
	ret			;5b79

; ----------------------------------------------------------------------
; DATOS tiempos_fases: Las palabras de los tiempos de las fases 1-7
;   (p00:5B69); las 8-10 leen detras
;   0x5b7a..0x5b88  (14 bytes)
DATA_tiempos_fases:
	defb 088h,05bh,088h,05bh,088h,05bh,088h,05bh,088h,05bh,088h,05bh,088h,05bh	; 5b7a  .[.[.[.[.[.[.[

; ----------------------------------------------------------------------
; DATOS tiempos_habitaciones: El tiempo de espera de cada habitacion: 20h en
;   todas (p00:5B73); las fases 8-10 cogen aqui su palabra, 0020h, y leen la
;   BIOS
;   0x5b88..0x5bba  (50 bytes)
DATA_tiempos_habitaciones:
	defb 020h,000h,020h,000h,020h,000h,020h,000h,020h,000h,020h,000h,020h,000h,020h,000h	; 5b88   . . . . . . . .
	defb 020h,000h,020h,000h,020h,000h,020h,000h,020h,000h,020h,000h,020h,000h,020h,000h	; 5b98   . . . . . . . .
	defb 020h,000h,020h,000h,020h,000h,020h,000h,020h,000h,020h,000h,020h,000h,020h,000h	; 5ba8   . . . . . . . .
	defb 020h,000h	; 5bb8

; ======================================================================
; CODIGO 0x5bba..0x5bdd  (35 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Acarreo si el sprite de IY esta fuera: X > F0h o Y > D8h.
; ----------------------------------------------------------------------
fuera_pantalla:
	ld a,0f0h		;5bba   ; X > F0h: acarreo
	cp (iy+001h)		;5bbc
	ret c			;5bbf
	ld a,0d8h		;5bc0   ; Y > D8h: acarreo
	cp (iy+000h)		;5bc2
	ret			;5bc5

; ----------------------------------------------------------------------
; Mueve el sprite de IY con la tabla HL en su direccion, sin mirar choques.
; ----------------------------------------------------------------------
desliza:
	ld a,(iy+003h)		;5bc6   ; la direccion
	and 00fh		;5bc9
	call 070abh		;5bcb   ; la palabra de la tabla: L = dY, H = dX
	ld a,(iy+000h)		;5bce
	add a,l			;5bd1   ; Y + dY
	ld (iy+000h),a		;5bd2
	ld a,(iy+001h)		;5bd5
	add a,h			;5bd8   ; X + dX
	ld (iy+001h),a		;5bd9
	ret			;5bdc

; ----------------------------------------------------------------------
; DATOS paso1: dY, dX de 1 punto por direccion (p00:5C25)
;   0x5bdd..0x5bef  (18 bytes)
DATA_paso1:
	defb 000h,000h,0ffh,000h,0ffh,001h,000h,001h,001h,001h,001h,000h,001h,0ffh,000h,0ffh	; 5bdd  ................
	defb 0ffh,0ffh	; 5bed

; ----------------------------------------------------------------------
; DATOS paso2: Lo mismo de 2 puntos
;   0x5bef..0x5c01  (18 bytes)
DATA_paso2:
	defb 000h,000h,0feh,000h,0feh,002h,000h,002h,002h,002h,002h,000h,002h,0feh,000h,0feh	; 5bef  ................
	defb 0feh,0feh	; 5bff

; ----------------------------------------------------------------------
; DATOS paso4: Lo mismo de 4 puntos
;   0x5c01..0x5c13  (18 bytes)
DATA_paso4:
	defb 000h,000h,0fch,000h,0fch,004h,000h,004h,004h,004h,004h,000h,004h,0fch,000h,0fch	; 5c01  ................
	defb 0fch,0fch	; 5c11

; ----------------------------------------------------------------------
; DATOS paso8: Lo mismo de 8 puntos
;   0x5c13..0x5c25  (18 bytes)
DATA_paso8:
	defb 000h,000h,0f8h,000h,0f8h,008h,000h,008h,008h,008h,008h,000h,008h,0f8h,000h,0f8h	; 5c13  ................
	defb 0f8h,0f8h	; 5c23

; ======================================================================
; CODIGO 0x5c25..0x5d18  (243 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; B = X + dX, C = Y + dY con la tabla HL (2 bytes por direccion: dY, dX) para la direccion A.
; ----------------------------------------------------------------------
paso_dir:
	and 00fh		;5c25   ; la direccion (0-8)
	call 070abh		;5c27   ; L = dY, H = dX
	ld a,h			;5c2a
	add a,(iy+001h)		;5c2b   ; B = X + dX
	ld b,a			;5c2e
	ld a,l			;5c2f
	add a,(iy+000h)		;5c30   ; C = Y + dY
	ld c,a			;5c33
	ret			;5c34

; ----------------------------------------------------------------------
; Donde sale el enemigo C014 en esta habitacion: p01:7BEB por fase, 4 bytes por habitacion. 0: por
; la derecha (X = F0h, sobre el suelo, mirando a la izquierda); 1: por la izquierda; otro: fila (nibble
; alto) y columna (bajo) de una cuadricula de 16 puntos (Y = 16 f + 17h, X = 16 c).
; ----------------------------------------------------------------------
donde_sale:
	ld a,(0c036h)		;5c35
	ld hl,07bebh		;5c38
	call 070abh		;5c3b
	ld a,(0c034h)		;5c3e
	add a,a			;5c41
	add a,a			;5c42
	ld c,a			;5c43
	ld a,(0c014h)		;5c44
	add a,c			;5c47
	ld c,a			;5c48
	ld b,000h		;5c49
	add hl,bc			;5c4b
	ld a,(hl)			;5c4c   ; el byte de este enemigo
	or a			;5c4d
	jr z,por_la_derecha		;5c4e
	cp 001h		;5c50
	jr z,por_la_izquierda		;5c52
	ld b,a			;5c54   ; nibbles: B = fila, C = columna
	call 07095h		;5c55
	sla c		;5c58
	sla c		;5c5a
	sla c		;5c5c
	sla c		;5c5e
	sla b		;5c60
	sla b		;5c62
	sla b		;5c64
	sla b		;5c66
	ld a,017h		;5c68   ; Y = 16 x fila + 17h
	add a,b			;5c6a
	ld (iy+000h),a		;5c6b
	ld (iy+001h),c		;5c6e
	ld (iy+003h),0e0h		;5c71   ; sin salir aun (E0)
	ret			;5c75
por_la_derecha:
	ld b,0f0h		;5c76   ; X = F0h, mirando a la izquierda
	ld c,017h		;5c78
	ld (iy+003h),007h		;5c7a
busca_suelo:
	ld a,c			;5c7e   ; baja de 8 en 8 hasta encontrar suelo
	add a,008h		;5c7f   ; Y + 8
	ld c,a			;5c81
	push bc			;5c82
	call 06f60h		;5c83   ; choca?
	pop bc			;5c86
	jr nz,busca_suelo		;5c87   ; no: mas abajo
	ld a,c			;5c89
	sub 008h		;5c8a   ; choca: 8 mas arriba, sobre el suelo
	ld (iy+000h),a		;5c8c
	ld (iy+001h),b		;5c8f   ; y la X
	ret			;5c92
por_la_izquierda:
	ld b,000h		;5c93   ; X = 0, mirando a la derecha
	ld c,017h		;5c95
	ld (iy+003h),003h		;5c97
	jp busca_suelo		;5c9b
patron_enemigo:
	ld a,(0c039h)		;5c9e   ; su patron: hueco (C039) x 4 + 18h
	add a,a			;5ca1
	add a,a			;5ca2
	add a,018h		;5ca3
	ld (iy+002h),a		;5ca5
	ret			;5ca8

; ----------------------------------------------------------------------
; Si el enemigo C014 puede salir ya (Z) o no (NZ): p01:7D5D por fase, 4 bytes por habitacion. Los
; 3 bits altos: 0 en el acto; 40h/80h cuando Lupin pasa la columna (bits 0-5) x 16 por la izquierda
; o por la derecha; C0h cuando acaba el temporizador de la habitacion; los demas, cuando pasa el
; suceso de C05A (los bits que coincidan).
; ----------------------------------------------------------------------
toca_salir:
	ld a,(iy+003h)		;5ca9
	cp 0e0h		;5cac
	jr nz,sale		;5cae
	ld a,(0c036h)		;5cb0
	ld hl,07d5dh		;5cb3
	call 070abh		;5cb6
	ld a,(0c034h)		;5cb9
	add a,a			;5cbc
	add a,a			;5cbd
	ld c,a			;5cbe
	ld b,000h		;5cbf
	add hl,bc			;5cc1
	ld a,(0c014h)		;5cc2
	ld c,a			;5cc5
	add hl,bc			;5cc6
	ld a,(hl)			;5cc7
	and 0e0h		;5cc8   ; los 3 bits altos
	jr z,sale		;5cca
	cp 040h		;5ccc
	jr z,espera_columna		;5cce
	cp 080h		;5cd0
	jr z,espera_columna		;5cd2
	cp 0c0h		;5cd4
	jr z,espera_tiempo		;5cd6
	ld a,(0c05ah)		;5cd8   ; el suceso
	and (hl)			;5cdb
	ld a,000h		;5cdc
	ld (0c05ah),a		;5cde   ; ya visto: se borra
	jr z,no_sale		;5ce1
	jr sale		;5ce3
espera_tiempo:
	ld bc,(0c0a3h)		;5ce5   ; el temporizador de la habitacion
	ld a,c			;5ce9
	or b			;5cea
	jr nz,no_sale		;5ceb
	call temporizador_hab		;5ced   ; acabado: otra vez y sale
sale:
	xor a			;5cf0
	ret			;5cf1
espera_columna:
	ld a,(hl)			;5cf2   ; la columna x 16
	and 03fh		;5cf3   ; los bits 0-5
	add a,a			;5cf5
	add a,a			;5cf6
	add a,a			;5cf7
	add a,a			;5cf8
	ld c,a			;5cf9
	ld a,(0c101h)		;5cfa   ; la X de Lupin
	cp c			;5cfd
	jr c,no_sale		;5cfe   ; antes de la columna: no
	ld a,0ffh		;5d00   ; FFh - la columna
	sub c			;5d02
	ld c,a			;5d03
	ld a,(0c101h)		;5d04   ; la X de Lupin otra vez
	cp c			;5d07
	jr c,sale		;5d08   ; por delante: sale
no_sale:
	xor a			;5d0a
	inc a			;5d0b
	ret			;5d0c

; ----------------------------------------------------------------------
; BC bytes desde HL con A.
; ----------------------------------------------------------------------
llena:
	push de			;5d0d
	ld e,a			;5d0e
L_5D0F:
	ld (hl),e			;5d0f   ; el byte E
	inc hl			;5d10
	dec bc			;5d11   ; BC - 1
	ld a,b			;5d12
	or c			;5d13
	jr nz,L_5D0F		;5d14   ; hasta 0
	pop de			;5d16
	ret			;5d17

; ----------------------------------------------------------------------
; DATOS hacia_sin_uso: Dos trozos que eligen direccion 3/7 o 1/5 hacia Lupin
;   segun su X o su Y; sin referencia: ningun operando del codigo apunta aqui
;   y el trazado no tiene puntos ciegos, asi que ningun camino llega
;   0x5d18..0x5d3e  (38 bytes)
DATA_hacia_sin_uso:
	defb 0cbh,04fh,0cah,030h,05dh,03ah,001h,0c1h,0fdh,096h,001h,03eh,007h,0dah,02ah,05dh	; 5d18  .O.0]:.....>..*]
	defb 03eh,003h,0c9h,0cbh,04fh,0cah,01dh,05dh,03ah,000h,0c1h,0fdh,096h,000h,03eh,001h	; 5d28  >...O..]:.....>.
	defb 0dah,03dh,05dh,03eh,005h,0c9h	; 5d38

; ======================================================================
; CODIGO 0x5d3e..0x5dcf  (145 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Se tocan en X los sprites de IY y de IX (B: el ancho del de IY, D: el del de IX)? A = 0 no;
; 3 o 7, el lado.
; ----------------------------------------------------------------------
toca_x:
	ld a,(iy+001h)		;5d3e   ; X de IY + su ancho
	add a,b			;5d41
	cp (ix+001h)		;5d42   ; antes de IX: no
	jr c,no_toca		;5d45
	ld a,(ix+001h)		;5d47   ; X de IX + su ancho
	add a,d			;5d4a
	cp (iy+001h)		;5d4b   ; antes de IY: no
	jr c,no_toca		;5d4e
	ld a,(iy+001h)		;5d50   ; de que lado
	sub (ix+001h)		;5d53
	ld a,003h		;5d56   ; 3: IX a la derecha
	jr c,L_5D5C		;5d58
	ld a,007h		;5d5a   ; 7: a la izquierda
L_5D5C:
	ret			;5d5c

; ----------------------------------------------------------------------
; Lo mismo en Y (C y E): A = 0 no; 1 o 5, arriba o abajo.
; ----------------------------------------------------------------------
toca_y:
	ld a,(iy+000h)		;5d5d   ; Y de IY + su alto
	add a,c			;5d60
	cp (ix+000h)		;5d61   ; por encima de IX: no
	jr c,no_toca		;5d64
	ld a,(ix+000h)		;5d66   ; Y de IX + su alto
	add a,e			;5d69
	cp (iy+000h)		;5d6a   ; por encima de IY: no
	jr c,no_toca		;5d6d
	ld a,(iy+000h)		;5d6f   ; arriba o abajo
	sub (ix+000h)		;5d72
	ld a,001h		;5d75   ; 1: IX abajo
	jr c,L_5D7B		;5d77
	ld a,005h		;5d79   ; 5: arriba
L_5D7B:
	ret			;5d7b
no_toca:
	ld a,000h		;5d7c
	ret			;5d7e

; ----------------------------------------------------------------------
; Lupin herido con la caja 0F0F (p00:57A3 lo aparta) conservando su postura.
; ----------------------------------------------------------------------
hiere_de_lado:
	ld a,(0c103h)		;5d7f   ; guarda la postura de Lupin
	push af			;5d82
	ld a,(0c04eh)		;5d83   ; la direccion del mando
	and 007h		;5d86
	jr nz,L_5D91		;5d88   ; con direccion: la contraria a la de...
	ld a,(iy+003h)		;5d8a   ; sin direccion: la del enemigo
	and 007h		;5d8d
	jr L_5D99		;5d8f
L_5D91:
	cp 005h		;5d91
	ld a,007h		;5d93
	jr c,L_5D99		;5d95
	ld a,003h		;5d97
L_5D99:
	push iy		;5d99   ; IY = Lupin
	ld iy,0c100h		;5d9b
	ld (iy+003h),a		;5d9f   ; en esa direccion
	ld hl,05befh		;5da2   ; 2 puntos
	call paso_enemigo		;5da5   ; un paso (lo aparta)
	pop iy		;5da8
	pop af			;5daa
	ld (0c103h),a		;5dab   ; la postura otra vez
	ret			;5dae

; ----------------------------------------------------------------------
; El arma de Lupin, el chicle (GUM): el globo (tipo de sprite 18h + C043: cuatro chicles) en el hueco
; 1 (C039 = 1). C056 (tabla de p00:5DCF): 0 listo (B gasta uno de C080 + C043 y empieza el globo;
; arriba + B cambia de chicle), 1-3 el globo crece, 4 hasta soltar B, 5 espera otra B, 6 volando,
; 7 estalla (el tipo 1Ch, 6 cuadros; p00:5ED1 lo empieza), 8 espera a soltar B, 9 tras cambiar.
; ----------------------------------------------------------------------
arma_lupin:
	ld a,(0c043h)		;5daf
	add a,018h		;5db2
	ld (0c038h),a		;5db4   ; el globo: tipo 18h + el chicle
	ld a,001h		;5db7   ; el hueco 1
	ld (0c039h),a		;5db9
	ld a,000h		;5dbc
	ld (0c04dh),a		;5dbe
	ld iy,0c118h		;5dc1   ; IY = C118, el sprite del globo
	ld a,(0c056h)		;5dc5   ; la fase
	ld hl,05dcfh		;5dc8
	call 070abh		;5dcb
	jp (hl)			;5dce

; ----------------------------------------------------------------------
; DATOS chicle_rutinas: Las 10 fases del chicle (p00:5DC8)
;   0x5dcf..0x5de3  (20 bytes)
DATA_chicle_rutinas:
	defb 0e3h,05dh,039h,05eh,039h,05eh,039h,05eh,06ch,05eh,078h,05eh,0a2h,05eh,0e3h,05eh	; 5dcf  .]9^9^9^l^x^.^.^
	defb 01fh,05fh,062h,05eh	; 5ddf

; ======================================================================
; CODIGO 0x5de3..0x5fff  (540 bytes)
; ======================================================================


chicle_listo:
	ld a,(0c050h)		;5de3   ; B pulsado?
	and 002h		;5de6
	ret z			;5de8
	ld a,(0c04fh)		;5de9   ; arriba + B: cambiar de chicle
	cp 001h		;5dec
	jr z,cambia_chicle		;5dee
	ld a,(0c043h)		;5df0   ; los que quedan de este chicle (C080 + C043)...
	ld c,a			;5df3
	ld b,000h		;5df4
	ld hl,0c080h		;5df6
	add hl,bc			;5df9
	ld a,(hl)			;5dfa
	dec a			;5dfb   ; ...uno menos (no baja de 0)
	jp p,L_5E00		;5dfc
	xor a			;5dff
L_5E00:
	ld (hl),a			;5e00
	call 07131h		;5e01   ; el arma en el marcador
	ld a,003h		;5e04   ; el sonido 10h
	call pon_banco		;5e06
	ld a,010h		;5e09
	call 0a006h		;5e0b
	jr globo_siguiente		;5e0e
cambia_chicle:
	call siguiente_chicle		;5e10
	ld a,009h		;5e13   ; C056 = 9
	ld (0c056h),a		;5e15
	ret			;5e18

; ----------------------------------------------------------------------
; El chicle siguiente (C043 + 1, del 3 al 0) que tenga alguno (C080 + C043 <> 0; el 0 siempre: p01:7131
; lo deja en 4), y el marcador.
; ----------------------------------------------------------------------
siguiente_chicle:
	ld a,(0c043h)		;5e19   ; el siguiente
	inc a			;5e1c
	cp 004h		;5e1d   ; pasado el 3...
	jr nc,L_5E33		;5e1f
	ld (0c043h),a		;5e21   ; (C043)
	ld c,a			;5e24
	ld b,000h		;5e25
	ld hl,0c080h		;5e27   ; los que quedan de el
	add hl,bc			;5e2a
	ld a,(hl)			;5e2b
	or a			;5e2c   ; ninguno: el siguiente
	jr z,siguiente_chicle		;5e2d
L_5E2F:
	call 07131h		;5e2f
	ret			;5e32
L_5E33:
	xor a			;5e33
	ld (0c043h),a		;5e34
	jr L_5E2F		;5e37
globo_crece:
	ld a,(0c09fh)		;5e39   ; cada 4 cuadros (C09F)...
	or a			;5e3c
	jr nz,globo_en_la_boca		;5e3d
globo_siguiente:
	ld a,(0c056h)		;5e3f   ; ...el cuadro siguiente: C055 = C056, C056 + 1
	ld (0c055h),a		;5e42
	inc a			;5e45
	ld (0c056h),a		;5e46
	ld a,001h		;5e49   ; C054 = 1: redibujar a Lupin
	ld (0c054h),a		;5e4b
	ld a,004h		;5e4e   ; C09F = 4
	ld (0c09fh),a		;5e50
	ld (iy+002h),018h		;5e53   ; el patron 18h
globo_en_la_boca:
	call globo_pos		;5e57   ; el globo pegado a Lupin (p00:5F2B)
	ld b,(iy+001h)		;5e5a
	ld c,(iy+000h)		;5e5d
	jr globo_choca		;5e60
tras_cambiar:
	ld a,(0c050h)		;5e62   ; hasta soltar B: C056 = 0
	and 002h		;5e65
	ret nz			;5e67
	ld (0c056h),a		;5e68
	ret			;5e6b
globo_hinchado:
	ld a,(0c050h)		;5e6c   ; con B pulsado se queda; al soltar, C056 = 5
	and 002h		;5e6f
	jr nz,globo_en_la_boca		;5e71
	ld a,005h		;5e73
	ld (0c056h),a		;5e75
globo_listo:
	ld a,(0c050h)		;5e78   ; otra vez B: lanzarlo
	and 002h		;5e7b
	jr z,globo_en_la_boca		;5e7d
	ld a,006h		;5e7f   ; C056 = 6
	ld (0c056h),a		;5e81
	ld a,(0c04eh)		;5e84   ; en la direccion del mando (C04E), tambien a C0BB/C0BC
	ld (iy+003h),a		;5e87
	ld (0c0bbh),a		;5e8a
	ld (0c0bch),a		;5e8d
	ld a,003h		;5e90   ; el sonido 18h (el chicle 0) u 11h (los otros)
	call pon_banco		;5e92
	ld a,(0c043h)		;5e95
	or a			;5e98
	ld a,018h		;5e99
	jr z,L_5E9F		;5e9b
	ld a,011h		;5e9d
L_5E9F:
	call 0a006h		;5e9f
globo_vuela:
	ld a,(0c043h)		;5ea2   ; el chicle 3: rebota por las paredes (p02:8A34)
	cp 003h		;5ea5
	jr z,rebota		;5ea7
	ld a,(iy+003h)		;5ea9   ; X + 4 o - 4 segun el lado
	cp 005h		;5eac
	ld a,004h		;5eae
	jr c,L_5EB4		;5eb0
	ld a,0fch		;5eb2
L_5EB4:
	add a,(iy+001h)		;5eb4
	ld (iy+001h),a		;5eb7
	ld b,a			;5eba
	ld c,(iy+000h)		;5ebb
globo_choca:
	call fuera_pantalla		;5ebe   ; fuera de la pantalla: se acabo
	jr c,globo_fin		;5ec1
	call 06f60h		;5ec3   ; choca con la pared? (Z = si)
	ret nz			;5ec6
	ld a,003h		;5ec7   ; el sonido 0Eh...
	call pon_banco		;5ec9
	ld a,00eh		;5ecc
	call 0a006h		;5ece

; ----------------------------------------------------------------------
; El globo estalla: C056 = 7, C05D = 0 (6 cuadros del tipo 1Ch).
; ----------------------------------------------------------------------
estalla_globo:
	ld a,007h		;5ed1
	ld (0c056h),a		;5ed3
	ld a,000h		;5ed6
	ld (0c05dh),a		;5ed8
	jr estalla_cuadro		;5edb
rebota:
	call 08a34h		;5edd   ; el chicle 3 (p02:8A34): acarreo si se acabo
	jr c,globo_fin		;5ee0
	ret			;5ee2
globo_estalla:
	ld a,(0c09fh)		;5ee3   ; cada 4 cuadros (C09F)
	or a			;5ee6
	ret nz			;5ee7
	ld a,01ch		;5ee8   ; el tipo 1Ch: el globo roto
	ld (0c038h),a		;5eea
estalla_cuadro:
	ld a,(0c05dh)		;5eed   ; el cuadro C05D...
	ld (0c055h),a		;5ef0
	inc a			;5ef3
	cp 006h		;5ef4   ; ...hasta 6
	jr nz,estalla_sigue		;5ef6
globo_fin:
	ld a,008h		;5ef8   ; C056 = 8 y el globo fuera
	ld (0c056h),a		;5efa
	ld (iy+000h),0e0h		;5efd
	ld a,(0c043h)		;5f01   ; no quedan de este chicle: al siguiente
	ld c,a			;5f04
	ld b,000h		;5f05
	ld hl,0c080h		;5f07
	add hl,bc			;5f0a
	ld a,(hl)			;5f0b
	or a			;5f0c
	ret nz			;5f0d
	jp siguiente_chicle		;5f0e
estalla_sigue:
	ld (0c05dh),a		;5f11
	ld a,001h		;5f14   ; C054 = 1 y C09F = 4
	ld (0c054h),a		;5f16
	ld a,004h		;5f19
	ld (0c09fh),a		;5f1b
	ret			;5f1e
espera_soltar_b:
	ld a,(0c050h)		;5f1f   ; hasta soltar B: C056 = 0
	and 002h		;5f22
	ret nz			;5f24
	ld a,000h		;5f25
	ld (0c056h),a		;5f27
	ret			;5f2a

; ----------------------------------------------------------------------
; El globo en la boca de Lupin: su Y y X + 16 (mirando a la derecha, direccion < 5) o X - 16; si Lupin
; ha cambiado de lado, el cuadro se vuelve a cargar (C054 = 1, C055 = C056 - 1).
; ----------------------------------------------------------------------
globo_pos:
	ld a,(0c100h)		;5f2b   ; la Y de Lupin
	ld (iy+000h),a		;5f2e
	ld a,(0c04eh)		;5f31   ; la direccion del mando...
	ld c,a			;5f34
	cp (iy+003h)		;5f35   ; ...la misma que el globo?
	jr z,L_5F46		;5f38
	ld a,001h		;5f3a   ; no: hay que recargarlo
	ld (0c054h),a		;5f3c
	ld a,(0c056h)		;5f3f   ; el cuadro: la fase - 1
	dec a			;5f42
	ld (0c055h),a		;5f43
L_5F46:
	ld a,c			;5f46   ; la direccion del globo
	ld (iy+003h),a		;5f47
	cp 005h		;5f4a   ; 5 o mas: a la izquierda
	jr nc,L_5F5C		;5f4c
	ld a,(0c101h)		;5f4e   ; X de Lupin + 16
	add a,010h		;5f51
	ld (iy+001h),a		;5f53
	ld a,000h		;5f56   ; el lado 0
	ld (0c04dh),a		;5f58
	ret			;5f5b
L_5F5C:
	ld a,(0c101h)		;5f5c   ; X de Lupin - 16
	sub 010h		;5f5f
	ld (iy+001h),a		;5f61
	ld a,001h		;5f64   ; el lado 1
	ld (0c04dh),a		;5f66
	ret			;5f69

; ----------------------------------------------------------------------
; Lupin cae a la celda (la fase 9): guarda la fase y la habitacion (C007/C008) y donde estaba (C180),
; monta la habitacion de la fase 9. Durante 600 cuadros (C0A7) caen cosas (p01:6018, el tipo 14h): la
; que toca a Lupin le quita una vida. Luego sale la puerta (p01:60B4): al llegar a ella (acarreo)
; vuelve a la habitacion de la que cayo.
; ----------------------------------------------------------------------
a_la_celda:
	ld a,(0c036h)		;5f6a   ; guarda fase...
	ld (0c007h),a		;5f6d
	ld a,(0c034h)		;5f70   ; ...habitacion...
	ld (0c008h),a		;5f73
	ld bc,(0c07dh)		;5f76   ; ...y donde entro
	ld (0c180h),bc		;5f7a
	ld a,009h		;5f7e   ; la fase 9, habitacion 1
	ld (0c036h),a		;5f80
	ld a,001h		;5f83
	ld (0c034h),a		;5f85
	xor a			;5f88   ; C051 = C013 = C00E = 0 y la postura a 0
	ld (0c051h),a		;5f89
	ld (0c013h),a		;5f8c
	ld (0c00eh),a		;5f8f
	ld (0c103h),a		;5f92
	ld bc,08008h		;5f95   ; Lupin en Y = 8, X = 80h
	ld (0c100h),bc		;5f98
	call monta_todo		;5f9c   ; monta la celda
	ld a,00fh		;5f9f   ; C0A5 = 15
	ld (0c0a5h),a		;5fa1
	ld bc,00258h		;5fa4   ; C0A7 = 600 cuadros
	ld (0c0a7h),bc		;5fa7
en_la_celda:
	call 06f4fh		;5fab   ; los sprites a la VRAM
	call mando		;5fae   ; el mando
	ld a,(0c04fh)		;5fb1
	ld (0c04dh),a		;5fb4
	call lupin		;5fb7   ; Lupin se mueve como siempre
	call arma		;5fba
	call 060b4h		;5fbd   ; ha llegado a la puerta? (p01:60B4, acarreo)
	jr c,sale_celda		;5fc0
	call 06018h		;5fc2   ; lo que cae (p01:6018); sin acarreo, otra vuelta
	jr nc,en_la_celda		;5fc5
	ld a,003h		;5fc7   ; le ha tocado: el sonido 19h y una vida menos
	call pon_banco		;5fc9
	ld a,019h		;5fcc
	call 0a006h		;5fce
	ld a,(0c07fh)		;5fd1
	dec a			;5fd4
	ld (0c07fh),a		;5fd5
	call 0721ah		;5fd8
	ld a,(0c07fh)		;5fdb   ; quedan vidas: sigue en la celda
	or a			;5fde
	jr nz,en_la_celda		;5fdf
sale_celda:
	ld iy,0c100h		;5fe1   ; la fase y la habitacion de antes
	ld a,(0c007h)		;5fe5
	ld (0c036h),a		;5fe8
	ld a,(0c008h)		;5feb
	ld (0c034h),a		;5fee
	call mira_vidas		;5ff1   ; sin vidas: GAME OVER (p00:4493)
	ld bc,(0c180h)		;5ff4   ; Lupin donde estaba
	ld a,(0c036h)		;5ff8
	cp 005h		;5ffb
	jr nz,$+5		;5ffd

; ----------------------------------------------------------------------
; DATOS ld_bc_partido: `ld bc,0`, que empieza aqui y acaba en p01:6000: en la
;   fase 6 Lupin vuelve de la celda a 0,0 (es codigo; el trazado por bancos no
;   la ve entera)
;   0x5fff..0x6000  (1 bytes)
DATA_ld_bc_partido:
	defb 001h	; 5fff
