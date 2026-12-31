; ==========================================================================
; MEGAZ MONKEY DO - MSX2 (MONKEYDO, 1989) - BASAM1.OBJ: las ordenes nuevas del BASIC, el motor de sonido y las musicas del titulo y del acto 1
; ==========================================================================
; Generado por tools/mkasm.py a partir del trazado de flujo real.
; Los comentarios provienen de tools/../src/*.notes y estan anclados a
; direccion, de modo que sobreviven a un retrazado.
; ==========================================================================

	org 0x04000


; ----------------------------------------------------------------------
; DATOS cabecera: Sin "AB": no es un cartucho
;   0x4000..0x4004  (4 bytes)

; ----------------------------------------------------------------------
; ===== EL MOTOR DE SONIDO Y LAS NUEVE ORDENES NUEVAS DEL BASIC =====
; Va en el fichero desde 0x9800; el instalador lo copia a 0x4000 de una ranura con memoria y apunta en SLTATR (0xFCC9) que esa pagina sabe
; atender ordenes CALL. Desde ahi, el BASIC le pasa cada _NOMBRE que no conoce.
;
; _SOUT(n)          toca el sonido n: hasta 0x0F son musicas, desde 0x20 ruidos
; _MGSND(n)         0 pausa, 1 sigue, 2 borra el aviso, 3 lo lee en una variable, 4 lo va apagando, 5 lo quita, 6 en adelante lo vuelve a poner
; _PSGINT           busca un chip de FM; _PSGINT(0) se queda con el PSG
; _CLRSD            calla todo
; _FO(colores,n)    apaga los colores marcados, un paso cada n cuadros
; _FI(colores,n)    los enciende igual
; _KING(n,m[,v])    toca la voz grabada n; con un solo numero, la guarda o la trae
; _BIRON            descomprime un dibujo de la VRAM a otro sitio de la VRAM
; _KORON            pinta en la pagina 0 los kanji que se acaban de cargar en la 3
; ----------------------------------------------------------------------
DATA_cabecera:
	defb 000h,000h,000h,000h	; 4000

; ----------------------------------------------------------------------
; DATOS cabecera_call: Quien atiende las ordenes CALL
;   0x4004..0x4006  (2 bytes)
DATA_cabecera_call:
	defw 0401ah	; 4004  -> orden_call

; ----------------------------------------------------------------------
; DATOS cabecera_resto: Ni aparatos ni programa en BASIC
;   0x4006..0x4010  (10 bytes)
DATA_cabecera_resto:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4006  ..........

; ----------------------------------------------------------------------
; DATOS gancho: Lo que se pone en H.TIMI: `rst 30h` a cuadro_vivo de esta
;   ranura (el instalador escribe aqui la ranura) y `ret`
;   0x4010..0x4015  (5 bytes)
DATA_gancho:
	defb 0f7h,000h,01fh,042h,0c9h	; 4010

; ======================================================================
; CODIGO 0x4015..0x404d  (56 bytes)
; ======================================================================


cadena_timi:		; Lo que habia en H.TIMI antes: aqui sigue el gancho
	nop			;4015   ; cinco bytes que se copian de 0xFD9F: con todo a cero, cinco `nop`
	nop			;4016
	nop			;4017
	nop			;4018
	nop			;4019
orden_call:		; Busca en la tabla el nombre que el BASIC deja en PROCNM
	push hl			;401a   ; donde va el BASIC en la linea
	ld de,0404dh		;401b   ; la tabla de nombres
orden_call_401E:
	ld a,(de)			;401e   ; cuantas letras tiene el que toca
	inc de			;401f
	and a			;4020
	jr nz,call_nombre		;4021   ; call_nombre: Un nombre
	pop hl			;4023
	scf			;4024   ; con acarreo, el BASIC da "Syntax error"
	ret			;4025
call_nombre:		; Un nombre
	ld b,a			;4026
	add a,002h		;4027   ; para saltarselo: sus letras y dos bytes de direccion
	ld c,a			;4029
	push de			;402a
	ld hl,0fd89h		;402b   ; PROCNM
call_letra:		; Una letra
	ld a,(de)			;402e
	cp (hl)			;402f
	jp z,call_igual		;4030   ; call_igual: Hasta que se acaben sus letras
call_letra_4033:
	ld b,000h		;4033
	pop hl			;4035
	add hl,bc			;4036
	ex de,hl			;4037
	jp orden_call_401E		;4038   ; la ficha siguiente
call_igual:		; Hasta que se acaben sus letras
	inc de			;403b
	inc hl			;403c
	djnz call_letra		;403d   ; call_letra: Una letra
	ld a,(hl)			;403f
	and a			;4040
	jp nz,call_letra_4033		;4041
	pop hl			;4044
	pop hl			;4045
	ld a,(de)			;4046   ; su rutina va a la pila, y el `ret` salta a ella
	ld c,a			;4047
	inc de			;4048
	ld a,(de)			;4049
	ld b,a			;404a
	push bc			;404b
	ret			;404c

; ----------------------------------------------------------------------
; DATOS ordenes_call: Las nueve ordenes: largo, letras y rutina
;   0x404d..0x408f  (66 bytes)
DATA_ordenes_call:
	defb 004h,053h,04fh,055h,054h,0d7h,040h,005h,04dh,047h,053h,04eh,044h,085h,041h,006h	; 404d  .SOUT.@.MGSND.A.
	defb 050h,053h,047h,049h,04eh,054h,01bh,041h,005h,043h,04ch,052h,053h,044h,014h,041h	; 405d  PSGINT.A.CLRSD.A
	defb 002h,046h,04fh,08fh,040h,002h,046h,049h,096h,040h,004h,04bh,049h,04eh,047h,00eh	; 406d  .FO.@.FI.@.KING.
	defb 045h,005h,042h,049h,052h,04fh,04eh,097h,046h,005h,04bh,04fh,052h,04fh,04eh,01bh	; 407d  E.BIRON.F.KORON.
	defb 048h,000h	; 408d

; ======================================================================
; CODIGO 0x408f..0x40d6  (71 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== FUNDIDOS DE LOS COLORES =====
; Los colores que manda el BASIC estan en la VRAM, en 0x7680 de la pagina 0. Los fundidos trabajan con una copia y solo mandan al VDP: la VRAM
; no cambia, y por eso `COLOR=RESTORE` los trae de vuelta de golpe.
; ----------------------------------------------------------------------
orden_fo:		; _FO(colores,ritmo): fundido a negro
	ld a,001h		;408f   ; 1: apagar
	ld (040d6h),a		;4091   ; el aviso 0x40D6 dice cual de los dos es, porque el resto se comparte
	jr fundido_lee		;4094
orden_fi:		; _FI(colores,ritmo): de negro a los colores
	xor a			;4096   ; 0: encender
	ld (040d6h),a		;4097
fundido_lee:		; Los dos numeros de entre parentesis
	ld a,(hl)			;409a
	cp 028h		;409b
	jr nz,$+107		;409d   ; sin parentesis, "Syntax error"
	inc hl			;409f
	ld ix,0542fh		;40a0   ; FRMQNT del BASIC: un numero de 16 bits en DE
	ld iy,(0fcc0h)		;40a4   ; EXPTBL: la ranura del BASIC, para CALSLT
	call 0001ch		;40a8   ; BIOS CALSLT - Executes inter-slot call
	ld (044d0h),de		;40ab   ; un bit por color: con -1, los dieciseis
	ld a,(hl)			;40af
	inc hl			;40b0
	cp 02ch		;40b1   ; la coma
	jr nz,$+85		;40b3
	ld ix,0521ch		;40b5   ; GETBYT: un numero de 0 a 255
	ld iy,(0fcc0h)		;40b9
	call 0001ch		;40bd   ; BIOS CALSLT - Executes inter-slot call
	ld (044d2h),a		;40c0   ; cuantos cuadros dura cada paso
	inc hl			;40c3   ; salta el parentesis que cierra
	push hl			;40c4   ; guarda por donde va el BASIC
	ld a,(040d6h)		;40c5
	or a			;40c8
	jr nz,fundido_apaga		;40c9   ; 1: fundido a negro
	call enciende		;40cb   ; _FI
	jr fundido_fin		;40ce
fundido_apaga:		; _FO
	call apaga		;40d0
fundido_fin:		; El BASIC sigue detras del parentesis
	pop hl			;40d3   ; donde seguia el BASIC
	and a			;40d4   ; sin acarreo: orden atendida
	ret			;40d5

; ----------------------------------------------------------------------
; DATOS fundido_cual: 1, a negro; 0, de negro a los colores
;   0x40d6..0x40d7  (1 bytes)
DATA_fundido_cual:
	defb 000h	; 40d6

; ======================================================================
; CODIGO 0x40d7..0x42b8  (481 bytes)
; ======================================================================


orden_sout:		; _SOUT(n) o _SOUT(n,voz)
	ld a,(hl)			;40d7
	cp 028h		;40d8   ; hace falta el parentesis
	jr nz,error_sintaxis		;40da   ; error_sintaxis: "Syntax error" del BASIC
	inc hl			;40dc
	ld ix,0521ch		;40dd
	ld iy,(0fcc0h)		;40e1   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;40e5   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	push af			;40e8   ; el numero del sonido
	ld a,(hl)			;40e9
	inc hl			;40ea
	cp 02ch		;40eb   ; hay segundo numero
	jr nz,orden_sout_4100		;40ed
	ld ix,0521ch		;40ef
	ld iy,(0fcc0h)		;40f3   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;40f7   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	push hl			;40fa
	call calla_todo		;40fb   ; calla la musica
	pop hl			;40fe
	inc hl			;40ff   ; pasa el parentesis
orden_sout_4100:
	pop af			;4100
	push hl			;4101
	call pide		;4102   ; y toca la nueva
	pop hl			;4105
	and a			;4106
	ret			;4107
error_sintaxis:		; "Syntax error" del BASIC
	ld ix,04601h		;4108
	ld iy,(0fcc0h)		;410c   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;4110   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	ret			;4113
orden_clrsd:		; _CLRSD
	push hl			;4114
	call calla_todo		;4115   ; calla_todo: Las trece voces paradas y los chips callados
	pop hl			;4118
	and a			;4119
	ret			;411a
orden_psgint:		; _PSGINT o _PSGINT(n)
	ld a,(hl)			;411b
	cp 028h		;411c
	jr nz,psgint_busca		;411e   ; psgint_busca: Sin numero, busca los chips
	inc hl			;4120   ; GETBYT
	ld ix,0521ch		;4121
	ld iy,(0fcc0h)		;4125   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;4129   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	inc hl			;412c
	push hl			;412d
	and a			;412e
	jr z,psgint_prepara		;412f   ; psgint_prepara: Lo deja a punto
	dec a			;4131
	jr z,psgint_mira		;4132   ; psgint_mira: Que chip hay
	ld a,040h		;4134   ; otro numero: sin tambores de FM
	jr psgint_mira		;4136   ; psgint_mira: Que chip hay
psgint_busca:		; Sin numero, busca los chips
	push hl			;4138
	ld a,040h		;4139
psgint_mira:		; Que chip hay
	call busca_chips		;413b   ; busca_chips: MSX-AUDIO o, si no, MSX-MUSIC; con acarreo, ninguno
psgint_prepara:		; Lo deja a punto
	call prepara		;413e   ; prepara: Apunta que chip hay y lo deja en su sitio
	call gancho_puesto		;4141   ; si ya esta el gancho, no se pone otra vez
	jr z,psgint_prepara_4149		;4144
	call pon_gancho		;4146   ; pon_gancho: Guarda el que hubiera y pone el nuestro
psgint_prepara_4149:
	pop hl			;4149
	and a			;414a
	ret			;414b
gancho_puesto:		; Cero si H.TIMI ya es el nuestro
	ld de,04010h		;414c
	ld hl,0fd9fh		;414f   ; 0xFD9F H.TIMI
	ld b,005h		;4152   ; cinco bytes
gancho_mira:		; Uno
	ld a,(de)			;4154
	cp (hl)			;4155
	ret nz			;4156
	inc de			;4157
	inc hl			;4158
	djnz gancho_mira		;4159   ; gancho_mira: Uno
	ret			;415b
pon_gancho:		; Guarda el que hubiera y pone el nuestro
	ld bc,00005h		;415c
	ld hl,0fd9fh		;415f   ; 0xFD9F H.TIMI
	ld de,04015h		;4162
	ldir		;4165
	ld bc,00005h		;4167
	ld hl,04010h		;416a
	ld de,0fd9fh		;416d   ; 0xFD9F H.TIMI
	di			;4170   ; sin interrupciones mientras se escribe
	ldir		;4171
	ei			;4173
	ret			;4174
quita_gancho:		; Repone el que hubiera
	ld bc,00005h		;4175
	ld hl,04015h		;4178
	ld de,0fd9fh		;417b   ; 0xFD9F H.TIMI
	di			;417e
	ldir		;417f
	ei			;4181
	jp calla_voz_5749		;4182   ; y calla todo
orden_mgsnd:		; _MGSND(n)
	ld a,(hl)			;4185
	cp 028h		;4186
	jp nz,error_sintaxis		;4188   ; error_sintaxis: "Syntax error" del BASIC
	inc hl			;418b
	ld ix,0521ch		;418c   ; GETBYT
	ld iy,(0fcc0h)		;4190   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;4194   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	cp 004h		;4197   ; de 0 a 3 van juntos
	jr nc,mgsnd_apaga		;4199   ; mgsnd_apaga: 4: se va apagando
	push af			;419b
	push hl			;419c
	call sonido_elige		;419d   ; sonido_elige: 0 pausa, 1 sigue, 2 borra el aviso, y lo demas lo lee
	pop hl			;41a0
	ld c,a			;41a1
	pop af			;41a2
	cp 003h		;41a3   ; el 3 pide una variable
	jr nz,mgsnd_fin		;41a5   ; mgsnd_fin: Pasa el parentesis
	ld a,(hl)			;41a7
	cp 02ch		;41a8
	jr nz,mgsnd_fin		;41aa   ; mgsnd_fin: Pasa el parentesis
	inc hl			;41ac
	push bc			;41ad
	sub a			;41ae
	ld (0f6a5h),a		;41af   ; SUBFLG a cero: se admiten matrices
	ld ix,05ea4h		;41b2
	ld iy,(0fcc0h)		;41b6   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;41ba   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	pop bc			;41bd
	ld a,c			;41be   ; le deja el aviso del sonido
	ld (de),a			;41bf
	sub a			;41c0
	inc de			;41c1
	ld (de),a			;41c2
mgsnd_fin:		; Pasa el parentesis
	inc hl			;41c3
	and a			;41c4
	ret			;41c5
mgsnd_apaga:		; 4: se va apagando
	cp 004h		;41c6
	jr nz,mgsnd_quita		;41c8   ; mgsnd_quita: 5: fuera el gancho y a callar
	call lee_ritmo		;41ca   ; lee a que ritmo
	jr c,mgsnd_apaga_41D4		;41cd
	push hl			;41cf
	call funde		;41d0   ; funde: Fundido de B voces desde la 0, con rapidez A, hasta C; con el bit 7, hacia arriba
	pop hl			;41d3
mgsnd_apaga_41D4:
	and a			;41d4
	ret			;41d5
mgsnd_quita:		; 5: fuera el gancho y a callar
	inc hl			;41d6
	cp 005h		;41d7
	jr nz,mgsnd_quita_41E7		;41d9
	push hl			;41db
	call gancho_puesto		;41dc   ; gancho_puesto: Cero si H.TIMI ya es el nuestro
	jr nz,mgsnd_quita_41E4		;41df
	call quita_gancho		;41e1   ; quita_gancho: Repone el que hubiera
mgsnd_quita_41E4:
	pop hl			;41e4
	and a			;41e5
	ret			;41e6
mgsnd_quita_41E7:
	push hl			;41e7
	call gancho_puesto		;41e8   ; gancho_puesto: Cero si H.TIMI ya es el nuestro
	jr z,mgsnd_quita_41F0		;41eb
	call pon_gancho		;41ed   ; pon_gancho: Guarda el que hubiera y pone el nuestro
mgsnd_quita_41F0:
	pop hl			;41f0
	and a			;41f1
	ret			;41f2
lee_ritmo:		; Dos numeros mas: el volumen al que se va y cada cuantos cuadros baja
	ld a,(hl)			;41f3
	cp 02ch		;41f4
	jr nz,lee_ritmo_no		;41f6   ; lee_ritmo_no: Con acarreo si falta algo
	inc hl			;41f8
	ld ix,0521ch		;41f9   ; GETBYT
	ld iy,(0fcc0h)		;41fd   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;4201   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	ld a,(hl)			;4204
	cp 02ch		;4205   ; falta el segundo
	jr nz,lee_ritmo_no		;4207   ; lee_ritmo_no: Con acarreo si falta algo
	inc hl			;4209
	push de			;420a
	ld ix,0521ch		;420b   ; GETBYT
	ld iy,(0fcc0h)		;420f   ; 0xFCC0 EXPTBL: la ranura de la BIOS
	call 0001ch		;4213   ; BIOS CALSLT - Executes inter-slot call | CALSLT: a la ROM del BASIC
	inc hl			;4216
	pop de			;4217
	ld c,e			;4218
	ld b,00dh		;4219
	and a			;421b
	ret			;421c
lee_ritmo_no:		; Con acarreo si falta algo
	scf			;421d
	ret			;421e
cuadro_vivo:		; Lo que se ejecuta en cada interrupcion
	call cuadro		;421f   ; cuadro: Las ocho voces y, al final, lo que haya cambiado a los chips
	jp cadena_timi		;4222   ; y sigue la cadena que hubiera

; ----------------------------------------------------------------------
; ===== QUE CHIP HAY =====
; ----------------------------------------------------------------------
busca_chips:		; MSX-AUDIO o, si no, MSX-MUSIC; con acarreo, ninguno
	push af			;4225
	call mira_audio		;4226   ; mira_audio: ¿Hay BIOS ampliada con MSX-AUDIO?
	jr c,busca_music		;4229   ; busca_music: Un MSX-MUSIC
	pop af			;422b
	or 0a0h		;422c   ; con MSX-AUDIO
	ret			;422e
busca_music:		; Un MSX-MUSIC
	call mira_opll		;422f   ; mira_opll: Busca "OPLL" en 401C de cada ranura y luego "APRL" en 4018
	jr c,busca_psg		;4232   ; busca_psg: Solo el PSG
	pop af			;4234
	or 080h		;4235   ; con MSX-MUSIC
	ret			;4237
busca_psg:		; Solo el PSG
	pop af			;4238
	sub a			;4239
	ret			;423a
mira_opll:		; Busca "OPLL" en 401C de cada ranura y luego "APRL" en 4018
	ld ix,042b8h		;423b   ; las ocho letras, para el de dentro del ordenador
	ld hl,04018h		;423f
	ld b,008h		;4242
	call mira_ranuras		;4244   ; mira_ranuras: Las cuatro ranuras y sus subranuras
	scf			;4247
	ccf			;4248
	ei			;4249
	ret z			;424a
	ld ix,042bch		;424b   ; solo las cuatro ultimas, para un cartucho
	ld hl,0401ch		;424f
	ld b,004h		;4252
	call mira_ranuras		;4254   ; mira_ranuras: Las cuatro ranuras y sus subranuras
	scf			;4257
	ei			;4258
	ret nz			;4259
	ld hl,07ff6h		;425a   ; en un cartucho hay que abrirle los puertos
	ld e,001h		;425d
	call 00014h		;425f   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT
	or 0ffh		;4262
mira_fin:		; Con acarreo si no esta
	ei			;4264
	ret			;4265
mira_ranuras:		; Las cuatro ranuras y sus subranuras
	ld de,0fcc1h		;4266   ; 0xFCC1 EXPTBL
	ld c,000h		;4269
mira_ranura:		; Una
	ld a,(de)			;426b
	and a			;426c
	jp m,mira_subranuras		;426d   ; esta ampliada
	ld a,c			;4270
	call mira_otra_429C		;4271
	ret z			;4274
	jr mira_otra		;4275   ; mira_otra: La siguiente
mira_subranuras:		; Sus cuatro subranuras
	ld a,c			;4277
	or 080h		;4278
	call mira_otra_429C		;427a
	ret z			;427d
	ld a,c			;427e
	or 084h		;427f   ; subranura 1
	call mira_otra_429C		;4281
	ret z			;4284
	ld a,c			;4285
	or 088h		;4286   ; subranura 2
	call mira_otra_429C		;4288
	ret z			;428b
	ld a,c			;428c
	or 08ch		;428d   ; subranura 3
	call mira_otra_429C		;428f
	ret z			;4292
mira_otra:		; La siguiente
	inc de			;4293
	inc c			;4294
	ld a,c			;4295
	cp 004h		;4296
	jr nz,mira_ranura		;4298   ; mira_ranura: Una
	and a			;429a
	ret			;429b
mira_otra_429C:
	push bc			;429c
	push de			;429d
	push hl			;429e
	push ix		;429f
compara_letra:		; Una
	ld c,a			;42a1
	push bc			;42a2
	call 0000ch		;42a3   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	pop bc			;42a6
	cp (ix+000h)		;42a7   ; +0x00 que suena
	jr nz,compara_fin		;42aa   ; compara_fin: Cero si son iguales
	inc hl			;42ac
	inc ix		;42ad
	ld a,c			;42af
	djnz compara_letra		;42b0   ; compara_letra: Una
compara_fin:		; Cero si son iguales
	pop ix		;42b2
	pop hl			;42b4
	pop de			;42b5
	pop bc			;42b6
	ret			;42b7

; ----------------------------------------------------------------------
; DATOS letras_fm: "APRL" y "OPLL": asi se reconoce un MSX-MUSIC
;   0x42b8..0x42c0  (8 bytes)
DATA_letras_fm:
	defb 041h,050h,052h,04ch,04fh,050h,04ch,04ch	; 42b8  APRLOPLL

; ======================================================================
; CODIGO 0x42c0..0x44b0  (496 bytes)
; ======================================================================


mira_audio:		; ¿Hay BIOS ampliada con MSX-AUDIO?
	ld a,(0fb20h)		;42c0   ; 0xFB20 HOKVLD: si hay BIOS ampliada
	and 001h		;42c3
	scf			;42c5
	ret z			;42c6   ; sin BIOS ampliada, no
	ld hl,(0fd9ah)		;42c7   ; 0xFD9A H.KEYI
	ld a,(0fd9fh)		;42ca   ; los ganchos, a `ret` mientras tanto
	ld h,a			;42cd
	ld a,0c9h		;42ce
	ld (0fd9ah),a		;42d0   ; 0xFD9A H.KEYI
	ld (0fd9fh),a		;42d3   ; 0xFD9F H.TIMI
	push hl			;42d6
	push hl			;42d7
	push hl			;42d8
	ld hl,00000h		;42d9
	add hl,sp			;42dc   ; la direccion de la pila
	push hl			;42dd
	ld a,h			;42de   ; en que ventana cae
	rlca			;42df
	rlca			;42e0
	and 003h		;42e1
	ld d,a			;42e3
	ld e,a			;42e4
	call 00138h		;42e5   ; BIOS RSLREG - Reads the primary slot register | RSLREG
audio_ranura:		; Que ranura hay en ella
	dec d			;42e8
	jp m,audio_ranura2		;42e9   ; audio_ranura2: La primaria
	rrca			;42ec
	rrca			;42ed
	jr audio_ranura		;42ee   ; audio_ranura: Que ranura hay en ella
audio_ranura2:		; La primaria
	and 003h		;42f0   ; la ranura de la ventana
	ld c,a			;42f2
	ld b,000h		;42f3
	ld hl,0fcc1h		;42f5   ; 0xFCC1 EXPTBL
	add hl,bc			;42f8
	ld a,(hl)			;42f9
	and 080h		;42fa
	or c			;42fc   ; bit 7: ampliada
	ld c,a			;42fd
	inc hl			;42fe
	inc hl			;42ff
	inc hl			;4300
	inc hl			;4301
	ld a,(hl)			;4302   ; la copia del registro de subranuras
audio_sub:		; Y la secundaria
	dec e			;4303
	jp m,audio_llama		;4304   ; audio_llama: Aparato 0x0A, funcion 0: deja una lista en la pila
	rrca			;4307
	rrca			;4308
	jr audio_sub		;4309   ; audio_sub: Y la secundaria
audio_llama:		; Aparato 0x0A, funcion 0: deja una lista en la pila
	rlca			;430b
	rlca			;430c
	and 00ch		;430d
	or c			;430f
	ld b,a			;4310
	pop hl			;4311
	push hl			;4312
	ld d,00ah		;4313
	ld e,000h		;4315   ; dispositivo MSX-AUDIO
	call 0ffcah		;4317
	pop de			;431a
	ex de,hl			;431b
	and a			;431c
	sbc hl,de		;431d   ; ¿ha escrito algo?
	pop hl			;431f
	pop hl			;4320
	pop hl			;4321
	ld a,l			;4322   ; los ganchos, como estaban
	ld (0fd9ah),a		;4323   ; 0xFD9A H.KEYI
	ld a,h			;4326
	ld (0fd9fh),a		;4327   ; 0xFD9F H.TIMI
	ccf			;432a   ; con acarreo si no ha escrito nada
	ret			;432b
entra_fo:		; Dos saltos fijos, para llamar a los fundidos desde codigo maquina. Ningun programa del disco lo hace
	jp apaga		;432c
entra_fi:		; El de encender
	jp enciende		;432f
apaga:		; Siete pasos: a cada uno, un punto menos de rojo, de azul y de verde
	call colores_lee		;4332   ; los colores de la VRAM, a la copia de 0x44B0
	ld a,007h		;4335   ; siete pasos: cada componente va de 0 a 7
	ld (044d4h),a		;4337
	di			;433a   ; nada de interrupciones mientras se cambia el gancho
	ld hl,0fd9fh		;433b   ; H.TIMI, el gancho de cada cuadro
	ld de,fundido_cadena		;433e   ; lo que habia se guarda detras del codigo propio, para seguir la cadena
	ld bc,00005h		;4341
	ldir		;4344
	ld a,0c3h		;4346   ; 0xC3: `jp`
	ld (0fd9fh),a		;4348
	ld hl,apaga_cuadro		;434b   ; a apaga_cuadro
	ld (0fda0h),hl		;434e
	ei			;4351
apaga_espera:		; Espera a que el gancho acabe
	ld a,(044d4h)		;4352   ; la cuenta de pasos
	cp 0ffh		;4355   ; 0xFF: ya bajo de cero, ocho veces en total
	jr nz,apaga_espera		;4357
fundido_quita:		; Devuelve el gancho que habia
	di			;4359
	ld hl,fundido_cadena		;435a   ; los cinco bytes guardados
	ld de,0fd9fh		;435d
	ld bc,00005h		;4360
	ldir		;4363
	ei			;4365
	ret			;4366
apaga_cuadro:		; En cada cuadro, desde H.TIMI
	push af			;4367   ; guarda todos los registros, tambien AF' y no los otros tres
	push bc			;4368
	push de			;4369
	push hl			;436a
	push ix		;436b
	push iy		;436d
	ex af,af'			;436f
	push af			;4370
	ld ix,044d2h		;4371   ; el ritmo y su cuenta, 0x44D2 y 0x44D3
	ld a,(ix+000h)		;4375
	inc (ix+001h)		;4378   ; un cuadro mas
	cp (ix+001h)		;437b
	jr nz,fundido_sigue		;437e   ; aun no toca
	ld (ix+001h),000h		;4380   ; la cuenta, a cero
	ld hl,044d4h		;4384   ; un paso menos por dar
	dec (hl)			;4387
	call oscurece		;4388   ; la copia baja un punto
	call colores_manda		;438b   ; y al VDP
fundido_sigue:		; Repone los registros y sigue la cadena
	pop af			;438e   ; el otro AF, que se guardo el ultimo
	ex af,af'			;438f
	pop iy		;4390
	pop ix		;4392
	pop hl			;4394   ; y los demas, al reves de como entraron
	pop de			;4395
	pop bc			;4396
	pop af			;4397
fundido_cadena:		; Los cinco bytes que habia en H.TIMI se copian aqui encima
	nop			;4398   ; cinco huecos: el ultimo de los que habia es siempre un `ret`
	nop			;4399
	nop			;439a
	nop			;439b
	nop			;439c
enciende:		; Prepara los ocho tonos en la VRAM y luego los pasa al reves
	call colores_lee		;439d   ; los colores de la VRAM, a la copia
	ld de,07000h		;43a0   ; 0x7000 de la pagina 0: por debajo de la linea 212, donde no se ve
	ld b,008h		;43a3   ; ocho juegos de colores, del entero al negro
enciende_juego:		; Guarda un juego y oscurece la copia
	push bc			;43a5
	push de			;43a6
	ld bc,00020h		;43a7   ; 32 bytes: dos por color
	ld hl,044b0h		;43aa
	call 0005ch		;43ad   ; BIOS LDIRVM - Block transfers to VRAM from memory
	call oscurece		;43b0   ; un punto menos
	pop de			;43b3
	ld hl,00020h		;43b4   ; el siguiente, 32 bytes mas alla
	add hl,de			;43b7
	ex de,hl			;43b8
	pop bc			;43b9
	djnz enciende_juego		;43ba
	ld a,008h		;43bc   ; ocho pasos
	ld (044d4h),a		;43be
	di			;43c1
	ld hl,0fd9fh		;43c2   ; el gancho, como en el otro fundido
	ld de,fundido_cadena		;43c5
	ld bc,00005h		;43c8
	ldir		;43cb
	ld a,0c3h		;43cd
	ld (0fd9fh),a		;43cf
	ld hl,enciende_cuadro		;43d2   ; a enciende_cuadro
	ld (0fda0h),hl		;43d5
	ei			;43d8
enciende_espera:		; Espera a que el gancho llegue a cero
	ld a,(044d4h)		;43d9
	or a			;43dc
	jr nz,enciende_espera		;43dd
	jp fundido_quita		;43df   ; quita el gancho y vuelve al BASIC
enciende_cuadro:		; En cada cuadro, desde H.TIMI
	push af			;43e2
	push bc			;43e3
	push de			;43e4
	push hl			;43e5
	push ix		;43e6
	push iy		;43e8
	ex af,af'			;43ea
	push af			;43eb
	ld ix,044d2h		;43ec   ; el ritmo y su cuenta, 0x44D2 y 0x44D3
	ld a,(ix+000h)		;43f0
	inc (ix+001h)		;43f3
	cp (ix+001h)		;43f6
	jr nz,fundido_sigue		;43f9   ; aun no toca
	ld (ix+001h),000h		;43fb
	ld hl,044d4h		;43ff   ; el juego que toca: 8, 7, 6...
	ld a,(hl)			;4402
	dec (hl)			;4403   ; al llegar a cero, enciende_espera acaba
	add a,a			;4404   ; por 32
	add a,a			;4405
	add a,a			;4406
	add a,a			;4407
	ld l,a			;4408
	ld h,000h		;4409
	add hl,hl			;440b
	ld de,06fe0h		;440c   ; 0x7000 menos un juego, porque la cuenta va de 8 a 1
	add hl,de			;440f
	ld de,044b0h		;4410   ; a la copia
	ld bc,00020h		;4413
	call 00059h		;4416   ; BIOS LDIRMV - Block transfers to memory from VRAM
	call colores_manda		;4419   ; al VDP, y a seguir la cadena
	jp fundido_sigue		;441c
colores_lee:		; Los colores del BASIC, de la VRAM a la copia
	ld hl,07680h		;441f   ; 0x7680 de la pagina 0: donde los lee `COLOR=RESTORE`
	ld de,044b0h		;4422
	ld bc,00020h		;4425   ; 32 bytes, dos por color
	jp 00059h		;4428   ; BIOS LDIRMV - Block transfers to memory from VRAM
colores_manda:		; Los 16 colores de la copia, al VDP
	ld iy,044b0h		;442b
	ld b,010h		;442f   ; dieciseis
colores_uno:		; Un color
	push bc			;4431
	ld a,010h		;4432   ; su numero: 16 menos los que faltan
	sub b			;4434
	ld d,a			;4435
	ld a,(iy+000h)		;4436   ; rojo y azul
	ld e,(iy+001h)		;4439   ; verde
	call color_al_vdp		;443c
	inc iy		;443f   ; el siguiente
	inc iy		;4441
	pop bc			;4443
	djnz colores_uno		;4444   ; al acabar los 16 cae en el envio y repite el ultimo; no hace nada malo
color_al_vdp:		; Un color: el numero, a R#16, y sus dos bytes al puerto 0x9A
	ld bc,(00007h)		;4446   ; el puerto de escribir la VRAM, de la BIOS
	inc c			;444a   ; el de los registros
	di			;444b
	out (c),d		;444c   ; el numero del color
	ex af,af'			;444e
	ld a,090h		;444f   ; R#16 con el bit 7: escribir en un registro
	out (c),a		;4451
	inc c			;4453   ; el puerto de los colores
	ex af,af'			;4454
	out (c),a		;4455   ; rojo y azul
	out (c),e		;4457   ; verde
	ei			;4459
	ret			;445a
oscurece:		; Un punto menos a los colores marcados
	push de			;445b
	push ix		;445c
	push bc			;445e
	push af			;445f
	ld de,(044d0h)		;4460   ; un bit por color
	ld ix,044b0h		;4464
	ld b,010h		;4468   ; dieciseis
oscurece_uno:		; Mira su bit
	rr d		;446a
	rr e		;446c   ; el bit sale por el acarreo; el de menos peso es el color 0
	jr c,oscurece_rojo		;446e
	inc ix		;4470   ; sin marcar: solo avanza
	jr oscurece_sig		;4472
oscurece_rojo:		; El rojo, en la mitad alta
	ld a,(ix+000h)		;4474
	and 0f0h		;4477
	or a			;4479   ; ya en cero, ahi se queda
	jr z,oscurece_azul		;447a
	sub 010h		;447c
oscurece_azul:		; El azul, en la baja
	ld c,a			;447e
	ld a,(ix+000h)		;447f   ; el byte otra vez
	and 00fh		;4482
	or a			;4484
	jr z,oscurece_junta		;4485
	dec a			;4487
oscurece_junta:		; Los dos, juntos otra vez
	add a,c			;4488
	ld (ix+000h),a		;4489   ; las dos mitades, en un byte
	inc ix		;448c   ; el segundo byte: el verde
	ld a,(ix+000h)		;448e
	and 0f0h		;4491   ; la mitad alta no se usa, pero la cuenta es la misma
	or a			;4493
	jr z,oscurece_verde		;4494
	sub 010h		;4496
oscurece_verde:		; El verde
	ld c,a			;4498
	ld a,(ix+000h)		;4499   ; la mitad baja
	and 00fh		;449c
	or a			;449e
	jr z,oscurece_pon		;449f
	dec a			;44a1
oscurece_pon:		; Lo apunta
	add a,c			;44a2
	ld (ix+000h),a		;44a3
oscurece_sig:		; El siguiente color
	inc ix		;44a6
	djnz oscurece_uno		;44a8   ; los dieciseis
	pop af			;44aa   ; la cuenta de los colores
	pop bc			;44ab
	pop ix		;44ac   ; lo que traia quien llama
	pop de			;44ae
	ret			;44af

; ----------------------------------------------------------------------
; DATOS colores_copia: La copia de los 16 colores con la que trabajan los
;   fundidos
;   0x44b0..0x44d0  (32 bytes)
DATA_colores_copia:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44b0  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44c0  ................

; ----------------------------------------------------------------------
; DATOS fundido_mascara: Que colores se funden, un bit cada uno
;   0x44d0..0x44d2  (2 bytes)
DATA_fundido_mascara:
	defb 000h,000h	; 44d0

; ----------------------------------------------------------------------
; DATOS fundido_ritmo: Cada cuantos cuadros da un paso, y la cuenta
;   0x44d2..0x44d4  (2 bytes)
DATA_fundido_ritmo:
	defb 000h,000h	; 44d2

; ----------------------------------------------------------------------
; DATOS fundido_pasos: Los pasos que quedan
;   0x44d4..0x44d5  (1 bytes)
DATA_fundido_pasos:
	defb 000h	; 44d4

; ----------------------------------------------------------------------
; DATOS king_cuentas: Las muestras de la voz: donde empieza y acaba lo que se
;   repite, y cuantas hay en cada trozo
;   0x44d5..0x44e1  (12 bytes)
DATA_king_cuentas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 44d5  ............

; ----------------------------------------------------------------------
; DATOS king_veces: Las repeticiones que quedan
;   0x44e1..0x44e3  (2 bytes)
DATA_king_veces:
	defb 000h,000h	; 44e1

; ----------------------------------------------------------------------
; DATOS king_ritmo: La espera entre muestras. Los dos de detras no se usan
;   0x44e3..0x44e6  (3 bytes)
DATA_king_ritmo:
	defb 001h,000h,000h	; 44e3

; ----------------------------------------------------------------------
; DATOS king_donde: Donde empieza y donde acaba la voz en la memoria
;   0x44e6..0x44ea  (4 bytes)
DATA_king_donde:
	defb 000h,000h,000h,000h	; 44e6

; ----------------------------------------------------------------------
; DATOS king_cual: El primer numero de la orden
;   0x44ea..0x44eb  (1 bytes)
DATA_king_cual:
	defb 000h	; 44ea

; ----------------------------------------------------------------------
; DATOS vdp_puertos: El puerto de leer la VRAM y el de escribirla, apuntados
;   antes de quitar la BIOS
;   0x44eb..0x44ed  (2 bytes)
DATA_vdp_puertos:
	defb 000h,000h	; 44eb

; ----------------------------------------------------------------------
; DATOS vram_alta: Los bits altos de la direccion de la VRAM, para R#14
;   0x44ed..0x44ee  (1 bytes)
DATA_vram_alta:
	defb 000h	; 44ed

; ----------------------------------------------------------------------
; DATOS king_volumenes: La pareja de volumenes, canales A y B, de cada uno de
;   los 16 valores
;   0x44ee..0x450e  (32 bytes)
DATA_king_volumenes:
	defb 000h,000h,004h,004h,007h,004h,007h,006h,008h,007h,009h,008h,00ah,009h,00bh,00ah	; 44ee  ................
	defb 00ch,00bh,00ch,00ch,00dh,00ch,00dh,00dh,00eh,00dh,00eh,00eh,00fh,00eh,00fh,00fh	; 44fe  ................

; ======================================================================
; CODIGO 0x450e..0x4691  (387 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS VOCES GRABADAS =====
; Un .PCM trae cuatro bits por muestra. Las toca el Z80 a pulso, con las interrupciones cerradas: cada muestra es una pareja de volumenes
; de los canales A y B del PSG, que sumados dan algo mas fino que los 16 escalones de uno solo. Mientras habla, no se mueve nada mas.
; ----------------------------------------------------------------------
orden_king:		; _KING(n,veces[,espera]) toca; _KING(n) mueve
	ld a,(hl)			;450e
	cp 028h		;450f
	jp nz,error_sintaxis		;4511   ; "Syntax error"
	inc hl			;4514
	call basic_byte		;4515   ; el primer numero: que voz, o que movimiento
	ld (044eah),a		;4518
	ld a,(hl)			;451b
	inc hl			;451c
	cp 02ch		;451d
	jp nz,king_mueve		;451f   ; sin coma es la otra orden
	call basic_byte		;4522
	ld (044e1h),a		;4525   ; cuantas veces mas repite el trozo del medio
	ld a,001h		;4528   ; la espera entre muestras, 1 si no se dice
	ld (044e3h),a		;452a
	ld a,(hl)			;452d
	inc hl			;452e
	cp 029h		;452f
	call nz,king_espera_lee		;4531   ; si no cierra ya, hay un tercer numero
	push hl			;4534
	call pagina0_memoria		;4535   ; memoria en la pagina 0, donde esta la BIOS: ahi se deja la voz
	call king_toca		;4538   ; y la toca
king_fin:		; Vuelve la BIOS y sigue el BASIC
	call pagina0_bios		;453b
	ei			;453e
	pop hl			;453f
	and a			;4540
	ret			;4541
king_espera_lee:		; La espera, si la dan: cuanta mas, mas lenta y mas grave la voz
	call basic_byte		;4542
	ld (044e3h),a		;4545
	inc hl			;4548
	ret			;4549
king_espera:		; Un ratito entre muestra y muestra
	ld a,(044e3h)		;454a
king_espera_bucle:		; A golpes de catorce ciclos
	dec a			;454d
	jp nz,king_espera_bucle		;454e
	ret			;4551
pagina0_memoria:		; Pone memoria en la pagina 0, donde esta la BIOS
	ld a,(00006h)		;4552   ; los puertos del VDP, que estan apuntados en la BIOS y ahora dejaran de verse
	ld (044ebh),a		;4555
	ld a,(00007h)		;4558
	ld (044ech),a		;455b
	ld a,(0f341h)		;455e   ; RAMAD0: la ranura de la memoria de la pagina 0, que apunta el disco
	jr pagina0_pon		;4561
pagina0_bios:		; Pone la BIOS en la pagina 0
	ld a,(0fcc1h)		;4563   ; EXPTBL: la ranura de la BIOS
pagina0_pon:		; Pone la ranura A en la pagina 0, sin pasar por la BIOS
	di			;4566
	bit 7,a		;4567   ; bit 7: ampliada, hay que elegir subranura
	jr z,pagina0_primaria		;4569
	push af			;456b
	and 00ch		;456c   ; la subranura
	srl a		;456e
	srl a		;4570
	ld b,a			;4572
	ld a,(0ffffh)		;4573   ; el registro de subranuras se lee al reves
	cpl			;4576
	and 0fch		;4577   ; solo cambia la pagina 0
	or b			;4579
	ld (0ffffh),a		;457a   ; se escribe el de la ranura que este en la pagina 3; vale si la memoria es la misma
	pop af			;457d
pagina0_primaria:		; La ranura
	and 003h		;457e
	ld b,a			;4580
	in a,(0a8h)		;4581   ; el registro de ranuras
	and 0fch		;4583
	or b			;4585
	out (0a8h),a		;4586
	ret			;4588
king_toca:		; Toca la voz, con el trozo del medio repetido
	call king_psg		;4589   ; el PSG, limpio
	ld a,(044eah)		;458c   ; el numero de la voz
	add a,a			;458f
	ld l,a			;4590   ; en 0x0100 hay dos bytes por voz: donde empieza
	ld h,001h		;4591
	ld e,(hl)			;4593
	inc hl			;4594
	ld d,(hl)			;4595   ; estan contados desde el principio del fichero, que se carga en 0x0100
	inc d			;4596
	inc hl			;4597   ; y el siguiente es donde acaba
	ld c,(hl)			;4598
	inc hl			;4599
	ld b,(hl)			;459a
	inc b			;459b
	ld (044e6h),de		;459c   ; donde empieza
	ld (044e8h),bc		;45a0   ; donde acaba: se apunta y no se usa
	ld hl,(044e6h)		;45a4
	ld e,(hl)			;45a7   ; seis bytes: donde empieza lo que se repite, donde acaba y cuantas muestras hay
	inc hl			;45a8
	ld d,(hl)			;45a9
	inc hl			;45aa
	ld c,(hl)			;45ab
	inc hl			;45ac
	ld b,(hl)			;45ad
	ld (044d5h),de		;45ae   ; en que muestra empieza lo que se repite
	ld (044d7h),bc		;45b2   ; y en cual acaba
	inc hl			;45b6
	ld c,(hl)			;45b7
	inc hl			;45b8
	ld b,(hl)			;45b9
	ld (044ddh),bc		;45ba   ; el total
	ld a,(044e1h)		;45be
	ld (044e2h),a		;45c1   ; las repeticiones que quedan
	or a			;45c4   ; si no piden repetir, de un tiron
	jr z,king_seguida		;45c5
	ld hl,(044d5h)		;45c7
	ld de,(044d7h)		;45ca
	or a			;45ce
	sbc hl,de		;45cf
	jr z,king_seguida		;45d1   ; ni si el trozo mide cero
	ld hl,(044ddh)		;45d3
	ld de,(044d5h)		;45d6
	or a			;45da
	sbc hl,de		;45db
	ld (044d9h),hl		;45dd   ; cuantas quedan desde el trozo hasta el final
	ld hl,(044d7h)		;45e0
	or a			;45e3
	sbc hl,de		;45e4
	ld (044dbh),hl		;45e6   ; cuantas mide el trozo
	ld hl,(044d5h)		;45e9
	srl h		;45ec   ; dos muestras por byte
	rr l		;45ee
	ld bc,(044e6h)		;45f0
	add hl,bc			;45f4
	ld (044dfh),hl		;45f5   ; el byte donde empieza el trozo, contado desde la cabecera
	ld hl,(044e6h)		;45f8
	ld bc,(044d7h)		;45fb   ; la primera vuelta, desde el principio hasta donde acaba el trozo
	jr king_muestra		;45ff
king_seguida:		; Sin repetir nada
	xor a			;4601
	ld (044e1h),a		;4602
	ld hl,(044e6h)		;4605   ; las muestras, desde la propia cabecera: las doce primeras son sus seis bytes
	ld bc,(044ddh)		;4608
king_muestra:		; Cuatro bits
	bit 0,c		;460c   ; los pares, en la mitad alta: BC baja, asi que decide si es la primera o la segunda
	ld a,(hl)			;460e
	jr nz,king_volumen		;460f
	rrca			;4611
	rrca			;4612
	rrca			;4613
	rrca			;4614
king_volumen:		; Del valor a la pareja de volumenes
	and 00fh		;4615
	push hl			;4617
	add a,a			;4618
	ld e,a			;4619
	ld d,000h		;461a
	ld hl,044eeh		;461c   ; 16 parejas
	add hl,de			;461f
	ld a,008h		;4620   ; el registro 8 del PSG: volumen del canal A
	out (0a0h),a		;4622
	ld a,(hl)			;4624
	out (0a1h),a		;4625
	inc hl			;4627
	ld a,009h		;4628   ; el 9: el del B
	out (0a0h),a		;462a
	ld a,(hl)			;462c
	out (0a1h),a		;462d
	pop hl			;462f
	call king_espera		;4630   ; el ratito
	dec bc			;4633
	bit 0,c		;4634   ; cada dos, un byte
	jr nz,king_quedan		;4636
	inc hl			;4638
king_quedan:		; Mientras queden
	ld a,c			;4639
	or b			;463a
	jp nz,king_muestra		;463b
	ld a,(044e1h)		;463e   ; queda trozo que repetir?
	or a			;4641
	jr z,king_acaba		;4642
	ld a,(044e2h)		;4644
	dec a			;4647
	ld (044e2h),a		;4648   ; una vuelta menos
	jr z,king_ultima		;464b
	ld bc,(044dbh)		;464d   ; otra vez el trozo
	ld hl,(044dfh)		;4651
	jp king_muestra		;4654
king_ultima:		; Y del trozo hasta el final
	ld (044e1h),a		;4657   ; para acabar a la siguiente
	ld bc,(044d9h)		;465a
	ld hl,(044dfh)		;465e
	jp king_muestra		;4661
king_acaba:		; Ya esta dicha
	ret			;4664
king_psg:		; Todos los registros del PSG a cero y los canales cerrados
	di			;4665
	ld b,00bh		;4666   ; once registros
king_psg_uno:		; Del 0 al 10
	ld a,00bh		;4668
	sub b			;466a
	out (0a0h),a		;466b
	xor a			;466d
	out (0a1h),a		;466e
	djnz king_psg_uno		;4670
	ld a,007h		;4672   ; el mezclador
	out (0a0h),a		;4674
	ld a,0b8h		;4676   ; los tres tonos abiertos y el ruido cerrado; con el periodo a cero, lo que se oye es el volumen
	out (0a1h),a		;4678
	ret			;467a
basic_byte:		; Un numero de 0 a 255 del BASIC, en A
	ld ix,0521ch		;467b   ; GETBYT
	ld iy,(0fcc0h)		;467f
	jp 0001ch		;4683   ; BIOS CALSLT - Executes inter-slot call
basic_palabra:		; Un numero de 16 bits del BASIC, en DE
	ld ix,0542fh		;4686   ; FRMQNT
	ld iy,(0fcc0h)		;468a
	jp 0001ch		;468e   ; BIOS CALSLT - Executes inter-slot call

; ----------------------------------------------------------------------
; DATOS biron_desde_hasta: De donde (pagina y direccion) y a donde
;   0x4691..0x4697  (6 bytes)
DATA_biron_desde_hasta:
	defb 000h,000h,000h,000h,000h,000h	; 4691

; ======================================================================
; CODIGO 0x4697..0x4d32  (1691 bytes)
; ======================================================================


orden_biron:		; _BIRON(pagina,donde,pagina,a donde): descomprime un dibujo de la VRAM en otro sitio de la VRAM
	ld a,(hl)			;4697
	cp 028h		;4698   ; hace falta el parentesis
	jp nz,error_sintaxis		;469a   ; error_sintaxis: "Syntax error" del BASIC
	inc hl			;469d
	call basic_byte		;469e   ; en que pagina esta el dibujo comprimido
	ld (04691h),a		;46a1   ; 0x4691 pagina del dibujo comprimido
	ld a,(hl)			;46a4
	inc hl			;46a5
	cp 02ch		;46a6
	jp nz,error_sintaxis		;46a8   ; error_sintaxis: "Syntax error" del BASIC
	call basic_palabra		;46ab   ; y desde donde
	ld (04692h),de		;46ae   ; 0x4692 y su direccion
	ld a,(hl)			;46b2
	inc hl			;46b3
	cp 02ch		;46b4
	jp nz,error_sintaxis		;46b6   ; error_sintaxis: "Syntax error" del BASIC
	call basic_byte		;46b9   ; a que pagina va
	ld (04694h),a		;46bc   ; 0x4694 pagina de destino
	ld a,(hl)			;46bf
	inc hl			;46c0
	cp 02ch		;46c1
	jp nz,error_sintaxis		;46c3   ; error_sintaxis: "Syntax error" del BASIC
	call basic_palabra		;46c6   ; y a que punto de ella
	inc hl			;46c9
	push hl			;46ca
	ld (04695h),de		;46cb   ; 0x4695 y su direccion
	ld ix,04691h		;46cf   ; 0x4691 pagina del dibujo comprimido
	call biron_sitio		;46d3   ; biron_sitio: Pagina y direccion, como las quiere el VDP: los tres bits altos van aparte
	ld ix,04694h		;46d6   ; 0x4694 pagina de destino
	call biron_sitio		;46da   ; biron_sitio: Pagina y direccion, como las quiere el VDP: los tres bits altos van aparte
	call pagina0_memoria		;46dd   ; pagina0_memoria: Pone memoria en la pagina 0, donde esta la BIOS
	ld hl,01000h		;46e0   ; el bufer: 0x1000 de la memoria, 8 KB
	call biron_todo		;46e3   ; biron_todo: Trae los primeros 8 KB comprimidos y empieza
	jp king_fin		;46e6   ; vuelve la BIOS y sigue el BASIC
biron_sitio:		; Pagina y direccion, como las quiere el VDP: los tres bits altos van aparte
	ld a,(ix+000h)		;46e9   ; +0x00 que suena
	ld l,(ix+001h)		;46ec   ; +0x01 volumen
	ld h,(ix+002h)		;46ef   ; +0x02 envolvente
	or a			;46f2
	ret z			;46f3
	cp 001h		;46f4
	jr z,biron_pagina1		;46f6   ; biron_pagina1: La pagina 1 empieza en 0x8000
	ld (ix+000h),004h		;46f8   ; las paginas 2 y 3 empiezan en 0x10000
	cp 002h		;46fc
	ret z			;46fe
	jr biron_suma		;46ff   ; biron_suma: La mitad de arriba
biron_pagina1:		; La pagina 1 empieza en 0x8000
	ld (ix+000h),000h		;4701   ; +0x00 que suena
biron_suma:		; La mitad de arriba
	ld de,08000h		;4705
	add hl,de			;4708
	ld (ix+001h),l		;4709   ; +0x01 volumen
	ld (ix+002h),h		;470c   ; +0x02 envolvente
	ret			;470f
biron_todo:		; Trae los primeros 8 KB comprimidos y empieza
	push hl			;4710
	push de			;4711
	ld hl,(04692h)		;4712   ; 0x4692 y su direccion
	ld a,(04691h)		;4715   ; 0x4691 pagina del dibujo comprimido
	ld (044edh),a		;4718   ; 0x44ED los bits altos de la direccion
	ld de,01000h		;471b
	ld bc,02100h		;471e   ; 8 KB y 256 bytes de propina: asi una pareja no se parte
	call de_la_vram		;4721   ; vram_a_memoria: Lee BC bytes de la VRAM
	pop de			;4724
	pop hl			;4725
	ex de,hl			;4726
	ld a,(04694h)		;4727   ; 0x4694 pagina de destino
	ld (044edh),a		;472a   ; 0x44ED los bits altos de la direccion
	ld hl,(04695h)		;472d   ; 0x4695 y su direccion
	call vram_escribe		;4730   ; a escribir en el destino
	ex de,hl			;4733
	ld a,(044ech)		;4734   ; 0x44EC el puerto de escribir la VRAM
	ld c,a			;4737
biron_orden:		; Un byte que dice cuantos
	ld b,(hl)			;4738
	inc hl			;4739
	ld a,h			;473a
	cp 030h		;473b   ; se ha pasado de los 8 KB: a por mas
	call z,biron_mas		;473d   ; biron_mas: Los 8 KB siguientes
	ld a,b			;4740
	or a			;4741
	jp m,biron_repite		;4742   ; con el bit 7, repetido
	ret z			;4745   ; un cero: se acabo
	ld b,a			;4746
biron_tal_cual:		; Esos bytes, tal cual
	outi		;4747
	inc de			;4749
	jr nz,biron_tal_cual		;474a   ; biron_tal_cual: Esos bytes, tal cual
	jp biron_orden		;474c   ; biron_orden: Un byte que dice cuantos
biron_repite:		; El byte siguiente, tantas veces
	and 07fh		;474f   ; sin el bit 7
	ld b,a			;4751
	ld a,(hl)			;4752
	inc hl			;4753
biron_repite_byte:		; Uno
	out (c),a		;4754
	inc de			;4756
	djnz biron_repite_byte		;4757   ; biron_repite_byte: Uno
	jp biron_orden		;4759   ; biron_orden: Un byte que dice cuantos
biron_mas:		; Los 8 KB siguientes
	push hl			;475c
	push bc			;475d
	push de			;475e
	ld a,(04691h)		;475f   ; 0x4691 pagina del dibujo comprimido
	ld (044edh),a		;4762   ; 0x44ED los bits altos de la direccion
	ld hl,(04692h)		;4765   ; 0x4692 y su direccion
	ld bc,02000h		;4768   ; 8 KB mas alla
	add hl,bc			;476b
	ld (04692h),hl		;476c   ; 0x4692 y su direccion
	ld bc,02100h		;476f
	ld de,01000h		;4772
	call de_la_vram		;4775   ; vram_a_memoria: Lee BC bytes de la VRAM
	pop hl			;4778
	ld a,(04694h)		;4779   ; 0x4694 pagina de destino
	ld (044edh),a		;477c   ; 0x44ED los bits altos de la direccion
	call vram_escribe		;477f   ; vram_escribe: Prepara el VDP para escribir en HL
	pop bc			;4782
	pop de			;4783
	ex de,hl			;4784
	ld h,010h		;4785   ; y el puntero, 8 KB mas atras
	ret			;4787
king_mueve:		; _KING(n): 0, guarda la voz en la VRAM; 1, la trae; 2, la carga de la pagina 3 a la memoria
	cp 029h		;4788   ; tiene que cerrar el parentesis
	jp nz,error_sintaxis		;478a
	push hl			;478d
	call pagina0_memoria		;478e   ; la memoria de la pagina 0
	ld a,(044eah)		;4791
	or a			;4794   ; con 0
	jr nz,king_trae		;4795
	ld a,004h		;4797   ; los bits altos: la segunda mitad de la VRAM
	ld (044edh),a		;4799
	ld hl,08000h		;479c   ; la pagina 3, donde la acaba de dejar `BLOAD ...,S`
	ld de,00100h		;479f   ; a 0x0100 de la memoria
	ld bc,03f00h		;47a2   ; 16.128 bytes: lo que quepa hasta la linea 126
	call de_la_vram		;47a5
	ld hl,01700h		;47a8   ; y ahora la reparte por debajo de la linea 212 de tres paginas: el segundo trozo
	ld de,06a00h		;47ab   ; a la pagina 2
	ld bc,01600h		;47ae
	call a_la_vram		;47b1
	ld hl,02d00h		;47b4   ; el tercero
	ld de,0ea00h		;47b7   ; a la pagina 3
	ld bc,01300h		;47ba
	call a_la_vram		;47bd
	xor a			;47c0   ; la primera mitad de la VRAM
	ld (044edh),a		;47c1
	ld hl,00100h		;47c4   ; el primero
	ld de,0ea00h		;47c7   ; a la pagina 1
	ld bc,01600h		;47ca
	call a_la_vram		;47cd
	jp king_fin		;47d0
king_trae:		; _KING(1): la junta otra vez en la memoria
	cp 001h		;47d3
	jr nz,king_carga		;47d5   ; con 2 en adelante, cargar
	xor a			;47d7
	ld (044edh),a		;47d8
	ld hl,0ea00h		;47db   ; los tres trozos, en el mismo orden en que van
	ld de,00100h		;47de
	ld bc,01600h		;47e1
	call de_la_vram		;47e4
	ld a,004h		;47e7
	ld (044edh),a		;47e9
	ld hl,06a00h		;47ec
	ld de,01700h		;47ef
	ld bc,01600h		;47f2
	call de_la_vram		;47f5
	ld hl,0ea00h		;47f8
	ld de,02d00h		;47fb
	ld bc,01300h		;47fe
	call de_la_vram		;4801
	jp king_fin		;4804
king_carga:		; _KING(2): de la pagina 3 a la memoria, y nada mas
	ld a,004h		;4807
	ld (044edh),a		;4809
	ld hl,08000h		;480c   ; de la pagina 3
	ld de,00100h		;480f   ; a 0x0100, que es donde la busca king_toca
	ld bc,03f00h		;4812   ; 16.128 bytes
	call de_la_vram		;4815
	jp king_fin		;4818   ; vuelve la BIOS y sigue el BASIC

; ----------------------------------------------------------------------
; ===== LOS KANJI DE CADA ESCENA =====
; ----------------------------------------------------------------------
orden_koron:		; _KORON: los kanji de la pagina 3, a la pagina 0, con un punto por bit convertido en cuatro
	push hl			;481b   ; por donde va el BASIC
	call pagina0_memoria		;481c
	ld a,004h		;481f   ; la segunda mitad de la VRAM: la pagina 3
	ld (044edh),a		;4821
	ld hl,08000h		;4824
	ld de,00ffeh		;4827   ; el largo cae en 0x0FFE y los dibujos en 0x1000
	ld bc,02002h		;482a   ; dos bytes de largo y hasta 8 KB
	call de_la_vram		;482d
	xor a			;4830   ; y ahora, a la pagina 0
	ld (044edh),a		;4831
	ld hl,01000h		;4834   ; desde arriba del todo: tapa las dos primeras filas del juego de letras
	ld de,00000h		;4837
	ld bc,(00ffeh)		;483a   ; el largo que dice el fichero
	push bc			;483e
	ex de,hl			;483f
	call vram_escribe		;4840
	ex de,hl			;4843
	pop de			;4844
	srl d		;4845   ; entre cuatro: el largo viene contado en bytes de pantalla, y cada byte de letra da cuatro
	rr e		;4847
	srl d		;4849
	rr e		;484b
	ld bc,(044ebh)		;484d   ; el puerto de escribir, que se guardo antes de quitar la BIOS
koron_byte:		; Un byte de letra: ocho puntos, cuatro bytes de pantalla
	ld b,004h		;4851
koron_pareja:		; Dos puntos
	xor a			;4853
	rlc (hl)		;4854
	jr nc,koron_derecha		;4856   ; a la izquierda
	ld a,0f0h		;4858   ; encendido: color 15
koron_derecha:		; El de la derecha
	rlc (hl)		;485a
	jr nc,koron_pon		;485c
	or 00fh		;485e
koron_pon:		; Los dos, a la VRAM
	out (c),a		;4860
	djnz koron_pareja		;4862
	inc hl			;4864   ; el siguiente
	dec de			;4865
	ld a,d			;4866
	or e			;4867
	jr nz,koron_byte		;4868
	jp king_fin		;486a
vram_escribe:		; Prepara el VDP para escribir en HL
	di			;486d
	ld a,(044ech)		;486e   ; 0x44EC el puerto de escribir la VRAM
	ld c,a			;4871
	inc c			;4872
	ld a,h			;4873
	rlca			;4874
	rlca			;4875
	and 003h		;4876
	ld b,a			;4878
	ld a,(044edh)		;4879   ; 0x44ED los bits altos de la direccion
	or b			;487c
	out (c),a		;487d
	ld a,08eh		;487f   ; R#14: los bits altos de la direccion
	out (c),a		;4881
	out (c),l		;4883
	ld a,h			;4885
	and 03fh		;4886
	or 040h		;4888   ; el bit 6 dice que es para escribir
	out (c),a		;488a
	dec c			;488c
	ret			;488d
vram_para_leer:		; Prepara el VDP para leer desde HL
	di			;488e
	ld a,(044ech)		;488f   ; 0x44EC el puerto de escribir la VRAM
	ld c,a			;4892
	inc c			;4893
	ld a,h			;4894
	rlca			;4895
	rlca			;4896
	and 003h		;4897
	push hl			;4899
	ld hl,044edh		;489a   ; 0x44ED los bits altos de la direccion
	or (hl)			;489d
	pop hl			;489e
	out (c),a		;489f
	ld a,08eh		;48a1   ; R#14: los bits altos de la direccion
	out (c),a		;48a3
	out (c),l		;48a5
	ld a,h			;48a7
	and 03fh		;48a8
	out (c),a		;48aa
	dec c			;48ac
	ret			;48ad
a_la_vram:		; BC bytes de HL a la VRAM, en DE
	push bc			;48ae
	ex de,hl			;48af
	call vram_escribe		;48b0
	ex de,hl			;48b3
	pop de			;48b4
	ld b,e			;48b5   ; el resto de 256
	inc b			;48b6
	dec b			;48b7
	jr z,a_la_vram_tanda		;48b8
	inc d			;48ba   ; si lo hay, una vuelta mas
a_la_vram_tanda:		; De 256 en 256
	otir		;48bb
	dec d			;48bd
	jp nz,a_la_vram_tanda		;48be
	ret			;48c1
de_la_vram:		; BC bytes de la VRAM, desde HL, a DE
	push bc			;48c2
	call vram_para_leer		;48c3
	ex de,hl			;48c6
	pop de			;48c7
	ld b,e			;48c8
	inc b			;48c9
	dec b			;48ca
	jr z,de_la_vram_junta		;48cb
	dec b			;48cd   ; este `dec b` sobra: come una de las vueltas del resto
de_la_vram_junta:		; Sin resto, o con el
	jr z,de_la_vram_tanda		;48ce
	inc d			;48d0
de_la_vram_tanda:		; De 256 en 256
	inir		;48d1
	dec d			;48d3
	jp nz,de_la_vram_tanda		;48d4
	ret			;48d7
cuadro:		; Las trece voces y, al final, lo que haya cambiado a los chips
	ld hl,07d02h		;48d8   ; avisos del motor
	bit 2,(hl)		;48db
	ret nz			;48dd
	call calla_chips		;48de   ; a los chips lo del cuadro anterior
	set 2,(hl)		;48e1   ; ya dentro
	bit 0,(hl)		;48e3   ; bit 0: todas las voces como repetidas, siguen por donde iban
	jp z,cuadro_voces		;48e5   ; cuadro_voces: En pausa, o si suena la voz 12, solo ella
	res 0,(hl)		;48e8   ; ya no: piden pausa
	push hl			;48ea
	sub a			;48eb
	call pon_sonido		;48ec   ; pon_sonido: Reparte las voces del sonido A
	ld hl,07d6ch		;48ef   ; 0x7D6C mas avisos de la primera voz
	ld de,00028h		;48f2   ; 0x28 bytes por ficha
	ld b,00ah		;48f5
cuadro_48F7:
	set 1,(hl)		;48f7
	add hl,de			;48f9   ; a la ficha siguiente
	djnz cuadro_48F7		;48fa
	pop hl			;48fc
	jr cuadro_voces		;48fd   ; cuadro_voces: En pausa, o si suena la voz 12, solo ella
cuadro_sola:		; Solo la voz 12
	ld b,001h		;48ff
	ld ix,07ec8h		;4901   ; 0x7EC8 la voz 12, la que calla a las demas
	jr voz		;4905   ; voz: Una voz, si esta en marcha
cuadro_voces:		; En pausa, o si suena la voz 12, solo ella
	bit 1,(hl)		;4907
	jr nz,cuadro_sola		;4909   ; cuadro_sola: Solo la voz 12
	ld a,(07ec8h)		;490b   ; 0x7EC8 la voz 12, la que calla a las demas
	and a			;490e
	jr nz,cuadro_sola		;490f   ; cuadro_sola: Solo la voz 12
	ld b,009h		;4911
	ld ix,07d60h		;4913   ; 0x7D60 la primera voz
voz:		; Una voz, si esta en marcha
	ld a,(ix+000h)		;4917   ; +0x00 que suena
	and a			;491a
	jp z,voz_siguiente		;491b   ; voz_siguiente: La ficha siguiente, 0x28 bytes mas alla
	ld d,a			;491e
	ld e,(ix+00bh)		;491f   ; +0x0B avisos de la voz
	ld c,(ix+00ch)		;4922   ; +0x0C mas avisos
	exx			;4925   ; el otro juego de registros: D que suena, E y C marcas
	ld a,(ix+005h)		;4926   ; +0x05 lo deprisa que va
	and a			;4929   ; velocidad 0: una cuenta por cuadro
	jr z,voz_avanza		;492a   ; voz_avanza: Un tiempo mas de la nota
	add a,(ix+00fh)		;492c   ; +0x0F cuenta del tiempo
	ld (ix+00fh),a		;492f   ; la cuenta se pasa de 255: avanza la nota
	jr nc,voz_volumen		;4932   ; voz_volumen: Con envolvente o el volumen tal cual
voz_avanza:		; Un tiempo mas de la nota
	ld b,(ix+00dh)		;4934   ; +0x0D cuadros que lleva la nota
	exx			;4937   ; al otro juego de registros: los avisos
	bit 2,e		;4938   ; ya cortada
	exx			;493a
	jr z,voz_tiempo		;493b   ; voz_tiempo: Al acabar la nota, la orden siguiente
	ld a,(ix+015h)		;493d   ; el corte: positivo, tiempos antes del final
	and a			;4940
	jr z,voz_tiempo		;4941   ; voz_tiempo: Al acabar la nota, la orden siguiente
	jp m,voz_corte		;4943   ; voz_corte: Negativo: tiempos desde el principio
	add a,b			;4946
	jr c,voz_suelta		;4947   ; voz_suelta: Suelta la nota
	cp (ix+00eh)		;4949   ; +0x0E cuadros de la nota
	jr c,voz_tiempo		;494c   ; voz_tiempo: Al acabar la nota, la orden siguiente
	jp voz_suelta		;494e   ; voz_suelta: Suelta la nota
voz_corte:		; Negativo: tiempos desde el principio
	and 07fh		;4951
	cp b			;4953
	jr z,voz_suelta		;4954   ; voz_suelta: Suelta la nota
	jr nc,voz_tiempo		;4956   ; voz_tiempo: Al acabar la nota, la orden siguiente
voz_suelta:		; Suelta la nota
	exx			;4958   ; cambia de registros
	res 2,e		;4959   ; ya no: nota soltada
	ld (ix+00bh),e		;495b   ; +0x0B avisos de la voz
	exx			;495e   ; cambia de registros
voz_tiempo:		; Al acabar la nota, la orden siguiente
	inc b			;495f
	ld (ix+00dh),b		;4960   ; +0x0D cuadros que lleva la nota
	ld a,b			;4963
	cp (ix+00eh)		;4964   ; +0x0E cuadros de la nota
	call z,lee		;4967   ; lee: La orden siguiente
voz_volumen:		; Con envolvente o el volumen tal cual
	ld a,(ix+002h)		;496a   ; +0x02 envolvente
	add a,a			;496d   ; x2
	jr z,voz_volumen_4977		;496e
	bit 4,(ix+001h)		;4970   ; +0x01 volumen
	jp z,voz_envolvente		;4974   ; voz_envolvente: Con envolvente
voz_volumen_4977:
	ld a,(ix+001h)		;4977   ; +0x01 volumen
	ld (07d5fh),a		;497a   ; 0x7D5F volumen de esta voz
	jp voz_envolvente_4983		;497d
voz_envolvente:		; Con envolvente
	call envolvente		;4980   ; envolvente: El volumen de este cuadro
voz_envolvente_4983:
	exx			;4983   ; al otro juego de registros: los avisos
	bit 0,c		;4984
	exx			;4986
	call nz,portamento		;4987   ; portamento: Acerca el periodo que suena (+0x16) al de la nota (+0x1C)
voz_vibrato:		; Vibrato, ruido y deslizado
	ld a,(ix+003h)		;498a   ; +0x03 temblor
	and 03fh		;498d   ; el numero de temblor, sin los dos bits altos
	add a,a			;498f   ; x2
	call nz,vibrato		;4990   ; vibrato: Lo que se suma al periodo este cuadro
	exx			;4993   ; al otro juego de registros: los avisos
	bit 1,d		;4994   ; ¿suena ruido?
	exx			;4996
	call nz,ruido_cambia		;4997   ; ruido_cambia: El ruido cambia por cuadro
	exx			;499a   ; al otro juego de registros: los avisos
	bit 7,e		;499b   ; ¿desliza?
	exx			;499d
	call nz,desliza		;499e   ; desliza: Pasa de una nota a otra: de semitono en semitono, o por fracciones
	call voz_chip		;49a1   ; voz_chip: El tono y el volumen de la voz, al canal que le toca
	exx			;49a4   ; cambia de registros
	bit 5,e		;49a5   ; ¿va bajando el volumen?
	jp z,voz_guarda		;49a7   ; ¿va bajando el volumen?
	ld a,(ix+018h)		;49aa   ; +0x18 lo deprisa que cambia el volumen
	add a,(ix+019h)		;49ad   ; +0x19 cuenta del volumen
	ld (ix+019h),a		;49b0   ; cuando se pasa de 255, un punto menos
	jr nc,voz_guarda		;49b3   ; voz_guarda: Guarda sus marcas
	ld a,(ix+001h)		;49b5   ; +0x01 volumen
	cp (ix+01ah)		;49b8   ; +0x1A hasta que volumen
	jp nz,voz_baja		;49bb   ; voz_baja: Un punto menos
	set 1,e		;49be   ; ha llegado al volumen
	jp voz_guarda		;49c0   ; voz_guarda: Guarda sus marcas
voz_baja:		; Un punto menos
	res 1,e		;49c3   ; ya no: ha llegado al volumen
	ld a,(ix+001h)		;49c5   ; +0x01 volumen
	dec a			;49c8
	bit 4,e		;49c9
	jr nz,voz_baja_49CF		;49cb
	add a,002h		;49cd
voz_baja_49CF:
	ld (ix+001h),a		;49cf   ; +0x01 volumen
voz_guarda:		; Guarda sus marcas
	ld (ix+00bh),e		;49d2   ; +0x0B avisos de la voz
voz_siguiente:		; La ficha siguiente, 0x28 bytes mas alla
	ld a,(07d02h)		;49d5   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	and 03fh		;49d8   ; ya no hay notas nuevas
	ld (07d02h),a		;49da   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ld de,00028h		;49dd   ; 0x28 bytes por ficha
	add ix,de		;49e0
	dec b			;49e2
	jp nz,voz		;49e3   ; voz: Una voz, si esta en marcha
	ld hl,07d02h		;49e6   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 5,a		;49e9   ; ¿hay un fundido de todas las voces?
	jr z,voz_siguiente_4A14		;49eb
	ld de,(07d14h)		;49ed   ; 7D14 cuenta y 7D15 volumen al que va; 7D13, la rapidez
	ld a,(07d13h)		;49f1   ; 0x7D13 cada cuantos cuadros baja el volumen general
	add a,e			;49f4
	ld (07d14h),a		;49f5   ; 0x7D14 cuenta del volumen general
	jr nc,voz_siguiente_4A14		;49f8
	ld a,(07d16h)		;49fa   ; 0x7D16 volumen general
	cp d			;49fd
	jr z,voz_siguiente_4A14		;49fe
	bit 4,(hl)		;4a00   ; bit 4: hacia arriba
	jr nz,voz_siguiente_4A10		;4a02
	inc a			;4a04
	ld (07d16h),a		;4a05   ; 0x7D16 volumen general
	cp d			;4a08
	jr nz,voz_siguiente_4A14		;4a09
	call funde_quita		;4a0b   ; ha llegado: deja de fundir
	jr voz_siguiente_4A14		;4a0e
voz_siguiente_4A10:
	dec a			;4a10   ; hacia abajo
	ld (07d16h),a		;4a11   ; 0x7D16 volumen general
voz_siguiente_4A14:
	ld hl,07d02h		;4a14   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	res 2,(hl)		;4a17   ; ya se puede volver a entrar

; ----------------------------------------------------------------------
; ===== A LOS CHIPS =====
; ----------------------------------------------------------------------
a_los_chips:		; Manda solo lo que ha cambiado
	ld a,(07d5dh)		;4a19   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;4a1c   ; sin FM, solo el PSG
	jp p,psg		;4a1d   ; psg: Los once primeros registros del PSG, siempre
	ld bc,05abbh		;4a20
	bit 5,a		;4a23   ; ¿MSX-AUDIO o MSX-MUSIC?
	jp z,music		;4a25   ; music: El instrumento propio, si ha cambiado
	push bc			;4a28   ; MSX-AUDIO, por los puertos 0xC0 y 0xC1
	ld d,000h		;4a29
	ld e,000h		;4a2b
	ld ix,07d17h		;4a2d   ; 0x7D17 tonos de FM, byte bajo
	exx			;4a31   ; cambia de registros
	ld de,07d46h		;4a32
	ld hl,07d4fh		;4a35
	ld b,006h		;4a38   ; seis canales y tambores, o nueve
	bit 6,a		;4a3a   ; sin tambores
	jr z,a_los_chips_4A40		;4a3c
	ld b,009h		;4a3e
a_los_chips_4A40:
	exx			;4a40   ; cambia de registros
audio_canal:		; Un canal del MSX-AUDIO
	ld a,(ix+01bh)		;4a41   ; +0x1B cuanto se acerca el tono
	ld l,a			;4a44
	ld h,000h		;4a45
	add hl,hl			;4a47   ; x2
	add hl,hl			;4a48   ; x4
	add hl,hl			;4a49   ; 8 bytes por instrumento
	pop bc			;4a4a
	push bc			;4a4b
	add hl,bc			;4a4c
	push hl			;4a4d
	pop iy		;4a4e
	cp (ix+024h)		;4a50   ; ¿es el que ya tiene?
	jp z,audio_volumen		;4a53   ; audio_volumen: El volumen, en el nivel de la portadora
	ld (ix+024h),a		;4a56   ; +0x24 periodo de la envolvente propia, byte bajo
	ld a,e			;4a59
	or 020h		;4a5a   ; registros 0x20: multiplicador
	out (0c0h),a		;4a5c   ; registro del MSX-AUDIO
	ld a,(iy+000h)		;4a5e   ; +0x00 que suena
	out (0c1h),a		;4a61   ; su valor
	call espera_chip		;4a63   ; una espera
	ld a,e			;4a66
	or 020h		;4a67
	add a,003h		;4a69
	out (0c0h),a		;4a6b   ; registro del MSX-AUDIO
	ld a,(iy+001h)		;4a6d   ; +0x01 volumen
	out (0c1h),a		;4a70   ; su valor
	call espera_corta		;4a72   ; espera_corta: Solo la llamada y el `ret`
	bit 5,(iy+003h)		;4a75   ; +0x03 temblor
	jp nz,audio_canal_4A8B		;4a79
	ld a,e			;4a7c   ; registros 0x40: nivel
	or 040h		;4a7d
	out (0c0h),a		;4a7f   ; registro del MSX-AUDIO
	ld a,(iy+002h)		;4a81   ; +0x02 envolvente
	out (0c1h),a		;4a84   ; su valor
	call espera_chip		;4a86   ; espera_chip: Una espera entre escrituras al chip
	add a,000h		;4a89
audio_canal_4A8B:
	ld a,e			;4a8b
	or 060h		;4a8c   ; registros 0x60: ataque y caida
	out (0c0h),a		;4a8e   ; registro del MSX-AUDIO
	ld a,(iy+004h)		;4a90   ; +0x04 cuanto se transporta
	out (0c1h),a		;4a93   ; su valor
	call espera_chip		;4a95   ; espera_chip: Una espera entre escrituras al chip
	ld a,e			;4a98
	or 060h		;4a99
	add a,003h		;4a9b
	out (0c0h),a		;4a9d   ; registro del MSX-AUDIO
	ld a,(iy+005h)		;4a9f   ; +0x05 lo deprisa que va
	out (0c1h),a		;4aa2   ; su valor
	call espera_chip		;4aa4   ; espera_chip: Una espera entre escrituras al chip
	ld a,e			;4aa7
	or 080h		;4aa8   ; registros 0x80: sostenido
	add a,000h		;4aaa
	out (0c0h),a		;4aac   ; registro del MSX-AUDIO
	ld a,(iy+006h)		;4aae   ; +0x06 su voz
	out (0c1h),a		;4ab1   ; su valor
	bit 5,(ix+009h)		;4ab3   ; si la nota se sostiene, caida lenta
	ld a,(iy+007h)		;4ab7   ; +0x07 la partitura, byte bajo
	jp z,audio_rel		;4aba   ; audio_rel: La caida de la portadora
	and 0f0h		;4abd
	or 005h		;4abf
audio_rel:		; La caida de la portadora
	ld b,a			;4ac1
	ld a,e			;4ac2
	or 080h		;4ac3
	add a,003h		;4ac5
	out (0c0h),a		;4ac7   ; registro del MSX-AUDIO
	ld a,b			;4ac9
	out (0c1h),a		;4aca   ; su valor
	ld a,(iy+003h)		;4acc   ; +0x03 temblor
	add a,a			;4acf   ; x2
	bit 6,a		;4ad0
	jr z,audio_rel_4AD6		;4ad2
	or 001h		;4ad4
audio_rel_4AD6:
	and 00fh		;4ad6
	ld b,a			;4ad8
	ld a,d			;4ad9
	or 0c0h		;4ada   ; registro 0xC0: realimentacion
	out (0c0h),a		;4adc   ; registro del MSX-AUDIO
	ld a,b			;4ade
	out (0c1h),a		;4adf   ; su valor
	nop			;4ae1   ; tiempo
	and 000h		;4ae2
audio_volumen:		; El volumen, en el nivel de la portadora
	ld a,(ix+009h)		;4ae4   ; +0x09 instrumento de FM
	and a			;4ae7
	jr nz,audio_nivel		;4ae8   ; audio_nivel: De 4 bits a los 6 del chip
	exx			;4aea   ; cambia de registros
	cp (hl)			;4aeb
	jp z,audio_otro		;4aec   ; audio_otro: El canal siguiente
	exx			;4aef   ; cambia de registros
	ld (ix+012h),00fh		;4af0   ; +0x12 la duracion de antes
audio_nivel:		; De 4 bits a los 6 del chip
	ld a,e			;4af4
	or 040h		;4af5
	add a,003h		;4af7
	out (0c0h),a		;4af9   ; registro del MSX-AUDIO
	ld a,(ix+012h)		;4afb   ; +0x12 la duracion de antes
	add a,a			;4afe   ; x2
	add a,a			;4aff   ; x4
	cp 03ch		;4b00
	jr nz,audio_suma		;4b02   ; audio_suma: Con la escala del instrumento
	add a,003h		;4b04
audio_suma:		; Con la escala del instrumento
	ld c,a			;4b06
	ld a,(iy+003h)		;4b07   ; +0x03 temblor
	and 0c0h		;4b0a
	or c			;4b0c
	out (0c1h),a		;4b0d   ; su valor
	bit 5,(iy+003h)		;4b0f   ; en paralelo, tambien el otro operador
	jp z,audio_tono		;4b13   ; audio_tono: El tono
	ld a,(iy+002h)		;4b16   ; +0x02 envolvente
	and 0c0h		;4b19
	or c			;4b1b
	ld c,a			;4b1c
	ld a,e			;4b1d
	or 040h		;4b1e
	out (0c0h),a		;4b20   ; registro del MSX-AUDIO
	ld a,c			;4b22
	out (0c1h),a		;4b23   ; su valor
	push hl			;4b25
	pop hl			;4b26
	bit 0,a		;4b27   ; tiempo
audio_tono:		; El tono
	ld a,(ix+000h)		;4b29   ; +0x00 que suena
	ld b,(ix+009h)		;4b2c   ; +0x09 instrumento de FM
	add a,a			;4b2f   ; x2
	rl b		;4b30
	jp nc,audio_tecla		;4b32   ; audio_tecla: Registros 0xB0: tono alto y tecla
	ld c,a			;4b35
	exx			;4b36   ; cambia de registros
	ex de,hl			;4b37
	cp (hl)			;4b38
	ld (hl),a			;4b39
	ex de,hl			;4b3a
	exx			;4b3b   ; cambia de registros
	jp z,audio_tecla		;4b3c   ; audio_tecla: Registros 0xB0: tono alto y tecla
	ld a,d			;4b3f
	or 0a0h		;4b40   ; registros 0xA0: tono, bajo
	out (0c0h),a		;4b42   ; registro del MSX-AUDIO
	ld a,c			;4b44
	out (0c1h),a		;4b45   ; su valor
	bit 0,a		;4b47   ; tiempo
	bit 0,a		;4b49   ; tiempo
	and 000h		;4b4b
audio_tecla:		; Registros 0xB0: tono alto y tecla
	ld a,b			;4b4d
	exx			;4b4e   ; cambia de registros
	cp (hl)			;4b4f
	jp z,audio_otro		;4b50   ; audio_otro: El canal siguiente
	exx			;4b53   ; cambia de registros
	ld a,d			;4b54
	or 0b0h		;4b55
	out (0c0h),a		;4b57   ; registro del MSX-AUDIO
	ld a,b			;4b59
	bit 7,a		;4b5a
	jp z,audio_sigue		;4b5c   ; audio_sigue: Sin volver a pulsar
	and 0dfh		;4b5f   ; primero suelta la tecla
	out (0c1h),a		;4b61   ; su valor
	and 040h		;4b63
	ld a,(iy+007h)		;4b65   ; +0x07 la partitura, byte bajo
	jr z,audio_pulsa		;4b68   ; audio_pulsa: Y la vuelve a pulsar
	and 0f0h		;4b6a
	or 005h		;4b6c
audio_pulsa:		; Y la vuelve a pulsar
	ld c,a			;4b6e
	ld a,b			;4b6f
	and 03fh		;4b70
	exx			;4b72   ; cambia de registros
	ld (hl),a			;4b73
	out (0c1h),a		;4b74   ; su valor
	exx			;4b76   ; cambia de registros
	ld a,e			;4b77
	or 080h		;4b78
	add a,003h		;4b7a
	call espera_corta		;4b7c   ; espera_corta: Solo la llamada y el `ret`
	bit 0,a		;4b7f   ; tiempo
	and 0ffh		;4b81   ; no hace nada: pierde tiempo
	out (0c0h),a		;4b83   ; registro del MSX-AUDIO
	ld a,c			;4b85
	out (0c1h),a		;4b86   ; su valor
	nop			;4b88   ; tiempo
	exx			;4b89   ; cambia de registros
	jp audio_otro		;4b8a   ; audio_otro: El canal siguiente
audio_sigue:		; Sin volver a pulsar
	out (0c1h),a		;4b8d   ; su valor
	and 03fh		;4b8f
	exx			;4b91   ; cambia de registros
	ld (hl),a			;4b92
audio_otro:		; El canal siguiente
	inc de			;4b93
	inc hl			;4b94
	inc ix		;4b95
	dec b			;4b97
	jp z,audio_tambores		;4b98   ; audio_tambores: Suelta los tambores que vuelven a sonar y los pulsa
	exx			;4b9b   ; cambia de registros
	inc d			;4b9c
	inc e			;4b9d
	ld a,e			;4b9e
	cp 003h		;4b9f   ; los operadores van de tres en tres, con huecos
	jp nz,audio_hueco		;4ba1   ; audio_hueco: El hueco
	ld e,008h		;4ba4
	jp audio_canal		;4ba6   ; audio_canal: Un canal del MSX-AUDIO
audio_hueco:		; El hueco
	jp c,audio_canal		;4ba9   ; audio_canal: Un canal del MSX-AUDIO
	cp 00bh		;4bac
	jp nz,audio_canal		;4bae   ; audio_canal: Un canal del MSX-AUDIO
	ld e,010h		;4bb1
	jp audio_canal		;4bb3   ; audio_canal: Un canal del MSX-AUDIO
audio_tambores:		; Suelta los tambores que vuelven a sonar y los pulsa
	pop bc			;4bb6   ; registro 0xBD: los tambores
	ld a,0bdh		;4bb7
	out (0c0h),a		;4bb9   ; registro del MSX-AUDIO
	ld a,(07d45h)		;4bbb
	ld c,a			;4bbe
	or 0c0h		;4bbf
	out (0c1h),a		;4bc1   ; su valor
	ld a,(07d44h)		;4bc3
	cp c			;4bc6
	jp z,audio_vol_tambores		;4bc7   ; audio_vol_tambores: Sus volumenes
	or 0c0h		;4bca
	call espera_corta		;4bcc   ; espera_corta: Solo la llamada y el `ret`
	nop			;4bcf   ; tiempo
	out (0c1h),a		;4bd0   ; su valor
	and 03fh		;4bd2
audio_vol_tambores:		; Sus volumenes
	and a			;4bd4
	jp z,psg		;4bd5   ; psg: Los once primeros registros del PSG, siempre
	ld bc,00350h		;4bd8
	ld de,07d2fh		;4bdb
	ld hl,07d58h		;4bde
audio_tambor:		; Un nivel
	ld a,(de)			;4be1
	cp (hl)			;4be2
	jr z,audio_tambor2		;4be3   ; audio_tambor2: El siguiente
	ld a,c			;4be5
	add a,003h		;4be6
	out (0c0h),a		;4be8   ; registro del MSX-AUDIO
	ld a,(de)			;4bea
	add a,a			;4beb   ; x2
	add a,a			;4bec   ; x4
	and 03ch		;4bed
	cp 03ch		;4bef
	jr nz,audio_nivel1		;4bf1   ; audio_nivel1: El del bajo
	add a,003h		;4bf3
audio_nivel1:		; El del bajo
	out (0c1h),a		;4bf5   ; su valor
	ld a,c			;4bf7
	cp 050h		;4bf8
	ld a,(de)			;4bfa
	jp nz,audio_nivel2		;4bfb   ; audio_nivel2: Los otros, en la mitad alta
	add a,a			;4bfe   ; x2
	add a,a			;4bff   ; x4
	jp audio_nivel3		;4c00   ; audio_nivel3: A 6 bits
audio_nivel2:		; Los otros, en la mitad alta
	rrca			;4c03
	rrca			;4c04
audio_nivel3:		; A 6 bits
	and 03ch		;4c05
	cp 03ch		;4c07
	jr nz,audio_manda		;4c09   ; audio_manda: Al chip
	add a,003h		;4c0b
audio_manda:		; Al chip
	ex af,af'			;4c0d
	ld a,c			;4c0e
	out (0c0h),a		;4c0f   ; registro del MSX-AUDIO
	ex af,af'			;4c11   ; su valor
	out (0c1h),a		;4c12   ; su valor
	ld a,(de)			;4c14   ; se apunta
	ld (hl),a			;4c15
audio_tambor2:		; El siguiente
	inc c			;4c16
	inc de			;4c17
	inc hl			;4c18
	djnz audio_tambor		;4c19   ; audio_tambor: Un nivel
	jp psg		;4c1b   ; psg: Los once primeros registros del PSG, siempre

; ----------------------------------------------------------------------
; ===== MSX-MUSIC (puertos 0x7C y 0x7D) =====
; ----------------------------------------------------------------------
music:		; El instrumento propio, si ha cambiado
	ld hl,07d5bh		;4c1e   ; 0x7D5B instrumento propio
	bit 7,(hl)		;4c21
	jr z,music_canales		;4c23   ; music_canales: Seis canales o nueve
	res 7,(hl)		;4c25
	ld a,(hl)			;4c27
	ld l,a			;4c28
	ld h,000h		;4c29
	add hl,hl			;4c2b   ; x2
	add hl,hl			;4c2c   ; x4
	add hl,hl			;4c2d   ; x8
	add hl,bc			;4c2e
	ld bc,00800h		;4c2f   ; registros 0 a 7
music_byte:		; Un byte
	ld a,c			;4c32
	out (07ch),a		;4c33   ; registro del MSX-MUSIC
	ld a,(hl)			;4c35   ; el valor
	out (07dh),a		;4c36   ; su valor
	inc c			;4c38
	inc hl			;4c39   ; el siguiente
	push hl			;4c3a
	pop hl			;4c3b
	bit 0,a		;4c3c   ; tiempo
	bit 0,a		;4c3e   ; tiempo
	djnz music_byte		;4c40   ; music_byte: Un byte
music_canales:		; Seis canales o nueve
	ld hl,07d17h		;4c42   ; 0x7D17 tonos de FM, byte bajo
	ld de,07d20h		;4c45   ; 0x7D20 tonos de FM, byte alto
	ld bc,07d29h		;4c48   ; 0x7D29 volumen e instrumento de FM
	exx			;4c4b   ; cambia de registros
	ld de,07d46h		;4c4c
	ld hl,07d4fh		;4c4f
	ld c,000h		;4c52
	ld b,006h		;4c54
	bit 6,a		;4c56
	jr z,music_canal		;4c58   ; music_canal: Un canal: registro 0x30, instrumento y volumen
	ld b,009h		;4c5a
music_canal:		; Un canal: registro 0x30, instrumento y volumen
	ld a,c			;4c5c
	or 030h		;4c5d
	exx			;4c5f   ; cambia de registros
	out (07ch),a		;4c60   ; registro del MSX-MUSIC
	ld a,(de)			;4c62
	and a			;4c63
	jr nz,music_nota		;4c64   ; music_nota: Con nota: instrumento, volumen y tono
	ld a,01fh		;4c66   ; sin nota: volumen a cero
	out (07dh),a		;4c68   ; su valor
	ld a,(de)			;4c6a
	inc bc			;4c6b
	inc de			;4c6c
	inc hl			;4c6d
	exx			;4c6e   ; cambia de registros
	cp (hl)			;4c6f
	jr z,music_otro		;4c70   ; music_otro: El canal siguiente
	ld (hl),a			;4c72
	ld a,c			;4c73
	or 020h		;4c74   ; registros 0x20: suelta la tecla
	out (07ch),a		;4c76   ; registro del MSX-MUSIC
	ld a,(hl)			;4c78
	out (07dh),a		;4c79   ; su valor
	nop			;4c7b   ; tiempo
	nop			;4c7c   ; tiempo
	jp music_otro		;4c7d   ; music_otro: El canal siguiente
music_salta:		; No ha cambiado el tono alto
	inc de			;4c80
	inc hl			;4c81
	exx			;4c82   ; cambia de registros
music_otro:		; El canal siguiente
	inc de			;4c83
	inc hl			;4c84
	inc c			;4c85
	djnz music_canal		;4c86   ; music_canal: Un canal: registro 0x30, instrumento y volumen
	jp music_tambores		;4c88   ; music_tambores: Registro 0x0E: los tambores
music_nota:		; Con nota: instrumento, volumen y tono
	ld a,(bc)			;4c8b
	out (07dh),a		;4c8c   ; su valor
	inc bc			;4c8e
	ld a,(de)			;4c8f
	exx			;4c90   ; cambia de registros
	cp (hl)			;4c91
	jp z,music_tono		;4c92   ; music_tono: Registro 0x10: tono, bajo
	bit 6,a		;4c95   ; bit 6: hay que volver a pulsar
	ex af,af'			;4c97
	ld a,c			;4c98
	set 5,a		;4c99
	exx			;4c9b   ; cambia de registros
	out (07ch),a		;4c9c   ; registro del MSX-MUSIC
	ex af,af'			;4c9e
	jr z,music_pulsa		;4c9f   ; music_pulsa: Registro 0x20
	and 0efh		;4ca1
	out (07dh),a		;4ca3   ; su valor
	or 010h		;4ca5
	call espera_chip		;4ca7   ; espera_chip: Una espera entre escrituras al chip
	and 0ffh		;4caa   ; no hace nada: pierde tiempo
	nop			;4cac   ; tiempo
music_pulsa:		; Registro 0x20
	out (07dh),a		;4cad   ; su valor
	and 09fh		;4caf
	exx			;4cb1   ; cambia de registros
	ld (hl),a			;4cb2
music_tono:		; Registro 0x10: tono, bajo
	ld a,(de)			;4cb3
	exx			;4cb4   ; cambia de registros
	cp (hl)			;4cb5
	jp z,music_salta		;4cb6   ; music_salta: No ha cambiado el tono alto
	exx			;4cb9   ; cambia de registros
	ld a,c			;4cba
	or 010h		;4cbb
	exx			;4cbd   ; cambia de registros
	out (07ch),a		;4cbe   ; registro del MSX-MUSIC
	ld a,(hl)			;4cc0
	out (07dh),a		;4cc1   ; su valor
	inc de			;4cc3
	inc hl			;4cc4
	exx			;4cc5   ; cambia de registros
	ld (de),a			;4cc6
	inc de			;4cc7
	inc hl			;4cc8
	inc c			;4cc9
	dec b			;4cca
	jp nz,music_canal		;4ccb   ; music_canal: Un canal: registro 0x30, instrumento y volumen
music_tambores:		; Registro 0x0E: los tambores
	ld a,00eh		;4cce
	out (07ch),a		;4cd0   ; registro del MSX-MUSIC
	ld a,(07d45h)		;4cd2
	out (07dh),a		;4cd5   ; su valor
	ld c,a			;4cd7
	ld a,(07d44h)		;4cd8
	cp c			;4cdb
	jp z,music_vol_tambores		;4cdc   ; music_vol_tambores: Sus volumenes
	push hl			;4cdf
	pop hl			;4ce0
	and 0ffh		;4ce1   ; no hace nada: pierde tiempo
	and 0ffh		;4ce3   ; no hace nada: pierde tiempo
	out (07dh),a		;4ce5   ; su valor
music_vol_tambores:		; Sus volumenes
	and a			;4ce7
	jr z,psg		;4ce8   ; psg: Los once primeros registros del PSG, siempre
	ld bc,00336h		;4cea
	ld de,07d2fh		;4ced
	ld hl,07d58h		;4cf0
music_tambor:		; Registros 0x36 a 0x38
	ld a,(de)			;4cf3
	cp (hl)			;4cf4
	jr z,music_tambor2		;4cf5   ; music_tambor2: El siguiente
	ex af,af'			;4cf7
	ld a,c			;4cf8
	out (07ch),a		;4cf9   ; registro del MSX-MUSIC
	ex af,af'			;4cfb
	out (07dh),a		;4cfc   ; su valor
	ld (hl),a			;4cfe
music_tambor2:		; El siguiente
	inc c			;4cff
	inc de			;4d00
	inc hl			;4d01
	djnz music_tambor		;4d02   ; music_tambor: Registros 0x36 a 0x38
psg:		; Los once primeros registros del PSG, siempre
	ld hl,07d03h		;4d04   ; 0x7D03 registros del PSG
	sub a			;4d07
psg_registro:		; Uno, con la BIOS
	ld e,(hl)			;4d08
	call 00093h		;4d09   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc hl			;4d0c
	inc a			;4d0d
	cp 00bh		;4d0e
	jp nz,psg_registro		;4d10   ; psg_registro: Uno, con la BIOS
	ld a,(hl)			;4d13   ; la forma de la envolvente propia del PSG
	and a			;4d14
	ret z			;4d15   ; no se usa
	res 7,a		;4d16   ; el bit 7 dice si ya estaba puesta
	ld (07d11h),a		;4d18   ; 0x7D11 la forma puesta en el PSG
	jp m,psg_ritmo		;4d1b   ; escribir R#13 la hace empezar de nuevo: solo si toca
	ld e,a			;4d1e
	ld a,00dh		;4d1f
	call 00093h		;4d21   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
psg_ritmo:		; Lo deprisa que va: registros 11 y 12
	inc hl			;4d24
	ld a,00bh		;4d25
	ld e,(hl)			;4d27
	call 00093h		;4d28   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc hl			;4d2b
	ld a,00ch		;4d2c
	ld e,(hl)			;4d2e
	jp 00093h		;4d2f   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG

; ----------------------------------------------------------------------
; DATOS espera_larga: `push hl` y `pop hl`: una espera algo mas larga, a la
;   que nadie salta
;   0x4d32..0x4d34  (2 bytes)
DATA_espera_larga:
	defb 0e5h,0e1h	; 4d32

; ======================================================================
; CODIGO 0x4d34..0x4dd0  (156 bytes)
; ======================================================================


espera_chip:		; Una espera entre escrituras al chip
	push hl			;4d34
	pop hl			;4d35
espera_corta:		; Solo la llamada y el `ret`
	ret			;4d36

; ----------------------------------------------------------------------
; ===== DESLIZAR EL TONO =====
; ----------------------------------------------------------------------
desliza:		; Pasa de una nota a otra: de semitono en semitono, o por fracciones
	ld a,(ix+020h)		;4d37   ; +0x20 paso del deslizamiento
	cp 040h		;4d3a
	jp c,desliza_fraccion		;4d3c   ; desliza_fraccion: Suma o resta una parte del periodo
	and 03fh		;4d3f   ; 0x40 en adelante: semitonos por cuadro
	ld c,a			;4d41
	ld a,(07d02h)		;4d42   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;4d45   ; nota nueva: de ella parte
	jr z,desliza_semitonos		;4d47   ; desliza_semitonos: La siguiente nota
	ld a,(ix+013h)		;4d49   ; +0x13 la nota
	and a			;4d4c
	jr z,desliza_parte		;4d4d   ; desliza_parte: La nota de partida
	add a,(ix+004h)		;4d4f   ; +0x04 cuanto se transporta
desliza_parte:		; La nota de partida
	ld (ix+01bh),a		;4d52   ; +0x1B cuanto se acerca el tono
	ret			;4d55
desliza_semitonos:		; La siguiente nota
	ld a,(ix+01bh)		;4d56   ; +0x1B cuanto se acerca el tono
	and a			;4d59
	ret z			;4d5a
	exx			;4d5b   ; al otro juego de registros: los avisos
	bit 6,e		;4d5c   ; ¿desliza hacia arriba?
	exx			;4d5e
	jr nz,desliza_arriba		;4d5f   ; hacia arriba o hacia abajo
	sub c			;4d61
	jr desliza_mira		;4d62   ; desliza_mira: ¿Se sale de la tabla?
desliza_arriba:		; Hacia arriba
	add a,c			;4d64
desliza_mira:		; ¿Se sale de la tabla?
	jr z,desliza_calla		;4d65   ; desliza_calla: Callada
	ld b,(ix+009h)		;4d67   ; +0x09 instrumento de FM
	rlc b		;4d6a
	jr z,desliza_psg		;4d6c   ; desliza_psg: PSG: 120
	ld hl,058e1h		;4d6e
	cp 061h		;4d71
	jr desliza_tono		;4d73   ; desliza_tono: Su periodo
desliza_psg:		; PSG: 120
	ld hl,059a1h		;4d75
	cp 079h		;4d78
desliza_tono:		; Su periodo
	jr nc,desliza_fin		;4d7a   ; desliza_fin: Fuera de la tabla
	ld (ix+01bh),a		;4d7c   ; +0x1B cuanto se acerca el tono
	add a,a			;4d7f   ; x2
	ld e,a			;4d80
	ld d,000h		;4d81
	add hl,de			;4d83
	ld e,(hl)			;4d84
	inc hl			;4d85
	ld d,(hl)			;4d86
	ld (ix+016h),e		;4d87   ; +0x16 periodo, byte bajo
	ld (ix+017h),d		;4d8a   ; +0x17 periodo, byte alto
	ret			;4d8d
desliza_fin:		; Fuera de la tabla
	sub a			;4d8e
desliza_calla:		; Callada
	ld (ix+01bh),a		;4d8f   ; +0x1B cuanto se acerca el tono
	ld (ix+016h),a		;4d92   ; +0x16 periodo, byte bajo
	ld (ix+017h),a		;4d95   ; +0x17 periodo, byte alto
	ret			;4d98
desliza_fraccion:		; Suma o resta una parte del periodo
	ld l,(ix+016h)		;4d99   ; +0x16 periodo, byte bajo
	ld h,(ix+017h)		;4d9c   ; +0x17 periodo, byte alto
	ld b,h			;4d9f
	ld c,l			;4da0
desliza_divide:		; Dividido por dos tantas veces
	srl b		;4da1
	rr c		;4da3
	dec a			;4da5
	jp nz,desliza_divide		;4da6   ; desliza_divide: Dividido por dos tantas veces
	exx			;4da9   ; al otro juego de registros: los avisos
	bit 6,e		;4daa   ; ¿desliza hacia arriba?
	exx			;4dac
	jr nz,desliza_resta		;4dad   ; desliza_resta: Mas agudo en el PSG
	add hl,bc			;4daf
	ld a,h			;4db0
	cp 010h		;4db1
	jr c,desliza_guarda		;4db3   ; desliza_guarda: Lo apunta
	jp desliza_tope		;4db5   ; desliza_tope: Sin pasar de cero
desliza_resta:		; Mas agudo en el PSG
	and a			;4db8
	sbc hl,bc		;4db9
	jr nc,desliza_guarda		;4dbb   ; desliza_guarda: Lo apunta
desliza_tope:		; Sin pasar de cero
	ld hl,00000h		;4dbd
desliza_guarda:		; Lo apunta
	ld (ix+016h),l		;4dc0   ; +0x16 periodo, byte bajo
	ld (ix+017h),h		;4dc3   ; +0x17 periodo, byte alto
	ret			;4dc6

; ----------------------------------------------------------------------
; ===== LEER LA PARTITURA =====
; ----------------------------------------------------------------------
lee:		; La orden siguiente
	ld e,(ix+007h)		;4dc7   ; +0x07 la partitura, byte bajo
	ld d,(ix+008h)		;4dca   ; +0x08 la partitura, byte alto
	jp lee_byte		;4dcd   ; lee_byte: Menos de 0x80, nota; de 0x80 a 0xBF, orden; de 0xC0 a 0xDF, tambor; de 0xE0 en adelante, sigue la misma nota

; ----------------------------------------------------------------------
; DATOS lee_vuelta: Un `inc de`: a el vuelven las ordenes, porque es la
;   direccion que se deja en la pila
;   0x4dd0..0x4dd1  (1 bytes)
DATA_lee_vuelta:
	defb 013h	; 4dd0

; ======================================================================
; CODIGO 0x4dd1..0x4dee  (29 bytes)
; ======================================================================


lee_byte:		; Menos de 0x80, nota; de 0x80 a 0xBF, orden; de 0xC0 a 0xDF, tambor; de 0xE0 en adelante, sigue la misma nota
	ld a,(de)			;4dd1
	and a			;4dd2
	jp p,nota		;4dd3   ; nota: Una nota: su periodo y lo que dura
	cp 0c0h		;4dd6
	jp nc,nota_tambor		;4dd8   ; nota_tambor: 0xC0 a 0xDF: un tambor
	inc de			;4ddb
	ld hl,04dd0h		;4ddc   ; la orden vuelve a 49F1
	push hl			;4ddf
	ld hl,04deeh		;4de0
	ld b,000h		;4de3
	add a,a			;4de5   ; x2
	ld c,a			;4de6
	add hl,bc			;4de7
	ld a,(hl)			;4de8
	inc hl			;4de9
	ld h,(hl)			;4dea
	ld l,a			;4deb
	ld a,(de)			;4dec   ; el parametro
	jp (hl)			;4ded

; ----------------------------------------------------------------------
; DATOS ordenes: Las 43 ordenes de las partituras, de la 0x80 a la 0xAA
;   0x4dee..0x4e44  (86 bytes)
DATA_ordenes:
	defw 04e46h,04e4dh,04e6ah,04e74h,04e7ch,04f67h,04e64h,04ed3h	; 4dee
	defw 04e78h,04e90h,04ebdh,04ed7h,04e4bh,04ea0h,04ea9h,04eadh	; 4dfe
	defw 04eb9h,04ee7h,0501fh,04f00h,04f25h,04f41h,04f71h,05002h	; 4e0e
	defw 04f93h,04f75h,04f7fh,04f8ch,04eedh,04f97h,04f4ah,04f9bh	; 4e1e
	defw 05009h,04f53h,04f5dh,05063h,0506eh,05072h,0507dh,05086h	; 4e2e
	defw 0508eh,05098h,05cb3h	; 4e3e  -> o_si_voz_otra o_forma o_recuerda

; ----------------------------------------------------------------------
; DATOS ordenes_resto: Una mas, la 0xAB: guardar la musica que suena. Ninguna
;   partitura la usa
;   0x4e44..0x4e46  (2 bytes)
DATA_ordenes_resto:
	defw 05ccch	; 4e44  -> guarda_musica

; ======================================================================
; CODIGO 0x4e46..0x5583  (1853 bytes)
; ======================================================================


o_salta:		; 0x80: sigue en otra direccion
	ld l,a			;4e46
	inc de			;4e47   ; al parametro
	ld a,(de)			;4e48
	ld h,a			;4e49
	ex de,hl			;4e4a
o_nada:		; 0x8C: no hace nada mas que saltarse a si misma
	dec de			;4e4b
	ret			;4e4c
o_repite:		; 0x81: repite; 0x11, con la cuenta de fuera, y lo demas con la de dentro
	inc de			;4e4d
	cp 011h		;4e4e
	jr z,o_repite2		;4e50   ; o_repite2: La cuenta de fuera
	dec (ix+010h)		;4e52   ; +0x10 repeticion de dentro
	ld a,(de)			;4e55
	jp nz,o_salta		;4e56   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4e59
	ret			;4e5a
o_repite2:		; La cuenta de fuera
	dec (ix+011h)		;4e5b   ; +0x11 repeticion de fuera
	ld a,(de)			;4e5e
	jp nz,o_salta		;4e5f   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4e62
	ret			;4e63
o_acaba_y:		; 0x86: acaba y deja su numero en 7D00
	ld a,(ix+014h)		;4e64   ; +0x14 que sonido es
	ld (07d00h),a		;4e67   ; 0x7D00 aviso del sonido, para el BASIC
o_acaba:		; 0x82: la voz se para
	ld (ix+000h),000h		;4e6a   ; +0x00 que suena
o_deja:		; Sale sin tocar mas esta voz
	pop hl			;4e6e
	pop hl			;4e6f
	exx			;4e70   ; cambia de registros
	jp voz_siguiente		;4e71   ; voz_siguiente: La ficha siguiente, 0x28 bytes mas alla
o_vibrato:		; 0x83: vibrato
	ld (ix+003h),a		;4e74   ; +0x03 temblor
	ret			;4e77
o_envolvente:		; 0x88: envolvente
	ld (ix+002h),a		;4e78   ; +0x02 envolvente
	ret			;4e7b
o_portamento:		; 0x84: la nota no salta al tono, se acerca de A en A
	and a			;4e7c
	jr z,o_portamento_no		;4e7d   ; o_portamento_no: Con 0, ya no
	ld (ix+020h),a		;4e7f   ; el paso
	set 0,(ix+00ch)		;4e82   ; +0x0C mas avisos
	ld (ix+013h),000h		;4e86   ; +0x13 la nota
	ret			;4e8a
o_portamento_no:		; Con 0, ya no
	res 0,(ix+00ch)		;4e8b   ; +0x0C mas avisos
	ret			;4e8f
o_transporta:		; 0x89: sube o baja tantos semitonos
	cp 080h		;4e90
	jr z,o_sin_transporte		;4e92   ; o_sin_transporte: 0x80: ninguno
	add a,(ix+004h)		;4e94   ; +0x04 cuanto se transporta
	ld (ix+004h),a		;4e97   ; +0x04 cuanto se transporta
	ret			;4e9a
o_sin_transporte:		; 0x80: ninguno
	ld (ix+004h),000h		;4e9b   ; +0x04 cuanto se transporta
	ret			;4e9f
o_escribe:		; 0x8D: un valor en cualquier byte de la ficha
	ld c,a			;4ea0
	push ix		;4ea1
	pop hl			;4ea3
	add hl,bc			;4ea4
	inc de			;4ea5   ; al parametro
	ld a,(de)			;4ea6
	ld (hl),a			;4ea7
	ret			;4ea8
o_ruido_paso:		; 0x8E: cuanto cambia el ruido por cuadro
	ld (ix+01ch),a		;4ea9   ; +0x1C tono de llegada, byte bajo
	ret			;4eac
o_ruido:		; 0x8F: suma al periodo del ruido; con 0, a cero
	and a			;4ead
	jr z,o_ruido_pon		;4eae   ; o_ruido_pon: De 0 a 31
	add a,(ix+01dh)		;4eb0   ; +0x1D tono de llegada, byte alto, o el ruido
	and 01fh		;4eb3
o_ruido_pon:		; De 0 a 31
	ld (ix+01dh),a		;4eb5   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;4eb8
o_que_suena:		; 0x90: tono, ruido y como
	ld (ix+000h),a		;4eb9   ; +0x00 que suena
	ret			;4ebc
o_volumen:		; 0x8A: sube o baja el volumen
	ld c,(ix+001h)		;4ebd   ; +0x01 volumen
	and a			;4ec0
	jp p,o_volumen_mas		;4ec1   ; o_volumen_mas: Hasta 15
	add a,c			;4ec4
	jr c,o_volumen_pon		;4ec5   ; o_volumen_pon: 0x87: el volumen tal cual
	ld (ix+001h),000h		;4ec7   ; +0x01 volumen
	ret			;4ecb
o_volumen_mas:		; Hasta 15
	add a,c			;4ecc
	cp 010h		;4ecd
	jr c,o_volumen_pon		;4ecf   ; o_volumen_pon: 0x87: el volumen tal cual
	ld a,00fh		;4ed1
o_volumen_pon:		; 0x87: el volumen tal cual
	ld (ix+001h),a		;4ed3   ; +0x01 volumen
	ret			;4ed6
o_toca:		; 0x8B: toca otro sonido; si le quita esta voz, lo deja
	ld b,(ix+014h)		;4ed7   ; +0x14 que sonido es
	push bc			;4eda
	call pide		;4edb   ; pide: Toca el sonido A sin tocar los registros de quien llama
	pop bc			;4ede
	ld a,b			;4edf
	cp (ix+014h)		;4ee0   ; +0x14 que sonido es
	ret z			;4ee3
	jp o_deja		;4ee4   ; o_deja: Sale sin tocar mas esta voz
o_avisa:		; 0x91: pone bits en 7D00
	ld hl,07d00h		;4ee7   ; 0x7D00 aviso del sonido, para el BASIC
	or (hl)			;4eea
	ld (hl),a			;4eeb
	ret			;4eec
o_transporta_tabla:		; 0x9C: transporta segun las vueltas que queden
	sub (ix+010h)		;4eed   ; +0x10 repeticion de dentro
	ld c,a			;4ef0
	inc de			;4ef1   ; al parametro
	ld a,(de)			;4ef2
	ld l,a			;4ef3
	inc de			;4ef4   ; al parametro
	ld a,(de)			;4ef5
	ld h,a			;4ef6
	add hl,bc			;4ef7
	ld a,(hl)			;4ef8
	add a,(ix+004h)		;4ef9   ; +0x04 cuanto se transporta
	ld (ix+004h),a		;4efc   ; +0x04 cuanto se transporta
	ret			;4eff
o_baja_volumen:		; 0x93: va bajando el volumen hasta un valor
	ld c,(ix+00bh)		;4f00   ; +0x0B avisos de la voz
	res 1,c		;4f03   ; ya no: repetida, no suena
	res 4,c		;4f05   ; bit 7 del dato: en vez de bajar, sube
	and a			;4f07
	jp p,o_baja_volumen_4F0D		;4f08
	set 4,c		;4f0b
o_baja_volumen_4F0D:
	and 00fh		;4f0d
	ld (ix+01ah),a		;4f0f   ; +0x1A hasta que volumen
	inc de			;4f12   ; al parametro
	ld a,(de)			;4f13
	ld (ix+018h),a		;4f14   ; +0x18 lo deprisa que cambia el volumen
	ld (ix+019h),b		;4f17   ; +0x19 cuenta del volumen
	set 5,c		;4f1a
	and a			;4f1c
	jr nz,o_baja_marca		;4f1d   ; o_baja_marca: Con paso 0, ya no
	res 5,c		;4f1f
o_baja_marca:		; Con paso 0, ya no
	ld (ix+00bh),c		;4f21   ; +0x0B avisos de la voz
	ret			;4f24
o_desliza:		; 0x94: desliza el tono
	ld b,(ix+00bh)		;4f25   ; +0x0B avisos de la voz
	res 6,b		;4f28
	and a			;4f2a
	jp p,o_desliza_paso		;4f2b   ; o_desliza_paso: El paso; con 0, no desliza
	set 6,b		;4f2e
o_desliza_paso:		; El paso; con 0, no desliza
	set 7,b		;4f30
	and 07fh		;4f32
	jr z,o_desliza_no		;4f34   ; o_desliza_no: Ya no
	ld (ix+020h),a		;4f36   ; +0x20 paso del deslizamiento
o_desliza_guarda:		; Lo apunta
	ld (ix+00bh),b		;4f39   ; +0x0B avisos de la voz
	ret			;4f3c
o_desliza_no:		; Ya no
	res 7,b		;4f3d
	jr o_desliza_guarda		;4f3f   ; o_desliza_guarda: Lo apunta
o_si_baja:		; 0x95: salta mientras el volumen no haya llegado
	bit 1,(ix+00bh)		;4f41   ; +0x0B avisos de la voz
	jp z,o_salta		;4f45   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4f48
	ret			;4f49
o_si_nuevo:		; 0x9E: salta si el sonido no se habia pedido ya
	bit 2,(ix+00ch)		;4f4a   ; +0x0C mas avisos
	jp nz,o_salta		;4f4e   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4f51
	ret			;4f52
o_si_fm:		; 0xA1: salta si hay FM
	ld a,(07d5dh)		;4f53   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;4f56
	ld a,(de)			;4f57
	jp m,o_salta		;4f58   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4f5b
	ret			;4f5c
o_si_psg:		; 0xA2: salta si no hay FM
	ld a,(07d5dh)		;4f5d   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;4f60
	ld a,(de)			;4f61
	jp p,o_salta		;4f62   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4f65
	ret			;4f66
o_si_audio:		; 0x85: salta si no es MSX-AUDIO
	ld a,(07d5dh)		;4f67   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;4f6a   ; MSX-AUDIO
	jp nz,o_salta		;4f6c   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4f6f
	ret			;4f70
o_velocidad:		; 0x96: la velocidad
	ld (ix+005h),a		;4f71   ; +0x05 lo deprisa que va
	ret			;4f74
o_ligada:		; 0x99: une o separa las notas
	ld a,(ix+000h)		;4f75   ; +0x00 que suena
	xor 010h		;4f78
	ld (ix+000h),a		;4f7a   ; +0x00 que suena
	dec de			;4f7d
	ret			;4f7e
o_llama:		; 0x9A: va a otra direccion y apunta por donde seguir
	ld c,a			;4f7f
	inc de			;4f80
	ld a,(de)			;4f81
	ld (ix+026h),e		;4f82   ; +0x26: por donde seguir
	ld (ix+027h),d		;4f85   ; +0x27 por donde seguir, byte alto
	ld e,c			;4f88
	ld d,a			;4f89
	dec de			;4f8a
	ret			;4f8b
o_vuelve:		; 0x9B: vuelve
	ld e,(ix+026h)		;4f8c   ; +0x26 por donde seguir, byte bajo
	ld d,(ix+027h)		;4f8f   ; +0x27 por donde seguir, byte alto
	ret			;4f92
o_canal:		; 0x98, 0x9A y 0x9B: el canal del chip
	ld (ix+006h),a		;4f93   ; +0x06 su voz
	ret			;4f96
o_corte:		; 0x9D: cuando se corta la nota
	ld (ix+015h),a		;4f97   ; +0x15 cuando se corta
	ret			;4f9a
o_funde:		; 0x9F: fundido de varias voces a la vez
	ld hl,07d02h		;4f9b   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	cp 0ffh		;4f9e   ; 0xFF lo quita
	jr nz,o_funde_pon		;4fa0   ; o_funde_pon: Volumen de llegada, sentido y rapidez
funde_quita:		; Todas las voces a su volumen, sin fundido
	res 5,(hl)		;4fa2   ; ya no: hay fundido
	ld a,00fh		;4fa4
	ld (07d16h),a		;4fa6   ; 0x7D16 volumen general
	ld bc,00028h		;4fa9
	ld hl,07d6bh		;4fac   ; 0x7D6B los avisos de la primera voz
	ld a,009h		;4faf
funde_quita_4FB1:
	res 3,(hl)		;4fb1
	add hl,bc			;4fb3
	dec a			;4fb4
	jr nz,funde_quita_4FB1		;4fb5
	ret			;4fb7
o_funde_pon:		; Volumen de llegada, sentido y rapidez
	ld c,a			;4fb8
	inc de			;4fb9   ; al parametro
	ld a,(de)			;4fba
	ld b,a			;4fbb
	and 00fh		;4fbc
	ld (07d15h),a		;4fbe   ; 0x7D15 volumen general al que va
	res 4,(hl)		;4fc1
	set 5,(hl)		;4fc3
	bit 7,b		;4fc5
	jr z,o_funde_pon_4FCB		;4fc7
	set 4,(hl)		;4fc9
o_funde_pon_4FCB:
	sub a			;4fcb
	ld (07d14h),a		;4fcc   ; 0x7D14 cuenta del volumen general
	inc de			;4fcf   ; al parametro
	ld a,(de)			;4fd0
	ld (07d13h),a		;4fd1   ; 0x7D13 cada cuantos cuadros baja el volumen general
	inc de			;4fd4   ; al parametro
	ld a,(de)			;4fd5
	and a			;4fd6
	jp m,o_funde_pon_4FDD		;4fd7
	ld (07d16h),a		;4fda   ; y desde que volumen, si no es negativo
o_funde_pon_4FDD:
	push de			;4fdd
	ld a,c			;4fde
	and 00fh		;4fdf   ; cuantas voces (mitad baja) y desde cual (mitad alta)
	ld b,a			;4fe1
	ld a,c			;4fe2
	rrca			;4fe3
	rrca			;4fe4
	rrca			;4fe5
	and 01eh		;4fe6
	ld e,a			;4fe8
	ld d,000h		;4fe9
	ld hl,058c7h		;4feb
	add hl,de			;4fee
	ld e,(hl)			;4fef
	inc hl			;4ff0
	ld d,(hl)			;4ff1
	ld hl,0000bh		;4ff2
	add hl,de			;4ff5
	ld de,00028h		;4ff6   ; 0x28 bytes por ficha
o_funde_pon_4FF9:
	set 3,(hl)		;4ff9   ; cada una, marcada
	add hl,de			;4ffb
	dec b			;4ffc
	jp p,o_funde_pon_4FF9		;4ffd
	pop de			;5000
	ret			;5001
o_desafina:		; 0x97: desafina
	add a,(ix+021h)		;5002   ; +0x21 desafina
	ld (ix+021h),a		;5005   ; +0x21 desafina
	ret			;5008
o_doble:		; 0xA0: la voz suena tambien en otro canal, con su volumen e instrumento
	and a			;5009
	jr nz,o_doble_pon		;500a   ; o_doble_pon: Donde estan sus cuatro bytes
	res 0,(ix+00bh)		;500c   ; +0x0B avisos de la voz
	ret			;5010
o_doble_pon:		; Donde estan sus cuatro bytes
	set 0,(ix+00bh)		;5011   ; la otra voz, la que dobla a esta
	ld (ix+022h),e		;5015
	ld (ix+023h),d		;5018
	inc de			;501b
	inc de			;501c
	inc de			;501d
	ret			;501e
o_modo_tambores:		; 0x92: con MSX-MUSIC, pasa de tambores a nueve canales, o vuelve con 6
	ld hl,07d5dh		;501f   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 7,(hl)		;5022   ; hay FM
	ret p			;5024   ; sin FM no hay nada que hacer
	cp 006h		;5025
	jr z,o_modo_seis		;5027   ; o_modo_seis: De vuelta a seis canales y tambores
	bit 6,(hl)		;5029   ; sin tambores
	ret nz			;502b
	set 6,(hl)		;502c   ; sin tambores
	ld c,016h		;502e
	ld a,0ffh		;5030
	ld (07d38h),a		;5032   ; los tres instrumentos de esos canales, por mandar
	ld (07d39h),a		;5035   ; 0x7D39 tambores de antes
	ld (07d3ah),a		;5038   ; 0x7D3A lo ultimo mandado a los chips
	bit 5,(hl)		;503b   ; MSX-AUDIO
	jr z,o_modo_tambores_5041		;503d
	ld c,0a6h		;503f
o_modo_tambores_5041:
	push de			;5041
	ld de,07d4ch		;5042
	ld hl,07d55h		;5045
	ld b,003h		;5048
	call prepara_vol_56DF		;504a   ; sus tres teclas sueltas
	pop de			;504d
	sub a			;504e
	ld (07d44h),a		;504f
	ret			;5052
o_modo_seis:		; De vuelta a seis canales y tambores
	bit 6,(hl)		;5053
	ret z			;5055
	res 6,(hl)		;5056
	push de			;5058
	call prepara_5667		;5059   ; otra vez los tonos de los tambores
	pop de			;505c
	ld a,020h		;505d
	ld (07d44h),a		;505f
	ret			;5062
o_instrumento:		; 0xA3: el instrumento de FM
	ld hl,07d5dh		;5063   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 7,(hl)		;5066   ; hay FM
	jr z,o_instrumento_fin		;5068   ; o_instrumento_fin: Sin FM no se toca
	ld (ix+009h),a		;506a   ; +0x09 instrumento de FM
o_instrumento_fin:		; Sin FM no se toca
	ret			;506d
o_tambor:		; 0xA4: el tambor
	ld (ix+00ah),a		;506e   ; +0x0A octava o tambor
	ret			;5071
o_solo_fm:		; 0xA5: con FM, se salta la orden siguiente
	ld a,(07d5dh)		;5072   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;5075
	jp p,o_no_salta		;5076   ; o_no_salta: Ninguno
o_salta_una:		; Un byte mas
	inc de			;5079
	ret			;507a
o_no_salta:		; Ninguno
	dec de			;507b
	ret			;507c
o_solo_psg:		; 0xA6: sin FM, se salta la siguiente
	ld a,(07d5dh)		;507d   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;5080
	jp p,o_salta_una		;5081   ; o_salta_una: Un byte mas
	jr o_no_salta		;5084   ; o_no_salta: Ninguno
o_si_canal:		; 0xA7: salta si la voz esta en ese canal
	cp (ix+006h)		;5086   ; +0x06 su voz
	jr z,o_si_canal_508D		;5089   ; si es su voz
	inc de			;508b
	inc de			;508c
o_si_canal_508D:
	ret			;508d
o_si_voz_otra:		; Si no es su voz, mira la pareja siguiente
	inc de			;508e   ; si no, mira otra
	cp (ix+006h)		;508f   ; +0x06 su voz
	ld a,(de)			;5092
	jp z,o_salta		;5093   ; o_salta: 0x80: sigue en otra direccion
	inc de			;5096
	ret			;5097
o_forma:		; 0xA9: usa la envolvente propia del PSG: forma y rapidez
	and a			;5098
	jp z,o_forma_no		;5099   ; con 0, la quita
	ld (ix+002h),a		;509c   ; +0x02 envolvente
	set 4,(ix+001h)		;509f   ; volumen 16: el que manda es el PSG
	inc de			;50a3
	ld a,(de)			;50a4
	ld (ix+024h),a		;50a5   ; +0x24 periodo de la envolvente propia, byte bajo
	inc de			;50a8
	ld a,(de)			;50a9
	ld (ix+025h),a		;50aa   ; +0x25 periodo de la envolvente propia, byte alto
	ret			;50ad
o_forma_no:		; Vuelve a la envolvente del programa
	res 4,(ix+001h)		;50ae   ; +0x01 volumen
	inc de			;50b2
	ld a,(de)			;50b3
	ld (ix+002h),a		;50b4   ; +0x02 envolvente
	inc de			;50b7
	ret			;50b8

; ----------------------------------------------------------------------
; ===== NOTAS =====
; ----------------------------------------------------------------------
nota_misma:		; 0xE0 en adelante: la misma nota, otra vez
	ld a,(ix+013h)		;50b9   ; +0x13 la nota
	jp nota_pon		;50bc   ; nota_pon: La apunta
nota_tambor:		; 0xC0 a 0xDF: un tambor
	cp 0e0h		;50bf
	jp nc,nota_misma		;50c1   ; nota_misma: 0xE0 en adelante: la misma nota, otra vez
	sub 0c0h		;50c4   ; cuatro bytes cada uno
	jr c,nota_misma		;50c6   ; nota_misma: 0xE0 en adelante: la misma nota, otra vez
	add a,a			;50c8   ; x8: ocho bytes por tambor
	add a,a			;50c9   ; x2
	add a,a			;50ca   ; x4
	ld c,a			;50cb
	ld b,000h		;50cc
	ld a,(ix+009h)		;50ce   ; +0x09 instrumento de FM
	and a			;50d1
	jr z,tambor_psg		;50d2   ; tambor_psg: En el PSG: envolvente, deslizado y ruido
	ld hl,05c7bh		;50d4   ; con FM
	jp tambor_psg_50DD		;50d7
tambor_psg:		; En el PSG: envolvente, deslizado y ruido
	ld hl,05c43h		;50da
tambor_psg_50DD:
	add hl,bc			;50dd
	ld a,(hl)			;50de   ; el instrumento de FM
	ld (ix+009h),a		;50df   ; +0x09 instrumento de FM
	inc hl			;50e2
	ld a,(hl)			;50e3
	ld (ix+002h),a		;50e4   ; +0x02 envolvente
tambor_ruido:		; Su periodo de ruido y que suena
	inc hl			;50e7
	ld a,(hl)			;50e8
	ld c,a			;50e9
	inc hl			;50ea
	ld a,(hl)			;50eb
	ld b,a			;50ec
	and 01fh		;50ed
	ld (ix+01dh),a		;50ef   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (ix+00ah),a		;50f2   ; +0x0A octava o tambor
	ld a,b			;50f5
	and 060h		;50f6
	rlca			;50f8
	rlca			;50f9
	rlca			;50fa
	ld b,a			;50fb
	ld a,(ix+000h)		;50fc   ; +0x00 que suena
	and 0fch		;50ff
	or b			;5101
	ld (ix+000h),a		;5102   ; +0x00 que suena
	bit 7,(hl)		;5105   ; ¿desliza?
	jr nz,tambor_ruido_5110		;5107
	res 7,(ix+00bh)		;5109   ; +0x0B avisos de la voz
	jp tambor_vibra		;510d   ; tambor_vibra: Su vibrato
tambor_ruido_5110:
	ld a,c			;5110
tambor_desliza:		; Con deslizado
	call o_desliza		;5111   ; o_desliza: 0x94: desliza el tono
	ld c,000h		;5114
tambor_vibra:		; Su vibrato
	ld (ix+003h),c		;5116   ; +0x03 temblor
	inc hl			;5119
	ld a,(hl)			;511a
nota:		; Una nota: su periodo y lo que dura
	inc de			;511b
nota_pon:		; La apunta
	ex af,af'			;511c
	ld a,(ix+013h)		;511d   ; +0x13 la nota
	and a			;5120
	ex af,af'			;5121
	ld (ix+013h),a		;5122   ; +0x13 la nota
	call periodo		;5125   ; periodo: El periodo de la nota A, con su transporte y su desafinado
	ld a,(ix+013h)		;5128   ; +0x13 la nota
	and a			;512b
	jr z,nota_pon_5143		;512c
	bit 0,(ix+00ch)		;512e   ; +0x0C mas avisos
	jr z,nota_pon_5143		;5132
	ld (ix+01dh),b		;5134   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (ix+01ch),c		;5137   ; +0x1C tono de llegada, byte bajo
	ex af,af'			;513a
	jp z,nota_pon_5142		;513b
	ex af,af'			;513e
	jp nota_pon_5149		;513f
nota_pon_5142:
	ex af,af'			;5142
nota_pon_5143:
	ld (ix+017h),b		;5143   ; +0x17 periodo, byte alto
	ld (ix+016h),c		;5146   ; +0x16 periodo, byte bajo
nota_pon_5149:
	ld a,(de)			;5149
	cp 0e0h		;514a
	jp nc,nota_larga		;514c   ; nota_larga: Otra duracion
	ld a,(ix+012h)		;514f   ; si no la trae, la de costumbre
	jp nota_empieza		;5152   ; nota_empieza: La cuenta a cero, y la envolvente y el vibrato tambien si no esta ligada
nota_larga:		; Otra duracion
	sub 0e0h		;5155
	jp nz,nota_tabla		;5157   ; nota_tabla: 0xE1 en adelante: una de las de la tabla
	inc de			;515a   ; al parametro
	ld a,(de)			;515b
	jp nota_dura		;515c   ; nota_dura: La lee
nota_tabla:		; 0xE1 en adelante: una de las de la tabla
	ld hl,05cfch		;515f
	ld c,a			;5162
	ld b,000h		;5163
	add hl,bc			;5165
	ld a,(hl)			;5166
nota_dura:		; La lee
	inc de			;5167
nota_empieza:		; La cuenta a cero, y la envolvente y el vibrato tambien si no esta ligada
	ld (ix+00eh),a		;5168   ; +0x0E cuadros de la nota
	ld (ix+012h),a		;516b   ; +0x12 la duracion de antes
	ld hl,07d02h		;516e   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	sub a			;5171
	ld (ix+00dh),a		;5172   ; +0x0D cuadros que lleva la nota
	ld (ix+01fh),a		;5175   ; +0x1F por donde va el temblor
	ex af,af'			;5178
	jr z,nota_nueva		;5179   ; nota_nueva: Desde el principio
	bit 4,(ix+000h)		;517b   ; +0x00 que suena
	jr nz,nota_guarda		;517f   ; nota_guarda: Por donde sigue la partitura
nota_nueva:		; Desde el principio
	ld (ix+01eh),000h		;5181   ; +0x1E por donde va la envolvente
	set 2,(ix+00bh)		;5185   ; +0x0B avisos de la voz
	set 6,(hl)		;5189
nota_guarda:		; Por donde sigue la partitura
	res 1,(ix+00ch)		;518b   ; +0x0C mas avisos
	set 7,(hl)		;518f
	ld (ix+008h),d		;5191   ; +0x08 la partitura, byte alto
	ld (ix+007h),e		;5194   ; +0x07 la partitura, byte bajo
	exx			;5197   ; cambia de registros
	ld d,(ix+000h)		;5198   ; +0x00 que suena
	ld e,(ix+00bh)		;519b   ; +0x0B avisos de la voz
	ld c,(ix+00ch)		;519e   ; +0x0C mas avisos
	exx			;51a1   ; cambia de registros
	ret			;51a2
periodo:		; El periodo de la nota A, con su transporte y su desafinado
	ld bc,00000h		;51a3
	and a			;51a6
	ret z			;51a7
	bit 3,(ix+000h)		;51a8   ; bit 3: la nota es el periodo del ruido
	jr nz,periodo_ruido		;51ac   ; periodo_ruido: La nota, al ruido
	add a,(ix+004h)		;51ae   ; +0x04 cuanto se transporta
	add a,a			;51b1   ; x2
	ld c,a			;51b2
	ld a,(ix+009h)		;51b3   ; +0x09 instrumento de FM
	and a			;51b6
	jr z,periodo_psg		;51b7   ; periodo_psg: PSG
	ld hl,058e1h		;51b9
	jp periodo_lee		;51bc   ; periodo_lee: De la tabla
periodo_psg:		; PSG
	ld hl,059a1h		;51bf
periodo_lee:		; De la tabla
	add hl,bc			;51c2
	ld c,(hl)			;51c3
	inc hl			;51c4
	ld b,(hl)			;51c5
	ld a,(ix+021h)		;51c6   ; +0x21 desafina
	and a			;51c9
	ret z			;51ca
	ld h,000h		;51cb
	jp p,periodo_desafina		;51cd   ; periodo_desafina: El desafinado, con signo
	dec h			;51d0
periodo_desafina:		; El desafinado, con signo
	ld l,a			;51d1
	add hl,bc			;51d2
	ld c,l			;51d3
	ld b,h			;51d4
	ret			;51d5
periodo_ruido:		; La nota, al ruido
	ld c,a			;51d6
	add a,(ix+004h)		;51d7   ; +0x04 cuanto se transporta
	dec a			;51da
	ld (ix+01dh),a		;51db   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;51de

; ----------------------------------------------------------------------
; ===== ENVOLVENTE Y VIBRATO =====
; ----------------------------------------------------------------------
envolvente:		; El volumen de este cuadro
	ld hl,05df5h		;51df
	ld c,a			;51e2
	ld b,000h		;51e3
	add hl,bc			;51e5
	ld e,(hl)			;51e6
	inc hl			;51e7
	ld d,(hl)			;51e8
	ex de,hl			;51e9
	ld c,(ix+01eh)		;51ea   ; +0x1E por donde va la envolvente
	add hl,bc			;51ed
	ld a,(hl)			;51ee
	and a			;51ef
	jp p,env_paso		;51f0   ; env_paso: Un paso mas
	cp 080h		;51f3
	jr nz,env_orden		;51f5   ; env_orden: 0x81 a 0x84: ordenes
	dec hl			;51f7
	ld a,(hl)			;51f8
	jp env_suma		;51f9   ; env_suma: Mas el volumen de la voz, sin pasar de cero
env_orden:		; 0x81 a 0x84: ordenes
	call orden_curva		;51fc   ; orden_curva: Ordenes de las envolventes y los vibratos
env_paso:		; Un paso mas
	inc c			;51ff
	ld (ix+01eh),c		;5200   ; +0x1E por donde va la envolvente
env_suma:		; Mas el volumen de la voz, sin pasar de cero
	add a,(ix+001h)		;5203   ; +0x01 volumen
	sub 00fh		;5206
	jp nc,env_guarda		;5208   ; env_guarda: El volumen de la voz
	sub a			;520b
env_guarda:		; El volumen de la voz
	ld (07d5fh),a		;520c   ; 0x7D5F volumen de esta voz
	ret			;520f
orden_curva:		; Ordenes de las envolventes y los vibratos
	cp 081h		;5210
	jp nz,curva_vuelve		;5212   ; curva_vuelve: 0x82: al principio
curva_salta:		; 0x81: al punto que diga el byte siguiente
	inc hl			;5215   ; a donde
	ld a,c			;5216
	ld c,(hl)			;5217
	sbc hl,bc		;5218
	sub c			;521a   ; el paso nuevo
	ld c,a			;521b
	dec hl			;521c
	ld a,(hl)			;521d
	ret			;521e
curva_vuelve:		; 0x82: al principio
	cp 082h		;521f
	jp nz,curva_espera		;5221   ; curva_espera: 0x83: se queda hasta que se suelte la nota
	sbc hl,bc		;5224
	ld a,(hl)			;5226
	ld c,000h		;5227
	ret			;5229
curva_espera:		; 0x83: se queda hasta que se suelte la nota
	cp 083h		;522a
	jp nz,curva_repite		;522c   ; curva_repite: 0x84: salta mientras no se suelte
	exx			;522f   ; al otro juego de registros: los avisos
	bit 2,e		;5230   ; ¿nota soltada?
	exx			;5232
	jr z,curva_suelta		;5233   ; curva_suelta: Ya soltada: sigue
	dec hl			;5235
	ld a,(hl)			;5236
	dec c			;5237
	ret			;5238
curva_suelta:		; Ya soltada: sigue
	inc c			;5239
	inc hl			;523a
	ld a,(hl)			;523b
	ret			;523c
curva_repite:		; 0x84: salta mientras no se suelte
	exx			;523d   ; al otro juego de registros: los avisos
	bit 2,e		;523e   ; ¿nota soltada?
	exx			;5240
	jr nz,curva_salta		;5241   ; curva_salta: 0x81: al punto que diga el byte siguiente
	inc c			;5243
	inc c			;5244
	inc hl			;5245
	inc hl			;5246
	ld a,(hl)			;5247
	ret			;5248
vibrato:		; Lo que se suma al periodo este cuadro
	ld hl,05d75h		;5249
	ld c,a			;524c
	ld b,000h		;524d
	add hl,bc			;524f
	ld e,(hl)			;5250
	inc hl			;5251
	ld d,(hl)			;5252
	ex de,hl			;5253
	ld c,(ix+01fh)		;5254   ; +0x1F por donde va el temblor
	add hl,bc			;5257
	ld a,(hl)			;5258
	and a			;5259
	jp p,vib_paso		;525a   ; vib_paso: Un paso mas
	cp 085h		;525d
	jp nc,vib_paso		;525f   ; vib_paso: Un paso mas
	call orden_curva		;5262   ; orden_curva: Ordenes de las envolventes y los vibratos
vib_paso:		; Un paso mas
	inc c			;5265
	ld (ix+01fh),c		;5266   ; +0x1F por donde va el temblor
	ld e,(ix+003h)		;5269   ; +0x03 temblor
	bit 7,e		;526c   ; ¿desliza?
	jp z,vib_suma		;526e   ; bit 7: al reves
	cpl			;5271
	inc a			;5272
vib_suma:		; Se resta del periodo
	and a			;5273
	ret z			;5274
	ld b,000h		;5275
	ld c,a			;5277
	jp p,vib_pon		;5278   ; vib_pon: Lo apunta
	dec b			;527b
vib_pon:		; Lo apunta
	ld l,(ix+016h)		;527c   ; +0x16 periodo, byte bajo
	ld h,(ix+017h)		;527f   ; +0x17 periodo, byte alto
	ld a,h			;5282
	or l			;5283
	ret z			;5284
	ld a,h			;5285
	sbc hl,bc		;5286
	bit 6,e		;5288
	jp z,vib_pon_529E		;528a
	cp h			;528d
	jr z,vib_pon_529E		;528e
	bit 7,b		;5290
	jr z,vib_pon_5299		;5292
	ld (ix+016h),0ffh		;5294   ; el que sale, al tope
	ret			;5298
vib_pon_5299:
	ld (ix+016h),000h		;5299   ; +0x16 periodo, byte bajo
	ret			;529d
vib_pon_529E:
	ld (ix+016h),l		;529e   ; +0x16 periodo, byte bajo
	ld (ix+017h),h		;52a1   ; +0x17 periodo, byte alto
	ret			;52a4
portamento:		; Acerca el periodo que suena (+0x16) al de la nota (+0x1C)
	ld h,(ix+017h)		;52a5   ; +0x17 periodo, byte alto
	ld l,(ix+016h)		;52a8   ; +0x16 periodo, byte bajo
	ld a,l			;52ab   ; ¿HL = 0?
	or h			;52ac
	ret z			;52ad
	ld b,(ix+01dh)		;52ae   ; +0x1D tono de llegada, byte alto, o el ruido
	ld c,(ix+01ch)		;52b1   ; +0x1C tono de llegada, byte bajo
	ld a,(ix+009h)		;52b4   ; +0x09 instrumento de FM
	and a			;52b7
	jp nz,portamento_fm		;52b8   ; en FM se compara la octava aparte
	push hl			;52bb
	sbc hl,bc		;52bc
	pop hl			;52be
	ret z			;52bf   ; ya esta
	jr c,portamento_mas		;52c0   ; portamento_mas: PSG, hacia arriba
	ld a,l			;52c2
	sub (ix+020h)		;52c3   ; +0x20 paso del deslizamiento
	ld l,a			;52c6
	jr nc,portamento_menos		;52c7   ; portamento_menos: Sin pasarse
	dec h			;52c9
	jp portamento_menos		;52ca   ; portamento_menos: Sin pasarse
portamento_mas:		; PSG, hacia arriba
	ld a,l			;52cd
	add a,(ix+020h)		;52ce   ; +0x20 paso del deslizamiento
	ld l,a			;52d1
	jr nc,portamento_mas_52D5		;52d2
	inc h			;52d4
portamento_mas_52D5:
	push hl			;52d5
	and a			;52d6
	sbc hl,bc		;52d7
	pop hl			;52d9
	jr z,portamento_guarda		;52da   ; portamento_guarda: Lo apunta
	jr c,portamento_guarda		;52dc   ; portamento_guarda: Lo apunta
portamento_llega:		; Ya: justo en la nota
	ld (ix+017h),b		;52de   ; +0x17 periodo, byte alto
	ld (ix+016h),c		;52e1   ; +0x16 periodo, byte bajo
	ret			;52e4
portamento_menos:		; Sin pasarse
	push hl			;52e5
	and a			;52e6
	sbc hl,bc		;52e7
	pop hl			;52e9
	jr c,portamento_llega		;52ea   ; portamento_llega: Ya: justo en la nota
portamento_guarda:		; Lo apunta
	ld (ix+017h),h		;52ec   ; +0x17 periodo, byte alto
	ld (ix+016h),l		;52ef   ; +0x16 periodo, byte bajo
portamento_guarda_52F2:
	ret			;52f2
portamento_fm:		; FM: con la misma octava se compara el numero F
	ld a,h			;52f3
	cp b			;52f4
	jr nz,portamento_octava		;52f5   ; portamento_octava: De otra octava: suma o resta y, al pasar de 256, cambia de octava
	ld a,l			;52f7
	cp c			;52f8
	jr z,portamento_guarda_52F2		;52f9
	jr c,portamento_fm_5309		;52fb
	sub (ix+020h)		;52fd   ; +0x20 paso del deslizamiento
	jr c,portamento_fm_5305		;5300
portamento_fm_5302:
	cp c			;5302
	jr nc,portamento_fm_5311		;5303
portamento_fm_5305:
	ld (ix+016h),c		;5305   ; +0x16 periodo, byte bajo
	ret			;5308
portamento_fm_5309:
	add a,(ix+020h)		;5309   ; +0x20 paso del deslizamiento
	jr c,portamento_fm_5305		;530c
portamento_fm_530E:
	cp c			;530e
	jr nc,portamento_fm_5305		;530f
portamento_fm_5311:
	ld (ix+016h),a		;5311   ; +0x16 periodo, byte bajo
	ret			;5314
portamento_octava:		; De otra octava: suma o resta y, al pasar de 256, cambia de octava
	ld a,l			;5315
	jr c,portamento_octava_532F		;5316
	sub (ix+020h)		;5318   ; +0x20 paso del deslizamiento
	jr z,portamento_octava_531F		;531b
	jr nc,portamento_fm_5311		;531d
portamento_octava_531F:
	sub 001h		;531f
	ld l,a			;5321
	dec h			;5322
	dec h			;5323
	ld (ix+017h),h		;5324   ; +0x17 periodo, byte alto
	ld a,h			;5327
	cp b			;5328
	jr nz,portamento_octava_5340		;5329
	ld a,l			;532b
	jp portamento_fm_5302		;532c
portamento_octava_532F:
	add a,(ix+020h)		;532f   ; +0x20 paso del deslizamiento
	jr nc,portamento_fm_5311		;5332
	inc a			;5334
	ld l,a			;5335
	inc h			;5336
	inc h			;5337
	ld (ix+017h),h		;5338   ; +0x17 periodo, byte alto
	ld a,h			;533b
	cp b			;533c
	ld a,l			;533d
	jr z,portamento_fm_530E		;533e
portamento_octava_5340:
	ld (ix+016h),l		;5340   ; +0x16 periodo, byte bajo
	ret			;5343
ruido_cambia:		; El ruido cambia por cuadro
	ld a,(ix+01ch)		;5344   ; +0x1C tono de llegada, byte bajo
	and a			;5347
	ret z			;5348
	jp m,ruido_tono		;5349   ; ruido_tono: Negativo: sale del propio tono
	add a,(ix+01dh)		;534c   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (ix+01dh),a		;534f   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;5352
ruido_tono:		; Negativo: sale del propio tono
	ld a,(ix+016h)		;5353   ; +0x16 periodo, byte bajo
	rrca			;5356
	rrca			;5357
	and 01fh		;5358
	ld (ix+01dh),a		;535a   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;535d

; ----------------------------------------------------------------------
; ===== PREPARAR LO QUE VA A LOS CHIPS =====
; ----------------------------------------------------------------------
calla_chips:		; Mezclador cerrado y volumenes a cero
	ld a,0b8h		;535e
	ld (07d0ah),a		;5360   ; 0x7D0A PSG, R7: mezclador
	sub a			;5363
	ld (07d0bh),a		;5364   ; 0x7D0B PSG, volumen de A
	ld (07d0ch),a		;5367
	ld (07d0dh),a		;536a
	ld (07d0eh),a		;536d   ; 0x7D0E PSG, R13: la forma
	ld a,(07d5dh)		;5370   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;5373
	ret p			;5374   ; sin FM, ya esta
	and 040h		;5375
	xor 040h		;5377
	srl a		;5379
	ld (07d44h),a		;537b
	ld (07d45h),a		;537e
	sub a			;5381   ; los nueve canales de FM
	ld (07d20h),a		;5382   ; 0x7D20 tonos de FM, byte alto
	ld (07d21h),a		;5385
	ld (07d22h),a		;5388
	ld (07d23h),a		;538b
	ld (07d24h),a		;538e
	ld (07d25h),a		;5391
	ld (07d26h),a		;5394
	ld (07d27h),a		;5397
	ld (07d28h),a		;539a
	dec a			;539d
	ld (07d2fh),a		;539e
	ld (07d30h),a		;53a1
	ld (07d31h),a		;53a4
	ret			;53a7
voz_chip:		; El tono y el volumen de la voz, al canal que le toca
	exx			;53a8   ; al otro juego de registros: los avisos
	ld a,d			;53a9
	exx			;53aa
	ld b,a			;53ab
	bit 5,a		;53ac   ; bit 5: calla los demas
	call nz,calla_chips		;53ae   ; calla_chips: Mezclador cerrado y volumenes a cero
	exx			;53b1   ; cambia de registros
	ld a,e			;53b2
	bit 1,c		;53b3   ; ¿repetida, no suena?
	exx			;53b5   ; cambia de registros
	ret nz			;53b6
	bit 3,a		;53b7   ; ¿esta en el fundido?
	jr z,voz_chip_53DA		;53b9
	ld de,(07d16h)		;53bb   ; 0x7D16 volumen general
	ld a,(07d5fh)		;53bf   ; 0x7D5F volumen de esta voz
	cp 010h		;53c2   ; volumen 16: el que manda es el PSG
	jr c,voz_chip_53D1		;53c4
	ld a,(07d16h)		;53c6   ; 0x7D16 volumen general
	cp 00fh		;53c9   ; apagandose: suena como si fuera 15
	jp c,voz_chip_53DA		;53cb
	jp voz_chip_53D6		;53ce
voz_chip_53D1:
	add a,e			;53d1   ; su volumen, menos lo que haya bajado el fundido
	sub 00fh		;53d2
	jr nc,voz_chip_53D7		;53d4
voz_chip_53D6:
	sub a			;53d6
voz_chip_53D7:
	ld (07d5fh),a		;53d7   ; 0x7D5F volumen de esta voz
voz_chip_53DA:
	ld e,(ix+016h)		;53da   ; +0x16 periodo, byte bajo
	ld d,(ix+017h)		;53dd   ; +0x17 periodo, byte alto
	ld c,(ix+006h)		;53e0   ; +0x06 su voz
	exx			;53e3   ; al otro juego de registros: los avisos
	bit 0,e		;53e4   ; ¿suena tambien en otro canal?
	exx			;53e6
	jp z,canal		;53e7   ; canal: Un canal: FM si tiene instrumento, PSG si no
	ld a,(ix+013h)		;53ea   ; +0x13 la nota
	and a			;53ed
	ret z			;53ee   ; callada
	push bc			;53ef
	ld h,(ix+009h)		;53f0   ; +0x09 instrumento de FM
	ld a,(07d5fh)		;53f3   ; 0x7D5F volumen de esta voz
	ld l,a			;53f6
	push hl			;53f7
	ld l,(ix+022h)		;53f8
	ld h,(ix+023h)		;53fb
	push hl			;53fe
	ld a,(hl)			;53ff
	and a			;5400   ; volumen propio o el de la voz
	jp p,doble_primera		;5401   ; doble_primera: La primera
	exx			;5404   ; al otro juego de registros: los avisos
	bit 3,e		;5405   ; y la segunda voz, igual
	exx			;5407
	ld a,(ix+001h)		;5408   ; +0x01 volumen
	jp z,voz_chip_5418		;540b
	ld hl,(07d16h)		;540e   ; 0x7D16 volumen general
	add a,l			;5411
	sub 00fh		;5412
	jp nc,voz_chip_5418		;5414
	sub a			;5417
voz_chip_5418:
	ld (07d5fh),a		;5418   ; 0x7D5F volumen de esta voz
doble_primera:		; La primera
	push de			;541b
	call canal		;541c   ; canal: Un canal: FM si tiene instrumento, PSG si no
	pop de			;541f
	pop hl			;5420
	pop bc			;5421
	ld a,(hl)			;5422
	add a,c			;5423
	and 07fh		;5424
	sub 00fh		;5426
	jr nc,doble_segunda		;5428   ; su volumen
	sub a			;542a
doble_segunda:		; El segundo canal, con su instrumento, octava y desafinado
	ld (07d5fh),a		;542b   ; 0x7D5F volumen de esta voz
	inc hl			;542e
	ld a,(hl)			;542f
	ld (ix+009h),a		;5430   ; +0x09 instrumento de FM
	inc hl			;5433
	ld c,(hl)			;5434
	inc hl			;5435
	and a			;5436
	ld a,(hl)			;5437
	jp nz,doble_fm		;5438   ; en el PSG, la octava divide
	and 0f0h		;543b
	jr z,doble_desafina		;543d   ; doble_desafina: El desafinado, con signo
	jp m,doble_aguda		;543f   ; doble_aguda: Una octava mas grave
doble_grave:		; Una octava mas aguda
	srl d		;5442
	rr e		;5444
	sub 010h		;5446
	jr nz,doble_grave		;5448   ; doble_grave: Una octava mas aguda
	jp doble_desafina		;544a   ; doble_desafina: El desafinado, con signo
doble_aguda:		; Una octava mas grave
	sla e		;544d
	rl d		;544f
	add a,010h		;5451
	jr nz,doble_aguda		;5453   ; doble_aguda: Una octava mas grave
	jp doble_desafina		;5455   ; doble_desafina: El desafinado, con signo
doble_fm:		; En FM se suma a la octava
	and 0f0h		;5458
	rrca			;545a   ; de 16 en 16
	rrca			;545b
	rrca			;545c
	add a,d			;545d
	and 00fh		;545e   ; la octava
	ld d,a			;5460
doble_desafina:		; El desafinado, con signo
	ld a,b			;5461
	ld b,000h		;5462
	bit 7,c		;5464
	jr z,doble_toca		;5466   ; doble_toca: La segunda
	dec b			;5468
doble_toca:		; La segunda
	ex de,hl			;5469
	add hl,bc			;546a
	ex de,hl			;546b
	pop bc			;546c
	push af			;546d
	ld a,(hl)			;546e
	and 00fh		;546f
	ld c,a			;5471
	call canal		;5472   ; canal: Un canal: FM si tiene instrumento, PSG si no
	pop af			;5475
	ld (ix+009h),a		;5476   ; +0x09 instrumento de FM
	ret			;5479
canal:		; Un canal: FM si tiene instrumento, PSG si no
	ld a,(ix+009h)		;547a   ; +0x09 instrumento de FM
	and a			;547d
	jp z,canal_psg		;547e   ; canal_psg: Un canal del PSG
	bit 0,b		;5481
	jp z,tambores		;5483   ; tambores: El tambor de la voz, si suena ruido
	ld hl,07d17h		;5486   ; 0x7D17 tonos de FM, byte bajo
	ld b,000h		;5489
	add hl,bc			;548b
	ld c,009h		;548c
	ld a,d			;548e   ; sin periodo: apagado
	or e			;548f
	jr nz,canal_fm		;5490   ; canal_fm: Tono, tecla, instrumento y volumen
	add hl,bc			;5492
	ld (hl),000h		;5493
	add hl,bc			;5495
	ld (hl),01fh		;5496
	jp tambores		;5498   ; tambores: El tambor de la voz, si suena ruido
canal_fm:		; Tono, tecla, instrumento y volumen
	ld (hl),e			;549b
	add hl,bc			;549c
	ld a,(ix+00ah)		;549d   ; +0x0A octava o tambor
	and 020h		;54a0   ; sostenida
	or d			;54a2
	or 080h		;54a3
	exx			;54a5   ; al otro juego de registros: los avisos
	bit 2,e		;54a6   ; ¿nota soltada?
	exx			;54a8
	jr z,canal_tecla		;54a9   ; canal_tecla: La tecla
	set 4,a		;54ab
canal_tecla:		; La tecla
	ld (hl),a			;54ad
	ld a,(07d02h)		;54ae   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;54b1   ; nota nueva
	jr z,canal_instrumento		;54b3   ; canal_instrumento: El instrumento
	bit 6,a		;54b5   ; nota nueva: hay que volver a pulsar
	jr z,canal_instrumento		;54b7   ; canal_instrumento: El instrumento
	set 6,(hl)		;54b9
canal_instrumento:		; El instrumento
	add hl,bc			;54bb
	ld a,(07d5dh)		;54bc   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;54bf   ; MSX-AUDIO
	jp z,canal_music		;54c1   ; en MSX-AUDIO, su numero
	push hl			;54c4
	add hl,bc			;54c5
	ld a,(ix+009h)		;54c6   ; +0x09 instrumento de FM
	ld (hl),a			;54c9
	pop hl			;54ca
	ld c,b			;54cb
	jp canal_volumen		;54cc   ; canal_volumen: El volumen va al reves
canal_music:		; En MSX-MUSIC, los 15 de la ROM del chip o el propio
	ld a,(ix+009h)		;54cf   ; +0x09 instrumento de FM
	ld b,a			;54d2
	cp 010h		;54d3
	jr c,canal_propio		;54d5   ; canal_propio: De 16 en adelante, el propio
	sub a			;54d7
canal_propio:		; De 16 en adelante, el propio
	rlca			;54d8
	rlca			;54d9
	rlca			;54da
	rlca			;54db
	ld c,a			;54dc
	jr nz,canal_volumen		;54dd   ; canal_volumen: El volumen va al reves
	ld a,(07d5bh)		;54df   ; 0x7D5B instrumento propio
	cp b			;54e2   ; ¿es otro?
	jr z,canal_volumen		;54e3   ; canal_volumen: El volumen va al reves
	ld a,b			;54e5
	set 7,a		;54e6
	ld (07d5bh),a		;54e8   ; 0x7D5B instrumento propio
canal_volumen:		; El volumen va al reves
	ld a,(07d5fh)		;54eb   ; 0x7D5F volumen de esta voz
	xor 00fh		;54ee
	or c			;54f0
	ld (hl),a			;54f1

; ----------------------------------------------------------------------
; ===== TAMBORES DE FM =====
; ----------------------------------------------------------------------
tambores:		; El tambor de la voz, si suena ruido
	exx			;54f2   ; al otro juego de registros: los avisos
	bit 1,d		;54f3   ; ¿suena ruido?
	exx			;54f5
	ret z			;54f6
	ld a,(ix+00ah)		;54f7   ; +0x0A octava o tambor
	and 007h		;54fa
	cp 005h		;54fc   ; cinco tambores; de 5 en adelante, el ruido del PSG
	ld b,000h		;54fe
	jr c,tambor_fm		;5500   ; tambor_fm: Uno de los cinco
	sub 005h		;5502
	ld c,a			;5504
	ld a,e			;5505   ; ¿DE = 0?
	or d			;5506
	jr nz,tambor_ruido_psg		;5507   ; tambor_ruido_psg: Al ruido del PSG
	ld (07d5fh),a		;5509   ; 0x7D5F volumen de esta voz
	jp psg_sin_ruido		;550c   ; psg_sin_ruido: Cierra el ruido de su canal
tambor_ruido_psg:		; Al ruido del PSG
	ld de,00000h		;550f
	jp psg_con_ruido		;5512   ; psg_con_ruido: Abre el ruido
tambor_fm:		; Uno de los cinco
	ld c,a			;5515
	ld hl,05583h		;5516
	add hl,bc			;5519
	ld a,e			;551a   ; ¿DE = 0?
	or d			;551b
	jr nz,tambor_pulsa		;551c   ; tambor_pulsa: Suena
	call tambor_quita		;551e   ; tambor_quita: Lo suelta
	ld e,00fh		;5521
	jp tambor_donde		;5523   ; tambor_donde: El registro y la mitad que le toca
tambor_quita:		; Lo suelta
	ld a,(hl)			;5526   ; el bit de ese tambor, a cero
	xor 0ffh		;5527
	ld b,a			;5529
	ld a,(07d44h)		;552a
	and b			;552d
	ld (07d44h),a		;552e
	ld (07d45h),a		;5531
	ret			;5534
tambor_pulsa:		; Suena
	exx			;5535   ; al otro juego de registros: los avisos
	bit 2,e		;5536   ; ¿nota soltada?
	exx			;5538
	jr nz,tambor_nuevo		;5539   ; tambor_nuevo: Y si es nota nueva, se vuelve a pulsar
	call tambor_quita		;553b   ; tambor_quita: Lo suelta
	jp tambor_volumen		;553e   ; tambor_volumen: Su volumen, al reves
tambor_nuevo:		; Y si es nota nueva, se vuelve a pulsar
	ld a,(07d44h)		;5541
	or (hl)			;5544
	ld (07d44h),a		;5545
	ld a,(07d02h)		;5548   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;554b   ; nota nueva
	jr nz,tambor_volumen		;554d   ; tambor_volumen: Su volumen, al reves
	ld a,(07d45h)		;554f
	or (hl)			;5552
	ld (07d45h),a		;5553
tambor_volumen:		; Su volumen, al reves
	ld a,(07d5fh)		;5556   ; 0x7D5F volumen de esta voz
	xor 00fh		;5559
	ld e,a			;555b
tambor_donde:		; El registro y la mitad que le toca
	ld hl,07d2fh		;555c
	ld a,c			;555f
	cp 003h		;5560
	jr c,tambor_donde2		;5562   ; tambor_donde2: Los otros
	inc hl			;5564
tambor_donde2:		; Los otros
	cp 001h		;5565
	jr c,tambor_mitad		;5567   ; tambor_mitad: Mitad alta o baja
	inc hl			;5569
	inc a			;556a
tambor_mitad:		; Mitad alta o baja
	and 001h		;556b
	jr nz,tambor_alta		;556d   ; tambor_alta: La mitad alta
	ld a,(hl)			;556f
	and 0f0h		;5570
	or e			;5572
	ld (hl),a			;5573
	ret			;5574
tambor_alta:		; La mitad alta
	ld a,(hl)			;5575
	and 00fh		;5576   ; la mitad baja se queda
	rlc e		;5578   ; a la mitad alta
	rlc e		;557a
	rlc e		;557c
	rlc e		;557e
	or e			;5580
	ld (hl),a			;5581   ; las dos mitades
	ret			;5582

; ----------------------------------------------------------------------
; DATOS tambores_bits: El bit de cada tambor en el registro 0x0E
;   0x5583..0x5588  (5 bytes)
DATA_tambores_bits:
	defb 010h,008h,001h,002h,004h	; 5583

; ======================================================================
; CODIGO 0x5588..0x5651  (201 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PSG =====
; ----------------------------------------------------------------------
canal_psg:		; Un canal del PSG
	ld a,e			;5588   ; ¿DE = 0?
	or d			;5589
	jr nz,canal_psg_5597		;558a
	exx			;558c   ; al otro juego de registros: los avisos
	bit 2,d		;558d   ; ¿sin tocar el volumen?
	exx			;558f
	ret nz			;5590
	ld (07d5fh),a		;5591   ; 0x7D5F volumen de esta voz
	jp forma_mira		;5594   ; forma_mira: ¿Suena con la envolvente propia del PSG?
canal_psg_5597:
	ld a,(07d5fh)		;5597   ; 0x7D5F volumen de esta voz
	and a			;559a
	jr nz,forma_mira		;559b   ; forma_mira: ¿Suena con la envolvente propia del PSG?
	exx			;559d   ; al otro juego de registros: los avisos
	bit 2,d		;559e   ; ¿sin tocar el volumen?
	exx			;55a0
	ret nz			;55a1
forma_mira:		; ¿Suena con la envolvente propia del PSG?
	bit 4,a		;55a2
	jp z,psg_tono		;55a4   ; psg_tono: Con tono
	bit 2,(ix+00bh)		;55a7   ; +0x0B avisos de la voz
	jr z,forma_espera		;55ab   ; forma_espera: No le toca todavia
	ld a,(07d11h)		;55ad   ; la forma que hay puesta
	xor (ix+002h)		;55b0   ; +0x02 envolvente
	and 07fh		;55b3
	jr nz,forma_otra		;55b5   ; forma_otra: Es otra forma
	ld a,(07d12h)		;55b7   ; 0x7D12 de que sonido es la forma
	cp (ix+014h)		;55ba   ; de quien es
	ld a,(ix+002h)		;55bd   ; +0x02 envolvente
	jr nz,forma_nueva		;55c0   ; forma_nueva: Es otro sonido
	bit 7,a		;55c2   ; si es la misma y ya la puso, no se repite
	jp nz,forma_pon		;55c4   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
	ld hl,07d02h		;55c7   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,(hl)		;55ca
	jp nz,forma_pon		;55cc   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
	jp psg_tono		;55cf   ; psg_tono: Con tono
forma_otra:		; Es otra forma
	ld a,(ix+002h)		;55d2   ; +0x02 envolvente
forma_nueva:		; Es otro sonido
	bit 7,a		;55d5
	res 7,a		;55d7
	jp nz,forma_pon		;55d9   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
	ld hl,07d02h		;55dc   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,(hl)		;55df
	jp nz,forma_pon		;55e1   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
forma_espera:		; No le toca todavia
	set 1,(ix+00ch)		;55e4   ; +0x0C mas avisos
	ret			;55e8
forma_pon:		; La forma y su rapidez, a la espera de ir al PSG
	ld (07d0eh),a		;55e9   ; 0x7D0E PSG, R13: la forma
	ld a,(ix+024h)		;55ec   ; +0x24 periodo de la envolvente propia, byte bajo
	ld (07d0fh),a		;55ef   ; 0x7D0F PSG, R11: rapidez de la envolvente, byte bajo
	ld a,(ix+025h)		;55f2   ; +0x25 periodo de la envolvente propia, byte alto
	ld (07d10h),a		;55f5   ; 0x7D10 PSG, R12: byte alto
	ld a,(ix+014h)		;55f8   ; +0x14 que sonido es
	ld (07d12h),a		;55fb   ; 0x7D12 de que sonido es la forma
psg_tono:		; Con tono
	bit 0,b		;55fe
	jr nz,psg_ruido		;5600   ; psg_ruido: Con ruido
	ld de,00000h		;5602
psg_ruido:		; Con ruido
	bit 1,b		;5605
	ld b,000h		;5607
	jr nz,psg_con_ruido		;5609   ; psg_con_ruido: Abre el ruido
psg_sin_ruido:		; Cierra el ruido de su canal
	ld hl,05654h		;560b
	add hl,bc			;560e
	ld a,(07d0ah)		;560f   ; 0x7D0A PSG, R7: mezclador
	or (hl)			;5612
	jp psg_pon		;5613   ; psg_pon: Mezclador, volumen y periodo del canal
psg_con_ruido:		; Abre el ruido
	ld a,(ix+01dh)		;5616   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (07d09h),a		;5619   ; 0x7D09 PSG, R6: ruido
	ld hl,05651h		;561c
	add hl,bc			;561f
	ld a,(07d0ah)		;5620   ; 0x7D0A PSG, R7: mezclador
	and (hl)			;5623
psg_pon:		; Mezclador, volumen y periodo del canal
	push af			;5624
	ld hl,07d0bh		;5625   ; 0x7D0B PSG, volumen de A
	add hl,bc			;5628
	ld a,(hl)			;5629
	and a			;562a
	ld a,(07d5fh)		;562b   ; 0x7D5F volumen de esta voz
	jr z,psg_periodo		;562e   ; psg_periodo: El periodo
	exx			;5630   ; ¿se guarda el volumen que tuviera?
	bit 3,d		;5631   ; ¿la nota es el ruido?
	exx			;5633
	jr z,psg_periodo		;5634   ; psg_periodo: El periodo
	exx			;5636   ; al otro juego de registros: los avisos
	bit 2,d		;5637   ; ¿sin tocar el volumen?
	exx			;5639
	jr z,psg_periodo		;563a   ; psg_periodo: El periodo
	ld (hl),a			;563c
	pop af			;563d
	ld (07d0ah),a		;563e   ; 0x7D0A PSG, R7: mezclador
	ret			;5641
psg_periodo:		; El periodo
	ld (hl),a			;5642
	ld hl,07d03h		;5643   ; 0x7D03 registros del PSG
	sla c		;5646   ; x2
	add hl,bc			;5648
	ld (hl),e			;5649
	inc hl			;564a
	ld (hl),d			;564b
	pop af			;564c
	ld (07d0ah),a		;564d   ; 0x7D0A PSG, R7: mezclador
	ret			;5650

; ----------------------------------------------------------------------
; DATOS psg_bits: Los bits del mezclador: tres para abrir y tres para cerrar
;   0x5651..0x5657  (6 bytes)
DATA_psg_bits:
	defb 0f7h,0efh,0dfh,008h,010h,020h	; 5651

; ======================================================================
; CODIGO 0x5657..0x57fc  (421 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PREPARAR LOS CHIPS =====
; ----------------------------------------------------------------------
prepara:		; Apunta que chip hay y lo deja en su sitio
	ld (07d5dh),a		;5657   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;565a
	jp z,prepara_fin		;565b   ; prepara_fin: Sin instrumento propio ni nota nueva
	ld b,009h		;565e
	bit 6,a		;5660   ; sin tambores no hace falta su tono
	call z,prepara_5667		;5662
	jr prepara_vol_56C9		;5665
prepara_5667:
	ld hl,05a93h		;5667   ; los tonos de los tambores
	ld bc,0067ch		;566a
	bit 5,a		;566d
	jr z,prepara_tono		;566f   ; prepara_tono: Registro y valor
	ld de,0000ch		;5671   ; los del MSX-AUDIO, 12 bytes mas alla
	add hl,de			;5674
	ld c,0c0h		;5675
prepara_tono:		; Registro y valor
	ld a,(hl)			;5677
	inc hl			;5678
	out (c),a		;5679
	inc c			;567b
	ld a,(hl)			;567c
	out (c),a		;567d
	inc hl			;567f
	dec c			;5680
	call espera_chip		;5681   ; espera_chip: Una espera entre escrituras al chip
	djnz prepara_tono		;5684   ; prepara_tono: Registro y valor
	ld a,c			;5686
	cp 07ch		;5687
	jr z,prepara_music		;5689   ; prepara_music: Los volumenes de los tambores del MSX-MUSIC, a cero
prepara_op:		; Los operadores de los tambores del MSX-AUDIO
	ld c,030h		;568b
prepara_reg:		; Un registro
	ld a,b			;568d
	or c			;568e
	out (0c0h),a		;568f   ; registro del MSX-AUDIO
	ld a,(hl)			;5691
	out (0c1h),a		;5692   ; su valor
	inc hl			;5694
	and 000h		;5695
	and 000h		;5697
	ld a,c			;5699
	add a,020h		;569a
	ld c,a			;569c
	cp 0b0h		;569d
	jr nz,prepara_reg		;569f   ; prepara_reg: Un registro
	inc b			;56a1
	ld a,b			;56a2
	cp 006h		;56a3
	jr nz,prepara_op		;56a5   ; prepara_op: Los operadores de los tambores del MSX-AUDIO
	ld hl,0ffffh		;56a7
	ld (07d58h),hl		;56aa
	ld (07d59h),hl		;56ad
	ret			;56b0
prepara_music:		; Los volumenes de los tambores del MSX-MUSIC, a cero
	ld bc,00336h		;56b1
	ld hl,07d58h		;56b4
prepara_vol:		; Uno
	ld a,c			;56b7
	out (07ch),a		;56b8   ; registro del MSX-MUSIC
	ld a,0ffh		;56ba
	out (07dh),a		;56bc   ; su valor
	ld (hl),a			;56be
	inc c			;56bf
	inc hl			;56c0
	call espera_chip		;56c1   ; espera_chip: Una espera entre escrituras al chip
	djnz prepara_vol		;56c4   ; prepara_vol: Uno
	ld b,006h		;56c6
	ret			;56c8
prepara_vol_56C9:
	call prepara_vol_56CE		;56c9
	jr prepara_copia_56FD		;56cc
prepara_vol_56CE:
	ld a,(07d5dh)		;56ce   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;56d1   ; MSX-AUDIO
	ld c,0a0h		;56d3
	jr nz,prepara_vol_56D9		;56d5
	ld c,010h		;56d7
prepara_vol_56D9:
	ld de,07d46h		;56d9
	ld hl,07d4fh		;56dc
prepara_vol_56DF:
	ld a,c			;56df
	cp 019h		;56e0
	jp c,prepara_vol_56EC		;56e2
	out (0c0h),a		;56e5   ; registro del MSX-AUDIO
	sub a			;56e7
	out (0c1h),a		;56e8   ; su valor
	jr prepara_copia		;56ea   ; prepara_copia: Y su copia
prepara_vol_56EC:
	out (07ch),a		;56ec   ; registro del MSX-MUSIC
	sub a			;56ee
	out (07dh),a		;56ef   ; su valor
prepara_copia:		; Y su copia
	ld (de),a			;56f1
	ld (hl),0ffh		;56f2
	inc de			;56f4
	inc hl			;56f5
	inc c			;56f6
	call espera_corta		;56f7   ; espera_corta: Solo la llamada y el `ret`
	djnz prepara_vol_56DF		;56fa
	ret			;56fc
prepara_copia_56FD:
	ld a,(07d5dh)		;56fd   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 5,a		;5700   ; MSX-AUDIO
	jr z,prepara_fin		;5702   ; prepara_fin: Sin instrumento propio ni nota nueva
	ld hl,07d32h		;5704
	ld de,07d33h		;5707
	ld bc,00011h		;570a
	ld (hl),0ffh		;570d
	ldir		;570f
	ld a,001h		;5711   ; registro 1 del MSX-AUDIO
	out (0c0h),a		;5713   ; registro del MSX-AUDIO
	sub a			;5715
	out (0c1h),a		;5716   ; su valor
prepara_fin:		; Sin instrumento propio ni nota nueva
	sub a			;5718
	ld (07d5bh),a		;5719   ; 0x7D5B instrumento propio
	sub a			;571c
	ld (07d02h),a		;571d   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ld (07d11h),a		;5720   ; 0x7D11 la forma puesta en el PSG
	dec a			;5723
	ld (07d0ch),a		;5724

; ----------------------------------------------------------------------
; ===== PARAR, PAUSAR Y TOCAR =====
; ----------------------------------------------------------------------
calla_todo:		; Las trece voces paradas y los chips callados
	push ix		;5727
	ld ix,07d60h		;5729   ; la primera voz
	ld de,00028h		;572d
	ld b,00ah		;5730
	sub a			;5732
calla_voz:		; Una voz
	ld (ix+000h),a		;5733   ; +0x00 que suena
	add ix,de		;5736
	djnz calla_voz		;5738   ; calla_voz: Una voz
	pop ix		;573a
	ld a,(07d02h)		;573c   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	res 5,a		;573f   ; ya no: hay fundido
	ld (07d02h),a		;5741   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ld a,00fh		;5744
	ld (07d16h),a		;5746   ; 0x7D16 volumen general
calla_voz_5749:
	di			;5749
	call calla_chips		;574a   ; calla_chips: Mezclador cerrado y volumenes a cero
	push ix		;574d
	push iy		;574f
	call a_los_chips		;5751   ; a_los_chips: Manda solo lo que ha cambiado
	pop iy		;5754
	pop ix		;5756
	ld a,(07d5dh)		;5758   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	ret			;575b
pide:		; Toca el sonido A sin tocar los registros de quien llama
	push bc			;575c
	push de			;575d
	push hl			;575e   ; lo guarda todo
	push ix		;575f
	di			;5761   ; sin interrupciones mientras reparte
	call pon_sonido		;5762   ; pon_sonido: Reparte las voces del sonido A
	ei			;5765
	pop ix		;5766
	pop hl			;5768
	pop de			;5769
	pop bc			;576a
	ret			;576b

; ----------------------------------------------------------------------
; ===== FUNDIDO =====
; ----------------------------------------------------------------------
funde:		; Fundido de B voces desde la 0, con rapidez A, hasta C; con el bit 7, hacia arriba
	di			;576c
	push de			;576d
	push hl			;576e
	push ix		;576f
	ld (07d13h),a		;5771   ; 0x7D13 cada cuantos cuadros baja el volumen general
	sub a			;5774
	ld (07d14h),a		;5775   ; 0x7D14 cuenta del volumen general
	ld ix,07d60h		;5778   ; la primera voz
funde_577C:
	ld e,a			;577c
	ld a,(ix+000h)		;577d   ; +0x00 que suena
	and a			;5780
	ld a,e			;5781
	jr z,funde_578B		;5782
	or (ix+00bh)		;5784   ; las que suenan
	set 3,(ix+00bh)		;5787   ; +0x0B avisos de la voz
funde_578B:
	ld de,00028h		;578b   ; 0x28 bytes por ficha
	add ix,de		;578e
	djnz funde_577C		;5790
	pop ix		;5792
	push af			;5794
	ld hl,07d02h		;5795   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,c		;5798
	res 7,c		;579a
	jr nz,funde_arriba		;579c   ; funde_arriba: Hacia arriba
	res 4,(hl)		;579e   ; ya no: fundido hacia arriba
	ld a,c			;57a0
	ld (07d15h),a		;57a1   ; 0x7D15 volumen general al que va
	ld c,000h		;57a4
	jr funde_pon		;57a6   ; funde_pon: En marcha; si ya habia otro, desde donde iba
funde_arriba:		; Hacia arriba
	set 4,(hl)		;57a8   ; fundido hacia arriba
	ld a,c			;57aa
	ld (07d15h),a		;57ab   ; 0x7D15 volumen general al que va
	ld c,00fh		;57ae
funde_pon:		; En marcha; si ya habia otro, desde donde iba
	pop af			;57b0
	bit 5,(hl)		;57b1   ; hay fundido
	set 5,(hl)		;57b3   ; hay fundido
	jr z,funde_pon_57BB		;57b5
	bit 3,a		;57b7
	jr nz,funde_pon_57BF		;57b9
funde_pon_57BB:
	ld a,c			;57bb
	ld (07d16h),a		;57bc   ; 0x7D16 volumen general
funde_pon_57BF:
	pop hl			;57bf
	pop de			;57c0
	ei			;57c1
	ret			;57c2
sonido_elige:		; 0 pausa, 1 sigue, 2 borra el aviso, y lo demas lo lee
	and a			;57c3
	jr nz,sigue_sonido3_57D0		;57c4
pausa_sonido:		; Pide pausa
	ld a,003h		;57c6
pausa_pon:		; La apunta
	ld (07d02h),a		;57c8   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ret			;57cb
sigue_sonido3:		; Quita la pausa
	ld a,001h		;57cc
	jr pausa_pon		;57ce   ; pausa_pon: La apunta
sigue_sonido3_57D0:
	cp 001h		;57d0
	jr z,sigue_sonido3		;57d2   ; sigue_sonido3: Quita la pausa
	cp 002h		;57d4
	jr nz,lee_aviso		;57d6   ; lee_aviso: El aviso del sonido, y lo borra
	sub a			;57d8
	ld (07d00h),a		;57d9   ; 0x7D00 aviso del sonido, para el BASIC
	ret			;57dc
lee_aviso:		; El aviso del sonido, y lo borra
	di			;57dd
	ld a,(07d00h)		;57de   ; 0x7D00 aviso del sonido, para el BASIC
	push af			;57e1
	sub a			;57e2
	ld (07d00h),a		;57e3   ; 0x7D00 aviso del sonido, para el BASIC
	pop af			;57e6
	ei			;57e7
	ret			;57e8

; ----------------------------------------------------------------------
; ===== PONER EN MARCHA UN SONIDO =====
; ----------------------------------------------------------------------
pon_sonido:		; Reparte las voces del sonido A
	ld c,a			;57e9
	add a,a			;57ea   ; x2
	ld e,a			;57eb
	ld d,000h		;57ec
	ld hl,05d0dh		;57ee   ; la tabla de los sonidos
	add hl,de			;57f1
	ld e,(hl)			;57f2
	inc hl			;57f3
	ld d,(hl)			;57f4
	ex de,hl			;57f5
	ld a,(hl)			;57f6
	inc hl			;57f7
	and a			;57f8
	jr nz,$+48		;57f9   ; si empieza por 0, lo que sigue es codigo
	jp (hl)			;57fb

; ----------------------------------------------------------------------
; DATOS para_sonido3: Codigo al que nadie salta: para la voz de un sonido si
;   aun es suya
;   0x57fc..0x5829  (45 bytes)
DATA_para_sonido3:
	defb 0e1h,07eh,087h,05fh,016h,000h,023h,0e5h,021h,0c7h,058h,019h,05eh,023h,056h,0d5h	; 57fc  .~._..#.!.X.^#V.
	defb 0ddh,0e1h,0ddh,07eh,011h,0feh,0ffh,020h,010h,0ddh,07eh,014h,0b9h,020h,00ah,0ddh	; 580c  ...~... ..~.. ..
	defb 07eh,000h,0a7h,028h,004h,0ddh,036h,000h,001h,0e1h,07eh,023h,0a7h	; 581c  ~..(..6...~#.

; ======================================================================
; CODIGO 0x5829..0x58c7  (158 bytes)
; ======================================================================


pon_reparto:		; Cuantas voces; con el bit 7, hay dos versiones
	ld b,a			;5829
	jp p,pon_voz		;582a   ; pon_voz: En que ficha va
	ld a,(07d5dh)		;582d   ; sin FM...
	and a			;5830
	jp p,pon_psg		;5831   ; pon_psg: La direccion de la version del PSG
	inc hl			;5834
	jp pon_cuantas		;5835   ; pon_cuantas: Con el bit 7 sigue siendo FM: 11 bytes por voz
pon_psg:		; La direccion de la version del PSG
	ld a,(hl)			;5838   ; ...se va a la del PSG
	inc hl			;5839
	ld h,(hl)			;583a
	ld l,a			;583b
	ld b,(hl)			;583c
pon_cuantas:		; Con el bit 7 sigue siendo FM: 11 bytes por voz
	inc hl			;583d
	ld a,b			;583e
	and 07fh		;583f
	jp nz,pon_voz		;5841   ; pon_voz: En que ficha va
	jp (hl)			;5844   ; cero voces: codigo
pon_voz:		; En que ficha va
	ld a,(hl)			;5845
	inc hl			;5846
	push hl			;5847
	add a,a			;5848   ; x2
	ld e,a			;5849
	ld d,000h		;584a
	ld hl,058c7h		;584c
	add hl,de			;584f
	ld e,(hl)			;5850
	inc hl			;5851
	ld d,(hl)			;5852
	pop hl			;5853
	ld a,(hl)			;5854
	and a			;5855
	jr z,pon_para		;5856   ; un 0: esa voz se para
	ld a,(de)			;5858
	bit 6,a		;5859   ; bit 6: esta voz no se deja quitar
	ret nz			;585b
	push de			;585c
	pop ix		;585d
	ld (ix+00ch),000h		;585f   ; +0x0C mas avisos
	and a			;5863
	jr z,pon_nueva		;5864   ; pon_nueva: De quien es
	ld a,c			;5866   ; ¿ya era de este sonido?
	cp (ix+014h)		;5867   ; +0x14 que sonido es
	jr nz,pon_nueva		;586a   ; pon_nueva: De quien es
	set 2,(ix+00ch)		;586c   ; se apunta que se repite
	jp pon_formato		;5870   ; pon_formato: 9 u 11 bytes
pon_nueva:		; De quien es
	ld (ix+014h),c		;5873   ; +0x14 que sonido es
pon_formato:		; 9 u 11 bytes
	ld a,(07d5dh)		;5876   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;5879
	jp m,pon_larga		;587a   ; pon_larga: Con instrumento y tambor
pon_corta:		; Sin instrumento: para el PSG
	ld (ix+009h),000h		;587d   ; +0x09 instrumento de FM
	ld (ix+00ah),000h		;5881   ; +0x0A octava o tambor
	ld c,009h		;5885
	jp pon_copia		;5887   ; pon_copia: Copia su cabecera
pon_larga:		; Con instrumento y tambor
	bit 7,b		;588a
	jr z,pon_corta		;588c   ; pon_corta: Sin instrumento: para el PSG
	ld c,00bh		;588e
pon_copia:		; Copia su cabecera
	ld a,b			;5890
	ld b,000h		;5891
	ldir		;5893
	ld b,a			;5895
	ld c,(ix+014h)		;5896   ; +0x14 que sonido es
	ld a,(ix+005h)		;5899   ; para que la primera nota salga en el primer cuadro
	cpl			;589c
	inc a			;589d
	ld (ix+00fh),a		;589e   ; +0x0F cuenta del tiempo
	sub a			;58a1
	ld (ix+00bh),a		;58a2   ; +0x0B avisos de la voz
	ld (ix+00dh),a		;58a5   ; +0x0D cuadros que lleva la nota
	ld (ix+015h),a		;58a8   ; +0x15 cuando se corta
	ld (ix+021h),a		;58ab   ; +0x21 desafina
	ld (ix+013h),a		;58ae   ; +0x13 la nota
	ld (ix+01ch),a		;58b1   ; +0x1C tono de llegada, byte bajo
	ld (ix+01dh),a		;58b4   ; +0x1D tono de llegada, byte alto, o el ruido
	inc a			;58b7
	ld (ix+00eh),a		;58b8   ; +0x0E cuadros de la nota
	jr pon_otra		;58bb   ; pon_otra: La voz siguiente
pon_para:		; Parada
	ld (de),a			;58bd
	inc hl			;58be
pon_otra:		; La voz siguiente
	dec b			;58bf
	ld a,b			;58c0
	and 07fh		;58c1
	jp nz,pon_voz		;58c3   ; pon_voz: En que ficha va
	ret			;58c6

; ----------------------------------------------------------------------
; DATOS fichas_voz: Donde esta la ficha de cada voz
;   0x58c7..0x58e1  (26 bytes)
DATA_fichas_voz:
	defw 07d60h,07d88h,07db0h,07dd8h,07e00h,07e28h,07e50h	; 58c7
	defw 07e78h,07ea0h,07ec8h,07ef0h,07f18h,07f40h	; 58d5

; ----------------------------------------------------------------------
; DATOS notas_fm: Numero F y octava de las 96 notas del FM
;   0x58e1..0x59a1  (192 bytes)
DATA_notas_fm:
	defw 07f68h,00101h,00110h,00120h,00131h,00143h,00157h,0016bh,00181h,00198h,001b0h,001cah	; 58e1
	defw 001e5h,00301h,00310h,00320h,00331h,00343h,00357h,0036bh,00381h,00398h,003b0h,003cah	; 58f9
	defw 003e5h,00501h,00510h,00520h,00531h,00543h,00557h,0056bh,00581h,00598h,005b0h,005cah	; 5911
	defw 005e5h,00701h,00710h,00720h,00731h,00743h,00757h,0076bh,00781h,00798h,007b0h,007cah	; 5929
	defw 007e5h,00901h,00910h,00920h,00931h,00943h,00957h,0096bh,00981h,00998h,009b0h,009cah	; 5941
	defw 009e5h,00b01h,00b10h,00b20h,00b31h,00b43h,00b57h,00b6bh,00b81h,00b98h,00bb0h,00bcah	; 5959
	defw 00be5h,00d01h,00d10h,00d20h,00d31h,00d43h,00d57h,00d6bh,00d81h,00d98h,00db0h,00dcah	; 5971
	defw 00de5h,00f01h,00f10h,00f20h,00f31h,00f43h,00f57h,00f6bh,00f81h,00f98h,00fb0h,00fcah	; 5989

; ----------------------------------------------------------------------
; DATOS notas_psg: Periodo de las 121 notas del PSG
;   0x59a1..0x5a93  (242 bytes)
DATA_notas_psg:
	defw 00fe5h,00ffch,00f1ch,00e40h,00d74h,00cb4h,00bfch,00b50h,00aach,00a14h,00984h,008fch	; 59a1
	defw 00878h,007feh,0078eh,00720h,006bah,0065ah,005feh,005a8h,00556h,0050ah,004c2h,0047eh	; 59b9
	defw 0043ch,003ffh,003c7h,00390h,0035dh,0032dh,002ffh,002d4h,002abh,00285h,00261h,0023fh	; 59d1
	defw 0021eh,001ffh,001e3h,001c8h,001aeh,00196h,0017fh,0016ah,00155h,00142h,00130h,0011fh	; 59e9
	defw 0010fh,000ffh,000f1h,000e4h,000d7h,000cbh,000bfh,000b5h,000aah,000a1h,00098h,0008fh	; 5a01
	defw 00087h,0007fh,00078h,00072h,0006bh,00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h	; 5a19
	defw 00043h,0003fh,0003ch,00039h,00035h,00032h,0002fh,0002dh,0002ah,00028h,00026h,00023h	; 5a31
	defw 00021h,0001fh,0001eh,0001ch,0001ah,00019h,00017h,00016h,00015h,00014h,00013h,00011h	; 5a49
	defw 00010h,0000fh,0000fh,0000eh,0000dh,0000ch,0000bh,0000bh,0000ah,0000ah,00009h,00008h	; 5a61
	defw 00008h,00007h,00007h,00007h,00006h,00006h,00005h,00005h,00005h,00005h,00004h,00004h	; 5a79
	defw 00004h	; 5a91

; ----------------------------------------------------------------------
; DATOS prepara_music_datos: Tonos y volumenes de los tambores del MSX-MUSIC:
;   registro y valor
;   0x5a93..0x5a9f  (12 bytes)
DATA_prepara_music_datos:
	defb 016h,020h	; 5a93
	defb 017h,050h	; 5a95
	defb 018h,0c0h	; 5a97
	defb 026h,005h	; 5a99
	defb 027h,000h	; 5a9b
	defb 028h,001h	; 5a9d

; ----------------------------------------------------------------------
; DATOS prepara_audio_datos: Los del MSX-AUDIO
;   0x5a9f..0x5aab  (12 bytes)
DATA_prepara_audio_datos:
	defb 0a6h,080h	; 5a9f
	defb 0a7h,060h	; 5aa1
	defb 0a8h,013h	; 5aa3
	defb 0b6h,000h	; 5aa5
	defb 0b7h,000h	; 5aa7
	defb 0b8h,010h	; 5aa9

; ----------------------------------------------------------------------
; DATOS prepara_ops: Los seis operadores de los tambores del MSX-AUDIO:
;   registros 0x30, 0x50, 0x70 y 0x90
;   0x5aab..0x5ac3  (24 bytes)
DATA_prepara_ops:
	defb 002h,03fh,0f8h,046h	; 5aab
	defb 00eh,03fh,0f8h,046h	; 5aaf
	defb 00fh,03fh,0f8h,047h	; 5ab3
	defb 008h,03fh,0f8h,046h	; 5ab7
	defb 000h,03fh,0f8h,046h	; 5abb
	defb 000h,03fh,0f8h,045h	; 5abf

; ----------------------------------------------------------------------
; DATOS instrumentos: 48 instrumentos de FM de 8 bytes, del 1 en adelante
;   0x5ac3..0x5c43  (384 bytes)
DATA_instrumentos:
	defb 061h,021h,014h,047h,0ffh,051h,024h,016h	; 5ac3  a!.G.Q$.
	defb 003h,041h,05fh,047h,0f4h,0e4h,0d5h,032h	; 5acb  .A_G...2
	defb 003h,011h,064h,005h,0d3h,0b2h,0e1h,0f6h	; 5ad3  ..d.....
	defb 071h,071h,024h,005h,05ch,043h,018h,026h	; 5adb  qq$.\C.&
	defb 022h,021h,01dh,005h,099h,063h,004h,016h	; 5ae3  "!...c..
	defb 031h,033h,008h,002h,07ah,052h,03fh,01ah	; 5aeb  13..zR?.
	defb 061h,021h,01ch,007h,073h,072h,016h,007h	; 5af3  a!..sr..
	defb 023h,021h,065h,047h,0fah,061h,008h,006h	; 5afb  #!eG.a..
	defb 061h,061h,01ah,046h,065h,072h,010h,009h	; 5b03  aa.Fer..
	defb 061h,061h,04ch,007h,0e5h,094h,030h,016h	; 5b0b  aaL...0.
	defb 013h,002h,048h,041h,0f0h,0e4h,0f0h,0c4h	; 5b13  ..HA....
	defb 0b9h,0d1h,026h,002h,0ffh,0f1h,030h,0e1h	; 5b1b  ..&...0.
	defb 051h,050h,04ah,005h,0f7h,0f5h,001h,033h	; 5b23  QPJ....3
	defb 011h,011h,017h,004h,0c2h,0c1h,0f0h,051h	; 5b2b  .......Q
	defb 061h,045h,014h,002h,0e3h,0ddh,05ch,013h	; 5b33  aE....\.
	defb 030h,030h,00bh,017h,0f0h,0e0h,002h,0ffh	; 5b3b  00......
	defb 000h,000h,005h,002h,0f0h,0e0h,002h,0ffh	; 5b43  ........
	defb 043h,042h,000h,000h,0a0h,080h,0f0h,0f0h	; 5b4b  CB......
	defb 061h,020h,000h,004h,083h,0f0h,030h,0f5h	; 5b53  a ....0.
	defb 061h,020h,000h,005h,083h,0f0h,030h,0f5h	; 5b5b  a ....0.
	defb 020h,061h,04ah,007h,0f7h,0f5h,001h,033h	; 5b63   aJ....3
	defb 021h,025h,000h,005h,0d0h,0f2h,000h,005h	; 5b6b  !%......
	defb 005h,002h,080h,01dh,021h,0f0h,073h,03ah	; 5b73  ....!.s:
	defb 030h,030h,00bh,017h,0f0h,0e0h,002h,0ffh	; 5b7b  00......
	defb 000h,000h,005h,002h,0f0h,0e0h,002h,0ffh	; 5b83  ........
	defb 027h,020h,000h,003h,0fah,0f8h,0f0h,0ffh	; 5b8b  ' ......
	defb 000h,002h,000h,005h,0f0h,0f0h,0f0h,0fdh	; 5b93  ........
	defb 040h,00fh,000h,007h,0f7h,0d4h,090h,044h	; 5b9b  @......D
	defb 021h,000h,000h,005h,0f6h,0f0h,060h,0f1h	; 5ba3  !.....`.
	defb 0a1h,000h,000h,005h,0ffh,030h,000h,0f1h	; 5bab  .....0..
	defb 020h,023h,000h,003h,0f7h,0f9h,040h,0ffh	; 5bb3   #....@.
	defb 02fh,020h,000h,005h,0ffh,0ffh,000h,00fh	; 5bbb  / ......
	defb 0a0h,028h,002h,005h,0ffh,0ffh,000h,00fh	; 5bc3  .(......
	defb 030h,020h,000h,003h,0f8h,0f9h,0f0h,0ffh	; 5bcb  0 ......
	defb 032h,020h,005h,004h,0c6h,0f6h,0f0h,0ffh	; 5bd3  2 ......
	defb 06fh,020h,00fh,015h,074h,0f0h,0f0h,0f4h	; 5bdb  o ..t...
	defb 0a0h,000h,000h,006h,0f2h,0f1h,020h,0ffh	; 5be3  ...... .
	defb 0a0h,000h,000h,005h,0f2h,0f1h,010h,0ffh	; 5beb  ........
	defb 041h,021h,000h,004h,070h,060h,000h,0ffh	; 5bf3  A!..p`..
	defb 060h,022h,006h,006h,020h,0f0h,000h,001h	; 5bfb  `".. ...
	defb 060h,020h,000h,004h,0f3h,0f2h,070h,063h	; 5c03  ` ....pc
	defb 06ch,020h,000h,004h,0f3h,0f2h,070h,063h	; 5c0b  l ....pc
	defb 020h,026h,00fh,007h,0f3h,0f2h,070h,063h	; 5c13   &....pc
	defb 000h,000h,006h,00ch,0f0h,0f0h,0f0h,0ffh	; 5c1b  ........
	defb 06ch,028h,000h,006h,0f5h,0f9h,025h,03fh	; 5c23  l(....%?
	defb 0a1h,000h,008h,007h,0f6h,0f0h,020h,0f2h	; 5c2b  ...... .
	defb 024h,001h,0c0h,003h,0f8h,0f6h,020h,0f0h	; 5c33  $..... .
	defb 000h,002h,000h,005h,0f0h,0f0h,0f0h,0fdh	; 5c3b  ........

; ----------------------------------------------------------------------
; DATOS tambores_psg: Los 7 tambores del PSG: instrumento, envolvente,
;   deslizado, ruido y nota
;   0x5c43..0x5c7b  (56 bytes)
DATA_tambores_psg:
	defb 000h,002h,000h,044h,019h,000h,000h,000h	; 5c43  ...D....
	defb 000h,00eh,000h,04fh,019h,000h,000h,000h	; 5c4b  ...O....
	defb 000h,00fh,000h,044h,019h,000h,000h,000h	; 5c53  ...D....
	defb 000h,00eh,000h,04fh,019h,000h,000h,000h	; 5c5b  ...O....
	defb 000h,00eh,000h,044h,019h,000h,000h,000h	; 5c63  ...D....
	defb 000h,002h,041h,0e1h,027h,000h,000h,000h	; 5c6b  ..A.'...
	defb 000h,002h,041h,0a0h,018h,000h,000h,000h	; 5c73  ..A.....

; ----------------------------------------------------------------------
; DATOS tambores_fm: Los 7 del FM
;   0x5c7b..0x5cb3  (56 bytes)
DATA_tambores_fm:
	defb 001h,000h,000h,041h,019h,000h,000h,000h	; 5c7b  ...A....
	defb 001h,000h,000h,040h,019h,000h,000h,000h	; 5c83  ...@....
	defb 001h,00fh,000h,041h,019h,000h,000h,000h	; 5c8b  ...A....
	defb 001h,000h,000h,043h,019h,000h,000h,000h	; 5c93  ...C....
	defb 001h,000h,000h,044h,019h,000h,000h,000h	; 5c9b  ...D....
	defb 000h,002h,041h,0e1h,027h,000h,000h,000h	; 5ca3  ..A.'...
	defb 000h,002h,041h,0a0h,018h,000h,000h,000h	; 5cab  ..A.....

; ======================================================================
; CODIGO 0x5cb3..0x5cfd  (74 bytes)
; ======================================================================


o_recuerda:		; 0xAA: acaba y vuelve a tocar la musica que habia antes
	ld a,(07d01h)		;5cb3   ; 0x7D01 la musica que hay que recordar
	and a			;5cb6   ; no habia ninguna
	jp z,o_acaba		;5cb7   ; o_acaba: 0x82: la voz se para
	ld b,(ix+014h)		;5cba   ; el sonido que acaba
	push bc			;5cbd
	call pide		;5cbe   ; toca el de antes
	pop bc			;5cc1
	ld a,b			;5cc2
	cp (ix+014h)		;5cc3   ; si le ha quitado la voz, esta no se para
	jp z,o_acaba		;5cc6   ; o_acaba: 0x82: la voz se para
	jp o_deja		;5cc9   ; o_deja: Sale sin tocar mas esta voz
guarda_musica:		; La llama el propio sonido 0x0C al empezar: apunta que musica sonaba
	ld ix,07d60h		;5ccc   ; la primera voz
	ld b,009h		;5cd0
	ld de,00028h		;5cd2
guarda_voz:		; Una voz
	ld a,(ix+000h)		;5cd5   ; +0x00 que suena
	and a			;5cd8
	jr z,guarda_otra		;5cd9   ; guarda_otra: La voz siguiente
	ld a,(ix+014h)		;5cdb   ; +0x14 que sonido es
	cp 020h		;5cde   ; un ruido: no se guarda
	jr nc,guarda_sigue		;5ce0   ; guarda_sigue: Y sigue leyendo el sonido por donde iba
	cp c			;5ce2
	jr z,guarda_sigue		;5ce3   ; el mismo sonido: tampoco
	push af			;5ce5
	push bc			;5ce6
	call calla_todo		;5ce7   ; calla la musica
	pop bc			;5cea
	pop af			;5ceb
	jr guarda_apunta		;5cec   ; guarda_apunta: 0 si no sonaba nada
guarda_otra:		; La voz siguiente
	add ix,de		;5cee
	djnz guarda_voz		;5cf0   ; guarda_voz: Una voz
	sub a			;5cf2
guarda_apunta:		; 0 si no sonaba nada
	ld (07d01h),a		;5cf3   ; 0x7D01 la musica que hay que recordar
guarda_sigue:		; Y sigue leyendo el sonido por donde iba
	pop hl			;5cf6
	ld a,(hl)			;5cf7
	inc hl			;5cf8
	and a			;5cf9
	jp pon_reparto		;5cfa   ; pon_reparto: Cuantas voces; con el bit 7, hay dos versiones

; ----------------------------------------------------------------------
; DATOS duraciones: Las duraciones de 0xE1 a 0xF0
;   0x5cfd..0x5d0d  (16 bytes)
DATA_duraciones:
	defb 001h,002h,003h,004h,006h,008h,00ch,010h,018h,020h,030h,009h,012h,01eh,024h,02ah	; 5cfd  ......... 0...$*

; ----------------------------------------------------------------------
; DATOS sonidos: Los 53 sonidos, del 0x00 al 0x34. Los que no existen apuntan
;   a otro que si
;   0x5d0d..0x5d77  (106 bytes)
DATA_sonidos:
	defw 05fd5h,05fech,06370h,06370h,06448h,06448h,0706dh,0706dh	; 5d0d
	defw 0706dh,0706dh,0706dh,0706dh,0706dh,0706dh,0706dh,07143h	; 5d1d
	defw 0753ch,0764ch,0764ch,0764ch,0764ch,0764ch,0764ch,0764ch	; 5d2d
	defw 0764ch,0764ch,0764ch,0764ch,0764ch,0764ch,0764ch,0764ch	; 5d3d
	defw 0764ch,076cdh,076ebh,0773ah,0778bh,077aah,077d1h,0782bh	; 5d4d
	defw 07866h,078b0h,078d9h,07936h,0796fh,0796fh,079a6h,07a02h	; 5d5d
	defw 07a7dh,07af6h,07b2ah,07bb8h,07c12h	; 5d6d

; ----------------------------------------------------------------------
; DATOS vibratos: Donde empieza cada uno de los siete vibratos
;   0x5d77..0x5d85  (14 bytes)
DATA_vibratos:
	defw 05d85h,05d8eh,05d9bh,05da8h,05dbdh,05dc6h,05dceh	; 5d77

; ----------------------------------------------------------------------
; DATOS vibratos_datos: Sus pasos
;   0x5d85..0x5df7  (114 bytes)
DATA_vibratos_datos:
	defb 002h,001h,000h,0ffh,0feh,0ffh,000h,001h,082h,000h,000h,000h,001h,000h,000h,000h	; 5d85  ................
	defb 000h,000h,0ffh,000h,000h,082h,000h,028h,000h,0d8h,0d8h,028h,032h,0ceh,0ceh,032h	; 5d95  .......(...(2..2
	defb 032h,0ceh,082h,000h,005h,000h,0fbh,000h,0fbh,000h,005h,000h,005h,000h,0fbh,000h	; 5da5  2...............
	defb 0fbh,000h,005h,000h,005h,000h,0fbh,082h,004h,002h,000h,0feh,0fch,0feh,000h,001h	; 5db5  ................
	defb 082h,0ceh,0d8h,0e2h,0ech,0f6h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; 5dc5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5dd5  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,003h,000h,0fdh,0fah,0fdh,000h,003h	; 5de5  ................
	defb 081h,008h	; 5df5

; ----------------------------------------------------------------------
; DATOS envolventes: Donde empieza cada una de las 16 envolventes
;   0x5df7..0x5e17  (32 bytes)
DATA_envolventes:
	defw 05e17h,05e45h,05e50h,05e59h,05e81h,05e90h,05eb4h,05edfh	; 5df7
	defw 05eech,05f27h,05f34h,05f37h,05f82h,05f8dh,05fa4h,05fabh	; 5e07

; ----------------------------------------------------------------------
; DATOS envolventes_datos: Sus volumenes, cuadro a cuadro
;   0x5e17..0x5fd5  (446 bytes)
DATA_envolventes_datos:
	defb 000h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 5e17  ................
	defb 00fh,00fh,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah	; 5e27  ................
	defb 00ah,009h,009h,009h,009h,008h,008h,008h,007h,007h,005h,005h,000h,080h,00fh,00eh	; 5e37  ................
	defb 00dh,00ch,00bh,00ah,008h,006h,004h,000h,080h,00fh,00dh,00bh,00ah,00ah,00ah,008h	; 5e47  ................
	defb 000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh	; 5e57  ................
	defb 00bh,00bh,00bh,00ah,00ah,00ah,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h	; 5e67  ................
	defb 006h,006h,005h,005h,004h,004h,003h,003h,000h,080h,00dh,00eh,00fh,00fh,00eh,00eh	; 5e77  ................
	defb 00dh,00dh,00ch,00ch,00bh,00ah,009h,008h,080h,000h,00fh,083h,00fh,00eh,00eh,00eh	; 5e87  ................
	defb 00dh,00dh,00dh,00ch,00ch,00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h	; 5e97  ................
	defb 008h,008h,008h,007h,007h,007h,005h,004h,003h,002h,001h,000h,080h,008h,00ch,00eh	; 5ea7  ................
	defb 00fh,083h,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah,00ah	; 5eb7  ................
	defb 009h,009h,009h,009h,009h,008h,008h,008h,008h,008h,007h,007h,007h,006h,006h,005h	; 5ec7  ................
	defb 005h,004h,004h,003h,002h,001h,000h,080h,008h,00bh,00dh,00eh,00fh,00fh,00fh,00eh	; 5ed7  ................
	defb 00dh,00ch,00bh,00ah,080h,00fh,00fh,00fh,00fh,00eh,00eh,00eh,00eh,00dh,00dh,00dh	; 5ee7  ................
	defb 00dh,00dh,00ch,00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ah	; 5ef7  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,009h,007h,007h,007h	; 5f07  ................
	defb 007h,007h,005h,005h,005h,005h,005h,003h,003h,003h,002h,002h,002h,002h,000h,080h	; 5f17  ................
	defb 00ah,00ch,00eh,00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00ch,080h,00fh,000h,080h	; 5f27  ................
	defb 000h,00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh	; 5f37  ................
	defb 00bh,00bh,00bh,00ah,00ah,00ah,000h,00ch,00ch,00bh,00bh,00ah,00ah,009h,009h,009h	; 5f47  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,007h,007h,007h,000h,009h,009h,009h,009h	; 5f57  ................
	defb 009h,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h,006h,006h,005h,005h,005h	; 5f67  ................
	defb 004h,004h,004h,003h,003h,002h,002h,001h,001h,000h,080h,00fh,00fh,00fh,00eh,00eh	; 5f77  ................
	defb 00dh,00ch,00bh,00ah,000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh	; 5f87  ................
	defb 00bh,00bh,00ah,00ah,00ah,009h,008h,007h,006h,005h,004h,000h,080h,00ch,00bh,008h	; 5f97  ................
	defb 006h,004h,000h,080h,00fh,00fh,00dh,00bh,009h,007h,00dh,083h,00eh,00eh,00dh,00dh	; 5fa7  ................
	defb 00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,009h,008h	; 5fb7  ................
	defb 008h,008h,008h,008h,007h,007h,007h,006h,006h,005h,005h,004h,004h,080h	; 5fc7  ..............

; ----------------------------------------------------------------------
; DATOS son_00: Sonido 0x00: silencio
;   0x5fd5..0x5fec  (23 bytes)
DATA_son_00:
	defb 001h,009h,001h,00fh,000h,000h,000h,000h,000h,0e0h,05fh,0a6h,0a3h,00ch,094h,0c3h	; 5fd5  .........._.....
	defb 038h,0e5h,030h,038h,030h,0e6h,082h	; 5fe5

; ----------------------------------------------------------------------
; DATOS son_01: Musica 0x01: el hospital, la hermana y el epilogo
;   0x5fec..0x6370  (900 bytes)
DATA_son_01:
	defb 086h,037h,060h,000h,001h,00dh,007h,000h,000h,066h,000h,058h,060h,004h,000h,001h	; 5fec  .7`......f.X`...
	defb 001h,00ah,007h,000h,000h,066h,001h,056h,060h,004h,000h,002h,001h,00bh,007h,000h	; 5ffc  .....f.V`.......
	defb 000h,066h,002h,0f5h,060h,003h,000h,003h,001h,009h,007h,000h,000h,066h,003h,0f3h	; 600c  .f..`........f..
	defb 060h,003h,000h,004h,001h,00dh,007h,000h,000h,066h,004h,01eh,062h,00eh,000h,005h	; 601c  `........f..b...
	defb 002h,00eh,000h,000h,000h,066h,005h,0f3h,062h,001h,001h,003h,000h,001h,00bh,009h	; 602c  .....f..b.......
	defb 001h,000h,066h,000h,058h,060h,001h,001h,00bh,009h,002h,000h,066h,001h,0f5h,060h	; 603c  ..f.X`......f..`
	defb 002h,001h,00bh,009h,000h,000h,066h,002h,01eh,062h,000h,0e6h,088h,009h,0a3h,004h	; 604c  ......f..b......
	defb 08dh,010h,004h,033h,0e7h,036h,0e5h,033h,035h,033h,036h,033h,038h,033h,036h,033h	; 605c  ...3.6.353638363
	defb 035h,033h,036h,033h,081h,010h,05fh,060h,0a5h,088h,009h,0a6h,088h,007h,0a3h,00ch	; 606c  5363.._`........
	defb 08dh,010h,003h,03ah,0e0h,048h,03ah,0e6h,03ah,03ah,081h,010h,07fh,060h,03ah,0ebh	; 607c  ...:.H:.::...`:.
	defb 038h,03ah,0e0h,048h,03ah,0e6h,03dh,03bh,03ah,0e0h,048h,03ah,0e6h,038h,03ah,038h	; 608c  8:.H:.=;:.H:.8:8
	defb 0e0h,048h,038h,0e6h,036h,038h,036h,0ebh,033h,08dh,010h,002h,08ah,000h,0a5h,088h	; 609c  .H8.686.3.......
	defb 009h,035h,0e5h,038h,03bh,08ah,0ffh,035h,038h,03bh,08ah,0ffh,035h,038h,03bh,08ah	; 60ac  .5.8;..58;..58;.
	defb 0ffh,035h,038h,03bh,08ah,0ffh,035h,038h,03bh,035h,08ah,004h,033h,036h,03ah,08ah	; 60bc  .58;..58;5..36:.
	defb 0ffh,033h,036h,03ah,08ah,0ffh,033h,036h,03ah,08ah,0ffh,033h,036h,03ah,08ah,0ffh	; 60cc  .36:..36:..36:..
	defb 033h,036h,03ah,033h,08ah,004h,081h,010h,0a8h,060h,03bh,0ebh,038h,03ah,036h,038h	; 60dc  36:3.....`;.8:68
	defb 035h,033h,0e0h,060h,080h,058h,060h,000h,0e6h,08dh,010h,002h,01bh,0e5h,027h,022h	; 60ec  53.`.X`.......'"
	defb 02ah,0e0h,01eh,081h,010h,0f8h,060h,08dh,010h,002h,019h,0e5h,025h,020h,029h,0e0h	; 60fc  *.....`.....% ).
	defb 01eh,081h,010h,006h,061h,08dh,010h,002h,017h,0e5h,023h,01eh,027h,0e0h,01eh,081h	; 610c  ....a.....#.'...
	defb 010h,014h,061h,08dh,010h,002h,016h,0e5h,022h,01dh,026h,0e0h,01eh,081h,010h,022h	; 611c  ..a.....".&...."
	defb 061h,08dh,010h,002h,01bh,0e5h,027h,022h,02ah,0e0h,01eh,081h,010h,030h,061h,08dh	; 612c  a.....'"*....0a.
	defb 010h,002h,019h,0e5h,025h,020h,029h,0e0h,01eh,081h,010h,03eh,061h,08dh,010h,002h	; 613c  ....% )....>a...
	defb 017h,0e5h,023h,01eh,027h,0e0h,01eh,081h,010h,04ch,061h,019h,0e5h,025h,020h,029h	; 614c  ..#.'....La..% )
	defb 0e0h,01eh,016h,0e5h,022h,01dh,026h,0e0h,01eh,08dh,010h,002h,01bh,0e5h,027h,022h	; 615c  ....".&.......'"
	defb 02ah,0e0h,01eh,081h,010h,068h,061h,08dh,010h,002h,019h,0e5h,025h,020h,029h,0e0h	; 616c  *....ha.....% ).
	defb 01eh,081h,010h,076h,061h,017h,0e5h,023h,01eh,027h,0e0h,01eh,019h,0e5h,025h,020h	; 617c  ...va..#.'....% 
	defb 029h,0e0h,01eh,08dh,010h,002h,01bh,0e5h,027h,022h,02ah,0e0h,01eh,081h,010h,092h	; 618c  ).......'"*.....
	defb 061h,08dh,010h,002h,025h,0e5h,025h,025h,025h,025h,025h,025h,025h,081h,010h,0a0h	; 619c  a...%.%%%%%%%...
	defb 061h,08dh,010h,002h,027h,0e5h,027h,027h,027h,027h,027h,027h,027h,081h,010h,0b0h	; 61ac  a...'.'''''''...
	defb 061h,08dh,010h,002h,025h,0e5h,025h,025h,025h,025h,025h,025h,025h,081h,010h,0c0h	; 61bc  a...%.%%%%%%%...
	defb 061h,027h,027h,027h,027h,027h,027h,027h,027h,027h,027h,027h,027h,01bh,0e6h,01dh	; 61cc  a''''''''''''...
	defb 01eh,020h,0e5h,02ch,027h,02eh,0e0h,01eh,01dh,0e3h,024h,029h,0edh,02ah,0e6h,029h	; 61dc  . .,'.....$).*.)
	defb 02ah,01bh,0e5h,027h,022h,02ah,0e0h,01eh,01eh,0e3h,025h,02ah,0edh,02ah,0e6h,029h	; 61ec  *..'"*....%*.*.)
	defb 027h,01ah,0e5h,026h,021h,029h,0e0h,01eh,01ah,0e5h,000h,0e0h,012h,01ah,0e6h,01bh	; 61fc  '..&!)..........
	defb 01dh,01bh,0e5h,027h,022h,02ah,0e0h,01eh,01bh,0e5h,027h,022h,02ah,0e0h,01eh,080h	; 620c  ...'"*....'"*...
	defb 0f5h,060h,0a5h,088h,009h,01bh,0e0h,03ch,01bh,0e5h,01bh,022h,027h,0edh,019h,0e0h	; 621c  .`.....<..."'...
	defb 03ch,019h,0e5h,019h,020h,025h,0edh,017h,0e0h,03ch,017h,0e5h,017h,01eh,023h,0edh	; 622c  <... %...<....#.
	defb 016h,0e0h,03ch,016h,0e5h,016h,01dh,022h,0edh,01bh,0e0h,03ch,01bh,0e5h,01bh,022h	; 623c  ..<...."...<..."
	defb 027h,0edh,019h,0e0h,03ch,019h,0e5h,019h,020h,025h,0edh,017h,0e0h,03ch,017h,0e5h	; 624c  '...<... %...<..
	defb 017h,01eh,023h,0edh,019h,0ebh,000h,0e7h,016h,0e5h,016h,01dh,022h,0edh,01bh,0e0h	; 625c  ..#........."...
	defb 03ch,01bh,0e5h,01bh,022h,027h,0edh,019h,0e0h,03ch,019h,0e5h,019h,020h,025h,0edh	; 626c  <..."'...<... %.
	defb 017h,0ebh,019h,01bh,0e0h,03ch,027h,0e5h,022h,01bh,016h,0edh,019h,019h,0e5h,019h	; 627c  .....<'.".......
	defb 0e9h,019h,0edh,019h,0e5h,01eh,0e6h,01dh,01eh,08dh,010h,002h,01bh,0edh,01bh,0e5h	; 628c  ................
	defb 01bh,0e9h,081h,010h,098h,062h,019h,0edh,019h,0e5h,019h,0e9h,019h,0edh,019h,0e5h	; 629c  .....b..........
	defb 01eh,0e6h,01dh,01eh,01bh,0edh,01bh,0e5h,01bh,0e9h,01bh,0edh,01bh,0e5h,01bh,0e6h	; 62ac  ................
	defb 01dh,01eh,020h,0edh,020h,0e5h,020h,01eh,0edh,01dh,01dh,0e5h,01eh,0e6h,01dh,01eh	; 62bc  .. . . .........
	defb 01bh,0edh,01bh,0e5h,01bh,0e9h,01eh,0edh,01eh,0e5h,01eh,0e6h,01dh,01bh,01ah,0edh	; 62cc  ................
	defb 01ah,0e5h,01ah,0e9h,01ah,0edh,01ah,0e5h,01ah,0e6h,01bh,01dh,01bh,0edh,01bh,0e5h	; 62dc  ................
	defb 01bh,0e9h,01bh,0ebh,080h,01eh,062h,08dh,010h,003h,0c1h,0e7h,000h,0e0h,018h,0c1h	; 62ec  ......b.........
	defb 0e5h,0c1h,000h,0c1h,0e7h,000h,0c1h,0e5h,0c1h,0c0h,081h,010h,0f6h,062h,0c1h,0e7h	; 62fc  .............b..
	defb 000h,0e0h,018h,0c1h,0e5h,0c1h,0c0h,0c1h,0c0h,0c1h,0c0h,0c1h,0c0h,0e3h,0c0h,000h	; 630c  ................
	defb 0e5h,08ah,000h,08dh,010h,007h,0c1h,0e5h,0c1h,000h,0e0h,018h,0c1h,0e5h,0c1h,0c0h	; 631c  ................
	defb 08ah,0ffh,0c0h,08ah,0ffh,0c0h,08ah,0ffh,0c0h,08ah,0ffh,0c0h,08ah,0ffh,0c0h,08ah	; 632c  ................
	defb 0ffh,0c0h,08ah,0ffh,0c0h,08ah,007h,081h,010h,022h,063h,0c1h,0c1h,000h,0e0h,018h	; 633c  ........."c.....
	defb 0c1h,0e5h,0c1h,0c0h,0e3h,0c0h,000h,0e5h,0c0h,0c0h,0c0h,0c0h,000h,0e7h,08dh,010h	; 634c  ................
	defb 00fh,0c1h,0e7h,000h,0e5h,0c1h,0c0h,0e7h,000h,081h,010h,05dh,063h,0c0h,000h,0e0h	; 635c  ...........]c...
	defb 024h,080h,0f3h,062h	; 636c

; ----------------------------------------------------------------------
; DATOS son_02: Musica 0x02 (y 0x03): levantarse en clase, y el samurai en el
;   cuarto
;   0x6370..0x6448  (216 bytes)
DATA_son_02:
	defb 086h,0bbh,063h,000h,001h,00dh,000h,000h,0f4h,04ch,000h,0dah,063h,007h,000h,001h	; 6370  ..c......L..c...
	defb 001h,00bh,000h,000h,0e8h,04ch,001h,0dah,063h,015h,000h,002h,001h,00dh,000h,000h	; 6380  .....L..c.......
	defb 0f4h,04ch,002h,0feh,063h,007h,000h,003h,001h,00ah,000h,000h,0f4h,04ch,003h,0fch	; 6390  .L..c........L..
	defb 063h,00bh,000h,004h,001h,00ah,000h,000h,0f4h,04ch,004h,022h,064h,00fh,000h,005h	; 63a0  c........L."d...
	defb 001h,00dh,000h,000h,000h,04ch,005h,036h,064h,007h,000h,003h,000h,001h,00bh,000h	; 63b0  .....L.6d.......
	defb 001h,000h,04ch,000h,0dah,063h,001h,001h,00bh,000h,001h,000h,04ch,001h,0feh,063h	; 63c0  ..L..c......L..c
	defb 002h,001h,00bh,000h,000h,000h,04ch,002h,022h,064h,08ah,0feh,025h,0e7h,028h,02ch	; 63d0  ......L."d..%.(,
	defb 02bh,0e0h,03ch,025h,0e7h,028h,02ch,02bh,028h,02fh,02eh,0e9h,031h,0e7h,02fh,0e9h	; 63e0  +.<%.(,+(/..1./.
	defb 033h,0e7h,031h,0e9h,08ah,002h,034h,0e7h,033h,0e0h,06ch,082h,000h,0e5h,08ah,0feh	; 63f0  3.1...4.3.l.....
	defb 019h,0e7h,01ch,020h,01fh,0e0h,03ch,019h,0e7h,01ch,020h,01fh,01ch,023h,022h,0e9h	; 6400  ... ..<... ..#".
	defb 025h,0e7h,023h,0e9h,027h,0e7h,025h,0e9h,08ah,002h,088h,000h,028h,0e7h,027h,0e0h	; 6410  %.#.'.%.....(.'.
	defb 06ch,082h,08dh,010h,08ah,019h,0e1h,01ah,081h,010h,025h,064h,08ah,003h,0a3h,007h	; 6420  l.........%d....
	defb 083h,001h,02ch,0e0h,06ch,082h,08ah,0fbh,03ah,0e0h,060h,03ah,03ah,0e0h,054h,08ah	; 6430  ..,.l...:.`::.T.
	defb 006h,0a5h,088h,001h,01bh,0e0h,06ch,082h	; 6440  ......l.

; ----------------------------------------------------------------------
; DATOS son_04: Musica 0x04 (y 0x05): el titulo
;   0x6448..0x706d  (3109 bytes)
DATA_son_04:
	defb 086h,093h,064h,000h,001h,00dh,000h,000h,000h,073h,000h,0b4h,064h,00ah,000h,001h	; 6448  ..d......s..d...
	defb 001h,00ch,000h,000h,000h,073h,001h,0b2h,064h,00ah,000h,002h,001h,009h,000h,000h	; 6458  .....s..d.......
	defb 000h,073h,002h,0d5h,066h,019h,000h,003h,001h,009h,000h,000h,000h,073h,003h,030h	; 6468  .s..f........s.0
	defb 069h,019h,000h,004h,001h,00ch,009h,000h,000h,073h,004h,08fh,06bh,00eh,000h,005h	; 6478  i........s..k...
	defb 002h,00eh,000h,000h,000h,073h,005h,07eh,06dh,001h,001h,003h,000h,001h,00bh,000h	; 6488  .....s.~m.......
	defb 002h,000h,073h,000h,0b4h,064h,001h,001h,00ah,006h,000h,000h,073h,001h,030h,069h	; 6498  ..s..d......s.0i
	defb 002h,002h,00bh,001h,000h,000h,073h,002h,07eh,06dh,000h,0e7h,084h,005h,099h,025h	; 64a8  ......s.~m.....%
	defb 0e4h,03ah,0e0h,0bch,084h,000h,099h,084h,005h,099h,025h,0e4h,03ah,0e0h,0bch,084h	; 64b8  .:........%.:...
	defb 000h,099h,084h,005h,099h,03ah,0e5h,025h,0e0h,02ah,084h,000h,099h,0a2h,0deh,064h	; 64c8  .....:.%.*.....d
	defb 0a7h,001h,08ah,0f6h,0a3h,007h,08ah,0ffh,02eh,0e3h,02eh,02eh,02eh,000h,0e0h,009h	; 64d8  ................
	defb 031h,0e5h,030h,0e3h,031h,0e5h,033h,0ech,031h,0e3h,035h,0e0h,030h,02eh,0e3h,02eh	; 64e8  1.0.1.3.1.5.0...
	defb 02eh,02eh,000h,0e0h,009h,031h,0e5h,030h,0e3h,031h,0e5h,033h,0ech,031h,0e3h,035h	; 64f8  .....1.0.1.3.1.5
	defb 0e0h,030h,033h,0e3h,033h,033h,000h,033h,033h,031h,030h,0e0h,01bh,031h,0e3h,031h	; 6508  .03.33.3310..1.1
	defb 031h,031h,031h,031h,030h,02eh,0e0h,01bh,030h,0e3h,030h,030h,030h,030h,02eh,0e5h	; 6518  11110...0.0000..
	defb 02dh,0e3h,000h,0e7h,02dh,0e4h,02eh,030h,0a2h,03bh,065h,0a7h,001h,08ah,00ah,0a3h	; 6528  -...-..0.;e.....
	defb 00ah,08ah,001h,084h,005h,099h,02eh,0e4h,03ah,0e0h,0bch,084h,000h,099h,0a2h,051h	; 6538  ........:......Q
	defb 065h,0a7h,001h,08ah,0f6h,0a3h,007h,08ah,0ffh,031h,0e3h,031h,031h,031h,0e7h,000h	; 6548  e........1.111..
	defb 0e3h,035h,035h,035h,035h,0e7h,000h,0e3h,02eh,02eh,02eh,02eh,0e7h,000h,0e3h,031h	; 6558  .5555..........1
	defb 0e5h,031h,0e3h,031h,0e7h,000h,0e3h,02eh,030h,030h,030h,02eh,030h,030h,030h,02eh	; 6568  .1.1....000.000.
	defb 030h,030h,030h,031h,0e5h,030h,0e3h,035h,0e0h,033h,033h,0e5h,033h,033h,033h,036h	; 6578  0001.0.5.33.3336
	defb 0e3h,036h,036h,035h,0e0h,00fh,03ah,0e5h,03ah,03ah,03ah,03dh,0e7h,041h,03fh,0e5h	; 6588  .665..:.:::=.A?.
	defb 04bh,04bh,049h,03ch,000h,03dh,03ch,03ah,0ebh,0a3h,019h,0a6h,08ah,0ffh,038h,0e2h	; 6598  KKI<.=<:......8.
	defb 035h,031h,02ch,031h,035h,038h,035h,031h,02ch,031h,035h,038h,035h,031h,02ch,031h	; 65a8  51,15851,15851,1
	defb 035h,038h,035h,031h,02ch,031h,035h,035h,0e2h,036h,035h,036h,033h,035h,033h,035h	; 65b8  5851,155.6563535
	defb 031h,0e1h,033h,031h,033h,030h,031h,030h,031h,02eh,0e5h,030h,031h,035h,038h,0e2h	; 65c8  1.3130101..0158.
	defb 035h,031h,02ch,031h,035h,038h,035h,031h,02ch,031h,035h,038h,035h,031h,02ch,031h	; 65d8  51,15851,15851,1
	defb 035h,038h,035h,031h,02ch,031h,035h,035h,0e2h,036h,035h,036h,033h,035h,033h,035h	; 65e8  5851,155.6563535
	defb 031h,0e1h,033h,031h,033h,030h,031h,030h,031h,02eh,0e5h,030h,031h,035h,033h,0edh	; 65f8  1.3130101..0153.
	defb 031h,0e2h,033h,031h,030h,0e9h,031h,0edh,030h,0e2h,031h,030h,02eh,0e9h,030h,0e3h	; 6608  1.310.1.0.10..0.
	defb 02eh,02dh,02eh,031h,02eh,02dh,02eh,033h,02eh,02dh,02eh,031h,02eh,02dh,02eh,033h	; 6618  .-.1.-.3.-.1.-.3
	defb 0e2h,035h,033h,035h,033h,035h,033h,035h,030h,031h,030h,031h,030h,031h,030h,031h	; 6628  .535353501010101
	defb 0e1h,02eh,030h,02eh,030h,02eh,030h,02eh,030h,02dh,02eh,02dh,02eh,02dh,02eh,02dh	; 6638  ..0.0.0.0-.-.-.-
	defb 02eh,02dh,036h,0edh,035h,0e2h,036h,035h,033h,0e9h,038h,0edh,036h,0e2h,038h,036h	; 6648  .-6.5.653.8.6.86
	defb 035h,0e9h,030h,0e5h,031h,033h,035h,036h,035h,033h,02dh,0a2h,06ah,066h,0a7h,001h	; 6658  5.0.135653-.jf..
	defb 08ah,00ah,02eh,0ebh,0a2h,077h,066h,0a7h,001h,08ah,0f6h,0a3h,007h,08ah,001h,031h	; 6668  .....wf........1
	defb 0e3h,031h,031h,031h,0e7h,000h,0e3h,035h,035h,035h,035h,0e7h,000h,0e3h,02eh,02eh	; 6678  .111...5555.....
	defb 02eh,02eh,0e7h,000h,0e3h,031h,0e5h,031h,0e3h,031h,0e7h,000h,0e3h,02eh,030h,030h	; 6688  .....1.1.1....00
	defb 030h,02eh,030h,030h,030h,02eh,030h,030h,030h,031h,0e5h,030h,0e3h,035h,0e0h,033h	; 6698  0.000.0001.0.5.3
	defb 033h,0e5h,033h,033h,033h,036h,0e3h,036h,036h,035h,0e0h,00fh,03ah,0e5h,03ah,03ah	; 66a8  3.3336.665..:.::
	defb 03ah,03dh,0e7h,041h,03fh,0e5h,03fh,03fh,03dh,03ch,000h,03dh,03ch,03ah,0ebh,0a2h	; 66b8  :=.A?.??=<.=<:..
	defb 0d2h,066h,0a7h,001h,08ah,00ah,0a3h,00ah,08ah,001h,080h,0b4h,064h,029h,0e3h,029h	; 66c8  .f..........d).)
	defb 02eh,000h,02ch,000h,02eh,000h,030h,000h,02eh,0e5h,02ch,0e3h,02eh,02ch,029h,0e0h	; 66d8  ..,...0...,..,).
	defb 006h,029h,0e3h,02eh,000h,02ch,000h,02eh,000h,030h,0e7h,031h,0ech,029h,0e0h,006h	; 66e8  .)...,...0.1.)..
	defb 029h,0e3h,02eh,000h,02ch,000h,02eh,000h,030h,000h,02eh,0e5h,02ch,0e3h,02eh,02ch	; 66f8  )...,...0...,..,
	defb 029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h,02eh,000h,031h,033h,031h,030h,031h	; 6708  )..)...,...13101
	defb 030h,02eh,029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h,02eh,000h,030h,000h,02eh	; 6718  0.)..)...,...0..
	defb 0e5h,02ch,0e3h,02eh,02ch,029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h,02eh,000h	; 6728  .,..,)..)...,...
	defb 030h,0e7h,031h,0ech,029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h,02eh,000h,030h	; 6738  0.1.)..)...,...0
	defb 000h,02eh,0e5h,02ch,0e3h,02eh,02ch,029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h	; 6748  ...,..,)..)...,.
	defb 02eh,000h,027h,025h,024h,024h,025h,024h,016h,0e0h,036h,029h,0e3h,029h,029h,000h	; 6758  ..'%$$%$..6).)).
	defb 0e0h,02dh,035h,0e3h,000h,0e5h,035h,0e3h,000h,0e5h,035h,0e3h,000h,0e5h,035h,0e0h	; 6768  .-5...5...5...5.
	defb 00fh,029h,0e3h,029h,029h,000h,0e0h,02dh,035h,0e3h,000h,0e5h,035h,0e3h,000h,0e5h	; 6778  .).))..-5...5...
	defb 035h,0e3h,000h,0e5h,035h,0e0h,00fh,000h,0e5h,033h,0e3h,000h,0e5h,033h,0e3h,000h	; 6788  5...5....3...3..
	defb 0e0h,00ch,030h,0e3h,000h,0e5h,030h,0e3h,000h,0e0h,00ch,031h,0e3h,000h,0e5h,031h	; 6798  ..0...0....1...1
	defb 0e3h,000h,0e0h,00ch,02eh,0e3h,000h,0e5h,02eh,0e3h,000h,0e0h,00ch,030h,0e3h,000h	; 67a8  .............0..
	defb 0e5h,030h,0e3h,000h,0e0h,01eh,029h,0e3h,029h,02eh,000h,02ch,000h,02eh,000h,030h	; 67b8  .0....).)..,...0
	defb 000h,02eh,0e5h,02ch,0e3h,02eh,02ch,029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h	; 67c8  ...,..,)..)...,.
	defb 02eh,000h,030h,0e7h,031h,0ech,029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h,02eh	; 67d8  ..0.1.)..)...,..
	defb 000h,030h,000h,02eh,0e5h,02ch,0e3h,02eh,02ch,029h,0e0h,006h,029h,0e3h,02eh,000h	; 67e8  .0...,..,)..)...
	defb 02ch,000h,02eh,000h,027h,025h,024h,024h,025h,024h,016h,0e5h,000h,02ch,0edh,000h	; 67f8  ,...'%$$%$...,..
	defb 0e5h,030h,0edh,000h,0e5h,029h,0edh,000h,0e5h,02ch,0edh,029h,0e3h,02bh,02bh,02bh	; 6808  .0...)...,.).+++
	defb 029h,02bh,02bh,02bh,029h,02bh,02bh,02bh,029h,02bh,02bh,02bh,029h,0e7h,02bh,02ch	; 6818  )+++)+++)+++).+,
	defb 030h,000h,0e5h,02eh,0edh,033h,0e3h,000h,0e5h,031h,0e0h,00fh,000h,0e5h,029h,0edh	; 6828  0....3...1....).
	defb 02eh,0e3h,000h,0e5h,031h,0e0h,00fh,02bh,0e3h,02bh,02bh,0e5h,02bh,0e3h,02bh,029h	; 6838  ....1..+.++.+.+)
	defb 0e5h,028h,000h,028h,0e4h,029h,02bh,029h,0e3h,029h,029h,029h,029h,029h,029h,000h	; 6848  .(.(.)+).)))))).
	defb 0e0h,01bh,02ch,0e3h,02ch,08dh,010h,00bh,02ch,02ch,081h,010h,060h,068h,029h,029h	; 6858  ..,.,...,,..`h))
	defb 02bh,02bh,02ch,02ch,030h,030h,08dh,010h,00ch,02ch,02ch,081h,010h,071h,068h,029h	; 6868  ++,,00...,,..qh)
	defb 029h,02bh,02bh,02ch,02ch,030h,030h,000h,0e5h,02eh,0edh,000h,0e5h,030h,0edh,000h	; 6878  )++,,00......0..
	defb 0e5h,029h,0edh,000h,0e5h,02ch,0edh,029h,0e3h,02bh,02bh,02bh,029h,02bh,02bh,02bh	; 6888  .)...,.).+++)+++
	defb 029h,02bh,02bh,02bh,029h,02bh,02bh,02bh,029h,0e7h,02bh,02ch,030h,000h,0e5h,02eh	; 6898  )+++)+++).+,0...
	defb 0edh,033h,0e3h,000h,0e5h,031h,0e0h,00fh,000h,0e5h,029h,0edh,02eh,0e3h,000h,0e5h	; 68a8  .3...1....).....
	defb 031h,0e0h,00fh,02bh,0e3h,02bh,02bh,0e5h,02bh,0e3h,02bh,029h,0e5h,028h,000h,028h	; 68b8  1..+.++.+.+).(.(
	defb 0e4h,029h,02bh,029h,0e3h,029h,029h,029h,029h,029h,029h,000h,0e0h,01bh,000h,0e5h	; 68c8  .)+).)))))).....
	defb 02ch,0edh,000h,0e5h,030h,0edh,000h,0e5h,029h,0edh,000h,0e5h,02ch,0edh,029h,0e3h	; 68d8  ,...0...)...,.).
	defb 02bh,02bh,02bh,029h,02bh,02bh,02bh,029h,02bh,02bh,02bh,029h,02bh,02bh,02bh,029h	; 68e8  +++)+++)+++)+++)
	defb 0e7h,02bh,02ch,030h,000h,0e5h,02eh,0edh,033h,0e3h,000h,0e5h,031h,0e0h,00fh,000h	; 68f8  .+,0....3...1...
	defb 0e5h,029h,0edh,02eh,0e3h,000h,0e5h,031h,0e0h,00fh,02bh,0e3h,02bh,02bh,0e5h,02bh	; 6908  .).....1..+.++.+
	defb 0e3h,02bh,029h,0e5h,028h,000h,028h,0e4h,029h,02bh,029h,0e3h,029h,029h,029h,029h	; 6918  .+).(.(.)+).))))
	defb 029h,029h,000h,0e0h,01bh,080h,0d5h,066h,022h,0e3h,022h,031h,022h,030h,022h,031h	; 6928  )).....f"."1"0"1
	defb 022h,033h,022h,031h,0e5h,030h,0e3h,031h,030h,022h,0e0h,006h,022h,0e3h,031h,022h	; 6938  "3"1.0.10"..".1"
	defb 030h,022h,031h,022h,033h,0e7h,035h,0ech,022h,0e0h,006h,022h,0e3h,031h,022h,030h	; 6948  0"1"3.5."..".1"0
	defb 022h,031h,022h,033h,022h,031h,0e5h,030h,0e3h,031h,030h,022h,0e0h,006h,022h,0e3h	; 6958  "1"3"1.0.10"..".
	defb 031h,022h,030h,022h,031h,022h,031h,0e7h,030h,0ech,022h,0e0h,006h,022h,0e3h,031h	; 6968  1"0"1"1.0."..".1
	defb 022h,030h,022h,031h,022h,033h,022h,031h,0e5h,030h,0e3h,031h,030h,022h,0e0h,006h	; 6978  "0"1"3"1.0.10"..
	defb 022h,0e3h,031h,022h,030h,022h,031h,022h,033h,0e7h,035h,0ech,022h,0e0h,006h,022h	; 6988  ".1"0"1"3.5.".."
	defb 0e3h,031h,022h,030h,022h,031h,022h,033h,022h,031h,0e5h,030h,0e3h,031h,030h,022h	; 6998  .1"0"1"3"1.0.10"
	defb 0e0h,006h,022h,0e3h,031h,022h,030h,022h,031h,022h,033h,031h,030h,030h,031h,030h	; 69a8  ..".1"0"1"310010
	defb 022h,0e0h,036h,022h,0e3h,022h,022h,000h,0e0h,027h,029h,0e3h,029h,030h,029h,029h	; 69b8  ".6".""..').)0))
	defb 030h,029h,029h,030h,029h,029h,030h,0e0h,00fh,022h,0e3h,022h,022h,000h,0e0h,027h	; 69c8  0))0))0..".""..'
	defb 029h,0e3h,029h,030h,029h,029h,030h,029h,029h,030h,029h,029h,030h,0e0h,00fh,027h	; 69d8  ).)0))0))0))0..'
	defb 0e3h,027h,02eh,027h,027h,02eh,027h,027h,024h,024h,02bh,024h,024h,02bh,024h,024h	; 69e8  .'.''.''$$+$$+$$
	defb 025h,025h,02ch,025h,025h,02ch,025h,024h,022h,022h,029h,022h,022h,029h,022h,022h	; 69f8  %%,%%,%$"")"")""
	defb 024h,024h,02bh,024h,024h,02bh,0e5h,021h,0e3h,000h,0e7h,021h,0e4h,022h,024h,022h	; 6a08  $$+$$+.!...!."$"
	defb 0e3h,022h,031h,022h,030h,022h,031h,022h,033h,022h,031h,0e5h,030h,0e3h,031h,030h	; 6a18  ."1"0"1"3"1.0.10
	defb 022h,0e0h,006h,022h,0e3h,031h,022h,030h,022h,031h,022h,033h,0e7h,035h,0ech,022h	; 6a28  "..".1"0"1"3.5."
	defb 0e0h,006h,022h,0e3h,031h,022h,030h,022h,031h,022h,033h,022h,031h,0e5h,030h,0e3h	; 6a38  ..".1"0"1"3"1.0.
	defb 031h,030h,022h,0e0h,006h,022h,0e3h,031h,022h,030h,022h,031h,022h,033h,031h,030h	; 6a48  10"..".1"0"1"310
	defb 030h,031h,030h,022h,0e5h,019h,025h,0edh,01dh,0e5h,029h,0edh,016h,0e5h,022h,0edh	; 6a58  010"..%...)...".
	defb 019h,0e5h,025h,0edh,022h,0e3h,024h,024h,024h,022h,024h,024h,024h,022h,024h,024h	; 6a68  ..%.".$$$"$$$"$$
	defb 024h,022h,024h,024h,024h,022h,0e7h,024h,025h,029h,01bh,0e5h,027h,0edh,02ah,0e3h	; 6a78  $"$$$".$%)..'.*.
	defb 000h,0e5h,029h,0e0h,00fh,016h,0e5h,022h,0edh,025h,0e3h,000h,0e5h,029h,0e0h,00fh	; 6a88  ..)....".%...)..
	defb 024h,0e3h,024h,024h,0e5h,024h,0e3h,024h,022h,0e5h,021h,000h,021h,0e4h,022h,024h	; 6a98  $.$$.$.$".!.!."$
	defb 022h,0e3h,022h,022h,022h,022h,022h,022h,022h,022h,000h,0e0h,015h,025h,0e3h,025h	; 6aa8  ".""""""""...%.%
	defb 08dh,010h,00bh,025h,025h,081h,010h,0bbh,06ah,022h,022h,024h,024h,025h,025h,029h	; 6ab8  ...%%...j""$$%%)
	defb 029h,08dh,010h,00ch,025h,025h,081h,010h,0cch,06ah,022h,022h,024h,024h,025h,025h	; 6ac8  )...%%...j""$$%%
	defb 029h,029h,01bh,0e5h,027h,0edh,01dh,0e5h,029h,0edh,016h,0e5h,022h,0edh,019h,0e5h	; 6ad8  ))..'...)..."...
	defb 025h,0edh,022h,0e3h,024h,024h,024h,022h,024h,024h,024h,022h,024h,024h,024h,022h	; 6ae8  %.".$$$"$$$"$$$"
	defb 024h,024h,024h,022h,0e7h,024h,025h,029h,01bh,0e5h,027h,0edh,02ah,0e3h,000h,0e5h	; 6af8  $$$".$%)..'.*...
	defb 029h,0e0h,00fh,016h,0e5h,022h,0edh,025h,0e3h,000h,0e5h,029h,0e0h,00fh,024h,0e3h	; 6b08  )....".%...)..$.
	defb 024h,024h,0e5h,024h,0e3h,024h,022h,0e5h,021h,000h,021h,0e4h,022h,024h,022h,0e3h	; 6b18  $$.$.$".!.!."$".
	defb 022h,022h,022h,022h,022h,022h,022h,022h,000h,0e0h,015h,019h,0e5h,025h,0edh,01dh	; 6b28  """""""".....%..
	defb 0e5h,029h,0edh,016h,0e5h,022h,0edh,019h,0e5h,025h,0edh,022h,0e3h,024h,024h,024h	; 6b38  .)..."...%.".$$$
	defb 022h,024h,024h,024h,022h,024h,024h,024h,022h,024h,024h,024h,022h,0e7h,024h,025h	; 6b48  "$$$"$$$"$$$".$%
	defb 029h,01bh,0e5h,027h,0edh,02ah,0e3h,000h,0e5h,029h,0e0h,00fh,016h,0e5h,022h,0edh	; 6b58  )..'.*...)....".
	defb 025h,0e3h,000h,0e5h,029h,0e0h,00fh,024h,0e3h,024h,024h,0e5h,024h,0e3h,024h,022h	; 6b68  %...)..$.$$.$.$"
	defb 0e5h,021h,000h,021h,0e4h,022h,024h,022h,0e3h,022h,022h,022h,022h,022h,022h,022h	; 6b78  .!.!."$"."""""""
	defb 022h,000h,0e0h,015h,080h,030h,069h,016h,0e3h,016h,08dh,010h,048h,016h,016h,081h	; 6b88  "....0i.....H...
	defb 010h,095h,06bh,016h,000h,0e0h,027h,018h,0e3h,019h,01bh,01dh,0e0h,01bh,01dh,0e3h	; 6b98  ..k...'.........
	defb 01bh,019h,018h,016h,016h,016h,000h,0e0h,027h,018h,0e3h,019h,01bh,01dh,0e0h,01bh	; 6ba8  ........'.......
	defb 01dh,0e3h,01bh,019h,018h,01bh,01bh,01bh,0e5h,01bh,0e3h,019h,0e5h,018h,0e3h,018h	; 6bb8  ................
	defb 018h,018h,018h,018h,018h,018h,018h,019h,019h,019h,0e5h,019h,0e3h,019h,018h,0e5h	; 6bc8  ................
	defb 016h,0e3h,016h,016h,016h,016h,016h,016h,016h,018h,018h,018h,018h,018h,016h,0e5h	; 6bd8  ................
	defb 015h,0e3h,000h,0e7h,015h,0e4h,016h,018h,016h,0e3h,016h,08dh,010h,01bh,016h,016h	; 6be8  ................
	defb 081h,010h,0f6h,06bh,027h,025h,024h,024h,025h,024h,016h,0e5h,019h,0e3h,019h,019h	; 6bf8  ...k'%$$%$......
	defb 019h,019h,019h,019h,018h,01dh,01dh,01dh,01dh,01dh,01bh,019h,018h,016h,016h,016h	; 6c08  ................
	defb 016h,016h,016h,016h,015h,019h,019h,019h,019h,019h,019h,019h,019h,016h,018h,018h	; 6c18  ................
	defb 018h,016h,018h,018h,018h,016h,018h,018h,018h,016h,018h,018h,018h,016h,0e7h,018h	; 6c28  ................
	defb 019h,01dh,01bh,0e3h,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01eh,000h,0e5h,01dh,0e0h	; 6c38  ................
	defb 00fh,016h,0e3h,016h,016h,016h,016h,016h,016h,016h,019h,000h,0e5h,019h,0e0h,00fh	; 6c48  ................
	defb 018h,0e3h,018h,018h,0e5h,018h,0e3h,018h,016h,0e5h,015h,000h,015h,0e4h,016h,018h	; 6c58  ................
	defb 016h,0e3h,016h,016h,016h,016h,016h,016h,016h,016h,000h,0e0h,015h,019h,0e3h,019h	; 6c68  ................
	defb 08dh,010h,00bh,019h,019h,081h,010h,07bh,06ch,016h,016h,018h,018h,019h,019h,01dh	; 6c78  .......{l.......
	defb 01dh,08dh,010h,00ch,019h,019h,081h,010h,08ch,06ch,016h,022h,020h,022h,016h,020h	; 6c88  .........l." ". 
	defb 01eh,01dh,01bh,01bh,01bh,01bh,01bh,01bh,019h,018h,01dh,01dh,01dh,01dh,01dh,01bh	; 6c98  ................
	defb 019h,018h,016h,016h,016h,016h,016h,016h,016h,015h,019h,019h,019h,019h,019h,019h	; 6ca8  ................
	defb 019h,019h,016h,018h,018h,018h,016h,018h,018h,018h,016h,018h,018h,018h,016h,018h	; 6cb8  ................
	defb 018h,018h,016h,0e7h,018h,019h,01dh,01bh,0e3h,01bh,01bh,01bh,01bh,01bh,01bh,01bh	; 6cc8  ................
	defb 01eh,000h,0e5h,01dh,0e0h,00fh,016h,0e3h,016h,016h,016h,016h,016h,016h,016h,019h	; 6cd8  ................
	defb 000h,0e5h,019h,0e0h,00fh,018h,0e3h,018h,018h,0e5h,018h,0e3h,018h,016h,0e5h,015h	; 6ce8  ................
	defb 000h,015h,0e4h,016h,018h,016h,0e3h,016h,016h,016h,016h,016h,016h,016h,016h,000h	; 6cf8  ................
	defb 0e0h,015h,019h,0e3h,019h,019h,019h,019h,019h,019h,018h,01dh,01dh,01dh,01dh,01dh	; 6d08  ................
	defb 01bh,019h,018h,016h,016h,016h,016h,016h,016h,016h,015h,019h,019h,019h,019h,019h	; 6d18  ................
	defb 019h,019h,019h,016h,018h,018h,018h,016h,018h,018h,018h,016h,018h,018h,018h,016h	; 6d28  ................
	defb 018h,018h,018h,016h,0e7h,018h,019h,01dh,01bh,0e3h,01bh,01bh,01bh,01bh,01bh,01bh	; 6d38  ................
	defb 01bh,01eh,000h,0e5h,01dh,0e0h,00fh,016h,0e3h,016h,016h,016h,016h,016h,016h,016h	; 6d48  ................
	defb 019h,000h,0e5h,019h,0e0h,00fh,018h,0e3h,018h,018h,0e5h,018h,0e3h,018h,016h,0e5h	; 6d58  ................
	defb 015h,000h,015h,0e4h,016h,018h,016h,0e3h,016h,016h,016h,016h,016h,016h,016h,016h	; 6d68  ................
	defb 000h,0e0h,015h,080h,08fh,06bh,08dh,010h,008h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h	; 6d78  .....k..........
	defb 0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,081h,010h,081h	; 6d88  ................
	defb 06dh,0c0h,0e3h,0c0h,0c0h,000h,0e5h,0c0h,0e3h,0c0h,0c0h,000h,0e5h,0c0h,0e3h,0c0h	; 6d98  m...............
	defb 0c1h,0c1h,0c0h,0c0h,0c0h,0c0h,0c0h,000h,0e0h,027h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6da8  .........'......
	defb 0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c0h,0e3h	; 6db8  ................
	defb 0c0h,0c0h,000h,0e0h,027h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6dc8  ....'...........
	defb 0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h	; 6dd8  ................
	defb 0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h	; 6de8  ................
	defb 0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 6df8  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,000h,0e0h,00fh,0c1h,0e4h	; 6e08  ................
	defb 0c1h,0c1h,0e1h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h	; 6e18  ................
	defb 0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 6e28  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h	; 6e38  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6e48  ................
	defb 0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c0h,0e3h,0c0h,0c0h,0c0h,0c0h,0c0h	; 6e58  ................
	defb 0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 6e68  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h	; 6e78  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0c1h,0c1h	; 6e88  ................
	defb 0c1h,0c0h,0c1h,0c1h,0c1h,0c0h,0c1h,0c1h,0c1h,0c0h,0c1h,0c0h,0c1h,0ech,0c0h,0e3h	; 6e98  ................
	defb 0c1h,0ech,0c0h,0e3h,0c1h,0ech,0c0h,0e3h,0c1h,0ech,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6ea8  ................
	defb 0e3h,0c1h,0c0h,0e5h,0c0h,0e3h,000h,0e5h,0c0h,0e7h,000h,0e3h,0c1h,0c1h,0c0h,0e5h	; 6eb8  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,0c0h,0e3h,000h,0e5h,0c0h,0e7h,000h,0e3h,0c1h,0c1h,0c0h	; 6ec8  ................
	defb 0c1h,0c1h,0c1h,0c0h,0c1h,0c0h,0e5h,000h,0c0h,0e4h,0c0h,0c0h,0c1h,0e3h,0c1h,0c0h	; 6ed8  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c0h,000h,0e0h,012h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6ee8  ................
	defb 0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h	; 6ef8  ................
	defb 0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h	; 6f08  ................
	defb 0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 6f18  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h	; 6f28  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6f38  ................
	defb 0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h	; 6f48  ................
	defb 0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h	; 6f58  ................
	defb 0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 6f68  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h	; 6f78  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6f88  ................
	defb 0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h	; 6f98  ................
	defb 0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h	; 6fa8  ................
	defb 0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 6fb8  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h	; 6fc8  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6fd8  ................
	defb 0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h	; 6fe8  ................
	defb 0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h	; 6ff8  ................
	defb 0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0c1h,0c1h,0c1h,0c0h,0c1h,0c1h,0c1h,0c0h,0c1h,0c1h	; 7008  ................
	defb 0c1h,0c0h,0c1h,0c0h,0c1h,0ech,0c0h,0e3h,0c1h,0ech,0c0h,0e3h,0c1h,0ech,0c0h,0e3h	; 7018  ................
	defb 0c1h,0ech,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c0h,0e3h,000h,0e5h	; 7028  ................
	defb 0c0h,0e7h,000h,0e3h,0c1h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c0h,0e3h,000h	; 7038  ................
	defb 0e5h,0c0h,0e7h,000h,0e3h,0c1h,0c1h,0c0h,0c1h,0c1h,0c1h,0c0h,0c1h,0c0h,0e5h,000h	; 7048  ................
	defb 0c0h,0e4h,0c0h,0c0h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c0h,000h	; 7058  ................
	defb 0e0h,012h,080h,07eh,06dh	; 7068

; ----------------------------------------------------------------------
; DATOS son_06: Musica 0x06 (y del 0x07 al 0x0E): el equipo Bayoen-kun
;   0x706d..0x7143  (214 bytes)
DATA_son_06:
	defb 086h,0b8h,070h,000h,001h,00dh,004h,000h,018h,099h,000h,0d7h,070h,004h,000h,001h	; 706d  ..p.........p...
	defb 001h,00dh,004h,000h,018h,099h,001h,0f3h,070h,004h,000h,002h,001h,00bh,000h,000h	; 707d  ........p.......
	defb 000h,099h,002h,00fh,071h,001h,001h,003h,001h,00dh,004h,000h,00ch,099h,003h,02eh	; 708d  ....q...........
	defb 071h,00ah,000h,004h,001h,00dh,004h,000h,018h,099h,004h,035h,071h,007h,000h,005h	; 709d  q..........5q...
	defb 001h,00dh,004h,000h,00ch,099h,005h,03ch,071h,00ah,000h,003h,000h,001h,00bh,009h	; 70ad  .......<q.......
	defb 002h,018h,099h,000h,0d7h,070h,001h,001h,00bh,009h,002h,00ch,099h,001h,02eh,071h	; 70bd  .....p.........q
	defb 002h,001h,00bh,009h,002h,00ch,099h,002h,035h,071h,02ch,0e5h,02eh,0e7h,02ch,0e5h	; 70cd  ........5q,...,.
	defb 029h,0ech,029h,0e3h,02ah,0e5h,029h,0e7h,027h,0e5h,025h,0e7h,025h,0e5h,000h,0e7h	; 70dd  ).).*.).'.%.%...
	defb 020h,0e5h,025h,0edh,025h,082h,029h,0e5h,02ah,0e7h,029h,0e5h,025h,0ech,025h,0e3h	; 70ed   .%.%.).*.).%.%.
	defb 027h,0e5h,025h,0e7h,024h,0e5h,020h,0e7h,020h,0e5h,000h,0e7h,01bh,0e5h,020h,0edh	; 70fd  '.%.$. . ..... .
	defb 020h,082h,0c3h,0e5h,0c3h,0e3h,0c3h,0c3h,0e5h,000h,0c3h,000h,0e7h,0c3h,0e5h,0c3h	; 710d   ...............
	defb 0c3h,0e3h,0c3h,0c3h,0e5h,000h,0e7h,0c3h,000h,0e5h,0c3h,0e7h,000h,0e5h,0c3h,0e7h	; 711d  ................
	defb 082h,000h,0e0h,060h,020h,0edh,020h,082h,000h,0e0h,060h,019h,0edh,019h,082h,000h	; 712d  ...` . ...`.....
	defb 0e0h,060h,022h,0edh,022h,082h	; 713d

; ----------------------------------------------------------------------
; DATOS son_0F: Musica 0x0F: la persecucion
;   0x7143..0x753c  (1017 bytes)
DATA_son_0F:
	defb 086h,08eh,071h,000h,001h,00dh,004h,000h,000h,080h,000h,096h,072h,00eh,000h,001h	; 7143  ..q.........r...
	defb 001h,00bh,000h,000h,000h,080h,001h,098h,072h,01ah,000h,002h,001h,00ch,000h,001h	; 7153  ........r.......
	defb 000h,080h,002h,0b1h,071h,00ah,000h,003h,001h,00ah,000h,000h,000h,080h,003h,0adh	; 7163  ....q...........
	defb 071h,00ah,000h,004h,001h,00ch,000h,001h,00ch,080h,004h,0b1h,071h,00dh,000h,005h	; 7173  q...........q...
	defb 001h,00ch,002h,000h,000h,080h,002h,0dbh,073h,000h,000h,003h,000h,001h,00bh,010h	; 7183  ........s.......
	defb 001h,000h,080h,000h,0b1h,071h,001h,001h,00bh,003h,000h,000h,080h,001h,098h,072h	; 7193  .....q.........r
	defb 002h,003h,00bh,002h,000h,000h,080h,002h,0dbh,073h,000h,0ech,097h,004h,083h,006h	; 71a3  .........s......
	defb 000h,0ebh,02eh,0efh,02dh,0e1h,02ch,02bh,02ah,029h,028h,027h,026h,025h,024h,023h	; 71b3  ....-.,+*)('&%$#
	defb 022h,020h,01fh,01eh,01dh,01ch,01bh,01ah,019h,018h,017h,016h,015h,000h,0efh,083h	; 71c3  " ..............
	defb 001h,022h,0e6h,024h,025h,029h,027h,083h,000h,084h,004h,099h,02ch,0e0h,038h,01dh	; 71d3  .".$%)'.....,.8.
	defb 0ebh,084h,000h,099h,083h,007h,02eh,0e6h,029h,030h,029h,031h,029h,033h,0ebh,030h	; 71e3  ........)0)1)3.0
	defb 0eeh,02ch,0e5h,02eh,030h,0e0h,024h,02ch,0e5h,02eh,031h,0e0h,024h,02eh,0e5h,030h	; 71f3  .,..0.$,..1.$..0
	defb 031h,0e0h,01eh,035h,0e6h,033h,031h,030h,0e9h,0e0h,006h,02ch,0e5h,02eh,030h,0e0h	; 7203  1..5.310...,..0.
	defb 024h,02ch,0e5h,02eh,031h,0e0h,024h,02eh,0e5h,030h,031h,0e0h,01eh,033h,0e5h,038h	; 7213  $,..1.$..01..3.8
	defb 0e3h,031h,0e5h,038h,0e3h,030h,038h,030h,0e0h,00fh,02ch,0e3h,02eh,030h,0e5h,02ch	; 7223  .1.8.080..,..0.,
	defb 0e3h,02eh,030h,0e0h,006h,027h,0e3h,029h,02ch,030h,0e0h,00fh,02ch,0e3h,02eh,030h	; 7233  ..0..'.),0..,..0
	defb 0e5h,02ch,0e3h,02eh,030h,0e0h,006h,035h,0e3h,030h,033h,031h,0e0h,00fh,02eh,0e3h	; 7243  .,..0..5.031....
	defb 030h,031h,0e5h,02eh,0e3h,030h,031h,0e5h,035h,0e3h,031h,033h,031h,0e0h,00fh,02eh	; 7253  01...01.5.131...
	defb 0e3h,030h,031h,0e5h,02eh,0e3h,030h,031h,0e5h,035h,0e3h,031h,033h,031h,031h,030h	; 7263  .01...01.5.13110
	defb 030h,02eh,02eh,02ch,02ch,029h,029h,027h,027h,025h,025h,024h,020h,0e0h,033h,022h	; 7273  0..,,))''%%$ .3"
	defb 0ech,025h,0e3h,000h,024h,027h,0e5h,025h,0ech,029h,0e3h,027h,0e5h,02ch,02eh,0ebh	; 7283  .%..$'.%.).'.,..
	defb 080h,0b1h,071h,097h,002h,08dh,010h,003h,0a5h,088h,003h,000h,0e3h,029h,011h,000h	; 7293  ..q..........)..
	defb 011h,000h,011h,011h,011h,011h,000h,01dh,011h,011h,01bh,01dh,011h,0e9h,000h,081h	; 72a3  ................
	defb 010h,09bh,072h,000h,0e3h,029h,011h,000h,011h,000h,011h,011h,011h,011h,000h,01dh	; 72b3  ..r..)..........
	defb 011h,011h,01bh,01dh,016h,0e3h,016h,01dh,022h,014h,014h,01bh,020h,01eh,0e4h,01dh	; 72c3  ........"... ...
	defb 01bh,019h,018h,016h,014h,0e3h,000h,014h,014h,000h,014h,01bh,020h,014h,000h,014h	; 72d3  ............ ...
	defb 014h,000h,014h,01bh,020h,014h,000h,014h,014h,000h,014h,01bh,020h,014h,000h,014h	; 72e3  .... ....... ...
	defb 014h,000h,014h,01bh,020h,016h,000h,016h,016h,000h,016h,000h,016h,016h,000h,016h	; 72f3  .... ...........
	defb 016h,000h,016h,000h,016h,016h,000h,016h,016h,000h,016h,000h,016h,016h,000h,016h	; 7303  ................
	defb 016h,000h,016h,000h,016h,014h,000h,014h,014h,000h,014h,01bh,020h,014h,000h,014h	; 7313  ............ ...
	defb 014h,000h,014h,01bh,020h,014h,000h,014h,014h,000h,014h,01bh,020h,014h,000h,014h	; 7323  .... ....... ...
	defb 014h,000h,014h,01bh,020h,016h,000h,016h,016h,000h,016h,000h,016h,016h,000h,016h	; 7333  .... ...........
	defb 016h,000h,016h,000h,016h,016h,000h,016h,016h,000h,016h,000h,016h,016h,016h,019h	; 7343  ................
	defb 019h,018h,018h,016h,016h,014h,000h,014h,014h,000h,014h,01bh,020h,014h,000h,014h	; 7353  ............ ...
	defb 014h,000h,014h,01bh,020h,014h,000h,014h,014h,000h,014h,01bh,020h,014h,000h,014h	; 7363  .... ....... ...
	defb 014h,000h,014h,01bh,020h,016h,000h,016h,016h,000h,016h,000h,016h,016h,000h,016h	; 7373  .... ...........
	defb 016h,000h,016h,000h,016h,016h,000h,016h,016h,000h,016h,000h,016h,016h,000h,016h	; 7383  ................
	defb 016h,000h,016h,000h,016h,014h,000h,014h,014h,000h,014h,01bh,020h,014h,000h,014h	; 7393  ............ ...
	defb 014h,000h,014h,01bh,020h,014h,000h,014h,014h,000h,014h,01bh,020h,014h,000h,014h	; 73a3  .... ....... ...
	defb 014h,000h,014h,01bh,020h,016h,0ech,019h,0e3h,000h,018h,01bh,0e5h,019h,0ech,01dh	; 73b3  .... ...........
	defb 0e3h,01bh,0e5h,020h,016h,0e3h,000h,016h,016h,000h,016h,000h,016h,016h,016h,019h	; 73c3  ... ............
	defb 019h,018h,018h,016h,016h,080h,098h,072h,0c6h,0e7h,0c5h,0c6h,0e3h,000h,0c6h,0c6h	; 73d3  .......r........
	defb 0c5h,0e7h,0c6h,0c5h,0c6h,0e3h,000h,0c6h,0c6h,0c5h,0e5h,0c5h,0e3h,0c5h,0c6h,0e7h	; 73e3  ................
	defb 0c5h,0c6h,0e3h,000h,0c6h,0c6h,0c5h,0e7h,0c6h,0c5h,0c6h,0e3h,000h,0c6h,0c6h,0c5h	; 73f3  ................
	defb 0e5h,0c5h,0e3h,0c5h,0c6h,0e7h,0c5h,0c6h,0e3h,000h,0c6h,0c6h,0c5h,0e7h,0c6h,0c5h	; 7403  ................
	defb 0c6h,0e3h,000h,0c6h,0c6h,0c5h,0e5h,0c5h,0e3h,0c5h,0c6h,0e7h,0c5h,0c6h,0e3h,000h	; 7413  ................
	defb 0c6h,0c6h,0c5h,0e7h,0c6h,0c5h,0c5h,0e2h,0c5h,0c5h,0e4h,0c5h,0c5h,0c5h,0c5h,0c6h	; 7423  ................
	defb 0e3h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h	; 7433  ................
	defb 0c6h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c5h,0c6h,0c6h,0c6h	; 7443  ................
	defb 0c6h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c5h,0c6h,0c6h,0c6h	; 7453  ................
	defb 0c6h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c5h,0c5h,0c5h,0c5h	; 7463  ................
	defb 0c6h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c5h,0c6h,0c6h,0c6h	; 7473  ................
	defb 0c6h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c5h,0c6h,0c6h,0c6h	; 7483  ................
	defb 0c6h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c5h,0c6h,0c6h,0c6h	; 7493  ................
	defb 0c6h,0c6h,0c5h,000h,0c5h,000h,0c6h,0c6h,0c5h,0c5h,000h,0c5h,0c5h,0c5h,0c5h,0c5h	; 74a3  ................
	defb 0c6h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c5h,0c6h,0c6h,0c6h	; 74b3  ................
	defb 0c6h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c5h,0c6h,0c6h,0c6h	; 74c3  ................
	defb 0c6h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c5h,0c6h,0c6h,0c6h	; 74d3  ................
	defb 0c6h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c5h,000h,0c5h,0c5h	; 74e3  ................
	defb 0c6h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c5h,0c6h,0c6h,0c6h	; 74f3  ................
	defb 0c6h,000h,0c6h,0c6h,0c5h,000h,0c6h,0c6h,0c6h,000h,0c6h,0c6h,0c5h,0c6h,0c6h,0c6h	; 7503  ................
	defb 0c5h,0c6h,0c6h,0c5h,0c6h,0c6h,0c5h,0c5h,0c5h,0c6h,0c6h,0c5h,0c6h,0c6h,0c5h,0c5h	; 7513  ................
	defb 0c5h,0e2h,0c5h,0c5h,0c5h,0e3h,0c5h,0c5h,0e2h,0c5h,0c5h,0c5h,0e3h,0c5h,0c5h,0c5h	; 7523  ................
	defb 000h,0c5h,022h,022h,022h,022h,080h,0dbh,073h	; 7533  ..""""..s

; ----------------------------------------------------------------------
; DATOS son_10: Musica 0x10: los rotulos del arranque
;   0x753c..0x764c  (272 bytes)
DATA_son_10:
	defb 086h,087h,075h,000h,001h,00dh,002h,000h,000h,06eh,000h,0b0h,075h,007h,000h,004h	; 753c  ..u......n..u...
	defb 001h,00ah,003h,000h,000h,06eh,004h,0cch,075h,00bh,000h,001h,001h,009h,000h,001h	; 754c  .....n..u.......
	defb 000h,06eh,001h,0cch,075h,007h,000h,005h,001h,00bh,007h,001h,000h,06eh,005h,0cah	; 755c  .n..u........n..
	defb 075h,004h,000h,002h,001h,00ch,004h,000h,000h,06eh,002h,0dbh,075h,00eh,000h,003h	; 756c  u........n..u...
	defb 002h,00ch,004h,000h,000h,06eh,003h,00eh,076h,001h,001h,004h,000h,001h,00ah,003h	; 757c  .....n..v.......
	defb 000h,000h,06eh,000h,0b0h,075h,001h,001h,00ah,00ah,001h,000h,06eh,001h,0cch,075h	; 758c  ..n..u......n..u
	defb 002h,001h,009h,003h,001h,000h,06eh,002h,0dbh,075h,003h,00eh,00ah,002h,000h,000h	; 759c  ......n..u......
	defb 06eh,002h,00eh,076h,08dh,010h,00bh,025h,0e5h,02ah,028h,0e3h,02ah,028h,0e5h,025h	; 75ac  n..v...%.*(.*(.%
	defb 0e3h,023h,0e5h,023h,0e3h,025h,0e7h,081h,010h,0b3h,075h,091h,001h,082h,097h,003h	; 75bc  .#.#.%....u.....
	defb 08dh,010h,002h,000h,0ebh,081h,010h,0cfh,075h,03ah,0edh,02eh,0e0h,0aeh,082h,08dh	; 75cc  ........u:......
	defb 010h,002h,000h,0ebh,081h,010h,0deh,075h,08dh,010h,004h,01eh,0e5h,000h,01eh,000h	; 75dc  .......u........
	defb 01eh,000h,000h,0e7h,081h,010h,0e7h,075h,08dh,010h,004h,083h,001h,036h,0e5h,03ah	; 75ec  .......u.....6.:
	defb 038h,0e3h,03ah,038h,0e5h,036h,0e3h,034h,0e5h,034h,0e3h,036h,0e7h,081h,010h,0f7h	; 75fc  8.:8.6.4.4.6....
	defb 075h,082h,08dh,010h,002h,000h,0ebh,081h,010h,011h,076h,08dh,010h,004h,000h,0e5h	; 760c  u.........v.....
	defb 0c2h,0e3h,0c2h,000h,0e5h,0c2h,0e3h,0c2h,000h,0e5h,0c2h,0e3h,0c2h,0c2h,0e5h,000h	; 761c  ................
	defb 081h,010h,01ah,076h,08dh,010h,004h,0c2h,0e5h,0c0h,0e3h,0c0h,0c2h,0e5h,0c0h,0e3h	; 762c  ...v............
	defb 0c0h,0c2h,0e5h,0c0h,0e3h,0c0h,0c0h,0e5h,0c2h,0e3h,0c2h,081h,010h,033h,076h,082h	; 763c  .............3v.

; ----------------------------------------------------------------------
; DATOS son_11: Ruido 0x11 (y del 0x12 al 0x20): la energia, antes de la pelea
;   0x764c..0x76cd  (129 bytes)
DATA_son_11:
	defb 082h,067h,076h,006h,001h,00ch,000h,000h,000h,000h,001h,074h,076h,030h,000h,007h	; 764c  .gv........tv0..
	defb 001h,00bh,001h,000h,000h,000h,002h,072h,076h,030h,000h,001h,003h,003h,00dh,000h	; 765c  .......rv0......
	defb 000h,000h,000h,001h,0aeh,076h,000h,0e5h,061h,0e1h,055h,049h,03dh,031h,025h,019h	; 766c  .....v..a.UI=1%.
	defb 00dh,001h,08ah,0fah,093h,00bh,00bh,094h,041h,00dh,0e5h,094h,0c1h,001h,0e5h,089h	; 767c  ........A.......
	defb 001h,095h,083h,076h,08dh,010h,00ah,094h,041h,00dh,0e5h,094h,0c1h,001h,0e5h,081h	; 768c  ...v....A.......
	defb 010h,093h,076h,093h,084h,050h,094h,041h,00dh,0e5h,094h,0c1h,001h,0e5h,095h,0a2h	; 769c  ..v..P.A........
	defb 076h,082h,093h,00ch,00ah,094h,003h,00dh,0e5h,094h,083h,001h,0e5h,089h,001h,095h	; 76ac  v...............
	defb 0b1h,076h,093h,084h,030h,094h,003h,014h,0e5h,094h,083h,008h,0e5h,095h,0c1h,076h	; 76bc  .v..0..........v
	defb 082h	; 76cc

; ----------------------------------------------------------------------
; DATOS son_21: Ruido 0x21: ningun programa lo pide
;   0x76cd..0x76eb  (30 bytes)
DATA_son_21:
	defb 081h,0dch,076h,006h,001h,00fh,000h,000h,000h,03ch,001h,0e7h,076h,01fh,000h,001h	; 76cd  ..v......<..v...
	defb 003h,003h,00eh,003h,000h,000h,03ch,001h,0e7h,076h,025h,0e5h,025h,082h	; 76dd  ......<..v%.%.

; ----------------------------------------------------------------------
; DATOS son_22: Ruido 0x22: concentrarse, y el ninio que se va
;   0x76eb..0x773a  (79 bytes)
DATA_son_22:
	defb 083h,012h,077h,006h,001h,00ch,000h,000h,000h,000h,002h,031h,077h,001h,001h,007h	; 76eb  ..w........1w...
	defb 003h,00bh,000h,000h,000h,000h,000h,01dh,077h,000h,000h,008h,003h,00ch,001h,000h	; 76fb  ........w.......
	defb 000h,0fah,001h,01dh,077h,000h,000h,001h,003h,003h,00ch,000h,000h,000h,000h,001h	; 770b  ....w...........
	defb 01dh,077h,061h,0e1h,019h,02ch,031h,03dh,049h,055h,055h,090h,001h,093h,084h,020h	; 771b  .wa..,1=IUU.... 
	defb 055h,061h,095h,02bh,077h,082h,093h,084h,030h,0c3h,0e1h,095h,034h,077h,082h	; 772b  Ua.+w...0...4w.

; ----------------------------------------------------------------------
; DATOS son_23: Ruido 0x23: un golpe en clase, y el corte
;   0x773a..0x778b  (81 bytes)
DATA_son_23:
	defb 081h,049h,077h,006h,002h,005h,000h,000h,000h,000h,002h,054h,077h,000h,000h,001h	; 773a  .Iw........Tw...
	defb 003h,002h,00dh,000h,000h,000h,000h,001h,071h,077h,08dh,010h,005h,025h,0e3h,08ah	; 774a  ........qw...%..
	defb 002h,081h,010h,057h,077h,090h,001h,0a3h,022h,093h,084h,060h,02ch,0e1h,08ah,0fdh	; 775a  ...Ww..."..`,...
	defb 02ch,08ah,003h,095h,066h,077h,082h,08dh,010h,004h,025h,0e3h,08ah,002h,081h,010h	; 776a  ,...fw....%.....
	defb 074h,077h,090h,003h,08ah,0ffh,093h,084h,060h,025h,0e1h,001h,019h,095h,083h,077h	; 777a  tw......`%.....w
	defb 082h	; 778a

; ----------------------------------------------------------------------
; DATOS son_24: Ruido 0x24: la puerta del aula, y la que se rompe
;   0x778b..0x77aa  (31 bytes)
DATA_son_24:
	defb 081h,09ah,077h,006h,001h,00dh,000h,000h,000h,078h,005h,0a5h,077h,01bh,000h,001h	; 778b  ..w......x..w...
	defb 003h,001h,00dh,000h,000h,000h,000h,001h,0a5h,077h,094h,043h,020h,0e5h,082h	; 779b  .........w.C ..

; ----------------------------------------------------------------------
; DATOS son_25: Ruido 0x25: el suelo revienta
;   0x77aa..0x77d1  (39 bytes)
DATA_son_25:
	defb 081h,0b9h,077h,006h,001h,00fh,000h,000h,000h,078h,000h,0c4h,077h,023h,000h,001h	; 77aa  ..w......x..w#..
	defb 003h,003h,00dh,000h,000h,000h,078h,001h,0cah,077h,001h,0e5h,08ah,0fdh,001h,082h	; 77ba  ......x..w......
	defb 061h,0e1h,094h,042h,020h,0ebh,082h	; 77ca

; ----------------------------------------------------------------------
; DATOS son_26: Ruido 0x26: la onda de choque, y las garras
;   0x77d1..0x782b  (90 bytes)
DATA_son_26:
	defb 083h,0f8h,077h,006h,003h,00dh,000h,000h,000h,000h,000h,00dh,078h,000h,000h,007h	; 77d1  ..w.........x...
	defb 001h,00dh,000h,000h,000h,064h,001h,026h,078h,01ch,000h,008h,001h,00dh,001h,000h	; 77e1  .....d.&x.......
	defb 000h,064h,002h,024h,078h,01ch,000h,002h,003h,003h,00ch,000h,000h,000h,000h,001h	; 77f1  .d.$x...........
	defb 026h,078h,004h,003h,00ch,000h,000h,000h,000h,002h,00dh,078h,08fh,001h,061h,0e1h	; 7801  &x.........x..a.
	defb 055h,049h,03dh,031h,025h,019h,00dh,001h,093h,084h,020h,094h,083h,025h,0e5h,095h	; 7811  UI=1%..... ..%..
	defb 01ch,078h,082h,000h,0e5h,094h,042h,059h,0ebh,082h	; 7821  .x....BY..

; ----------------------------------------------------------------------
; DATOS son_27: Ruido 0x27: el rayo
;   0x782b..0x7866  (59 bytes)
DATA_son_27:
	defb 081h,03ah,078h,006h,001h,00dh,000h,000h,000h,03ch,001h,045h,078h,020h,000h,001h	; 782b  .:x......<.Ex ..
	defb 003h,003h,00bh,003h,000h,000h,000h,001h,050h,078h,024h,0e9h,093h,084h,060h,024h	; 783b  ........Px$...`$
	defb 0e3h,095h,04ah,078h,082h,08dh,010h,05ah,08fh,001h,055h,0e1h,08fh,00eh,055h,08fh	; 784b  ..Jx...Z..U...U.
	defb 0fbh,055h,08fh,0feh,08fh,055h,081h,010h,053h,078h,082h	; 785b  .U...U..Sx.

; ----------------------------------------------------------------------
; DATOS son_28: Ruido 0x28: ningun programa lo pide
;   0x7866..0x78b0  (74 bytes)
DATA_son_28:
	defb 082h,081h,078h,006h,001h,00eh,000h,000h,000h,032h,000h,0a2h,078h,021h,000h,007h	; 7866  ..x......2..x!..
	defb 001h,00eh,001h,000h,000h,032h,001h,0a0h,078h,021h,000h,003h,003h,001h,00ch,009h	; 7876  .....2..x!......
	defb 000h,000h,032h,000h,01fh,079h,004h,001h,00ch,000h,000h,000h,032h,001h,022h,079h	; 7886  ..2..y......2."y
	defb 005h,003h,00ch,000h,000h,000h,032h,002h,0a5h,078h,000h,0e5h,001h,0ebh,082h,094h	; 7896  ......2..x......
	defb 084h,093h,084h,010h,001h,0e5h,095h,0aah,078h,082h	; 78a6  ........x.

; ----------------------------------------------------------------------
; DATOS son_29: Ruido 0x29: las llamas del samurai
;   0x78b0..0x78d9  (41 bytes)
DATA_son_29:
	defb 081h,0c2h,078h,006h,001h,00dh,000h,000h,000h,03ch,001h,0bfh,078h,024h,000h,001h	; 78b0  ..x......<..x$..
	defb 0e9h,082h,001h,003h,003h,00eh,000h,000h,000h,000h,001h,0cdh,078h,093h,084h,030h	; 78c0  ............x..0
	defb 019h,0e1h,025h,089h,001h,095h,0d0h,078h,082h	; 78d0  ..%....x.

; ----------------------------------------------------------------------
; DATOS son_2A: Ruido 0x2A: ningun programa lo pide
;   0x78d9..0x7936  (93 bytes)
DATA_son_2A:
	defb 083h,000h,079h,006h,001h,00dh,009h,000h,000h,064h,002h,01fh,079h,01dh,000h,007h	; 78d9  ..y......d..y...
	defb 001h,00dh,000h,000h,000h,032h,001h,022h,079h,01dh,000h,008h,001h,00dh,000h,000h	; 78e9  .....2."y.......
	defb 000h,032h,000h,02bh,079h,01dh,000h,003h,003h,001h,00dh,009h,000h,000h,032h,000h	; 78f9  .2.+y.........2.
	defb 01fh,079h,004h,001h,00dh,000h,000h,000h,032h,001h,022h,079h,005h,001h,00dh,000h	; 7909  .y......2."y....
	defb 000h,000h,032h,002h,02bh,079h,008h,0ebh,082h,093h,084h,008h,001h,0e3h,095h,025h	; 7919  ..2.+y.........%
	defb 079h,082h,094h,0c1h,093h,084h,008h,001h,0e5h,095h,030h,079h,082h	; 7929  y.........0y.

; ----------------------------------------------------------------------
; DATOS son_2B: Ruido 0x2B: el samurai aparece
;   0x7936..0x796f  (57 bytes)
DATA_son_2B:
	defb 081h,045h,079h,006h,001h,00eh,000h,000h,000h,03ch,001h,050h,079h,024h,000h,001h	; 7936  .Ey......<.Py$..
	defb 003h,003h,00dh,000h,000h,000h,000h,001h,053h,079h,029h,0e9h,082h,08fh,001h,001h	; 7946  ........Sy).....
	defb 0e7h,002h,0e2h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; 7956  ................
	defb 093h,084h,020h,012h,0e3h,095h,069h,079h,082h	; 7966  .. ...iy.

; ----------------------------------------------------------------------
; DATOS son_2C: Ruido 0x2C (y 0x2D): un golpe seco: el que mas se usa
;   0x796f..0x79a6  (55 bytes)
DATA_son_2C:
	defb 081h,07eh,079h,006h,001h,00eh,000h,000h,000h,03ch,001h,089h,079h,01ch,000h,001h	; 796f  .~y......<..y...
	defb 003h,003h,00dh,000h,000h,000h,000h,001h,08ch,079h,025h,0e9h,082h,061h,0e1h,055h	; 797f  .........y%..a.U
	defb 05ch,031h,025h,019h,055h,055h,090h,001h,093h,080h,010h,08ah,0ffh,055h,08ah,0fdh	; 798f  \1%.UU.......U..
	defb 055h,08ah,003h,095h,09ah,079h,082h	; 799f

; ----------------------------------------------------------------------
; DATOS son_2E: Ruido 0x2E: los fogonazos de la barrera
;   0x79a6..0x7a02  (92 bytes)
DATA_son_2E:
	defb 000h,0cdh,0cch,05ch,084h,0ddh,079h,001h,001h,00dh,000h,000h,000h,03ch,005h,0f2h	; 79a6  ...\..y......<..
	defb 079h,025h,000h,002h,001h,00dh,001h,000h,000h,03ch,004h,0f2h,079h,025h,000h,003h	; 79b6  y%.......<..y%..
	defb 001h,00ah,000h,000h,000h,078h,003h,0f5h,079h,025h,000h,004h,001h,008h,001h,000h	; 79c6  .....x..y%......
	defb 000h,078h,002h,0f7h,079h,025h,000h,002h,001h,003h,00bh,000h,000h,000h,078h,001h	; 79d6  .x..y%........x.
	defb 0f5h,079h,002h,003h,009h,000h,000h,000h,078h,002h,0f7h,079h,00eh,0ebh,082h,000h	; 79e6  .y......x..y....
	defb 0e5h,084h,004h,099h,061h,0e5h,005h,0ebh,084h,004h,099h,0aah	; 79f6  ....a.......

; ----------------------------------------------------------------------
; DATOS son_2F: Ruido 0x2F: el rayo cae sobre el monstruo
;   0x7a02..0x7a7d  (123 bytes)
DATA_son_2F:
	defb 000h,0cdh,0cch,05ch,084h,039h,07ah,001h,003h,00ch,000h,000h,000h,000h,000h,058h	; 7a02  ...\.9z........X
	defb 07ah,000h,000h,002h,001h,00ch,000h,000h,000h,064h,002h,071h,07ah,02ch,000h,003h	; 7a12  z........d.qz,..
	defb 001h,00ch,001h,000h,000h,064h,003h,06fh,07ah,02ch,000h,004h,001h,00ch,000h,000h	; 7a22  .....d.oz,......
	defb 000h,000h,004h,06fh,07ah,02ch,000h,003h,003h,003h,00dh,000h,000h,000h,000h,000h	; 7a32  ...oz,..........
	defb 071h,07ah,004h,003h,00dh,000h,000h,000h,000h,001h,06fh,07ah,005h,003h,00dh,000h	; 7a42  qz........oz....
	defb 000h,000h,000h,002h,058h,07ah,08fh,001h,061h,0e1h,055h,049h,03dh,031h,025h,019h	; 7a52  ....Xz..a.UI=1%.
	defb 00dh,001h,093h,084h,020h,094h,081h,001h,0e5h,095h,067h,07ah,0aah,000h,0e5h,061h	; 7a62  .... .....gz...a
	defb 0e1h,055h,093h,084h,029h,005h,0e1h,095h,077h,07ah,0aah	; 7a72  .U..)...wz.

; ----------------------------------------------------------------------
; DATOS son_30: Ruido 0x30: el demonio de detras del rubio
;   0x7a7d..0x7af6  (121 bytes)
DATA_son_30:
	defb 000h,0cdh,0cch,05ch,085h,0c0h,07ah,001h,061h,00ch,000h,000h,000h,028h,000h,0e4h	; 7a7d  ...\..z.a....(..
	defb 07ah,028h,000h,002h,001h,00ch,001h,000h,000h,028h,001h,0e4h,07ah,028h,000h,003h	; 7a8d  z(.......(..z(..
	defb 001h,00ch,000h,000h,000h,078h,002h,0d7h,07ah,028h,000h,004h,001h,00ch,000h,000h	; 7a9d  .....x..z(......
	defb 000h,028h,003h,0e2h,07ah,028h,000h,005h,001h,00ch,006h,000h,000h,028h,004h,0e2h	; 7aad  .(..z(.......(..
	defb 07ah,028h,000h,002h,000h,001h,00dh,000h,000h,000h,078h,000h,0d7h,07ah,001h,001h	; 7abd  z(........x..z..
	defb 00dh,000h,000h,000h,000h,001h,0d5h,07ah,000h,0e5h,093h,084h,010h,094h,0c1h,001h	; 7acd  .......z........
	defb 0e7h,095h,0dah,07ah,0aah,000h,0e5h,011h,0ebh,093h,084h,010h,011h,0e5h,089h,0ffh	; 7add  ...z............
	defb 095h,0e9h,07ah,0aah,094h,004h,055h,0ebh,0aah	; 7aed  ..z...U..

; ----------------------------------------------------------------------
; DATOS son_31: Ruido 0x31: el extintor, y el fuego
;   0x7af6..0x7b2a  (52 bytes)
DATA_son_31:
	defb 001h,006h,003h,00bh,000h,000h,000h,000h,001h,001h,07bh,061h,0e1h,025h,020h,019h	; 7af6  ..........{a.% .
	defb 014h,00dh,008h,001h,08fh,01fh,08ah,0fah,08dh,010h,007h,08fh,0fdh,08ah,001h,019h	; 7b06  ................
	defb 0e3h,001h,00dh,089h,001h,081h,010h,011h,07bh,093h,084h,020h,019h,0e3h,001h,00dh	; 7b16  ........{.. ....
	defb 095h,022h,07bh,082h	; 7b26

; ----------------------------------------------------------------------
; DATOS son_32: Ruido 0x32: las explosiones, y el tajo
;   0x7b2a..0x7bb8  (142 bytes)
DATA_son_32:
	defb 000h,0cdh,0cch,05ch,085h,06dh,07bh,001h,063h,00bh,000h,000h,000h,000h,000h,08ch	; 7b2a  ...\.m{.c.......
	defb 07bh,000h,000h,002h,001h,00dh,000h,000h,000h,03ch,005h,0a9h,07bh,02eh,000h,003h	; 7b3a  {........<..{...
	defb 001h,00dh,001h,000h,00ch,03ch,004h,0a9h,07bh,02eh,000h,004h,001h,00dh,000h,000h	; 7b4a  .....<..{.......
	defb 000h,03ch,003h,0a7h,07bh,02eh,000h,005h,001h,00dh,001h,000h,00ch,03ch,002h,0a7h	; 7b5a  .<..{........<..
	defb 07bh,02eh,000h,003h,003h,003h,009h,000h,000h,000h,000h,000h,08ch,07bh,004h,001h	; 7b6a  {............{..
	defb 00dh,000h,000h,000h,03ch,001h,0a9h,07bh,005h,001h,00dh,000h,000h,001h,03ch,002h	; 7b7a  ....<..{......<.
	defb 0a7h,07bh,08fh,001h,061h,0e1h,055h,049h,03dh,031h,025h,019h,00dh,001h,090h,002h	; 7b8a  .{..a.UI=1%.....
	defb 096h,028h,093h,084h,007h,025h,0e5h,08fh,003h,095h,09fh,07bh,0aah,000h,0e3h,005h	; 7b9a  .(...%.....{....
	defb 0e3h,005h,005h,093h,084h,007h,005h,0e7h,089h,0ffh,095h,0b0h,07bh,082h	; 7baa  ............{.

; ----------------------------------------------------------------------
; DATOS son_33: Ruido 0x33: el petardo, y los edificios que caen
;   0x7bb8..0x7c12  (90 bytes)
DATA_son_33:
	defb 000h,0cdh,0cch,05ch,083h,0e3h,07bh,001h,001h,00eh,000h,000h,000h,03ch,005h,0f8h	; 7bb8  ...\..{......<..
	defb 07bh,026h,000h,002h,001h,00eh,001h,000h,000h,03ch,004h,0f8h,07bh,026h,000h,003h	; 7bc8  {&.......<..{&..
	defb 002h,00ch,001h,000h,000h,03ch,002h,0fbh,07bh,000h,000h,002h,001h,002h,00dh,000h	; 7bd8  .....<..{.......
	defb 000h,000h,03ch,001h,0fbh,07bh,002h,001h,00bh,000h,000h,000h,03ch,002h,008h,07ch	; 7be8  ..<..{......<..|
	defb 001h,0ebh,0aah,08fh,01fh,093h,084h,010h,025h,0e3h,08fh,0ffh,095h,000h,07ch,082h	; 7bf8  ........%.....|.
	defb 084h,004h,099h,008h,0e7h,001h,084h,000h,099h,0aah	; 7c08  ..........

; ----------------------------------------------------------------------
; DATOS son_34: Ruido 0x34: el periquito pliega las alas
;   0x7c12..0x7c55  (67 bytes)
DATA_son_34:
	defb 082h,02dh,07ch,006h,001h,00ch,000h,000h,000h,000h,002h,044h,07ch,004h,000h,007h	; 7c12  .-|........D|...
	defb 001h,00bh,000h,000h,000h,000h,003h,042h,07ch,004h,000h,002h,003h,001h,00bh,000h	; 7c22  .......B|.......
	defb 000h,000h,000h,001h,044h,07ch,004h,001h,00ah,000h,000h,000h,000h,002h,042h,07ch	; 7c32  ....D|........B|
	defb 000h,0e5h,094h,042h,08dh,010h,001h,05eh,0e5h,060h,05dh,05fh,000h,0e9h,081h,010h	; 7c42  ...B...^.`]_....
	defb 049h,07ch,082h	; 7c52
