; ==========================================================================
; LUPIN III 2 - BABYLON NO OUGON DENSETSU - Toho (1988) - MSX2 - MegaROM de 128 KB (ASCII8) - banco 03 (en 0xa000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ======================================================================
; CODIGO 0xa000..0xa00c  (12 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El banco 3: el motor de musica y sonido (el mismo de Toho que el de Cagliostro) y sus datos. Tres
; entradas: A000 (la cabecera), A003 (callar), A006 (que suene A), A009 (un paso por cuadro).
; ----------------------------------------------------------------------
L_A000:
	jp cabecera		;a000   ; (A000: la cabecera)
L_A003:
	jp calla		;a003   ; (A003: callar)
L_A006:
	jp suena		;a006   ; (A006: que suene A)
L_A009:
	jp paso		;a009   ; (A009: un paso)

; ----------------------------------------------------------------------
; DATOS musica_cabecera_ptr: La palabra de la cabecera de la musica (p00:4054)
;   0xa00c..0xa00e  (2 bytes)
DATA_musica_cabecera_ptr:
	defb 080h,0a4h	; a00c

; ======================================================================
; CODIGO 0xa00e..0xa1db  (461 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Copia las 4 palabras de la cabecera (HL, la de A00C apunta a A480) a F100: la tabla de canciones,
; la de duraciones, la de envolventes de tono y la de volumen.
; ----------------------------------------------------------------------
cabecera:
	ld de,0f100h		;a00e   ; a F100
	ld bc,00008h		;a011   ; 8 bytes
	ldir		;a014
	ret			;a016   ; hecho

; ----------------------------------------------------------------------
; Calla todo: ninguna voz activa (F10B = 0), las 8 voces a 0 y GICINI.
; ----------------------------------------------------------------------
calla:
	xor a			;a017   ; F10B: las voces activas
	ld (0f10bh),a		;a018   ; (F10B = 0)
	ld (0f10ah),a		;a01b   ; F10A = 0
	ld a,0ffh		;a01e   ; F10C = FF
	ld (0f10ch),a		;a020
	call limpia_voces		;a023   ; las 8 voces a 0
	call 00090h		;a026   ; BIOS GICINI - Initialises PSG and sets initial value for the PLAY statement | GICINI
	ret			;a029   ; hecho

; ----------------------------------------------------------------------
; Hace sonar la cancion o el sonido A: su palabra en la tabla de F100 apunta a sus voces (3 bytes
; cada una: la voz y su comienzo; el bit 2-3 del primer byte acaba la lista). Las voces de un sonido
; con mas prioridad tapan las de la musica (F10B, una por bit).
; ----------------------------------------------------------------------
suena:
	push af			;a02a   ; guarda los registros
	push bc			;a02b
	push de			;a02c
	push hl			;a02d
	push ix		;a02e
	push iy		;a030
	ld l,a			;a032   ; x 2
	ld h,000h		;a033
	add hl,hl			;a035   ; A x 2
	ex de,hl			;a036
	ld ix,(0f100h)		;a037   ; la tabla de canciones
	add ix,de		;a03b   ; + la tabla
	ld l,(ix+000h)		;a03d   ; su palabra
	ld h,(ix+001h)		;a040   ; la palabra de la cancion
	push hl			;a043
	pop ix		;a044   ; IX = sus voces
	ld bc,00000h		;a046   ; C = las voces que usa, B = cuantas
	ld d,000h		;a049   ; D = 0
suena_voces:
	ld a,(hl)			;a04b   ; el byte de la voz
	ld e,a			;a04c
	and 00ch		;a04d   ; bits 2-3: se acabo la lista
	jr nz,activa_voces		;a04f   ; 0Ch: se acabo
	ld a,e			;a051
	call numero_voz		;a052   ; la voz (p03:A3A9)
	ld e,a			;a055
	ld iy,0a362h		;a056   ; su bit (p03:A362)
	add iy,de		;a05a   ; + el numero de voz
	ld a,(iy+000h)		;a05c   ; su bit
	or c			;a05f   ; a C
	ld c,a			;a060   ; C |= el bit
	inc hl			;a061   ; la siguiente (3 bytes)
	inc hl			;a062
	inc hl			;a063
	inc b			;a064   ; una mas
	jr nz,suena_voces		;a065   ; hasta el byte de fin
activa_voces:
	ld a,b			;a067   ; cuantas
	or a			;a068   ; ninguna: nada
	ret z			;a069   ; ninguna
	ld a,c			;a06a
	cpl			;a06b   ; quita esas voces de F10B...
	ld e,a			;a06c   ; E = las que no
	ld a,(0f10bh)		;a06d
	and e			;a070
	ld (0f10bh),a		;a071   ; (F10B): esas voces, quietas
arranca_voz:
	ld a,(ix+000h)		;a074   ; la voz
	call numero_voz		;a077   ; su numero (0-7)
	ld iy,0f10dh		;a07a   ; IY = su ficha (F10D + 22h x voz)
	ld de,00022h		;a07e   ; 22h bytes por ficha
	or a			;a081
	jr z,pon_voz		;a082   ; la 0: ya esta
busca_ficha:
	add iy,de		;a084
	dec a			;a086   ; una menos
	jr nz,busca_ficha		;a087   ; la siguiente
pon_voz:
	call limpia_ficha		;a089   ; la ficha a 0
	ld a,(ix+001h)		;a08c   ; su comienzo
	ld (iy+008h),a		;a08f   ; su comienzo, la palabra de la lista...
	ld a,(ix+002h)		;a092   ; ...(IX+1, IX+2)
	ld (iy+009h),a		;a095
	ld a,0ffh		;a098   ; IY+0 = FF: activa
	ld (iy+000h),a		;a09a
	inc ix		;a09d   ; la voz siguiente
	inc ix		;a09f   ; la siguiente de la lista (3 bytes)
	inc ix		;a0a1
	djnz arranca_voz		;a0a3   ; las B
	ld a,(0f10bh)		;a0a5   ; ...y las pone
	or c			;a0a8   ; las voces nuevas, activas
	ld (0f10bh),a		;a0a9
	pop iy		;a0ac   ; repone los registros
	pop ix		;a0ae
	pop hl			;a0b0
	pop de			;a0b1
	pop bc			;a0b2
	pop af			;a0b3
	ret			;a0b4   ; hecho

; ----------------------------------------------------------------------
; Un paso de la musica (cada cuadro, desde la interrupcion): para cada una de las 8 voces activas,
; si se acabo su nota lee la siguiente orden; las envolventes de tono y volumen; y escribe en el PSG
; el canal que le toque (voz / 2), si no lo ocupa otra de mas prioridad.
; ----------------------------------------------------------------------
paso:
	ld a,(0f10bh)		;a0b5   ; ninguna activa: nada
	or a			;a0b8
	jp z,L_A1DA		;a0b9
	ld ix,0f10dh		;a0bc   ; la ficha de la voz 0
	ld e,001h		;a0c0   ; su bit
	ld d,000h		;a0c2   ; D = 0: la voz
voz:
	ld a,(0f10bh)		;a0c4   ; esta voz esta activa?
	and e			;a0c7   ; activa?
	jp z,voz_siguiente		;a0c8   ; no
	ld a,(ix+000h)		;a0cb   ; y suena?
	or a			;a0ce
	jp z,voz_siguiente		;a0cf   ; parada
lee_orden:
	ld a,(ix+001h)		;a0d2   ; aun dura la nota?
	or a			;a0d5
	jr nz,sigue_nota		;a0d6   ; aun suena: las envolventes
	ld h,(ix+009h)		;a0d8   ; el puntero de la voz
	ld l,(ix+008h)		;a0db
	ld a,(hl)			;a0de   ; el byte...
	and 0e0h		;a0df   ; ...sus 3 bits altos...
	rrca			;a0e1   ; los 3 bits altos...
	rrca			;a0e2
	rrca			;a0e3
	rrca			;a0e4   ; ...x 2
	ld iy,0a1dbh		;a0e5   ; ...en la tabla de p03:A1DB: nota, duracion u orden
	call tabla_iy		;a0e9   ; la rutina
	ld a,(hl)			;a0ec   ; A = el byte
	jp (iy)		;a0ed   ; a la rutina, con A = el byte
sigue_nota:
	ld a,(ix+013h)		;a0ef   ; deslizandose (IX+13)?
	or a			;a0f2
	jr z,envolventes		;a0f3   ; no
	call desliz		;a0f5   ; el desliz (p03:A3C4)
	jr al_psg		;a0f8   ; al PSG
envolventes:
	ld a,(ix+005h)		;a0fa   ; la de volumen
	or a			;a0fd
	call nz,paso_volumen		;a0fe   ; el paso de volumen
	ld a,(ix+004h)		;a101   ; la de tono
	or a			;a104
	call nz,paso_tono		;a105   ; el paso de tono
al_psg:
	ld b,d			;a108   ; el canal del PSG: voz / 2
	srl b		;a109   ; voz / 2
	ld a,(0f10ch)		;a10b   ; el que ya se escribio en este cuadro?
	cp b			;a10e   ; ya escrito
	jp z,dura		;a10f   ; solo la duracion
	ld a,b			;a112   ; apunta el canal
	ld (0f10ch),a		;a113   ; (F10C)
	ld a,(ix+014h)		;a116   ; tapada por otra: no escribe
	or a			;a119   ; tapada?
	jp nz,dura		;a11a   ; si
	push de			;a11d
	ld e,000h		;a11e   ; E = 0
	ld c,d			;a120   ; C = la voz
	ld h,(ix+00fh)		;a121   ; el periodo
	ld l,(ix+00eh)		;a124   ; el periodo
	ld a,h			;a127
	or l			;a128   ; 0?
	jr z,volumen_psg		;a129   ; 0: sin tono
	ld a,(ix+010h)		;a12b   ; + el ajuste (IX+10)
	call con_signo		;a12e   ; (16 bits)
	add hl,bc			;a131   ; + IX+10
	ld a,(ix+011h)		;a132   ; + el de la envolvente (IX+11)
	call con_signo		;a135   ; (16 bits)
	add hl,bc			;a138   ; + IX+11
	ld c,d			;a139
	ld a,d			;a13a
	and 006h		;a13b   ; (voz & 6: el canal x 2)
	ld e,l			;a13d   ; el bajo
	call 00093h		;a13e   ; BIOS WRTPSG - Writes data to PSG-register | el registro del tono (canal x 2)...
	cp 006h		;a141   ; el canal 3 (ruido)?
	jr z,mezclador		;a143   ; si: el mezclador
	inc a			;a145   ; el registro alto
	ld e,h			;a146   ; el alto
	call 00093h		;a147   ; BIOS WRTPSG - Writes data to PSG-register | ...y el alto
	ld d,000h		;a14a   ; D = 0
	ld a,(ix+017h)		;a14c   ; con la envolvente del PSG?
	or a			;a14f   ; con envolvente?
	jr z,volumen		;a150   ; no
	ld d,010h		;a152   ; si: el volumen 10h
	ld e,(ix+01ah)		;a154   ; R13 (la forma)
	ld a,00dh		;a157   ; R13
	call 00093h		;a159   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,(ix+018h)		;a15c   ; R11...
	ld a,00bh		;a15f   ; R11
	call 00093h		;a161   ; BIOS WRTPSG - Writes data to PSG-register
	ld e,(ix+019h)		;a164   ; ...y R12 (el periodo de la envolvente)
	ld a,00ch		;a167   ; R12
	call 00093h		;a169   ; BIOS WRTPSG - Writes data to PSG-register
volumen:
	ld a,(ix+015h)		;a16c   ; el volumen - la atenuacion
	sub (ix+016h)		;a16f   ; - IX+16
	jp p,pon_volumen		;a172   ; no baja de 0
	xor a			;a175   ; por debajo de 0: 0
pon_volumen:
	and 00fh		;a176   ; 0-15
	or d			;a178   ; + 10h si envolvente
	ld e,a			;a179
	ld (ix+014h),d		;a17a   ; (IX+14)
volumen_psg:
	ld a,c			;a17d   ; el canal
	srl a		;a17e   ; R8 + canal
	add a,008h		;a180   ; R8 + canal
	call 00093h		;a182   ; BIOS WRTPSG - Writes data to PSG-register
	jr L_A195		;a185   ; a la duracion
mezclador:
	ld e,09ch		;a187   ; R7 = 9Ch
L_A189:
	ld a,007h		;a189   ; R7
	call 00093h		;a18b   ; BIOS WRTPSG - Writes data to PSG-register
	ld c,004h		;a18e   ; el volumen 4
	ld d,000h		;a190
	jp volumen		;a192   ; a escribirlo
L_A195:
	pop de			;a195
dura:
	ld h,(ix+003h)		;a196   ; la duracion - 1
	ld l,(ix+002h)		;a199   ; la duracion
	dec hl			;a19c   ; - 1
	ld a,h			;a19d
	or l			;a19e   ; 0?
	ld (ix+003h),h		;a19f   ; (IX+3)
	ld (ix+002h),l		;a1a2   ; (IX+2)
	jp nz,voz_siguiente		;a1a5   ; acabada: la envolvente de volumen...
	ld a,(ix+005h)		;a1a8   ; la de volumen
	call env_volumen		;a1ab   ; ...desde el principio
	ld a,(ix+004h)		;a1ae   ; ...y la de tono
	call env_tono		;a1b1   ; la de tono
	ld a,(ix+021h)		;a1b4   ; la duracion otra vez desde la guardada (IX+20/21)
	ld (ix+003h),a		;a1b7   ; la guardada
	ld a,(ix+020h)		;a1ba
	ld (ix+002h),a		;a1bd   ; (IX+2)
	xor a			;a1c0   ; IX+1 = 0: lee la siguiente orden
	ld (ix+001h),a		;a1c1   ; IX+1 = 0
	ld (ix+014h),a		;a1c4   ; IX+14 = 0
voz_siguiente:
	ld bc,00022h		;a1c7   ; la ficha siguiente
	add ix,bc		;a1ca   ; (IX)
	sla e		;a1cc   ; el bit siguiente
	inc d			;a1ce   ; la voz siguiente
	ld a,d			;a1cf
	cp 008h		;a1d0   ; las 8
	jp nz,voz		;a1d2   ; hasta 8
	ld a,0ffh		;a1d5   ; F10C = FF
	ld (0f10ch),a		;a1d7   ; (F10C)
L_A1DA:
	ret			;a1da   ; hecho

; ----------------------------------------------------------------------
; DATOS musica_tipos: Las 8 rutinas por los 3 bits altos del byte de la voz
;   (p03:A0E5): nota (00-7F), duracion (80-DF), orden (E0-FF)
;   0xa1db..0xa1eb  (16 bytes)
DATA_musica_tipos:
	defb 0ebh,0a1h,0ebh,0a1h,0ebh,0a1h,0ebh,0a1h,02fh,0a2h,02fh,0a2h,02fh,0a2h,06ch,0a2h	; a1db  ......../././.l.

; ======================================================================
; CODIGO 0xa1eb..0xa24c  (97 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; 00-7F: una nota. Bits 0-3 la nota (0-11; con los bits 2-3 a 1 y nota 12-15, silencio), bits 4-6
; la octava (cada una, el periodo a la mitad). La tabla de p03:A36A, con la transposicion (IX+12).
; ----------------------------------------------------------------------
nota:
	ld b,000h		;a1eb   ; sin desliz
	ld (ix+00eh),b		;a1ed   ; el periodo a 0
	ld (ix+00fh),b		;a1f0
	ld c,a			;a1f3   ; C = el byte
	and 00ch		;a1f4   ; silencio?
	cp 00ch		;a1f6   ; 0Ch: silencio
	jr z,nota_on		;a1f8   ; sin periodo
	call transpone		;a1fa   ; la transposicion (p03:A444)
	ld a,c			;a1fd
	ld b,c			;a1fe   ; B = el byte (la octava)
	and 00fh		;a1ff   ; la nota...
	add a,a			;a201   ; la nota x 2
	ld c,a			;a202
	ld a,b			;a203   ; (bits 4-6)
	ld b,000h		;a204
	ld iy,0a36ah		;a206   ; ...su periodo en p03:A36A
	add iy,bc		;a20a   ; la tabla
	ld c,(iy+000h)		;a20c   ; el periodo
	ld b,(iy+001h)		;a20f
	and 070h		;a212   ; la octava
	jr z,pon_periodo		;a214   ; la 0: tal cual
	rrca			;a216   ; la octava a los bits 0-2
	rrca			;a217
	rrca			;a218
	rrca			;a219
octava:
	srl b		;a21a   ; el periodo a la mitad por octava
	rr c		;a21c   ; (16 bits)
	dec a			;a21e   ; una octava menos
	jr nz,octava		;a21f
pon_periodo:
	ld (ix+00fh),b		;a221   ; el periodo
	ld (ix+00eh),c		;a224
nota_on:
	ld a,0ffh		;a227   ; IX+1 = FF: suena
	ld (ix+001h),a		;a229   ; (IX+1)
	jp siguiente_byte		;a22c   ; sigue

; ----------------------------------------------------------------------
; 80-DF: la duracion de las notas siguientes: el byte - 80h en la tabla de F102.
; ----------------------------------------------------------------------
duracion:
	sub 080h		;a22f   ; el indice
	ld c,a			;a231   ; C = el indice
	ld b,000h		;a232
	ld iy,(0f102h)		;a234   ; la tabla de duraciones
	add iy,bc		;a238   ; la duracion
	ld a,(iy+000h)		;a23a   ; su duracion
	ld (ix+002h),a		;a23d   ; (IX+2)
	ld (ix+003h),b		;a240   ; IX+3 = 0
	ld (ix+020h),a		;a243   ; tambien la guardada
	ld (ix+021h),b		;a246
	jp siguiente_byte		;a249   ; sigue

; ----------------------------------------------------------------------
; DATOS musica_ordenes: Las 16 rutinas de las ordenes E0-EF (p03:A26F)
;   0xa24c..0xa26c  (32 bytes)
DATA_musica_ordenes:
	defb 07ah,0a2h,088h,0a2h,091h,0a2h,097h,0a2h,0ach,0a2h,0b3h,0a2h,0c3h,0a2h,0d4h,0a2h	; a24c  z...............
	defb 0f8h,0a2h,005h,0a3h,017h,0a3h,027h,0a3h,030h,0a3h,036h,0a3h,03ch,0a3h,042h,0a3h	; a25c  ......'.0.6.<.B.

; ======================================================================
; CODIGO 0xa26c..0xa362  (246 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; E0-EF: una orden, el nibble bajo en la tabla de p03:A24C, con su parametro detras.
; ----------------------------------------------------------------------
orden:
	and 00fh		;a26c   ; el nibble bajo
	add a,a			;a26e   ; x 2
	ld iy,0a24ch		;a26f   ; la tabla de las ordenes
	call tabla_iy		;a273
	inc hl			;a276
	ld a,(hl)			;a277   ; A = el parametro
	jp (iy)		;a278   ; a ella

; ----------------------------------------------------------------------
; E0 n: la envolvente de volumen n (F106) y el volumen a 15.
; ----------------------------------------------------------------------
orden_e0:
	ld (ix+005h),a		;a27a
	call env_volumen		;a27d
	ld a,00fh		;a280   ; volumen 15
	ld (ix+015h),a		;a282
	jp siguiente_byte		;a285

; ----------------------------------------------------------------------
; E1 n: la envolvente de tono n (F104).
; ----------------------------------------------------------------------
orden_e1:
	ld (ix+004h),a		;a288
	call env_tono		;a28b
	jp siguiente_byte		;a28e

; ----------------------------------------------------------------------
; E2 n: la atenuacion del volumen.
; ----------------------------------------------------------------------
orden_e2:
	ld (ix+016h),a		;a291
	jp siguiente_byte		;a294

; ----------------------------------------------------------------------
; E3 a b c: la envolvente del PSG: forma (R13), R12 y R11; el volumen 10h.
; ----------------------------------------------------------------------
orden_e3:
	ld (ix+01ah),a		;a297
	inc hl			;a29a
	ld a,(hl)			;a29b
	ld (ix+019h),a		;a29c   ; R12
	inc hl			;a29f
	ld a,(hl)			;a2a0
	ld (ix+018h),a		;a2a1   ; R11
	ld a,010h		;a2a4   ; 10h: con envolvente
	ld (ix+017h),a		;a2a6
	jp siguiente_byte		;a2a9

; ----------------------------------------------------------------------
; E4: sin la envolvente del PSG.
; ----------------------------------------------------------------------
orden_e4:
	xor a			;a2ac
	ld (ix+017h),a		;a2ad   ; (IX+17)
	jp guarda_puntero		;a2b0   ; (sin parametro)

; ----------------------------------------------------------------------
; E5 h l: el periodo directo (y suena).
; ----------------------------------------------------------------------
orden_e5:
	ld (ix+00fh),a		;a2b3
	inc hl			;a2b6
	ld a,(hl)			;a2b7   ; el bajo
	ld (ix+00eh),a		;a2b8
	ld a,0ffh		;a2bb
	ld (ix+001h),a		;a2bd   ; suena
	jp siguiente_byte		;a2c0

; ----------------------------------------------------------------------
; E6 h l: una duracion de 16 bits.
; ----------------------------------------------------------------------
orden_e6:
	ld (ix+003h),a		;a2c3
	ld (ix+021h),a		;a2c6   ; (y la guardada)
	inc hl			;a2c9
	ld a,(hl)			;a2ca
	ld (ix+002h),a		;a2cb   ; el bajo
	ld (ix+020h),a		;a2ce
	jp siguiente_byte		;a2d1

; ----------------------------------------------------------------------
; E7 v d h l: desliz v, duracion d y el periodo de salida.
; ----------------------------------------------------------------------
orden_e7:
	ld (ix+013h),a		;a2d4   ; el desliz
	inc hl			;a2d7
	ld a,(hl)			;a2d8   ; la duracion
	ld (ix+002h),a		;a2d9
	ld (ix+020h),a		;a2dc
	xor a			;a2df
	ld (ix+003h),a		;a2e0   ; IX+3 = 0
	ld (ix+021h),a		;a2e3
	inc hl			;a2e6
	ld a,(hl)			;a2e7   ; el periodo alto
	ld (ix+00fh),a		;a2e8
	inc hl			;a2eb
	ld a,(hl)			;a2ec   ; y el bajo
	ld (ix+00eh),a		;a2ed
	ld a,0ffh		;a2f0
	ld (ix+001h),a		;a2f2   ; suena
	jp siguiente_byte		;a2f5

; ----------------------------------------------------------------------
; E8 n: empieza una repeticion de n vueltas.
; ----------------------------------------------------------------------
orden_e8:
	ld (ix+01bh),a		;a2f8   ; las vueltas
	inc hl			;a2fb
	ld (ix+01dh),h		;a2fc   ; donde volver
	ld (ix+01ch),l		;a2ff
	jp guarda_puntero		;a302

; ----------------------------------------------------------------------
; E9: la vuelta siguiente, hasta acabar las n.
; ----------------------------------------------------------------------
orden_e9:
	ld b,(ix+01bh)		;a305   ; las vueltas
	dec b			;a308   ; una menos
	jr z,vueltas		;a309   ; la ultima: sigue
	ld h,(ix+01dh)		;a30b   ; si no, vuelve
	ld l,(ix+01ch)		;a30e
vueltas:
	ld (ix+01bh),b		;a311
	jp guarda_puntero		;a314

; ----------------------------------------------------------------------
; EA d: llama a la tira de HL + d (16 bits) y guarda la vuelta.
; ----------------------------------------------------------------------
orden_ea:
	push hl			;a317   ; la vuelta...
	inc hl			;a318
	inc hl			;a319
	ld (ix+01fh),h		;a31a   ; ...tras el desplazamiento
	ld (ix+01eh),l		;a31d
	pop hl			;a320
	call salto_rel		;a321   ; salta
	jp guarda_puntero		;a324

; ----------------------------------------------------------------------
; EB: vuelve de la llamada.
; ----------------------------------------------------------------------
orden_eb:
	ld h,(ix+01fh)		;a327   ; la vuelta
	ld l,(ix+01eh)		;a32a
	jp guarda_puntero		;a32d

; ----------------------------------------------------------------------
; EC d: salta a HL + d (16 bits): la cancion que se repite.
; ----------------------------------------------------------------------
orden_ec:
	call salto_rel		;a330   ; salta
	jp guarda_puntero		;a333

; ----------------------------------------------------------------------
; ED n: el ajuste fino del periodo.
; ----------------------------------------------------------------------
orden_ed:
	ld (ix+010h),a		;a336   ; el ajuste
	jp siguiente_byte		;a339

; ----------------------------------------------------------------------
; EE n: la transposicion en semitonos (con signo).
; ----------------------------------------------------------------------
orden_ee:
	ld (ix+012h),a		;a33c   ; la transposicion
	jp siguiente_byte		;a33f

; ----------------------------------------------------------------------
; EF: se acabo la voz; si era de ruido (bits 6-7), el mezclador otra vez.
; ----------------------------------------------------------------------
orden_ef:
	xor a			;a342   ; la voz parada
	ld (ix+000h),a		;a343
	ld (ix+001h),a		;a346
	ld (ix+015h),a		;a349   ; sin volumen
	ld a,e			;a34c
	and 0c0h		;a34d   ; de sonido (bits 6-7)?
	jp z,al_psg		;a34f   ; no
	push de			;a352
	ld e,0b8h		;a353   ; R7 = B8h
	jp L_A189		;a355
siguiente_byte:
	inc hl			;a358   ; el byte siguiente
guarda_puntero:
	ld (ix+009h),h		;a359   ; el puntero de la voz
	ld (ix+008h),l		;a35c   ; (IX+8, IX+9)
	jp lee_orden		;a35f   ; y la orden siguiente

; ----------------------------------------------------------------------
; DATOS musica_bits: El bit de cada una de las 8 voces (p03:A056)
;   0xa362..0xa36a  (8 bytes)
DATA_musica_bits:
	defb 001h,002h,004h,008h,010h,020h,040h,080h	; a362  ..... @.

; ----------------------------------------------------------------------
; DATOS musica_periodos: Los periodos del PSG de las 12 notas de la octava mas
;   grave (p03:A206; cada octava, la mitad)
;   0xa36a..0xa382  (24 bytes)
DATA_musica_periodos:
	defb 05ch,00dh,09dh,00ch,0e7h,00bh,03ch,00bh,09bh,00ah,002h,00ah,073h,009h,0ebh,008h	; a36a  \.....<.....s...
	defb 06bh,008h,0f2h,007h,080h,007h,014h,007h	; a37a  k.......

; ======================================================================
; CODIGO 0xa382..0xa480  (254 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Las 8 fichas de voz (F10D, 22h bytes cada una) a 0.
; ----------------------------------------------------------------------
limpia_voces:
	ld iy,0f10dh		;a382   ; desde F10D
	ld de,00022h		;a386
	ld b,008h		;a389   ; 8
L_A38B:
	call limpia_ficha		;a38b   ; una
	add iy,de		;a38e
	djnz L_A38B		;a390   ; las 8
	ret			;a392   ; hecho

; ----------------------------------------------------------------------
; Una ficha (IY) a 0 y su volumen a 15.
; ----------------------------------------------------------------------
limpia_ficha:
	push iy		;a393
	push bc			;a395
	xor a			;a396
	ld b,022h		;a397   ; 22h bytes
L_A399:
	ld (iy+000h),a		;a399   ; a 0
	inc iy		;a39c
	djnz L_A399		;a39e
	pop bc			;a3a0
	pop iy		;a3a1
	ld a,00fh		;a3a3   ; volumen 15
	ld (iy+015h),a		;a3a5
	ret			;a3a8   ; hecho

; ----------------------------------------------------------------------
; El numero de voz del byte A: los bits 0-1 x 2 y el bit 7 (sonido: +1).
; ----------------------------------------------------------------------
numero_voz:
	and 083h		;a3a9   ; bits 0-1 y 7
	add a,a			;a3ab   ; x 2 (el 7 al acarreo)
	ret nc			;a3ac   ; musica
	inc a			;a3ad   ; sonido: + 1
	ret			;a3ae

; ----------------------------------------------------------------------
; IY = la palabra A (ya x 2) de la tabla IY.
; ----------------------------------------------------------------------
tabla_iy:
	ld c,a			;a3af
	ld b,000h		;a3b0
	add iy,bc		;a3b2   ; + A
	ld c,(iy+000h)		;a3b4   ; la palabra
	ld b,(iy+001h)		;a3b7
	push bc			;a3ba
	pop iy		;a3bb   ; a IY
	ret			;a3bd

; ----------------------------------------------------------------------
; HL = HL + 2 + la palabra de HL: un salto relativo.
; ----------------------------------------------------------------------
salto_rel:
	ld c,(hl)			;a3be   ; el desplazamiento
	inc hl			;a3bf
	ld b,(hl)			;a3c0
	inc hl			;a3c1
	add hl,bc			;a3c2   ; HL + el
	ret			;a3c3

; ----------------------------------------------------------------------
; El periodo + el desliz (IX+13, con signo).
; ----------------------------------------------------------------------
desliz:
	ld a,(ix+013h)		;a3c4   ; el desliz
	call con_signo		;a3c7
	ld h,(ix+00fh)		;a3ca   ; el periodo
	ld l,(ix+00eh)		;a3cd
	add hl,bc			;a3d0   ; + el desliz
	ld (ix+00fh),h		;a3d1
	ld (ix+00eh),l		;a3d4
	ret			;a3d7

; ----------------------------------------------------------------------
; La envolvente de volumen A (desde 1; 0 ninguna) de la tabla de F106: su primer byte es el tiempo.
; ----------------------------------------------------------------------
env_volumen:
	dec a			;a3d8   ; 0: ninguna
	ret m			;a3d9
	add a,a			;a3da
	ld iy,(0f106h)		;a3db   ; la tabla
	call tabla_iy		;a3df
	ld a,(iy+000h)		;a3e2   ; su tiempo
	ld (ix+007h),a		;a3e5   ; (IX+7)
	ld (ix+00dh),b		;a3e8   ; su puntero (IX+0C)
	ld (ix+00ch),c		;a3eb
	ret			;a3ee

; ----------------------------------------------------------------------
; La envolvente de tono A de la tabla de F104.
; ----------------------------------------------------------------------
env_tono:
	dec a			;a3ef   ; 0: ninguna
	ret m			;a3f0
	add a,a			;a3f1
	ld iy,(0f104h)		;a3f2   ; la tabla
	call tabla_iy		;a3f6
	ld a,(iy+000h)		;a3f9   ; su tiempo
	ld (ix+006h),a		;a3fc
	ld (ix+00bh),b		;a3ff   ; su puntero (IX+0A)
	ld (ix+00ah),c		;a402
	ret			;a405

; ----------------------------------------------------------------------
; Un paso de la envolvente de volumen: el volumen siguiente (IX+15) cada (IX+7) cuadros.
; ----------------------------------------------------------------------
paso_volumen:
	ld h,(ix+00dh)		;a406   ; el puntero
	ld l,(ix+00ch)		;a409
	inc hl			;a40c
	ld a,(hl)			;a40d   ; el volumen
	ld (ix+015h),a		;a40e
	dec (ix+007h)		;a411   ; el tiempo - 1
	ret nz			;a414   ; aun no
	inc hl			;a415
	ld a,(hl)			;a416   ; el tiempo siguiente
	ld (ix+007h),a		;a417
	ld (ix+00dh),h		;a41a   ; el puntero
	ld (ix+00ch),l		;a41d
	ret			;a420

; ----------------------------------------------------------------------
; Un paso de la envolvente de tono: el ajuste siguiente (IX+11) cada (IX+6) cuadros.
; ----------------------------------------------------------------------
paso_tono:
	ld h,(ix+00bh)		;a421   ; el puntero
	ld l,(ix+00ah)		;a424
	inc hl			;a427
	ld a,(hl)			;a428   ; el ajuste
	ld (ix+011h),a		;a429
	dec (ix+006h)		;a42c   ; el tiempo - 1
	ret nz			;a42f   ; aun no
	inc hl			;a430
	ld a,(hl)			;a431   ; el tiempo siguiente
	ld (ix+006h),a		;a432
	ld (ix+00bh),h		;a435   ; el puntero
	ld (ix+00ah),l		;a438
	ret			;a43b

; ----------------------------------------------------------------------
; BC = A con signo (16 bits).
; ----------------------------------------------------------------------
con_signo:
	ld c,a			;a43c
	ld b,0ffh		;a43d   ; negativo: B = FF
	and 080h		;a43f
	ret nz			;a441   ; hecho
	ld b,a			;a442   ; positivo: B = 0
	ret			;a443

; ----------------------------------------------------------------------
; La nota C transpuesta (IX+12) semitonos, pasando de octava.
; ----------------------------------------------------------------------
transpone:
	ld a,(ix+012h)		;a444   ; la transposicion
	or a			;a447
	ret z			;a448   ; 0: nada
	jp m,L_A45A		;a449   ; negativa
	call L_A473		;a44c   ; B = cuantos, A = la nota, C = la octava
L_A44F:
	inc a			;a44f   ; una nota mas
	cp 00ch		;a450   ; pasa de 11...
	jr nz,L_A456		;a452
	inc c			;a454   ; ...octava siguiente
	xor a			;a455
L_A456:
	djnz L_A44F		;a456   ; los B
	jr L_A468		;a458
L_A45A:
	neg		;a45a   ; al reves
	call L_A473		;a45c
L_A45F:
	dec a			;a45f   ; una nota menos
	jp p,L_A466		;a460
	dec c			;a463   ; octava de antes
	ld a,00bh		;a464
L_A466:
	djnz L_A45F		;a466   ; los B
L_A468:
	sla c		;a468   ; la octava a los bits 4-6
	sla c		;a46a
	sla c		;a46c
	sla c		;a46e
	or c			;a470   ; + la nota
	ld c,a			;a471
	ret			;a472
L_A473:
	ld b,a			;a473   ; B = cuantos
	ld a,c			;a474
	and 00fh		;a475   ; la nota
	srl c		;a477   ; C = la octava
	srl c		;a479
	srl c		;a47b
	srl c		;a47d
	ret			;a47f

; ----------------------------------------------------------------------
; DATOS musica_cabecera: Las 4 tablas de la musica que A000 copia a F100:
;   canciones, duraciones, envolventes de tono y de volumen
;   0xa480..0xa488  (8 bytes)
DATA_musica_cabecera:
	defb 088h,0a4h,09ch,0b6h,0c2h,0b6h,0b8h,0b7h	; a480  ........

; ----------------------------------------------------------------------
; DATOS musica_canciones: Las 32 canciones y sonidos (p03:A037)
;   0xa488..0xa4c8  (64 bytes)
DATA_musica_canciones:
	defb 0c8h,0a4h,0d2h,0a4h,0dch,0a4h,0e6h,0a4h,0f0h,0a4h,0fah,0a4h,004h,0a5h,00eh,0a5h	; a488  ................
	defb 018h,0a5h,022h,0a5h,02ch,0a5h,036h,0a5h,03ah,0a5h,044h,0a5h,04eh,0a5h,052h,0a5h	; a498  ..".,.6.:.D.N.R.
	defb 056h,0a5h,05ah,0a5h,05eh,0a5h,062h,0a5h,066h,0a5h,06ah,0a5h,071h,0a5h,078h,0a5h	; a4a8  V.Z.^.b.f.j.q.x.
	defb 07fh,0a5h,083h,0a5h,08ah,0a5h,094h,0a5h,0a1h,0a5h,0a5h,0a5h,0beh,0a5h,0c5h,0a5h	; a4b8  ................

; ----------------------------------------------------------------------
; DATOS musica_voces_A4C8: Las listas de voces de las canciones y sus voces:
;   notas, duraciones y ordenes E0-EF (tools/formatos.py cancion y voz las
;   recorren como p03:A02A y p03:A0D2)
;   0xa4c8..0xb177  (3247 bytes)
DATA_musica_voces_A4C8:
	defb 080h,0c9h,0a5h,081h,01fh,0a7h,083h,058h,0a8h,0ffh,080h,0d1h,0a9h,081h,034h,0aah	; a4c8  .......X......4.
	defb 083h,0bfh,0aah,0ffh,080h,0cah,0aah,081h,017h,0abh,083h,0d7h,0abh,0ffh,080h,086h	; a4d8  ................
	defb 0ach,081h,0deh,0ach,083h,0bbh,0adh,0ffh,080h,0d7h,0adh,081h,058h,0aeh,083h,04dh	; a4e8  ............X..M
	defb 0afh,0ffh,080h,058h,0afh,081h,08eh,0afh,083h,0b2h,0afh,0ffh,080h,0bdh,0afh,081h	; a4f8  ...X............
	defb 041h,0b0h,083h,0abh,0b0h,0ffh,080h,0b6h,0b0h,081h,0cch,0b0h,083h,0e6h,0b0h,0ffh	; a508  A...............
	defb 080h,0f1h,0b0h,081h,001h,0b1h,082h,021h,0b1h,0ffh,080h,02ch,0b1h,081h,078h,0b1h	; a518  .......!...,..x.
	defb 082h,051h,0b2h,0ffh,080h,05ch,0b2h,081h,068h,0b2h,083h,077h,0b2h,0ffh,000h,082h	; a528  .Q...\..h..w....
	defb 0b2h,0ffh,080h,097h,0b2h,081h,0a1h,0b2h,082h,0afh,0b2h,0ffh,080h,0cch,0b2h,081h	; a538  ................
	defb 010h,0b3h,082h,055h,0b3h,0ffh,003h,099h,0b3h,0ffh,003h,0a4h,0b3h,0ffh,003h,0afh	; a548  ...U............
	defb 0b3h,0ffh,000h,0ddh,0b3h,0ffh,000h,014h,0b4h,0ffh,000h,026h,0b4h,0ffh,000h,038h	; a558  ...........&...8
	defb 0b4h,0ffh,000h,04ah,0b4h,003h,074h,0b4h,0ffh,000h,0aah,0b4h,003h,0c2h,0b4h,0ffh	; a568  ...J..t.........
	defb 000h,0cdh,0b4h,003h,0ffh,0b4h,0ffh,000h,037h,0b5h,0ffh,000h,049h,0b5h,003h,06fh	; a578  ........7...I..o
	defb 0b5h,0ffh,000h,07ah,0b5h,001h,082h,0b5h,003h,0b2h,0b5h,0ffh,080h,0c4h,0b5h,081h	; a588  ...z............
	defb 0dfh,0b5h,082h,0feh,0b5h,083h,02eh,0b6h,0ffh,080h,025h,0b6h,0ffh,000h,01ch,0b6h	; a598  ..........%.....
	defb 001h,01ch,0b6h,002h,01ch,0b6h,003h,01ch,0b6h,080h,025h,0b6h,081h,025h,0b6h,082h	; a5a8  ..........%..%..
	defb 02eh,0b6h,083h,02eh,0b6h,0ffh,080h,039h,0b6h,081h,04fh,0b6h,0ffh,003h,069h,0b6h	; a5b8  .......9..O...i.
	defb 0ffh,0f0h,00dh,0f1h,001h,0f2h,004h,091h,032h,040h,094h,050h,08dh,0f8h,008h,00ch	; a5c8  ........2@.P....
	defb 0f9h,08dh,012h,00ch,00ch,010h,012h,00ch,010h,011h,012h,012h,086h,00ch,09ah,010h	; a5d8  ................
	defb 08dh,012h,00ch,010h,012h,019h,00ch,00ch,017h,019h,00ch,00ch,00ch,019h,019h,086h	; a5e8  ................
	defb 00ch,09ah,017h,086h,019h,019h,08dh,017h,015h,014h,012h,00ch,00ch,010h,012h,00ch	; a5f8  ................
	defb 025h,024h,022h,022h,086h,00ch,09ah,020h,08dh,022h,00ch,00ch,017h,019h,00ch,00ch	; a608  %$""... ."......
	defb 017h,019h,00ch,00ch,017h,019h,019h,086h,00ch,09ah,017h,08dh,019h,09ah,00ch,018h	; a618  ................
	defb 08dh,017h,00ch,00ch,015h,017h,00ch,01ah,086h,01bh,020h,08dh,00ch,00ch,00ch,086h	; a628  .......... .....
	defb 023h,024h,09ch,00ch,08dh,015h,015h,086h,00ch,09ah,015h,09bh,015h,00ch,01ah,08dh	; a638  #$..............
	defb 00ch,086h,021h,021h,09ch,022h,08dh,019h,019h,086h,00ch,09ah,019h,09ch,018h,08dh	; a648  ..!!."..........
	defb 017h,017h,086h,00ch,09ah,017h,09ch,016h,09bh,015h,014h,012h,010h,08dh,00ch,014h	; a658  ................
	defb 086h,00ch,09ah,014h,014h,086h,014h,08dh,015h,086h,018h,019h,08dh,00ch,00ch,00ch	; a668  ................
	defb 014h,017h,00ch,019h,086h,017h,015h,08dh,00ch,00ch,00ch,015h,014h,00ch,086h,01bh	; a678  ................
	defb 01bh,01ah,019h,08dh,00ch,00ch,00ch,014h,017h,00ch,09ah,019h,086h,017h,09ah,015h	; a688  ................
	defb 015h,015h,015h,08dh,015h,015h,0f6h,000h,070h,014h,086h,014h,00ch,08dh,00ch,0f6h	; a698  ........p.......
	defb 000h,054h,024h,08dh,019h,00ch,00ch,086h,019h,01bh,08dh,020h,019h,017h,014h,010h	; a6a8  .T$........ ....
	defb 00ch,00ch,012h,013h,014h,00ch,086h,017h,016h,08dh,015h,00ch,00ch,086h,015h,015h	; a6b8  ................
	defb 09ch,00ch,09bh,014h,016h,017h,018h,0f8h,002h,08dh,019h,00ch,00ch,086h,019h,019h	; a6c8  ................
	defb 08dh,00ch,00ch,00ch,086h,01ah,01bh,08dh,020h,00ch,00ch,086h,020h,020h,08dh,022h	; a6d8  ........ ...  ."
	defb 020h,019h,086h,017h,016h,08dh,015h,00ch,00ch,086h,015h,015h,09ch,00ch,08dh,00ch	; a6e8   ...............
	defb 09ah,014h,014h,09ch,014h,08dh,019h,00ch,00ch,086h,019h,019h,09bh,020h,00ch,015h	; a6f8  ............. ..
	defb 00ch,01ah,00ch,08dh,014h,014h,09bh,00ch,014h,00ch,019h,08dh,00ch,086h,022h,023h	; a708  .............."#
	defb 09bh,024h,014h,0f9h,0fch,0bah,0feh,0f0h,00dh,0f1h,001h,0f2h,004h,08eh,00ch,091h	; a718  .$..............
	defb 037h,047h,055h,08dh,0f8h,008h,00ch,0f9h,08dh,00ch,034h,034h,086h,032h,09ch,034h	; a728  7GU.......44.2.4
	defb 086h,00ch,08dh,00ch,034h,034h,086h,032h,09ah,035h,08dh,034h,032h,030h,09ch,02bh	; a738  ....44.2.5.420.+
	defb 08dh,00ch,09bh,030h,08dh,032h,0f6h,000h,070h,02bh,08dh,00ch,034h,029h,086h,037h	; a748  ...0.2..p+..4).7
	defb 09ch,034h,086h,00ch,08dh,00ch,034h,034h,086h,032h,09ah,035h,08dh,034h,032h,030h	; a758  .4....44.2.5.420
	defb 0f6h,000h,054h,02bh,09bh,032h,0f6h,000h,070h,02bh,08dh,00ch,039h,037h,086h,040h	; a768  ..T+.2..p+..97.@
	defb 09ah,039h,0f6h,000h,02ah,032h,08dh,00ch,039h,037h,035h,034h,034h,035h,037h,09ch	; a778  .9..*2..9754457.
	defb 039h,09ah,034h,037h,0f6h,000h,062h,035h,08dh,030h,032h,08dh,034h,034h,032h,030h	; a788  9.47..b5.02.4420
	defb 09bh,034h,08dh,030h,032h,08dh,034h,040h,03bh,039h,09bh,034h,08dh,030h,032h,0f6h	; a798  .4.02.4@;9.4.02.
	defb 000h,013h,034h,030h,0f6h,000h,012h,032h,0f6h,000h,013h,034h,037h,0f6h,000h,012h	; a7a8  ..40...2...47...
	defb 035h,0f6h,000h,069h,034h,09ah,03bh,08dh,039h,034h,030h,03bh,086h,039h,09bh,034h	; a7b8  5..i4.;.940;.9.4
	defb 09ah,037h,08dh,035h,030h,029h,035h,086h,034h,09bh,034h,09ah,03bh,08dh,039h,034h	; a7c8  .7.50)5.4.4.;.94
	defb 030h,02bh,029h,030h,034h,09ah,037h,035h,034h,032h,08dh,030h,086h,030h,032h,0f6h	; a7d8  0+)04.7542.0.02.
	defb 000h,070h,034h,00ch,08dh,00ch,039h,040h,086h,037h,09ch,039h,086h,00ch,08dh,00ch	; a7e8  .p4...9@.7.9....
	defb 034h,037h,086h,032h,09ch,034h,086h,00ch,08dh,00ch,09bh,030h,08dh,029h,09bh,030h	; a7f8  47.2.4.....0.).0
	defb 08dh,030h,037h,0f6h,000h,070h,034h,0f8h,002h,08dh,00ch,039h,040h,086h,037h,09ch	; a808  .07..p4....9@.7.
	defb 039h,086h,00ch,08dh,00ch,039h,037h,086h,039h,09ch,034h,086h,00ch,08dh,00ch,040h	; a818  9....97.9.4....@
	defb 040h,039h,040h,030h,030h,032h,08dh,00ch,09ah,034h,037h,09ch,034h,08dh,00ch,039h	; a828  @9@002...47.4..9
	defb 037h,039h,040h,039h,037h,034h,0f6h,000h,02ah,032h,08dh,029h,09ch,030h,09ch,00ch	; a838  79@974..*2.).0..
	defb 09bh,00ch,08dh,040h,086h,03bh,0f6h,000h,070h,039h,086h,00ch,0f9h,0fch,0d8h,0feh	; a848  ...@.;..p9......
	defb 0f0h,014h,0f1h,000h,0f2h,00fh,092h,0f5h,000h,000h,094h,0f5h,000h,000h,0f2h,008h	; a858  ................
	defb 086h,0f5h,000h,000h,0f5h,000h,001h,0f5h,000h,002h,0f5h,000h,003h,0f5h,000h,004h	; a868  ................
	defb 0f5h,000h,005h,0f5h,000h,006h,0f5h,000h,007h,0f5h,000h,006h,0f5h,000h,005h,0f5h	; a878  ................
	defb 000h,004h,0f5h,000h,003h,0f5h,000h,002h,0f5h,000h,001h,0f5h,000h,000h,0f5h,000h	; a888  ................
	defb 000h,0f8h,004h,0fah,08bh,000h,0fah,0a5h,000h,0fah,0bfh,000h,0fah,082h,000h,0fah	; a898  ................
	defb 0d6h,000h,0fah,0b6h,000h,0fah,0b3h,000h,0fah,0eah,000h,0fah,0feh,000h,0fah,070h	; a8a8  ...............p
	defb 000h,0fah,0c4h,000h,0f9h,0f8h,007h,0fah,067h,000h,0fah,0d8h,000h,0fah,0ech,000h	; a8b8  ........g.......
	defb 0fah,05eh,000h,0fah,078h,000h,0fah,092h,000h,0f9h,0f8h,002h,0fah,06fh,000h,0fah	; a8c8  .^..x........o..
	defb 089h,000h,0f9h,0fah,0d6h,000h,0fah,0bch,000h,0f8h,002h,0fah,060h,000h,0f9h,0f8h	; a8d8  ............`...
	defb 003h,0fah,03dh,000h,0fah,057h,000h,0fah,071h,000h,0fah,034h,000h,0fah,088h,000h	; a8e8  ..=..W..q..4....
	defb 0f9h,0f8h,004h,0fah,0b6h,000h,0f9h,0f8h,002h,0fah,042h,000h,0f9h,0fah,021h,000h	; a8f8  ..........B...!.
	defb 0fah,075h,000h,0fah,01bh,000h,0f8h,004h,0fah,08ah,000h,0f9h,0f8h,005h,0fah,010h	; a908  .u..............
	defb 000h,0fah,064h,000h,0f9h,0f8h,010h,0fah,007h,000h,0fah,05bh,000h,0f9h,0fch,070h	; a918  ..d........[...p
	defb 0ffh,080h,0f2h,004h,0f5h,000h,004h,0f2h,008h,0f5h,000h,003h,0f2h,009h,0f5h,000h	; a928  ................
	defb 002h,083h,0f2h,00ah,0f5h,000h,001h,09ah,0f2h,00fh,0f5h,000h,000h,0fbh,080h,0f2h	; a938  ................
	defb 002h,0f5h,000h,004h,0f2h,008h,0f5h,000h,003h,0f2h,009h,0f5h,000h,002h,083h,0f2h	; a948  ................
	defb 00ah,0f5h,000h,001h,086h,0f2h,00fh,0f5h,000h,000h,0fbh,080h,0f2h,004h,0f5h,000h	; a958  ................
	defb 004h,0f2h,008h,0f5h,000h,003h,0f2h,009h,0f5h,000h,002h,083h,0f2h,00ah,0f5h,000h	; a968  ................
	defb 001h,086h,0f2h,00fh,0f5h,000h,000h,0fbh,080h,0f2h,002h,0f5h,000h,004h,0f2h,008h	; a978  ................
	defb 0f5h,000h,003h,0f2h,009h,0f5h,000h,002h,083h,0f2h,00ah,0f5h,000h,001h,09ah,0f2h	; a988  ................
	defb 00fh,0f5h,000h,000h,0fbh,080h,0f2h,002h,0f5h,000h,004h,0f2h,008h,0f5h,000h,003h	; a998  ................
	defb 0f2h,009h,0f5h,000h,002h,083h,0f2h,00ah,0f5h,000h,001h,0fbh,080h,0f2h,002h,0f5h	; a9a8  ................
	defb 000h,004h,0f2h,008h,0f5h,000h,003h,0f2h,009h,0f5h,000h,002h,083h,0f2h,00ah,0f5h	; a9b8  ................
	defb 000h,001h,08dh,0f2h,00fh,0f5h,000h,000h,0fbh,0f0h,006h,0f1h,004h,0feh,002h,090h	; a9c8  ................
	defb 0f8h,004h,0f2h,004h,020h,0f2h,007h,020h,0f2h,005h,020h,0f2h,004h,01ah,0f2h,007h	; a9d8  .... .. .. .....
	defb 01ah,0f2h,005h,01ah,0f2h,004h,019h,0f2h,007h,019h,0f2h,005h,019h,0f2h,004h,018h	; a9e8  ................
	defb 0f2h,007h,018h,0f2h,005h,018h,0f2h,004h,017h,0f2h,007h,017h,0f2h,005h,017h,0f2h	; a9f8  ................
	defb 004h,016h,0f2h,007h,016h,0f2h,005h,016h,0f2h,004h,015h,0f2h,007h,015h,0f2h,005h	; aa08  ................
	defb 015h,0f2h,005h,013h,012h,010h,0f9h,0f2h,004h,092h,017h,015h,091h,013h,015h,013h	; aa18  ................
	defb 012h,016h,015h,016h,015h,016h,015h,017h,012h,0fch,0a3h,0ffh,0f0h,007h,0f1h,001h	; aa28  ................
	defb 0feh,00eh,092h,0f8h,007h,00ch,0f9h,090h,0f2h,005h,00ch,027h,02ah,0f2h,004h,092h	; aa38  ...........'*...
	defb 030h,033h,00ch,090h,00ch,027h,02ah,030h,033h,035h,089h,036h,037h,036h,035h,033h	; aa48  03...'*035.67653
	defb 092h,030h,089h,00ch,090h,00ch,030h,033h,093h,035h,092h,037h,00ch,090h,00ch,00ch	; aa58  .0....03.5.7....
	defb 037h,03ah,0f8h,002h,040h,043h,045h,046h,045h,043h,0f9h,0f0h,008h,089h,0f8h,004h	; aa68  7:..@CEFEC......
	defb 040h,043h,045h,046h,045h,043h,0f9h,0f0h,007h,090h,0f8h,006h,040h,03ah,0f9h,089h	; aa78  @CEFEC......@:..
	defb 00ch,00ch,091h,040h,089h,037h,090h,03ah,089h,039h,090h,037h,089h,030h,0f0h,008h	; aa88  ...@.7.:.9.7.0..
	defb 036h,037h,03ah,040h,043h,045h,040h,043h,045h,046h,045h,043h,0f0h,007h,0f8h,003h	; aa98  67:@CE@CEFEC....
	defb 090h,037h,089h,030h,033h,035h,036h,0f9h,037h,036h,033h,0f2h,005h,032h,0f2h,006h	; aaa8  .7.0356.763..2..
	defb 02ah,0f2h,007h,026h,0fch,07bh,0ffh,0f0h,014h,0f1h,000h,0f2h,00fh,080h,0f5h,000h	; aab8  *..&.{..........
	defb 000h,0ffh,0f0h,002h,0f1h,004h,0f2h,004h,0f8h,00bh,091h,017h,01ah,020h,08eh,021h	; aac8  ............. .!
	defb 091h,017h,01ah,020h,094h,021h,0f9h,0fah,003h,000h,0fch,0ebh,0ffh,0f8h,002h,08eh	; aad8  ... .!..........
	defb 017h,017h,019h,019h,01ah,01ah,020h,020h,022h,022h,024h,024h,025h,025h,024h,024h	; aae8  ......  ""$$%%$$
	defb 017h,017h,019h,019h,01ah,01ah,020h,020h,022h,022h,024h,0f6h,000h,017h,024h,086h	; aaf8  ......  ""$...$.
	defb 017h,087h,01ah,086h,020h,087h,021h,086h,022h,087h,020h,086h,01ah,0f9h,0fbh,0f0h	; ab08  .... .!.". .....
	defb 000h,0f1h,004h,0fdh,001h,0feh,000h,082h,00ch,0f0h,006h,0f2h,006h,0fah,0a5h,000h	; ab18  ................
	defb 091h,040h,094h,041h,0f2h,007h,0fah,09ch,000h,0f6h,000h,01bh,040h,0fah,085h,000h	; ab28  .@.A........@...
	defb 0fah,082h,000h,0f8h,002h,0f0h,003h,0f2h,004h,08eh,032h,037h,042h,0f0h,005h,094h	; ab38  ..........27B...
	defb 041h,0f0h,004h,091h,042h,0f9h,0f0h,003h,08eh,032h,037h,042h,0f0h,004h,090h,045h	; ab48  A...B....27B...E
	defb 044h,043h,045h,044h,043h,0f0h,000h,089h,0f8h,003h,045h,044h,043h,0f9h,0f0h,003h	; ab58  DCEDC.....EDC...
	defb 08eh,04ah,0f0h,009h,0f6h,000h,0e1h,047h,0f0h,007h,0f2h,004h,091h,037h,097h,03ah	; ab68  .J.....G.....7.:
	defb 08eh,00ch,037h,03ah,037h,035h,092h,037h,08eh,00ch,00ch,037h,03ah,037h,03ah,037h	; ab78  ..7:75.7...7:7:7
	defb 035h,037h,03ah,037h,03ah,094h,041h,091h,037h,097h,03ah,08eh,00ch,037h,03ah,037h	; ab88  57:7:.A.7.:..7:7
	defb 035h,092h,037h,08eh,00ch,00ch,037h,03ah,037h,03ah,037h,035h,037h,087h,040h,086h	; ab98  5.7...7:7:757.@.
	defb 042h,087h,041h,086h,040h,08eh,03ah,092h,037h,08eh,00ch,0f0h,00bh,0feh,011h,0fah	; aba8  B.A.@.:.7.......
	defb 02bh,0ffh,0fch,060h,0ffh,0f0h,003h,0f2h,004h,08eh,032h,033h,032h,03ah,0f0h,009h	; abb8  +..`......232:..
	defb 0f6h,000h,0b4h,037h,0fbh,091h,037h,03ah,040h,08eh,041h,091h,037h,03ah,0fbh,0f0h	; abc8  ...7..7:@.A.7:..
	defb 014h,0f1h,000h,080h,0fah,04bh,000h,0fah,076h,000h,0fah,05ch,000h,0fah,070h,000h	; abd8  .....K..v..\..p.
	defb 0fah,084h,000h,0fah,06ah,000h,0f8h,003h,0fah,04eh,000h,0fah,062h,000h,0f9h,0fah	; abe8  ....j....N..b...
	defb 075h,000h,0fah,05bh,000h,0f8h,003h,0fah,03fh,000h,0fah,053h,000h,0f9h,0fah,066h	; abf8  u..[....?..S...f
	defb 000h,0fah,04ch,000h,0f8h,002h,0fah,030h,000h,0fah,044h,000h,0f9h,0fah,057h,000h	; ac08  ..L....0..D...W.
	defb 0fah,03dh,000h,0fah,023h,000h,0fah,037h,000h,0fah,04bh,000h,0fah,031h,000h,0fch	; ac18  .=..#..7..K..1..
	defb 0b2h,0ffh,080h,0f2h,004h,0f5h,000h,004h,0f2h,008h,0f5h,000h,003h,0f2h,00ah,0f5h	; ac28  ................
	defb 000h,003h,084h,0f2h,00fh,0f5h,000h,000h,0fbh,080h,0f2h,005h,0f5h,000h,003h,0f2h	; ac38  ................
	defb 00ah,0f5h,000h,002h,0f2h,00ch,0f5h,000h,001h,084h,0f2h,00fh,0f5h,000h,000h,0fbh	; ac48  ................
	defb 080h,0f2h,006h,0f5h,000h,003h,0f2h,00ah,0f5h,000h,002h,0f2h,00ch,0f5h,000h,001h	; ac58  ................
	defb 083h,0f2h,00fh,0f5h,000h,000h,0fbh,080h,0f2h,002h,0f5h,000h,003h,0f2h,008h,0f5h	; ac68  ................
	defb 000h,002h,0f2h,00ah,0f5h,000h,001h,084h,0f2h,00fh,0f5h,000h,000h,0fbh,0f0h,00bh	; ac78  ................
	defb 0f1h,004h,0feh,007h,0f2h,004h,08eh,0f8h,00ah,010h,010h,013h,015h,017h,017h,019h	; ac88  ................
	defb 01ah,010h,010h,013h,015h,00ch,017h,019h,01ah,0f9h,0f8h,002h,08eh,020h,020h,01ah	; ac98  .............  .
	defb 01ah,019h,019h,017h,017h,015h,015h,013h,013h,00ch,087h,010h,086h,013h,087h,015h	; aca8  ................
	defb 086h,017h,087h,015h,086h,013h,08eh,020h,020h,01ah,01ah,019h,019h,017h,017h,015h	; acb8  .......  .......
	defb 015h,013h,013h,00ch,012h,016h,019h,0f9h,0f8h,008h,011h,011h,014h,015h,018h,018h	; acc8  ................
	defb 01ah,01bh,0f9h,0fch,0b0h,0ffh,0f0h,000h,0f1h,006h,0feh,007h,0f2h,00fh,0f6h,001h	; acd8  ................
	defb 0e0h,00ch,0fah,01fh,000h,0fah,01ch,000h,0fah,047h,000h,0f0h,003h,08eh,03ah,040h	; ace8  .........G....:@
	defb 0fah,03fh,000h,091h,00ch,0fah,068h,000h,0fah,065h,000h,0fah,092h,000h,0fah,0a1h	; acf8  .?....h..e......
	defb 000h,0fch,0dah,0ffh,0f0h,013h,0f2h,004h,08eh,00ch,091h,040h,03ah,039h,0f0h,003h	; ad08  ...........@:9..
	defb 08eh,037h,039h,037h,039h,0f0h,013h,094h,037h,0f0h,003h,08eh,039h,0f0h,013h,091h	; ad18  .7979...7...9...
	defb 03ah,040h,03ah,039h,0f0h,003h,08eh,037h,039h,037h,033h,0f0h,004h,092h,030h,08eh	; ad28  :@:9...7973...0.
	defb 00ch,0fbh,0f0h,00ch,0f2h,004h,08eh,00ch,045h,087h,00ch,08eh,045h,086h,00ch,0f8h	; ad38  ........E...E...
	defb 003h,091h,045h,08eh,043h,040h,0f9h,08eh,00ch,045h,087h,00ch,08eh,045h,086h,00ch	; ad48  ..E.C@...E...E..
	defb 091h,045h,08eh,043h,040h,089h,045h,043h,040h,08eh,043h,091h,040h,08eh,00ch,0fbh	; ad58  .E.C@.EC@.C.@...
	defb 0f0h,003h,0f2h,005h,08eh,040h,040h,03ah,03ah,039h,039h,037h,037h,035h,035h,033h	; ad68  .....@@::9977553
	defb 033h,00ch,087h,030h,086h,033h,087h,035h,086h,037h,087h,035h,086h,033h,08eh,050h	; ad78  3..0.3.5.7.5.3.P
	defb 050h,04ah,04ah,049h,049h,047h,047h,045h,045h,043h,043h,00ch,042h,046h,049h,0fbh	; ad88  PJJIIGGEECC.BFI.
	defb 0f0h,00ch,0f8h,008h,08eh,031h,087h,041h,086h,034h,08eh,03bh,087h,035h,086h,038h	; ad98  .....1.A.4.;.5.8
	defb 0f9h,0fbh,089h,0f8h,004h,038h,03bh,038h,03bh,038h,03bh,041h,044h,041h,044h,041h	; ada8  .....8;8;8;ADADA
	defb 044h,0f9h,0fbh,0f0h,014h,0f1h,000h,0f8h,002h,0fah,07dh,0feh,0fah,091h,0feh,0f9h	; adb8  D.........}.....
	defb 0fah,0a4h,0feh,0fah,08ah,0feh,0fah,070h,0feh,0fah,084h,0feh,0fch,0e8h,0ffh,0f0h	; adc8  .......p........
	defb 010h,0f1h,008h,0f8h,002h,0fah,019h,000h,0fah,037h,000h,0f9h,0f8h,010h,0fah,010h	; add8  .........7......
	defb 000h,0f9h,0f8h,004h,0fah,04ch,000h,0f9h,0f8h,008h,0fah,004h,000h,0f9h,0fch,0e2h	; ade8  .....L..........
	defb 0ffh,08eh,0f2h,004h,020h,0f2h,005h,030h,0f2h,004h,01ah,087h,0f2h,005h,02ah,08eh	; adf8  .... ..0......*.
	defb 0f2h,004h,019h,0f2h,005h,029h,086h,0f2h,004h,01ah,08eh,0f2h,005h,02ah,0f2h,004h	; ae08  .....).......*..
	defb 01ah,0fbh,08eh,0f2h,004h,020h,0f2h,005h,030h,0f2h,004h,01ah,087h,0f2h,005h,02ah	; ae18  ..... ..0......*
	defb 08eh,0f2h,004h,01ah,086h,00ch,0f2h,005h,087h,027h,086h,029h,08eh,02ah,087h,029h	; ae28  .........'.).*.)
	defb 086h,027h,0fbh,0f2h,004h,08eh,020h,087h,024h,086h,01ah,08eh,020h,087h,024h,086h	; ae38  .'.... .$... .$.
	defb 01ah,08eh,020h,087h,024h,086h,01ah,087h,01ah,086h,020h,087h,023h,086h,024h,0fbh	; ae48  .. .$..... .#.$.
	defb 0f0h,000h,0f1h,005h,0f8h,002h,0fah,034h,000h,0f9h,0f8h,002h,0fah,052h,000h,0fah	; ae58  .......4.....R..
	defb 05fh,000h,0fah,04ch,000h,0fah,062h,000h,0fah,046h,000h,0fah,053h,000h,0fah,070h	; ae68  _..L..b..F..S..p
	defb 000h,0f9h,0fah,088h,000h,0fah,085h,000h,0fah,082h,000h,0fah,07fh,000h,0fah,092h	; ae78  ................
	defb 000h,0fah,0a6h,000h,0fah,08ch,000h,0fah,0b4h,000h,0fch,0c7h,0ffh,0f0h,003h,0f2h	; ae88  ................
	defb 004h,08eh,040h,040h,03ah,087h,03ah,08eh,040h,040h,086h,040h,08eh,044h,044h,08eh	; ae98  ..@@:.:.@@.@.DD.
	defb 040h,040h,03ah,040h,08eh,00ch,087h,037h,086h,039h,08eh,03ah,087h,039h,086h,037h	; aea8  @@:@...7.9.:.9.7
	defb 0fbh,0f0h,00fh,0f2h,004h,091h,034h,037h,0f0h,011h,08eh,039h,091h,040h,08eh,039h	; aeb8  ......47...9.@.9
	defb 0fbh,0f0h,00fh,091h,037h,0f2h,005h,097h,034h,0fbh,0f0h,00fh,092h,0f2h,005h,037h	; aec8  ....7...4......7
	defb 0f0h,010h,0f2h,004h,08eh,00ch,087h,037h,086h,039h,08eh,03ah,087h,039h,086h,037h	; aed8  .......7.9.:.9.7
	defb 0fbh,0f0h,00fh,0f2h,004h,091h,034h,037h,0f0h,011h,090h,034h,089h,032h,087h,034h	; aee8  ......47...4.2.4
	defb 086h,032h,087h,034h,086h,032h,0f0h,00fh,0f2h,005h,096h,030h,0fbh,0f0h,010h,0f2h	; aef8  .2.4.2.....0....
	defb 004h,0f8h,003h,08eh,00ch,087h,040h,086h,03ah,0f9h,087h,03ah,086h,040h,087h,043h	; af08  ......@.:..:.@.C
	defb 086h,044h,0fbh,0f0h,00fh,0f2h,004h,090h,040h,042h,044h,045h,047h,045h,091h,044h	; af18  .D......@BDEGE.D
	defb 097h,040h,090h,040h,042h,044h,045h,044h,042h,0fbh,0f0h,00fh,0f2h,004h,092h,0f2h	; af28  .@.@BDEDB.......
	defb 004h,040h,0f0h,011h,08eh,00ch,087h,040h,086h,03ah,08eh,039h,037h,0fbh,0f0h,00fh	; af38  .@.....@.:.97...
	defb 0f2h,005h,096h,040h,0fbh,0f0h,014h,0f1h,000h,0f2h,00fh,080h,0f5h,000h,000h,0ffh	; af48  ...@............
	defb 0f0h,010h,0f1h,005h,0feh,005h,0f2h,004h,087h,0f8h,003h,014h,024h,013h,023h,012h	; af58  ............$.#.
	defb 022h,011h,021h,010h,020h,00bh,01bh,00ah,01ah,00bh,01bh,010h,020h,011h,021h,012h	; af68  ".!. ....... .!.
	defb 022h,013h,023h,0f9h,0f8h,002h,014h,024h,013h,023h,012h,022h,011h,021h,012h,022h	; af78  ".#....$.#.".!."
	defb 013h,023h,0f9h,0fch,0d3h,0ffh,0f0h,003h,0f1h,005h,0feh,005h,0f2h,005h,08fh,0f8h	; af88  .#..............
	defb 003h,034h,033h,032h,031h,030h,02bh,02ah,02bh,030h,031h,032h,033h,0f9h,0f8h,002h	; af98  .43210+*+0123...
	defb 034h,033h,032h,031h,032h,033h,0f9h,0fch,0e5h,0ffh,0f0h,014h,0f1h,000h,0f2h,00fh	; afa8  432123..........
	defb 080h,0f5h,000h,000h,0ffh,0f0h,006h,0f1h,001h,0feh,002h,0f2h,004h,089h,0f8h,002h	; afb8  ................
	defb 030h,033h,037h,040h,043h,047h,050h,047h,043h,040h,037h,033h,0f9h,0f8h,002h,030h	; afc8  037@CGPGC@73...0
	defb 035h,039h,040h,045h,049h,050h,049h,045h,040h,039h,035h,0f9h,0f8h,002h,032h,035h	; afd8  59@EIPIE@95...25
	defb 039h,042h,045h,049h,052h,049h,045h,042h,039h,035h,0f9h,0f8h,002h,034h,038h,03bh	; afe8  9BEIRIEB95...48;
	defb 044h,048h,04bh,054h,04bh,048h,044h,03bh,038h,0f9h,0f8h,002h,035h,039h,040h,045h	; aff8  DHKTKHD;8...59@E
	defb 049h,050h,055h,050h,049h,045h,040h,039h,0f9h,0f8h,002h,034h,037h,03bh,044h,047h	; b008  IPUPIE@9...47;DG
	defb 04bh,054h,04bh,047h,044h,03bh,037h,0f9h,0f8h,002h,032h,036h,039h,042h,046h,049h	; b018  KTKGD;7...269BFI
	defb 052h,049h,046h,042h,039h,036h,0f9h,0f8h,002h,031h,035h,038h,041h,045h,048h,051h	; b028  RIFB96...158AEHQ
	defb 048h,045h,041h,038h,035h,0f9h,0fch,085h,0ffh,0f0h,00dh,0f1h,007h,0feh,002h,0f2h	; b038  HEA85...........
	defb 003h,089h,017h,020h,023h,096h,027h,091h,020h,023h,027h,095h,029h,089h,025h,095h	; b048  ... #.'. #'.).%.
	defb 025h,089h,020h,095h,020h,089h,019h,095h,019h,089h,015h,089h,019h,022h,025h,096h	; b058  %. . ........"%.
	defb 029h,091h,022h,025h,029h,095h,02bh,089h,028h,095h,028h,089h,024h,095h,024h,089h	; b068  )."%).+.(.(.$.$.
	defb 01bh,095h,01bh,089h,018h,089h,020h,025h,029h,096h,030h,091h,025h,029h,030h,089h	; b078  ...... %).0.%)0.
	defb 01bh,024h,027h,096h,02bh,091h,024h,027h,02bh,089h,019h,022h,026h,096h,029h,091h	; b088  .$'.+.$'+.."&.).
	defb 022h,026h,029h,089h,018h,021h,025h,097h,028h,090h,021h,025h,028h,021h,025h,028h	; b098  "&)..!%.(.!%(!%(
	defb 0fch,09eh,0ffh,0f0h,014h,0f1h,000h,0f2h,00fh,080h,0f5h,000h,000h,0ffh,0f0h,00ah	; b0a8  ................
	defb 0f1h,004h,0feh,0fbh,0f2h,005h,0f6h,000h,0b4h,057h,060h,059h,05bh,054h,055h,054h	; b0b8  .........W`Y[TUT
	defb 052h,0fch,0f5h,0ffh,0f0h,00ah,0f1h,004h,0feh,0fbh,0f2h,005h,0f6h,000h,02dh,00ch	; b0c8  R.............-.
	defb 0f6h,000h,0b4h,054h,057h,055h,057h,049h,052h,050h,04bh,0fch,0f5h,0ffh,0f0h,014h	; b0d8  ...TWUWIRPK.....
	defb 0f1h,000h,0f2h,00fh,080h,0f5h,000h,000h,0ffh,0f0h,002h,0f1h,003h,0feh,004h,0f2h	; b0e8  ................
	defb 005h,08fh,017h,087h,017h,017h,0fch,0f8h,0ffh,0f0h,007h,0f1h,003h,0feh,004h,0fdh	; b0f8  ................
	defb 001h,0f6h,000h,040h,0f2h,005h,027h,029h,02ah,032h,034h,030h,033h,00ch,027h,029h	; b108  ...@..')*2403.')
	defb 02ah,032h,034h,030h,032h,02ah,0fch,0edh,0ffh,0f0h,014h,0f1h,000h,0f2h,00fh,080h	; b118  *2402*..........
	defb 0f5h,000h,000h,0ffh,0f0h,00bh,0f1h,008h,0feh,0f8h,0f2h,004h,0fah,09dh,000h,0fah	; b128  ................
	defb 015h,000h,0fah,012h,000h,0f8h,002h,0fah,0e5h,000h,0fah,0fbh,000h,0fah,0dfh,000h	; b138  ................
	defb 0fah,0feh,000h,0f9h,0fch,0e8h,0ffh,0f8h,003h,08eh,025h,087h,02ah,086h,030h,0f9h	; b148  ..........%.*.0.
	defb 087h,025h,086h,035h,087h,02ah,086h,030h,0f8h,002h,08eh,025h,087h,02ah,086h,030h	; b158  .%.5.*.0...%.*.0
	defb 0f9h,084h,029h,02ah,030h,02ah,029h,027h,025h,027h,029h,027h,025h,023h,0fbh	; b168  ..)*0*)'%')'%#.

; ----------------------------------------------------------------------
; DATOS musica_sin_leer_B177: 1 byte(s) entre dos voces que ninguna lee: la de
;   delante acaba en EF antes
;   0xb177..0xb178  (1 bytes)
DATA_musica_sin_leer_B177:
	defb 0fbh	; b177

; ----------------------------------------------------------------------
; DATOS musica_voces_B178: Las listas de voces de las canciones y sus voces:
;   notas, duraciones y ordenes E0-EF (tools/formatos.py cancion y voz las
;   recorren como p03:A02A y p03:A0D2)
;   0xb178..0xb69c  (1316 bytes)
DATA_musica_voces_B178:
	defb 0f0h,00bh,0f1h,005h,0feh,004h,0f2h,004h,0fah,051h,000h,0f8h,002h,0fah,01ch,000h	; b178  .........Q......
	defb 0fah,02ah,000h,0fah,016h,000h,0fah,035h,000h,0f9h,0f8h,002h,0fah,090h,000h,0fah	; b188  .*.....5........
	defb 0a6h,000h,0fah,08ah,000h,0fah,0a9h,000h,0f9h,0fch,0dfh,0ffh,087h,00ch,086h,025h	; b198  ...............%
	defb 087h,02ah,086h,030h,087h,035h,086h,030h,087h,02ah,086h,025h,0fbh,087h,033h,086h	; b1a8  .*.0.5.0.*.%..3.
	defb 032h,087h,030h,086h,02ah,087h,033h,086h,032h,087h,030h,086h,025h,0fbh,084h,029h	; b1b8  2.0.*.3.2.0.%..)
	defb 02ah,030h,02ah,029h,027h,025h,027h,029h,027h,025h,023h,0fbh,08eh,025h,025h,023h	; b1c8  *0*)'%')'%#..%%#
	defb 087h,023h,08eh,025h,025h,086h,025h,087h,028h,086h,029h,087h,028h,086h,029h,08eh	; b1d8  .#.%%.%.(.).(.).
	defb 025h,025h,023h,025h,087h,00ch,086h,020h,087h,022h,086h,023h,083h,028h,029h,086h	; b1e8  %%#%... .".#.().
	defb 025h,087h,020h,086h,01ah,08eh,029h,029h,027h,087h,027h,08eh,029h,029h,086h,029h	; b1f8  %. ...))'.'.)).)
	defb 087h,02bh,086h,030h,087h,02bh,086h,030h,08eh,029h,029h,027h,029h,087h,00ch,086h	; b208  .+.0.+.0.))')...
	defb 020h,087h,022h,086h,023h,083h,028h,029h,086h,025h,087h,030h,086h,02ah,0fbh,087h	; b218   .".#.().%.0.*..
	defb 020h,086h,030h,087h,023h,086h,027h,087h,02ah,086h,03ah,087h,029h,086h,025h,087h	; b228   .0.#.'.*.:.).%.
	defb 028h,086h,038h,087h,027h,086h,023h,0fbh,086h,033h,086h,029h,087h,025h,086h,029h	; b238  (.8.'.#..3.).%.)
	defb 0fbh,084h,021h,025h,028h,023h,028h,02ah,0fbh,0f0h,014h,0f1h,000h,0f2h,00fh,080h	; b248  ..!%(#(*........
	defb 0f5h,000h,000h,0ffh,0f0h,002h,0f1h,001h,0f2h,004h,089h,040h,044h,047h,04bh,0ffh	; b258  ...........@DGK.
	defb 0f0h,002h,0f1h,001h,0f2h,004h,084h,00ch,089h,042h,045h,049h,090h,050h,0ffh,0f0h	; b268  .........BEI.P..
	defb 014h,0f1h,000h,0f2h,00fh,080h,0f5h,000h,000h,0ffh,0f0h,014h,0f1h,001h,083h,0f2h	; b278  ................
	defb 002h,032h,0f2h,003h,035h,0f2h,004h,039h,0f2h,005h,040h,0f2h,006h,044h,0ffh,0f0h	; b288  .2..5..9..@..D..
	defb 002h,0f1h,001h,0f2h,004h,0fah,01dh,000h,0ffh,0f0h,002h,0f1h,001h,0feh,00ch,0f2h	; b298  ................
	defb 004h,081h,00ch,0fah,00fh,000h,0ffh,0f0h,002h,0f1h,001h,0feh,018h,0f2h,004h,083h	; b2a8  ................
	defb 00ch,0fah,001h,000h,0ffh,091h,020h,089h,023h,090h,026h,027h,089h,028h,02ah,028h	; b2b8  ...... .#.&'.(*(
	defb 02ah,092h,027h,0fbh,0f0h,010h,0f1h,002h,0feh,000h,0f2h,004h,089h,0f8h,004h,020h	; b2c8  *.'............
	defb 01ah,020h,024h,0f9h,0f8h,004h,020h,01ah,020h,025h,0f9h,0f8h,004h,020h,01ah,020h	; b2d8  . $... . %... .
	defb 027h,0f9h,0f8h,004h,021h,020h,021h,028h,0f9h,0f8h,004h,023h,021h,023h,02ah,0f9h	; b2e8  '...! !(...#!#*.
	defb 0f8h,004h,021h,020h,021h,028h,0f9h,0f8h,004h,020h,01ah,020h,027h,0f9h,0f8h,004h	; b2f8  ..! !(... . '...
	defb 020h,01ah,020h,025h,0f9h,0fch,0c5h,0ffh,0f0h,00ah,0f1h,000h,0feh,00ch,0fdh,001h	; b308   . %............
	defb 0f2h,004h,096h,034h,089h,030h,02ah,030h,034h,096h,035h,089h,030h,02ah,030h,035h	; b318  ...4.0*04.5.0*05
	defb 096h,037h,089h,030h,02ah,030h,037h,096h,038h,089h,031h,030h,031h,038h,096h,03ah	; b328  .7.0*07.8.1018.:
	defb 089h,033h,031h,033h,03ah,096h,038h,089h,031h,030h,031h,038h,096h,037h,089h,030h	; b338  .313:.8.1018.7.0
	defb 02ah,030h,037h,096h,035h,089h,030h,02ah,030h,035h,0fch,0c5h,0ffh,0f0h,010h,0f1h	; b348  *07.5.0*05......
	defb 000h,0feh,000h,0f2h,007h,084h,0f8h,008h,050h,054h,060h,064h,0f9h,0f8h,008h,050h	; b358  ........PT`d...P
	defb 055h,060h,065h,0f9h,0f8h,008h,050h,057h,060h,067h,0f9h,0f8h,008h,051h,058h,061h	; b368  U`e...PW`g...QXa
	defb 068h,0f9h,0f8h,008h,053h,05ah,063h,06ah,0f9h,0f8h,008h,051h,058h,061h,068h,0f9h	; b378  h...SZcj...QXah.
	defb 0f8h,008h,050h,057h,060h,067h,0f9h,0f8h,008h,050h,055h,060h,065h,0f9h,0fch,0c5h	; b388  ..PW`g...PU`e...
	defb 0ffh,0f0h,012h,0f1h,000h,0f2h,002h,087h,0f5h,000h,007h,0ffh,0f0h,012h,0f1h,000h	; b398  ................
	defb 0f2h,000h,08eh,0f5h,000h,00ah,0ffh,0f0h,012h,0f1h,000h,080h,0f2h,006h,0f5h,000h	; b3a8  ................
	defb 003h,0f2h,005h,0f5h,000h,003h,0f2h,004h,0f5h,000h,003h,0f2h,003h,0f5h,000h,003h	; b3b8  ................
	defb 0f2h,002h,0f5h,000h,003h,0f2h,003h,0f5h,000h,003h,0f2h,004h,0f5h,000h,003h,0f2h	; b3c8  ................
	defb 005h,0f5h,000h,003h,0ffh,0f0h,012h,0f1h,000h,080h,0f2h,007h,031h,0f2h,006h,032h	; b3d8  ............1..2
	defb 0f2h,005h,033h,0f2h,004h,034h,0f2h,003h,035h,0f2h,002h,034h,081h,0f2h,001h,027h	; b3e8  ..3..4..5..4...'
	defb 037h,026h,036h,0f2h,002h,027h,037h,026h,036h,0f2h,003h,027h,037h,026h,036h,0f2h	; b3f8  7&6..'7&6..'7&6.
	defb 004h,027h,037h,026h,036h,0f2h,005h,027h,037h,026h,036h,0ffh,0f0h,000h,0f1h,000h	; b408  .'7&6..'7&6.....
	defb 081h,0f2h,002h,030h,037h,040h,047h,0f2h,004h,050h,057h,060h,067h,0ffh,0f0h,012h	; b418  ...07@G..PW`g...
	defb 0f1h,000h,080h,0f2h,000h,040h,0f2h,001h,041h,0f2h,003h,050h,0f2h,004h,051h,0ffh	; b428  .....@..A..P..Q.
	defb 0f0h,012h,0f1h,000h,080h,0f2h,000h,023h,024h,0f2h,002h,033h,034h,0f2h,004h,043h	; b438  .......#$..34..C
	defb 044h,0ffh,0f0h,012h,0f1h,000h,080h,0f2h,000h,030h,037h,0f2h,001h,02bh,036h,0f2h	; b448  D........07..+6.
	defb 002h,02ah,035h,0f2h,003h,029h,034h,0f2h,004h,028h,033h,0f2h,005h,027h,032h,0f2h	; b458  .*5..)4..(3..'2.
	defb 006h,026h,031h,0f2h,007h,025h,030h,0f2h,008h,024h,02bh,0ffh,0f0h,012h,0f1h,000h	; b468  .&1..%0..$+.....
	defb 080h,0f2h,002h,0f5h,000h,006h,0f5h,000h,005h,0f2h,003h,0f5h,000h,005h,0f5h,000h	; b478  ................
	defb 004h,0f2h,004h,0f5h,000h,004h,0f5h,000h,003h,0f2h,005h,0f5h,000h,003h,0f5h,000h	; b488  ................
	defb 002h,0f2h,006h,0f5h,000h,002h,0f5h,000h,001h,0f2h,007h,0f5h,000h,001h,0f5h,000h	; b498  ................
	defb 000h,0ffh,0f0h,012h,0f1h,000h,080h,0f2h,000h,023h,033h,043h,053h,0f2h,004h,023h	; b4a8  .........#3CS..#
	defb 033h,043h,053h,0f2h,008h,023h,033h,043h,053h,0ffh,0f0h,012h,0f1h,000h,0f2h,000h	; b4b8  3CS..#3CS.......
	defb 08bh,0f5h,000h,00ah,0ffh,0f0h,012h,0f1h,000h,080h,0f2h,000h,031h,033h,031h,033h	; b4c8  ............1313
	defb 041h,043h,041h,043h,0f2h,002h,053h,043h,033h,023h,021h,023h,021h,023h,0f2h,004h	; b4d8  ACAC..SC3#!#!#..
	defb 051h,0f2h,005h,053h,0f2h,006h,051h,0f2h,007h,053h,0f2h,008h,051h,0f2h,009h,053h	; b4e8  Q..S..Q..S..Q..S
	defb 0f2h,00ah,051h,0f2h,00bh,053h,0ffh,0f0h,012h,0f1h,000h,0f2h,002h,080h,0f8h,004h	; b4f8  ..Q..S..........
	defb 0f5h,000h,00dh,0f5h,000h,00fh,0f9h,0f2h,003h,0f8h,004h,0f5h,000h,00ah,0f5h,000h	; b508  ................
	defb 00dh,0f9h,0f2h,004h,0f5h,000h,00ch,0f5h,000h,00bh,0f5h,000h,00ah,0f5h,000h,009h	; b518  ................
	defb 0f2h,005h,0f5h,000h,008h,0f5h,000h,007h,0f5h,000h,006h,0f5h,000h,005h,0ffh,0f0h	; b528  ................
	defb 012h,0f1h,000h,080h,0f2h,003h,048h,044h,040h,038h,0f2h,004h,034h,030h,028h,024h	; b538  ......HD@8..40($
	defb 0ffh,0f0h,012h,0f1h,000h,080h,0f2h,000h,030h,037h,0f2h,001h,031h,038h,0f2h,002h	; b548  ........07..18..
	defb 032h,039h,0f2h,003h,033h,03ah,0f2h,004h,034h,03bh,0f2h,005h,035h,040h,0f2h,006h	; b558  29..3:..4;..5@..
	defb 036h,041h,0f2h,007h,037h,042h,0ffh,0f0h,012h,0f1h,000h,0f2h,000h,08fh,0f5h,000h	; b568  6A..7B..........
	defb 005h,0ffh,0f0h,012h,0f1h,000h,0fah,00bh,000h,0ffh,0f0h,012h,0f1h,000h,0fdh,002h	; b578  ................
	defb 0fah,001h,000h,0ffh,080h,0f2h,000h,01bh,020h,01bh,020h,0f2h,001h,023h,022h,021h	; b588  ........ . ..#"!
	defb 020h,0f2h,002h,043h,042h,0f2h,003h,041h,040h,0f2h,004h,033h,032h,0f2h,005h,031h	; b598   ..CB..A@..32..1
	defb 030h,0f2h,006h,023h,022h,0f2h,007h,021h,020h,0fbh,0f0h,012h,0f1h,000h,0f2h,000h	; b5a8  0..#"..! .......
	defb 080h,0f5h,000h,00fh,0f5h,000h,00eh,08dh,0f5h,000h,00dh,0ffh,0f0h,00dh,0f1h,001h	; b5b8  ................
	defb 0f2h,003h,091h,036h,040h,046h,050h,090h,00ch,092h,0f2h,005h,032h,040h,030h,03bh	; b5c8  ...6@FP.....2@0;
	defb 02bh,039h,029h,037h,0fch,0f5h,0ffh,0f0h,00dh,0f1h,001h,0f2h,003h,089h,00ch,091h	; b5d8  +9)7............
	defb 038h,042h,048h,052h,089h,00ch,090h,00ch,092h,0f2h,005h,035h,039h,034h,037h,032h	; b5e8  8BHR.......59472
	defb 035h,030h,034h,0fch,0f5h,0ffh,0f0h,00dh,0f1h,001h,0f2h,003h,090h,00ch,091h,03ah	; b5f8  504............:
	defb 044h,04ah,054h,090h,00ch,00ch,092h,0f2h,005h,039h,035h,037h,034h,035h,032h,034h	; b608  DJT......9574524
	defb 030h,0fch,0f5h,0ffh,0f0h,014h,0f1h,000h,0f2h,00fh,080h,00ch,0ffh,0f0h,014h,0f1h	; b618  0...............
	defb 000h,0f2h,00fh,080h,00ch,0ffh,0f0h,014h,0f1h,000h,0f2h,00fh,080h,0f5h,000h,000h	; b628  ................
	defb 0ffh,0f0h,016h,0f1h,000h,0f2h,004h,08fh,0fdh,000h,039h,0fdh,001h,039h,0fdh,002h	; b638  ..........9..9..
	defb 039h,0fdh,003h,039h,0fch,0f1h,0ffh,0f0h,016h,0f1h,000h,0fdh,0fdh,0f2h,004h,087h	; b648  9..9............
	defb 00ch,08fh,0fdh,002h,039h,0fdh,003h,039h,0fdh,004h,039h,0fdh,005h,039h,0fch,0f1h	; b658  ....9..9..9..9..
	defb 0ffh,0f0h,014h,0f1h,000h,080h,0f2h,000h,009h,0f2h,001h,009h,0f2h,002h,009h,0f2h	; b668  ................
	defb 003h,009h,0f2h,004h,009h,0f2h,005h,009h,0f2h,006h,009h,0f2h,007h,009h,0f2h,008h	; b678  ................
	defb 009h,0f2h,009h,009h,0f2h,00ah,009h,0f2h,00bh,009h,0f2h,00ch,009h,0f2h,00dh,009h	; b688  ................
	defb 0f2h,00eh,009h,0ffh	; b698

; ----------------------------------------------------------------------
; DATOS musica_duraciones: Las duraciones de los bytes 80-A5 (p03:A234)
;   0xb69c..0xb6c2  (38 bytes)
DATA_musica_duraciones:
	defb 001h,002h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh,010h	; b69c  ................
	defb 014h,01eh,03ch,028h,02dh,032h,078h,05ah,0a0h,050h,015h,01ch,038h,01bh,015h,01eh	; b6ac  ..<(-2xZ.P..8...
	defb 05ah,00eh,023h,02ah,01ch,038h	; b6bc

; ----------------------------------------------------------------------
; DATOS musica_env_tono: Las 8 envolventes de tono (p03:A3F2)
;   0xb6c2..0xb6d2  (16 bytes)
DATA_musica_env_tono:
	defb 0d2h,0b6h,0f2h,0b6h,0feh,0b6h,00ah,0b7h,03ch,0b7h,066h,0b7h,06eh,0b7h,098h,0b7h	; b6c2  ........<.f.n...

; ----------------------------------------------------------------------
; DATOS musica_env_tono_datos: Sus datos: tiempo y ajuste, por parejas
;   (p03:A421)
;   0xb6d2..0xb7b8  (230 bytes)
DATA_musica_env_tono_datos:
	defb 005h,0ffh,005h,000h,005h,001h,005h,000h,005h,0ffh,005h,000h,005h,001h,005h,000h	; b6d2  ................
	defb 005h,0ffh,005h,000h,005h,001h,005h,000h,005h,0ffh,005h,000h,005h,001h,005h,000h	; b6e2  ................
	defb 001h,0fbh,001h,0fch,001h,0fdh,001h,0feh,001h,0ffh,0ffh,000h,001h,005h,001h,004h	; b6f2  ................
	defb 001h,003h,001h,002h,001h,001h,0ffh,000h,005h,000h,005h,001h,005h,002h,005h,001h	; b702  ................
	defb 005h,000h,005h,0ffh,005h,0feh,005h,0ffh,005h,000h,005h,001h,005h,002h,005h,001h	; b712  ................
	defb 005h,000h,005h,0ffh,005h,0feh,005h,0ffh,00ah,000h,00ah,001h,00ah,002h,00ah,001h	; b722  ................
	defb 00ah,000h,00ah,0ffh,00ah,0feh,00ah,0ffh,0ffh,000h,014h,000h,014h,001h,014h,000h	; b732  ................
	defb 014h,001h,014h,000h,014h,001h,014h,000h,014h,001h,014h,000h,014h,001h,014h,000h	; b742  ................
	defb 014h,001h,014h,000h,014h,001h,014h,000h,014h,001h,014h,000h,014h,001h,014h,001h	; b752  ................
	defb 014h,001h,0ffh,000h,002h,001h,005h,000h,0ffh,001h,0ffh,001h,005h,004h,005h,003h	; b762  ................
	defb 005h,002h,005h,001h,005h,000h,00ah,0ffh,00ah,0feh,00ah,0fdh,00ah,0fch,00ah,0fdh	; b772  ................
	defb 00ah,0feh,00ah,0ffh,00ah,000h,00ah,001h,00ah,002h,00ah,003h,00ah,004h,00ah,003h	; b782  ................
	defb 00ah,002h,00ah,001h,0ffh,000h,001h,003h,001h,002h,001h,001h,001h,000h,001h,001h	; b792  ................
	defb 001h,002h,001h,003h,001h,002h,001h,001h,001h,000h,001h,001h,001h,002h,001h,003h	; b7a2  ................
	defb 001h,002h,001h,001h,0ffh,000h	; b7b2

; ----------------------------------------------------------------------
; DATOS musica_env_volumen: Las 22 envolventes de volumen (p03:A3DB)
;   0xb7b8..0xb7e4  (44 bytes)
DATA_musica_env_volumen:
	defb 0e4h,0b7h,0e8h,0b7h,006h,0b8h,010h,0b8h,020h,0b8h,030h,0b8h,050h,0b8h,070h,0b8h	; b7b8  ........ .0.P.p.
	defb 078h,0b8h,098h,0b8h,0c0h,0b8h,0cah,0b8h,0e2h,0b8h,01eh,0b9h,036h,0b9h,056h,0b9h	; b7c8  x...........6.V.
	defb 06eh,0b9h,08eh,0b9h,0aeh,0b9h,0bch,0b9h,0c2h,0b9h,0c8h,0b9h	; b7d8  n...........

; ----------------------------------------------------------------------
; DATOS musica_env_volumen_datos: Sus datos: el tiempo y luego volumen y
;   tiempo hasta un tiempo FF (p03:A406)
;   0xb7e4..0xb9e3  (511 bytes)
DATA_musica_env_volumen_datos:
	defb 0ffh,00fh,0ffh,000h,001h,00fh,002h,00eh,003h,00dh,004h,00ch,008h,00bh,00ch,00ah	; b7e4  ................
	defb 010h,009h,014h,008h,018h,007h,01ch,006h,020h,005h,024h,004h,028h,003h,02ch,002h	; b7f4  ........ .$.(.,.
	defb 0ffh,001h,001h,00eh,006h,00fh,001h,00dh,007h,00bh,0ffh,000h,005h,00fh,005h,00eh	; b804  ................
	defb 005h,00dh,005h,00ch,005h,00bh,005h,00ah,0ffh,009h,0ffh,000h,002h,00eh,002h,00dh	; b814  ................
	defb 002h,00ch,002h,00bh,008h,00ch,008h,00dh,008h,00eh,0ffh,00fh,002h,00fh,004h,00eh	; b824  ................
	defb 006h,00dh,008h,00ch,00ah,00bh,00ch,00ah,00eh,009h,010h,008h,012h,007h,014h,006h	; b834  ................
	defb 016h,005h,018h,004h,01ah,003h,01ch,002h,01eh,001h,0ffh,000h,001h,00ch,001h,00dh	; b844  ................
	defb 001h,00eh,001h,00fh,006h,00eh,00ah,00dh,00ah,00ch,00ah,00bh,00ah,00ah,00ah,009h	; b854  ................
	defb 00ah,008h,00ah,007h,00ah,006h,00ah,005h,00ah,004h,00ah,003h,001h,00ch,001h,00dh	; b864  ................
	defb 007h,00eh,0ffh,00dh,014h,00fh,014h,00eh,014h,00dh,014h,00ch,014h,00bh,014h,00ah	; b874  ................
	defb 014h,009h,014h,008h,014h,007h,014h,006h,014h,005h,014h,004h,014h,003h,014h,002h	; b884  ................
	defb 014h,001h,0ffh,000h,005h,00bh,005h,00ch,005h,00dh,005h,00eh,00ah,00fh,00fh,00eh	; b894  ................
	defb 014h,00dh,019h,00ch,01eh,00bh,01eh,00ah,01eh,009h,01eh,008h,01eh,007h,01eh,006h	; b8a4  ................
	defb 01eh,005h,01eh,004h,01eh,003h,01eh,002h,01eh,001h,0ffh,000h,001h,00eh,003h,00fh	; b8b4  ................
	defb 002h,00eh,002h,00dh,0ffh,00ah,001h,00ch,001h,00dh,006h,00eh,001h,00dh,001h,00ch	; b8c4  ................
	defb 005h,00bh,00eh,00ah,00eh,009h,00eh,008h,00eh,007h,00eh,006h,0ffh,005h,002h,00fh	; b8d4  ................
	defb 004h,00eh,004h,00dh,00ah,00ch,00ah,00bh,00ah,00ah,00ah,00bh,00ah,00ah,00ah,009h	; b8e4  ................
	defb 00ah,00ah,00ah,009h,00ah,008h,00ah,009h,00ah,008h,00ah,007h,00ah,008h,00ah,007h	; b8f4  ................
	defb 00ah,006h,00ah,007h,00ah,006h,00ah,005h,00ah,006h,00ah,005h,00ah,004h,00ah,005h	; b904  ................
	defb 00ah,004h,00ah,003h,00ah,004h,00ah,003h,0ffh,002h,00ah,00fh,00ah,00eh,00ah,00fh	; b914  ................
	defb 00ah,00eh,014h,00dh,014h,00ch,014h,00bh,014h,00ah,014h,009h,014h,008h,014h,007h	; b924  ................
	defb 0ffh,006h,001h,00dh,001h,00eh,00dh,00fh,00fh,00eh,00fh,00dh,00fh,00ch,00fh,00bh	; b934  ................
	defb 00fh,00ah,00fh,009h,00fh,008h,00fh,007h,00fh,006h,00fh,005h,00fh,004h,00fh,003h	; b944  ................
	defb 0ffh,002h,001h,00eh,001h,00fh,001h,00eh,002h,00dh,005h,00ch,005h,00bh,005h,00ah	; b954  ................
	defb 005h,009h,005h,008h,005h,007h,005h,006h,0ffh,005h,001h,00dh,001h,00eh,008h,00fh	; b964  ................
	defb 002h,00eh,002h,00dh,002h,00ch,002h,00bh,002h,00ah,002h,009h,002h,008h,002h,007h	; b974  ................
	defb 002h,006h,002h,005h,002h,004h,002h,003h,0ffh,002h,001h,00fh,001h,00eh,001h,00dh	; b984  ................
	defb 001h,00ch,001h,00bh,001h,00ah,001h,009h,001h,008h,001h,007h,001h,006h,001h,005h	; b994  ................
	defb 001h,004h,001h,003h,001h,002h,001h,001h,0ffh,000h,001h,00eh,006h,00fh,001h,00dh	; b9a4  ................
	defb 001h,00ch,001h,00bh,001h,00ah,0ffh,009h,0ffh,00fh,0ffh,00fh,0ffh,000h,001h,00fh	; b9b4  ................
	defb 0ffh,00eh,0ffh,000h,001h,00fh,001h,00dh,001h,00bh,001h,009h,001h,008h,001h,007h	; b9c4  ................
	defb 001h,006h,001h,005h,001h,004h,001h,003h,001h,002h,0ffh,001h,0ffh,0ffh,0ffh	; b9d4  ...............

; ----------------------------------------------------------------------
; DATOS relleno_final: FF hasta el final del banco: nada lo lee
;   0xb9e3..0xc000  (1565 bytes)
DATA_relleno_final:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9e3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; b9f3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; ba93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baa3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bab3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bac3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bad3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bae3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; baf3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bb93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bba3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbb3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbc3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbd3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbe3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bbf3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bc93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bca3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcb3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcc3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcd3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bce3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bcf3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bd93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bda3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdb3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdc3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdd3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bde3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bdf3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; be93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bea3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; beb3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bec3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bed3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bee3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bef3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf03  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf13  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf23  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf33  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf43  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf53  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf63  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf73  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf83  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bf93  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfa3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfb3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfc3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfd3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfe3  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bff3  .............
