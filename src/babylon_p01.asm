; ==========================================================================
; LUPIN III 2 - BABYLON NO OUGON DENSETSU - Toho (1988) - MSX2 - MegaROM de 128 KB (ASCII8) - banco 01 (en 0x6000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x06000


; ----------------------------------------------------------------------
; DATOS ld_bc_partido_fin: Los dos ceros del `ld bc,0` de p00:5FFF
;   0x6000..0x6002  (2 bytes)
DATA_ld_bc_partido_fin:
	defb 000h,000h	; 6000

; ======================================================================
; CODIGO 0x6002..0x61ed  (491 bytes)
; ======================================================================


L_6002:
	ld (0c100h),bc		;6002   ; Lupin donde cayo (C180), o en 0,0 en la fase 6 (el `ld bc,0` de p00:5FFF)
	xor a			;6006   ; C038 = C039 = C04D = 0
	ld (0c038h),a		;6007   ; (C038)
	ld (0c039h),a		;600a   ; (C039)
	ld (0c04dh),a		;600d   ; (C04D)
	ld iy,0c100h		;6010   ; IY = Lupin
	call coloca		;6014   ; sus sprites en su sitio
	ret			;6017

; ----------------------------------------------------------------------
; La celda: mientras corre C0A7 caen 8 cosas (el tipo 14h, una tras otra cada 18 cuadros de C0A5)
; desde arriba; las que salen por abajo vuelven a empezar. Acarreo si una toca a Lupin.
; ----------------------------------------------------------------------
celda_cae:
	ld bc,(0c0a7h)		;6018   ; se acabo el tiempo: nada (sin acarreo)
	ld a,c			;601c   ; BC = 0?
	or b			;601d
	ret z			;601e   ; si: nada
	ld iy,0c120h		;601f   ; desde C120
	ld a,002h		;6023   ; el hueco 2
	ld (0c039h),a		;6025   ; (C039)
	ld a,014h		;6028   ; el tipo 14h
	ld (0c038h),a		;602a   ; (C038)
	ld a,008h		;602d   ; 8 a la vez
celda_una:
	ld (0c005h),a		;602f   ; (C005: cuantas quedan)
	ld a,(iy+000h)		;6032   ; fuera: puede salir otra
	cp 0e0h		;6035   ; (Y = E0)
	jr z,celda_sale		;6037
	call celda_mueve		;6039   ; la mueve y mira si toca (p01:6097)
	ret nz			;603c   ; toca: acarreo
celda_siguiente:
	ld bc,00004h		;603d
	add iy,bc		;6040   ; la siguiente (4 bytes)
	ld a,(0c039h)		;6042   ; C039 + 1
	inc a			;6045   ; + 1
	ld (0c039h),a		;6046   ; (C039)
	ld a,(0c005h)		;6049
	dec a			;604c   ; una menos
	jr nz,celda_una		;604d   ; la siguiente
	ret			;604f
celda_sale:
	ld a,(0c0a5h)		;6050   ; aun no toca (C0A5)
	or a			;6053   ; C0A5 aun corre
	jr nz,celda_siguiente		;6054   ; espera
	ld (0c04dh),a		;6056   ; (C04D = 0)
	ld (0c055h),a		;6059   ; (C055 = 0)
	call patrones		;605c   ; sus patrones
	ld a,(0c039h)		;605f   ; la columna de la cosa: C039 x 12...
	add a,a			;6062   ; x 4
	add a,a			;6063
	ld c,a			;6064   ; C = x 4
	add a,a			;6065
	add a,c			;6066   ; x 12
	ld b,a			;6067
	ld a,0bfh		;6068   ; ...Y = BFh - eso
	sub b			;606a
	ld (iy+000h),a		;606b   ; (IY+0)
	ld a,c			;606e   ; el patron
	add a,018h		;606f   ; el patron: x 4 + 18h
	ld (iy+002h),a		;6071   ; (IY+2)
	bit 2,a		;6074   ; la mitad sale por la izquierda...
	ld a,012h		;6076   ; C0A5 = 18 cuadros hasta la siguiente
	ld (0c0a5h),a		;6078   ; (C0A5 = 18)
	jr z,celda_izquierda		;607b   ; pares: por la izquierda
	ld a,003h		;607d   ; ...mirando a la derecha desde X = 10h
	ld (iy+003h),a		;607f   ; (IY+3 = 3)
	ld a,010h		;6082
	ld (iy+001h),a		;6084   ; (IY+1 = 10h)
	jp celda_siguiente		;6087   ; la siguiente
celda_izquierda:
	ld a,007h		;608a   ; ...y la otra mitad desde la derecha (X = E0), mirando a la izquierda
	ld (iy+003h),a		;608c   ; (IY+3 = 7)
	ld a,0e0h		;608f
	ld (iy+001h),a		;6091   ; (IY+1 = E0h)
	jp celda_siguiente		;6094   ; la siguiente
celda_mueve:
	ld hl,05bddh		;6097   ; un paso (1 punto)
	call 057a3h		;609a   ; (p00:57A3)
	jr nc,celda_toca		;609d   ; dentro
	ld (iy+000h),0e0h		;609f   ; fuera: Y = E0
celda_toca:
	ld bc,00808h		;60a3   ; caja 0808h
	call 04a74h		;60a6   ; (p00:4A74)
	ret z			;60a9   ; nada
	ld (iy+000h),0e0h		;60aa   ; toca: fuera
	ret c			;60ae   ; a Lupin: acarreo
	call 05ed1h		;60af   ; al globo: estalla
	xor a			;60b2
	ret			;60b3   ; sin acarreo

; ----------------------------------------------------------------------
; Acabado el tiempo (C0A7 = 0) sale la puerta: C120 (IY+3) = FF cuando ya esta. Acarreo cuando Lupin
; llega abajo del todo (Y >= 97h).
; ----------------------------------------------------------------------
celda_puerta:
	ld bc,(0c0a7h)		;60b4   ; aun corre: nada
	ld a,c			;60b8   ; C0A7 = 0?
	or b			;60b9
	ret nz			;60ba   ; no: nada
	ld iy,0c120h		;60bb   ; la puerta en C120
	ld a,(iy+003h)		;60bf   ; FF: la puerta ya esta
	cp 0ffh		;60c2   ; (FF)
	jr z,celda_salida		;60c4   ; ya esta: mira si llega Lupin
	cp 0e0h		;60c6   ; E0: aun no
	jr nz,celda_abre		;60c8   ; (otro valor: la pone)
	ld bc,00f0fh		;60ca   ; caja 0F0Fh
	call 04a74h		;60cd   ; (p00:4A74)
	ret z			;60d0   ; nada
	ret nc			;60d1   ; (el globo: nada)
	ld (iy+000h),0e0h		;60d2   ; la quita
	ld (iy+004h),0e0h		;60d6   ; fuera
	ld (iy+003h),0ffh		;60da   ; IY+3 = FF
	xor a			;60de
	ret			;60df   ; hecho

; ----------------------------------------------------------------------
; Pone la puerta (el tipo 21h) en C120 (Y = 57h, X = 80h).
; ----------------------------------------------------------------------
celda_abre:
	call 042a8h		;60e0   ; sprites fuera
	ld a,021h		;60e3   ; el tipo 21h
	ld (0c038h),a		;60e5   ; (C038 = 21h)
	ld a,002h		;60e8   ; el hueco 2
	ld (0c039h),a		;60ea   ; (C039 = 2)
	xor a			;60ed
	ld (0c04dh),a		;60ee   ; (C04D = 0)
	ld (0c055h),a		;60f1   ; (C055 = 0)
	call patrones		;60f4   ; sus patrones
	ld iy,0c120h		;60f7   ; IY = C120
	ld (iy+000h),057h		;60fb   ; Y = 57h (dos sprites)
	ld (iy+004h),057h		;60ff
	ld (iy+001h),080h		;6103   ; X = 80h
	ld (iy+005h),080h		;6107
	ld (iy+002h),020h		;610b   ; los patrones 20h y 24h
	ld (iy+006h),024h		;610f
	ld (iy+003h),0e0h		;6113   ; IY+3 = E0: puesta, aun no abierta
	call vuelca_atributos		;6117   ; a la VRAM
	xor a			;611a
	ret			;611b   ; hecho
celda_salida:
	ld a,(0c100h)		;611c   ; Lupin abajo del todo (Y >= 97h)?
	cp 097h		;611f
	ccf			;6121   ; si: acarreo
	ret nc			;6122   ; aun no

; ----------------------------------------------------------------------
; La escena de la fase 8 (p01:61F9): los coches de C12C con el banco 14.
; ----------------------------------------------------------------------
escena7:
	ld iy,0c12ch		;6123   ; tres sprites desde C12C
	ld (iy+000h),0afh		;6127   ; Y = AFh
	ld (iy+004h),0afh		;612b
	ld (iy+008h),0afh		;612f
	ld a,(0c101h)		;6133   ; la X de Lupin
	ld (iy+001h),a		;6136
	ld (iy+005h),a		;6139
	ld (iy+009h),a		;613c
	ld (iy+002h),02ch		;613f   ; los patrones 2Ch, 30h, 34h
	ld (iy+006h),030h		;6143
	ld (iy+00ah),034h		;6147
	ld de,0c120h		;614b   ; C120: 12 bytes de p01:61ED
	ld hl,061edh		;614e
	ld bc,0000ch		;6151
	ldir		;6154
	ld a,00eh		;6156   ; el banco 14
	call 04079h		;6158
	ld a,076h		;615b   ; el dibujo 76h: su palabra de A000...
	ld hl,0a000h		;615d
	call palabra		;6160
	ld de,07900h		;6163   ; ...a los patrones desde 7900h (6 patrones)
	ld bc,000c0h		;6166
	call 0005ch		;6169   ; BIOS LDIRVM - Block transfers to VRAM from memory | (LDIRVM)
	ld a,076h		;616c
	ld hl,0a138h		;616e   ; ...y sus colores (A138) a 7500h
	call palabra		;6171
	ld de,07500h		;6174
	ld bc,00060h		;6177   ; (60h bytes)
	call 0005ch		;617a   ; BIOS LDIRVM - Block transfers to VRAM from memory
	call vuelca_atributos		;617d   ; a la VRAM
	ld a,004h		;6180
	ld (0c0a7h),a		;6182   ; (C0A7 = 4)
L_6185:
	ld a,(0c0a7h)		;6185   ; espera
	or a			;6188
	jr nz,L_6185		;6189   ; 4 cuadros
	ld iy,0c120h		;618b   ; otra vez, con los patrones 20h, 24h, 28h
	ld (iy+000h),0afh		;618f
	ld (iy+004h),0afh		;6193
	ld (iy+008h),0afh		;6197
	ld a,(0c101h)		;619b   ; la X de Lupin
	ld (iy+001h),a		;619e
	ld (iy+005h),a		;61a1
	ld (iy+009h),a		;61a4
	ld (iy+002h),020h		;61a7
	ld (iy+006h),024h		;61ab
	ld (iy+00ah),028h		;61af
	ld hl,061edh		;61b3   ; C12C: los 12 bytes de p01:61ED
	ld de,0c12ch		;61b6
	ld bc,0000ch		;61b9
	ldir		;61bc
	call vuelca_atributos		;61be   ; a la VRAM
	ld a,001h		;61c1
	ld (0c0a7h),a		;61c3   ; (C0A7 = 1)
L_61C6:
	ld a,(0c0a7h)		;61c6   ; espera un cuadro
	or a			;61c9
	jr nz,L_61C6		;61ca
	xor a			;61cc
	ld (0c038h),a		;61cd   ; (C038 = 0)
	ld iy,0c100h		;61d0   ; IY = Lupin
	ld a,(iy+000h)		;61d4
	sub 008h		;61d7   ; Y - 8: sube
	ld (iy+000h),a		;61d9
	cp 0f0h		;61dc   ; hasta salir por arriba (acarreo)
	ccf			;61de
	ret c			;61df
	call coloca		;61e0   ; sus sprites
	call vuelca_atributos		;61e3   ; a la VRAM
	ld a,001h		;61e6
	ld (0c0a7h),a		;61e8
	jr L_61C6		;61eb   ; otra vez

; ----------------------------------------------------------------------
; DATOS escena_coches: Doce bytes que p01:614E y p01:61B3 copian a C120 / C12C
;   (tres sprites)
;   0x61ed..0x61f9  (12 bytes)
DATA_escena_coches:
	defb 0e0h,0e0h,020h,000h,0e0h,0e0h,024h,000h,0e0h,0e0h,028h,000h	; 61ed  .. ...$...(.

; ======================================================================
; CODIGO 0x61f9..0x6464  (619 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El primer juego de premio (la fase 8, C036 = 7): Lupin (tipo 1Dh) en la habitacion de la fase 8
; 900 cuadros; lo que coja suma.
; ----------------------------------------------------------------------
escena_fase8:
	ld a,007h		;61f9   ; la fase 7 (la octava)
	ld (0c036h),a		;61fb   ; (C036 = 7)
	ld a,001h		;61fe
	ld (0c034h),a		;6200   ; (C034 = 1)
	xor a			;6203
	ld (0c051h),a		;6204   ; C051, C013, C039, C04D, C055, C05E = 0
	ld (0c013h),a		;6207
	ld (0c039h),a		;620a
	ld (0c04dh),a		;620d
	ld (0c055h),a		;6210
	ld (0c05eh),a		;6213
	ld a,01dh		;6216   ; el tipo 1Dh
	ld (0c038h),a		;6218   ; (C038)
	call patrones		;621b   ; sus patrones
	ld hl,06464h		;621e   ; la posicion de p01:6464
	ld de,0c100h		;6221   ; a C100
	ld bc,00010h		;6224
	ldir		;6227   ; 16 bytes
	ld a,005h		;6229   ; el tipo 5, hueco 10
	ld (0c038h),a		;622b   ; (C038 = 5)
	ld a,00ah		;622e
	ld (0c039h),a		;6230   ; (C039 = 10)
	call patrones		;6233   ; sus patrones
	ld a,003h		;6236
	call 04079h		;6238   ; el banco 3
	ld a,009h		;623b   ; la musica 9
	call 0a006h		;623d   ; (A006)
	call 048ddh		;6240   ; monta la habitacion
	ld bc,00384h		;6243   ; 900 cuadros
	ld (0c0a7h),bc		;6246   ; (C0A7)
premio1_bucle:
	call vuelca_atributos		;624a   ; los sprites a la VRAM
	call 042c6h		;624d   ; el mando
	ld a,(0c04fh)		;6250   ; la direccion del mando
	ld (0c04dh),a		;6253   ; (C04D)
	call premio1_lupin		;6256   ; Lupin
	call premio1_cosas		;6259   ; la bala (C114)
	call premio1_c120		;625c   ; las cuatro cosas (C120)
	call premio1_c140		;625f   ; el sprite de C140
	ld bc,(0c0a7h)		;6262   ; hasta que se acabe el tiempo
	ld a,c			;6266   ; C0A7 = 0?
	or b			;6267
	jr nz,premio1_bucle		;6268   ; no: otra vuelta
	ld a,(0c007h)		;626a   ; vuelve a la fase y la habitacion de antes
	ld (0c036h),a		;626d   ; (C036)
	ld a,(0c008h)		;6270
	ld (0c034h),a		;6273   ; (C034)
	ld bc,(0c180h)		;6276   ; donde estaba
	ld (0c100h),bc		;627a   ; (C100)
	xor a			;627e
	ld (0c038h),a		;627f   ; C038, C039, C04D = 0
	ld (0c039h),a		;6282
	ld (0c04dh),a		;6285
	ret			;6288   ; hecho
premio1_lupin:
	ld a,01dh		;6289
	ld (0c038h),a		;628b   ; (C038 = 1Dh)
	ld iy,0c100h		;628e   ; IY = Lupin
	ld a,(iy+003h)		;6292   ; su contador (IY+3)
	inc a			;6295
	cp 070h		;6296   ; de 0 a 6Fh
	jr c,L_629B		;6298
	xor a			;629a
L_629B:
	ld (iy+003h),a		;629b   ; (IY+3)
	ld c,a			;629e
	ld b,000h		;629f
	ld hl,06474h		;62a1   ; el balanceo de p01:6474
	add hl,bc			;62a4
	ld a,(hl)			;62a5
	add a,(iy+000h)		;62a6   ; Y + eso
	ld (iy+000h),a		;62a9
	ld a,(iy+017h)		;62ac   ; (IY+17h)
	and 00fh		;62af   ; cada 16
	jp nz,L_6338		;62b1   ; a C338
	call coloca		;62b4   ; sus sprites
	ld (iy+010h),0e0h		;62b7   ; C110 fuera
	ret			;62bb   ; hecho
premio1_cosas:
	ld a,01dh		;62bc
	ld (0c038h),a		;62be   ; (C038 = 1Dh)
	ld iy,0c114h		;62c1   ; la bala
	ld a,(iy+000h)		;62c5
	cp 0e0h		;62c8   ; (Y = E0)
	jr z,L_62FC		;62ca   ; no hay: mira el boton
	ld a,(iy+003h)		;62cc   ; su contador
	dec a			;62cf
	ld (iy+003h),a		;62d0
	cp 0ffh		;62d3   ; FF: acabado
	jr nz,L_62E7		;62d5   ; no
	xor a			;62d7
	ld (iy+003h),a		;62d8   ; (IY+3 = 0)
	ld (0c04dh),a		;62db   ; C04D, C039, C055 = 0
	ld (0c039h),a		;62de
	ld (0c055h),a		;62e1
	call patrones		;62e4   ; sus patrones
L_62E7:
	ld a,(iy+001h)		;62e7   ; X + 8
	add a,008h		;62ea
	ld (iy+001h),a		;62ec
	cp 0f0h		;62ef   ; hasta F0h
	jr c,L_62FB		;62f1
	ld (iy+000h),0e0h		;62f3   ; fuera
	ld (iy+003h),000h		;62f7
L_62FB:
	ret			;62fb   ; hecho
L_62FC:
	ld a,(0c032h)		;62fc   ; el boton de antes
	ld c,a			;62ff
	ld a,(0c050h)		;6300   ; el de ahora: B
	and 002h		;6303
	ld (0c032h),a		;6305   ; (C032)
	ret z			;6308   ; no pulsado
	cp c			;6309   ; el mismo de antes: no dispara
	ret z			;630a
	xor a			;630b
	ld (0c050h),a		;630c   ; (C050 = 0)
	ld (iy+001h),028h		;630f   ; X = 28h
	ld a,(0c100h)		;6313   ; Y = la de Lupin + 4
	add a,004h		;6316
	ld (iy+000h),a		;6318
	ld (iy+002h),014h		;631b   ; el patron 14h
	ld (iy+003h),00ch		;631f   ; 12 cuadros
	xor a			;6323
	ld (0c039h),a		;6324   ; (C039 = 0)
	inc a			;6327
	ld (0c04dh),a		;6328   ; (C04D = 1)
	call patrones		;632b   ; sus patrones
	ld a,003h		;632e
	call 04079h		;6330
	ld a,00fh		;6333
	call 0a006h		;6335   ; el sonido 0Fh
L_6338:
	ld iy,0c100h		;6338   ; los sprites de Lupin
	ld a,(iy+000h)		;633c   ; la Y de Lupin a los siguientes
	ld (iy+004h),a		;633f
	ld (iy+00ch),a		;6342
	ld (iy+010h),a		;6345
	add a,010h		;6348   ; + 16
	ld (iy+008h),a		;634a
	ld a,(iy+001h)		;634d   ; la X de Lupin
	ld (iy+005h),a		;6350
	ld (iy+009h),a		;6353
	add a,010h		;6356   ; + 16
	ld (iy+00dh),a		;6358
	ld (iy+011h),a		;635b
	ld (iy+012h),010h		;635e   ; el patron 10h
	ret			;6362   ; hecho
premio1_c140:
	ld iy,0c140h		;6363   ; el sprite de C140
	ld a,(0c100h)		;6367   ; la Y de Lupin + 20h
	add a,020h		;636a
	ld (iy+000h),a		;636c
	ld (iy+004h),a		;636f
	ld a,(0c101h)		;6372   ; la X de Lupin
	ld (iy+001h),a		;6375
	ld (iy+005h),a		;6378
	ld (iy+002h),040h		;637b   ; los patrones 40h y 44h
	ld (iy+006h),044h		;637f
	ret			;6383   ; hecho
premio1_c120:
	ld iy,0c120h		;6384   ; las cuatro cosas desde C120
	ld a,002h		;6388
	ld (0c039h),a		;638a   ; (C039 = 2)
	ld a,004h		;638d
	ld (0c038h),a		;638f   ; (C038 = 4)
	ld a,004h		;6392
L_6394:
	ld (0c005h),a		;6394   ; (C005)
	ld a,(iy+000h)		;6397   ; su Y
	cp 0e0h		;639a   ; (E0)
	jr z,L_63F0		;639c   ; no esta: sale
	ld a,(iy+003h)		;639e   ; su contador
	inc a			;63a1
	cp 025h		;63a2   ; hasta 25h
	jr nc,L_63A9		;63a4
	ld (iy+003h),a		;63a6   ; (IY+3)
L_63A9:
	ld c,a			;63a9
	ld b,000h		;63aa
	ld hl,064e4h		;63ac   ; la onda de p01:64E4
	add hl,bc			;63af
	ld a,(hl)			;63b0
	add a,(iy+000h)		;63b1   ; Y + eso
	cp 0bfh		;63b4   ; hasta BFh
	jr c,L_63BA		;63b6
	ld a,0e0h		;63b8   ; abajo: fuera
L_63BA:
	ld (iy+000h),a		;63ba   ; (Y)
	ld (iy+004h),a		;63bd
	dec (iy+001h)		;63c0   ; X - 2 (los dos sprites)
	dec (iy+001h)		;63c3
	dec (iy+005h)		;63c6
	dec (iy+005h)		;63c9
	call premio1_toca		;63cc   ; le da la bala?
L_63CF:
	ld a,004h		;63cf   ; (C038 = 4)
	ld (0c038h),a		;63d1
	ld a,001h		;63d4   ; (C04D = 1)
	ld (0c04dh),a		;63d6
	call 05b24h		;63d9   ; la animacion
	ld bc,00008h		;63dc   ; la siguiente (8 bytes)
	add iy,bc		;63df
	ld a,(0c039h)		;63e1   ; C039 + 2
	inc a			;63e4
	inc a			;63e5
	ld (0c039h),a		;63e6
	ld a,(0c005h)		;63e9   ; una menos
	dec a			;63ec
	jr nz,L_6394		;63ed   ; la siguiente
	ret			;63ef   ; hecho
L_63F0:
	ld a,(0c005h)		;63f0   ; la Y de salida: cual x 32 + 27h
	add a,a			;63f3
	add a,a			;63f4
	add a,a			;63f5
	add a,a			;63f6
	add a,a			;63f7
	add a,027h		;63f8
	ld (iy+000h),a		;63fa   ; (Y)
	ld (iy+004h),a		;63fd
	ld (iy+001h),0f0h		;6400   ; X = F0h
	ld (iy+005h),0f0h		;6404
	ld (iy+002h),020h		;6408   ; los patrones 20h y 24h
	ld (iy+006h),024h		;640c
	ld (iy+003h),000h		;6410   ; (IY+3 = 0)
	jr L_63CF		;6414   ; a animar
premio1_toca:
	ld ix,0c114h		;6416   ; la bala
	ld de,00808h		;641a   ; caja 0808h
	ld a,002h		;641d   ; dos sprites
L_641F:
	ld bc,00e0eh		;641f
	ld (0c004h),a		;6422   ; (C004)
	ld a,(iy+000h)		;6425   ; la cosa
	cp 0e0h		;6428   ; (E0)
	jr z,L_643F		;642a   ; fuera: la siguiente
	ld a,(ix+000h)		;642c   ; la bala
	cp 0e0h		;642f   ; (E0)
	jr z,L_643F		;6431   ; fuera
	call 05d3eh		;6433   ; en X? (p00:5D3E)
	or a			;6436
	jr z,L_643F		;6437   ; no
	call 05d5dh		;6439   ; en Y? (p00:5D5D)
	or a			;643c
	jr nz,L_644B		;643d   ; le da
L_643F:
	ld bc,00004h		;643f   ; el siguiente sprite de la cosa
	add ix,bc		;6442
	ld a,(0c004h)		;6444
	dec a			;6447   ; el otro
	jr nz,L_641F		;6448   ; sigue
	ret			;644a   ; nada
L_644B:
	ld a,0e0h		;644b   ; la cosa fuera...
	ld (iy+000h),a		;644d
	ld (iy+004h),a		;6450
	ld (ix+000h),a		;6453   ; ...y la bala
	call suma_1		;6456   ; una unidad de dinero
	ld a,003h		;6459
	call 04079h		;645b
	ld a,01fh		;645e   ; el sonido 1Fh
	call 0a006h		;6460
	ret			;6463   ; hecho

; ----------------------------------------------------------------------
; DATOS premio1_lupin: Los 16 bytes de los sprites del juego de premio 1
;   (p01:621E)
;   0x6464..0x6474  (16 bytes)
DATA_premio1_lupin:
	defb 08fh,018h,000h,000h,08fh,018h,004h,000h,09fh,018h,008h,000h,09fh,018h,00ch,000h	; 6464  ................

; ----------------------------------------------------------------------
; DATOS premio1_balanceo: Lo que sube y baja Lupin en el juego de premio 1
;   (p01:62A1, 70h pasos)
;   0x6474..0x64e4  (112 bytes)
DATA_premio1_balanceo:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 6474  ................
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0fch,0fch,0fch,0fch,0fch,0fch,0fch,0fch	; 6484  ................
	defb 0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh,0feh	; 6494  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,001h,001h,001h,001h,001h,001h,001h,001h	; 64a4  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h,002h	; 64b4  ................
	defb 004h,004h,004h,004h,004h,004h,004h,004h,002h,002h,002h,002h,002h,002h,002h,002h	; 64c4  ................
	defb 002h,002h,002h,002h,002h,002h,002h,002h,001h,001h,001h,001h,001h,001h,001h,001h	; 64d4  ................

; ----------------------------------------------------------------------
; DATOS premio1_onda: La onda de las cosas del juego de premio 1 (p01:63AC,
;   25h pasos)
;   0x64e4..0x650a  (38 bytes)
DATA_premio1_onda:
	defb 0fch,0fch,0fch,0fch,0fch,0fch,0feh,0efh,0feh,0feh,0feh,0feh,0ffh,0ffh,0ffh,0ffh	; 64e4  ................
	defb 0ffh,0ffh,001h,001h,001h,001h,001h,001h,002h,002h,002h,002h,002h,002h,004h,004h	; 64f4  ................
	defb 004h,004h,004h,004h,008h,008h	; 6504

; ======================================================================
; CODIGO 0x650a..0x6797  (653 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El segundo juego de premio (la fase 8, C036 = 8): igual, con el tipo 1Eh y la musica 8.
; ----------------------------------------------------------------------
escena_fase9:
	ld a,008h		;650a   ; la fase 8 (la novena)
	ld (0c036h),a		;650c   ; (C036 = 8)
	ld a,001h		;650f
	ld (0c034h),a		;6511   ; (C034 = 1)
	xor a			;6514
	ld (0c051h),a		;6515   ; C051, C013, C039, C04D, C055, C05E = 0
	ld (0c013h),a		;6518
	ld (0c039h),a		;651b
	ld (0c04dh),a		;651e
	ld (0c055h),a		;6521
	ld (0c05eh),a		;6524
	ld a,01eh		;6527   ; el tipo 1Eh
	ld (0c038h),a		;6529   ; (C038 = 1Eh)
	call patrones		;652c   ; sus patrones
	ld hl,06797h		;652f   ; la posicion de p01:6797
	ld de,0c100h		;6532   ; a C100
	ld bc,00018h		;6535   ; 24 bytes
	ldir		;6538
	call lupin_cuadros		;653a   ; los patrones de los sprites (p01:6774)
	ld a,003h		;653d
	call 04079h		;653f   ; el banco 3
	ld a,008h		;6542   ; la musica 8
	call 0a006h		;6544   ; (A006)
	call 048ddh		;6547   ; monta la habitacion
	ld bc,00384h		;654a   ; 900 cuadros
	ld (0c0a7h),bc		;654d   ; (C0A7)
	ld a,003h		;6551
	ld (0c103h),a		;6553   ; la postura 3
premio2_bucle:
	call vuelca_atributos		;6556   ; a la VRAM
	call 042c6h		;6559   ; el mando
	ld a,(0c04fh)		;655c   ; la direccion
	ld (0c04dh),a		;655f   ; (C04D)
	call premio2_lupin		;6562   ; Lupin
	call premio2_cosas		;6565   ; las cosas
	ld bc,(0c0a7h)		;6568   ; C0A7 = 0?
	ld a,c			;656c
	or b			;656d
	jr nz,premio2_bucle		;656e   ; no: otra vuelta
	ld a,(0c007h)		;6570   ; la fase y la habitacion de antes
	ld (0c036h),a		;6573
	ld a,(0c008h)		;6576
	ld (0c034h),a		;6579
	ld bc,(0c180h)		;657c   ; donde estaba
	ld (0c100h),bc		;6580
	xor a			;6584   ; C038, C039, C04D = 0
	ld (0c038h),a		;6585
	ld (0c039h),a		;6588
	ld (0c04dh),a		;658b
	ret			;658e   ; hecho
premio2_lupin:
	ld iy,0c100h		;658f   ; IY = Lupin
	ld a,01eh		;6593   ; (C038 = 1Eh)
	ld (0c038h),a		;6595
	xor a			;6598
	ld (0c039h),a		;6599   ; (C039 = 0)
	ld a,(0c04fh)		;659c   ; la direccion
	or a			;659f
	jr z,L_65BE		;65a0   ; 0: nada
	ld c,a			;65a2   ; C = la direccion
	ld a,(iy+003h)		;65a3
	and 007h		;65a6
	cp c			;65a8   ; la misma: nada
	jr z,L_65BE		;65a9
	ld a,(iy+003h)		;65ab   ; cambia la direccion (los bits bajos)
	and 0f0h		;65ae
	or c			;65b0
	ld (iy+003h),a		;65b1
	rra			;65b4   ; el lado...
	rra			;65b5
	and 001h		;65b6
	ld (0c04dh),a		;65b8   ; ...a C04D
	call patrones		;65bb   ; sus patrones
L_65BE:
	ld a,(iy+003h)		;65be   ; dando un golpe (bits altos)?
	and 0f0h		;65c1
	jr nz,L_6604		;65c3   ; si
	ld a,(0c032h)		;65c5   ; el boton de antes
	ld c,a			;65c8
	ld a,(0c050h)		;65c9   ; B
	and 002h		;65cc
	ld (0c032h),a		;65ce   ; (C032)
	ret z			;65d1   ; sin pulsar
	cp c			;65d2
	ret z			;65d3   ; el mismo de antes
	jr z,L_6604		;65d4
	ld a,(iy+003h)		;65d6   ; el golpe: 30h
	or 030h		;65d9
	ld (iy+003h),a		;65db
	and 007h		;65de   ; hacia que lado
	cp 004h		;65e0
	jr nc,L_65EE		;65e2   ; izquierda
	ld a,(iy+001h)		;65e4   ; derecha: X + 16
	add a,010h		;65e7
	ld (iy+019h),a		;65e9   ; (IY+19h)
	jr L_65F6		;65ec
L_65EE:
	ld a,(iy+001h)		;65ee   ; izquierda: X - 16
	sub 010h		;65f1
	ld (iy+019h),a		;65f3
L_65F6:
	ld a,(iy+000h)		;65f6   ; la Y
	ld (iy+018h),a		;65f9   ; (IY+18h)
	ld (iy+01ah),01ah		;65fc   ; los patrones 1Ah, 1Eh
	ld (iy+01eh),01eh		;6600
L_6604:
	ld a,(iy+003h)		;6604   ; el golpe: 10h menos
	sub 010h		;6607
	ld (iy+003h),a		;6609   ; (IY+3)
	and 0f0h		;660c
	jr z,L_662C		;660e   ; acabado
	ld a,(iy+003h)		;6610   ; el lado
	rra			;6613
	rra			;6614
	ld c,a			;6615
	and 001h		;6616
	ld (0c04dh),a		;6618   ; (C04D)
	ld a,c			;661b
	rra			;661c   ; el cuadro
	rra			;661d
	and 001h		;661e
	ld (0c055h),a		;6620   ; (C055)
	ld a,01eh		;6623
	ld (0c038h),a		;6625   ; (C038 = 1Eh)
	call patrones		;6628   ; sus patrones
	ret			;662b   ; hecho
L_662C:
	ld (iy+018h),0e0h		;662c   ; el golpe fuera
	ld (iy+01ch),0e0h		;6630
	ret			;6634   ; hecho
premio2_cosas:
	ld iy,0c120h		;6635   ; las cosas desde C120
	ld a,002h		;6639
	ld (0c039h),a		;663b   ; (C039 = 2)
	ld a,001h		;663e
	ld (0c038h),a		;6640   ; (C038 = 1)
	ld a,004h		;6643   ; cuatro
L_6645:
	ld (0c005h),a		;6645   ; (C005)
	ld a,(0c05eh)		;6648   ; C05E + 1
	inc a			;664b
	ld (0c05eh),a		;664c
	ld a,(iy+000h)		;664f   ; su Y
	cp 0e0h		;6652   ; (E0)
	jr z,L_668C		;6654   ; no esta: sale
	call L_6676		;6656   ; cae
	call coloca		;6659   ; sus sprites
	call 05b1fh		;665c   ; la animacion
	call premio2_toca		;665f   ; la toca el golpe?
L_6662:
	ld bc,00008h		;6662   ; la siguiente (8 bytes)
	add iy,bc		;6665
	ld a,(0c039h)		;6667   ; C039 + 2
	inc a			;666a
	inc a			;666b
	ld (0c039h),a		;666c
	ld a,(0c005h)		;666f
	dec a			;6672   ; una menos
	jr nz,L_6645		;6673   ; la siguiente
	ret			;6675   ; hecho
L_6676:
	ld a,(iy+000h)		;6676   ; Y + 1
	inc a			;6679
	ld (iy+000h),a		;667a
	ld (iy+004h),a		;667d
	cp 0d0h		;6680   ; hasta D0h
	ret c			;6682
	ld (iy+000h),0e0h		;6683   ; abajo: fuera
	ld (iy+004h),0e0h		;6687
	ret			;668b   ; hecho
L_668C:
	ld a,(0c0adh)		;668c   ; espera (C0AD)
	or a			;668f
	jr nz,L_6662		;6690   ; aun no
	ld a,(0c005h)		;6692   ; cual
	bit 0,a		;6695
	jr z,L_66A7		;6697   ; par: desde la derecha
	ld (iy+003h),007h		;6699   ; impar: direccion 7, X = 64h
	ld (iy+001h),064h		;669d
	ld (iy+005h),064h		;66a1
	jr L_66B3		;66a5   ; a poner
L_66A7:
	ld (iy+003h),003h		;66a7   ; direccion 3, X = 8Ch
	ld (iy+001h),08ch		;66ab
	ld (iy+005h),08ch		;66af
L_66B3:
	ld (iy+000h),017h		;66b3   ; Y = 17h
	ld (iy+004h),017h		;66b7
	ld (iy+002h),020h		;66bb   ; los patrones 20h
	ld (iy+006h),020h		;66bf
	ld a,010h		;66c3   ; 16 cuadros hasta la siguiente
	ld (0c0adh),a		;66c5
	ret			;66c8   ; hecho
premio2_toca:
	ld a,(0c103h)		;66c9   ; el golpe de Lupin
	ld c,a			;66cc
	and 0f0h		;66cd
	ret z			;66cf   ; no golpea
	ld a,c			;66d0
	and 007h		;66d1   ; su lado
	ld c,a			;66d3
	ld a,(iy+003h)		;66d4   ; el de la cosa
	and 007h		;66d7
	cp c			;66d9   ; distinto: nada
	ret nz			;66da
	ld ix,0c100h		;66db   ; IX = Lupin
	ld bc,00e0eh		;66df   ; las cajas
	ld de,00e1eh		;66e2
	call 05d5dh		;66e5   ; en Y?
	or a			;66e8
	ret z			;66e9   ; no
	ld (iy+000h),0e0h		;66ea   ; la cosa fuera
	ld (iy+004h),0e0h		;66ee
	ld a,003h		;66f2
	call 04079h		;66f4
	ld a,01fh		;66f7   ; el sonido 1Fh
	call 0a006h		;66f9
suma_1:
	ld hl,00001h		;66fc   ; una unidad

; ----------------------------------------------------------------------
; Suma HL al dinero: C05F (lo que se ve, hasta 9999), C061 (cada 30, una vida mas hasta 8, con la
; musica 12h) y C063 (cada 100, la ruleta de los juegos de premio, p01:67AF).
; ----------------------------------------------------------------------
suma_dinero:
	ld (0c065h),hl		;66ff   ; C065 = lo que se suma
	ld de,(0c05fh)		;6702   ; C05F
	add hl,de			;6706   ; + HL
	ex de,hl			;6707
	ld hl,0270fh		;6708   ; tope 9999 (270Fh)
	sbc hl,de		;670b
	jr nc,L_6716		;670d   ; cabe
	ex de,hl			;670f
	ld de,02710h		;6710   ; pasado: - 10000
	sbc hl,de		;6713   ; (16 bits)
	ex de,hl			;6715
L_6716:
	ld (0c05fh),de		;6716   ; C05F
	call marcador_dinero		;671a   ; en el marcador
	ld hl,(0c065h)		;671d   ; C061 + lo mismo
	ld de,(0c061h)		;6720   ; C061
	add hl,de			;6724
	ex de,hl			;6725
	ld hl,0001dh		;6726   ; tope 29
	sbc hl,de		;6729   ; (16 bits)
	jr nc,guarda_c061		;672b   ; cabe
	ex de,hl			;672d
	ld de,0001eh		;672e   ; pasado: - 30...
	sbc hl,de		;6731
	ex de,hl			;6733
	ld a,(0c07fh)		;6734   ; ...y una vida mas, hasta 8
	inc a			;6737   ; + 1
	cp 009h		;6738   ; hasta 8
	jr nc,guarda_c061		;673a
	ld (0c07fh),a		;673c   ; (C07F)
	push de			;673f
	call corazones		;6740   ; su corazon
	ld a,003h		;6743
	call 04079h		;6745   ; el banco 3
	ld a,012h		;6748   ; la musica 12h
	call 0a006h		;674a
	pop de			;674d   ; (DE)
guarda_c061:
	ld (0c061h),de		;674e   ; (C061)
	ld hl,(0c065h)		;6752   ; C063 + lo mismo
	ld de,(0c063h)		;6755   ; C063
	add hl,de			;6759   ; + C065
	ex de,hl			;675a
	ld hl,00063h		;675b   ; tope 99
	sbc hl,de		;675e   ; (16 bits)
	jr nc,L_676F		;6760   ; cabe
	ex de,hl			;6762
	ld de,00064h		;6763   ; pasado: - 100...
	sbc hl,de		;6766
	ld (0c063h),hl		;6768   ; (C063)
	call ruleta		;676b   ; ...y la ruleta
	ret			;676e   ; hecho
L_676F:
	ld (0c063h),de		;676f   ; (C063)
	ret			;6773   ; hecho
lupin_cuadros:
	ld a,002h		;6774   ; el hueco 2...
	ld (0c039h),a		;6776
	dec a			;6779
	ld (0c038h),a		;677a   ; ...el tipo 1...
	dec a			;677d
	ld (0c04dh),a		;677e   ; ...direccion 0, cuadro 0
	ld (0c055h),a		;6781
	ld a,004h		;6784   ; cuatro veces
L_6786:
	push af			;6786
	call patrones		;6787   ; sus patrones
	ld a,(0c039h)		;678a
	add a,002h		;678d   ; el hueco siguiente (de 2 en 2)
	ld (0c039h),a		;678f
	pop af			;6792
	dec a			;6793   ; una menos
	jr nz,L_6786		;6794
	ret			;6796   ; hecho

; ----------------------------------------------------------------------
; DATOS premio2_lupin: Los 24 bytes de los sprites del juego de premio 2
;   (p01:652F)
;   0x6797..0x67af  (24 bytes)
DATA_premio2_lupin:
	defb 077h,078h,000h,000h,077h,078h,004h,000h,077h,078h,008h,000h,087h,078h,00ch,000h	; 6797  wx..wx..wx...x..
	defb 087h,078h,010h,000h,087h,078h,014h,000h	; 67a7  .x...x..

; ======================================================================
; CODIGO 0x67af..0x6838  (137 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La ruleta (cada 100 de C063): una escena con las fichas del banco 9; con B o al acabar 300 cuadros
; se para y lleva a uno de los dos juegos de premio (C05C impar: p01:650A; par: p01:61F9). Despues,
; vuelta a la fase.
; ----------------------------------------------------------------------
ruleta:
	call 08e8bh		;67af   ; p02:8E8B
	ld a,(0c036h)		;67b2   ; guarda fase y habitacion
	ld (0c007h),a		;67b5   ; (C007)
	ld a,(0c034h)		;67b8
	ld (0c008h),a		;67bb   ; (C008)
	ld a,003h		;67be
	call 04079h		;67c0   ; el banco 3
	call 0a003h		;67c3   ; calla
	call guarda_pos		;67c6   ; guarda donde estaba Lupin
	call ruleta_pantalla		;67c9   ; la pantalla (p01:6844)
	call ruleta_sprites		;67cc   ; los sprites (p01:6858)
	call ruleta_cae		;67cf   ; las fichas caen (p01:68C8)
	ld a,003h		;67d2
	call 04079h		;67d4
	ld a,01eh		;67d7   ; la musica 1Eh
	call 0a006h		;67d9   ; (A006)
	call ruleta_gira		;67dc   ; gira (p01:68F1)
	ld a,003h		;67df
	call 04079h		;67e1   ; el banco 3
	call 0a003h		;67e4
	call ruleta_fichas		;67e7   ; p01:6965
	ld bc,0012ch		;67ea   ; 300 cuadros
	ld (0c0a5h),bc		;67ed
ruleta_espera:
	ld bc,(0c0a5h)		;67f1
	ld a,b			;67f5   ; C0A5 = 0?
	or c			;67f6
	jr z,ruleta_juego		;67f7   ; si: se para
	call 040a0h		;67f9   ; el mando: B para
	ld a,b			;67fc   ; el boton B
	and 002h		;67fd
	jr z,ruleta_espera		;67ff   ; no: espera
ruleta_juego:
	ld a,(0c05ch)		;6801   ; C05C par o impar
	and 001h		;6804   ; C05C impar?
	jr nz,L_680D		;6806   ; si: el otro
	call escena_fase8		;6808   ; el juego de premio 1
	jr ruleta_vuelve		;680b   ; a volver
L_680D:
	call escena_fase9		;680d   ; el juego de premio 2
ruleta_vuelve:
	ld a,(0c007h)		;6810   ; la fase y la habitacion de antes
	ld (0c036h),a		;6813   ; (C036)
	ld a,(0c008h)		;6816
	ld (0c034h),a		;6819   ; (C034)
	call 04999h		;681c   ; su musica
	ld bc,(0c180h)		;681f   ; Lupin donde estaba
	ld (0c100h),bc		;6823   ; (C100)
	ld (0c07dh),bc		;6827   ; (C07D)
	call 048ddh		;682b   ; monta la habitacion
	ret			;682e   ; hecho
guarda_pos:
	ld bc,(0c07dh)		;682f   ; C07D...
	ld (0c180h),bc		;6833   ; ...a C180
	ret			;6837   ; hecho

; ----------------------------------------------------------------------
; DATOS copia_sin_uso: `ld hl,0C180h / ld de,0C100h / ld bc,80h / ldir / ret`:
;   los sprites desde una copia; sin referencia: ningun operando del codigo
;   apunta aqui y el trazado no tiene puntos ciegos, asi que ningun camino
;   llega
;   0x6838..0x6844  (12 bytes)
DATA_copia_sin_uso:
	defb 021h,080h,0c1h,011h,000h,0c1h,001h,080h,000h,0edh,0b0h,0c9h	; 6838  !...........

; ======================================================================
; CODIGO 0x6844..0x6928  (228 bytes)
; ======================================================================


ruleta_pantalla:
	ld hl,00c00h		;6844   ; la VRAM 0C00-5FFF a AAh
	ld bc,05400h		;6847   ; 5400h bytes
	ld a,0aah		;684a   ; el byte AAh
	call 0016bh		;684c   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	ld a,009h		;684f   ; la fase 9 (la celda) para la paleta
	ld (0c036h),a		;6851   ; (C036)
	call 0435eh		;6854   ; la paleta
	ret			;6857   ; hecho
ruleta_sprites:
	ld a,009h		;6858   ; el banco 9
	call 04079h		;685a
	ld a,021h		;685d   ; el dibujo 21h del banco 9...
	ld hl,0a000h		;685f
	call palabra		;6862
	ld de,07800h		;6865   ; ...a los patrones (7800h, 300h bytes)
	ld bc,00300h		;6868
	call 0005ch		;686b   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld a,021h		;686e   ; sus colores...
	ld hl,0a138h		;6870
	call palabra		;6873
	ld de,07400h		;6876   ; ...a 7400h (180h bytes)
	ld bc,00180h		;6879
	call 0005ch		;687c   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld iy,0c100h		;687f   ; IY = Lupin
	ld (iy+000h),04fh		;6883   ; Y = 4Fh
	ld (iy+001h),060h		;6887   ; X = 60h
	ld (iy+002h),000h		;688b   ; el patron 0
	ld a,018h		;688f
	ld (0c038h),a		;6891   ; (C038 = 18h)
	call coloca		;6894   ; sus sprites
	ld hl,0a000h		;6897   ; el dibujo 22h...
	ld a,022h		;689a
	call palabra		;689c
	ld de,07b00h		;689f   ; ...a 7B00h
	ld bc,001c0h		;68a2
	call 0005ch		;68a5   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld hl,0a138h		;68a8   ; sus colores...
	ld a,022h		;68ab
	call palabra		;68ad
	ld de,07580h		;68b0   ; ...a 7580h
	ld bc,000e0h		;68b3
	call 0005ch		;68b6   ; BIOS LDIRVM - Block transfers to VRAM from memory
	ld de,0c160h		;68b9   ; C160: 32 bytes de p01:6A1F
	ld hl,06a1fh		;68bc
	ld bc,00020h		;68bf
	ldir		;68c2
	call vuelca_atributos		;68c4   ; a la VRAM
	ret			;68c7   ; hecho
ruleta_cae:
	ld a,01ch		;68c8   ; 28 pasos
L_68CA:
	ld (0c003h),a		;68ca   ; (C003)
	rra			;68cd   ; la mitad...
	ld c,a			;68ce
	ld a,010h		;68cf
	sub c			;68d1   ; ...16 - eso de espera
	ld (0c0a5h),a		;68d2
	ld iy,0c100h		;68d5   ; IY = Lupin
	ld hl,06954h		;68d9   ; baja 2 (p01:6954)
	ld a,018h		;68dc
	call L_6954		;68de   ; 24 veces
	call vuelca_atributos		;68e1   ; a la VRAM
L_68E4:
	ld a,(0c0a5h)		;68e4   ; espera (C0A5)
	or a			;68e7
	jr nz,L_68E4		;68e8   ; aun no
	ld a,(0c003h)		;68ea   ; un paso menos
	dec a			;68ed
	jr nz,L_68CA		;68ee   ; el siguiente
	ret			;68f0   ; hecho
ruleta_gira:
	ld a,002h		;68f1
	ld (0c0a5h),a		;68f3   ; (C0A5 = 2)
	ld iy,0c100h		;68f6
	ld a,(0c05ch)		;68fa   ; C05C + 1
	inc a			;68fd
	ld (0c05ch),a		;68fe
	and 003h		;6901   ; de las 4 direcciones
	call mueve4		;6903   ; se mueve
	ld iy,0c100h		;6906
	call coloca		;690a   ; sus sprites
	call vuelca_atributos		;690d   ; a la VRAM
L_6910:
	call 040a0h		;6910   ; el mando
	ld a,b			;6913
	and 001h		;6914   ; el boton A
	ret nz			;6916   ; pulsado: se para
	ld a,(0c0a5h)		;6917   ; espera (C0A5)
	or a			;691a
	jr z,ruleta_gira		;691b   ; acabado: otra vuelta
	jr L_6910		;691d   ; espera

; ----------------------------------------------------------------------
; Mueve A sprites desde IY (24 en la ruleta) en una de 4 direcciones (tabla p01:6928): 0 X - 4,
; 1 Y - 2, 2 X + 4, 3 Y + 2.
; ----------------------------------------------------------------------
mueve4:
	ld hl,06928h		;691f
	call palabra		;6922   ; la rutina de esa direccion
	ld a,018h		;6925   ; 24 sprites
	jp (hl)			;6927   ; a ella

; ----------------------------------------------------------------------
; DATOS mueve4_rutinas: Las 4 direcciones de p01:691F
;   0x6928..0x6930  (8 bytes)
DATA_mueve4_rutinas:
	defb 030h,069h,03eh,069h,046h,069h,054h,069h	; 6928  0i>iFiTi

; ======================================================================
; CODIGO 0x6930..0x69bf  (143 bytes)
; ======================================================================


L_6930:
	dec (iy+001h)		;6930   ; (0: X - 4)
	dec (iy+001h)		;6933
	dec (iy+001h)		;6936
	dec (iy+001h)		;6939
	jr L_695A		;693c
L_693E:
	dec (iy+000h)		;693e   ; (1: Y - 2)
	dec (iy+000h)		;6941
	jr L_695A		;6944
L_6946:
	inc (iy+001h)		;6946   ; (2: X + 4)
	inc (iy+001h)		;6949
	inc (iy+001h)		;694c
	inc (iy+001h)		;694f
	jr L_695A		;6952
L_6954:
	inc (iy+000h)		;6954   ; (3: Y + 2)
	inc (iy+000h)		;6957
L_695A:
	inc iy		;695a   ; el siguiente sprite
	inc iy		;695c
	inc iy		;695e
	inc iy		;6960
	dec a			;6962
	ret z			;6963   ; los 24
	jp (hl)			;6964   ; otra vez la misma
ruleta_fichas:
	ld a,003h		;6965
	call 04079h		;6967   ; el banco 3
	ld a,00ah		;696a
	call 0a006h		;696c   ; el sonido 0Ah
	ld hl,0c100h		;696f
	ld a,0e0h		;6972
	ld b,018h		;6974
L_6976:
	ld (hl),a			;6976   ; Y = E0: los 24 sprites fuera
	inc hl			;6977
	inc hl			;6978
	inc hl			;6979
	inc hl			;697a
	djnz L_6976		;697b   ; los 24
	ld a,(0c05ch)		;697d   ; el numero al azar (C05C)...
L_6980:
	sub 023h		;6980   ; ...de 0 a 23h
	cp 024h		;6982
	jr nc,L_6980		;6984
	ld (0c05ch),a		;6986   ; (C05C)
	ld hl,069bfh		;6989   ; la tabla de p01:69BF
	call palabra		;698c   ; la palabra: las fichas que salen
	ex de,hl			;698f
	ld iy,0c160h		;6990   ; desde C160
	ld a,002h		;6994   ; dos filas
L_6996:
	ld (0c003h),a		;6996   ; (C003)
	ld a,d			;6999   ; la ficha (D)...
	add a,a			;699a   ; ...x 4
	add a,a			;699b
	ld hl,06a07h		;699c   ; en p01:6A07
	ld c,a			;699f
	ld b,000h		;69a0
	add hl,bc			;69a2
	ld b,004h		;69a3   ; 4 sprites
L_69A5:
	ld a,(hl)			;69a5   ; el patron
	inc hl			;69a6
	ld (iy+002h),a		;69a7   ; a su sprite
	inc iy		;69aa   ; el siguiente sprite
	inc iy		;69ac
	inc iy		;69ae
	inc iy		;69b0
	djnz L_69A5		;69b2   ; los 4
	ld d,e			;69b4   ; la otra ficha
	ld a,(0c003h)		;69b5
	dec a			;69b8   ; una fila menos
	jr nz,L_6996		;69b9   ; la siguiente
	call vuelca_atributos		;69bb   ; a la VRAM
	ret			;69be

; ----------------------------------------------------------------------
; DATOS ruleta_fichas: Las 36 parejas de fichas de la ruleta (p01:6989, C05C
;   de 0 a 23h)
;   0x69bf..0x6a07  (72 bytes)
DATA_ruleta_fichas:
	defb 000h,000h,000h,001h,000h,002h,000h,003h,000h,004h,000h,005h,001h,001h,001h,000h	; 69bf  ................
	defb 001h,003h,001h,002h,001h,005h,001h,004h,002h,000h,002h,001h,002h,002h,002h,003h	; 69cf  ................
	defb 002h,004h,002h,005h,003h,001h,003h,000h,003h,003h,003h,002h,003h,005h,003h,004h	; 69df  ................
	defb 004h,000h,004h,001h,004h,002h,004h,003h,004h,004h,004h,005h,005h,001h,005h,000h	; 69ef  ................
	defb 005h,003h,005h,002h,005h,005h,005h,004h	; 69ff  ........

; ----------------------------------------------------------------------
; DATOS ruleta_patrones: Los 4 patrones de cada ficha (p01:699C)
;   0x6a07..0x6a1f  (24 bytes)
DATA_ruleta_patrones:
	defb 060h,064h,068h,084h,06ch,070h,084h,084h,074h,078h,084h,084h,07ch,080h,084h,084h	; 6a07  `dh.lp..tx..|...
	defb 088h,08ch,084h,084h,090h,094h,084h,084h	; 6a17  ........

; ----------------------------------------------------------------------
; DATOS ruleta_sprites: 32 bytes que p01:68BC copia a C160
;   0x6a1f..0x6a3f  (32 bytes)
DATA_ruleta_sprites:
	defb 0a7h,068h,060h,000h,0a7h,068h,064h,000h,0a7h,068h,068h,000h,0a7h,068h,084h,000h	; 6a1f  .h`..hd..hh..h..
	defb 0a7h,07ch,060h,000h,0a7h,07ch,064h,000h,0a7h,07ch,068h,000h,0a7h,07ch,084h,000h	; 6a2f  .|`..|d..|h..|..

; ======================================================================
; CODIGO 0x6a3f..0x6b68  (297 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los tesoros de la habitacion (p01:7ECF por fase, una palabra por habitacion: n y n fichas de 4
; bytes: Y, X, tipo de sprite 1Fh-26h, la columna o fila que hace que salga). Uno a la vez en C168
; (IY+3 = cual toca); se queda 300 cuadros cayendo y, si Lupin lo coge, suma lo de p01:6B68.
; ----------------------------------------------------------------------
tesoros:
	ld iy,0c168h		;6a3f   ; IY = el tesoro
	ld a,(iy+003h)		;6a43   ; recien empezada la habitacion: el primero
	cp 0e0h		;6a46
	jr nz,L_6A4E		;6a48   ; ya empezado
	ld (iy+003h),000h		;6a4a   ; el primero (IY+3 = 0)
L_6A4E:
	ld a,(0c036h)		;6a4e   ; la fase
	ld hl,07ecfh		;6a51   ; la tabla de la fase...
	call palabra		;6a54
	ld a,(0c034h)		;6a57   ; ...la palabra de la habitacion
	call palabra		;6a5a   ; la habitacion
	push hl			;6a5d
	pop ix		;6a5e   ; IX = su lista
	ld a,014h		;6a60   ; el hueco 20 (14h)
	ld (0c039h),a		;6a62   ; (C039)
	inc ix		;6a65   ; tras el contador
	ld a,(iy+000h)		;6a67   ; no se ve ninguno: p01:6AAC
	cp 0e0h		;6a6a   ; (Y = E0)
	jr z,tesoro_toca_salir		;6a6c
	push ix		;6a6e
	ld ix,0c100h		;6a70   ; IX = Lupin
	ld bc,00f0fh		;6a74   ; lo toca Lupin? (caja 0F0Fh)
	call 04a74h		;6a77
	pop ix		;6a7a   ; IX = la lista
	jr z,tesoro_cae		;6a7c   ; nada: cae
	jr nc,tesoro_cae		;6a7e   ; el globo: nada
	call coge_tesoro		;6a80   ; si: lo coge
	ret			;6a83   ; hecho
tesoro_cae:
	ld bc,(0c0a5h)		;6a84   ; se acabo su tiempo (C0A5): fuera
	ld a,b			;6a88   ; C0A5 = 0?
	or c			;6a89
	jr z,tesoro_fuera		;6a8a   ; si: fuera
	ld hl,04cach		;6a8c   ; suelo debajo?
	call 04755h		;6a8f   ; (p00:4755)
	ret z			;6a92   ; justo encima: quieto
	ld a,(iy+000h)		;6a93   ; no: Y + 1...
	inc a			;6a96
	ld (iy+000h),a		;6a97   ; (los dos sprites)
	ld (iy+004h),a		;6a9a
	cp 0d0h		;6a9d   ; ...hasta D0h
	ret c			;6a9f   ; hecho
tesoro_fuera:
	ld (iy+000h),0e0h		;6aa0   ; fuera y el siguiente (IY+3 + 1)
	ld (iy+004h),0e0h		;6aa4   ; (el segundo sprite)
	inc (iy+003h)		;6aa8   ; el siguiente de la lista
	ret			;6aab   ; hecho
tesoro_toca_salir:
	ld a,(iy+003h)		;6aac   ; ya salieron todos?
	cp (ix-001h)		;6aaf   ; (IX-1: cuantos tiene la lista)
	ret nc			;6ab2   ; todos: nada
	add a,a			;6ab3   ; su ficha: IX + 4 x cual
	add a,a			;6ab4   ; x 4
	ld c,a			;6ab5
	ld b,000h		;6ab6
	add ix,bc		;6ab8   ; IX = su ficha
	call tesoro_sale		;6aba   ; toca salir? (p01:6AF6)
	ret z			;6abd   ; no
	call pon_tesoro		;6abe   ; si: sale
	ret			;6ac1   ; hecho
coge_tesoro:
	ld a,(0c034h)		;6ac2   ; C035 = la habitacion: en esta y las de antes ya no salen mas
	ld (0c035h),a		;6ac5   ; (C035)
	ld a,003h		;6ac8
	call 04079h		;6aca   ; el banco 3
	ld a,00bh		;6acd   ; el sonido 0Bh
	call 0a006h		;6acf   ; (A006)
	ld (iy+000h),0e0h		;6ad2   ; fuera...
	ld (iy+004h),0e0h		;6ad6   ; (el segundo sprite)
	ld a,(iy+003h)		;6ada   ; ...su ficha
	add a,a			;6add   ; x 4
	add a,a			;6ade
	ld c,a			;6adf
	ld b,000h		;6ae0
	add ix,bc		;6ae2   ; IX = su ficha
	inc (iy+003h)		;6ae4   ; el siguiente
	ld a,(ix+002h)		;6ae7   ; su tipo - 1Fh: lo que vale (p01:6B68)
	sub 01fh		;6aea   ; - 1Fh
	ld hl,06b68h		;6aec   ; la tabla de los valores
	call palabra		;6aef   ; HL = lo que vale
	call suma_dinero		;6af2   ; al dinero
	ret			;6af5   ; hecho

; ----------------------------------------------------------------------
; Sale el tesoro de IX? (NZ si). No en las habitaciones ya vaciadas (C0DE >= C034). Si el byte 3 es
; menor que 10h, cuando Lupin pasa la columna (x 16) en X; si no, la fila (nibble bajo x 16) en Y.
; ----------------------------------------------------------------------
tesoro_sale:
	ld a,(0c034h)		;6af6   ; la habitacion...
	ld c,a			;6af9
	ld a,(0c0deh)		;6afa   ; ...contra la ultima vaciada (C0DE)
	cp c			;6afd
	jr nc,tesoro_no		;6afe   ; ya vaciada: no
	ld a,(ix+003h)		;6b00   ; el byte 3
	cp 010h		;6b03   ; 10h o mas: por la Y
	jr nc,tesoro_fila		;6b05   ; fila
	sla a		;6b07   ; x 16
	sla a		;6b09
	sla a		;6b0b
	sla a		;6b0d
	ld c,a			;6b0f   ; C = la columna x 16
	ld a,(0c101h)		;6b10   ; Lupin en X entre eso y eso + 8?
	cp c			;6b13   ; Lupin antes: no
	jr nc,tesoro_no		;6b14
	add a,008h		;6b16   ; + 8
	cp c			;6b18
	jr c,tesoro_no		;6b19   ; pasada: no
tesoro_si:
	xor a			;6b1b   ; NZ: sale
	inc a			;6b1c
	ret			;6b1d   ; NZ
tesoro_fila:
	and 00fh		;6b1e   ; el nibble bajo x 16, contra la Y de Lupin
	sla a		;6b20   ; x 16
	sla a		;6b22
	sla a		;6b24
	sla a		;6b26
	ld c,a			;6b28
	ld a,(0c100h)		;6b29   ; la Y de Lupin
	cp c			;6b2c
	jr nc,tesoro_no		;6b2d   ; antes: no
	add a,008h		;6b2f
	cp c			;6b31
	jr nc,tesoro_si		;6b32   ; dentro: si
tesoro_no:
	xor a			;6b34   ; Z: no
	ret			;6b35   ; Z

; ----------------------------------------------------------------------
; Pone el tesoro de IX en C168 (dos sprites, patrones 68h y 6Ch) con su tipo y 300 cuadros (C0A5).
; ----------------------------------------------------------------------
pon_tesoro:
	ld a,(ix+000h)		;6b36   ; Y
	ld (iy+000h),a		;6b39   ; (IY+0)
	ld (iy+004h),a		;6b3c   ; (IY+4)
	xor a			;6b3f
	ld (0c04dh),a		;6b40   ; (C04D = 0)
	ld (0c055h),a		;6b43   ; (C055 = 0)
	ld a,(ix+001h)		;6b46   ; X
	ld (iy+001h),a		;6b49   ; (IY+1)
	ld (iy+005h),a		;6b4c
	ld a,(ix+002h)		;6b4f   ; su tipo de sprite
	ld (0c038h),a		;6b52   ; (C038)
	ld (iy+002h),068h		;6b55
	ld (iy+006h),06ch		;6b59
	call patrones		;6b5d   ; sus patrones
	ld bc,0012ch		;6b60   ; 300 cuadros
	ld (0c0a5h),bc		;6b63   ; (C0A5)
	ret			;6b67   ; hecho

; ----------------------------------------------------------------------
; DATOS tesoro_valor: Lo que vale cada tesoro, tipos 1Fh-26h (p01:6AEC): 30,
;   25, 20, 15, 15, 10, 3, 5
;   0x6b68..0x6b78  (16 bytes)
DATA_tesoro_valor:
	defb 01eh,000h,019h,000h,014h,000h,00fh,000h,00fh,000h,00ah,000h,003h,000h,005h,000h	; 6b68  ................

; ======================================================================
; CODIGO 0x6b78..0x6bd2  (90 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La recarga que solto un enemigo (C17C, p00:4BBB): mientras dure C0A7, si Lupin la toca suma un
; chicle de su tipo (C080 + tipo, hasta 4) con el sonido 0Bh; al acabar, desaparece.
; ----------------------------------------------------------------------
recarga:
	ld iy,0c17ch		;6b78   ; IY = C17C
	ld a,(iy+000h)		;6b7c   ; no hay
	cp 0e0h		;6b7f   ; (Y = E0)
	ret z			;6b81   ; no hay
	ld bc,(0c0a7h)		;6b82   ; se acabo el tiempo: fuera
	ld a,b			;6b86   ; C0A7 = 0?
	or c			;6b87
	jr z,L_6BB7		;6b88   ; si: fuera
	ld bc,00f0fh		;6b8a   ; la toca?
	call 04a74h		;6b8d   ; caja 0F0Fh
	ret z			;6b90   ; nada
	ret nc			;6b91   ; el globo: nada
	ld a,003h		;6b92
	call 04079h		;6b94   ; el banco 3
	ld a,00bh		;6b97   ; el sonido 0Bh
	call 0a006h		;6b99   ; (A006)
	ld (iy+000h),0e0h		;6b9c   ; fuera
	ld (iy+001h),0e0h		;6ba0   ; (X = E0)
	ld c,(iy+003h)		;6ba4   ; su tipo (C17F)
	ld b,000h		;6ba7
	ld hl,0c080h		;6ba9   ; C080 + tipo
	add hl,bc			;6bac
	ld a,(hl)			;6bad   ; los que tiene
	inc a			;6bae   ; + 1...
	cp 005h		;6baf   ; ...hasta 4
	ret nc			;6bb1   ; ya 4: nada
	ld (hl),a			;6bb2   ; uno mas
	call marcador_chicle		;6bb3   ; el marcador
	ret			;6bb6   ; hecho
L_6BB7:
	ld (iy+000h),0e0h		;6bb7   ; fuera
	ret			;6bbb   ; hecho

; ----------------------------------------------------------------------
; Al continuar (D <> 0): con V pulsada y ninguna de W, X, Y, Z, las teclas S, T y U (fila 5 de la
; matriz, bits 0-2, a 0 si se pulsan) dan la fase en binario (0-6). Sin V se queda la que se llevaba.
; ----------------------------------------------------------------------
fase_escondida:
	ld a,d			;6bbc   ; D = 0 (partida nueva): fase 0
	or a			;6bbd
	jp z,pon_fase		;6bbe   ; (A = 0)
	ld a,005h		;6bc1   ; la fila 5: S T U V W X Y Z
	call 00141h		;6bc3   ; BIOS SNSMAT - Returns the value of the specified line from the keyboard matrix
	cp 0f0h		;6bc6   ; alguna de W X Y Z: nada
	ret c			;6bc8   ; (ret c)
	and 00fh		;6bc9   ; V (bit 3) pulsada y los tres de abajo...
	cp 007h		;6bcb   ; ...menos de 7: una fase
	ret nc			;6bcd   ; (ret nc)
pon_fase:
	ld (0c036h),a		;6bce   ; C036
	ret			;6bd1   ; hecho

; ----------------------------------------------------------------------
; DATOS pruebas_sin_uso: `call 650Ah / ret`, `call 61F9h / ret`, `call 67AFh /
;   ret` y un trozo de cuenta: entradas directas a los dos juegos de premio y
;   a la ruleta, restos de pruebas; sin referencia: ningun operando del codigo
;   apunta aqui y el trazado no tiene puntos ciegos, asi que ningun camino
;   llega
;   0x6bd2..0x6be8  (22 bytes)
DATA_pruebas_sin_uso:
	defb 0cdh,00ah,065h,0c9h,0cdh,0f9h,061h,0c9h,0cdh,0afh,067h,0c9h,0afh,03ch,0cbh,039h	; 6bd2  ..e...a...g..<.9
	defb 0c2h,0dfh,06bh,0d6h,002h,0c9h	; 6be2

; ======================================================================
; CODIGO 0x6be8..0x6bfb  (19 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; El modo de pruebas (C0DD bit 0, nadie lo pone): Lupin se mueve 2 puntos en la direccion del mando
; sin mirar paredes.
; ----------------------------------------------------------------------
sin_choques:
	ld a,(0c04dh)		;6be8   ; la direccion del mando
	ld hl,05befh		;6beb   ; 2 puntos
	call 05c25h		;6bee   ; la posicion nueva, sin mirar nada
	ld (iy+000h),c		;6bf1   ; (Y)
	ld (iy+001h),b		;6bf4   ; (X)
	call coloca		;6bf7   ; sus sprites
	ret			;6bfa   ; hecho

; ----------------------------------------------------------------------
; DATOS relleno_6D00: Ceros hasta 6D00h (el descompresor empieza alli)
;   0x6bfb..0x6d00  (261 bytes)
DATA_relleno_6D00:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6bfb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c0b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c1b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c2b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c3b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c4b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c5b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c6b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c7b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c8b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6c9b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cab  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cbb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ccb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6cdb  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 6ceb  ................
	defb 000h,000h,000h,000h,000h	; 6cfb

; ======================================================================
; CODIGO 0x6d00..0x6db0  (176 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Descomprime DE en HL: 00-7F ese byte; 80-BF n: (n & 3F) + 1 veces el siguiente; C0-FE n ... FF:
; (n & 3F) + 1 veces la tira hasta el FF; FF: se acabo. Devuelve en BC los bytes escritos.
; ----------------------------------------------------------------------
descomprime:
	push ix		;6d00   ; guarda IX y el principio
	push hl			;6d02
L_6D03:
	ld a,(de)			;6d03   ; el byte
	inc de			;6d04   ; el siguiente
	cp 080h		;6d05   ; menos de 80h: tal cual
	jr nc,L_6D0D		;6d07   ; 80h o mas
	ld (hl),a			;6d09   ; tal cual
	inc hl			;6d0a
	jr L_6D03		;6d0b   ; el siguiente
L_6D0D:
	cp 0ffh		;6d0d   ; FF: se acabo
	jr z,fin_descomprime		;6d0f   ; (FF)
	bit 6,a		;6d11   ; el bit 6: una tira
	jr nz,tira		;6d13   ; (bit 6)
	call cuantas		;6d15   ; C = cuantas veces, A = el byte
repite:
	ld (hl),a			;6d18   ; el byte...
	inc hl			;6d19
	dec c			;6d1a   ; ...C veces
	jr nz,repite		;6d1b
	inc de			;6d1d   ; tras el byte
	jr L_6D03		;6d1e   ; el siguiente
tira:
	call cuantas		;6d20   ; C = cuantas veces
L_6D23:
	push de			;6d23   ; el principio de la tira
	pop ix		;6d24   ; IX = el principio de la tira
tira_copia:
	ld a,(ix+000h)		;6d26
	cp 0ffh		;6d29   ; hasta el FF
	jr z,tira_otra		;6d2b   ; FF: fin de la tira
	ld (hl),a			;6d2d   ; copia
	inc hl			;6d2e
	inc ix		;6d2f
	jr tira_copia		;6d31   ; sigue
tira_otra:
	dec c			;6d33   ; otra vez la tira
	jr nz,L_6D23		;6d34   ; otra vez
	push ix		;6d36
	pop de			;6d38
	inc de			;6d39   ; DE tras el FF
	jr L_6D03		;6d3a   ; el siguiente
fin_descomprime:
	pop bc			;6d3c   ; BC = el principio
	or a			;6d3d
	push hl			;6d3e
	sbc hl,bc		;6d3f   ; BC = lo escrito
	ld b,h			;6d41
	ld c,l			;6d42
	pop hl			;6d43
	pop ix		;6d44
	ret			;6d46   ; hecho
cuantas:
	and 03fh		;6d47   ; C = (A & 3F) + 1
	inc a			;6d49   ; + 1
	ld c,a			;6d4a
	ld a,(de)			;6d4b   ; A = el byte siguiente
	ret			;6d4c   ; hecho

; ----------------------------------------------------------------------
; HL = la loseta del mapa de C600 en la posicion B = X, C = Y (fila (Y + 1) / 8, columna X / 8).
; ----------------------------------------------------------------------
loseta_de:
	push bc			;6d4d
	srl b		;6d4e   ; la columna
	srl b		;6d50   ; X / 8
	srl b		;6d52
	inc c			;6d54   ; la fila...
	ld a,c			;6d55
	and 0f8h		;6d56   ; (Y + 1) & F8h
	ld c,a			;6d58
	ld a,b			;6d59
	ld b,000h		;6d5a   ; (16 bits)
	sla c		;6d5c   ; ...x 32
	rl b		;6d5e
	sla c		;6d60
	rl b		;6d62
	ld hl,0c600h		;6d64   ; en C600
	add hl,bc			;6d67   ; + la fila
	ld c,a			;6d68
	ld b,000h		;6d69
	add hl,bc			;6d6b   ; + la columna
	pop bc			;6d6c
	ret			;6d6d   ; hecho

; ----------------------------------------------------------------------
; Los patrones y colores del sprite C038 (tipo) con la direccion C04D y el cuadro C055 al hueco C039
; de la VRAM: el banco de p01:6DB0, la ficha de p01:7400, los dibujos de A000 (o la RAM D000 en
; espejo) y los colores de A138.
; ----------------------------------------------------------------------
patrones:
	push ix		;6d6e
	ld a,(0c038h)		;6d70   ; el tipo
	ld c,a			;6d73
	ld b,000h		;6d74   ; (16 bits)
	ld hl,06db0h		;6d76   ; el banco del tipo
	add hl,bc			;6d79   ; la tabla de bancos
	ld a,(hl)			;6d7a
	call 04079h		;6d7b   ; a 0xA000
	ld a,(0c038h)		;6d7e
	ld hl,07400h		;6d81   ; la ficha del tipo
	call palabra		;6d84   ; la palabra del tipo
	ld a,(0c04dh)		;6d87   ; la lista de su direccion
	and 007h		;6d8a   ; (0-7)
	call palabra		;6d8c   ; la de la direccion
	ld a,(0c055h)		;6d8f   ; el cuadro
	ld b,a			;6d92   ; B = el cuadro
	ld a,(hl)			;6d93   ; el tamano de cada cuadro: n + 1
	and 07fh		;6d94   ; n...
	inc a			;6d96   ; ...+ 1
	ld c,a			;6d97
	ld a,b			;6d98
	ld b,000h		;6d99
salta_cuadros:
	ld b,000h		;6d9b
	or a			;6d9d   ; quedan cuadros por saltar?
	jr z,cuadro_listo		;6d9e   ; no: este
	add hl,bc			;6da0   ; + el tamano
	dec a			;6da1   ; uno menos
	jr salta_cuadros		;6da2
cuadro_listo:
	push hl			;6da4
	pop ix		;6da5   ; IX = el cuadro
	call dibujos		;6da7   ; los dibujos
	call colores		;6daa   ; los colores
	pop ix		;6dad   ; hecho
	ret			;6daf

; ----------------------------------------------------------------------
; DATOS sprite_banco: El banco de los dibujos de cada tipo de sprite
;   (p01:6D76)
;   0x6db0..0x6ddc  (44 bytes)
DATA_sprite_banco:
	defb 00fh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00eh,00fh,00eh,00eh,00eh,00eh,00eh,00fh	; 6db0  ................
	defb 00fh,00eh,00eh,00eh,00eh,00eh,00eh,009h,00fh,00fh,00fh,00fh,00eh,00eh,00fh,009h	; 6dc0  ................
	defb 009h,009h,009h,009h,009h,009h,00eh,009h,009h,009h,009h,009h	; 6dd0  ............

; ======================================================================
; CODIGO 0x6ddc..0x6e9e  (194 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los n dibujos del cuadro (IX) a los patrones del hueco C039 (p01:7710): de la tabla de A000 o,
; con el bit 7, de la de RAM de p01:78E0 (los del banco 15 en espejo).
; ----------------------------------------------------------------------
dibujos:
	push ix		;6ddc
	ld hl,0a000h		;6dde   ; la tabla del banco
	ld a,(ix+000h)		;6de1   ; n | espejo
	bit 7,a		;6de4   ; espejo?
	jr z,dibujos_tabla		;6de6   ; sin el bit 7: los del banco
	and 07fh		;6de8   ; n
	ld hl,078e0h		;6dea   ; con el bit 7: los de RAM
dibujos_tabla:
	ld (0c08bh),hl		;6ded   ; (C08B)
	ld (0c003h),a		;6df0   ; cuantos
	ld a,(0c039h)		;6df3   ; el hueco
	ld hl,07710h		;6df6   ; la direccion de VRAM del hueco
	call palabra		;6df9   ; su palabra
	ld (0c07bh),hl		;6dfc   ; (C07B)
dibujo:
	ld a,(ix+001h)		;6dff   ; el numero del dibujo
	ld hl,(0c08bh)		;6e02   ; la tabla
	call palabra		;6e05   ; su palabra
	ld de,(0c07bh)		;6e08   ; la VRAM
	ld bc,00020h		;6e0c   ; 32 bytes
	call a_vram		;6e0f   ; 32 bytes a la VRAM
	ld hl,(0c07bh)		;6e12   ; la VRAM + 32
	ld bc,00020h		;6e15   ; el patron siguiente
	add hl,bc			;6e18
	ld (0c07bh),hl		;6e19
	inc ix		;6e1c   ; el siguiente numero
	ld a,(0c003h)		;6e1e
	dec a			;6e21   ; uno menos
	ld (0c003h),a		;6e22
	jp nz,dibujo		;6e25   ; el siguiente
	pop ix		;6e28
	ret			;6e2a   ; hecho

; ----------------------------------------------------------------------
; Los colores de los n dibujos (16 bytes cada uno, la palabra de A138) a la tabla de colores del
; hueco C039 (p01:7744).
; ----------------------------------------------------------------------
colores:
	ld a,(0c039h)		;6e2b   ; el hueco
	ld hl,07744h		;6e2e   ; la tabla de los colores de los huecos
	call palabra		;6e31
	ld (0c07bh),hl		;6e34   ; (C07B)
	ld a,(ix+000h)		;6e37   ; n
	and 07fh		;6e3a
	ld (0c003h),a		;6e3c   ; (C003)
color:
	ld a,(ix+001h)		;6e3f   ; el numero
	ld hl,0a138h		;6e42   ; su palabra en A138
	call palabra		;6e45
	ld de,(0c07bh)		;6e48   ; la VRAM
	ld bc,00010h		;6e4c   ; 16 bytes
	call a_vram		;6e4f   ; 16 bytes a la VRAM
	ld hl,(0c07bh)		;6e52   ; la VRAM + 16
	ld bc,00010h		;6e55
	add hl,bc			;6e58
	ld (0c07bh),hl		;6e59
	inc ix		;6e5c   ; el siguiente
	ld a,(0c003h)		;6e5e
	dec a			;6e61   ; uno menos
	ld (0c003h),a		;6e62
	jp nz,color		;6e65   ; el siguiente
	ret			;6e68   ; hecho

; ----------------------------------------------------------------------
; Coloca los sprites del tipo C038 desde el primero (IY): p01:6E9E, b y b pares (dY, dX) desde el
; anterior; el patron, 4 mas.
; ----------------------------------------------------------------------
coloca:
	ld a,(0c038h)		;6e69   ; el tipo
	ld hl,06e9eh		;6e6c   ; la tabla de las posiciones
	call palabra		;6e6f
	ld b,(hl)			;6e72   ; cuantos mas
	inc hl			;6e73   ; los pares
	ld a,b			;6e74
	or a			;6e75   ; ninguno
	ret z			;6e76
	push iy		;6e77   ; guarda IY
coloca_uno:
	ld a,(iy+000h)		;6e79
	add a,(hl)			;6e7c   ; Y + dY
	ld (iy+004h),a		;6e7d
	inc hl			;6e80   ; dX
	ld a,(iy+001h)		;6e81
	add a,(hl)			;6e84   ; X + dX
	ld (iy+005h),a		;6e85   ; (IY+5)
	ld a,(iy+002h)		;6e88   ; el patron...
	add a,004h		;6e8b   ; el patron + 4
	ld (iy+006h),a		;6e8d   ; (IY+6)
	inc hl			;6e90   ; el par siguiente
	inc iy		;6e91   ; el sprite siguiente
	inc iy		;6e93
	inc iy		;6e95
	inc iy		;6e97
	djnz coloca_uno		;6e99   ; los b
	pop iy		;6e9b
	ret			;6e9d   ; hecho

; ----------------------------------------------------------------------
; DATOS sprite_posiciones: Las 33 palabras de las posiciones de los sprites de
;   cada tipo (p01:6E6C)
;   0x6e9e..0x6ee0  (66 bytes)
DATA_sprite_posiciones:
	defb 0e0h,06eh,0fbh,06eh,0fbh,06eh,0fbh,06eh,0fbh,06eh,0fbh,06eh,0fbh,06eh,001h,06fh	; 6e9e  .n.n.n.n.n.n.n.o
	defb 0e9h,06eh,0e9h,06eh,00ch,06fh,0fbh,06eh,0e9h,06eh,0e9h,06eh,0feh,06eh,0e9h,06eh	; 6eae  .n.n.o.n.n.n.n.n
	defb 0e9h,06eh,0fbh,06eh,0fbh,06eh,0fbh,06eh,0feh,06eh,0f0h,06eh,0e9h,06eh,01bh,06fh	; 6ebe  .n.n.n.n.n.n.n.o
	defb 020h,06fh,0fbh,06eh,0fbh,06eh,0fbh,06eh,0fbh,06eh,0e9h,06eh,0f0h,06eh,0fbh,06eh	; 6ece   o.n.n.n.n.n.n.n
	defb 0fbh,06eh	; 6ede

; ----------------------------------------------------------------------
; DATOS sprite_posiciones_listas: b y b pares (dY, dX) de cada tipo (p01:6E72)
;   0x6ee0..0x6f4f  (111 bytes)
DATA_sprite_posiciones_listas:
	defb 004h,000h,000h,000h,000h,010h,000h,000h,000h,003h,000h,000h,010h,000h,000h,000h	; 6ee0  ................
	defb 005h,000h,000h,000h,000h,010h,000h,000h,000h,000h,000h,001h,000h,000h,000h,000h	; 6ef0  ................
	defb 000h,005h,000h,010h,000h,010h,000h,0e0h,000h,010h,000h,010h,007h,000h,010h,000h	; 6f00  ................
	defb 0f0h,000h,010h,010h,0f0h,000h,010h,000h,0f0h,000h,010h,002h,000h,000h,000h,000h	; 6f10  ................
	defb 017h,000h,010h,000h,010h,000h,000h,010h,0e0h,000h,010h,000h,010h,000h,000h,010h	; 6f20  ................
	defb 0e0h,000h,010h,000h,010h,000h,000h,0e0h,0e0h,000h,000h,000h,020h,000h,000h,010h	; 6f30  ............ ...
	defb 0e0h,000h,000h,000h,020h,000h,000h,010h,0e0h,000h,000h,000h,020h,000h,000h	; 6f40  .... ....... ..

; ======================================================================
; CODIGO 0x6f4f..0x6fda  (139 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los atributos de los 32 sprites (C100-C17F) a la VRAM (7600h) y C058 = 0.
; ----------------------------------------------------------------------
vuelca_atributos:
	ld hl,0c100h		;6f4f   ; los 32 sprites desde C100
	ld de,07600h		;6f52   ; a la tabla de atributos
	ld bc,00080h		;6f55   ; 128 bytes
	call a_vram		;6f58
	xor a			;6f5b
	ld (0c058h),a		;6f5c   ; (C058)
	ret			;6f5f   ; hecho

; ----------------------------------------------------------------------
; Choca el sprite de 16 de ancho en B = X, C = Y con el decorado? Z si. Mira dos columnas (X y X + 15)
; y las filas de p01:6FDA segun el tipo (C038): Y, Y + 7 y n mas de 8 en 8. Una loseta es pared si no
; es 0 y no esta en el tramo libre de la fase (p01:7045). En la fase 7 con C0E0 solo mira los pies.
; ----------------------------------------------------------------------
choca:
	xor a			;6f60   ; C044 = 0: nada aun
	ld (0c044h),a		;6f61
	push hl			;6f64
	ld a,(0c0e0h)		;6f65   ; la fase 7 con C0E0: los pies
	or a			;6f68
	jr nz,choca_pies		;6f69
	ld a,(0c038h)		;6f6b
	ld hl,06fdah		;6f6e   ; las filas de su tipo
	call palabra		;6f71   ; su palabra
	ex de,hl			;6f74   ; E = las filas
	ld d,e			;6f75   ; (el segundo byte no se lee)
	ld a,002h		;6f76   ; dos columnas
choca_col:
	ld (0c003h),a		;6f78   ; (C003)
	push bc			;6f7b   ; guarda X/Y
	call loseta_de		;6f7c   ; la loseta de arriba
	call pared		;6f7f   ; pared?
	ld a,007h		;6f82   ; Y + 7
	add a,c			;6f84   ; Y + 7
	ld c,a			;6f85
	call loseta_de		;6f86   ; la loseta
	call pared		;6f89   ; pared?
choca_fila:
	ld a,008h		;6f8c   ; de 8 en 8
	add a,c			;6f8e   ; Y + 8
	ld c,a			;6f8f
	call loseta_de		;6f90   ; la loseta
	call pared		;6f93   ; pared?
	dec e			;6f96   ; una fila menos
	jr nz,choca_fila		;6f97   ; la siguiente
	ld e,d			;6f99   ; E otra vez
	pop bc			;6f9a   ; X/Y otra vez
	ld a,00fh		;6f9b   ; la otra columna (X + 15)
	add a,b			;6f9d   ; X + 15
	ld b,a			;6f9e
	ld a,(0c003h)		;6f9f   ; la columna...
	dec a			;6fa2   ; ...siguiente
	jr nz,choca_col		;6fa3   ; la otra
	ld a,(0c044h)		;6fa5   ; C044 = 1: algo choca
	cp 001h		;6fa8   ; Z si choca
	pop hl			;6faa
	ret			;6fab   ; hecho

; ----------------------------------------------------------------------
; El laberinto de la fase 7 (C0E0): solo los pies (Y + 31, X y X + 8). Si chocan arriba del todo
; (Y + 31 <= 27h), C013 = 5: la habitacion siguiente.
; ----------------------------------------------------------------------
choca_pies:
	ld a,01fh		;6fac   ; Y + 31: los pies
	add a,c			;6fae
	ld c,a			;6faf
	push bc			;6fb0
	call loseta_de		;6fb1   ; la loseta
	call pared		;6fb4   ; pared?
	pop bc			;6fb7
	ld a,008h		;6fb8   ; X + 8
	add a,b			;6fba
	ld b,a			;6fbb
	push bc			;6fbc
	call loseta_de		;6fbd   ; la loseta
	call pared		;6fc0   ; pared?
	pop bc			;6fc3
	ld a,(0c044h)		;6fc4
	cp 001h		;6fc7   ; Z si choca
	pop hl			;6fc9
	jr z,choca_arriba		;6fca   ; choca: mira si es arriba
	ret			;6fcc   ; hecho
choca_arriba:
	push af			;6fcd
	ld a,027h		;6fce   ; 27h
	cp c			;6fd0
	jr c,L_6FD8		;6fd1   ; mas abajo: nada
	ld a,005h		;6fd3   ; C013 = 5
	ld (0c013h),a		;6fd5   ; (C013 = 5)
L_6FD8:
	pop af			;6fd8
	ret			;6fd9   ; hecho (Z)

; ----------------------------------------------------------------------
; DATOS choque_filas: Las filas que mira p01:6F60 de cada tipo (el primer
;   byte; el segundo no se lee)
;   0x6fda..0x7020  (70 bytes)
DATA_choque_filas:
	defb 003h,00fh,001h,00fh,001h,00fh,001h,00fh,001h,00fh,001h,00fh,001h,00fh,001h,02fh	; 6fda  .............../
	defb 003h,00fh,003h,00fh,003h,011h,001h,00fh,003h,00fh,003h,00fh,001h,00fh,003h,00fh	; 6fea  ................
	defb 003h,00fh,001h,00fh,001h,00fh,001h,00fh,001h,00fh,003h,00fh,003h,00fh,001h,00fh	; 6ffa  ................
	defb 001h,00fh,001h,00fh,001h,00fh,001h,00fh,001h,00fh,001h,00fh,001h,000h,001h,000h	; 700a  ................
	defb 001h,000h,001h,000h,001h,000h	; 701a

; ======================================================================
; CODIGO 0x7020..0x7045  (37 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; C044 |= 1 si la loseta (HL) es pared: ni 0 ni del tramo [primera, ultima) de la fase (p01:7045).
; ----------------------------------------------------------------------
pared:
	push bc			;7020
	push hl			;7021
	ld hl,07045h		;7022   ; el tramo de la fase
	ld a,(0c036h)		;7025
	call palabra		;7028   ; su palabra
	ld b,h			;702b   ; B = la ultima
	ld c,l			;702c   ; C = la primera
	pop hl			;702d
	ld a,(hl)			;702e   ; la loseta
	or a			;702f   ; (0)
	jr z,libre		;7030   ; 0: libre
	cp c			;7032   ; por debajo del tramo: pared
	ld c,001h		;7033   ; (1)
	jr c,pared_si		;7035   ; (menor)
	cp b			;7037   ; por encima: pared
	jr nc,pared_si		;7038   ; (mayor o igual)
libre:
	ld c,000h		;703a   ; C = 0: libre
pared_si:
	ld a,(0c044h)		;703c   ; C044 |= C
	or c			;703f
	ld (0c044h),a		;7040
	pop bc			;7043
	ret			;7044   ; hecho

; ----------------------------------------------------------------------
; DATOS tramo_libre: Las losetas que no son pared de cada fase: la primera y
;   la ultima + 1 (p01:7022)
;   0x7045..0x7059  (20 bytes)
DATA_tramo_libre:
	defb 008h,04fh,050h,05fh,017h,037h,010h,063h,005h,008h,007h,027h,014h,02ah,001h,005h	; 7045  .OP_.7.c...'.*..
	defb 01ah,024h,000h,001h	; 7055

; ======================================================================
; CODIGO 0x7059..0x70a4  (75 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; Los 32 bytes del patron IX en espejo a IY: cada byte del reves (p01:7089) y las dos mitades
; cambiadas (la columna izquierda a la derecha).
; ----------------------------------------------------------------------
espejo32:
	push bc			;7059
	push ix		;705a
	push iy		;705c
	ld (0c08fh),iy		;705e   ; guarda IY
	ld bc,00010h		;7062   ; la mitad derecha primero
	add iy,bc		;7065   ; IY + 16
	ld de,00010h		;7067   ; 16 bytes
espejo_byte:
	call al_reves		;706a   ; el byte del reves...
	ld (iy+000h),b		;706d   ; ...a IY
	inc iy		;7070
	inc ix		;7072
	dec e			;7074   ; los 16
	jr nz,espejo_byte		;7075
	ld iy,(0c08fh)		;7077   ; la otra mitad
	inc d			;707b   ; la primera vez: D <> 0...
	ld d,0ffh		;707c   ; ...D = FF, otros 16...
	ld e,010h		;707e
	jp nz,espejo_byte		;7080   ; ...desde el principio
	pop iy		;7083
	pop ix		;7085
	pop bc			;7087
	ret			;7088   ; hecho

; ----------------------------------------------------------------------
; B = el byte (IX) con los bits del reves.
; ----------------------------------------------------------------------
al_reves:
	ld c,008h		;7089   ; 8 bits
	ld a,(ix+000h)		;708b   ; el byte
L_708E:
	rra			;708e   ; el de la derecha...
	rl b		;708f   ; ...a la izquierda de B
	dec c			;7091
	jr nz,L_708E		;7092   ; los 8
	ret			;7094   ; hecho

; ----------------------------------------------------------------------
; C = B & 0F, B = B >> 4.
; ----------------------------------------------------------------------
nibbles:
	push af			;7095
	ld a,b			;7096
	and 00fh		;7097   ; el nibble bajo
	ld c,a			;7099
	srl b		;709a   ; el alto
	srl b		;709c
	srl b		;709e
	srl b		;70a0
	pop af			;70a2
	ret			;70a3   ; hecho

; ----------------------------------------------------------------------
; DATOS resto_70A4: `srl a` tres veces y `ret`: A / 8; sin referencia: ningun
;   operando del codigo apunta aqui y el trazado no tiene puntos ciegos, asi
;   que ningun camino llega
;   0x70a4..0x70ab  (7 bytes)
DATA_resto_70A4:
	defb 0cbh,03fh,0cbh,03fh,0cbh,03fh,0c9h	; 70a4

; ======================================================================
; CODIGO 0x70ab..0x71a6  (251 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; HL = la palabra A de la tabla HL.
; ----------------------------------------------------------------------
palabra:
	push de			;70ab
	add a,a			;70ac   ; x 2
	ld e,a			;70ad
	ld a,000h		;70ae
	adc a,a			;70b0   ; (con el acarreo)
	ld d,a			;70b1
	add hl,de			;70b2   ; HL + A x 2
	ld e,(hl)			;70b3   ; la palabra
	inc hl			;70b4
	ld d,(hl)			;70b5
	ex de,hl			;70b6   ; a HL
	pop de			;70b7
	ret			;70b8   ; hecho

; ----------------------------------------------------------------------
; BC bytes de HL a la VRAM en DE (17 bits: R14 con los dos altos), con OTIR.
; ----------------------------------------------------------------------
a_vram:
	ld b,c			;70b9   ; B = cuantos (hasta 256)
	ld a,(00007h)		;70ba   ; el puerto del VDP + 1
	inc a			;70bd
	ld c,a			;70be
	xor a			;70bf
	di			;70c0   ; sin interrupciones
	out (c),a		;70c1   ; el valor...
	ld a,0adh		;70c3   ; R45 = 0
	out (c),a		;70c5   ; ...al registro 45 (80h + 2Dh)
	ld a,d			;70c7   ; R14 = DE >> 14
	rlca			;70c8
	rlca			;70c9
	and 003h		;70ca   ; los dos bits altos de la direccion
	out (c),a		;70cc
	ld a,08eh		;70ce   ; ...al registro 14
	out (c),a		;70d0
	ld a,e			;70d2   ; la direccion
	out (c),a		;70d3
	ld a,d			;70d5   ; los 6 de arriba...
	and 03fh		;70d6
	or 040h		;70d8   ; ...+ 40h: escribir
	out (c),a		;70da
	dec c			;70dc   ; el puerto de datos
	otir		;70dd   ; los bytes
	ei			;70df   ; ya se puede
	ret			;70e0   ; hecho

; ----------------------------------------------------------------------
; El marcador entero: STAGE/LIFE/GUM, la fase, el chicle, los corazones y el dinero.
; ----------------------------------------------------------------------
marcador:
	call marcador_textos		;70e1   ; STAGE, LIFE, GUM y $
	call marcador_fase		;70e4   ; la fase
	call marcador_chicle		;70e7   ; el chicle
	call corazones		;70ea   ; los corazones
	call marcador_dinero		;70ed   ; el dinero
	ret			;70f0   ; hecho
marcador_fase:
	ld de,00020h		;70f1   ; en 0020h
	ld a,(0c036h)		;70f4   ; la fase + EEh: la letra del numero
	add a,0eeh		;70f7
	ld c,a			;70f9
	call letra		;70fa   ; la letra
	ret			;70fd   ; hecho
marcador_dinero:
	ld hl,(0c05fh)		;70fe   ; el dinero
	call cifras		;7101   ; C05F en cifras
	ld de,00460h		;7104   ; en 0460h
	ld hl,0c06fh		;7107   ; las cifras
	call texto		;710a
	ret			;710d   ; hecho

; ----------------------------------------------------------------------
; Escribe la cadena HL en la VRAM DE: FF acaba, FE salta a la linea siguiente (+400h), otro byte es
; una letra (p01:71B0).
; ----------------------------------------------------------------------
texto:
	ld (0c089h),de		;710e   ; la VRAM del principio de la linea
L_7112:
	ld a,(hl)			;7112   ; el byte
	inc hl			;7113
	ld c,a			;7114
	inc a			;7115
	ret z			;7116   ; FF: hecho
	inc a			;7117
	jr z,texto_linea		;7118   ; FE: linea siguiente
	call letra		;711a   ; la letra
	inc de			;711d   ; la siguiente columna (4 bytes)
	inc de			;711e
	inc de			;711f
	inc de			;7120
	jr L_7112		;7121   ; el siguiente
texto_linea:
	ex de,hl			;7123
	ld hl,(0c089h)		;7124   ; el principio de la linea...
	ld bc,00400h		;7127
	add hl,bc			;712a   ; ...+ 400h (8 lineas)
	ld (0c089h),hl		;712b
	ex de,hl			;712e
	jr L_7112		;712f   ; sigue

; ----------------------------------------------------------------------
; El chicle elegido en el marcador (el tipo 18h + C043 en C164) y cuantos quedan; el chicle 0 siempre
; tiene 4 (C080).
; ----------------------------------------------------------------------
marcador_chicle:
	push iy		;7131
	ld a,004h		;7133   ; el chicle 0: siempre 4
	ld (0c080h),a		;7135
	ld iy,0c164h		;7138   ; su sprite en C164
	ld (iy+000h),0ffh		;713c   ; Y = FFh (la primera linea)
	ld (iy+001h),098h		;7140   ; X = 98h
	ld (iy+002h),064h		;7144   ; el patron 64h
	ld a,(0c043h)		;7148   ; el chicle
	ld c,a			;714b
	add a,018h		;714c   ; el tipo 18h + chicle
	ld (0c038h),a		;714e
	ld b,000h		;7151
	ld hl,0c080h		;7153   ; los que quedan...
	add hl,bc			;7156
	ld a,(hl)			;7157
	ld (0c055h),a		;7158   ; ...el cuadro: el globo de ese tamano
	xor a			;715b
	ld (0c04dh),a		;715c   ; (C04D = 0)
	ld a,013h		;715f
	ld (0c039h),a		;7161   ; el hueco 13h
	call patrones		;7164   ; sus patrones
	call vuelca_atributos		;7167   ; a la VRAM
	pop iy		;716a
	ret			;716c   ; hecho

; ----------------------------------------------------------------------
; HL en cuatro cifras (1000, 100, 10, 1) a C06F, acabadas en FF.
; ----------------------------------------------------------------------
cifras:
	ld ix,0c06fh		;716d   ; a C06F
	ld bc,003e8h		;7171   ; los millares
	call cifra		;7174
	ld bc,00064h		;7177   ; las centenas
	call cifra		;717a
	ld bc,0000ah		;717d   ; las decenas
	call cifra		;7180
	ld bc,00001h		;7183   ; las unidades
	call cifra		;7186
	ld (ix+000h),0ffh		;7189   ; FF al final
	ret			;718d   ; hecho
cifra:
	xor a			;718e   ; A = 0
L_718F:
	inc a			;718f   ; cuantas veces cabe BC
	sbc hl,bc		;7190
	jr nc,L_718F		;7192
	dec a			;7194   ; una de mas
	add hl,bc			;7195   ; repone
	push hl			;7196
	ld hl,071a6h		;7197   ; la letra de esa cifra (p01:71A6)
	ld c,a			;719a
	ld b,000h		;719b
	add hl,bc			;719d
	ld a,(hl)			;719e
	pop hl			;719f
	ld (ix+000h),a		;71a0   ; a la cadena
	inc ix		;71a3
	ret			;71a5   ; hecho

; ----------------------------------------------------------------------
; DATOS cifras: Las letras de las cifras 0-9 (p01:7197): F7, EE-F6
;   0x71a6..0x71b0  (10 bytes)
DATA_cifras:
	defb 0f7h,0eeh,0efh,0f0h,0f1h,0f2h,0f3h,0f4h,0f5h,0f6h	; 71a6  ..........

; ======================================================================
; CODIGO 0x71b0..0x723f  (143 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; La letra C (32 bytes: 8 lineas de 4, del banco 12 desde A000) a la VRAM DE.
; ----------------------------------------------------------------------
letra:
	push bc			;71b0
	push de			;71b1
	push hl			;71b2
	ld b,020h		;71b3   ; 32 bytes por letra
	call 04082h		;71b5   ; BC = C x 32
	ld a,00ch		;71b8   ; el banco 12
	call 04079h		;71ba
	ld hl,0a000h		;71bd   ; desde A000
	add hl,bc			;71c0
	ld a,008h		;71c1   ; 8 lineas
L_71C3:
	ld (0c005h),a		;71c3   ; (C005)
	push hl			;71c6
	push de			;71c7
	ld bc,00004h		;71c8   ; 4 bytes...
	call 0005ch		;71cb   ; BIOS LDIRVM - Block transfers to VRAM from memory | ...a la VRAM (LDIRVM)
	pop de			;71ce
	pop hl			;71cf
	ld bc,00004h		;71d0   ; la linea siguiente de la letra
	add hl,bc			;71d3
	ex de,hl			;71d4
	ld bc,00080h		;71d5   ; la de la VRAM (+80h)
	add hl,bc			;71d8
	ex de,hl			;71d9
	ld a,(0c005h)		;71da
	dec a			;71dd   ; una menos
	jp nz,L_71C3		;71de   ; la siguiente
	pop hl			;71e1
	pop de			;71e2
	pop bc			;71e3
	ret			;71e4   ; hecho

; ----------------------------------------------------------------------
; Los tres textos del marcador (p01:728D, 7299, 729D).
; ----------------------------------------------------------------------
marcador_textos:
	ld hl,0728dh		;71e5   ; STAGE...
	ld de,00008h		;71e8   ; ...en 0008h
	call texto		;71eb
	ld hl,07299h		;71ee   ; LIFE...
	ld de,00440h		;71f1   ; ...en 0440h
	call texto		;71f4
	ld hl,0729dh		;71f7   ; $...
	ld de,00458h		;71fa   ; ...en 0458h
	call texto		;71fd
	ret			;7200   ; hecho

; ----------------------------------------------------------------------
; Los corazones de las vidas (C07F) en 041Ch.
; ----------------------------------------------------------------------
corazones:
	ld de,0041ch		;7201   ; en 041Ch
	ld a,(0c07fh)		;7204   ; cuantas vidas
L_7207:
	ld (0c003h),a		;7207   ; (C003)
	ld c,0fch		;720a   ; la letra FCh: el corazon
	call letra		;720c
	inc de			;720f   ; la siguiente (4 bytes)
	inc de			;7210
	inc de			;7211
	inc de			;7212
	ld a,(0c003h)		;7213
	dec a			;7216   ; una menos
	jr nz,L_7207		;7217   ; la siguiente
	ret			;7219   ; hecho

; ----------------------------------------------------------------------
; Borra el corazon de la vida C07F (4 bytes x 8 lineas a 0).
; ----------------------------------------------------------------------
borra_corazon:
	ld hl,0041ch		;721a   ; en 041Ch...
	ld a,(0c07fh)		;721d   ; ...+ vida x 4
	add a,a			;7220
	add a,a			;7221
	ld c,a			;7222
	ld b,000h		;7223
	add hl,bc			;7225
	ld a,008h		;7226   ; 8 lineas
L_7228:
	ld (0c003h),a		;7228
	xor a			;722b   ; 0...
	ld bc,00004h		;722c   ; ...4 bytes (BIGFIL)
	push hl			;722f
	call 0016bh		;7230   ; BIOS BIGFIL - Same function as FILVRM (with 16-bit VRAM-address)
	pop hl			;7233
	ld bc,00080h		;7234   ; la linea siguiente (+80h)
	add hl,bc			;7237
	ld a,(0c003h)		;7238
	dec a			;723b   ; una menos
	jr nz,L_7228		;723c   ; la siguiente
	ret			;723e   ; hecho

; ----------------------------------------------------------------------
; DATOS fundido_sin_uso: Un fundido a negro: copia la paleta de la fase a C0BD
;   y la oscurece en 7 pasos de 5 cuadros (p00:4367 la pone); sin referencia:
;   ningun operando del codigo apunta aqui y el trazado no tiene puntos
;   ciegos, asi que ningun camino llega
;   0x723f..0x728d  (78 bytes)
DATA_fundido_sin_uso:
	defb 03ah,036h,0c0h,021h,078h,077h,0cdh,0abh,070h,011h,0bdh,0c0h,001h,01eh,000h,0edh	; 723f  :6.!xw..p.......
	defb 0b0h,03eh,007h,032h,003h,0c0h,0cdh,06ah,072h,021h,0bdh,0c0h,0cdh,067h,043h,03eh	; 724f  .>.2...jr!...gC>
	defb 005h,032h,091h,0c0h,03ah,003h,0c0h,03dh,020h,0e9h,0c9h,03ah,091h,0c0h,0b7h,020h	; 725f  .2..:..= ..:...
	defb 0fah,03eh,00fh,021h,0bdh,0c0h,032h,004h,0c0h,07eh,0d6h,011h,038h,001h,077h,023h	; 726f  .>.!..2..~..8.w#
	defb 07eh,03dh,0feh,0ffh,038h,001h,077h,023h,03ah,004h,0c0h,020h,0e9h,0c9h	; 727f  ~=..8.w#:.. ..

; ----------------------------------------------------------------------
; DATOS texto_stage: STAGE- (FE) LIFE: letras del banco 12 (p01:71E5)
;   0x728d..0x7299  (12 bytes)
DATA_texto_stage:
	defb 0dch,0d0h,0e2h,0f8h,0d7h,0adh,0feh,0e6h,0d4h,0d8h,0d7h,0ffh	; 728d  ............

; ----------------------------------------------------------------------
; DATOS texto_gum: GUM (p01:71EE)
;   0x7299..0x729d  (4 bytes)
DATA_texto_gum:
	defb 0f8h,0f9h,0fah,0ffh	; 7299

; ----------------------------------------------------------------------
; DATOS texto_dinero: S-000000: el dinero del marcador (p01:71F7)
;   0x729d..0x72a7  (10 bytes)
DATA_texto_dinero:
	defb 0dch,0adh,0f7h,0f7h,0f7h,0f7h,0f7h,0f7h,0ffh,000h	; 729d  ..........

; ----------------------------------------------------------------------
; DATOS relleno_7400: Ceros hasta 7400h, donde empiezan las tablas de los
;   sprites
;   0x72a7..0x7400  (345 bytes)
DATA_relleno_7400:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 72f7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7307  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7317  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7327  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7337  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7347  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7357  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7367  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7377  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7387  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7397  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73a7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73b7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73c7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73d7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73e7  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h	; 73f7  .........

; ----------------------------------------------------------------------
; DATOS sprite_tipos: Las 42 palabras de los tipos de sprite: su tabla de
;   direcciones (p01:6D84)
;   0x7400..0x7454  (84 bytes)
DATA_sprite_tipos:
	defb 054h,074h,07eh,074h,080h,074h,082h,074h,084h,074h,088h,074h,08ah,074h,08ch,074h	; 7400  Tt~t.t.t.t.t.t.t
	defb 08eh,074h,0a0h,074h,090h,074h,092h,074h,094h,074h,09eh,074h,0a4h,074h,0a6h,074h	; 7410  .t.t.t.t.t.t.t.t
	defb 0aeh,074h,0b4h,074h,092h,074h,084h,074h,0ceh,074h,0b6h,074h,094h,074h,0b8h,074h	; 7420  .t.t.t.t.t.t.t.t
	defb 068h,074h,06ch,074h,070h,074h,074h,074h,07ch,074h,060h,074h,064h,074h,0bah,074h	; 7430  htltpttt|t`tdt.t
	defb 0bch,074h,0beh,074h,0c0h,074h,0c2h,074h,0c4h,074h,0c6h,074h,0c8h,074h,0cah,074h	; 7440  .t.t.t.t.t.t.t.t
	defb 0cch,074h,0d0h,074h	; 7450

; ----------------------------------------------------------------------
; DATOS sprite_direcciones: Las tablas de direcciones de cada tipo: la lista
;   de cuadros de cada direccion (p01:6D8C)
;   0x7454..0x74dc  (136 bytes)
DATA_sprite_direcciones:
	defb 0f4h,074h,0dch,074h,012h,075h,00ch,075h,018h,075h,01fh,075h,023h,075h,028h,075h	; 7454  .t.t.u.u.u.u#u(u
	defb 02fh,075h,04ah,075h,065h,075h,06fh,075h,079h,075h,083h,075h,08dh,075h,097h,075h	; 7464  /uJueuouyu.u.u.u
	defb 0a1h,075h,0abh,075h,08dh,075h,097h,075h,0b5h,075h,0bfh,075h,0c8h,075h,0ceh,075h	; 7474  .u.u.u.u.u.u.u.u
	defb 0d7h,075h,0ddh,075h,0e3h,075h,0e6h,075h,0ech,075h,0f3h,075h,01bh,076h,02dh,076h	; 7484  .u.u.u.u.u.u.v-v
	defb 033h,076h,038h,076h,03dh,076h,047h,076h,051h,076h,056h,076h,0fdh,075h,00ch,076h	; 7494  3v8v=vGvQvVv.u.v
	defb 062h,076h,064h,076h,073h,076h,082h,076h,088h,076h,08eh,076h,09dh,076h,0ach,076h	; 74a4  bvdvsv.v.v.v.v.v
	defb 0b2h,076h,0bah,076h,0c3h,076h,0c7h,076h,0cah,076h,0cdh,076h,0d0h,076h,0d3h,076h	; 74b4  .v.v.v.v.v.v.v.v
	defb 0d6h,076h,0d9h,076h,0dch,076h,0dfh,076h,0edh,076h,0f5h,076h,0f7h,076h,0fch,076h	; 74c4  .v.v.v.v.v.v.v.v
	defb 000h,077h,004h,077h,008h,077h,00ch,077h	; 74d4  .w.w.w.w

; ----------------------------------------------------------------------
; DATOS sprite_cuadros: Los cuadros de cada direccion: n (+80h espejo) y n
;   numeros de dibujo, todos del mismo tamano en cada lista (p01:6D93)
;   0x74dc..0x7710  (564 bytes)
DATA_sprite_cuadros:
	defb 005h,005h,006h,007h,00fh,010h,005h,005h,006h,007h,008h,009h,005h,000h,001h,002h	; 74dc  ................
	defb 003h,004h,005h,00ah,00bh,00ch,00dh,00eh,085h,005h,006h,007h,00fh,010h,085h,005h	; 74ec  ................
	defb 006h,007h,008h,009h,085h,000h,001h,002h,003h,004h,085h,00ah,00bh,00ch,00dh,00eh	; 74fc  ................
	defb 005h,005h,006h,007h,011h,012h,085h,005h,006h,007h,011h,012h,006h,013h,014h,015h	; 750c  ................
	defb 016h,017h,018h,003h,019h,01ah,01bh,004h,044h,045h,046h,047h,006h,048h,049h,04ah	; 751c  ........DEFG.HIJ
	defb 04bh,04ch,051h,008h,01ch,01dh,01eh,021h,022h,023h,020h,01fh,008h,024h,025h,026h	; 752c  KLQ....!"# ..$%&
	defb 027h,028h,029h,020h,01fh,008h,02ah,02bh,02ch,02dh,02eh,02fh,020h,01fh,088h,01ch	; 753c  '() ..*+,-./ ...
	defb 01dh,01eh,021h,022h,023h,020h,01fh,088h,024h,025h,026h,027h,028h,029h,020h,01fh	; 754c  ..!"# ..$%&'() .
	defb 088h,02ah,02bh,02ch,02dh,02eh,02fh,020h,01fh,001h,030h,001h,031h,001h,032h,001h	; 755c  .*+,-./ ..0.1.2.
	defb 033h,001h,034h,081h,030h,081h,031h,081h,032h,081h,033h,081h,034h,001h,035h,001h	; 756c  3.4.0.1.2.3.4.5.
	defb 036h,001h,037h,001h,038h,001h,039h,081h,035h,081h,036h,081h,037h,081h,038h,081h	; 757c  6.7.8.9.5.6.7.8.
	defb 039h,001h,03ah,001h,03bh,001h,03ch,001h,03dh,001h,03eh,081h,03ah,081h,03bh,081h	; 758c  9.:.;.<.=.>.:.;.
	defb 03ch,081h,03dh,081h,03eh,001h,03fh,001h,040h,001h,041h,001h,042h,001h,043h,081h	; 759c  <.=.>.?.@.A.B.C.
	defb 03fh,081h,040h,081h,041h,081h,042h,081h,043h,001h,071h,001h,072h,001h,073h,001h	; 75ac  ?.@.A.B.C.q.r.s.
	defb 074h,001h,075h,002h,002h,003h,002h,000h,001h,002h,004h,005h,002h,00ch,00dh,002h	; 75bc  t.u.............
	defb 00eh,00fh,002h,008h,009h,002h,006h,007h,002h,00ah,00bh,002h,014h,015h,002h,012h	; 75cc  ................
	defb 013h,002h,010h,011h,002h,016h,017h,002h,063h,064h,002h,018h,019h,002h,01ah,01bh	; 75dc  ........cd......
	defb 006h,065h,066h,067h,068h,069h,06ah,004h,03ch,03dh,040h,041h,004h,03eh,03fh,042h	; 75ec  .efghij.<=@A.>?B
	defb 043h,004h,065h,066h,069h,06ah,004h,067h,068h,06bh,06ch,004h,06dh,06eh,06fh,070h	; 75fc  C.efij.ghkl.mnop
	defb 084h,065h,066h,069h,06ah,084h,067h,068h,06bh,06ch,084h,06dh,06eh,06fh,070h,008h	; 760c  .efij.ghkl.mnop.
	defb 053h,054h,055h,056h,057h,058h,059h,05ah,008h,05bh,05ch,05dh,05eh,05fh,060h,061h	; 761c  STUVWXYZ.[\]^_`a
	defb 062h,002h,01ch,01dh,002h,01eh,01fh,004h,020h,021h,025h,026h,004h,022h,023h,027h	; 762c  b....... !%&."#'
	defb 028h,004h,024h,02ah,029h,02fh,004h,02bh,02ch,030h,031h,004h,034h,035h,038h,039h	; 763c  (.$*)/.+,01.4589
	defb 004h,02dh,02eh,032h,033h,004h,036h,037h,03ah,03bh,005h,07ch,07dh,080h,081h,051h	; 764c  .-.23.67:;.|}..Q
	defb 005h,07eh,07fh,082h,083h,051h,001h,051h,084h,049h,04ah,054h,04eh,084h,051h,052h	; 765c  .~...Q.Q.IJTN.QR
	defb 054h,053h,084h,04bh,04ch,04fh,050h,004h,049h,04ah,054h,04eh,004h,051h,052h,054h	; 766c  TS.KLOP.IJTN.QRT
	defb 053h,004h,04bh,04ch,04fh,050h,085h,04bh,04ch,04fh,050h,04dh,005h,04bh,04ch,04fh	; 767c  S.KLOP.KLOPM.KLO
	defb 050h,04dh,004h,057h,058h,05bh,05ch,004h,055h,056h,059h,05ah,004h,05dh,05eh,061h	; 768c  PM.WX[\.UVYZ.]^a
	defb 062h,084h,057h,058h,05bh,05ch,084h,055h,056h,059h,05ah,084h,05dh,05eh,061h,062h	; 769c  b.WX[\.UVYZ.]^ab
	defb 005h,05fh,060h,063h,064h,071h,003h,04dh,04eh,051h,003h,04fh,050h,051h,002h,06bh	; 76ac  ._`cdq.MNQ.OPQ.k
	defb 06ch,002h,06dh,06eh,002h,06fh,070h,003h,01eh,01fh,020h,002h,007h,008h,002h,009h	; 76bc  l.mn.op... .....
	defb 00ah,002h,00bh,00ch,002h,00dh,00eh,002h,00fh,010h,002h,011h,012h,002h,013h,014h	; 76cc  ................
	defb 002h,015h,016h,001h,000h,001h,001h,001h,002h,001h,003h,001h,004h,001h,005h,001h	; 76dc  ................
	defb 006h,007h,017h,018h,01ah,01ah,01bh,01ch,01dh,001h,084h,004h,022h,023h,024h,02bh	; 76ec  ............"#$+
	defb 003h,025h,026h,02bh,003h,027h,028h,02bh,003h,029h,02ah,02bh,003h,02ch,02dh,02bh	; 76fc  .%&+.'(+.)*+.,-+
	defb 003h,02eh,02fh,02bh	; 770c

; ----------------------------------------------------------------------
; DATOS hueco_patrones: La VRAM de los patrones de cada hueco de sprite
;   (p01:6DF6)
;   0x7710..0x7744  (52 bytes)
DATA_hueco_patrones:
	defb 000h,078h,0c0h,078h,000h,079h,020h,079h,040h,079h,060h,079h,080h,079h,0a0h,079h	; 7710  .x.x.y y@y`y.y.y
	defb 0c0h,079h,0e0h,079h,000h,07ah,020h,07ah,040h,07ah,060h,07ah,080h,07ah,0a0h,07ah	; 7720  .y.y.z z@z`z.z.z
	defb 0c0h,07ah,0e0h,07ah,000h,07bh,020h,07bh,040h,07bh,060h,07bh,080h,07bh,0a0h,07bh	; 7730  .z.z.{ {@{`{.{.{
	defb 0c0h,07bh,0e0h,07bh	; 7740

; ----------------------------------------------------------------------
; DATOS hueco_colores: La VRAM de los colores de cada hueco (p01:6E2E)
;   0x7744..0x7778  (52 bytes)
DATA_hueco_colores:
	defb 000h,074h,060h,074h,080h,074h,090h,074h,0a0h,074h,0b0h,074h,0c0h,074h,0d0h,074h	; 7744  .t`t.t.t.t.t.t.t
	defb 0e0h,074h,0f0h,074h,000h,075h,010h,075h,020h,075h,030h,075h,040h,075h,050h,075h	; 7754  .t.t.u.u u0u@uPu
	defb 060h,075h,070h,075h,080h,075h,090h,075h,0a0h,075h,0b0h,075h,0c0h,075h,0d0h,075h	; 7764  `upu.u.u.u.u.u.u
	defb 0e0h,075h,0f0h,075h	; 7774

; ----------------------------------------------------------------------
; DATOS paletas: Las palabras de las paletas de las 10 fases (p00:4361)
;   0x7778..0x778c  (20 bytes)
DATA_paletas:
	defb 004h,078h,08ch,077h,0aah,077h,0c8h,077h,022h,078h,040h,078h,0e6h,077h,05eh,078h	; 7778  .x.w.w.w"x@x.w^x
	defb 07ch,078h,09ah,078h	; 7788

; ----------------------------------------------------------------------
; DATOS paletas_datos: Las 10 paletas: 15 colores de 2 bytes (RB, 0G)
;   (p00:4375)
;   0x778c..0x78b8  (300 bytes)
DATA_paletas_datos:
	defb 000h,000h,063h,005h,070h,000h,000h,000h,007h,002h,022h,002h,040h,003h,077h,003h	; 778c  ..c.p.....".@.w.
	defb 077h,004h,017h,003h,070h,003h,055h,005h,033h,003h,011h,001h,077h,007h,000h,000h	; 779c  w...p.U.3...w...
	defb 063h,005h,070h,000h,000h,000h,007h,002h,022h,002h,040h,003h,077h,003h,077h,004h	; 77ac  c.p.....".@.w.w.
	defb 001h,000h,002h,001h,023h,001h,030h,002h,051h,004h,077h,007h,000h,000h,063h,005h	; 77bc  ....#.0.Q.w...c.
	defb 070h,000h,000h,000h,007h,002h,022h,002h,040h,003h,077h,003h,077h,004h,010h,001h	; 77cc  p.....".@.w.w...
	defb 040h,002h,003h,002h,017h,007h,071h,005h,077h,007h,000h,000h,063h,005h,070h,000h	; 77dc  @.....q.w...c.p.
	defb 000h,000h,007h,002h,022h,002h,040h,003h,077h,003h,077h,004h,050h,004h,001h,001h	; 77ec  ....".@.w.w.P...
	defb 062h,003h,030h,001h,033h,003h,077h,007h,000h,000h,063h,005h,070h,000h,000h,000h	; 77fc  b.0.3.w...c.p...
	defb 007h,002h,022h,002h,040h,003h,077h,003h,077h,004h,007h,006h,022h,002h,031h,001h	; 780c  ..".@.w.w...".1.
	defb 021h,001h,055h,005h,077h,007h,000h,000h,063h,005h,070h,000h,000h,000h,007h,002h	; 781c  !.U.w...c.p.....
	defb 022h,002h,040h,003h,077h,003h,077h,004h,001h,000h,013h,001h,024h,002h,034h,003h	; 782c  ".@.w.w.....$.4.
	defb 045h,004h,077h,007h,000h,000h,063h,005h,070h,000h,000h,000h,007h,002h,022h,002h	; 783c  E.w...c.p.....".
	defb 040h,003h,077h,003h,077h,004h,011h,000h,031h,000h,012h,000h,070h,003h,053h,003h	; 784c  @.w.w...1...p.S.
	defb 077h,007h,000h,000h,063h,005h,070h,000h,000h,000h,007h,002h,022h,002h,040h,003h	; 785c  w...c.p.....".@.
	defb 077h,003h,077h,004h,001h,001h,004h,002h,007h,005h,065h,002h,055h,005h,077h,007h	; 786c  w.w.......e.U.w.
	defb 000h,000h,063h,005h,070h,000h,000h,000h,007h,002h,022h,002h,040h,003h,077h,003h	; 787c  ..c.p.....".@.w.
	defb 077h,004h,036h,001h,013h,000h,014h,000h,015h,000h,016h,000h,077h,007h,000h,000h	; 788c  w.6.........w...
	defb 063h,005h,070h,000h,000h,000h,007h,002h,022h,002h,040h,003h,077h,003h,077h,004h	; 789c  c.p.....".@.w.w.
	defb 041h,003h,020h,002h,011h,003h,035h,003h,045h,005h,077h,007h	; 78ac  A. ...5.E.w.

; ----------------------------------------------------------------------
; DATOS fases: Las 10 fases: banco del mapa, juego de losetas, base de las
;   habitaciones, 0 (p00:4318)
;   0x78b8..0x78e0  (40 bytes)
DATA_fases:
	defb 007h,000h,000h,000h,004h,000h,000h,000h,005h,000h,000h,000h,006h,000h,000h,000h	; 78b8  ................
	defb 008h,000h,000h,000h,006h,00dh,00dh,000h,007h,009h,009h,000h,008h,007h,007h,000h	; 78c8  ................
	defb 005h,00dh,00dh,000h,005h,00fh,00fh,000h	; 78d8  ........

; ----------------------------------------------------------------------
; DATOS espejo_dibujos: Las 160 direcciones de RAM de los dibujos en espejo,
;   D000 + 32 k (p01:6DEA)
;   0x78e0..0x7a20  (320 bytes)
DATA_espejo_dibujos:
	defb 000h,0d0h,020h,0d0h,040h,0d0h,060h,0d0h,080h,0d0h,0a0h,0d0h,0c0h,0d0h,0e0h,0d0h	; 78e0  .. .@.`.........
	defb 000h,0d1h,020h,0d1h,040h,0d1h,060h,0d1h,080h,0d1h,0a0h,0d1h,0c0h,0d1h,0e0h,0d1h	; 78f0  .. .@.`.........
	defb 000h,0d2h,020h,0d2h,040h,0d2h,060h,0d2h,080h,0d2h,0a0h,0d2h,0c0h,0d2h,0e0h,0d2h	; 7900  .. .@.`.........
	defb 000h,0d3h,020h,0d3h,040h,0d3h,060h,0d3h,080h,0d3h,0a0h,0d3h,0c0h,0d3h,0e0h,0d3h	; 7910  .. .@.`.........
	defb 000h,0d4h,020h,0d4h,040h,0d4h,060h,0d4h,080h,0d4h,0a0h,0d4h,0c0h,0d4h,0e0h,0d4h	; 7920  .. .@.`.........
	defb 000h,0d5h,020h,0d5h,040h,0d5h,060h,0d5h,080h,0d5h,0a0h,0d5h,0c0h,0d5h,0e0h,0d5h	; 7930  .. .@.`.........
	defb 000h,0d6h,020h,0d6h,040h,0d6h,060h,0d6h,080h,0d6h,0a0h,0d6h,0c0h,0d6h,0e0h,0d6h	; 7940  .. .@.`.........
	defb 000h,0d7h,020h,0d7h,040h,0d7h,060h,0d7h,080h,0d7h,0a0h,0d7h,0c0h,0d7h,0e0h,0d7h	; 7950  .. .@.`.........
	defb 000h,0d8h,020h,0d8h,040h,0d8h,060h,0d8h,080h,0d8h,0a0h,0d8h,0c0h,0d8h,0e0h,0d8h	; 7960  .. .@.`.........
	defb 000h,0d9h,020h,0d9h,040h,0d9h,060h,0d9h,080h,0d9h,0a0h,0d9h,0c0h,0d9h,0e0h,0d9h	; 7970  .. .@.`.........
	defb 000h,0dah,020h,0dah,040h,0dah,060h,0dah,080h,0dah,0a0h,0dah,0c0h,0dah,0e0h,0dah	; 7980  .. .@.`.........
	defb 000h,0dbh,020h,0dbh,040h,0dbh,060h,0dbh,080h,0dbh,0a0h,0dbh,0c0h,0dbh,0e0h,0dbh	; 7990  .. .@.`.........
	defb 000h,0dch,020h,0dch,040h,0dch,060h,0dch,080h,0dch,0a0h,0dch,0c0h,0dch,0e0h,0dch	; 79a0  .. .@.`.........
	defb 000h,0ddh,020h,0ddh,040h,0ddh,060h,0ddh,080h,0ddh,0a0h,0ddh,0c0h,0ddh,0e0h,0ddh	; 79b0  .. .@.`.........
	defb 000h,0deh,020h,0deh,040h,0deh,060h,0deh,080h,0deh,0a0h,0deh,0c0h,0deh,0e0h,0deh	; 79c0  .. .@.`.........
	defb 000h,0dfh,020h,0dfh,040h,0dfh,060h,0dfh,080h,0dfh,0a0h,0dfh,0c0h,0dfh,0e0h,0dfh	; 79d0  .. .@.`.........
	defb 000h,0e0h,020h,0e0h,040h,0e0h,060h,0e0h,080h,0e0h,0a0h,0e0h,0c0h,0e0h,0e0h,0e0h	; 79e0  .. .@.`.........
	defb 000h,0e1h,020h,0e1h,040h,0e1h,060h,0e1h,080h,0e1h,0a0h,0e1h,0c0h,0e1h,0e0h,0e1h	; 79f0  .. .@.`.........
	defb 000h,0e2h,020h,0e2h,040h,0e2h,060h,0e2h,080h,0e2h,0a0h,0e2h,0c0h,0e2h,0e0h,0e2h	; 7a00  .. .@.`.........
	defb 000h,0e3h,020h,0e3h,040h,0e3h,060h,0e3h,080h,0e3h,0a0h,0e3h,0c0h,0e3h,0e0h,0e3h	; 7a10  .. .@.`.........

; ----------------------------------------------------------------------
; DATOS enemigos_fases: Las palabras de los enemigos de las fases 1-7
;   (p00:49E4)
;   0x7a20..0x7a2e  (14 bytes)
DATA_enemigos_fases:
	defb 064h,07bh,02eh,07ah,0a1h,07ah,08ch,07bh,0c8h,07bh,0ddh,07ah,005h,07bh	; 7a20  d{.z.z.{.{.z.{

; ----------------------------------------------------------------------
; DATOS enemigos_fase2: Los 5 tipos de enemigo de cada habitacion de la fase
;   2, FF nadie (p00:49F5)
;   0x7a2e..0x7aa1  (115 bytes)
DATA_enemigos_fase2:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,001h,00dh,010h,0ffh,0ffh,004h,004h,006h,0ffh,0ffh,001h	; 7a2e  ................
	defb 006h,010h,0ffh,0ffh,003h,013h,00fh,0ffh,0ffh,00bh,00bh,00bh,010h,0ffh,002h,00dh	; 7a3e  ................
	defb 0ffh,0ffh,0ffh,002h,012h,00dh,0ffh,0ffh,003h,0ffh,0ffh,0ffh,0ffh,002h,011h,011h	; 7a4e  ................
	defb 011h,0ffh,002h,006h,0ffh,0ffh,0ffh,004h,006h,011h,0ffh,0ffh,003h,003h,003h,010h	; 7a5e  ................
	defb 0ffh,001h,002h,00dh,0ffh,0ffh,012h,012h,00ch,0ffh,0ffh,002h,003h,00dh,0ffh,0ffh	; 7a6e  ................
	defb 002h,010h,0ffh,0ffh,0ffh,002h,003h,011h,0ffh,0ffh,002h,004h,004h,0ffh,0ffh,001h	; 7a7e  ................
	defb 010h,0ffh,0ffh,0ffh,002h,00ch,0ffh,0ffh,0ffh,003h,012h,00ch,0ffh,0ffh,001h,0ffh	; 7a8e  ................
	defb 0ffh,0ffh,0ffh	; 7a9e

; ----------------------------------------------------------------------
; DATOS enemigos_fase3: Los 5 tipos de enemigo de cada habitacion de la fase
;   3, FF nadie (p00:49F5)
;   0x7aa1..0x7add  (60 bytes)
DATA_enemigos_fase3:
	defb 00bh,00bh,00fh,017h,0ffh,001h,003h,0ffh,0ffh,0ffh,001h,002h,003h,00dh,0ffh,001h	; 7aa1  ................
	defb 003h,008h,0ffh,0ffh,001h,012h,012h,0ffh,0ffh,002h,002h,010h,0ffh,0ffh,002h,004h	; 7ab1  ................
	defb 00bh,011h,0ffh,001h,003h,011h,0ffh,0ffh,002h,002h,00bh,0ffh,0ffh,001h,00bh,0ffh	; 7ac1  ................
	defb 0ffh,0ffh,012h,012h,012h,012h,0ffh,001h,00dh,002h,0ffh,0ffh	; 7ad1  ............

; ----------------------------------------------------------------------
; DATOS enemigos_fase6: Los 5 tipos de enemigo de cada habitacion de la fase
;   6, FF nadie (p00:49F5)
;   0x7add..0x7b05  (40 bytes)
DATA_enemigos_fase6:
	defb 002h,005h,017h,002h,0ffh,001h,007h,0ffh,0ffh,0ffh,007h,00eh,0ffh,0ffh,0ffh,007h	; 7add  ................
	defb 00bh,00eh,0ffh,0ffh,007h,00bh,00eh,0ffh,0ffh,007h,00bh,00eh,006h,0ffh,007h,00bh	; 7aed  ................
	defb 00eh,006h,0ffh,007h,00bh,00eh,006h,0ffh	; 7afd  ........

; ----------------------------------------------------------------------
; DATOS enemigos_fase7: Los 5 tipos de enemigo de cada habitacion de la fase
;   7, FF nadie (p00:49F5)
;   0x7b05..0x7b64  (95 bytes)
DATA_enemigos_fase7:
	defb 007h,017h,00fh,0ffh,0ffh,006h,009h,0ffh,0ffh,0ffh,006h,010h,0ffh,0ffh,0ffh,00ah	; 7b05  ................
	defb 00eh,006h,0ffh,0ffh,00ah,00eh,006h,0ffh,0ffh,00ah,00eh,006h,0ffh,0ffh,00ah,00eh	; 7b15  ................
	defb 006h,0ffh,0ffh,00ah,00eh,006h,0ffh,0ffh,00ah,00eh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b25  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b35  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b45  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; 7b55  ...............

; ----------------------------------------------------------------------
; DATOS enemigos_fase1: Los 5 tipos de enemigo de cada habitacion de la fase
;   1, FF nadie (p00:49F5)
;   0x7b64..0x7b8c  (40 bytes)
DATA_enemigos_fase1:
	defb 016h,017h,0ffh,0ffh,0ffh,009h,0ffh,0ffh,0ffh,0ffh,009h,0ffh,0ffh,0ffh,0ffh,00bh	; 7b64  ................
	defb 00bh,010h,0ffh,0ffh,008h,0ffh,0ffh,0ffh,0ffh,010h,0ffh,0ffh,0ffh,0ffh,001h,010h	; 7b74  ................
	defb 0ffh,0ffh,0ffh,001h,010h,0ffh,0ffh,0ffh	; 7b84  ........

; ----------------------------------------------------------------------
; DATOS enemigos_fase4: Los 5 tipos de enemigo de cada habitacion de la fase
;   4, FF nadie (p00:49F5)
;   0x7b8c..0x7bc8  (60 bytes)
DATA_enemigos_fase4:
	defb 017h,00fh,0ffh,0ffh,0ffh,009h,0ffh,0ffh,0ffh,0ffh,002h,010h,0ffh,0ffh,0ffh,001h	; 7b8c  ................
	defb 012h,012h,012h,0ffh,002h,002h,0ffh,0ffh,0ffh,001h,006h,0ffh,0ffh,0ffh,001h,006h	; 7b9c  ................
	defb 010h,0ffh,0ffh,00bh,00bh,00bh,00bh,0ffh,002h,00eh,0ffh,0ffh,0ffh,001h,010h,0ffh	; 7bac  ................
	defb 0ffh,0ffh,001h,00bh,010h,0ffh,0ffh,001h,008h,012h,012h,0ffh	; 7bbc  ............

; ----------------------------------------------------------------------
; DATOS enemigos_fase5: Los 5 tipos de enemigo de cada habitacion de la fase
;   5, FF nadie (p00:49F5)
;   0x7bc8..0x7beb  (35 bytes)
DATA_enemigos_fase5:
	defb 001h,009h,00bh,017h,0ffh,002h,002h,0ffh,0ffh,0ffh,002h,002h,0ffh,0ffh,0ffh,002h	; 7bc8  ................
	defb 002h,0ffh,0ffh,0ffh,002h,002h,0ffh,0ffh,0ffh,002h,002h,0ffh,0ffh,0ffh,002h,017h	; 7bd8  ................
	defb 0ffh,0ffh,0ffh	; 7be8

; ----------------------------------------------------------------------
; DATOS salida_fases: Las palabras de donde salen los enemigos, fases 1-7
;   (p00:5C38)
;   0x7beb..0x7bf9  (14 bytes)
DATA_salida_fases:
	defb 0f1h,07ch,0f9h,07bh,055h,07ch,011h,07dh,041h,07dh,085h,07ch,0a5h,07ch	; 7beb  .|.{U|.}A}.|.|

; ----------------------------------------------------------------------
; DATOS salida_fase2: Donde sale cada uno de los 4 primeros enemigos de cada
;   habitacion de la fase 2 (p00:5C4C)
;   0x7bf9..0x7c55  (92 bytes)
DATA_salida_fase2:
	defb 000h,000h,000h,000h,001h,000h,000h,000h,018h,01bh,020h,000h,000h,040h,000h,000h	; 7bf9  .......... ..@..
	defb 087h,015h,000h,000h,006h,007h,008h,000h,0a9h,00eh,000h,000h,0a9h,0a4h,03eh,000h	; 7c09  ..............>.
	defb 084h,000h,000h,000h,000h,034h,058h,07ch,000h,010h,08bh,000h,084h,020h,04ah,000h	; 7c19  .....4X|..... J.
	defb 064h,077h,08ah,000h,001h,0a8h,00eh,000h,0a3h,0a3h,07ch,000h,000h,04ah,02ch,035h	; 7c29  dw........|..J,5
	defb 000h,000h,000h,000h,0ach,036h,01eh,000h,000h,037h,05bh,000h,001h,000h,000h,000h	; 7c39  .....6...7[.....
	defb 000h,03ch,000h,000h,042h,0a3h,07dh,000h,000h,000h,000h,000h	; 7c49  .<..B.}.....

; ----------------------------------------------------------------------
; DATOS salida_fase3: Donde sale cada uno de los 4 primeros enemigos de cada
;   habitacion de la fase 3 (p00:5C4C)
;   0x7c55..0x7c85  (48 bytes)
DATA_salida_fase3:
	defb 00bh,00dh,077h,06eh,001h,05fh,000h,000h,070h,020h,05fh,07dh,080h,05fh,07fh,000h	; 7c55  ..wn._..p _}._..
	defb 080h,0bbh,0bdh,000h,0ach,009h,06fh,000h,020h,08ch,009h,057h,080h,06fh,08dh,000h	; 7c65  ......o. ..W.o..
	defb 000h,0a4h,005h,000h,00dh,003h,000h,000h,043h,046h,04ah,0a5h,080h,07ch,060h,000h	; 7c75  ........CFJ..|`.

; ----------------------------------------------------------------------
; DATOS salida_fase6: Donde sale cada uno de los 4 primeros enemigos de cada
;   habitacion de la fase 6 (p00:5C4C)
;   0x7c85..0x7ca5  (32 bytes)
DATA_salida_fase6:
	defb 0a3h,0bch,01eh,0aah,001h,078h,000h,000h,070h,050h,000h,000h,070h,005h,050h,014h	; 7c85  .....x..pP..p.P.
	defb 070h,005h,050h,014h,070h,005h,050h,014h,070h,005h,050h,014h,070h,005h,050h,014h	; 7c95  p.P.p.P.p.P.p.P.

; ----------------------------------------------------------------------
; DATOS salida_fase7: Donde sale cada uno de los 4 primeros enemigos de cada
;   habitacion de la fase 7 (p00:5C4C)
;   0x7ca5..0x7cf1  (76 bytes)
DATA_salida_fase7:
	defb 070h,06eh,000h,000h,020h,07dh,040h,000h,040h,000h,000h,000h,06eh,040h,020h,000h	; 7ca5  pn.. }@.@...n@ .
	defb 06eh,040h,020h,000h,06eh,040h,020h,000h,06eh,040h,020h,000h,06eh,040h,020h,000h	; 7cb5  n@ .n@ .n@ .n@ .
	defb 06eh,040h,020h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cc5  n@ .............
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7cd5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7ce5  ............

; ----------------------------------------------------------------------
; DATOS salida_fase1: Donde sale cada uno de los 4 primeros enemigos de cada
;   habitacion de la fase 1 (p00:5C4C)
;   0x7cf1..0x7d11  (32 bytes)
DATA_salida_fase1:
	defb 003h,025h,000h,000h,000h,000h,000h,000h,001h,000h,000h,000h,003h,004h,000h,000h	; 7cf1  .%..............
	defb 07fh,000h,000h,000h,077h,000h,000h,000h,080h,000h,000h,000h,080h,03fh,000h,000h	; 7d01  ....w........?..

; ----------------------------------------------------------------------
; DATOS salida_fase4: Donde sale cada uno de los 4 primeros enemigos de cada
;   habitacion de la fase 4 (p00:5C4C)
;   0x7d11..0x7d41  (48 bytes)
DATA_salida_fase4:
	defb 02eh,078h,000h,000h,000h,000h,000h,000h,005h,02fh,000h,000h,030h,094h,098h,09dh	; 7d11  .x......./..0...
	defb 0a3h,000h,000h,000h,001h,020h,000h,000h,000h,020h,000h,000h,003h,005h,00ah,00ch	; 7d21  ..... ... ......
	defb 000h,022h,000h,000h,001h,04dh,000h,000h,001h,01bh,04fh,00dh,050h,04fh,056h,05ah	; 7d31  ."...M....O.POVZ

; ----------------------------------------------------------------------
; DATOS salida_fase5: Donde sale cada uno de los 4 primeros enemigos de cada
;   habitacion de la fase 5 (p00:5C4C)
;   0x7d41..0x7d5d  (28 bytes)
DATA_salida_fase5:
	defb 050h,000h,013h,07dh,000h,000h,000h,000h,000h,000h,000h,000h,000h,020h,000h,000h	; 7d41  P..}......... ..
	defb 000h,000h,000h,000h,000h,020h,000h,000h,000h,000h,04eh,000h	; 7d51  ..... ....N.

; ----------------------------------------------------------------------
; DATOS cuando_fases: Las palabras de cuando salen los enemigos, fases 1-7
;   (p00:5CB3)
;   0x7d5d..0x7d6b  (14 bytes)
DATA_cuando_fases:
	defb 063h,07eh,06bh,07dh,0c7h,07dh,083h,07eh,0b3h,07eh,0f7h,07dh,017h,07eh	; 7d5d  c~k}.}.~.~.}.~

; ----------------------------------------------------------------------
; DATOS cuando_fase2: Cuando sale cada enemigo de cada habitacion de la fase
;   2: 3 bits de condicion y 5 de columna (p00:5CC7)
;   0x7d6b..0x7dc7  (92 bytes)
DATA_cuando_fase2:
	defb 000h,000h,000h,000h,0e1h,0e2h,0c0h,000h,000h,0c0h,0c0h,0e4h,0e1h,045h,0c0h,000h	; 7d6b  .............E..
	defb 000h,000h,0c0h,000h,0c0h,0c0h,0c0h,0c0h,042h,000h,000h,000h,042h,0c0h,0c0h,000h	; 7d7b  ........B...B...
	defb 000h,0c0h,000h,000h,042h,000h,000h,000h,042h,042h,000h,000h,000h,044h,000h,000h	; 7d8b  ....B...BB...D..
	defb 000h,000h,000h,0c0h,046h,042h,0c0h,000h,0c0h,0c0h,000h,000h,044h,000h,000h,000h	; 7d9b  ....FB......D...
	defb 042h,0c0h,0c0h,000h,042h,0c0h,000h,000h,042h,000h,000h,000h,044h,0c0h,000h,000h	; 7dab  B...B...B...D...
	defb 046h,000h,000h,000h,0c0h,000h,000h,000h,0c0h,000h,000h,000h	; 7dbb  F...........

; ----------------------------------------------------------------------
; DATOS cuando_fase3: Cuando sale cada enemigo de cada habitacion de la fase
;   3: 3 bits de condicion y 5 de columna (p00:5CC7)
;   0x7dc7..0x7df7  (48 bytes)
DATA_cuando_fase3:
	defb 0c0h,0c0h,000h,000h,044h,000h,000h,000h,044h,042h,000h,000h,0c0h,000h,000h,000h	; 7dc7  ....D...DB......
	defb 044h,000h,000h,000h,041h,042h,0c0h,000h,042h,000h,000h,000h,043h,000h,000h,000h	; 7dd7  D...AB..B...C...
	defb 046h,042h,000h,000h,000h,000h,000h,000h,0c0h,0c0h,0c0h,087h,044h,000h,042h,0c0h	; 7de7  FB..........D.B.

; ----------------------------------------------------------------------
; DATOS cuando_fase6: Cuando sale cada enemigo de cada habitacion de la fase
;   6: 3 bits de condicion y 5 de columna (p00:5CC7)
;   0x7df7..0x7e17  (32 bytes)
DATA_cuando_fase6:
	defb 0c0h,000h,000h,000h,046h,000h,000h,000h,000h,046h,000h,000h,000h,042h,046h,043h	; 7df7  ....F....F...BFC
	defb 000h,042h,045h,043h,000h,042h,045h,042h,000h,000h,044h,000h,000h,000h,043h,000h	; 7e07  .BEC.BEB..D...C.

; ----------------------------------------------------------------------
; DATOS cuando_fase7: Cuando sale cada enemigo de cada habitacion de la fase
;   7: 3 bits de condicion y 5 de columna (p00:5CC7)
;   0x7e17..0x7e63  (76 bytes)
DATA_cuando_fase7:
	defb 000h,000h,000h,000h,042h,042h,000h,000h,046h,044h,000h,000h,045h,045h,046h,000h	; 7e17  ....BB..FD..EEF.
	defb 044h,046h,045h,000h,043h,047h,044h,000h,042h,046h,043h,000h,041h,045h,043h,000h	; 7e27  DFE.CGD.BFC.AEC.
	defb 041h,044h,041h,000h,041h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e37  ADA.A...........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e47  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 7e57  ............

; ----------------------------------------------------------------------
; DATOS cuando_fase1: Cuando sale cada enemigo de cada habitacion de la fase
;   1: 3 bits de condicion y 5 de columna (p00:5CC7)
;   0x7e63..0x7e83  (32 bytes)
DATA_cuando_fase1:
	defb 000h,000h,000h,000h,044h,000h,000h,000h,046h,000h,000h,000h,0c0h,0c0h,044h,000h	; 7e63  ....D...F.....D.
	defb 042h,000h,000h,000h,000h,000h,000h,000h,042h,000h,000h,000h,043h,000h,000h,000h	; 7e73  B.......B...C...

; ----------------------------------------------------------------------
; DATOS cuando_fase4: Cuando sale cada enemigo de cada habitacion de la fase
;   4: 3 bits de condicion y 5 de columna (p00:5CC7)
;   0x7e83..0x7eb3  (48 bytes)
DATA_cuando_fase4:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,0e1h,000h,0c0h,000h,044h,0c0h,0c0h,0c0h	; 7e83  ............D...
	defb 000h,046h,000h,000h,044h,046h,000h,000h,0e1h,000h,0c0h,000h,0c0h,0c0h,0c0h,0c0h	; 7e93  .F..DF..........
	defb 042h,0c0h,000h,000h,042h,044h,000h,000h,042h,044h,045h,046h,042h,000h,000h,000h	; 7ea3  B...BD..BDEFB...

; ----------------------------------------------------------------------
; DATOS cuando_fase5: Cuando sale cada enemigo de cada habitacion de la fase
;   5: 3 bits de condicion y 5 de columna (p00:5CC7)
;   0x7eb3..0x7ecf  (28 bytes)
DATA_cuando_fase5:
	defb 0e1h,000h,000h,000h,0c0h,0c0h,000h,000h,0c0h,0c0h,000h,000h,0c0h,0c0h,000h,000h	; 7eb3  ................
	defb 0c0h,044h,000h,000h,000h,044h,000h,000h,0c0h,000h,000h,000h	; 7ec3  .D...D......

; ----------------------------------------------------------------------
; DATOS tesoros_fases: Las palabras de los tesoros de las fases 1-7 (p01:6A51)
;   0x7ecf..0x7edd  (14 bytes)
DATA_tesoros_fases:
	defb 091h,080h,0ddh,07eh,0b1h,07fh,0adh,080h,0e3h,080h,04ah,080h,061h,080h	; 7ecf  ...~......J.a.

; ----------------------------------------------------------------------
; DATOS tesoros_habitaciones_7EDD: Las palabras de las listas de tesoros de
;   cada habitacion (p01:6A5A)
;   0x7edd..0x7f0d  (48 bytes)
DATA_tesoros_habitaciones_7EDD:
	defb 012h,07fh,012h,07fh,017h,07fh,00dh,07fh,01ch,07fh,00dh,07fh,00dh,07fh,025h,07fh	; 7edd  ..............%.
	defb 02ah,07fh,033h,07fh,040h,07fh,045h,07fh,04ah,07fh,057h,07fh,060h,07fh,06dh,07fh	; 7eed  *.3.@.E.J.W.`.m.
	defb 00dh,07fh,07ah,07fh,083h,07fh,088h,07fh,091h,07fh,09eh,07fh,0a3h,07fh,0ach,07fh	; 7efd  ..z.............

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F0D: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f0d..0x7f12  (5 bytes)
DATA_tesoros_lista_7F0D:
	defb 001h,0e0h,0e0h,01fh,0e0h	; 7f0d

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F12: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f12..0x7f17  (5 bytes)
DATA_tesoros_lista_7F12:
	defb 001h,08fh,0d8h,025h,00ch	; 7f12

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F17: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f17..0x7f1c  (5 bytes)
DATA_tesoros_lista_7F17:
	defb 001h,087h,060h,025h,005h	; 7f17

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F1C: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f1c..0x7f25  (9 bytes)
DATA_tesoros_lista_7F1C:
	defb 002h,067h,060h,025h,006h,087h,088h,022h,00ah	; 7f1c  .g`%...".

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F25: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f25..0x7f2a  (5 bytes)
DATA_tesoros_lista_7F25:
	defb 001h,067h,078h,020h,00bh	; 7f25

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F2A: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f2a..0x7f33  (9 bytes)
DATA_tesoros_lista_7F2A:
	defb 002h,097h,020h,025h,004h,097h,050h,025h,004h	; 7f2a  .. %..P%.

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F33: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f33..0x7f40  (13 bytes)
DATA_tesoros_lista_7F33:
	defb 003h,05fh,028h,024h,004h,07fh,068h,024h,008h,09fh,0a8h,024h,00ch	; 7f33  ._($..h$...$.

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F40: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f40..0x7f45  (5 bytes)
DATA_tesoros_lista_7F40:
	defb 001h,05fh,090h,025h,004h	; 7f40

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F45: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f45..0x7f4a  (5 bytes)
DATA_tesoros_lista_7F45:
	defb 001h,097h,070h,025h,004h	; 7f45

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F4A: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f4a..0x7f57  (13 bytes)
DATA_tesoros_lista_7F4A:
	defb 003h,077h,050h,025h,01ah,087h,080h,025h,01ah,097h,0b0h,025h,01ah	; 7f4a  .wP%...%...%.

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F57: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f57..0x7f60  (9 bytes)
DATA_tesoros_lista_7F57:
	defb 002h,067h,088h,025h,018h,037h,0a0h,022h,018h	; 7f57  .g.%.7.".

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F60: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f60..0x7f6d  (13 bytes)
DATA_tesoros_lista_7F60:
	defb 003h,057h,050h,025h,007h,06fh,098h,025h,009h,037h,0c0h,024h,009h	; 7f60  .WP%.o.%.7.$.

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F6D: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f6d..0x7f7a  (13 bytes)
DATA_tesoros_lista_7F6D:
	defb 003h,07fh,028h,025h,002h,07fh,068h,025h,002h,07fh,0a8h,025h,001h	; 7f6d  ..(%..h%...%.

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F7A: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f7a..0x7f83  (9 bytes)
DATA_tesoros_lista_7F7A:
	defb 002h,067h,040h,024h,002h,027h,090h,025h,008h	; 7f7a  .g@$.'.%.

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F83: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f83..0x7f88  (5 bytes)
DATA_tesoros_lista_7F83:
	defb 001h,02fh,0d0h,024h,006h	; 7f83

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F88: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f88..0x7f91  (9 bytes)
DATA_tesoros_lista_7F88:
	defb 002h,047h,050h,024h,006h,057h,080h,024h,008h	; 7f88  .GP$.W.$.

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F91: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f91..0x7f9e  (13 bytes)
DATA_tesoros_lista_7F91:
	defb 003h,027h,050h,025h,004h,037h,050h,025h,004h,047h,050h,025h,004h	; 7f91  .'P%.7P%.GP%.

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7F9E: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7f9e..0x7fa3  (5 bytes)
DATA_tesoros_lista_7F9E:
	defb 001h,047h,060h,024h,004h	; 7f9e

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7FA3: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7fa3..0x7fac  (9 bytes)
DATA_tesoros_lista_7FA3:
	defb 002h,047h,060h,025h,006h,037h,0a0h,025h,00ah	; 7fa3  .G`%.7.%.

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7FAC: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7fac..0x7fb1  (5 bytes)
DATA_tesoros_lista_7FAC:
	defb 001h,06fh,040h,01fh,002h	; 7fac

; ----------------------------------------------------------------------
; DATOS tesoros_habitaciones_7FB1: Las palabras de las listas de tesoros de
;   cada habitacion (p01:6A5A)
;   0x7fb1..0x7fcb  (26 bytes)
DATA_tesoros_habitaciones_7FB1:
	defb 0cbh,07fh,0cbh,07fh,0d0h,07fh,0d5h,07fh,0e6h,07fh,0ebh,07fh,0f0h,07fh,0f9h,07fh	; 7fb1  ................
	defb 00dh,07fh,012h,080h,023h,080h,028h,080h,03dh,080h	; 7fc1  ....#.(.=.

; ----------------------------------------------------------------------
; DATOS tesoros_lista_7FCB: n y n tesoros de 4 bytes: Y, X, tipo 1Fh-26h y la
;   columna o fila que los hace salir (p01:6A65, 6AF6, 6B36)
;   0x7fcb..0x8000  (53 bytes)
DATA_tesoros_lista_7FCB:
	defb 001h,04fh,078h,022h,00bh,001h,04fh,0a0h,022h,008h,004h,007h,060h,025h,001h,007h	; 7fcb  .Ox"..O."...`%..
	defb 070h,025h,001h,007h,080h,025h,001h,007h,090h,025h,001h,001h,04fh,060h,022h,009h	; 7fdb  p%...%...%..O`".
	defb 001h,097h,068h,01fh,009h,002h,03fh,090h,022h,005h,047h,0c0h,025h,006h,006h,047h	; 7feb  ..h...?.".G.%..G
	defb 080h,021h,001h,067h,070h	; 7ffb
