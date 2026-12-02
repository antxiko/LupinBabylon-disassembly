; ==========================================================================
; LUPIN III 2 - BABYLON NO OUGON DENSETSU - Toho (1988) - MSX2 - MegaROM de 128 KB (ASCII8) - banco 04 (en 0xa000)
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x0a000


; ----------------------------------------------------------------------
; DATOS directorio: Las palabras del banco: juego de losetas y habitaciones de
;   las fases 2 (p00:4330, p00:434B)
;   0xa000..0xa030  (48 bytes)
DATA_directorio:
	defb 030h,0a0h,0b0h,0abh,03dh,0ach,0f1h,0ach,087h,0adh,0a9h,0aeh,057h,0afh,02fh,0b0h	; a000  0...=.......W./.
	defb 029h,0b1h,03bh,0b2h,078h,0b3h,012h,0b4h,081h,0b4h,06dh,0b5h,07bh,0b6h,048h,0b7h	; a010  ).;.x.....m.{.H.
	defb 08ah,0b8h,094h,0b9h,07eh,0bah,084h,0bbh,010h,0bch,034h,0bdh,0eah,0bdh,0c1h,0beh	; a020  ....~.....4.....

; ----------------------------------------------------------------------
; DATOS losetas_fase2: El juego de losetas de la fase 2: 92 losetas de 8x8 (32
;   bytes, p00:47F1); las habitaciones usan hasta la 5Bh
;   0xa030..0xabb0  (2944 bytes)
DATA_losetas_fase2:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a030  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; a040  ................
	defb 0eeh,0eeh,0eeh,0eeh,0edh,0edh,0edh,0edh,0ddh,0ddh,0ddh,0ddh,0cch,0cch,0cch,0cch	; a050  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,0cch,0cch,0cch,0cdh,0cdh,0cdh,0cdh	; a060  ................
	defb 0eeh,0eeh,0eeh,0eeh,0edh,0edh,0edh,0edh,0edh,0ddh,0ddh,0ddh,0ech,0cch,0cch,0cch	; a070  ................
	defb 0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ech,0cch,0cch,0cch,0edh,0cdh,0cdh,0cdh	; a080  ................
	defb 0eeh,0eeh,0eeh,0eeh,0edh,0edh,0edh,0eeh,0ddh,0ddh,0ddh,0deh,0cch,0cch,0cch,0ceh	; a090  ................
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0cch,0cch,0cch,0ceh,0cdh,0cdh,0cdh,0ceh	; a0a0  ................
	defb 0eeh,0eeh,0eeh,0eeh,0edh,0edh,0edh,0edh,0edh,0ddh,0deh,0eeh,0ech,0ceh,0edh,0ddh	; a0b0  ................
	defb 0efh,0edh,0dch,0ffh,0efh,0edh,0cfh,0ffh,0eeh,0dch,0ffh,0fch,0eeh,0deh,0ffh,0cch	; a0c0  ................
	defb 0eeh,0eeh,0eeh,0eeh,0edh,0edh,0edh,0eeh,0eeh,0edh,02ch,0ceh,0ddh,0deh,0efh,0ceh	; a0d0  ..........,.....
	defb 0fdh,0ddh,0deh,02eh,0ffh,0ddh,0deh,0feh,0ddh,0fdh,0ddh,0eeh,0ddh,0ddh,0ddh,0eeh	; a0e0  ................
	defb 0eeh,0eeh,0eeh,0eeh,0edh,0edh,0edh,0edh,0edh,0ddh,0ddh,0deh,0ech,0cch,0cch,0cch	; a0f0  ................
	defb 0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ech,0cch,0cch,0cfh,0edh,0cdh,0cdh,0cdh	; a100  ................
	defb 0aah,0aah,0aah,0aah,0eeh,0aah,0aah,0aah,0ddh,0eeh,0aah,0aah,0eeh,0deh,0eah,0aah	; a110  ................
	defb 0cch,0edh,0eeh,0aah,0fch,0ceh,0deh,0aah,0ffh,0ceh,0deh,0eah,0cfh,0fdh,0edh,0eah	; a120  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0eeh,0aah,0aah,0eeh,0ddh,0aah,0aeh,0edh,0eeh	; a130  ................
	defb 0aah,0eeh,0deh,0cch,0aah,0edh,0ech,0cfh,0aeh,0edh,0ech,0ffh,0aeh,0deh,0dfh,0fch	; a140  ................
	defb 0eeh,0eeh,0eeh,0eeh,0deh,0deh,0deh,0deh,0edh,0ddh,0ddh,0deh,0cch,0cch,0cch,0ceh	; a150  ................
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0fch,0cch,0cch,0ceh,0dch,0dch,0dch,0deh	; a160  ................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0ffh,0cch,0edh,0dch,0ffh,0cdh,0edh,0dfh,0ffh,0cch	; a170  ................
	defb 0efh,0ffh,0ffh,0cdh,0efh,0ffh,0fch,0cch,0ech,0cch,0cch,0cdh,0ech,0dch,0dch,0dch	; a180  ................
	defb 0eeh,0eeh,0eeh,0eeh,0dch,0ddh,0deh,0eeh,0cch,0ddh,0edh,0eeh,0dch,0ddh,0deh,0eeh	; a190  ................
	defb 0cch,0ddh,0edh,0eeh,0dch,0ddh,0deh,0eeh,0cdh,0ddh,0edh,0eeh,0ddh,0ddh,0deh,0eeh	; a1a0  ................
	defb 0eeh,0eeh,0eeh,0eeh,0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch,0edh,0dch,0ffh,0cdh	; a1b0  ................
	defb 0eeh,0dch,0ffh,0cch,0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch,0edh,0ech,0ffh,0fdh	; a1c0  ................
	defb 0eeh,0eeh,0eeh,0eeh,0cdh,0ddh,0ddh,0eeh,0ddh,0ddh,0cfh,0deh,0cdh,0ddh,0cfh,0feh	; a1d0  ................
	defb 0ddh,0ddh,0dch,0feh,0cdh,0ddh,0cdh,0ceh,0ddh,0ddh,0dch,0deh,0cch,0ddh,0ddh,0ceh	; a1e0  ................
	defb 0eeh,0eeh,0eeh,0eeh,0edh,0edh,0edh,0edh,0edh,0ddh,0ddh,0ddh,0ech,0cch,0cch,0cch	; a1f0  ................
	defb 0efh,0ffh,0ffh,0ffh,0efh,0ffh,0ffh,0ffh,0ech,0cch,0cch,0cch,0edh,0cdh,0cdh,0cdh	; a200  ................
	defb 0eeh,0eeh,0eeh,0eeh,0edh,0edh,0edh,0eeh,0ddh,0ddh,0ddh,0deh,0cch,0cch,0cch,0ceh	; a210  ................
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0cch,0cch,0cch,0ceh,0cdh,0cdh,0cdh,0ceh	; a220  ................
	defb 099h,099h,099h,099h,099h,066h,069h,036h,096h,091h,093h,096h,096h,019h,031h,096h	; a230  .....fi6......1.
	defb 096h,093h,091h,096h,099h,031h,019h,096h,093h,099h,099h,036h,096h,066h,066h,066h	; a240  .....1.....6.fff
	defb 0dch,0dch,0dch,0dch,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh	; a250  ................
	defb 0edh,0edh,0edh,0edh,0deh,0deh,0deh,0deh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; a260  ................
	defb 0ech,0dch,0dch,0dch,0edh,0ddh,0ddh,0ddh,0edh,0ddh,0ddh,0ddh,0edh,0ddh,0ddh,0ddh	; a270  ................
	defb 0edh,0edh,0edh,0edh,0eeh,0deh,0deh,0deh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; a280  ................
	defb 0dch,0dch,0dch,0deh,0ddh,0ddh,0ddh,0deh,0ddh,0ddh,0ddh,0deh,0ddh,0ddh,0ddh,0deh	; a290  ................
	defb 0edh,0edh,0edh,0eeh,0deh,0deh,0deh,0deh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; a2a0  ................
	defb 0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch,0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch	; a2b0  ................
	defb 0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch,0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch	; a2c0  ................
	defb 0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh,0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh	; a2d0  ................
	defb 0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh,0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh	; a2e0  ................
	defb 0ech,0dch,0dch,0dch,0edh,0ddh,0ddh,0dch,0edh,0ddh,0ddh,0ddh,0edh,0ddh,0ddh,0ddh	; a2f0  ................
	defb 0edh,0cch,0dch,0ddh,0edh,0ffh,0cdh,0cdh,0eeh,0dfh,0fch,0dch,0eeh,0eeh,0eeh,0eeh	; a300  ................
	defb 0dch,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh,0ddh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh	; a310  ................
	defb 0ddh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh,0ddh,0ddh,0deh,0eeh,0eeh,0eeh,0eeh,0eeh	; a320  ................
	defb 0eeh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cdh,0edh,0dch,0ffh,0cch,0eeh,0dch,0ffh,0cdh	; a330  ................
	defb 0edh,0dch,0ffh,0cch,0eeh,0dch,0ffh,0cdh,0edh,0dch,0ffh,0cch,0eeh,0eeh,0eeh,0eeh	; a340  ................
	defb 0cdh,0cdh,0cdh,0ceh,0cdh,0ddh,0ddh,0deh,0ddh,0ddh,0ddh,0deh,0ddh,0ddh,0ddh,0deh	; a350  ................
	defb 0ddh,0ddh,0deh,0deh,0ddh,0ddh,0edh,0eeh,0ddh,0ddh,0deh,0eeh,0eeh,0eeh,0eeh,0eeh	; a360  ................
	defb 0edh,0cdh,0cdh,0cdh,0edh,0ddh,0ddh,0ddh,0edh,0ddh,0ddh,0ddh,0edh,0ddh,0ddh,0ddh	; a370  ................
	defb 0ech,0ddh,0ddh,0ddh,0edh,0edh,0edh,0edh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; a380  ................
	defb 0ddh,0deh,0deh,0eah,0ddh,0edh,0eeh,0eah,0deh,0edh,0eeh,0aah,0edh,0deh,0eeh,0aah	; a390  ................
	defb 0deh,0eeh,0eah,0aah,0eeh,0eeh,0aah,0aah,0eeh,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; a3a0  ................
	defb 0aeh,0deh,0cfh,0fch,0aeh,0deh,0cch,0ffh,0aah,0edh,0ech,0cfh,0aah,0eeh,0deh,0edh	; a3b0  ................
	defb 0aah,0aeh,0edh,0deh,0aah,0aah,0eeh,0edh,0aah,0aah,0aah,0eeh,0aah,0aah,0aah,0aah	; a3c0  ................
	defb 0ddh,0ddh,0ddh,0deh,0cdh,0ddh,0ddh,0deh,0ddh,0ddh,0ddh,0deh,0ddh,0ddh,0ddh,0deh	; a3d0  ................
	defb 0deh,0deh,0deh,0deh,0edh,0edh,0edh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; a3e0  ................
	defb 0ech,0dch,0dch,0dch,0edh,0ddh,0ddh,0ddh,0edh,0ddh,0ddh,0ddh,0edh,0ddh,0ddh,0ddh	; a3f0  ................
	defb 0edh,0edh,0edh,0edh,0eeh,0deh,0deh,0deh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; a400  ................
	defb 0dch,0dch,0dch,0deh,0ddh,0ddh,0ddh,0deh,0ddh,0ddh,0ddh,0deh,0ddh,0ddh,0ddh,0deh	; a410  ................
	defb 0edh,0edh,0edh,0eeh,0deh,0deh,0deh,0deh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; a420  ................
	defb 0ddh,0deh,0eeh,0eeh,0ddh,0edh,0edh,0edh,0deh,0ddh,0ddh,0ddh,0ddh,0cch,0cch,0cch	; a430  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0cch,0cch,0cch,0cch,0cdh,0cdh,0cdh,0cdh	; a440  ................
	defb 0eeh,0eeh,0eeh,0eeh,0edh,0edh,0edh,0eeh,0ddh,0ddh,0ddh,0deh,0cch,0cch,0cch,0ceh	; a450  ................
	defb 0ffh,0ffh,0ffh,0feh,0ffh,0ffh,0ffh,0feh,0cch,0cch,0cch,0ceh,0cdh,0cdh,0cdh,0ceh	; a460  ................
	defb 0eeh,0eeh,0eeh,0eeh,0eeh,0dch,0ffh,0cch,0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch	; a470  ................
	defb 0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch,0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch	; a480  ................
	defb 0eeh,0eeh,0eeh,0eeh,0ddh,0ddh,0edh,0eeh,0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh	; a490  ................
	defb 0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh,0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh	; a4a0  ................
	defb 0ech,0dch,0ffh,0dch,0edh,0dch,0ffh,0cch,0edh,0dch,0ffh,0cdh,0edh,0dch,0ffh,0cch	; a4b0  ................
	defb 0edh,0ech,0ffh,0cdh,0eeh,0dch,0ffh,0cch,0eeh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch	; a4c0  ................
	defb 0dch,0dch,0dch,0d4h,0ddh,0ddh,0ddh,0d4h,0cdh,0ddh,0ddh,0d4h,0ddh,0ddh,0ddh,0d4h	; a4d0  ................
	defb 0cdh,0ddh,0edh,0e4h,0ddh,0ddh,0deh,0d4h,0cdh,0ddh,0eeh,0e4h,0ddh,0ddh,0eeh,0e4h	; a4e0  ................
	defb 0aah,0aah,0aah,0aah,0eeh,0aah,0aah,0aah,0ddh,0eeh,0aah,0aah,0eeh,0deh,0eah,0aah	; a4f0  ................
	defb 0cch,0edh,0eeh,0aah,0fch,0ceh,0deh,0aah,0ffh,0ceh,0deh,0eah,0cfh,0fdh,0edh,0eah	; a500  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0eeh,0aah,0aah,0eeh,0ddh,0aah,0aeh,0edh,0eeh	; a510  ................
	defb 0aah,0eeh,0deh,0cch,0aah,0edh,0ech,0cfh,0aeh,0edh,0ech,0ffh,0aeh,0deh,0dfh,0fch	; a520  ................
	defb 0bdh,0b6h,0d6h,03bh,0bbh,0bbh,0bbh,0cdh,0bbh,0eeh,06dh,0deh,0bdh,0beh,0bbh,0e4h	; a530  ...;......m.....
	defb 0bbh,0bbh,06eh,0eeh,0ebh,0ebh,0ddh,0eeh,0beh,0bbh,0beh,0e4h,0dbh,0bdh,03eh,044h	; a540  ..n...........>D
	defb 0ddh,0bbh,03bh,0b6h,046h,0ebh,0bbh,0beh,04eh,0e3h,0bbh,0e3h,044h,0e6h,0b6h,0bbh	; a550  ..;.F...N...D...
	defb 044h,04dh,0bbh,0ebh,044h,04eh,0ebh,0bbh,044h,044h,0eeh,0bbh,044h,044h,0eeh,0bdh	; a560  DM..DN..DD..DD..
	defb 0ffh,0f9h,0ffh,0ffh,094h,096h,0c2h,0c2h,093h,03eh,0cch,0cch,094h,03eh,0cch,0cch	; a570  .........>...>..
	defb 093h,03eh,0adh,0adh,034h,06eh,0dch,0dch,036h,06eh,0ddh,0ddh,034h,06eh,0ddh,0ddh	; a580  .>..4n..6n..4n..
	defb 0afh,0fah,0aah,0aah,0fch,0cfh,0aah,0aah,0cch,0cch,0aah,0aah,0cch,0cch,0fah,0fah	; a590  ................
	defb 0cah,0ach,0efh,0afh,0adh,0dah,0eah,0dah,0ddh,0ddh,0eeh,0deh,0ddh,0ddh,0eeh,0deh	; a5a0  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0fah,0fah,0aah,0aah	; a5b0  ................
	defb 0afh,0afh,0aah,0aah,0dah,0dah,0fah,0aah,0deh,0deh,0aah,0aah,0deh,0deh,0efh,0ffh	; a5c0  ................
	defb 0ddh,0ddh,044h,0d4h,0ddh,0ddh,044h,044h,0ddh,0ddh,044h,044h,0adh,0dah,04eh,04eh	; a5d0  ..D...DD..DD..NN
	defb 0eah,0aeh,0eah,0dah,0eeh,0eeh,0aah,0aah,0eeh,0eeh,0aah,0aah,0aeh,0eah,0aah,0aah	; a5e0  ................
	defb 0aah,0aah,0aah,0ffh,0aah,0aah,0ffh,0ddh,0aah,0afh,0ddh,044h,0aah,0fdh,044h,044h	; a5f0  ...........D..DD
	defb 0afh,0d4h,044h,044h,0afh,0d4h,044h,044h,0adh,044h,044h,044h,0fdh,044h,044h,044h	; a600  ..DD..DD.DDD.DDD
	defb 0ffh,0aah,0aah,0aah,0ddh,0cch,0aah,0aah,044h,0ddh,0cah,0aah,044h,044h,0dch,0aah	; a610  ........D...DD..
	defb 044h,044h,04dh,0cah,044h,044h,04dh,0cah,044h,044h,044h,0cch,044h,044h,044h,0cch	; a620  DDM.DDM.DDD.DDD.
	defb 0dch,0dch,0dch,0dch,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh,0ddh	; a630  ................
	defb 0edh,0edh,0edh,0edh,0deh,0deh,0deh,0deh,0ddh,0eeh,0eeh,0eeh,0ddh,0ddh,0eeh,0eeh	; a640  ................
	defb 0dch,0dch,0dch,0deh,0ddh,0ddh,0ddh,0deh,0ddh,0ddh,0ddh,0deh,0ddh,0ddh,0ddh,0deh	; a650  ................
	defb 0edh,0edh,0edh,0eeh,0eeh,0deh,0deh,0deh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh,0eeh	; a660  ................
	defb 0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch,0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch	; a670  ................
	defb 0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch,0edh,0dch,0ffh,0cdh,0eeh,0eeh,0eeh,0eeh	; a680  ................
	defb 0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh,0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh	; a690  ................
	defb 0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh,0cdh,0ddh,0deh,0eeh,0eeh,0eeh,0eeh,0eeh	; a6a0  ................
	defb 0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch,0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch	; a6b0  ................
	defb 0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch,0edh,0dch,0ffh,0cdh,0eeh,0dch,0ffh,0cch	; a6c0  ................
	defb 0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh,0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh	; a6d0  ................
	defb 0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh,0cdh,0ddh,0deh,0eeh,0ddh,0ddh,0edh,0eeh	; a6e0  ................
	defb 0ddh,0deh,0deh,0eah,0ddh,0edh,0eeh,0eah,0deh,0edh,0eeh,0aah,0edh,0deh,0eeh,0aah	; a6f0  ................
	defb 0deh,0eeh,0eah,0aah,0eeh,0eeh,0aah,0aah,0eeh,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; a700  ................
	defb 0aeh,0deh,0cfh,0fch,0aeh,0deh,0cch,0ffh,0aah,0edh,0ech,0cfh,0aah,0eeh,0deh,0edh	; a710  ................
	defb 0aah,0aeh,0edh,0deh,0aah,0aah,0eeh,0edh,0aah,0aah,0aah,0eeh,0aah,0aah,0aah,0aah	; a720  ................
	defb 0bbh,06dh,0e4h,044h,0ebh,0eeh,0e4h,044h,0b3h,0beh,044h,044h,0bbh,0beh,044h,044h	; a730  .m.D...D..DD..DD
	defb 0bbh,0beh,044h,044h,0beh,0e4h,044h,044h,0beh,044h,044h,044h,0e4h,044h,044h,044h	; a740  ..DD..DD.DDD.DDD
	defb 044h,044h,04eh,0ebh,044h,044h,044h,0eeh,044h,044h,044h,0ebh,044h,044h,044h,0e3h	; a750  DDN.DDD.DDD.DDD.
	defb 044h,044h,04eh,0edh,044h,044h,04eh,0b3h,044h,044h,04eh,0bbh,044h,044h,0eeh,03bh	; a760  DDN.DDN.DDN.DD.;
	defb 036h,06eh,0deh,0deh,034h,064h,0edh,0edh,036h,064h,0eeh,0eeh,034h,064h,0eeh,0eeh	; a770  6n..4d..6d..4d..
	defb 036h,064h,0edh,0edh,034h,06eh,0ddh,0ddh,036h,06eh,0dbh,0dbh,034h,06eh,0cch,0cch	; a780  6d..4n..6n..4n..
	defb 0afh,0ffh,0ffh,0ffh,0fch,0cch,0fdh,0ddh,0ach,0cch,0cch,0ddh,0aah,0aah,0eeh,0e4h	; a790  ................
	defb 0aah,0afh,0ddh,0edh,0aah,0fdh,0cdh,0deh,0aah,0afh,0ddh,0edh,0aah,0fdh,0cdh,0deh	; a7a0  ................
	defb 0ffh,0cch,0cch,0cah,0ddh,0deh,0eeh,0ddh,0ddh,0eeh,0eeh,0dah,044h,04eh,0aah,0aah	; a7b0  ............DN..
	defb 0e4h,0eeh,0dah,0aah,0eeh,04eh,0edh,0aah,0e4h,0eeh,0dah,0aah,04eh,04eh,0edh,0aah	; a7c0  .....N......NN..
	defb 0d4h,0d4h,04dh,0ddh,044h,044h,0eah,0aah,044h,044h,0dah,0aah,04eh,04eh,0aah,0aah	; a7d0  ..M.DD..DD..NN..
	defb 0dah,0dah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; a7e0  ................
	defb 02dh,044h,044h,044h,0fdh,044h,044h,044h,02ch,0d4h,044h,044h,0fch,0d4h,044h,044h	; a7f0  -DDD.DDD,.DD..DD
	defb 02ch,0ddh,044h,044h,0fch,0cdh,0ddh,044h,02ch,0dch,0edh,0cch,0fch,0cdh,0ceh,0eeh	; a800  ,.DD...D,.......
	defb 044h,044h,044h,0cch,044h,044h,044h,0cch,044h,044h,04ch,0bch,044h,044h,04ch,0ech	; a810  DDD.DDD.DDL.DDL.
	defb 044h,044h,0ceh,0bch,044h,0cch,0eeh,0dch,0cch,0eeh,0eeh,0bch,0eeh,0eeh,0edh,0dch	; a820  DD..D...........
	defb 0aah,0bbh,0b8h,0bbh,0abh,08bh,0bbh,0b8h,0abh,043h,03bh,0bbh,0a4h,064h,044h,04bh	; a830  .........C;..dDK
	defb 0abh,0b6h,046h,04bh,0abh,0bbh,0bbh,064h,046h,0bbh,0bbh,036h,0aah,0bbh,0bbh,0b6h	; a840  ..FK...dF..6....
	defb 0bbh,0bbh,0b3h,0bbh,0bbh,08bh,0b8h,0bbh,0bbh,0bbh,0bbh,0bbh,0b8h,0bbh,0bbh,044h	; a850  ...............D
	defb 0bbh,0b8h,0b4h,03bh,0bbh,0bbh,044h,0bbh,04bh,0b4h,034h,0b4h,044h,048h,044h,0b4h	; a860  ...;..D.K.4.DHD.
	defb 0bbh,04bh,0bbh,0b3h,03bh,0bbh,03bh,0bbh,04bh,0b3h,0bbh,043h,044h,0bbh,044h,0bbh	; a870  .K..;.;.K..CD.D.
	defb 043h,044h,04bh,0b4h,04bh,034h,04bh,03bh,0bbh,044h,04bh,03bh,034h,04bh,0b3h,03bh	; a880  CDK.K4K;.DK;4K.;
	defb 0b3h,03bh,03bh,03bh,03bh,0b3h,0bbh,0b3h,0bbh,0bbh,0bbh,0bbh,0bbh,044h,044h,044h	; a890  .;;;;........DDD
	defb 0b4h,044h,0bbh,0b6h,034h,04bh,0bbh,06ah,044h,08bh,0bbh,06ah,044h,08bh,06bh,063h	; a8a0  .D..4K.jD..jD.kc
	defb 0a3h,0bbh,0bbh,0bbh,0a3h,0b6h,04bh,0b3h,0aah,0bbh,08bh,0bbh,0aah,0bbh,04bh,0bbh	; a8b0  ......K.......K.
	defb 0aah,0bbh,0bbh,0bbh,0aah,0bbh,0bbh,0b3h,0aah,033h,0b4h,04bh,0aah,033h,0b4h,043h	; a8c0  .........3.K.3.C
	defb 036h,068h,043h,0b6h,0bbh,06bh,0bbh,0b6h,0bbh,06bh,044h,03bh,0bbh,06bh,0b4h,046h	; a8d0  6hC..k...kD;.k.F
	defb 0bbh,068h,0bbh,0bbh,0b3h,064h,0b4h,0bbh,0bbh,088h,0b6h,063h,0bbh,084h,04bh,06bh	; a8e0  .h...d.....c..Kk
	defb 0b4h,04bh,0b3h,03bh,0b3h,04bh,0b3h,0b3h,0bbh,044h,03bh,0b3h,0bbh,04bh,03bh,0bbh	; a8f0  .K.;.K...D;..K;.
	defb 0b4h,044h,03bh,0bbh,0b4h,043h,0bbh,0bbh,0bbh,046h,0bbh,0bbh,0bbh,04bh,0bbh,03bh	; a900  .D;..C...F...K.;
	defb 034h,06bh,0bbh,06ah,034h,066h,0bbh,0bah,084h,0bbh,0b3h,0b3h,064h,0b6h,063h,0bah	; a910  4k.j4f......d.c.
	defb 036h,0bbh,06bh,03ah,064h,04bh,03bh,06ah,064h,04bh,0bbh,06ah,034h,06bh,0bbh,06ah	; a920  6.k:dK;jdK.j4k.j
	defb 044h,0b3h,06bh,04bh,043h,0b6h,04bh,06bh,0bbh,0b6h,0b4h,063h,0bbh,0b6h,0b4h,06bh	; a930  D.kKC.Kk...c...k
	defb 03bh,066h,0b4h,06bh,0bbh,06bh,0b4h,06bh,0bbh,06bh,046h,03bh,03bh,06bh,046h,03bh	; a940  ;f.k.k.k.kF;;kF;
	defb 0bbh,044h,033h,0bbh,0bbh,04bh,0bbh,0b3h,0b4h,0bbh,0bbh,0b3h,0b4h,06bh,0bbh,0b5h	; a950  .D3..K.......k..
	defb 0b4h,063h,0bbh,0b5h,0b4h,046h,0bbh,0bbh,0bbh,064h,06bh,0b3h,0bbh,064h,06bh,0bbh	; a960  .c...F...dk..dk.
	defb 0b4h,06bh,0bbh,06ah,0b6h,06bh,0bbh,06ah,0bbh,066h,0bbh,0b6h,036h,046h,0bbh,06ah	; a970  .k.j.k.j.f..6F.j
	defb 036h,0bbh,0bbh,066h,036h,0bbh,0bbh,06ah,0b6h,0b4h,0bbh,06ah,036h,044h,0b3h,063h	; a980  6..f6..j...j6D.c
	defb 0b4h,06bh,0bbh,06ah,0b6h,06bh,0bbh,06ah,0bbh,066h,0bbh,0b6h,036h,046h,0bbh,06ah	; a990  .k.j.k.j.f..6F.j
	defb 036h,0bbh,0bbh,066h,036h,0bbh,0bbh,06ah,0b6h,0b4h,0bbh,06ah,036h,044h,0b3h,063h	; a9a0  6..f6..j...j6D.c
	defb 066h,0b5h,0b3h,0e4h,0a6h,035h,03bh,0e4h,0a6h,053h,0b3h,0b4h,0a6h,055h,0b3h,0b4h	; a9b0  f....5;..S...U..
	defb 0a6h,03bh,0b3h,0beh,0a6h,035h,0b3h,0b4h,0aah,063h,03eh,043h,0aah,0a6h,05eh,045h	; a9c0  .;...5...c>C..^E
	defb 03bh,034h,044h,043h,0bbh,0b3h,044h,03bh,0bbh,034h,043h,0bbh,0bbh,033h,043h,0bbh	; a9d0  ;4DC..D;.4C..3C.
	defb 03bh,0bbh,0b4h,0bbh,066h,06bh,0bbh,0bbh,06ah,0a6h,0bbh,0bbh,0aah,0aah,068h,043h	; a9e0  ;...fk..j.....hC
	defb 03bh,034h,044h,043h,0bbh,0b3h,044h,03bh,0bbh,034h,043h,0bbh,0bbh,033h,043h,0bbh	; a9f0  ;4DC..D;.4C..3C.
	defb 03bh,0bbh,0b4h,0bbh,066h,06bh,0bbh,0bbh,06ah,0a6h,0bbh,0bbh,0aah,0aah,068h,043h	; aa00  ;...fk..j.....hC
	defb 0d6h,044h,0bbh,04ah,0d6h,043h,0bbh,03ah,064h,06bh,0bbh,03ah,0b6h,0bbh,06bh,03ah	; aa10  .D.J.C.:dk.:..k:
	defb 0b4h,0bbh,0bbh,03ah,0eah,0bbh,0b6h,03ah,0aah,0a6h,0d6h,03ah,0aah,0aah,0d6h,034h	; aa20  ...:...:...:...4
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; aa30  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; aa40  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0afh,0aah,0aah,0aah,0afh	; aa50  ................
	defb 0aah,0ffh,0ffh,0afh,0afh,0ffh,0ffh,0ffh,0afh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0f2h	; aa60  ................
	defb 0aah,0aah,0aah,0aah,0ffh,0aah,0ffh,0fah,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; aa70  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,02fh,0ffh,0ffh,0ffh,02fh,0ffh,0ffh,0f2h	; aa80  ......../.../...
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0fah,02fh,0fah,0aah	; aa90  ............./..
	defb 0ffh,02fh,02fh,0aah,0ffh,0ffh,0f2h,02fh,0ffh,0ffh,0ffh,022h,0f2h,0ffh,0ffh,0ffh	; aaa0  .//..../..."....
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; aab0  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0fah,0aah,0aah,0aah,0f2h,02ah,0aah,0aah	; aac0  .............*..
	defb 02fh,0ffh,0ffh,022h,0c2h,0ffh,022h,02ch,0cch,0cch,0cch,0cch,0ach,0cch,0cch,0cch	; aad0  /.."..",........
	defb 0aah,0cch,0cch,0cch,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; aae0  ................
	defb 022h,0ffh,0ffh,02fh,0cch,02fh,022h,022h,0cch,0c2h,022h,0cch,0cch,0cch,0cch,0cch	; aaf0  ".././""..".....
	defb 0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0aah,0aah,0aah,0cch,0aah,0aah,0aah,0aah	; ab00  ................
	defb 022h,0ffh,0ffh,0f2h,02ch,0cfh,022h,02ch,0cch,0cch,0cch,0cch,0cch,0cch,0cch,0cch	; ab10  "...,.",........
	defb 0cch,0cch,0cch,0aah,0cch,0cah,0aah,0aah,0cch,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; ab20  ................
	defb 0ffh,0ffh,0f2h,0aah,0cch,0cch,022h,022h,0cch,0cch,0cch,0cch,0cch,0aah,0aah,0aah	; ab30  ......""........
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; ab40  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; ab50  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0bbh,0b3h,0aah,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh,0bbh	; ab60  ................
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; ab70  ................
	defb 0aah,0aah,0aah,0b3h,0aah,0aah,0abh,0bbh,033h,03bh,0bbh,0bbh,0bbh,033h,033h,0bbh	; ab80  ........3;...33.
	defb 0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah,0aah	; ab90  ................
	defb 0aah,0aah,0aah,0aah,033h,0aah,0aah,0aah,0bbh,033h,0aah,0aah,0bbh,0bbh,033h,03ah	; aba0  ....3....3....3:

; ----------------------------------------------------------------------
; DATOS mapa_ABB0: El mapa de la habitacion 2.1: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xabb0..0xac3d  (141 bytes)
DATA_mapa_ABB0:
	defb 0bfh,050h,0b4h,050h,051h,052h,053h,054h,08ch,050h,051h,052h,053h,054h,08ah,050h	; abb0  .P.PQRST.PQRST.P
	defb 055h,056h,057h,058h,08ch,050h,055h,056h,057h,058h,09fh,050h,051h,052h,053h,054h	; abc0  UVWX.PUVWX.PQRST
	defb 09bh,050h,055h,056h,057h,058h,0bfh,050h,08ch,050h,059h,05ah,05bh,059h,05bh,099h	; abd0  .PUVWX.P.PYZ[Y[.
	defb 050h,040h,0c1h,041h,042h,0ffh,041h,099h,050h,044h,0c1h,045h,046h,0ffh,045h,099h	; abe0  P@.AB.A.PD.EF.E.
	defb 050h,048h,0c1h,049h,04ah,0ffh,049h,099h,050h,04ch,04dh,04eh,04fh,045h,046h,09dh	; abf0  PH.IJ.I.PLMNOEF.
	defb 050h,044h,04ah,09dh,050h,045h,046h,09dh,050h,044h,049h,050h,059h,05ah,05bh,083h	; ac00  PDJ.PEF.PDIPYZ[.
	defb 050h,0c1h,059h,05ah,05bh,0ffh,050h,059h,05ah,05bh,08bh,050h,045h,046h,0cch,041h	; ac10  P.YZ[.PYZ[.PEF.A
	defb 042h,0ffh,041h,043h,081h,050h,044h,049h,0cch,045h,046h,0ffh,045h,047h,081h,050h	; ac20  B.AC.PDI.EF.EG.P
	defb 081h,045h,0cch,049h,04ah,0ffh,04ah,04bh,081h,050h,044h,045h,0ffh	; ac30  .E.IJ.JK.PDE.

; ----------------------------------------------------------------------
; DATOS mapa_AC3D: El mapa de la habitacion 2.2: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xac3d..0xacf1  (180 bytes)
DATA_mapa_AC3D:
	defb 082h,050h,051h,052h,053h,054h,09bh,050h,055h,056h,057h,058h,0b6h,050h,051h,052h	; ac3d  .PQRST.PUVWX.PQR
	defb 096h,050h,051h,052h,053h,054h,082h,050h,055h,056h,096h,050h,055h,056h,057h,058h	; ac4d  .PQRST.PUV.PUVWX
	defb 0bfh,050h,0bfh,050h,088h,050h,059h,05ah,05bh,098h,050h,0c4h,041h,042h,0ffh,041h	; ac5d  .P.P.PYZ[.P.AB.A
	defb 043h,093h,050h,0c4h,045h,046h,0ffh,043h,047h,093h,050h,0c4h,049h,04ah,0ffh,04eh	; ac6d  C.P.EF.CG.P.IJ.N
	defb 04bh,093h,050h,0c4h,046h,045h,0ffh,043h,04fh,093h,050h,0c4h,049h,04ah,0ffh,045h	; ac7d  K.P.FE.CO.P.IJ.E
	defb 04bh,093h,050h,0c4h,046h,045h,0ffh,043h,047h,0c1h,059h,05ah,05bh,0ffh,087h,050h	; ac8d  K.P.FE.CG.YZ[..P
	defb 0c1h,059h,05ah,05bh,0ffh,0c4h,049h,04ah,0ffh,045h,047h,0c6h,041h,042h,0ffh,0c2h	; ac9d  .YZ[..IJ.EG.AB..
	defb 041h,040h,0ffh,0cch,045h,046h,0ffh,045h,0c1h,042h,043h,0ffh,042h,0c2h,045h,046h	; acad  A@..EF.E.BC.B.EF
	defb 0ffh,084h,045h,044h,0c2h,049h,04ah,0ffh,0c3h,046h,045h,0ffh,046h,044h,081h,04fh	; acbd  ..ED.IJ..FE.FD.O
	defb 045h,044h,045h,082h,046h,045h,081h,046h,081h,045h,0c3h,046h,045h,0ffh,046h,0c3h	; accd  EDE.FE.F.E.FE.F.
	defb 049h,04ah,0ffh,049h,042h,04eh,042h,043h,04eh,0cch,045h,046h,0ffh,049h,081h,04eh	; acdd  IJ.IBNBCN.EF.I.N
	defb 044h,04fh,044h,0ffh	; aced

; ----------------------------------------------------------------------
; DATOS mapa_ACF1: El mapa de la habitacion 2.3: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xacf1..0xad87  (150 bytes)
DATA_mapa_ACF1:
	defb 0b2h,050h,051h,052h,053h,054h,088h,050h,053h,054h,090h,050h,055h,056h,057h,058h	; acf1  .PQRST.PST.PUVWX
	defb 088h,050h,057h,058h,089h,050h,051h,052h,053h,054h,09bh,050h,055h,056h,057h,058h	; ad01  .PWX.PQRST.PUVWX
	defb 0bfh,050h,0aah,050h,059h,05bh,059h,05ah,05bh,099h,050h,040h,0c1h,041h,042h,0ffh	; ad11  .P.PY[YZ[.P@.AB.
	defb 041h,099h,050h,044h,0c1h,045h,046h,0ffh,045h,099h,050h,048h,0c1h,049h,04ah,0ffh	; ad21  A.PD.EF.E.PH.IJ.
	defb 049h,099h,050h,044h,0c1h,045h,046h,0ffh,045h,099h,050h,048h,0c1h,049h,04ah,0ffh	; ad31  I.PD.EF.E.PH.IJ.
	defb 049h,099h,050h,044h,0c1h,045h,046h,0ffh,045h,099h,050h,048h,0c1h,049h,04ah,0ffh	; ad41  I.PD.EF.E.PH.IJ.
	defb 049h,059h,05ah,05bh,050h,0c1h,059h,05ah,05bh,0ffh,085h,050h,059h,05ah,05bh,081h	; ad51  IYZ[P.YZ[..PYZ[.
	defb 050h,059h,05bh,082h,050h,044h,0c1h,045h,046h,0ffh,045h,0cch,041h,042h,0ffh,048h	; ad61  PY[.PD.EF.E.AB.H
	defb 0c1h,049h,04ah,0ffh,059h,0cfh,045h,046h,0ffh,0cfh,049h,04ah,0ffh,0cfh,045h,046h	; ad71  .IJ.Y.EF..IJ..EF
	defb 0ffh,0cfh,049h,04ah,0ffh,0ffh	; ad81

; ----------------------------------------------------------------------
; DATOS mapa_AD87: El mapa de la habitacion 2.4: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xad87..0xaea9  (290 bytes)
DATA_mapa_AD87:
	defb 081h,050h,055h,056h,057h,058h,0adh,050h,051h,052h,053h,054h,09bh,050h,055h,056h	; ad87  .PUVWX.PQRST.PUV
	defb 057h,058h,08fh,050h,059h,05bh,09dh,050h,040h,041h,042h,043h,09bh,050h,044h,045h	; ad97  WX.PY[.P@ABC.PDE
	defb 046h,047h,09bh,050h,048h,049h,04ah,04bh,093h,050h,059h,05ah,05bh,084h,050h,044h	; ada7  FG.PHIJK.PYZ[.PD
	defb 045h,046h,047h,093h,050h,041h,042h,041h,043h,083h,050h,048h,049h,04ah,04bh,093h	; adb7  EFG.PABAC.PHIJK.
	defb 050h,046h,045h,046h,047h,083h,050h,044h,045h,046h,047h,088h,050h,0c1h,059h,05ah	; adc7  PFEFG.PDEFG.P.YZ
	defb 05bh,0ffh,050h,059h,05bh,081h,050h,049h,04ah,049h,04bh,083h,050h,048h,049h,04ah	; add7  [.PY[.PIJIK.PHIJ
	defb 04bh,087h,050h,040h,0c4h,041h,042h,0ffh,041h,046h,045h,046h,047h,083h,050h,044h	; ade7  K.P@.AB.AFEFG.PD
	defb 045h,046h,047h,087h,050h,044h,0c4h,045h,046h,0ffh,045h,049h,04ah,049h,04bh,083h	; adf7  EFG.PD.EF.EIJIK.
	defb 050h,048h,049h,04ah,04bh,087h,050h,048h,0c4h,049h,04ah,0ffh,049h,046h,045h,046h	; ae07  PHIJK.PH.IJ.IFEF
	defb 047h,083h,050h,044h,045h,046h,047h,087h,050h,044h,0c4h,045h,046h,0ffh,045h,049h	; ae17  G.PDEFG.PD.EF.EI
	defb 04ah,049h,04bh,083h,050h,048h,049h,04ah,04bh,087h,050h,048h,0c4h,049h,04ah,0ffh	; ae27  JIK.PHIJK.PH.IJ.
	defb 049h,046h,045h,046h,047h,083h,050h,044h,045h,046h,047h,087h,050h,044h,0c4h,045h	; ae37  IFEFG.PDEFG.PD.E
	defb 046h,0ffh,045h,049h,04ah,049h,04bh,083h,050h,048h,049h,04ah,04bh,087h,050h,048h	; ae47  F.EIJIK.PHIJK.PH
	defb 0c4h,049h,04ah,0ffh,049h,046h,045h,046h,047h,083h,050h,044h,045h,046h,047h,050h	; ae57  .IJ.IFEFG.PDEFGP
	defb 059h,05ah,05bh,059h,05bh,081h,050h,044h,0c4h,045h,046h,0ffh,045h,049h,04ah,049h	; ae67  YZ[Y[.PD.EF.EIJI
	defb 04bh,083h,050h,048h,049h,04ah,04bh,0c3h,041h,042h,0ffh,048h,0c4h,049h,04ah,0ffh	; ae77  K.PHIJK.AB.H.IJ.
	defb 049h,046h,045h,046h,047h,083h,050h,044h,045h,081h,046h,0c3h,045h,046h,0ffh,081h	; ae87  IFEFG.PDE.F.EF..
	defb 045h,0c4h,046h,045h,0ffh,049h,04ah,049h,04bh,083h,050h,048h,0cah,049h,04ah,0ffh	; ae97  E.FE.IJIK.PH.IJ.
	defb 049h,0ffh	; aea7

; ----------------------------------------------------------------------
; DATOS mapa_AEA9: El mapa de la habitacion 2.5: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xaea9..0xaf57  (174 bytes)
DATA_mapa_AEA9:
	defb 088h,050h,055h,056h,057h,058h,0bfh,050h,050h,051h,052h,053h,054h,09bh,050h,055h	; aea9  .PUVWX.PPQRST.PU
	defb 056h,057h,058h,087h,050h,051h,052h,053h,054h,09bh,050h,055h,056h,057h,058h,0bfh	; aeb9  VWX.PQRST.PUVWX.
	defb 050h,0bfh,050h,088h,050h,059h,05ah,05bh,095h,050h,0c4h,041h,042h,0ffh,041h,043h	; aec9  P.P.PYZ[.P.AB.AC
	defb 093h,050h,0c4h,045h,046h,0ffh,043h,047h,093h,050h,0c4h,049h,04ah,0ffh,04eh,04bh	; aed9  .P.EF.CG.P.IJ.NK
	defb 093h,050h,0c4h,045h,046h,0ffh,043h,047h,093h,050h,0c4h,049h,04ah,0ffh,04eh,04bh	; aee9  .P.EF.CG.P.IJ.NK
	defb 093h,050h,0c4h,045h,046h,0ffh,04eh,047h,088h,050h,059h,0c1h,05ah,05bh,0ffh,050h	; aef9  .P.EF.NG.PY.Z[.P
	defb 05ah,05bh,059h,05bh,050h,0c4h,049h,04ah,0ffh,045h,04bh,087h,050h,040h,0c4h,041h	; af09  Z[Y[P.IJ.EK.P@.A
	defb 042h,0ffh,041h,0c4h,045h,046h,0ffh,043h,047h,087h,050h,044h,0c3h,045h,046h,0ffh	; af19  B.A.EF.CG.PD.EF.
	defb 042h,043h,04fh,0c4h,049h,04ah,0ffh,049h,04bh,087h,050h,048h,0c4h,049h,04ah,0ffh	; af29  BCO.IJ.IK.PH.IJ.
	defb 049h,0c4h,045h,046h,0ffh,045h,049h,087h,050h,044h,0c4h,045h,046h,0ffh,045h,0c4h	; af39  I.EF.EI.PD.EF.E.
	defb 049h,04ah,0ffh,049h,04bh,087h,050h,048h,0c4h,049h,04ah,0ffh,049h,0ffh	; af49  IJ.IK.PH.IJ.I.

; ----------------------------------------------------------------------
; DATOS mapa_AF57: El mapa de la habitacion 2.6: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xaf57..0xb02f  (216 bytes)
DATA_mapa_AF57:
	defb 090h,050h,051h,052h,053h,054h,09bh,050h,055h,056h,057h,058h,0ach,050h,051h,052h	; af57  .PQRST.PUVWX.PQR
	defb 053h,054h,096h,050h,059h,05ah,05bh,081h,050h,055h,056h,057h,058h,084h,050h,051h	; af67  ST.PYZ[.PUVWX.PQ
	defb 052h,053h,054h,08ch,050h,040h,041h,042h,041h,08ah,050h,055h,056h,057h,058h,08ch	; af77  RST.P@ABA.PUVWX.
	defb 050h,044h,045h,046h,045h,09bh,050h,048h,049h,04ah,049h,09bh,050h,044h,045h,046h	; af87  PDEFE.PHIJI.PDEF
	defb 044h,09bh,050h,048h,049h,04ah,049h,09bh,050h,044h,045h,046h,045h,09bh,050h,048h	; af97  D.PHIJI.PDEFE.PH
	defb 049h,04ah,049h,099h,050h,059h,05bh,044h,045h,046h,045h,097h,050h,040h,041h,042h	; afa7  IJI.PY[DEFE.P@AB
	defb 041h,044h,04eh,044h,04fh,097h,050h,044h,0c2h,045h,046h,0ffh,045h,097h,050h,048h	; afb7  ADNDO.PD.EF.E.PH
	defb 0c2h,049h,04ah,0ffh,049h,0c1h,050h,059h,05ah,05bh,0ffh,059h,05ah,05bh,081h,050h	; afc7  .IJ.I.PYZ[.YZ[.P
	defb 059h,05bh,088h,050h,044h,0c2h,045h,046h,0ffh,045h,0c7h,041h,042h,0ffh,041h,043h	; afd7  Y[.PD.EF.E.AB.AC
	defb 085h,050h,048h,0c2h,049h,04ah,0ffh,049h,0c7h,045h,046h,0ffh,045h,047h,085h,050h	; afe7  .PH.IJ.I.EF.EG.P
	defb 044h,0c2h,045h,046h,0ffh,045h,0c7h,049h,04ah,0ffh,049h,04bh,085h,050h,048h,0c1h	; aff7  D.EF.E.IJ.IK.PH.
	defb 049h,04ah,0ffh,048h,04ah,048h,0c1h,045h,046h,0ffh,082h,045h,0c4h,046h,045h,0ffh	; b007  IJ.HJH.EF..E.FE.
	defb 047h,085h,050h,044h,0c2h,045h,046h,0ffh,045h,0c7h,049h,04ah,0ffh,049h,04bh,085h	; b017  G.PD.EF.E.IJ.IK.
	defb 050h,048h,0c2h,049h,04ah,0ffh,049h,0ffh	; b027  PH.IJ.I.

; ----------------------------------------------------------------------
; DATOS mapa_B02F: El mapa de la habitacion 2.7: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb02f..0xb129  (250 bytes)
DATA_mapa_B02F:
	defb 087h,050h,051h,052h,053h,054h,09bh,050h,055h,056h,057h,058h,0a6h,050h,051h,052h	; b02f  .PQRST.PUVWX.PQR
	defb 053h,054h,088h,050h,0c1h,059h,05ah,05bh,0ffh,08ch,050h,055h,056h,057h,058h,088h	; b03f  ST.P.YZ[..PUVWX.
	defb 050h,0c1h,041h,042h,0ffh,041h,043h,099h,050h,0c1h,045h,046h,0ffh,045h,047h,099h	; b04f  P.AB.AC.P.EF.EG.
	defb 050h,0c1h,049h,04ah,0ffh,049h,04bh,099h,050h,0c1h,045h,046h,0ffh,045h,047h,099h	; b05f  P.IJ.IK.P.EF.EG.
	defb 050h,0c1h,049h,04ah,0ffh,049h,04bh,099h,050h,0c1h,045h,046h,0ffh,045h,047h,095h	; b06f  P.IJ.IK.P.EF.EG.
	defb 050h,059h,05ah,05bh,050h,0c1h,049h,04ah,0ffh,048h,04bh,095h,050h,043h,041h,042h	; b07f  PYZ[P.IJ.HK.PCAB
	defb 041h,0c1h,045h,046h,0ffh,045h,047h,095h,050h,044h,045h,046h,045h,0c1h,049h,04ah	; b08f  A.EF.EG.PDEFE.IJ
	defb 0ffh,049h,04bh,095h,050h,048h,049h,04ah,04bh,0c1h,045h,046h,0ffh,045h,047h,095h	; b09f  .IK.PHIJK.EF.EG.
	defb 050h,044h,045h,046h,045h,0c1h,049h,04ah,0ffh,049h,04bh,095h,050h,048h,049h,04ah	; b0af  PDEFE.IJ.IK.PHIJ
	defb 049h,0c1h,045h,046h,0ffh,045h,047h,095h,050h,044h,045h,046h,045h,0c1h,049h,04ah	; b0bf  I.EF.EG.PDEFE.IJ
	defb 0ffh,049h,04bh,095h,050h,048h,049h,04ah,049h,0c1h,045h,046h,0ffh,045h,047h,088h	; b0cf  .IK.PHIJI.EF.EG.
	defb 050h,059h,05ah,05bh,086h,050h,059h,05ah,05bh,044h,045h,046h,045h,0c1h,049h,04ah	; b0df  PYZ[.PYZ[DEFE.IJ
	defb 0ffh,049h,04bh,087h,050h,043h,041h,042h,043h,085h,050h,040h,0c2h,041h,042h,0ffh	; b0ef  .IK.PCABC.P@.AB.
	defb 041h,0c1h,045h,046h,0ffh,045h,047h,087h,050h,044h,045h,046h,047h,085h,050h,044h	; b0ff  A.EF.EG.PDEFG.PD
	defb 0c2h,045h,046h,0ffh,045h,0c1h,049h,04ah,0ffh,049h,04bh,087h,050h,048h,049h,04ah	; b10f  .EF.E.IJ.IK.PHIJ
	defb 04bh,085h,050h,048h,0c2h,049h,04ah,0ffh,049h,0ffh	; b11f  K.PH.IJ.I.

; ----------------------------------------------------------------------
; DATOS mapa_B129: El mapa de la habitacion 2.8: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb129..0xb23b  (274 bytes)
DATA_mapa_B129:
	defb 08eh,050h,051h,052h,053h,054h,08fh,050h,051h,052h,053h,054h,087h,050h,055h,056h	; b129  .PQRST.PQRST.PUV
	defb 057h,058h,08fh,050h,055h,056h,057h,058h,0bfh,050h,094h,050h,002h,082h,001h,09bh	; b139  WX.PUVWX.P.P....
	defb 050h,012h,082h,011h,09bh,050h,002h,082h,001h,09bh,050h,012h,082h,011h,09bh,050h	; b149  P....P....P....P
	defb 040h,041h,042h,041h,050h,059h,05ah,05bh,088h,050h,059h,05ah,05bh,08bh,050h,044h	; b159  @ABAPYZ[.PYZ[.PD
	defb 045h,046h,045h,041h,042h,041h,043h,087h,050h,040h,041h,042h,043h,08bh,050h,048h	; b169  EFEABAC.P@ABC.PH
	defb 049h,04ah,049h,045h,046h,045h,047h,087h,050h,048h,049h,04ah,04bh,087h,050h,059h	; b179  IJIEFEG.PHIJK.PY
	defb 05ah,05bh,050h,044h,045h,046h,045h,049h,04ah,049h,04bh,087h,050h,044h,045h,046h	; b189  Z[PDEFEIJIK.PDEF
	defb 047h,087h,050h,040h,041h,042h,041h,048h,049h,04ah,049h,045h,046h,045h,047h,087h	; b199  G.P@ABAHIJIEFEG.
	defb 050h,048h,049h,04ah,04bh,087h,050h,044h,0c2h,045h,046h,0ffh,045h,049h,04ah,049h	; b1a9  PHIJK.PD.EF.EIJI
	defb 04bh,087h,050h,044h,045h,046h,047h,087h,050h,048h,0c2h,049h,04ah,0ffh,049h,045h	; b1b9  K.PDEFG.PH.IJ.IE
	defb 046h,045h,047h,087h,050h,048h,049h,04ah,04bh,087h,050h,044h,0c2h,045h,046h,0ffh	; b1c9  FEG.PHIJK.PD.EF.
	defb 045h,049h,04ah,049h,04bh,087h,050h,044h,045h,046h,047h,087h,050h,048h,0c2h,049h	; b1d9  EIJIK.PDEFG.PH.I
	defb 04ah,0ffh,049h,045h,046h,045h,047h,050h,0c1h,059h,05ah,05bh,0ffh,050h,048h,049h	; b1e9  J.IEFEGP.YZ[.PHI
	defb 04ah,04bh,059h,05ah,05bh,084h,050h,044h,0c2h,045h,046h,0ffh,045h,0c1h,049h,04ah	; b1f9  JKYZ[.PD.EF.E.IJ
	defb 0ffh,0c3h,042h,041h,0ffh,044h,081h,04fh,045h,041h,042h,041h,043h,083h,050h,048h	; b209  ..BA.D.OEABAC.PH
	defb 0c2h,049h,04ah,0ffh,049h,0c8h,045h,046h,0ffh,045h,047h,083h,050h,044h,0c2h,045h	; b219  .IJ.I.EF.EG.PD.E
	defb 046h,0ffh,045h,0c8h,049h,04ah,0ffh,049h,04bh,083h,050h,048h,0c2h,049h,04ah,0ffh	; b229  F.E.IJ.IK.PH.IJ.
	defb 049h,0ffh	; b239

; ----------------------------------------------------------------------
; DATOS mapa_B23B: El mapa de la habitacion 2.9: RLE de p01:6D00 (80-BF racha,
;   C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb23b..0xb378  (317 bytes)
DATA_mapa_B23B:
	defb 088h,050h,051h,052h,053h,054h,08ah,050h,055h,056h,057h,058h,08ch,050h,055h,056h	; b23b  .PQRST.PUVWX.PUV
	defb 057h,058h,09eh,050h,051h,052h,053h,054h,09bh,050h,055h,056h,057h,058h,08fh,050h	; b24b  WX.PQRST.PUVWX.P
	defb 082h,001h,003h,09bh,050h,082h,011h,013h,09bh,050h,082h,001h,003h,09bh,050h,082h	; b25b  ....P....P....P.
	defb 011h,013h,09bh,050h,041h,042h,041h,043h,083h,050h,0c1h,022h,023h,0ffh,08fh,050h	; b26b  ...PABAC.P."#..P
	defb 002h,082h,001h,045h,046h,045h,047h,083h,050h,0c1h,014h,015h,0ffh,08fh,050h,012h	; b27b  ...EFEG.P.....P.
	defb 082h,011h,049h,04ah,049h,04bh,083h,050h,0c1h,014h,015h,0ffh,08fh,050h,002h,082h	; b28b  ..IJIK.P.....P..
	defb 001h,045h,046h,045h,047h,059h,05ah,05bh,050h,0c1h,014h,015h,0ffh,08fh,050h,012h	; b29b  .EFEGYZ[P.....P.
	defb 082h,011h,049h,04ah,049h,04bh,0c1h,041h,042h,0ffh,014h,015h,034h,035h,083h,050h	; b2ab  ..IJIK.AB...45.P
	defb 0c1h,03bh,03ch,0ffh,08bh,050h,0c3h,045h,046h,0ffh,014h,015h,022h,023h,083h,050h	; b2bb  .;<..P.EF..."#.P
	defb 0c1h,014h,015h,0ffh,08bh,050h,081h,001h,003h,002h,081h,001h,0c1h,003h,002h,0ffh	; b2cb  .....P..........
	defb 00ah,00bh,083h,050h,0c1h,014h,015h,0ffh,08bh,050h,081h,011h,013h,012h,024h,025h	; b2db  ...P.....P....$%
	defb 0c1h,013h,012h,0ffh,01ah,036h,059h,05ah,05bh,050h,0c1h,014h,015h,0ffh,08bh,050h	; b2eb  .....6YZ[P.....P
	defb 0c1h,049h,04ah,0ffh,034h,035h,049h,04ah,014h,015h,049h,04ah,041h,042h,081h,041h	; b2fb  .IJ.45IJ..IJAB.A
	defb 014h,015h,034h,035h,083h,050h,0c1h,03bh,03ch,0ffh,083h,050h,0c1h,045h,046h,0ffh	; b30b  ..45.P.;<..P.EF.
	defb 022h,023h,045h,046h,014h,015h,045h,046h,0c1h,042h,043h,0ffh,014h,015h,022h,023h	; b31b  "#EF..EF.BC..."#
	defb 083h,050h,0c1h,014h,015h,0ffh,083h,050h,089h,001h,003h,002h,081h,001h,0c1h,003h	; b32b  .P.....P........
	defb 002h,0ffh,00ah,00bh,083h,050h,0c1h,014h,015h,0ffh,083h,050h,089h,011h,013h,012h	; b33b  .....P.....P....
	defb 024h,025h,0c1h,013h,012h,0ffh,01ah,036h,059h,05ah,05bh,050h,0c1h,014h,015h,0ffh	; b34b  $%.....6YZ[P....
	defb 083h,050h,0c3h,049h,04ah,0ffh,014h,015h,046h,045h,034h,035h,04fh,045h,014h,015h	; b35b  .P.IJ...FE45OE..
	defb 045h,047h,0c1h,041h,042h,0ffh,014h,015h,034h,035h,083h,050h,0ffh	; b36b  EG.AB...45.P.

; ----------------------------------------------------------------------
; DATOS mapa_B378: El mapa de la habitacion 2.10: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb378..0xb412  (154 bytes)
DATA_mapa_B378:
	defb 088h,050h,055h,056h,057h,058h,09eh,050h,051h,052h,053h,054h,09bh,050h,055h,056h	; b378  .PUVWX.PQRST.PUV
	defb 057h,058h,0a7h,050h,051h,052h,053h,054h,09bh,050h,055h,056h,057h,058h,0bfh,050h	; b388  WX.PQRST.PUVWX.P
	defb 0a3h,050h,084h,001h,003h,004h,005h,097h,050h,084h,011h,013h,014h,015h,097h,050h	; b398  .P......P......P
	defb 081h,001h,003h,002h,006h,026h,034h,035h,097h,050h,081h,011h,013h,012h,016h,017h	; b3a8  .....&45.P......
	defb 022h,023h,09bh,050h,034h,035h,014h,015h,09bh,050h,022h,023h,014h,015h,09bh,050h	; b3b8  "#.P45...P"#...P
	defb 0c1h,014h,015h,0ffh,09bh,050h,0c1h,014h,015h,0ffh,09bh,050h,0c1h,014h,015h,0ffh	; b3c8  .....P.....P....
	defb 09bh,050h,0c1h,014h,015h,0ffh,0c1h,059h,05ah,05bh,0ffh,050h,059h,05ah,0c1h,05bh	; b3d8  .P.....YZ[.PYZ.[
	defb 059h,0ffh,05ah,05bh,081h,050h,0c1h,059h,05ah,05bh,0ffh,084h,050h,014h,015h,040h	; b3e8  Y.Z[.P.YZ[..P..@
	defb 0cbh,041h,042h,0ffh,041h,083h,050h,014h,015h,044h,0cbh,045h,046h,0ffh,045h,083h	; b3f8  .AB.A.P..D.EF.E.
	defb 050h,014h,015h,048h,0cbh,049h,04ah,0ffh,049h,0ffh	; b408  P..H.IJ.I.

; ----------------------------------------------------------------------
; DATOS mapa_B412: El mapa de la habitacion 2.11: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb412..0xb481  (111 bytes)
DATA_mapa_B412:
	defb 093h,050h,051h,052h,053h,054h,089h,050h,051h,052h,053h,054h,08dh,050h,055h,056h	; b412  .PQRST.PQRST.PUV
	defb 057h,058h,089h,050h,055h,056h,057h,058h,0bfh,050h,0bfh,050h,0bfh,050h,0bfh,050h	; b422  WX.PUVWX.P.P.P.P
	defb 089h,050h,004h,005h,08dh,001h,08fh,050h,014h,015h,08dh,011h,08fh,050h,034h,035h	; b432  .P.....P.....P45
	defb 09dh,050h,022h,023h,09dh,050h,014h,015h,09dh,050h,014h,015h,09dh,050h,034h,035h	; b442  .P"#.P...P...P45
	defb 08eh,050h,0c2h,059h,05ah,05bh,0ffh,059h,05bh,083h,050h,022h,023h,08dh,050h,0c5h	; b452  .P.YZ[.Y[.P"#.P.
	defb 041h,042h,0ffh,043h,001h,003h,002h,00ah,00bh,08dh,050h,0c5h,045h,046h,0ffh,047h	; b462  AB.C......P.EF.G
	defb 011h,013h,012h,01ah,036h,08dh,050h,0c5h,049h,04ah,0ffh,04bh,092h,050h,0ffh	; b472  ....6.P.IJ.K.P.

; ----------------------------------------------------------------------
; DATOS mapa_B481: El mapa de la habitacion 2.12: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb481..0xb56d  (236 bytes)
DATA_mapa_B481:
	defb 084h,050h,055h,056h,057h,058h,0a1h,050h,051h,052h,053h,054h,09bh,050h,055h,056h	; b481  .PUVWX.PQRST.PUV
	defb 057h,058h,0ach,050h,059h,05ah,05bh,09ch,050h,040h,041h,042h,041h,09bh,050h,044h	; b491  WX.PYZ[.P@ABA.PD
	defb 045h,046h,045h,09bh,050h,048h,049h,04ah,049h,09bh,050h,044h,045h,046h,045h,09bh	; b4a1  EFE.PHIJI.PDEFE.
	defb 050h,048h,049h,04ah,049h,09bh,050h,044h,045h,046h,045h,081h,001h,004h,005h,097h	; b4b1  PHIJI.PDEFE.....
	defb 050h,048h,049h,04ah,049h,081h,011h,014h,015h,095h,050h,059h,05bh,044h,045h,046h	; b4c1  PHIJI.....PY[DEF
	defb 045h,081h,050h,034h,035h,095h,050h,040h,041h,081h,049h,04ah,049h,081h,050h,022h	; b4d1  E.P45.P@A.IJI.P"
	defb 023h,095h,050h,044h,0c1h,045h,046h,0ffh,045h,081h,050h,014h,015h,095h,050h,048h	; b4e1  #.PD.EF.E.P...PH
	defb 0c1h,049h,04ah,0ffh,049h,081h,050h,014h,015h,095h,050h,044h,0c1h,045h,046h,0ffh	; b4f1  .IJ.I.P...PD.EF.
	defb 045h,081h,050h,034h,035h,095h,050h,048h,0c1h,049h,04ah,0ffh,049h,081h,050h,022h	; b501  E.P45.PH.IJ.I.P"
	defb 023h,095h,050h,044h,0c1h,045h,046h,0ffh,045h,081h,050h,00ch,00dh,003h,002h,001h	; b511  #.PD.EF.E.P.....
	defb 004h,005h,082h,001h,004h,005h,082h,001h,004h,005h,082h,001h,004h,005h,081h,001h	; b521  ................
	defb 048h,0c1h,049h,04ah,0ffh,049h,081h,050h,037h,01dh,013h,012h,011h,014h,015h,082h	; b531  H.IJ.I.P7.......
	defb 011h,014h,015h,082h,011h,014h,015h,082h,011h,014h,015h,081h,011h,044h,0c1h,045h	; b541  .............D.E
	defb 046h,0ffh,045h,086h,050h,034h,035h,082h,050h,034h,035h,082h,050h,034h,035h,082h	; b551  F.E.P45.P45.P45.
	defb 050h,034h,035h,081h,050h,048h,0c1h,049h,04ah,0ffh,049h,0ffh	; b561  P45.PH.IJ.I.

; ----------------------------------------------------------------------
; DATOS mapa_B56D: El mapa de la habitacion 2.13: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb56d..0xb67b  (270 bytes)
DATA_mapa_B56D:
	defb 088h,050h,055h,056h,057h,058h,088h,050h,051h,052h,053h,054h,050h,055h,056h,057h	; b56d  .PUVWX.PQRSTPUVW
	defb 058h,096h,050h,055h,056h,057h,058h,0a5h,050h,059h,05ah,05bh,09ch,050h,041h,042h	; b57d  X.PUVWX.PYZ[.PAB
	defb 041h,043h,09bh,050h,045h,046h,045h,047h,09bh,050h,049h,04ah,049h,04bh,097h,050h	; b58d  AC.PEFEG.PIJIK.P
	defb 004h,005h,081h,001h,045h,046h,045h,047h,059h,05ah,05bh,094h,050h,014h,015h,081h	; b59d  ....EFEGYZ[.P...
	defb 011h,0c1h,049h,04ah,0ffh,041h,042h,041h,043h,093h,050h,034h,035h,081h,050h,0c2h	; b5ad  ..IJ.ABAC.P45.P.
	defb 045h,046h,0ffh,045h,047h,093h,050h,022h,023h,081h,050h,0c2h,049h,04ah,0ffh,049h	; b5bd  EF.EG.P"#.P.IJ.I
	defb 04bh,08fh,050h,004h,005h,081h,001h,032h,033h,003h,002h,0c2h,045h,046h,0ffh,045h	; b5cd  K.P....23...EF.E
	defb 047h,059h,05ah,05bh,08ch,050h,014h,015h,083h,011h,013h,012h,0c3h,049h,04ah,0ffh	; b5dd  GYZ[.P.......IJ.
	defb 041h,042h,041h,043h,08bh,050h,034h,035h,085h,050h,0c4h,045h,046h,0ffh,045h,047h	; b5ed  ABAC.P45.P.EF.EG
	defb 08bh,050h,022h,023h,085h,050h,0c4h,049h,04ah,0ffh,049h,04bh,087h,050h,002h,004h	; b5fd  .P"#.P.IJ.IK.P..
	defb 005h,001h,032h,033h,003h,002h,02bh,02ch,081h,050h,0c4h,045h,046h,0ffh,045h,047h	; b60d  ..23..+,.P.EF.EG
	defb 059h,05ah,05bh,084h,050h,012h,014h,015h,082h,011h,013h,012h,02dh,03dh,081h,050h	; b61d  YZ[.P.......-=.P
	defb 0c5h,049h,04ah,0ffh,041h,042h,041h,043h,084h,050h,034h,035h,088h,050h,0c6h,045h	; b62d  .IJ.ABAC.P45.P.E
	defb 046h,0ffh,045h,047h,084h,050h,022h,023h,088h,050h,0c6h,049h,04ah,0ffh,049h,04bh	; b63d  F.EG.P"#.P.IJ.IK
	defb 083h,050h,002h,032h,033h,003h,002h,006h,026h,084h,050h,0c6h,045h,046h,0ffh,045h	; b64d  .P.23...&.P.EF.E
	defb 047h,083h,050h,012h,081h,011h,013h,012h,016h,017h,084h,050h,0c6h,049h,04ah,0ffh	; b65d  G.P........P.IJ.
	defb 049h,04bh,083h,050h,002h,003h,002h,006h,026h,034h,035h,084h,050h,0ffh	; b66d  IK.P....&45.P.

; ----------------------------------------------------------------------
; DATOS mapa_B67B: El mapa de la habitacion 2.14: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb67b..0xb748  (205 bytes)
DATA_mapa_B67B:
	defb 087h,050h,055h,056h,057h,058h,089h,050h,051h,052h,053h,054h,090h,050h,051h,052h	; b67b  .PUVWX.PQRST.PQR
	defb 053h,054h,086h,050h,055h,056h,057h,058h,090h,050h,055h,056h,057h,058h,0bfh,050h	; b68b  ST.PUVWX.PUVWX.P
	defb 0b0h,050h,081h,001h,004h,005h,09bh,050h,081h,011h,014h,015h,09dh,050h,034h,035h	; b69b  .P.....P.....P45
	defb 09dh,050h,022h,023h,09bh,050h,003h,00eh,00fh,015h,09bh,050h,013h,01eh,01fh,015h	; b6ab  .P"#.P.....P....
	defb 098h,050h,059h,05ah,05bh,081h,050h,034h,035h,097h,050h,040h,041h,042h,041h,081h	; b6bb  .PYZ[.P45.P@ABA.
	defb 050h,022h,023h,097h,050h,044h,045h,046h,045h,081h,050h,014h,015h,097h,050h,048h	; b6cb  P"#.PDEFE.P...PH
	defb 049h,04ah,049h,081h,050h,014h,015h,097h,050h,044h,045h,046h,045h,081h,050h,014h	; b6db  IJI.P...PDEFE.P.
	defb 015h,097h,050h,048h,049h,04ah,049h,081h,050h,014h,015h,097h,050h,044h,045h,046h	; b6eb  ..PHIJI.P...PDEF
	defb 045h,081h,050h,014h,015h,085h,050h,004h,005h,082h,001h,004h,005h,082h,001h,004h	; b6fb  E.P...P.........
	defb 005h,082h,001h,004h,005h,001h,048h,049h,04ah,049h,081h,050h,014h,015h,085h,050h	; b70b  ......HIJI.P...P
	defb 014h,015h,082h,011h,014h,015h,082h,011h,014h,015h,082h,011h,014h,015h,011h,044h	; b71b  ...............D
	defb 045h,046h,045h,081h,050h,014h,015h,085h,050h,034h,035h,082h,050h,034h,035h,082h	; b72b  EFE.P...P45.P45.
	defb 050h,034h,035h,082h,050h,034h,035h,050h,048h,049h,04ah,049h,0ffh	; b73b  P45.P45PHIJI.

; ----------------------------------------------------------------------
; DATOS mapa_B748: El mapa de la habitacion 2.15: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb748..0xb88a  (322 bytes)
DATA_mapa_B748:
	defb 081h,050h,055h,056h,057h,058h,08fh,050h,051h,052h,053h,054h,095h,050h,051h,052h	; b748  .PUVWX.PQRST.PQR
	defb 053h,054h,081h,050h,055h,056h,057h,058h,095h,050h,055h,056h,057h,058h,0bfh,050h	; b758  ST.PUVWX.PUVWX.P
	defb 0bfh,050h,094h,050h,059h,05ah,05bh,08bh,050h,059h,05ah,05bh,08ch,050h,040h,041h	; b768  .P.PYZ[.PYZ[.P@A
	defb 042h,043h,08bh,050h,040h,041h,042h,043h,08bh,050h,044h,045h,046h,047h,08bh,050h	; b778  BC.P@ABC.PDEFG.P
	defb 044h,045h,046h,047h,08bh,050h,048h,049h,04ah,04bh,08bh,050h,048h,049h,04ah,04bh	; b788  DEFG.PHIJK.PHIJK
	defb 083h,050h,059h,05ah,05bh,084h,050h,044h,045h,046h,047h,083h,050h,0c1h,059h,05bh	; b798  .PYZ[.PDEFG.P.Y[
	defb 0ffh,083h,050h,044h,045h,046h,047h,083h,050h,041h,042h,041h,043h,083h,050h,048h	; b7a8  ..PDEFG.PABAC.PH
	defb 049h,04ah,04bh,083h,050h,040h,041h,042h,043h,083h,050h,048h,049h,04ah,04bh,083h	; b7b8  IJK.P@ABC.PHIJK.
	defb 050h,045h,046h,045h,047h,083h,050h,044h,045h,046h,047h,083h,050h,044h,045h,046h	; b7c8  PEFEG.PDEFG.PDEF
	defb 047h,083h,050h,044h,045h,046h,047h,083h,050h,049h,04ah,049h,04bh,083h,050h,048h	; b7d8  G.PDEFG.PIJIK.PH
	defb 049h,04ah,04bh,083h,050h,048h,049h,04ah,04bh,083h,050h,048h,049h,04ah,04bh,083h	; b7e8  IJK.PHIJK.PHIJK.
	defb 050h,045h,046h,045h,047h,083h,050h,044h,045h,046h,047h,083h,050h,044h,045h,046h	; b7f8  PEFEG.PDEFG.PDEF
	defb 047h,083h,050h,044h,045h,046h,047h,083h,050h,049h,04ah,049h,04bh,083h,001h,048h	; b808  G.PDEFG.PIJIK..H
	defb 049h,04ah,04bh,083h,001h,048h,049h,04ah,04bh,083h,001h,048h,049h,04ah,04bh,083h	; b818  IJK..HIJK..HIJK.
	defb 001h,045h,046h,045h,047h,083h,011h,044h,045h,046h,047h,083h,011h,044h,045h,046h	; b828  .EFEG..DEFG..DEF
	defb 047h,083h,011h,044h,045h,046h,047h,083h,011h,049h,04ah,049h,04bh,083h,050h,048h	; b838  G..DEFG..IJIK.PH
	defb 049h,04ah,04bh,083h,050h,048h,049h,04ah,04bh,083h,050h,048h,049h,04ah,04bh,083h	; b848  IJK.PHIJK.PHIJK.
	defb 050h,045h,046h,045h,047h,083h,050h,044h,045h,046h,047h,083h,050h,044h,045h,046h	; b858  PEFEG.PDEFG.PDEF
	defb 047h,083h,050h,044h,045h,046h,047h,083h,050h,049h,04ah,049h,04bh,083h,050h,048h	; b868  G.PDEFG.PIJIK.PH
	defb 049h,04ah,04bh,083h,050h,048h,049h,04ah,04bh,083h,050h,048h,049h,04ah,04bh,083h	; b878  IJK.PHIJK.PHIJK.
	defb 050h,0ffh	; b888

; ----------------------------------------------------------------------
; DATOS mapa_B88A: El mapa de la habitacion 2.16: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb88a..0xb994  (266 bytes)
DATA_mapa_B88A:
	defb 056h,057h,058h,093h,050h,055h,056h,057h,058h,0a7h,050h,051h,052h,053h,054h,09bh	; b88a  VWX.PUVWX.PQRST.
	defb 050h,055h,056h,057h,058h,0a4h,050h,051h,052h,053h,054h,08bh,050h,004h,005h,081h	; b89a  PUVWX.PQRST.P...
	defb 001h,08bh,050h,055h,056h,057h,058h,08bh,050h,014h,015h,081h,011h,09bh,050h,022h	; b8aa  ..PUVWX.P.....P"
	defb 023h,09dh,050h,014h,020h,021h,002h,083h,050h,051h,052h,053h,054h,08bh,050h,0c1h	; b8ba  #.P. !..PQRST.P.
	defb 03bh,03ch,0ffh,083h,050h,014h,030h,031h,012h,083h,050h,055h,056h,057h,058h,08bh	; b8ca  ;<..P.01..PUVWX.
	defb 050h,0c1h,022h,023h,0ffh,083h,050h,034h,035h,095h,050h,0c1h,014h,015h,0ffh,083h	; b8da  P."#..P45.P.....
	defb 050h,022h,023h,095h,050h,014h,015h,00ch,00dh,003h,002h,081h,001h,014h,015h,081h	; b8ea  P"#.P...........
	defb 001h,08bh,050h,0c1h,03bh,03ch,0ffh,083h,050h,014h,015h,037h,01dh,013h,012h,081h	; b8fa  ..P.;<..P..7....
	defb 011h,014h,015h,081h,011h,08bh,050h,0c1h,022h,023h,0ffh,083h,050h,014h,015h,085h	; b90a  ......P."#..P...
	defb 050h,014h,015h,08dh,050h,0c1h,014h,015h,0ffh,083h,050h,014h,015h,085h,050h,014h	; b91a  P...P.....P...P.
	defb 015h,08dh,050h,014h,015h,00ch,00dh,003h,002h,081h,001h,014h,015h,08dh,001h,004h	; b92a  ..P.............
	defb 005h,085h,050h,014h,015h,037h,01dh,013h,012h,081h,011h,014h,015h,08dh,011h,014h	; b93a  ..P..7..........
	defb 015h,085h,050h,014h,015h,085h,050h,014h,015h,085h,050h,014h,015h,085h,050h,034h	; b94a  ..P...P...P...P4
	defb 035h,085h,050h,014h,015h,085h,050h,014h,015h,052h,053h,054h,082h,050h,014h,015h	; b95a  5.P...P..RST.P..
	defb 085h,050h,022h,023h,085h,050h,014h,015h,085h,050h,014h,015h,056h,057h,058h,082h	; b96a  .P"#.P...P..VWX.
	defb 050h,014h,015h,081h,050h,081h,001h,003h,00eh,00fh,015h,085h,050h,014h,015h,085h	; b97a  P...P.......P...
	defb 050h,014h,015h,085h,050h,014h,015h,081h,050h,0ffh	; b98a  P...P...P.

; ----------------------------------------------------------------------
; DATOS mapa_B994: El mapa de la habitacion 2.17: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xb994..0xba7e  (234 bytes)
DATA_mapa_B994:
	defb 08ah,050h,051h,052h,053h,054h,09bh,050h,055h,056h,057h,058h,09eh,050h,051h,052h	; b994  .PQRST.PUVWX.PQR
	defb 053h,054h,09bh,050h,055h,056h,057h,058h,08dh,050h,081h,001h,004h,005h,097h,050h	; b9a4  ST.PUVWX.P.....P
	defb 002h,082h,001h,081h,011h,014h,015h,097h,050h,012h,082h,011h,081h,050h,034h,035h	; b9b4  ........P....P45
	defb 097h,050h,002h,082h,001h,081h,050h,022h,023h,097h,050h,012h,082h,011h,003h,00eh	; b9c4  .P....P"#.P.....
	defb 00fh,015h,09bh,050h,013h,01eh,01fh,015h,09dh,050h,034h,035h,098h,050h,051h,052h	; b9d4  ...P.....P45.PQR
	defb 053h,081h,050h,022h,023h,088h,050h,0c1h,059h,05ah,05bh,0ffh,050h,059h,05ah,05bh	; b9e4  S.P"#.P.YZ[.PYZ[
	defb 085h,050h,055h,056h,057h,003h,00eh,00fh,015h,087h,050h,040h,0c4h,041h,042h,0ffh	; b9f4  .PUVW.....P@.AB.
	defb 043h,087h,050h,013h,01eh,01fh,015h,087h,050h,044h,0c4h,045h,046h,0ffh,047h,089h	; ba04  C.P.....PD.EF.G.
	defb 050h,034h,035h,052h,053h,054h,084h,050h,048h,0c4h,049h,04ah,0ffh,04bh,051h,052h	; ba14  P45RST.PH.IJ.KQR
	defb 053h,054h,085h,050h,022h,023h,056h,057h,058h,084h,050h,044h,0c4h,045h,046h,0ffh	; ba24  ST.P"#VWX.PD.EF.
	defb 047h,055h,056h,057h,058h,083h,050h,003h,00eh,00fh,015h,087h,050h,048h,0c4h,049h	; ba34  GUVWX.P.....PH.I
	defb 04ah,0ffh,04bh,087h,050h,013h,01eh,01fh,015h,087h,050h,044h,0c4h,045h,046h,0ffh	; ba44  J.K.P.....PD.EF.
	defb 047h,089h,050h,034h,035h,085h,050h,040h,041h,0c4h,049h,04ah,0ffh,049h,04bh,089h	; ba54  G.P45.P@A.IJ.IK.
	defb 050h,022h,023h,085h,050h,044h,0c5h,045h,046h,0ffh,047h,089h,050h,014h,015h,085h	; ba64  P"#.PD.EF.G.P...
	defb 050h,048h,0c5h,049h,04ah,0ffh,04bh,087h,050h,0ffh	; ba74  PH.IJ.K.P.

; ----------------------------------------------------------------------
; DATOS mapa_BA7E: El mapa de la habitacion 2.18: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xba7e..0xbb84  (262 bytes)
DATA_mapa_BA7E:
	defb 0b5h,050h,051h,052h,053h,054h,09bh,050h,055h,056h,057h,058h,0a5h,050h,085h,001h	; ba7e  .PQRST.PUVWX.P..
	defb 004h,005h,092h,050h,051h,052h,053h,054h,050h,085h,011h,014h,015h,092h,050h,055h	; ba8e  ...PQRSTP.....PU
	defb 056h,057h,058h,050h,083h,001h,004h,005h,034h,035h,097h,050h,083h,011h,014h,015h	; ba9e  VWXP....45.P....
	defb 022h,023h,09bh,050h,034h,035h,00ch,00dh,003h,002h,081h,001h,0c1h,004h,005h,0ffh	; baae  "#.P45..........
	defb 093h,050h,022h,023h,037h,01dh,013h,012h,081h,011h,0c1h,014h,015h,0ffh,093h,050h	; babe  .P"#7..........P
	defb 00ch,00dh,003h,002h,083h,001h,034h,035h,00fh,015h,093h,050h,037h,01dh,013h,012h	; bace  ......45...P7...
	defb 083h,011h,022h,023h,01fh,015h,093h,050h,051h,052h,053h,054h,083h,050h,014h,020h	; bade  .."#...PQRST.P.
	defb 021h,002h,085h,001h,004h,005h,08bh,050h,055h,056h,057h,058h,083h,050h,014h,030h	; baee  !......PUVWX.P.0
	defb 031h,012h,085h,011h,014h,015h,087h,050h,051h,052h,053h,054h,087h,050h,034h,035h	; bafe  1......PQRST.P45
	defb 014h,015h,085h,050h,034h,035h,087h,050h,055h,056h,057h,058h,087h,050h,022h,023h	; bb0e  ...P45.PUVWX.P"#
	defb 014h,015h,085h,050h,022h,023h,093h,050h,014h,020h,021h,002h,003h,002h,006h,026h	; bb1e  ...P"#.P. !....&
	defb 081h,050h,014h,020h,021h,002h,001h,004h,005h,082h,001h,08bh,050h,014h,030h,031h	; bb2e  .P. !.......P.01
	defb 012h,013h,012h,016h,017h,081h,050h,014h,030h,031h,012h,011h,014h,015h,082h,011h	; bb3e  ......P.01......
	defb 08bh,050h,034h,035h,014h,015h,081h,050h,0c1h,034h,035h,050h,050h,0ffh,050h,034h	; bb4e  .P45...P.45PP.P4
	defb 035h,08eh,050h,022h,023h,014h,015h,081h,050h,0c1h,022h,023h,050h,050h,0ffh,050h	; bb5e  5.P"#...P."#PP.P
	defb 022h,023h,08eh,050h,0c1h,014h,015h,0ffh,081h,050h,0c1h,014h,015h,050h,050h,0ffh	; bb6e  "#.P.....P...PP.
	defb 050h,014h,015h,082h,050h,0ffh	; bb7e

; ----------------------------------------------------------------------
; DATOS mapa_BB84: El mapa de la habitacion 2.19: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xbb84..0xbc10  (140 bytes)
DATA_mapa_BB84:
	defb 0b0h,050h,051h,052h,053h,054h,09bh,050h,055h,056h,057h,058h,08ch,050h,051h,052h	; bb84  .PQRST.PUVWX.PQR
	defb 053h,054h,09bh,050h,055h,056h,057h,058h,08fh,050h,051h,052h,053h,054h,09bh,050h	; bb94  ST.PUVWX.PQRST.P
	defb 055h,056h,057h,058h,0bfh,050h,0bfh,050h,0bfh,050h,0bfh,050h,0bfh,050h,085h,050h	; bba4  UVWX.P.P.P.P.P.P
	defb 004h,005h,082h,001h,004h,005h,082h,001h,004h,005h,093h,050h,014h,015h,082h,011h	; bbb4  ...........P....
	defb 014h,015h,082h,011h,014h,015h,084h,050h,0c1h,059h,05ah,05bh,0ffh,050h,059h,0c1h	; bbc4  .......P.YZ[.PY.
	defb 05bh,059h,05ah,0ffh,059h,034h,035h,082h,050h,034h,035h,082h,050h,034h,035h,083h	; bbd4  [YZ.Y45.P45.P45.
	defb 050h,040h,0c6h,041h,042h,0ffh,041h,022h,023h,082h,050h,022h,023h,082h,050h,022h	; bbe4  P@.AB.A"#.P"#.P"
	defb 023h,083h,050h,044h,0c6h,045h,046h,0ffh,045h,014h,015h,082h,050h,014h,015h,082h	; bbf4  #.PD.EF.E...P...
	defb 050h,014h,015h,083h,050h,048h,0c6h,049h,04ah,0ffh,049h,0ffh	; bc04  P...PH.IJ.I.

; ----------------------------------------------------------------------
; DATOS mapa_BC10: El mapa de la habitacion 2.20: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xbc10..0xbd34  (292 bytes)
DATA_mapa_BC10:
	defb 092h,050h,055h,056h,057h,058h,08fh,050h,051h,052h,053h,054h,095h,050h,051h,052h	; bc10  .PUVWX.PQRST.PQR
	defb 053h,054h,081h,050h,055h,056h,057h,058h,08ah,050h,051h,052h,053h,054h,086h,050h	; bc20  ST.PUVWX.PQRST.P
	defb 055h,056h,057h,058h,090h,050h,055h,056h,057h,058h,0bfh,050h,081h,050h,059h,05ah	; bc30  UVWX.PUVWX.P.PYZ
	defb 05bh,09ch,050h,040h,041h,042h,041h,09bh,050h,044h,045h,046h,045h,09bh,050h,048h	; bc40  [.P@ABA.PDEFE.PH
	defb 049h,04ah,049h,09bh,050h,044h,045h,046h,045h,08dh,050h,004h,005h,083h,001h,002h	; bc50  IJI.PDEFE.P.....
	defb 081h,001h,003h,002h,082h,001h,048h,049h,04ah,049h,08dh,050h,014h,015h,083h,011h	; bc60  ......HIJI.P....
	defb 012h,024h,025h,013h,012h,082h,011h,044h,045h,046h,045h,08dh,050h,034h,035h,084h	; bc70  .$%....DEFE.P45.
	defb 050h,034h,035h,084h,050h,048h,049h,04ah,049h,08dh,050h,022h,023h,084h,050h,022h	; bc80  P45.PHIJI.P"#.P"
	defb 023h,084h,050h,044h,045h,046h,045h,08dh,050h,014h,020h,021h,002h,006h,026h,050h	; bc90  #.PDEFE.P. !..&P
	defb 014h,020h,021h,02bh,02ch,081h,050h,048h,049h,04ah,049h,08dh,050h,014h,030h,031h	; bca0  . !+,.PHIJI.P.01
	defb 012h,016h,017h,050h,014h,030h,031h,02dh,03dh,081h,050h,044h,045h,046h,045h,08dh	; bcb0  ...P.01-=.PDEFE.
	defb 050h,034h,035h,081h,050h,0c1h,034h,035h,050h,0ffh,083h,050h,048h,049h,04ah,049h	; bcc0  P45.P.45P..PHIJI
	defb 0c1h,059h,05ah,05bh,0ffh,059h,05bh,085h,050h,022h,023h,081h,050h,0c1h,022h,023h	; bcd0  .YZ[.Y[.P"#.P."#
	defb 050h,0ffh,083h,050h,044h,045h,046h,045h,0c2h,041h,042h,0ffh,041h,043h,085h,050h	; bce0  P..PDEFE.AB.AC.P
	defb 014h,020h,021h,002h,014h,015h,082h,001h,003h,006h,026h,081h,050h,048h,049h,04ah	; bcf0  . !.......&.PHIJ
	defb 049h,0c2h,045h,046h,0ffh,045h,047h,085h,050h,014h,030h,031h,012h,014h,015h,082h	; bd00  I.EF.EG.P.01....
	defb 011h,013h,016h,017h,081h,050h,044h,045h,046h,045h,0c2h,049h,04ah,0ffh,049h,04bh	; bd10  .....PDEFE.IJ.IK
	defb 085h,050h,034h,035h,081h,050h,0c1h,014h,015h,050h,0ffh,034h,035h,081h,050h,048h	; bd20  .P45.P...P.45.PH
	defb 049h,04ah,049h,0ffh	; bd30

; ----------------------------------------------------------------------
; DATOS mapa_BD34: El mapa de la habitacion 2.21: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xbd34..0xbdea  (182 bytes)
DATA_mapa_BD34:
	defb 088h,050h,051h,052h,053h,054h,09bh,050h,055h,056h,057h,058h,0ach,050h,051h,052h	; bd34  .PQRST.PUVWX.PQR
	defb 053h,054h,090h,050h,051h,052h,053h,054h,086h,050h,055h,056h,057h,058h,090h,050h	; bd44  ST.PQRST.PUVWX.P
	defb 055h,056h,057h,058h,08ch,050h,059h,05ah,05bh,09ch,050h,041h,042h,041h,043h,09bh	; bd54  UVWX.PYZ[.PABAC.
	defb 050h,045h,046h,045h,047h,09bh,050h,049h,04ah,049h,04bh,09bh,050h,045h,046h,045h	; bd64  PEFEG.PIJIK.PEFE
	defb 047h,09bh,050h,049h,04ah,049h,04bh,09bh,050h,045h,046h,045h,047h,09bh,050h,049h	; bd74  G.PIJIK.PEFEG.PI
	defb 04ah,049h,04bh,09bh,050h,045h,046h,045h,047h,09bh,050h,049h,04ah,049h,04bh,09bh	; bd84  JIK.PEFEG.PIJIK.
	defb 050h,045h,046h,045h,047h,09bh,050h,049h,04ah,049h,04bh,09bh,050h,045h,046h,045h	; bd94  PEFEG.PIJIK.PEFE
	defb 047h,09bh,050h,049h,04ah,049h,04bh,087h,050h,004h,005h,082h,001h,004h,005h,082h	; bda4  G.PIJIK.P.......
	defb 001h,004h,005h,082h,001h,004h,005h,082h,001h,045h,046h,045h,047h,087h,050h,014h	; bdb4  .........EFEG.P.
	defb 015h,082h,011h,014h,015h,082h,011h,014h,015h,082h,011h,014h,015h,082h,011h,0c1h	; bdc4  ................
	defb 049h,04ah,0ffh,087h,050h,034h,035h,082h,050h,034h,035h,082h,050h,034h,035h,082h	; bdd4  IJ..P45.P45.P45.
	defb 050h,034h,035h,082h,050h,0ffh	; bde4

; ----------------------------------------------------------------------
; DATOS mapa_BDEA: El mapa de la habitacion 2.22: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xbdea..0xbec1  (215 bytes)
DATA_mapa_BDEA:
	defb 0b1h,050h,051h,052h,053h,054h,09bh,050h,055h,056h,057h,058h,093h,050h,051h,052h	; bdea  .PQRST.PUVWX.PQR
	defb 053h,054h,094h,050h,051h,052h,053h,054h,082h,050h,055h,056h,057h,058h,08dh,050h	; bdfa  ST.PQRST.PUVWX.P
	defb 004h,005h,081h,001h,082h,050h,055h,056h,057h,058h,094h,050h,014h,015h,081h,011h	; be0a  .....PUVWX.P....
	defb 09bh,050h,034h,035h,09dh,050h,022h,023h,09dh,050h,014h,020h,021h,002h,09bh,050h	; be1a  .P45.P"#.P. !..P
	defb 014h,030h,031h,012h,09bh,050h,034h,035h,09dh,050h,022h,023h,099h,050h,004h,005h	; be2a  .01..P45.P"#.P..
	defb 081h,001h,014h,020h,021h,002h,097h,050h,014h,015h,081h,011h,014h,030h,031h,012h	; be3a  ... !..P.....01.
	defb 097h,050h,0c1h,034h,035h,050h,050h,0ffh,097h,050h,0c1h,022h,023h,050h,050h,0ffh	; be4a  .P.45PP..P."#PP.
	defb 097h,050h,034h,035h,081h,050h,014h,020h,021h,002h,097h,050h,022h,023h,081h,050h	; be5a  .P45.P. !..P"#.P
	defb 014h,030h,031h,012h,004h,005h,082h,001h,004h,005h,082h,001h,004h,005h,082h,001h	; be6a  .01.............
	defb 004h,005h,082h,001h,004h,005h,003h,00eh,00fh,015h,081h,050h,034h,035h,081h,050h	; be7a  ...........P45.P
	defb 014h,015h,082h,011h,014h,015h,082h,011h,014h,015h,082h,011h,014h,015h,082h,011h	; be8a  ................
	defb 014h,015h,013h,01eh,01fh,015h,081h,050h,022h,023h,081h,050h,034h,035h,082h,050h	; be9a  .......P"#.P45.P
	defb 034h,035h,082h,050h,034h,035h,082h,050h,034h,035h,082h,050h,0c1h,034h,035h,050h	; beaa  45.P45.P45.P.45P
	defb 050h,0ffh,014h,020h,021h,002h,0ffh	; beba

; ----------------------------------------------------------------------
; DATOS mapa_BEC1: El mapa de la habitacion 2.23: RLE de p01:6D00 (80-BF
;   racha, C0-FE tira hasta FF, FF fin), 32 x 21 losetas
;   0xbec1..0xbfcb  (266 bytes)
DATA_mapa_BEC1:
	defb 084h,050h,055h,056h,057h,058h,0a2h,050h,051h,052h,053h,054h,08ah,050h,051h,052h	; bec1  .PUVWX.PQRST.PQR
	defb 053h,054h,08ch,050h,055h,056h,057h,058h,08ah,050h,055h,056h,057h,058h,096h,050h	; bed1  ST.PUVWX.PUVWX.P
	defb 051h,052h,053h,054h,085h,050h,004h,005h,001h,003h,091h,050h,055h,056h,057h,058h	; bee1  QRST.P.....PUVWX
	defb 085h,050h,014h,015h,011h,013h,09bh,050h,034h,035h,014h,015h,09bh,050h,022h,023h	; bef1  .P.....P45...P"#
	defb 014h,015h,09bh,050h,082h,001h,003h,09bh,050h,082h,011h,013h,09bh,050h,0c1h,014h	; bf01  ...P....P....P..
	defb 015h,0ffh,08bh,050h,0c1h,03bh,03ch,0ffh,08bh,050h,0c1h,014h,015h,0ffh,08bh,050h	; bf11  ...P.;<..P.....P
	defb 0c1h,022h,023h,0ffh,08bh,050h,014h,015h,001h,003h,08bh,050h,0c1h,014h,015h,0ffh	; bf21  ."#..P.....P....
	defb 08bh,050h,014h,015h,011h,013h,08bh,050h,0c1h,014h,015h,0ffh,087h,050h,059h,05ah	; bf31  .P.....P.....PYZ
	defb 05bh,050h,0c1h,014h,015h,0ffh,08bh,050h,0c1h,014h,015h,0ffh,087h,050h,040h,041h	; bf41  [P.....P.....P@A
	defb 042h,041h,0c1h,014h,015h,0ffh,08bh,050h,0c1h,014h,015h,0ffh,087h,050h,044h,045h	; bf51  BA.....P.....PDE
	defb 046h,045h,082h,001h,003h,08bh,050h,0c1h,014h,015h,0ffh,087h,050h,048h,049h,04ah	; bf61  FE....P.....PHIJ
	defb 049h,082h,011h,013h,083h,050h,0c1h,059h,05ah,05bh,0ffh,059h,05bh,0c1h,014h,015h	; bf71  I....P.YZ[.Y[...
	defb 0ffh,087h,050h,044h,045h,046h,045h,0c1h,014h,015h,0ffh,083h,050h,040h,0c2h,041h	; bf81  ..PDEFE.....P@.A
	defb 042h,0ffh,041h,014h,015h,042h,041h,087h,050h,048h,049h,04ah,049h,0c1h,014h,015h	; bf91  B.A..BA.PHIJI...
	defb 0ffh,083h,050h,044h,0c2h,045h,046h,0ffh,045h,014h,015h,046h,045h,087h,050h,044h	; bfa1  ..PD.EF.E..FE.PD
	defb 045h,046h,045h,034h,035h,001h,003h,083h,050h,048h,0c2h,049h,04ah,0ffh,049h,014h	; bfb1  EFE45...PH.IJ.I.
	defb 015h,04ah,049h,087h,050h,048h,049h,04ah,049h,0ffh	; bfc1  .JI.PHIJI.

; ----------------------------------------------------------------------
; DATOS relleno_final: Relleno hasta el final del banco: 53 bytes, solo 00 y
;   FF; nada lo lee
;   0xbfcb..0xc000  (53 bytes)
DATA_relleno_final:
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfcb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfdb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh,0ffh	; bfeb  ................
	defb 0ffh,0ffh,0ffh,0ffh,0ffh	; bffb
