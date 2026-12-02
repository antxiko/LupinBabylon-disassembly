; ==========================================================================
; LUPIN III 2 - BABYLON NO OUGON DENSETSU - Toho (1988) - MSX2 - MegaROM de 128 KB (ASCII8) - banco 07 (en 0xa000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS directorio: Las palabras del banco: juego de losetas y habitaciones de
;   las fases 1, 7 (p00:4330, p00:434B)
;   0xa000..0xa03a  (58 bytes)
DATA_directorio:
	defb 03ah,0a0h,03ah,0aah,060h,0abh,06ah,0ach,0d6h,0adh,0eeh,0aeh,0edh,0afh,0cdh,0b0h	; a000  :.:.`.j.........
	defb 0f3h,0b1h,06ch,0b3h,08ch,0b8h,020h,0b9h,0dbh,0b9h,0dbh,0b9h,0dbh,0b9h,0dbh,0b9h	; a010  ..l... .........
	defb 0dbh,0b9h,0dbh,0b9h,076h,0bah,025h,0bbh,067h,0bdh,0f5h,0bbh,067h,0bdh,0f5h,0bbh	; a020  ....v.%.g...g...
	defb 067h,0bdh,0f5h,0bbh,067h,0bdh,0f5h,0bbh,067h,0bdh	; a030  g...g...g.

; ----------------------------------------------------------------------
; DATOS losetas_fase1: El juego de losetas de la fase 1: 80 losetas de 8x8 (32
;   bytes, p00:47F1); las habitaciones usan hasta la 4Ah
;   0xa03a..0xaa3a  (2560 bytes)
DATA_losetas_fase1:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a03a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a04a  ................
	defb 022h,022h,022h,02bh,06dh,06dh,06dh,064h,0ddh,0ddh,0ddh,0dah,0ddh,0ddh,0ddh,0d4h	; a05a  """+mmmd........
	defb 0ddh,0ddh,0ddh,0dah,0ddh,0ddh,0ddh,0d4h,0ddh,0ddh,0ddh,0dah,044h,044h,044h,044h	; a06a  ............DDDD
	defb 022h,022h,022h,022h,06dh,06dh,06dh,06dh,06dh,0ddh,0ddh,0ddh,06dh,0ddh,0ddh,0ddh	; a07a  """"mmmmm...m...
	defb 06dh,0ddh,0ddh,0ddh,06dh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,044h,044h,044h,044h	; a08a  m...m.......DDDD
	defb 0f9h,0f9h,0f9h,0f9h,099h,099h,099h,099h,0c9h,0c9h,0c9h,0c9h,044h,044h,044h,044h	; a09a  ............DDDD
	defb 0bbh,0bbh,0bbh,0bbh,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h	; a0aa  ................
	defb 0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0b4h,0bbh,0bbh,0bbh,0bbh	; a0ba  ................
	defb 044h,044h,044h,044h,099h,099h,099h,099h,033h,033h,033h,033h,0cch,0cch,0cch,0cch	; a0ca  DDDD....3333....
	defb 0f2h,0f2h,0f2h,0f2h,027h,077h,077h,077h,0f7h,077h,077h,077h,027h,077h,077h,077h	; a0da  ....'www.www'www
	defb 0f7h,077h,077h,077h,027h,077h,077h,077h,0f7h,077h,077h,077h,044h,044h,044h,044h	; a0ea  .www'www.wwwDDDD
	defb 0ddh,0d4h,0ddh,0ddh,0bbh,0b4h,0dbh,0bbh,0bbh,0b4h,0dbh,0bbh,044h,044h,044h,044h	; a0fa  ............DDDD
	defb 0ddh,0ddh,0ddh,0d4h,0dbh,0bbh,0bbh,0b4h,0dbh,0bbh,0bbh,0b4h,044h,044h,044h,044h	; a10a  ............DDDD
	defb 0f2h,0f2h,0f2h,0f4h,077h,077h,077h,074h,077h,077h,077h,074h,077h,077h,077h,074h	; a11a  ....wwwtwwwtwwwt
	defb 077h,077h,077h,074h,077h,077h,077h,074h,077h,077h,077h,074h,044h,044h,044h,044h	; a12a  wwwtwwwtwwwtDDDD
	defb 0ddh,0d4h,0ddh,0ddh,0bbh,0b4h,0bbh,0bbh,0bbh,0b4h,0bbh,0bbh,044h,044h,044h,044h	; a13a  ............DDDD
	defb 0ddh,0ddh,0ddh,0d4h,0bbh,0bbh,0bbh,0b4h,0bbh,0bbh,0bbh,0b4h,044h,044h,044h,044h	; a14a  ............DDDD
	defb 0bbh,0b4h,0bbh,0bbh,0bbh,044h,044h,044h,0bbh,044h,044h,044h,044h,044h,044h,044h	; a15a  .....DDD.DDDDDDD
	defb 0ddh,044h,044h,044h,0bbh,044h,044h,044h,0bbh,044h,044h,044h,044h,044h,044h,044h	; a16a  .DDD.DDD.DDDDDDD
	defb 0bbh,0b4h,0bbh,0bbh,044h,044h,044h,0bbh,044h,044h,044h,0bbh,044h,044h,044h,044h	; a17a  ....DDD.DDD.DDDD
	defb 044h,044h,044h,0ddh,044h,044h,044h,0bbh,044h,044h,044h,0bbh,044h,044h,044h,044h	; a18a  DDD.DDD.DDD.DDDD
	defb 0ddh,044h,044h,044h,0bbh,0bbh,0bbh,0bbh,0bbh,044h,044h,044h,044h,044h,044h,044h	; a19a  .DDD.....DDDDDDD
	defb 0ddh,044h,044h,044h,0bbh,044h,044h,044h,0bbh,0bbh,0bbh,0bbh,044h,044h,044h,044h	; a1aa  .DDD.DDD....DDDD
	defb 044h,044h,044h,0ddh,0bbh,0bbh,0bbh,0bbh,044h,044h,044h,0bbh,044h,044h,044h,044h	; a1ba  DDD.....DDD.DDDD
	defb 044h,044h,044h,0ddh,044h,044h,044h,0bbh,0bbh,0bbh,0bbh,0bbh,044h,044h,044h,044h	; a1ca  DDD.DDD.....DDDD
	defb 0bbh,0b4h,0bbh,0bbh,0bbh,0b4h,0bbh,0bbh,0bbh,0b4h,0bbh,0abh,044h,044h,048h,088h	; a1da  ............DDH.
	defb 0bbh,0b4h,0c8h,088h,0bbh,0b8h,088h,088h,0bbh,0b4h,06ch,068h,044h,044h,06ch,068h	; a1ea  ..........lhDDlh
	defb 0bbh,0b4h,0bbh,0bbh,0bbh,0b4h,0bbh,0bbh,0abh,0b4h,0bbh,0bbh,088h,044h,044h,044h	; a1fa  .............DDD
	defb 088h,084h,0bbh,0bbh,088h,088h,0bbh,0bbh,088h,0c4h,0bbh,0bbh,088h,0c4h,044h,044h	; a20a  ..............DD
	defb 0bbh,0bah,06ch,068h,0bbh,0bah,06ch,068h,0bbh,0bah,06ch,068h,044h,044h,06ch,068h	; a21a  ..lh..lh..lhDDlh
	defb 0bbh,0bah,06ch,068h,0bbh,0bah,06ch,068h,0bbh,0b4h,06ch,068h,044h,048h,088h,088h	; a22a  ..lh..lh..lhDH..
	defb 088h,0cah,0bbh,0bbh,088h,0cah,0bbh,0bbh,088h,0cah,0bbh,0bbh,088h,0c4h,044h,044h	; a23a  ..............DD
	defb 088h,0cah,0bbh,0bbh,088h,0cah,0bbh,0bbh,088h,0c4h,0bbh,0bbh,088h,088h,044h,044h	; a24a  ..............DD
	defb 0aah,0aeh,0bah,0aah,0aah,0aeh,0bah,0aah,0aah,0aeh,0bah,0aah,0aah,0aeh,0bah,0aah	; a25a  ................
	defb 0aah,0aeh,0bah,0aah,0aah,04eh,0ebh,0aah,0a4h,0eeh,0eeh,0bah,0a4h,0eeh,04eh,0bah	; a26a  .....N........N.
	defb 0a4h,0eeh,04eh,0bah,0a4h,0eeh,04eh,0bah,0a4h,0eeh,04eh,0bah,0a4h,0eeh,04eh,0bah	; a27a  ..N...N...N...N.
	defb 04eh,0eeh,0eeh,0ebh,04eh,0e4h,0e4h,0ebh,04eh,0e4h,0e4h,0ebh,04eh,0e4h,0e4h,0ebh	; a28a  N...N...N...N...
	defb 0bbh,0bbh,0bbh,0aah,0bbh,0bbh,0bbh,0aah,0bbh,0bbh,0bbh,0aah,0bbh,0bbh,0bbh,0aah	; a29a  ................
	defb 0bbh,0bbh,0bbh,0aah,0bbh,0bbh,0bbh,0aah,0bbh,0bbh,0bbh,0aah,044h,044h,044h,044h	; a2aa  ............DDDD
	defb 0a4h,0eeh,0eeh,04ah,0a4h,0eeh,0eeh,04ah,0a4h,0eeh,0eeh,04ah,0a4h,0eeh,0eeh,04ah	; a2ba  ...J...J...J...J
	defb 0a4h,0eeh,0eeh,04ah,04eh,0eeh,0eeh,04ah,04eh,0eeh,0eeh,04ah,04eh,0eeh,0eeh,04ah	; a2ca  ...JN..JN..JN..J
	defb 04eh,0eeh,0eeh,0eeh,044h,0a4h,044h,0a4h,04eh,0eeh,0eeh,0eeh,044h,04ah,044h,044h	; a2da  N...D.D.N...DJDD
	defb 04eh,0eeh,0eeh,0eeh,04ah,044h,0a4h,04ah,04eh,0eeh,0eeh,0eeh,044h,04ah,04ah,044h	; a2ea  N...JD.JN...DJJD
	defb 04eh,0eeh,0eeh,0eeh,04ah,04ah,0a4h,0aah,04eh,0eeh,0eeh,0eeh,044h,044h,044h,044h	; a2fa  N...JJ..N...DDDD
	defb 04eh,0eeh,0eeh,0eeh,044h,044h,044h,04ah,04eh,0eeh,0eeh,0eeh,044h,044h,044h,044h	; a30a  N...DDDJN...DDDD
	defb 0eeh,0eeh,0eeh,0e4h,044h,044h,044h,044h,0eeh,0eeh,0eeh,0e4h,044h,04ah,044h,044h	; a31a  ....DDDD....DJDD
	defb 0eeh,0eeh,0eeh,0e4h,044h,044h,044h,044h,0eeh,0eeh,0eeh,0e4h,044h,044h,044h,044h	; a32a  ....DDDD....DDDD
	defb 0eeh,0eeh,0eeh,0e4h,044h,044h,044h,044h,0eeh,0eeh,0eeh,0e4h,0a4h,04ah,044h,044h	; a33a  ....DDDD.....JDD
	defb 0eeh,0eeh,0eeh,0e4h,044h,04ah,044h,044h,0eeh,0eeh,0eeh,0e4h,0a4h,0a4h,0a4h,0a4h	; a34a  ....DJDD........
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; a35a  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; a36a  ................
	defb 0a4h,000h,000h,0aah,0aah,0aah,0aah,0aah,0a4h,040h,044h,04ah,0a4h,004h,000h,04ah	; a37a  .........@DJ...J
	defb 0a4h,040h,000h,04ah,0a4h,000h,000h,04ah,0a4h,000h,000h,04ah,0a4h,000h,000h,04ah	; a38a  .@.J...J...J...J
	defb 0aah,0aah,0aah,0aah,044h,044h,044h,04ah,040h,000h,000h,04ah,040h,000h,004h,04ah	; a39a  ....DDDJ@..J@..J
	defb 040h,000h,040h,04ah,040h,004h,000h,04ah,044h,044h,044h,04ah,0aah,0aah,0aah,0aah	; a3aa  @.@J@..JDDDJ....
	defb 055h,055h,04bh,055h,055h,055h,04bh,055h,055h,054h,0ebh,0b5h,055h,04bh,0eeh,0bbh	; a3ba  UUKUUUKUUT..UK..
	defb 054h,0bbh,0beh,0ebh,04bh,0bbh,0bbh,0eeh,04bh,0bbh,0bbh,0beh,054h,0bbh,0bbh,0b4h	; a3ca  T...K...K...T...
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; a3da  UUUUUUUUUUUUUUUU
	defb 0b5h,055h,055h,055h,0b4h,0bbh,0bbh,0b5h,04bh,00bh,0bbh,055h,0e0h,0b4h,044h,055h	; a3ea  .UUU....K..U..DU
	defb 055h,04bh,0bbh,04bh,055h,054h,0b4h,0b0h,055h,055h,04bh,00bh,055h,055h,04bh,04bh	; a3fa  UK.KUT..UUK.UUKK
	defb 055h,055h,04bh,054h,055h,055h,04bh,054h,055h,055h,04bh,055h,055h,055h,055h,055h	; a40a  UUKTUUKTUUKUUUUU
	defb 00bh,0b4h,055h,055h,0bbh,0bbh,055h,055h,0bbh,0bbh,055h,055h,0bbh,0b4h,055h,055h	; a41a  ..UU..UU..UU..UU
	defb 0bbh,045h,055h,055h,0b4h,055h,055h,055h,045h,055h,055h,055h,055h,055h,055h,055h	; a42a  .EUU.UUUEUUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; a43a  UUUUUUUUUUUUUUUU
	defb 055h,055h,055h,05bh,05bh,0bbh,0bbh,04bh,055h,0bbh,0b0h,0b4h,055h,044h,04bh,00bh	; a44a  UUU[[..KU...UDK.
	defb 055h,0b4h,055h,055h,055h,0b4h,055h,055h,05bh,0beh,045h,055h,0bbh,0eeh,0b4h,055h	; a45a  U.UUU.UU[.EU...U
	defb 0beh,0ebh,0bbh,045h,0eeh,0bbh,0bbh,0b4h,0ebh,0bbh,0bbh,0b4h,04bh,0bbh,0bbh,045h	; a46a  ...E........K..E
	defb 055h,055h,05bh,0b0h,055h,055h,0bbh,0bbh,055h,055h,0bbh,0bbh,055h,055h,04bh,0bbh	; a47a  UU[.UU..UU..UUK.
	defb 055h,055h,054h,0bbh,055h,055h,055h,04bh,055h,055h,055h,054h,055h,055h,055h,055h	; a48a  UUT.UUUKUUUTUUUU
	defb 0b4h,0bbh,0b4h,055h,00bh,04bh,045h,055h,0b0h,0b4h,055h,055h,0b4h,0b4h,055h,055h	; a49a  ...U.KEU..UU..UU
	defb 045h,0b4h,055h,055h,045h,0b4h,055h,055h,055h,0b4h,055h,055h,055h,055h,055h,055h	; a4aa  E.UUE.UUU.UUUUUU
	defb 055h,055h,055h,05bh,055h,055h,055h,04bh,055h,055h,054h,0bbh,055h,055h,05bh,0bbh	; a4ba  UUU[UUUKUUT.UU[.
	defb 055h,055h,055h,0bbh,055h,055h,055h,05bh,055h,055h,055h,05bh,055h,055h,055h,04bh	; a4ca  UUU.UUU[UUU[UUUK
	defb 0e5h,055h,055h,055h,0e4h,055h,055h,055h,0beh,045h,055h,055h,0bbh,0e5h,055h,055h	; a4da  .UUU.UUU.EUU..UU
	defb 0bbh,055h,055h,055h,0b5h,055h,055h,055h,0e5h,055h,055h,055h,0e5h,055h,055h,055h	; a4ea  .UUU.UUU.UUU.UUU
	defb 055h,055h,054h,0bbh,055h,055h,04bh,0bbh,055h,055h,0bbh,0b5h,055h,055h,0bbh,055h	; a4fa  UUT.UUK.UU..UU.U
	defb 055h,055h,0bbh,055h,055h,055h,05bh,0e5h,055h,055h,05bh,0beh,055h,055h,055h,04bh	; a50a  UU.UUU[.UU[.UUUK
	defb 0e5h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; a51a  .UUUUUUUUUUUUUUU
	defb 055h,05bh,055h,055h,05eh,0b5h,055h,055h,0ebh,0b5h,055h,055h,0b4h,055h,055h,055h	; a52a  U[UU^.UU..UU.UUU
	defb 044h,044h,044h,044h,0a4h,044h,044h,044h,0aah,0a4h,044h,044h,044h,044h,044h,044h	; a53a  DDDD.DDD..DDDDDD
	defb 0bbh,0bbh,0bah,044h,0bah,0aah,0aah,044h,0bah,0aah,0aah,044h,044h,044h,044h,044h	; a54a  ...D...D...DDDDD
	defb 0bbh,0b4h,0bah,044h,0aah,0a4h,0bah,044h,0aah,0a4h,0bah,044h,044h,044h,044h,044h	; a55a  ...D...D...DDDDD
	defb 0bbh,0bbh,0bah,044h,0bah,0aah,0aah,044h,0bah,0aah,0aah,044h,044h,044h,044h,044h	; a56a  ...D...D...DDDDD
	defb 04bh,0bbh,0bbh,0bbh,044h,044h,044h,044h,04bh,0bbh,0bbh,0bbh,044h,044h,044h,044h	; a57a  K...DDDDK...DDDD
	defb 04bh,0bbh,0bbh,0bbh,044h,044h,044h,044h,04bh,0bbh,0bbh,0bbh,044h,044h,044h,044h	; a58a  K...DDDDK...DDDD
	defb 04eh,0eeh,0eeh,0ebh,04eh,044h,044h,0ebh,04eh,0eeh,0eeh,0ebh,04eh,044h,044h,0ebh	; a59a  N...NDD.N...NDD.
	defb 04eh,0eeh,0eeh,0ebh,04eh,044h,044h,0ebh,04eh,0eeh,0eeh,0ebh,04eh,044h,044h,0ebh	; a5aa  N...NDD.N...NDD.
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; a5ba  DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,041h,044h,044h,044h,044h,044h,044h,041h,041h,044h,044h,044h,044h	; a5ca  DDDADDDDDDAADDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,041h,014h,044h,011h,014h,011h	; a5da  DDDDDDDDDDA.D...
	defb 011h,044h,041h,011h,044h,014h,041h,014h,041h,044h,014h,014h,044h,014h,044h,044h	; a5ea  .DA.D.A.AD..D.DD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,011h,014h,014h,044h,011h,041h,011h,044h	; a5fa  DDDDDDDD...D.A.D
	defb 011h,014h,011h,011h,041h,011h,041h,014h,041h,011h,044h,011h,014h,011h,041h,044h	; a60a  ....A.A.A.D...AD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; a61a  DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,014h,044h,044h,044h,011h,044h,044h,044h	; a62a  DDDDDDDD.DDD.DDD
	defb 044h,044h,044h,014h,044h,041h,041h,041h,044h,044h,044h,044h,044h,014h,041h,041h	; a63a  DDD.DAAADDDDD.AA
	defb 044h,044h,044h,044h,044h,044h,041h,044h,044h,044h,014h,041h,044h,044h,044h,014h	; a64a  DDDDDDADDD.ADDD.
	defb 014h,014h,014h,014h,041h,014h,044h,044h,014h,044h,014h,014h,041h,014h,044h,011h	; a65a  ....A.DD.D..A.D.
	defb 014h,044h,014h,044h,044h,041h,041h,041h,044h,014h,041h,041h,041h,044h,014h,041h	; a66a  .D.DDAAAD.AAAD.A
	defb 041h,014h,011h,041h,014h,014h,011h,014h,041h,041h,041h,041h,011h,014h,011h,014h	; a67a  A..A....AAAA....
	defb 044h,041h,014h,011h,014h,014h,011h,011h,014h,041h,041h,014h,041h,041h,044h,011h	; a68a  DA.......AA.AAD.
	defb 041h,044h,044h,044h,014h,014h,044h,044h,011h,011h,014h,044h,014h,011h,011h,044h	; a69a  ADDD..DD...D...D
	defb 011h,041h,041h,044h,041h,044h,011h,044h,014h,011h,041h,014h,011h,014h,014h,014h	; a6aa  .AADAD.D..A.....
	defb 044h,044h,044h,044h,044h,014h,044h,044h,044h,044h,041h,044h,044h,041h,044h,044h	; a6ba  DDDDD.DDDDADDADD
	defb 044h,044h,014h,044h,044h,014h,044h,044h,044h,041h,044h,014h,044h,044h,044h,044h	; a6ca  DD.DD.DDDAD.DDDD
	defb 044h,044h,044h,044h,041h,044h,041h,044h,044h,044h,044h,044h,044h,014h,041h,041h	; a6da  DDDDADADDDDDD.AA
	defb 044h,044h,044h,044h,044h,041h,044h,044h,044h,014h,044h,044h,044h,044h,044h,0d4h	; a6ea  DDDDDADDD.DDDDD.
	defb 044h,044h,014h,014h,044h,041h,041h,041h,044h,044h,011h,014h,044h,044h,011h,041h	; a6fa  DD..DAAADD..DD.A
	defb 014h,041h,014h,014h,044h,044h,044h,041h,044h,041h,011h,044h,044h,011h,044h,044h	; a70a  .A..DDDADA.DD.DD
	defb 014h,041h,041h,044h,041h,014h,011h,014h,014h,011h,041h,014h,041h,014h,011h,044h	; a71a  .AADA.....A.A..D
	defb 041h,041h,014h,044h,044h,011h,011h,044h,011h,011h,014h,044h,044h,011h,014h,044h	; a72a  AA.DD..D...DD..D
	defb 044h,044h,044h,044h,044h,044h,014h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; a73a  DDDDDD.DDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; a74a  DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,0d4h,041h,044h,044h,044h,044h,041h,04dh,044h,044h,044h,04dh,044h	; a75a  DDD.ADDDDAMDDDMD
	defb 044h,014h,04dh,041h,044h,044h,04dh,044h,044h,044h,044h,044h,044h,044h,044h,044h	; a76a  D.MADDMDDDDDDDDD
	defb 044h,044h,044h,011h,041h,044h,014h,044h,044h,041h,044h,014h,044h,044h,044h,044h	; a77a  DDD.AD.DDAD.DDDD
	defb 044h,014h,041h,041h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; a78a  D.AADDDDDDDDDDDD
	defb 014h,014h,014h,044h,041h,041h,044h,044h,014h,014h,044h,044h,044h,041h,044h,044h	; a79a  ...DAADD..DDDADD
	defb 044h,014h,044h,044h,041h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; a7aa  D.DDADDDDDDDDDDD
	defb 044h,044h,044h,044h,055h,055h,055h,055h,0bbh,0bbh,0bbh,0bbh,0eeh,0eeh,0eeh,0eeh	; a7ba  DDDDUUUU........
	defb 0bbh,0bbh,0ebh,0bbh,044h,04bh,0ebh,044h,055h,04bh,0ebh,055h,055h,04bh,0ebh,055h	; a7ca  ....DK.DUK.UUK.U
	defb 044h,044h,044h,044h,055h,055h,055h,055h,0bbh,0bbh,0bbh,0bbh,0eeh,0eeh,0eeh,0eeh	; a7da  DDDDUUUU........
	defb 0bbh,0bbh,0bbh,0bbh,044h,044h,044h,044h,055h,055h,055h,055h,055h,055h,055h,055h	; a7ea  ....DDDDUUUUUUUU
	defb 044h,044h,044h,044h,055h,055h,055h,055h,0bbh,0bbh,055h,055h,0eeh,0eeh,0b5h,055h	; a7fa  DDDDUUUU..UU...U
	defb 0bbh,0bbh,0ebh,055h,044h,04bh,0ebh,055h,055h,04bh,0ebh,055h,055h,04bh,0ebh,055h	; a80a  ...UDK.UUK.UUK.U
	defb 044h,04bh,0ebh,044h,055h,04bh,0ebh,055h,055h,04bh,0ebh,0bbh,055h,04bh,0beh,0eeh	; a81a  DK.DUK.UUK..UK..
	defb 055h,054h,0bbh,0bbh,055h,055h,044h,044h,055h,055h,055h,055h,055h,055h,055h,055h	; a82a  UT..UUDDUUUUUUUU
	defb 044h,044h,044h,044h,055h,055h,055h,055h,055h,055h,0bbh,0bbh,055h,04bh,0beh,0eeh	; a83a  DDDDUUUUUU..UK..
	defb 055h,04bh,0ebh,0bbh,055h,04bh,0ebh,044h,055h,04bh,0ebh,055h,055h,04bh,0ebh,055h	; a84a  UK..UK.DUK.UUK.U
	defb 044h,04bh,0ebh,044h,055h,04bh,0ebh,055h,0bbh,0bbh,0ebh,055h,0eeh,0eeh,0bbh,055h	; a85a  DK.DUK.U...U...U
	defb 0bbh,0bbh,0b5h,055h,044h,044h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; a86a  ...UDDUUUUUUUUUU
	defb 044h,04bh,0ebh,044h,055h,04bh,0ebh,055h,055h,04bh,0ebh,055h,055h,04bh,0ebh,055h	; a87a  DK.DUK.UUK.UUK.U
	defb 055h,04bh,0ebh,055h,055h,04bh,0ebh,055h,055h,04bh,0ebh,055h,055h,04bh,0ebh,055h	; a88a  UK.UUK.UUK.UUK.U
	defb 044h,04bh,0ebh,044h,055h,04bh,0ebh,055h,0bbh,0bbh,0ebh,0bbh,0eeh,0eeh,0eeh,0eeh	; a89a  DK.DUK.U........
	defb 0bbh,0bbh,0bbh,0bbh,044h,044h,044h,044h,055h,055h,055h,055h,055h,055h,055h,055h	; a8aa  ....DDDDUUUUUUUU
	defb 044h,044h,044h,044h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; a8ba  DDDDUUUUUUUUUUUU
	defb 055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h,055h	; a8ca  UUUUUUUUUUUUUUUU
	defb 044h,04bh,0ebh,044h,055h,04bh,0ebh,055h,055h,04bh,0ebh,0bbh,055h,04bh,0eeh,0eeh	; a8da  DK.DUK.UUK..UK..
	defb 055h,04bh,0ebh,0bbh,055h,04bh,0ebh,044h,055h,04bh,0ebh,055h,055h,04bh,0ebh,055h	; a8ea  UK..UK.DUK.UUK.U
	defb 044h,04bh,0ebh,044h,055h,04bh,0ebh,055h,0bbh,0bbh,0ebh,055h,0eeh,0eeh,0ebh,055h	; a8fa  DK.DUK.U...U...U
	defb 0bbh,0bbh,0ebh,055h,044h,04bh,0ebh,055h,055h,04bh,0ebh,055h,055h,04bh,0ebh,055h	; a90a  ...UDK.UUK.UUK.U
	defb 044h,04bh,0ebh,044h,055h,04bh,0ebh,055h,0bbh,0bbh,0ebh,0bbh,0eeh,0eeh,0eeh,0eeh	; a91a  DK.DUK.U........
	defb 0bbh,0bbh,0ebh,0bbh,044h,04bh,0ebh,044h,055h,04bh,0ebh,055h,055h,04bh,0ebh,055h	; a92a  ....DK.DUK.UUK.U
	defb 044h,044h,044h,044h,04eh,044h,044h,0ebh,04eh,0eeh,0eeh,0ebh,04eh,044h,044h,0ebh	; a93a  DDDDNDD.N...NDD.
	defb 04eh,0eeh,0eeh,0ebh,04eh,044h,044h,0ebh,04eh,0eeh,0eeh,0ebh,04eh,044h,044h,0ebh	; a94a  N...NDD.N...NDD.
	defb 044h,044h,044h,044h,044h,044h,044h,044h,04eh,0eeh,0eeh,0eeh,044h,04ah,044h,044h	; a95a  DDDDDDDDN...DJDD
	defb 04eh,0eeh,0eeh,0eeh,04ah,044h,0a4h,04ah,04eh,0eeh,0eeh,0eeh,044h,04ah,04ah,044h	; a96a  N...JD.JN...DJJD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,0eeh,0eeh,0eeh,0e4h,0a4h,04ah,044h,044h	; a97a  DDDDDDDD.....JDD
	defb 0eeh,0eeh,0eeh,0e4h,044h,04ah,044h,044h,0eeh,0eeh,0eeh,0e4h,0a4h,0a4h,0a4h,0a4h	; a98a  ....DJDD........
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a99a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9aa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9ba  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9ca  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9da  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9ea  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a9fa  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa0a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa1a  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; aa2a  ................

; ----------------------------------------------------------------------
; DATOS mapa_AA3A: El mapa de la habitacion 1.1: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xaa3a..0xab60  (294 bytes)
DATA_mapa_AA3A:
	defb 093h,019h,08bh,008h,083h,019h,011h,085h,019h,081h,02ah,086h,019h,081h,008h,009h	; aa3a  ..........*.....
	defb 00ah,084h,008h,009h,00ah,008h,083h,019h,012h,084h,019h,015h,081h,02ah,086h,019h	; aa4a  .............*..
	defb 081h,008h,00bh,00ch,084h,008h,00bh,00ch,008h,083h,019h,02bh,082h,019h,011h,019h	; aa5a  ...........+....
	defb 081h,016h,02ah,086h,019h,08bh,008h,081h,019h,016h,018h,02bh,082h,019h,012h,019h	; aa6a  ..*........+....
	defb 081h,016h,02ah,015h,017h,084h,019h,08bh,008h,02bh,019h,015h,017h,02bh,082h,019h	; aa7a  ..*......+...+..
	defb 02bh,019h,015h,016h,02ah,015h,017h,084h,019h,08bh,008h,02bh,013h,016h,018h,02bh	; aa8a  +...*......+...+
	defb 082h,019h,02bh,019h,016h,015h,02ah,015h,017h,084h,019h,08bh,008h,02bh,013h,015h	; aa9a  ..+...*......+..
	defb 018h,02bh,081h,019h,017h,02bh,019h,015h,016h,02ah,015h,017h,082h,019h,011h,019h	; aaaa  .+...+...*......
	defb 081h,008h,009h,00ah,084h,008h,009h,00ah,008h,02bh,018h,016h,017h,02bh,018h,013h	; aaba  .........+...+..
	defb 017h,02bh,02ah,081h,015h,02ah,015h,017h,082h,019h,012h,019h,081h,008h,00bh,00ch	; aaca  .+*..*..........
	defb 084h,008h,00bh,00ch,008h,02bh,04ah,015h,018h,000h,04ah,013h,018h,02bh,02ah,081h	; aada  .....+J...J..+*.
	defb 015h,018h,015h,018h,082h,019h,02bh,019h,08bh,008h,017h,018h,015h,017h,0c1h,000h	; aaea  ......+.........
	defb 018h,0ffh,02bh,082h,000h,018h,015h,018h,017h,019h,02ah,02bh,019h,08bh,008h,017h	; aafa  ..+.......*+....
	defb 000h,016h,082h,018h,088h,000h,017h,015h,02ah,02bh,019h,099h,008h,083h,000h,02bh	; ab0a  ........*+.....+
	defb 013h,099h,008h,083h,000h,02bh,013h,081h,008h,009h,00ah,084h,008h,009h,00ah,08eh	; ab1a  .....+..........
	defb 008h,02ch,02dh,02eh,02fh,02bh,018h,081h,008h,00bh,00ch,084h,008h,00bh,00ch,08eh	; ab2a  .,-./+..........
	defb 008h,030h,031h,032h,033h,081h,000h,099h,008h,034h,035h,036h,037h,081h,000h,099h	; ab3a  .0123....4567...
	defb 008h,038h,039h,03ah,03bh,081h,000h,08bh,008h,0cfh,001h,002h,0ffh,0cfh,002h,001h	; ab4a  .89:;...........
	defb 0ffh,0cfh,001h,002h,0ffh,0ffh	; ab5a

; ----------------------------------------------------------------------
; DATOS mapa_AB60: El mapa de la habitacion 1.2: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xab60..0xac6a  (266 bytes)
DATA_mapa_AB60:
	defb 08bh,008h,087h,019h,08dh,008h,009h,00ah,084h,008h,009h,00ah,008h,019h,081h,015h	; ab60  ................
	defb 084h,019h,081h,008h,009h,00ah,084h,008h,009h,00ah,082h,008h,00bh,00ch,084h,008h	; ab70  ................
	defb 00bh,00ch,008h,019h,081h,016h,084h,019h,081h,008h,00bh,00ch,084h,008h,00bh,00ch	; ab80  ................
	defb 08ch,008h,019h,081h,015h,084h,019h,097h,008h,019h,015h,016h,084h,019h,097h,008h	; ab90  ................
	defb 019h,015h,016h,084h,019h,097h,008h,019h,015h,016h,084h,019h,08dh,008h,009h,00ah	; aba0  ................
	defb 084h,008h,009h,00ah,008h,02ah,015h,016h,082h,019h,02ah,019h,081h,008h,009h,00ah	; abb0  .....*....*.....
	defb 084h,008h,009h,00ah,082h,008h,00bh,00ch,084h,008h,00bh,00ch,008h,02ah,081h,015h	; abc0  .............*..
	defb 082h,019h,02ah,019h,081h,008h,00bh,00ch,084h,008h,00bh,00ch,08ch,008h,02ah,081h	; abd0  ..*...........*.
	defb 015h,082h,019h,02ah,019h,097h,008h,02ah,081h,015h,017h,019h,013h,02ah,019h,089h	; abe0  ...*...*.....*..
	defb 008h,001h,002h,08bh,008h,081h,000h,016h,017h,015h,013h,02ah,019h,089h,008h,002h	; abf0  ...........*....
	defb 001h,08bh,008h,083h,000h,015h,000h,018h,013h,087h,008h,0c1h,001h,002h,0ffh,081h	; ac00  ................
	defb 008h,009h,00ah,084h,008h,009h,00ah,008h,083h,000h,015h,000h,018h,013h,081h,008h	; ac10  ................
	defb 009h,00ah,083h,008h,0c1h,002h,001h,0ffh,081h,008h,00bh,00ch,084h,008h,00bh,00ch	; ac20  ................
	defb 008h,085h,000h,081h,018h,081h,008h,00bh,00ch,081h,008h,0c2h,001h,002h,0ffh,08bh	; ac30  ................
	defb 008h,087h,000h,085h,008h,0c2h,002h,001h,0ffh,08bh,008h,087h,000h,083h,008h,0c3h	; ac40  ................
	defb 001h,002h,0ffh,08bh,008h,087h,000h,083h,008h,0c3h,002h,001h,0ffh,0cfh,001h,002h	; ac50  ................
	defb 0ffh,0cfh,002h,001h,0ffh,0cfh,001h,002h,0ffh,0ffh	; ac60  ..........

; ----------------------------------------------------------------------
; DATOS mapa_AC6A: El mapa de la habitacion 1.3: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xac6a..0xadd6  (364 bytes)
DATA_mapa_AC6A:
	defb 082h,008h,081h,019h,081h,02ah,098h,019h,082h,008h,019h,011h,081h,02ah,085h,019h	; ac6a  .....*.......*..
	defb 02ah,015h,090h,019h,082h,008h,019h,012h,081h,02ah,082h,019h,015h,017h,019h,02ah	; ac7a  *........*.....*
	defb 016h,090h,019h,082h,008h,019h,02bh,081h,02ah,082h,019h,015h,018h,019h,02ah,015h	; ac8a  ......+.*.....*.
	defb 08eh,019h,081h,015h,082h,008h,015h,02bh,081h,02ah,082h,019h,016h,017h,019h,02ah	; ac9a  .......+.*.....*
	defb 016h,085h,019h,015h,018h,083h,019h,018h,015h,019h,081h,016h,082h,008h,016h,02bh	; acaa  ...............+
	defb 081h,02ah,019h,018h,019h,015h,017h,019h,02ah,016h,085h,019h,015h,018h,083h,019h	; acba  .*......*.......
	defb 018h,016h,019h,017h,015h,082h,008h,016h,02bh,081h,02ah,019h,017h,02ah,015h,017h	; acca  ........+.*..*..
	defb 019h,02ah,016h,083h,019h,018h,019h,015h,018h,081h,019h,018h,019h,018h,016h,019h	; acda  .*..............
	defb 017h,016h,082h,008h,015h,02bh,081h,02ah,081h,017h,02ah,016h,018h,081h,017h,016h	; acea  .....+.*..*.....
	defb 081h,019h,015h,019h,017h,019h,015h,018h,081h,019h,018h,019h,017h,016h,019h,081h	; acfa  ................
	defb 016h,082h,008h,000h,02bh,018h,02ah,017h,018h,02ah,015h,082h,017h,015h,081h,019h	; ad0a  ....+.*..*......
	defb 016h,013h,018h,019h,015h,018h,081h,019h,017h,02bh,017h,015h,019h,081h,016h,082h	; ad1a  .........+......
	defb 008h,081h,000h,017h,02ah,018h,017h,02ah,015h,082h,018h,015h,081h,019h,016h,02ah	; ad2a  ....*..*.......*
	defb 081h,017h,016h,018h,019h,081h,017h,02bh,018h,016h,081h,017h,016h,0c1h,001h,002h	; ad3a  .......+........
	defb 0ffh,000h,018h,02ah,081h,018h,082h,000h,081h,018h,015h,017h,019h,015h,02ah,018h	; ad4a  ...*..........*.
	defb 017h,015h,018h,02ah,017h,018h,02bh,017h,015h,081h,017h,015h,0c1h,002h,001h,0ffh	; ad5a  ...*..+.........
	defb 081h,018h,088h,000h,017h,015h,016h,02ah,081h,018h,081h,000h,02ah,018h,017h,02bh	; ad6a  .......*....*..+
	defb 017h,000h,081h,018h,015h,0c1h,001h,002h,0ffh,089h,000h,0c1h,02ch,02dh,02eh,02fh	; ad7a  ............,-./
	defb 0ffh,089h,008h,0c1h,002h,001h,0ffh,088h,000h,092h,008h,0c1h,001h,002h,0ffh,000h	; ad8a  ................
	defb 0c1h,02ch,02dh,02eh,02fh,0ffh,092h,008h,0c1h,002h,001h,0ffh,000h,0c1h,030h,031h	; ad9a  .,-./.........01
	defb 032h,033h,0ffh,092h,008h,0c1h,001h,002h,0ffh,000h,0c1h,034h,035h,036h,037h,0ffh	; adaa  23.........4567.
	defb 092h,008h,0c1h,002h,001h,0ffh,000h,0c1h,038h,039h,03ah,03bh,0ffh,092h,008h,0cfh	; adba  ........89:;....
	defb 001h,002h,0ffh,0cfh,002h,001h,0ffh,0cfh,001h,002h,0ffh,0ffh	; adca  ............

; ----------------------------------------------------------------------
; DATOS mapa_ADD6: El mapa de la habitacion 1.4: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xadd6..0xaeee  (280 bytes)
DATA_mapa_ADD6:
	defb 019h,018h,09eh,019h,018h,08ah,019h,018h,015h,091h,019h,018h,087h,019h,018h,015h	; add6  ................
	defb 019h,017h,016h,091h,019h,018h,081h,019h,017h,082h,019h,011h,019h,018h,016h,019h	; ade6  ................
	defb 017h,015h,08eh,019h,081h,015h,019h,018h,015h,018h,017h,082h,019h,012h,019h,018h	; adf6  ................
	defb 016h,019h,017h,016h,085h,019h,018h,084h,019h,018h,015h,019h,081h,016h,0c1h,015h	; ae06  ................
	defb 017h,0ffh,018h,082h,019h,0c1h,016h,019h,017h,0ffh,016h,085h,019h,017h,084h,019h	; ae16  ................
	defb 018h,016h,019h,081h,015h,0c1h,016h,017h,0ffh,017h,082h,019h,017h,013h,017h,015h	; ae26  ................
	defb 019h,017h,016h,083h,019h,015h,018h,017h,082h,019h,017h,019h,018h,016h,019h,015h	; ae36  ................
	defb 081h,016h,018h,015h,017h,018h,081h,019h,081h,017h,013h,018h,016h,02bh,017h,016h	; ae46  .............+..
	defb 081h,019h,016h,019h,015h,017h,018h,082h,019h,018h,019h,017h,016h,019h,015h,016h	; ae56  ................
	defb 015h,018h,016h,081h,017h,018h,02bh,017h,018h,000h,017h,015h,02bh,017h,015h,081h	; ae66  ......+.....+...
	defb 019h,016h,02bh,016h,018h,017h,082h,019h,0c1h,017h,015h,0ffh,019h,015h,081h,016h	; ae76  ..+.............
	defb 017h,016h,018h,081h,000h,02bh,018h,0c1h,017h,000h,0ffh,02bh,018h,015h,081h,019h	; ae86  .....+.....+....
	defb 016h,02bh,015h,081h,017h,081h,019h,081h,017h,016h,018h,016h,02bh,015h,016h,015h	; ae96  .+..........+...
	defb 018h,015h,017h,0c1h,000h,018h,0ffh,018h,082h,000h,02bh,018h,015h,017h,019h,016h	; aea6  ..........+.....
	defb 02bh,016h,081h,017h,018h,02bh,017h,018h,000h,017h,015h,02bh,082h,015h,018h,016h	; aeb6  +....+.....+....
	defb 082h,018h,088h,000h,017h,015h,016h,000h,016h,018h,081h,000h,02bh,018h,0c1h,017h	; aec6  ............+...
	defb 000h,0ffh,02bh,081h,015h,0bfh,008h,0bfh,008h,0bfh,008h,0cfh,001h,002h,0ffh,0cfh	; aed6  ..+.............
	defb 002h,001h,0ffh,0cfh,001h,002h,0ffh,0ffh	; aee6  ........

; ----------------------------------------------------------------------
; DATOS mapa_AEEE: El mapa de la habitacion 1.5: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xaeee..0xafed  (255 bytes)
DATA_mapa_AEEE:
	defb 08fh,019h,08dh,008h,001h,002h,083h,019h,018h,087h,019h,081h,015h,019h,08dh,008h	; aeee  ................
	defb 002h,001h,083h,019h,018h,084h,019h,018h,015h,019h,081h,016h,019h,08dh,008h,001h	; aefe  ................
	defb 002h,083h,019h,017h,082h,019h,017h,019h,018h,016h,019h,081h,015h,019h,08dh,008h	; af0e  ................
	defb 002h,001h,081h,019h,081h,018h,017h,082h,019h,017h,019h,018h,016h,019h,081h,015h	; af1e  ................
	defb 019h,08dh,008h,001h,002h,015h,019h,081h,017h,018h,082h,019h,018h,019h,017h,016h	; af2e  ................
	defb 019h,016h,015h,019h,08dh,008h,002h,001h,016h,02ah,081h,018h,017h,082h,019h,0c1h	; af3e  .........*......
	defb 017h,015h,0ffh,019h,016h,015h,019h,08dh,008h,001h,002h,016h,02ah,081h,017h,018h	; af4e  ............*...
	defb 081h,019h,081h,017h,016h,018h,016h,017h,081h,015h,019h,08dh,008h,002h,001h,015h	; af5e  ................
	defb 02ah,018h,081h,017h,018h,02ah,017h,018h,000h,0c1h,017h,015h,0ffh,015h,019h,08dh	; af6e  *....*..........
	defb 008h,001h,002h,016h,02ah,081h,018h,000h,018h,02ah,018h,0c1h,017h,000h,0ffh,018h	; af7e  ....*....*......
	defb 081h,015h,019h,08dh,008h,002h,001h,016h,02ah,081h,017h,0c1h,000h,018h,0ffh,018h	; af8e  ........*.......
	defb 082h,000h,018h,081h,015h,017h,08fh,008h,016h,000h,017h,082h,018h,088h,000h,017h	; af9e  ................
	defb 098h,008h,086h,000h,098h,008h,086h,000h,098h,008h,000h,02ch,02dh,02eh,02fh,081h	; afae  ...........,-./.
	defb 000h,028h,097h,008h,000h,030h,031h,032h,033h,081h,000h,029h,097h,008h,000h,034h	; afbe  .(...0123..)...4
	defb 035h,036h,037h,081h,000h,029h,097h,008h,000h,038h,039h,03ah,03bh,081h,000h,029h	; afce  567..)...89:;..)
	defb 08eh,008h,0cfh,001h,002h,0ffh,0cfh,002h,001h,0ffh,0cfh,001h,002h,0ffh,0ffh	; afde  ...............

; ----------------------------------------------------------------------
; DATOS mapa_AFED: El mapa de la habitacion 1.6: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xafed..0xb0cd  (224 bytes)
DATA_mapa_AFED:
	defb 001h,002h,086h,044h,01ah,08dh,044h,01ah,086h,044h,002h,001h,09dh,01bh,001h,002h	; afed  ...D..D..D......
	defb 084h,044h,01ch,01dh,01ah,081h,044h,020h,021h,044h,01ch,01dh,082h,044h,020h,021h	; affd  .D....D !D...D !
	defb 081h,044h,01ah,020h,021h,084h,044h,002h,001h,084h,044h,01eh,01fh,01ah,081h,044h	; b00d  .D. !.D...D....D
	defb 022h,023h,044h,01eh,083h,044h,022h,023h,081h,044h,01ah,022h,023h,084h,044h,001h	; b01d  "#D..D"#.D."#.D.
	defb 002h,086h,044h,01ah,08dh,044h,01ah,086h,044h,002h,001h,086h,044h,01ah,08dh,044h	; b02d  ..D..D..D...D..D
	defb 01ah,086h,044h,001h,002h,03ch,085h,03dh,01ah,08dh,03dh,01ah,086h,03dh,002h,001h	; b03d  ..D..<.=..=..=..
	defb 047h,083h,03dh,03ch,03dh,01ah,08dh,03dh,01ah,086h,03dh,001h,002h,042h,083h,044h	; b04d  G.=<=..=..=..B.D
	defb 03fh,03dh,01ah,085h,03dh,03eh,086h,044h,01ah,086h,044h,002h,001h,042h,085h,044h	; b05d  ?=..=>.D..D..B.D
	defb 01ah,085h,044h,042h,086h,044h,01ah,086h,044h,087h,003h,044h,01ah,081h,044h,093h	; b06d  ..DB.D..D..D..D.
	defb 003h,087h,004h,044h,01ah,081h,044h,093h,004h,088h,044h,01ah,085h,044h,042h,086h	; b07d  ...D..D...D..DB.
	defb 044h,01ah,08fh,044h,01ah,085h,044h,042h,086h,044h,01ah,08fh,044h,01ah,085h,044h	; b08d  D..D..DB.D..D..D
	defb 042h,086h,044h,01ah,08fh,044h,01ah,085h,044h,045h,086h,03dh,01ah,086h,03dh,088h	; b09d  B.D..D..DE.=..=.
	defb 044h,01ah,085h,044h,042h,086h,044h,01ah,08fh,044h,01ah,085h,044h,042h,086h,044h	; b0ad  D..DB.D..D..DB.D
	defb 01ah,086h,044h,0cfh,005h,007h,0ffh,0cfh,007h,005h,0ffh,0cfh,005h,007h,0ffh,0ffh	; b0bd  ..D.............

; ----------------------------------------------------------------------
; DATOS mapa_B0CD: El mapa de la habitacion 1.7: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb0cd..0xb1f3  (294 bytes)
DATA_mapa_B0CD:
	defb 084h,044h,0c1h,01ah,044h,044h,044h,0ffh,08ah,044h,0c1h,01ah,044h,044h,044h,0ffh	; b0cd  .D..DDD..D..DDD.
	defb 09fh,01bh,044h,01ch,01dh,081h,044h,01ah,044h,01ch,01dh,01ah,081h,044h,020h,021h	; b0dd  ..D...D.D....D !
	defb 044h,01ch,01dh,082h,044h,020h,021h,081h,044h,01ah,020h,021h,044h,01ah,083h,044h	; b0ed  D...D !.D. !D..D
	defb 01eh,01fh,081h,044h,01ah,044h,01eh,01fh,01ah,081h,044h,022h,023h,044h,01eh,01fh	; b0fd  ...D.D....D"#D..
	defb 082h,044h,022h,023h,081h,044h,01ah,022h,023h,044h,01ah,087h,044h,0c1h,01ah,044h	; b10d  .D"#.D."#D..D..D
	defb 044h,044h,0ffh,08ah,044h,0c1h,01ah,044h,044h,044h,0ffh,084h,044h,0c1h,01ah,044h	; b11d  DD..D..DDD..D..D
	defb 044h,044h,0ffh,08ah,044h,0c1h,01ah,044h,044h,044h,0ffh,084h,03dh,0c1h,01ah,03dh	; b12d  DD..D..DDD..=..=
	defb 03dh,03dh,0ffh,08ah,03dh,01ah,03dh,03eh,044h,01ah,082h,044h,084h,03dh,0c1h,01ah	; b13d  ==..=.=>D..D.=..
	defb 03dh,03dh,03dh,0ffh,08ah,03dh,01ah,03dh,046h,044h,01ah,087h,044h,0c1h,01ah,044h	; b14d  ===..=.=FD..D..D
	defb 044h,044h,0ffh,08ah,044h,01ah,044h,042h,044h,01ah,087h,044h,0c1h,01ah,044h,044h	; b15d  DD..D.DBD..D..DD
	defb 044h,0ffh,08ah,044h,01ah,044h,042h,044h,01ah,082h,044h,093h,003h,083h,044h,087h	; b16d  D..D.DBD..D...D.
	defb 003h,093h,004h,083h,044h,087h,004h,084h,044h,0c1h,01ah,044h,044h,044h,0ffh,08ah	; b17d  ....D...D..DDD..
	defb 044h,0c1h,01ah,044h,044h,044h,0ffh,084h,044h,0c1h,01ah,044h,044h,044h,0ffh,08ah	; b18d  D..DDD..D..DDD..
	defb 044h,0c1h,01ah,044h,044h,044h,0ffh,084h,044h,0c1h,01ah,044h,044h,044h,0ffh,08ah	; b19d  D..DDD..D..DDD..
	defb 044h,0c1h,01ah,044h,044h,044h,0ffh,03dh,03ch,082h,03dh,0c1h,01ah,03dh,03dh,03dh	; b1ad  D..DDD.=<.=..===
	defb 0ffh,08ah,03dh,0c1h,01ah,03dh,03dh,03dh,0ffh,044h,03fh,082h,03dh,01ah,081h,03dh	; b1bd  ..=..===.D?.=..=
	defb 03eh,01ah,08dh,044h,0c1h,01ah,044h,044h,044h,0ffh,084h,044h,01ah,081h,044h,042h	; b1cd  >..D..DDD..D..DB
	defb 01ah,08dh,044h,0c1h,01ah,044h,044h,044h,0ffh,0cfh,005h,007h,0ffh,0cfh,007h,005h	; b1dd  ..D..DDD........
	defb 0ffh,0cfh,005h,007h,0ffh,0ffh	; b1ed

; ----------------------------------------------------------------------
; DATOS mapa_B1F3: El mapa de la habitacion 1.8: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb1f3..0xb36c  (377 bytes)
DATA_mapa_B1F3:
	defb 084h,044h,0c1h,01ah,044h,044h,044h,0ffh,084h,044h,01ah,084h,044h,01ah,084h,044h	; b1f3  .D..DDD..D..D..D
	defb 005h,007h,09dh,01bh,007h,005h,044h,01ch,01dh,081h,044h,01ah,044h,01ch,01dh,01ah	; b203  ......D...D.D...
	defb 081h,044h,020h,021h,044h,01ch,01dh,044h,01ah,044h,020h,021h,081h,044h,01ah,020h	; b213  .D !D..D.D !.D.
	defb 021h,082h,044h,005h,007h,044h,01eh,01fh,081h,044h,01ah,044h,01eh,01fh,01ah,081h	; b223  !.D..D...D.D....
	defb 044h,022h,023h,044h,01eh,01fh,044h,01ah,044h,022h,023h,081h,044h,01ah,022h,023h	; b233  D"#D..D.D"#.D."#
	defb 082h,044h,007h,005h,084h,044h,0c1h,01ah,044h,044h,044h,0ffh,084h,044h,01ah,084h	; b243  .D...D..DDD..D..
	defb 044h,01ah,084h,044h,005h,007h,044h,040h,082h,03dh,0c1h,01ah,03dh,03dh,03dh,0ffh	; b253  D..D..D@.=..===.
	defb 084h,03dh,01ah,084h,03dh,01ah,084h,03dh,007h,005h,044h,045h,082h,03dh,0c1h,01ah	; b263  .=..=..=..DE.=..
	defb 03dh,03dh,03dh,0ffh,03ch,083h,03dh,01ah,084h,03dh,01ah,082h,03dh,03ch,03dh,005h	; b273  ===.<.=..=..=<=.
	defb 007h,044h,042h,082h,044h,0c1h,01ah,044h,044h,044h,0ffh,042h,083h,044h,01ah,084h	; b283  .DB.D..DDD.B.D..
	defb 044h,01ah,082h,044h,042h,044h,007h,005h,044h,042h,082h,044h,0c1h,01ah,044h,044h	; b293  D..DBD..DB.D..DD
	defb 044h,0ffh,042h,083h,044h,01ah,084h,044h,01ah,082h,044h,042h,044h,005h,007h,044h	; b2a3  D.B.D..D..DBD..D
	defb 042h,082h,044h,0c1h,01ah,044h,044h,044h,0ffh,042h,083h,044h,01ah,084h,044h,01ah	; b2b3  B.D..DDD.B.D..D.
	defb 082h,044h,042h,044h,007h,005h,083h,003h,0c1h,044h,01ah,044h,044h,0ffh,091h,003h	; b2c3  .DBD.....D.DD...
	defb 005h,007h,083h,004h,0c1h,044h,01ah,044h,044h,0ffh,091h,004h,007h,005h,084h,044h	; b2d3  .....D.DD......D
	defb 0c1h,01ah,044h,044h,044h,0ffh,084h,044h,01ah,084h,044h,01ah,082h,044h,042h,044h	; b2e3  ..DDD..D..D..DBD
	defb 005h,007h,084h,044h,0c1h,01ah,044h,044h,044h,0ffh,084h,044h,01ah,084h,044h,01ah	; b2f3  ...D..DDD..D..D.
	defb 082h,044h,042h,044h,007h,005h,084h,044h,0c1h,01ah,044h,044h,044h,0ffh,084h,044h	; b303  .DBD...D..DDD..D
	defb 01ah,084h,044h,01ah,082h,044h,042h,044h,005h,007h,084h,03dh,0c1h,01ah,03dh,03dh	; b313  ..D..DBD...=..==
	defb 03dh,0ffh,084h,03dh,01ah,084h,03dh,01ah,082h,03dh,046h,044h,007h,005h,084h,044h	; b323  =..=..=..=FD...D
	defb 0c1h,01ah,044h,044h,044h,0ffh,084h,044h,01ah,084h,044h,01ah,082h,044h,042h,044h	; b333  ..DDD..D..D..DBD
	defb 005h,007h,084h,044h,0c1h,01ah,044h,044h,044h,0ffh,084h,044h,01ah,084h,044h,01ah	; b343  ...D..DDD..D..D.
	defb 082h,044h,042h,044h,007h,081h,005h,0ceh,007h,005h,0ffh,081h,007h,0ceh,005h,007h	; b353  .DBD............
	defb 0ffh,081h,005h,0ceh,007h,005h,0ffh,007h,0ffh	; b363  .........

; ----------------------------------------------------------------------
; DATOS losetas_fase7: El juego de losetas de la fase 7: 41 losetas de 8x8 (32
;   bytes, p00:47F1); las habitaciones usan hasta la 28h
;   0xb36c..0xb88c  (1312 bytes)
DATA_losetas_fase7:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b36c  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; b37c  ................
	defb 0dch,0cch,0cch,0c4h,0ddh,0ddh,0ddh,0d4h,044h,044h,044h,044h,0ddh,0ddh,0ddh,0ddh	; b38c  ........DDDD....
	defb 0ddh,0ddh,0ddh,0ddh,044h,0ddh,0ddh,0d4h,04dh,0ddh,0d4h,04ch,0ddh,0ddh,04ch,0cdh	; b39c  ....D...M..L..L.
	defb 0dch,0cch,0cch,0c4h,0ddh,0ddh,0ddh,0d4h,044h,044h,044h,044h,0ddh,0ddh,0ddh,0ddh	; b3ac  ........DDDD....
	defb 0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0cch,0cch,0cch,0cch,0ddh,0ddh,0ddh,0ddh	; b3bc  ................
	defb 0dch,0cch,0cch,0c4h,0ddh,0ddh,0ddh,0d4h,044h,044h,044h,044h,0ddh,0ddh,0ddh,0ddh	; b3cc  ........DDDD....
	defb 0ddh,0ddh,0ddh,0ddh,04dh,0ddh,0ddh,044h,0c4h,04dh,0ddh,0d4h,0dch,0c4h,0ddh,0ddh	; b3dc  ....M..D.M......
	defb 0ddh,0d4h,0cdh,0d0h,0ddh,04ch,0d0h,000h,0d4h,0cdh,000h,000h,0d4h,0c0h,000h,000h	; b3ec  .....L..........
	defb 04ch,0d0h,000h,000h,0cdh,000h,000h,000h,0cdh,000h,000h,000h,0cdh,000h,000h,000h	; b3fc  L...............
	defb 00dh,0dch,04dh,0ddh,000h,00dh,0c4h,0ddh,000h,000h,0dch,04dh,000h,000h,00ch,04dh	; b40c  ..M........M...M
	defb 000h,000h,00dh,0c4h,000h,000h,000h,0dch,000h,000h,000h,0dch,000h,000h,000h,0dch	; b41c  ................
	defb 0ddh,0d4h,0cdh,0dbh,0ddh,04ch,0dbh,0bbh,0d4h,0cdh,0bbh,0bbh,0d4h,0cbh,0bbh,0bbh	; b42c  .....L..........
	defb 04ch,0dbh,0bbh,0bbh,0cdh,0bbh,0bbh,0bbh,0cdh,0bbh,0bbh,0bbh,0cdh,0bbh,0bbh,0bbh	; b43c  L...............
	defb 0bdh,0dch,04dh,0ddh,0bbh,0bdh,0c4h,0ddh,0bbh,0bbh,0dch,04dh,0bbh,0bbh,0bch,04dh	; b44c  ..M........M...M
	defb 0bbh,0bbh,0bdh,0c4h,0bbh,0bbh,0bbh,0dch,0bbh,0bbh,0bbh,0dch,0bbh,0bbh,0bbh,0dch	; b45c  ................
	defb 0cch,0adh,05fh,0cdh,0aah,0adh,05fh,0adh,0ddh,0d6h,0ddh,0d6h,0f5h,055h,055h,05ah	; b46c  .._..._......UUZ
	defb 05fh,0ffh,0ffh,0fdh,05fh,0cch,0cch,0adh,05fh,0aah,0aah,0adh,0adh,0ddh,0ddh,0d6h	; b47c  _..._..._.......
	defb 0ffh,0f7h,0efh,0ffh,077h,074h,077h,077h,0eeh,0e4h,07eh,0eeh,044h,046h,044h,046h	; b48c  ....wtww..~.DFDF
	defb 0e7h,077h,077h,074h,07fh,0eeh,0eeh,0e4h,07eh,0eeh,0eeh,0e4h,044h,046h,044h,046h	; b49c  .wwt....~...DFDF
	defb 077h,074h,0e7h,077h,0eeh,0e4h,07fh,0eeh,0eeh,0e4h,07eh,0eeh,044h,046h,044h,046h	; b4ac  wt.w......~.DFDF
	defb 0e7h,077h,077h,074h,07fh,0eeh,0eeh,0e4h,07eh,0eeh,0eeh,0e4h,044h,046h,044h,046h	; b4bc  .wwt....~...DFDF
	defb 0ffh,0f7h,0efh,0ffh,077h,074h,077h,077h,07eh,0e4h,07eh,0eeh,047h,046h,044h,046h	; b4cc  ....wtww~.~.GFDF
	defb 0f7h,077h,077h,074h,07fh,0eeh,0eeh,0e4h,07eh,0eeh,0eeh,0e4h,047h,046h,044h,046h	; b4dc  .wwt....~...GFDF
	defb 0f7h,074h,0e7h,077h,07eh,0e4h,07fh,0eeh,07eh,0e4h,07eh,0eeh,047h,046h,044h,046h	; b4ec  .t.w~...~.~.GFDF
	defb 0f7h,077h,077h,074h,07fh,0eeh,0eeh,0e4h,07eh,0eeh,0eeh,0e4h,047h,046h,044h,046h	; b4fc  .wwt....~...GFDF
	defb 0ffh,0f7h,0eeh,0eeh,077h,074h,077h,088h,0eeh,0e4h,078h,088h,044h,046h,044h,048h	; b50c  ....wtw...x.DFDH
	defb 0e7h,077h,077h,088h,07fh,0eeh,0e8h,088h,07eh,0eeh,0e8h,088h,044h,046h,044h,048h	; b51c  .ww.....~...DFDH
	defb 077h,074h,0e7h,088h,0eeh,0e4h,07eh,088h,0eeh,0e4h,078h,088h,044h,046h,044h,048h	; b52c  wt....~...x.DFDH
	defb 0e7h,077h,077h,088h,07fh,0eeh,0e8h,088h,07eh,0eeh,0e8h,088h,044h,046h,044h,048h	; b53c  .ww.....~...DFDH
	defb 0ffh,0ffh,0ffh,0fah,0f5h,055h,055h,05dh,0ffh,0ffh,0ffh,0fdh,0ffh,0cch,0cch,0adh	; b54c  .....UU]........
	defb 0ffh,0aah,0aah,0adh,05dh,0d6h,0ddh,0d6h,0f5h,05dh,0f5h,055h,0ffh,0fdh,05fh,0ffh	; b55c  ....]....].U.._.
	defb 0ffh,0ffh,0ffh,0fah,0f5h,055h,055h,05dh,0ffh,0ffh,0ffh,0fdh,0ffh,0cch,0cch,0adh	; b56c  .....UU]........
	defb 0ffh,0aah,0aah,0adh,05dh,0d6h,0ddh,0d6h,0f5h,05dh,0f5h,055h,0ffh,0fdh,05fh,0ffh	; b57c  ....]....].U.._.
	defb 0ffh,0ffh,0ffh,0fdh,0f5h,055h,055h,056h,05fh,0ffh,0ffh,0f6h,05fh,0cch,0cch,0a6h	; b58c  .....UUV_..._...
	defb 05fh,0aah,0aah,0a6h,0ddh,0d6h,0ddh,0d4h,055h,05dh,0f5h,05dh,0ffh,0fdh,05fh,0f6h	; b59c  _.......U].].._.
	defb 0ffh,0cdh,05fh,0cch,0ffh,0adh,05fh,0aah,05dh,0d6h,0ddh,0d6h,0f5h,055h,055h,05dh	; b5ac  .._..._.]....UU]
	defb 0ffh,0ffh,0ffh,0fdh,0ffh,0cch,0cch,0adh,0ffh,0aah,0aah,0adh,056h,066h,066h,064h	; b5bc  ............Vffd
	defb 0cch,0adh,05fh,0c6h,0aah,0adh,05fh,0a6h,0ddh,0d6h,0ddh,0d4h,0f5h,055h,055h,05dh	; b5cc  .._..._......UU]
	defb 05fh,0ffh,0ffh,0f6h,05fh,0cch,0cch,0a6h,05fh,0aah,0aah,0a6h,0a6h,066h,066h,064h	; b5dc  _..._..._....ffd
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,084h,084h,0bbh,0bbh,044h,044h,0bbh,0bbh,044h,044h,044h	; b5ec  .........DD..DDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; b5fc  DDDDDDDDDDDDDDDD
	defb 0b3h,0bbh,03bh,0bbh,044h,044h,044h,0bbh,048h,048h,044h,0bbh,044h,044h,044h,0bbh	; b60c  ..;.DDD.HHD.DDD.
	defb 048h,044h,044h,0bbh,044h,044h,044h,0bbh,044h,048h,084h,0bbh,044h,044h,044h,0bbh	; b61c  HDD.DDD.DH..DDD.
	defb 048h,048h,044h,0bbh,044h,044h,044h,0bbh,044h,044h,044h,0bbh,044h,044h,044h,0bbh	; b62c  HHD.DDD.DDD.DDD.
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; b63c  DDDDDDDDDDDDDDDD
	defb 0b3h,03bh,0bbh,0bbh,046h,044h,0bbh,03bh,044h,044h,0b4h,064h,044h,044h,0b4h,044h	; b64c  .;..FD.;DD.dDD.D
	defb 048h,084h,0b4h,084h,044h,044h,0b4h,044h,044h,044h,0b4h,044h,044h,084h,0b4h,048h	; b65c  H...DD.DDD.DD..H
	defb 048h,044h,0b4h,084h,044h,084h,0b4h,044h,044h,044h,0b4h,044h,044h,044h,0b4h,044h	; b66c  HD..D..DDD.DDD.D
	defb 044h,084h,0b4h,084h,044h,044h,0b4h,044h,048h,044h,0b4h,044h,044h,044h,0b4h,044h	; b67c  D...DD.DHD.DDD.D
	defb 048h,048h,0b4h,084h,044h,044h,0b4h,044h,044h,044h,0b4h,044h,044h,044h,0b4h,044h	; b68c  HH..DD.DDD.DDD.D
	defb 044h,044h,0b4h,044h,044h,044h,0b4h,044h,044h,044h,0b4h,044h,044h,044h,044h,044h	; b69c  DD.DDD.DDD.DDDDD
	defb 0bbh,0b3h,06bh,0bbh,0bbh,0b4h,04bh,0bbh,0bbh,0b6h,03bh,0bbh,0bbh,0b4h,04bh,0bbh	; b6ac  ..k...K...;...K.
	defb 0b6h,046h,046h,04bh,0b4h,044h,044h,04bh,044h,044h,044h,044h,048h,084h,084h,084h	; b6bc  .FFK.DDKDDDDH...
	defb 044h,044h,044h,044h,048h,088h,044h,084h,044h,044h,044h,044h,048h,044h,084h,084h	; b6cc  DDDDH.D.DDDDHD..
	defb 044h,044h,044h,044h,048h,048h,084h,084h,044h,044h,044h,044h,048h,084h,088h,084h	; b6dc  DDDDHH..DDDDH...
	defb 044h,044h,044h,044h,048h,044h,088h,044h,044h,044h,044h,044h,048h,044h,084h,084h	; b6ec  DDDDHD.DDDDDHD..
	defb 044h,044h,044h,044h,048h,044h,048h,084h,044h,044h,044h,044h,044h,048h,084h,084h	; b6fc  DDDDHDH.DDDDDH..
	defb 044h,044h,044h,044h,048h,048h,044h,084h,044h,044h,044h,044h,044h,044h,044h,084h	; b70c  DDDDHHD.DDDDDDD.
	defb 044h,044h,044h,044h,048h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; b71c  DDDDHDDDDDDDDDDD
	defb 034h,044h,044h,043h,044h,088h,048h,044h,048h,048h,084h,084h,044h,044h,088h,044h	; b72c  4DDCD.HDHH..DD.D
	defb 048h,048h,044h,044h,044h,084h,048h,084h,044h,044h,084h,044h,044h,088h,044h,044h	; b73c  HHDDD.H.DD.DD.DD
	defb 048h,044h,048h,044h,044h,048h,084h,084h,048h,044h,044h,044h,048h,084h,084h,084h	; b74c  HDHDDH..HDDDH...
	defb 044h,048h,044h,044h,048h,048h,084h,084h,044h,084h,048h,044h,044h,044h,044h,044h	; b75c  DHDDHH..D.HDDDDD
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b76c  ................
	defb 0bbh,03bh,0b3h,0bbh,0bbh,044h,0b4h,04bh,0bbh,044h,0b4h,04bh,0bbh,044h,0b4h,04bh	; b77c  .;...D.K.D.K.D.K
	defb 0bbh,044h,0b4h,04bh,0bbh,044h,0b4h,04bh,0bbh,044h,0b4h,04bh,0bbh,044h,0b4h,04bh	; b78c  .D.K.D.K.D.K.D.K
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; b79c  DDDDDDDDDDDDDDDD
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b7ac  ................
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0b8h,088h,08bh,0bbh	; b7bc  ................
	defb 088h,088h,088h,0bbh,044h,044h,044h,0bbh,044h,044h,044h,0bbh,044h,044h,044h,0bbh	; b7cc  ....DDD.DDD.DDD.
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; b7dc  DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; b7ec  DDDDDDDDDDDDDDDD
	defb 044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h,044h	; b7fc  DDDDDDDDDDDDDDDD
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b80c  ................
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b81c  ................
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b82c  ................
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b83c  ................
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,05bh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b84c  .....[..........
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b85c  ................
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0cbh,0bbh	; b86c  ................
	defb 0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; b87c  ................

; ----------------------------------------------------------------------
; DATOS mapa_B88C: El mapa de la habitacion 7.1: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb88c..0xb920  (148 bytes)
DATA_mapa_B88C:
	defb 0bfh,025h,0bfh,025h,0bfh,025h,0bfh,025h,0bfh,025h,091h,025h,01ah,092h,025h,01ah	; b88c  .%.%.%.%.%.%..%.
	defb 083h,025h,01eh,083h,025h,01eh,025h,01bh,082h,025h,081h,015h,086h,025h,01ah,081h	; b89c  .%..%.%..%...%..
	defb 025h,01eh,025h,017h,025h,01bh,083h,025h,01fh,081h,025h,017h,015h,01fh,01eh,01ch	; b8ac  %.%.%..%..%.....
	defb 020h,01eh,025h,081h,016h,081h,025h,01eh,025h,017h,081h,025h,01bh,025h,015h,01fh	; b8bc   .%...%.%..%.%..
	defb 025h,018h,015h,01ch,01eh,025h,020h,025h,01fh,01eh,015h,018h,082h,01fh,01dh,015h	; b8cc  %....% %........
	defb 01fh,025h,01fh,081h,01eh,015h,01fh,025h,018h,081h,015h,01ch,014h,016h,01fh,015h	; b8dc  .%.....%........
	defb 019h,016h,01dh,01fh,014h,021h,015h,081h,01fh,016h,019h,081h,01fh,081h,024h,016h	; b8ec  .....!........$.
	defb 024h,014h,024h,081h,01fh,016h,01fh,015h,019h,081h,016h,01dh,082h,024h,016h,085h	; b8fc  $.$..........$..
	defb 024h,016h,081h,01fh,089h,024h,01fh,082h,024h,016h,08fh,024h,01fh,0b2h,024h,09fh	; b90c  $....$..$..$..$.
	defb 009h,0bfh,00ah,0ffh	; b91c

; ----------------------------------------------------------------------
; DATOS mapa_B920: El mapa de la habitacion 7.2: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb920..0xb9db  (187 bytes)
DATA_mapa_B920:
	defb 0bfh,025h,0bfh,025h,0bfh,025h,0bfh,025h,0bfh,025h,091h,025h,01ah,087h,025h,0c1h	; b920  .%.%.%.%.%.%..%.
	defb 015h,025h,025h,025h,0ffh,082h,025h,01ah,083h,025h,01eh,083h,025h,01eh,025h,01bh	; b930  .%%%..%..%..%.%.
	defb 082h,025h,081h,015h,082h,025h,01fh,081h,025h,015h,01fh,081h,025h,01eh,025h,017h	; b940  .%...%..%...%.%.
	defb 025h,01bh,083h,025h,01fh,081h,025h,017h,015h,01fh,01eh,01ch,020h,01eh,025h,082h	; b950  %..%..%..... .%.
	defb 016h,081h,025h,01fh,015h,025h,01fh,01eh,025h,015h,01fh,025h,018h,015h,01ch,01eh	; b960  ..%..%..%..%....
	defb 025h,020h,025h,01fh,01eh,015h,018h,082h,01fh,01dh,015h,01fh,025h,01fh,081h,01eh	; b970  % %.........%...
	defb 016h,0c1h,025h,01fh,01eh,0ffh,014h,016h,01fh,015h,019h,016h,01dh,01fh,014h,021h	; b980  ..%............!
	defb 015h,081h,01fh,016h,019h,081h,01fh,081h,024h,016h,024h,014h,024h,081h,01fh,01eh	; b990  ........$.$.$...
	defb 025h,01fh,024h,015h,01fh,01eh,082h,024h,016h,085h,024h,016h,081h,01fh,089h,024h	; b9a0  %.$....$..$....$
	defb 01fh,085h,024h,01fh,08ch,024h,01fh,08ah,024h,083h,009h,001h,002h,003h,001h,097h	; b9b0  ..$..$..$.......
	defb 024h,00ch,081h,00ah,00eh,004h,024h,005h,004h,097h,009h,082h,00ah,00eh,083h,024h	; b9c0  $.....$........$
	defb 09ah,00ah,00eh,083h,024h,09ah,00ah,00eh,083h,024h,0ffh	; b9d0  ....$....$.

; ----------------------------------------------------------------------
; DATOS mapa_B9DB: El mapa de la habitacion 7.3, 7.4, 7.5, 7.6, 7.7, 7.8: RLE
;   de p01:6D00 (80-BF racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb9db..0xba76  (155 bytes)
DATA_mapa_B9DB:
	defb 0bfh,025h,0bfh,025h,0bfh,025h,0bfh,025h,0bfh,025h,086h,025h,015h,086h,025h,01fh	; b9db  .%.%.%.%.%.%..%.
	defb 081h,025h,01ah,092h,025h,01ah,01eh,025h,016h,025h,01eh,082h,025h,01fh,01eh,025h	; b9eb  .%..%..%.%..%..%
	defb 01bh,083h,025h,015h,086h,025h,01ah,01eh,015h,081h,01fh,081h,025h,081h,01eh,015h	; b9fb  ..%..%......%...
	defb 0c1h,01eh,025h,0ffh,025h,01eh,083h,01fh,083h,025h,081h,01eh,085h,025h,01eh,081h	; ba0b  ..%.%....%...%..
	defb 01eh,081h,01fh,081h,025h,081h,01eh,01fh,01eh,016h,083h,01eh,024h,082h,01fh,015h	; ba1b  ....%.......$...
	defb 016h,025h,015h,081h,01eh,085h,025h,01eh,014h,016h,01fh,015h,019h,016h,01eh,024h	; ba2b  .%....%........$
	defb 01fh,081h,024h,082h,01eh,081h,024h,01fh,081h,024h,016h,01eh,014h,024h,081h,01fh	; ba3b  ..$...$..$...$..
	defb 016h,01fh,015h,019h,081h,016h,01dh,082h,024h,016h,085h,024h,016h,081h,01fh,01eh	; ba4b  ........$..$....
	defb 088h,024h,01fh,082h,024h,016h,083h,024h,0c9h,002h,003h,001h,0ffh,002h,003h,0c9h	; ba5b  .$..$..$........
	defb 024h,005h,004h,0ffh,024h,005h,0bfh,024h,09fh,024h,0ffh	; ba6b  $...$..$.$.

; ----------------------------------------------------------------------
; DATOS mapa_BA76: El mapa de la habitacion 7.9: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xba76..0xbb25  (175 bytes)
DATA_mapa_BA76:
	defb 0bfh,025h,0bfh,025h,0bfh,025h,0bfh,025h,0bfh,025h,091h,025h,01ah,092h,025h,01ah	; ba76  .%.%.%.%.%.%..%.
	defb 083h,025h,01eh,083h,025h,01eh,025h,01bh,082h,025h,081h,015h,086h,025h,01ah,085h	; ba86  .%..%.%..%...%..
	defb 025h,01eh,083h,025h,01fh,081h,025h,017h,015h,01fh,01eh,01ch,020h,01eh,025h,081h	; ba96  %..%..%..... .%.
	defb 016h,081h,025h,01eh,025h,017h,081h,025h,01bh,083h,025h,016h,015h,01eh,081h,025h	; baa6  ..%.%..%..%....%
	defb 020h,025h,01fh,01eh,015h,018h,082h,01fh,01dh,015h,01fh,025h,01fh,081h,01eh,015h	; bab6   %.........%....
	defb 01fh,025h,018h,081h,015h,01ch,014h,016h,01fh,015h,01fh,081h,01eh,025h,014h,021h	; bac6  .%...........%.!
	defb 015h,081h,01fh,016h,019h,081h,01fh,081h,024h,016h,024h,014h,024h,081h,01fh,016h	; bad6  ........$.$.$...
	defb 01fh,015h,019h,081h,016h,01dh,082h,024h,016h,081h,01fh,024h,025h,081h,024h,016h	; bae6  .......$...$%.$.
	defb 081h,01fh,089h,024h,01fh,082h,024h,016h,083h,024h,001h,002h,003h,001h,083h,009h	; baf6  ...$..$..$......
	defb 083h,024h,01fh,092h,024h,004h,024h,005h,004h,00ch,081h,00ah,00eh,09bh,024h,00ch	; bb06  .$..$.$.......$.
	defb 082h,00ah,097h,009h,083h,024h,00ch,09ah,00ah,083h,024h,00ch,09ah,00ah,0ffh	; bb16  .....$....$....

; ----------------------------------------------------------------------
; DATOS mapa_BB25: El mapa de la habitacion 7.10: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xbb25..0xbbf5  (208 bytes)
DATA_mapa_BB25:
	defb 0bfh,025h,099h,025h,0c1h,003h,001h,0ffh,09bh,025h,0c1h,007h,006h,0ffh,098h,025h	; bb25  .%.%.....%.....%
	defb 0c1h,003h,001h,0ffh,09bh,025h,0c1h,007h,006h,0ffh,098h,025h,0c1h,003h,001h,0ffh	; bb35  .....%.....%....
	defb 09bh,025h,0c1h,007h,006h,0ffh,098h,025h,0c1h,003h,001h,0ffh,09bh,025h,0c1h,007h	; bb45  .%.....%.....%..
	defb 006h,0ffh,098h,025h,0c1h,003h,001h,0ffh,01ah,092h,025h,01ah,083h,025h,01eh,081h	; bb55  ...%......%..%..
	defb 025h,0c1h,007h,006h,0ffh,01bh,082h,025h,081h,015h,086h,025h,01ah,081h,025h,01eh	; bb65  %......%...%..%.
	defb 025h,017h,025h,01bh,083h,025h,0c1h,003h,001h,0ffh,015h,01fh,01eh,01ch,020h,01eh	; bb75  %.%..%........ .
	defb 025h,081h,016h,081h,025h,01eh,025h,017h,081h,025h,01bh,025h,015h,01fh,025h,018h	; bb85  %...%.%..%.%..%.
	defb 015h,01ch,01eh,025h,020h,025h,0c1h,005h,004h,0ffh,082h,01fh,01dh,015h,01fh,025h	; bb95  ...% %.........%
	defb 01fh,081h,01eh,015h,01fh,025h,018h,081h,015h,01ch,014h,016h,01fh,015h,019h,016h	; bba5  .....%..........
	defb 01dh,01fh,0c1h,003h,001h,0ffh,01fh,016h,019h,081h,01fh,081h,024h,016h,024h,014h	; bbb5  ............$.$.
	defb 024h,081h,01fh,016h,01fh,015h,019h,081h,016h,01dh,082h,024h,016h,083h,024h,0c1h	; bbc5  $..........$..$.
	defb 005h,004h,0ffh,01fh,089h,024h,01fh,082h,024h,016h,088h,024h,0c1h,003h,001h,0ffh	; bbd5  .....$..$..$....
	defb 082h,024h,01fh,097h,024h,0c1h,005h,004h,0ffh,096h,024h,09fh,009h,0bfh,00ah,0ffh	; bbe5  .$..$.....$.....

; ----------------------------------------------------------------------
; DATOS mapa_BBF5: El mapa de la habitacion 7.12, 7.14, 7.16, 7.18: RLE de
;   p01:6D00 (80-BF racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xbbf5..0xbd67  (370 bytes)
DATA_mapa_BBF5:
	defb 096h,026h,027h,084h,026h,027h,082h,026h,028h,086h,026h,027h,084h,026h,081h,028h	; bbf5  .&'.&'.&(.&'.&.(
	defb 081h,026h,027h,08fh,026h,028h,086h,026h,028h,08ch,026h,0c1h,003h,001h,0ffh,026h	; bc05  .&'.&(.&(.&....&
	defb 028h,081h,026h,027h,083h,026h,028h,086h,026h,027h,083h,026h,027h,081h,026h,028h	; bc15  (.&'.&(.&'.&'.&(
	defb 081h,026h,0c1h,007h,006h,0ffh,086h,026h,027h,082h,026h,0c1h,028h,026h,0ffh,088h	; bc25  .&.....&'.&.(&..
	defb 026h,028h,0c1h,003h,001h,0ffh,086h,026h,0c1h,028h,026h,0ffh,090h,026h,0c1h,007h	; bc35  &(.....&.(&..&..
	defb 006h,0ffh,082h,026h,0c1h,028h,026h,0ffh,087h,026h,028h,081h,026h,0c2h,028h,026h	; bc45  ...&.(&..&(.&.(&
	defb 0ffh,028h,0c1h,003h,001h,0ffh,094h,026h,027h,085h,026h,0c1h,007h,006h,0ffh,081h	; bc55  .(.....&'.&.....
	defb 026h,0c2h,028h,026h,0ffh,081h,026h,027h,028h,081h,026h,081h,028h,0c1h,026h,028h	; bc65  &.(&..&'(.&.(.&(
	defb 026h,0ffh,082h,026h,0c1h,003h,001h,0ffh,08eh,026h,027h,0c1h,026h,028h,0ffh,027h	; bc75  &..&.....&'.&(.'
	defb 084h,026h,028h,026h,0c1h,007h,006h,0ffh,028h,081h,026h,027h,026h,028h,083h,026h	; bc85  .&(&....(.&'&(.&
	defb 028h,08dh,026h,0c1h,003h,001h,0ffh,026h,027h,08ah,026h,081h,027h,089h,026h,028h	; bc95  (.&....&'.&.'.&(
	defb 081h,026h,0c1h,007h,006h,0ffh,082h,026h,028h,083h,026h,027h,082h,026h,028h,087h	; bca5  .&.....&(.&'.&(.
	defb 026h,028h,082h,026h,0c1h,003h,001h,0ffh,082h,026h,027h,081h,026h,0c1h,027h,026h	; bcb5  &(.&.....&'.&.'&
	defb 0ffh,082h,026h,028h,081h,026h,0c2h,028h,026h,0ffh,083h,026h,028h,026h,0c1h,007h	; bcc5  ..&(.&.(&..&(&..
	defb 006h,0ffh,085h,026h,028h,085h,026h,0c2h,028h,026h,0ffh,082h,026h,027h,026h,027h	; bcd5  ...&(.&.(&..&'&'
	defb 0c1h,003h,001h,0ffh,092h,026h,027h,081h,026h,028h,084h,026h,0c1h,007h,006h,0ffh	; bce5  .....&'.&(.&....
	defb 026h,027h,081h,026h,028h,027h,026h,028h,08ah,026h,0c1h,028h,026h,0ffh,026h,028h	; bcf5  &'.&('&(.&.(&.&(
	defb 0c1h,003h,001h,0ffh,0c1h,028h,026h,026h,026h,0ffh,082h,026h,0c1h,028h,026h,026h	; bd05  .....(&&&..&.(&&
	defb 0ffh,026h,028h,084h,026h,027h,082h,026h,0c1h,007h,006h,0ffh,085h,026h,028h,082h	; bd15  .&(.&'.&.....&(.
	defb 026h,027h,084h,026h,027h,087h,026h,0c1h,003h,001h,0ffh,083h,026h,028h,082h,026h	; bd25  &'.&'.&.....&(.&
	defb 027h,086h,026h,0c1h,028h,026h,0ffh,081h,026h,027h,026h,082h,028h,026h,0c1h,007h	; bd35  '.&.(&..&'&.(&..
	defb 006h,0ffh,026h,027h,028h,089h,026h,028h,0c1h,026h,027h,0ffh,088h,026h,028h,082h	; bd45  ..&'(.&(.&'..&(.
	defb 026h,027h,026h,028h,081h,026h,027h,084h,026h,028h,089h,026h,0c1h,028h,026h,0ffh	; bd55  &'&(.&'.&(.&.(&.
	defb 026h,0ffh	; bd65

; ----------------------------------------------------------------------
; DATOS mapa_BD67: El mapa de la habitacion 7.11, 7.13, 7.15, 7.17, 7.19: RLE
;   de p01:6D00 (80-BF racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xbd67..0xbed8  (369 bytes)
DATA_mapa_BD67:
	defb 096h,026h,027h,084h,026h,027h,082h,026h,028h,086h,026h,027h,084h,026h,081h,028h	; bd67  .&'.&'.&(.&'.&.(
	defb 081h,026h,027h,08dh,026h,0c1h,003h,001h,0ffh,085h,026h,028h,091h,026h,028h,081h	; bd77  .&'.&.....&(.&(.
	defb 026h,0c1h,007h,006h,0ffh,026h,028h,086h,026h,027h,083h,026h,027h,081h,026h,028h	; bd87  &....&(.&'.&'.&(
	defb 082h,026h,027h,088h,026h,0c1h,003h,001h,0ffh,0c1h,028h,026h,0ffh,088h,026h,028h	; bd97  .&'.&.....(&..&(
	defb 084h,026h,028h,084h,026h,028h,026h,028h,0c1h,007h,006h,0ffh,08eh,026h,027h,084h	; bda7  .&(.&(&(.....&'.
	defb 026h,0c1h,028h,026h,0ffh,085h,026h,0c1h,003h,001h,0ffh,0c3h,026h,028h,0ffh,081h	; bdb7  &.(&..&.....&(..
	defb 026h,027h,090h,026h,0c1h,007h,006h,0ffh,026h,027h,086h,026h,027h,083h,026h,0c2h	; bdc7  &'.&....&'.&'.&.
	defb 028h,026h,0ffh,081h,026h,027h,028h,081h,026h,081h,028h,026h,028h,026h,0c1h,003h	; bdd7  (&..&'(.&.(&(&..
	defb 001h,0ffh,081h,026h,027h,028h,090h,026h,027h,0c1h,026h,028h,0ffh,027h,026h,0c1h	; bde7  ...&'(.&'.&(.'&.
	defb 007h,006h,0ffh,028h,084h,026h,028h,081h,026h,027h,026h,028h,083h,026h,028h,08dh	; bdf7  ...(.&(.&'&(.&(.
	defb 026h,0c1h,003h,001h,0ffh,026h,027h,08ah,026h,081h,027h,089h,026h,028h,081h,026h	; be07  &....&'.&.'.&(.&
	defb 0c1h,007h,006h,0ffh,082h,026h,028h,083h,026h,027h,082h,026h,028h,087h,026h,028h	; be17  .....&(.&'.&(.&(
	defb 085h,026h,027h,081h,026h,0c1h,003h,001h,0ffh,0c1h,027h,026h,0ffh,082h,026h,028h	; be27  .&'.&.....'&..&(
	defb 081h,026h,0c2h,028h,026h,0ffh,083h,026h,028h,081h,026h,027h,083h,026h,0c1h,007h	; be37  .&.(&..&(.&'.&..
	defb 006h,0ffh,028h,085h,026h,0c2h,028h,026h,0ffh,082h,026h,0c1h,027h,026h,0ffh,08ah	; be47  ..(.&.(&..&.'&..
	defb 026h,0c1h,003h,001h,0ffh,086h,026h,027h,081h,026h,028h,085h,026h,027h,082h,026h	; be57  &.....&'.&(.&'.&
	defb 027h,081h,026h,028h,027h,026h,028h,0c1h,007h,006h,0ffh,086h,026h,0c1h,028h,026h	; be67  '.&('&(.....&.(&
	defb 0ffh,026h,028h,083h,026h,0c1h,028h,026h,026h,026h,0ffh,082h,026h,028h,081h,026h	; be77  .&(.&.(&&&..&(.&
	defb 0c1h,003h,001h,0ffh,028h,084h,026h,027h,08ch,026h,028h,082h,026h,027h,082h,026h	; be87  ....(.&'.&(.&'.&
	defb 0c1h,007h,006h,0ffh,08ah,026h,028h,026h,027h,026h,028h,082h,026h,027h,086h,026h	; be97  .....&(&'&(.&'.&
	defb 0c1h,028h,026h,0ffh,0c1h,003h,001h,0ffh,082h,028h,085h,026h,027h,028h,089h,026h	; bea7  .(&......(.&'(.&
	defb 028h,0c1h,026h,027h,0ffh,081h,026h,0c1h,007h,006h,0ffh,082h,026h,028h,082h,026h	; beb7  (.&'..&.....&(.&
	defb 027h,026h,028h,081h,026h,027h,084h,026h,028h,089h,026h,0c1h,028h,026h,0ffh,026h	; bec7  '&(.&'.&(.&.(&.&
	defb 0ffh	; bed7

; ----------------------------------------------------------------------
; DATOS resto_codigo: Resto detras de lo ultimo del banco: una copia vieja del
;   codigo del chicle del banco 0 (p00:5F0B en adelante, con otras
;   direcciones); despues FF. No lo apunta ninguna palabra ni operando del
;   codigo
;   0xbed8..0xc000  (296 bytes)
DATA_resto_codigo:
	defb 0b7h,0c0h,0c3h,0e5h,05dh,032h,05dh,0c0h,03eh,001h,032h,054h,0c0h,03eh,004h,032h	; bed8  ....]2].>.2T.>.2
	defb 09fh,0c0h,0c9h,03ah,050h,0c0h,0e6h,002h,0c0h,03eh,000h,032h,056h,0c0h,0c9h,03ah	; bee8  ...:P....>.2V..:
	defb 000h,0c1h,0fdh,077h,000h,03ah,04eh,0c0h,04fh,0fdh,0beh,003h,028h,00ch,03eh,001h	; bef8  ...w.:N.O...(.>.
	defb 032h,054h,0c0h,03ah,056h,0c0h,03dh,032h,055h,0c0h,079h,0fdh,077h,003h,0feh,005h	; bf08  2T.:V.=2U.y.w...
	defb 030h,00eh,03ah,001h,0c1h,0c6h,010h,0fdh,077h,001h,03eh,000h,032h,04dh,0c0h,0c9h	; bf18  0.:.....w.>.2M..
	defb 03ah,001h,0c1h,0d6h,010h,0fdh,077h,001h,03eh,001h,032h,04dh,0c0h,0c9h,03ah,036h	; bf28  :.....w.>.2M..:6
	defb 0c0h,032h,007h,0c0h,03ah,034h,0c0h,032h,008h,0c0h,0edh,04bh,07dh,0c0h,0edh,043h	; bf38  .2..:4.2...K}..C
	defb 080h,0c1h,03eh,009h,032h,036h,0c0h,03eh,001h,032h,034h,0c0h,0afh,032h,051h,0c0h	; bf48  ..>.26.>.24..2Q.
	defb 032h,013h,0c0h,032h,00eh,0c0h,001h,008h,080h,0edh,043h,000h,0c1h,0cdh,0cdh,048h	; bf58  2..2......C....H
	defb 03ah,007h,0c0h,032h,036h,0c0h,03ah,008h,0c0h,032h,034h,0c0h,03eh,01eh,032h,0a5h	; bf68  :..26.:..24.>.2.
	defb 0c0h,001h,008h,007h,0edh,043h,0a7h,0c0h,0cdh,04fh,06eh,0cdh,0beh,042h,03ah,04fh	; bf78  .....C...On..B:O
	defb 0c0h,032h,04dh,0c0h,0cdh,0adh,043h,0cdh,061h,047h,0cdh,06bh,060h,038h,01fh,0cdh	; bf88  .2M...C.aG.k`8..
	defb 0d3h,05fh,030h,0e4h,03eh,003h,0cdh,079h,040h,03eh,019h,0cdh,006h,0a0h,03ah,07fh	; bf98  ._0.>..y@>....:.
	defb 0c0h,03dh,032h,07fh,0c0h,0cdh,018h,071h,03ah,07fh,0c0h,0b7h,020h,0cah,0fdh,021h	; bfa8  .=2....q:... ..!
	defb 000h,0c1h,0cdh,07eh,044h,0edh,04bh,080h,0c1h,0edh,043h,000h,0c1h,0afh,032h,038h	; bfb8  ...~D.K...C...28
	defb 0c0h,032h,039h,0c0h,032h,04dh,0c0h,0cdh,069h,06dh,0c9h,0edh,04bh,0a7h,0c0h,079h	; bfc8  .29.2M..im..K..y
	defb 0b0h,0c8h,0fdh,021h,020h,0c1h,03eh,002h,032h,039h,0c0h,03eh,014h,032h,038h,0c0h	; bfd8  ...! .>.29.>.28.
	defb 03eh,009h,032h,005h,0c0h,0fdh,07eh,000h,0feh,0e0h,028h,017h,0cdh,04eh,060h,0c0h	; bfe8  >.2...~...(..N`.
	defb 001h,004h,000h,0fdh,009h,03ah,039h,0c0h	; bff8  .....:9.
