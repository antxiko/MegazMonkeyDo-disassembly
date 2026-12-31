; ==========================================================================
; MEGAZ MONKEY DO - MSX2 (MONKEYDO, 1989) - BASAM3.OBJ: lo mismo, con las musicas del acto 4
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
; Esta es una version anterior del motor: no sabe usar el MSX-AUDIO. Lo demas es igual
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
	defb 002h,046h,04fh,08fh,040h,002h,046h,049h,096h,040h,004h,04bh,049h,04eh,047h,099h	; 406d  .FO.@.FI.@.KING.
	defb 044h,005h,042h,049h,052h,04fh,04eh,022h,046h,005h,04bh,04fh,052h,04fh,04eh,0a6h	; 407d  D.BIRON"F.KORON.
	defb 047h,000h	; 408d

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
	ld (0445bh),de		;40ab   ; un bit por color: con -1, los dieciseis
	ld a,(hl)			;40af
	inc hl			;40b0
	cp 02ch		;40b1   ; la coma
	jr nz,$+85		;40b3
	ld ix,0521ch		;40b5   ; GETBYT: un numero de 0 a 255
	ld iy,(0fcc0h)		;40b9
	call 0001ch		;40bd   ; BIOS CALSLT - Executes inter-slot call
	ld (0445dh),a		;40c0   ; cuantos cuadros dura cada paso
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
; CODIGO 0x40d7..0x42af  (472 bytes)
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
	jp calla_voz_5446		;4182   ; y calla todo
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
	call mira_opll		;4226   ; mira_audio: ¿Hay BIOS ampliada con MSX-AUDIO?
	jr c,busca_psg		;4229   ; busca_music: Un MSX-MUSIC
	pop af			;422b
	or 080h		;422c   ; con MSX-MUSIC
	ret			;422e
busca_psg:		; Solo el PSG
	pop af			;422f
	sub a			;4230
	ret			;4231
mira_opll:		; Busca "OPLL" en 401C de cada ranura y luego "APRL" en 4018
	ld ix,042afh		;4232   ; las ocho letras, para el de dentro del ordenador
	ld hl,04018h		;4236
	ld b,008h		;4239
	call mira_ranuras		;423b   ; mira_ranuras: Las cuatro ranuras y sus subranuras
	scf			;423e
	ccf			;423f
	ei			;4240
	ret z			;4241
	ld ix,042b3h		;4242   ; solo las cuatro ultimas, para un cartucho
	ld hl,0401ch		;4246
	ld b,004h		;4249
	call mira_ranuras		;424b   ; mira_ranuras: Las cuatro ranuras y sus subranuras
	scf			;424e
	ei			;424f
	ret nz			;4250
	ld hl,07ff6h		;4251   ; en un cartucho hay que abrirle los puertos
	ld e,001h		;4254
	call 00014h		;4256   ; BIOS WRSLT - Writes a value to an address in another slot | WRSLT
	or 0ffh		;4259
mira_fin:		; Con acarreo si no esta
	ei			;425b
	ret			;425c
mira_ranuras:		; Las cuatro ranuras y sus subranuras
	ld de,0fcc1h		;425d   ; 0xFCC1 EXPTBL
	ld c,000h		;4260
mira_ranura:		; Una
	ld a,(de)			;4262
	and a			;4263
	jp m,mira_subranuras		;4264   ; esta ampliada
	ld a,c			;4267
	call mira_otra_4293		;4268
	ret z			;426b
	jr mira_otra		;426c   ; mira_otra: La siguiente
mira_subranuras:		; Sus cuatro subranuras
	ld a,c			;426e
	or 080h		;426f
	call mira_otra_4293		;4271
	ret z			;4274
	ld a,c			;4275
	or 084h		;4276   ; subranura 1
	call mira_otra_4293		;4278
	ret z			;427b
	ld a,c			;427c
	or 088h		;427d   ; subranura 2
	call mira_otra_4293		;427f
	ret z			;4282
	ld a,c			;4283
	or 08ch		;4284   ; subranura 3
	call mira_otra_4293		;4286
	ret z			;4289
mira_otra:		; La siguiente
	inc de			;428a
	inc c			;428b
	ld a,c			;428c
	cp 004h		;428d
	jr nz,mira_ranura		;428f   ; mira_ranura: Una
	and a			;4291
	ret			;4292
mira_otra_4293:
	push bc			;4293
	push de			;4294
	push hl			;4295
	push ix		;4296
compara_letra:		; Una
	ld c,a			;4298
	push bc			;4299
	call 0000ch		;429a   ; BIOS RDSLT - Reads the value of an address in another slot | RDSLT
	pop bc			;429d
	cp (ix+000h)		;429e   ; +0x00 que suena
	jr nz,compara_fin		;42a1   ; compara_fin: Cero si son iguales
	inc hl			;42a3
	inc ix		;42a4
	ld a,c			;42a6
	djnz compara_letra		;42a7   ; compara_letra: Una
compara_fin:		; Cero si son iguales
	pop ix		;42a9
	pop hl			;42ab
	pop de			;42ac
	pop bc			;42ad
	ret			;42ae

; ----------------------------------------------------------------------
; DATOS letras_fm: "APRL" y "OPLL": asi se reconoce un MSX-MUSIC
;   0x42af..0x42b7  (8 bytes)
DATA_letras_fm:
	defb 041h,050h,052h,04ch,04fh,050h,04ch,04ch	; 42af  APRLOPLL

; ======================================================================
; CODIGO 0x42b7..0x443b  (388 bytes)
; ======================================================================


entra_fo:		; Dos saltos fijos, para llamar a los fundidos desde codigo maquina. Ningun programa del disco lo hace
	jp apaga		;42b7
entra_fi:		; El de encender
	jp enciende		;42ba
apaga:		; Siete pasos: a cada uno, un punto menos de rojo, de azul y de verde
	call colores_lee		;42bd   ; los colores de la VRAM, a la copia de 0x443B
	ld a,007h		;42c0   ; siete pasos: cada componente va de 0 a 7
	ld (0445fh),a		;42c2
	di			;42c5   ; nada de interrupciones mientras se cambia el gancho
	ld hl,0fd9fh		;42c6   ; H.TIMI, el gancho de cada cuadro
	ld de,fundido_cadena		;42c9   ; lo que habia se guarda detras del codigo propio, para seguir la cadena
	ld bc,00005h		;42cc
	ldir		;42cf
	ld a,0c3h		;42d1   ; 0xC3: `jp`
	ld (0fd9fh),a		;42d3
	ld hl,apaga_cuadro		;42d6   ; a apaga_cuadro
	ld (0fda0h),hl		;42d9
	ei			;42dc
apaga_espera:		; Espera a que el gancho acabe
	ld a,(0445fh)		;42dd   ; la cuenta de pasos
	cp 0ffh		;42e0   ; 0xFF: ya bajo de cero, ocho veces en total
	jr nz,apaga_espera		;42e2
fundido_quita:		; Devuelve el gancho que habia
	di			;42e4
	ld hl,fundido_cadena		;42e5   ; los cinco bytes guardados
	ld de,0fd9fh		;42e8
	ld bc,00005h		;42eb
	ldir		;42ee
	ei			;42f0
	ret			;42f1
apaga_cuadro:		; En cada cuadro, desde H.TIMI
	push af			;42f2   ; guarda todos los registros, tambien AF' y no los otros tres
	push bc			;42f3
	push de			;42f4
	push hl			;42f5
	push ix		;42f6
	push iy		;42f8
	ex af,af'			;42fa
	push af			;42fb
	ld ix,0445dh		;42fc   ; el ritmo y su cuenta, 0x445D y 0x445E
	ld a,(ix+000h)		;4300
	inc (ix+001h)		;4303   ; un cuadro mas
	cp (ix+001h)		;4306
	jr nz,fundido_sigue		;4309   ; aun no toca
	ld (ix+001h),000h		;430b   ; la cuenta, a cero
	ld hl,0445fh		;430f   ; un paso menos por dar
	dec (hl)			;4312
	call oscurece		;4313   ; la copia baja un punto
	call colores_manda		;4316   ; y al VDP
fundido_sigue:		; Repone los registros y sigue la cadena
	pop af			;4319   ; el otro AF, que se guardo el ultimo
	ex af,af'			;431a
	pop iy		;431b
	pop ix		;431d
	pop hl			;431f   ; y los demas, al reves de como entraron
	pop de			;4320
	pop bc			;4321
	pop af			;4322
fundido_cadena:		; Los cinco bytes que habia en H.TIMI se copian aqui encima
	nop			;4323   ; cinco huecos: el ultimo de los que habia es siempre un `ret`
	nop			;4324
	nop			;4325
	nop			;4326
	nop			;4327
enciende:		; Prepara los ocho tonos en la VRAM y luego los pasa al reves
	call colores_lee		;4328   ; los colores de la VRAM, a la copia
	ld de,07000h		;432b   ; 0x7000 de la pagina 0: por debajo de la linea 212, donde no se ve
	ld b,008h		;432e   ; ocho juegos de colores, del entero al negro
enciende_juego:		; Guarda un juego y oscurece la copia
	push bc			;4330
	push de			;4331
	ld bc,00020h		;4332   ; 32 bytes: dos por color
	ld hl,0443bh		;4335
	call 0005ch		;4338   ; BIOS LDIRVM - Block transfers to VRAM from memory
	call oscurece		;433b   ; un punto menos
	pop de			;433e
	ld hl,00020h		;433f   ; el siguiente, 32 bytes mas alla
	add hl,de			;4342
	ex de,hl			;4343
	pop bc			;4344
	djnz enciende_juego		;4345
	ld a,008h		;4347   ; ocho pasos
	ld (0445fh),a		;4349
	di			;434c
	ld hl,0fd9fh		;434d   ; el gancho, como en el otro fundido
	ld de,fundido_cadena		;4350
	ld bc,00005h		;4353
	ldir		;4356
	ld a,0c3h		;4358
	ld (0fd9fh),a		;435a
	ld hl,enciende_cuadro		;435d   ; a enciende_cuadro
	ld (0fda0h),hl		;4360
	ei			;4363
enciende_espera:		; Espera a que el gancho llegue a cero
	ld a,(0445fh)		;4364
	or a			;4367
	jr nz,enciende_espera		;4368
	jp fundido_quita		;436a   ; quita el gancho y vuelve al BASIC
enciende_cuadro:		; En cada cuadro, desde H.TIMI
	push af			;436d
	push bc			;436e
	push de			;436f
	push hl			;4370
	push ix		;4371
	push iy		;4373
	ex af,af'			;4375
	push af			;4376
	ld ix,0445dh		;4377   ; el ritmo y su cuenta, 0x445D y 0x445E
	ld a,(ix+000h)		;437b
	inc (ix+001h)		;437e
	cp (ix+001h)		;4381
	jr nz,fundido_sigue		;4384   ; aun no toca
	ld (ix+001h),000h		;4386
	ld hl,0445fh		;438a   ; el juego que toca: 8, 7, 6...
	ld a,(hl)			;438d
	dec (hl)			;438e   ; al llegar a cero, enciende_espera acaba
	add a,a			;438f   ; por 32
	add a,a			;4390
	add a,a			;4391
	add a,a			;4392
	ld l,a			;4393
	ld h,000h		;4394
	add hl,hl			;4396
	ld de,06fe0h		;4397   ; 0x7000 menos un juego, porque la cuenta va de 8 a 1
	add hl,de			;439a
	ld de,0443bh		;439b   ; a la copia
	ld bc,00020h		;439e
	call 00059h		;43a1   ; BIOS LDIRMV - Block transfers to memory from VRAM
	call colores_manda		;43a4   ; al VDP, y a seguir la cadena
	jp fundido_sigue		;43a7
colores_lee:		; Los colores del BASIC, de la VRAM a la copia
	ld hl,07680h		;43aa   ; 0x7680 de la pagina 0: donde los lee `COLOR=RESTORE`
	ld de,0443bh		;43ad
	ld bc,00020h		;43b0   ; 32 bytes, dos por color
	jp 00059h		;43b3   ; BIOS LDIRMV - Block transfers to memory from VRAM
colores_manda:		; Los 16 colores de la copia, al VDP
	ld iy,0443bh		;43b6
	ld b,010h		;43ba   ; dieciseis
colores_uno:		; Un color
	push bc			;43bc
	ld a,010h		;43bd   ; su numero: 16 menos los que faltan
	sub b			;43bf
	ld d,a			;43c0
	ld a,(iy+000h)		;43c1   ; rojo y azul
	ld e,(iy+001h)		;43c4   ; verde
	call color_al_vdp		;43c7
	inc iy		;43ca   ; el siguiente
	inc iy		;43cc
	pop bc			;43ce
	djnz colores_uno		;43cf   ; al acabar los 16 cae en el envio y repite el ultimo; no hace nada malo
color_al_vdp:		; Un color: el numero, a R#16, y sus dos bytes al puerto 0x9A
	ld bc,(00007h)		;43d1   ; el puerto de escribir la VRAM, de la BIOS
	inc c			;43d5   ; el de los registros
	di			;43d6
	out (c),d		;43d7   ; el numero del color
	ex af,af'			;43d9
	ld a,090h		;43da   ; R#16 con el bit 7: escribir en un registro
	out (c),a		;43dc
	inc c			;43de   ; el puerto de los colores
	ex af,af'			;43df
	out (c),a		;43e0   ; rojo y azul
	out (c),e		;43e2   ; verde
	ei			;43e4
	ret			;43e5
oscurece:		; Un punto menos a los colores marcados
	push de			;43e6
	push ix		;43e7
	push bc			;43e9
	push af			;43ea
	ld de,(0445bh)		;43eb   ; un bit por color
	ld ix,0443bh		;43ef
	ld b,010h		;43f3   ; dieciseis
oscurece_uno:		; Mira su bit
	rr d		;43f5
	rr e		;43f7   ; el bit sale por el acarreo; el de menos peso es el color 0
	jr c,oscurece_rojo		;43f9
	inc ix		;43fb   ; sin marcar: solo avanza
	jr oscurece_sig		;43fd
oscurece_rojo:		; El rojo, en la mitad alta
	ld a,(ix+000h)		;43ff
	and 0f0h		;4402
	or a			;4404   ; ya en cero, ahi se queda
	jr z,oscurece_azul		;4405
	sub 010h		;4407
oscurece_azul:		; El azul, en la baja
	ld c,a			;4409
	ld a,(ix+000h)		;440a   ; el byte otra vez
	and 00fh		;440d
	or a			;440f
	jr z,oscurece_junta		;4410
	dec a			;4412
oscurece_junta:		; Los dos, juntos otra vez
	add a,c			;4413
	ld (ix+000h),a		;4414   ; las dos mitades, en un byte
	inc ix		;4417   ; el segundo byte: el verde
	ld a,(ix+000h)		;4419
	and 0f0h		;441c   ; la mitad alta no se usa, pero la cuenta es la misma
	or a			;441e
	jr z,oscurece_verde		;441f
	sub 010h		;4421
oscurece_verde:		; El verde
	ld c,a			;4423
	ld a,(ix+000h)		;4424   ; la mitad baja
	and 00fh		;4427
	or a			;4429
	jr z,oscurece_pon		;442a
	dec a			;442c
oscurece_pon:		; Lo apunta
	add a,c			;442d
	ld (ix+000h),a		;442e
oscurece_sig:		; El siguiente color
	inc ix		;4431
	djnz oscurece_uno		;4433   ; los dieciseis
	pop af			;4435   ; la cuenta de los colores
	pop bc			;4436
	pop ix		;4437   ; lo que traia quien llama
	pop de			;4439
	ret			;443a

; ----------------------------------------------------------------------
; DATOS colores_copia: La copia de los 16 colores con la que trabajan los
;   fundidos
;   0x443b..0x445b  (32 bytes)
DATA_colores_copia:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 443b  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 444b  ................

; ----------------------------------------------------------------------
; DATOS fundido_mascara: Que colores se funden, un bit cada uno
;   0x445b..0x445d  (2 bytes)
DATA_fundido_mascara:
	defb 000h,000h	; 445b

; ----------------------------------------------------------------------
; DATOS fundido_ritmo: Cada cuantos cuadros da un paso, y la cuenta
;   0x445d..0x445f  (2 bytes)
DATA_fundido_ritmo:
	defb 000h,000h	; 445d

; ----------------------------------------------------------------------
; DATOS fundido_pasos: Los pasos que quedan
;   0x445f..0x4460  (1 bytes)
DATA_fundido_pasos:
	defb 000h	; 445f

; ----------------------------------------------------------------------
; DATOS king_cuentas: Las muestras de la voz: donde empieza y acaba lo que se
;   repite, y cuantas hay en cada trozo
;   0x4460..0x446c  (12 bytes)
DATA_king_cuentas:
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 4460  ............

; ----------------------------------------------------------------------
; DATOS king_veces: Las repeticiones que quedan
;   0x446c..0x446e  (2 bytes)
DATA_king_veces:
	defb 000h,000h	; 446c

; ----------------------------------------------------------------------
; DATOS king_ritmo: La espera entre muestras. Los dos de detras no se usan
;   0x446e..0x4471  (3 bytes)
DATA_king_ritmo:
	defb 001h,000h,000h	; 446e

; ----------------------------------------------------------------------
; DATOS king_donde: Donde empieza y donde acaba la voz en la memoria
;   0x4471..0x4475  (4 bytes)
DATA_king_donde:
	defb 000h,000h,000h,000h	; 4471

; ----------------------------------------------------------------------
; DATOS king_cual: El primer numero de la orden
;   0x4475..0x4476  (1 bytes)
DATA_king_cual:
	defb 000h	; 4475

; ----------------------------------------------------------------------
; DATOS vdp_puertos: El puerto de leer la VRAM y el de escribirla, apuntados
;   antes de quitar la BIOS
;   0x4476..0x4478  (2 bytes)
DATA_vdp_puertos:
	defb 000h,000h	; 4476

; ----------------------------------------------------------------------
; DATOS vram_alta: Los bits altos de la direccion de la VRAM, para R#14
;   0x4478..0x4479  (1 bytes)
DATA_vram_alta:
	defb 000h	; 4478

; ----------------------------------------------------------------------
; DATOS king_volumenes: La pareja de volumenes, canales A y B, de cada uno de
;   los 16 valores
;   0x4479..0x4499  (32 bytes)
DATA_king_volumenes:
	defb 000h,000h,004h,004h,007h,004h,007h,006h,008h,007h,009h,008h,00ah,009h,00bh,00ah	; 4479  ................
	defb 00ch,00bh,00ch,00ch,00dh,00ch,00dh,00dh,00eh,00dh,00eh,00eh,00fh,00eh,00fh,00fh	; 4489  ................

; ======================================================================
; CODIGO 0x4499..0x461c  (387 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== LAS VOCES GRABADAS =====
; Un .PCM trae cuatro bits por muestra. Las toca el Z80 a pulso, con las interrupciones cerradas: cada muestra es una pareja de volumenes
; de los canales A y B del PSG, que sumados dan algo mas fino que los 16 escalones de uno solo. Mientras habla, no se mueve nada mas.
; ----------------------------------------------------------------------
orden_king:		; _KING(n,veces[,espera]) toca; _KING(n) mueve
	ld a,(hl)			;4499
	cp 028h		;449a
	jp nz,error_sintaxis		;449c   ; "Syntax error"
	inc hl			;449f
	call basic_byte		;44a0   ; el primer numero: que voz, o que movimiento
	ld (04475h),a		;44a3
	ld a,(hl)			;44a6
	inc hl			;44a7
	cp 02ch		;44a8
	jp nz,king_mueve		;44aa   ; sin coma es la otra orden
	call basic_byte		;44ad
	ld (0446ch),a		;44b0   ; cuantas veces mas repite el trozo del medio
	ld a,001h		;44b3   ; la espera entre muestras, 1 si no se dice
	ld (0446eh),a		;44b5
	ld a,(hl)			;44b8
	inc hl			;44b9
	cp 029h		;44ba
	call nz,king_espera_lee		;44bc   ; si no cierra ya, hay un tercer numero
	push hl			;44bf
	call pagina0_memoria		;44c0   ; memoria en la pagina 0, donde esta la BIOS: ahi se deja la voz
	call king_toca		;44c3   ; y la toca
king_fin:		; Vuelve la BIOS y sigue el BASIC
	call pagina0_bios		;44c6
	ei			;44c9
	pop hl			;44ca
	and a			;44cb
	ret			;44cc
king_espera_lee:		; La espera, si la dan: cuanta mas, mas lenta y mas grave la voz
	call basic_byte		;44cd
	ld (0446eh),a		;44d0
	inc hl			;44d3
	ret			;44d4
king_espera:		; Un ratito entre muestra y muestra
	ld a,(0446eh)		;44d5
king_espera_bucle:		; A golpes de catorce ciclos
	dec a			;44d8
	jp nz,king_espera_bucle		;44d9
	ret			;44dc
pagina0_memoria:		; Pone memoria en la pagina 0, donde esta la BIOS
	ld a,(00006h)		;44dd   ; los puertos del VDP, que estan apuntados en la BIOS y ahora dejaran de verse
	ld (04476h),a		;44e0
	ld a,(00007h)		;44e3
	ld (04477h),a		;44e6
	ld a,(0f341h)		;44e9   ; RAMAD0: la ranura de la memoria de la pagina 0, que apunta el disco
	jr pagina0_pon		;44ec
pagina0_bios:		; Pone la BIOS en la pagina 0
	ld a,(0fcc1h)		;44ee   ; EXPTBL: la ranura de la BIOS
pagina0_pon:		; Pone la ranura A en la pagina 0, sin pasar por la BIOS
	di			;44f1
	bit 7,a		;44f2   ; bit 7: ampliada, hay que elegir subranura
	jr z,pagina0_primaria		;44f4
	push af			;44f6
	and 00ch		;44f7   ; la subranura
	srl a		;44f9
	srl a		;44fb
	ld b,a			;44fd
	ld a,(0ffffh)		;44fe   ; el registro de subranuras se lee al reves
	cpl			;4501
	and 0fch		;4502   ; solo cambia la pagina 0
	or b			;4504
	ld (0ffffh),a		;4505   ; se escribe el de la ranura que este en la pagina 3; vale si la memoria es la misma
	pop af			;4508
pagina0_primaria:		; La ranura
	and 003h		;4509
	ld b,a			;450b
	in a,(0a8h)		;450c   ; el registro de ranuras
	and 0fch		;450e
	or b			;4510
	out (0a8h),a		;4511
	ret			;4513
king_toca:		; Toca la voz, con el trozo del medio repetido
	call king_psg		;4514   ; el PSG, limpio
	ld a,(04475h)		;4517   ; el numero de la voz
	add a,a			;451a
	ld l,a			;451b   ; en 0x0100 hay dos bytes por voz: donde empieza
	ld h,001h		;451c
	ld e,(hl)			;451e
	inc hl			;451f
	ld d,(hl)			;4520   ; estan contados desde el principio del fichero, que se carga en 0x0100
	inc d			;4521
	inc hl			;4522   ; y el siguiente es donde acaba
	ld c,(hl)			;4523
	inc hl			;4524
	ld b,(hl)			;4525
	inc b			;4526
	ld (04471h),de		;4527   ; donde empieza
	ld (04473h),bc		;452b   ; donde acaba: se apunta y no se usa
	ld hl,(04471h)		;452f
	ld e,(hl)			;4532   ; seis bytes: donde empieza lo que se repite, donde acaba y cuantas muestras hay
	inc hl			;4533
	ld d,(hl)			;4534
	inc hl			;4535
	ld c,(hl)			;4536
	inc hl			;4537
	ld b,(hl)			;4538
	ld (04460h),de		;4539   ; en que muestra empieza lo que se repite
	ld (04462h),bc		;453d   ; y en cual acaba
	inc hl			;4541
	ld c,(hl)			;4542
	inc hl			;4543
	ld b,(hl)			;4544
	ld (04468h),bc		;4545   ; el total
	ld a,(0446ch)		;4549
	ld (0446dh),a		;454c   ; las repeticiones que quedan
	or a			;454f   ; si no piden repetir, de un tiron
	jr z,king_seguida		;4550
	ld hl,(04460h)		;4552
	ld de,(04462h)		;4555
	or a			;4559
	sbc hl,de		;455a
	jr z,king_seguida		;455c   ; ni si el trozo mide cero
	ld hl,(04468h)		;455e
	ld de,(04460h)		;4561
	or a			;4565
	sbc hl,de		;4566
	ld (04464h),hl		;4568   ; cuantas quedan desde el trozo hasta el final
	ld hl,(04462h)		;456b
	or a			;456e
	sbc hl,de		;456f
	ld (04466h),hl		;4571   ; cuantas mide el trozo
	ld hl,(04460h)		;4574
	srl h		;4577   ; dos muestras por byte
	rr l		;4579
	ld bc,(04471h)		;457b
	add hl,bc			;457f
	ld (0446ah),hl		;4580   ; el byte donde empieza el trozo, contado desde la cabecera
	ld hl,(04471h)		;4583
	ld bc,(04462h)		;4586   ; la primera vuelta, desde el principio hasta donde acaba el trozo
	jr king_muestra		;458a
king_seguida:		; Sin repetir nada
	xor a			;458c
	ld (0446ch),a		;458d
	ld hl,(04471h)		;4590   ; las muestras, desde la propia cabecera: las doce primeras son sus seis bytes
	ld bc,(04468h)		;4593
king_muestra:		; Cuatro bits
	bit 0,c		;4597   ; los pares, en la mitad alta: BC baja, asi que decide si es la primera o la segunda
	ld a,(hl)			;4599
	jr nz,king_volumen		;459a
	rrca			;459c
	rrca			;459d
	rrca			;459e
	rrca			;459f
king_volumen:		; Del valor a la pareja de volumenes
	and 00fh		;45a0
	push hl			;45a2
	add a,a			;45a3
	ld e,a			;45a4
	ld d,000h		;45a5
	ld hl,04479h		;45a7   ; 16 parejas
	add hl,de			;45aa
	ld a,008h		;45ab   ; el registro 8 del PSG: volumen del canal A
	out (0a0h),a		;45ad
	ld a,(hl)			;45af
	out (0a1h),a		;45b0
	inc hl			;45b2
	ld a,009h		;45b3   ; el 9: el del B
	out (0a0h),a		;45b5
	ld a,(hl)			;45b7
	out (0a1h),a		;45b8
	pop hl			;45ba
	call king_espera		;45bb   ; el ratito
	dec bc			;45be
	bit 0,c		;45bf   ; cada dos, un byte
	jr nz,king_quedan		;45c1
	inc hl			;45c3
king_quedan:		; Mientras queden
	ld a,c			;45c4
	or b			;45c5
	jp nz,king_muestra		;45c6
	ld a,(0446ch)		;45c9   ; queda trozo que repetir?
	or a			;45cc
	jr z,king_acaba		;45cd
	ld a,(0446dh)		;45cf
	dec a			;45d2
	ld (0446dh),a		;45d3   ; una vuelta menos
	jr z,king_ultima		;45d6
	ld bc,(04466h)		;45d8   ; otra vez el trozo
	ld hl,(0446ah)		;45dc
	jp king_muestra		;45df
king_ultima:		; Y del trozo hasta el final
	ld (0446ch),a		;45e2   ; para acabar a la siguiente
	ld bc,(04464h)		;45e5
	ld hl,(0446ah)		;45e9
	jp king_muestra		;45ec
king_acaba:		; Ya esta dicha
	ret			;45ef
king_psg:		; Todos los registros del PSG a cero y los canales cerrados
	di			;45f0
	ld b,00bh		;45f1   ; once registros
king_psg_uno:		; Del 0 al 10
	ld a,00bh		;45f3
	sub b			;45f5
	out (0a0h),a		;45f6
	xor a			;45f8
	out (0a1h),a		;45f9
	djnz king_psg_uno		;45fb
	ld a,007h		;45fd   ; el mezclador
	out (0a0h),a		;45ff
	ld a,0b8h		;4601   ; los tres tonos abiertos y el ruido cerrado; con el periodo a cero, lo que se oye es el volumen
	out (0a1h),a		;4603
	ret			;4605
basic_byte:		; Un numero de 0 a 255 del BASIC, en A
	ld ix,0521ch		;4606   ; GETBYT
	ld iy,(0fcc0h)		;460a
	jp 0001ch		;460e   ; BIOS CALSLT - Executes inter-slot call
basic_palabra:		; Un numero de 16 bits del BASIC, en DE
	ld ix,0542fh		;4611   ; FRMQNT
	ld iy,(0fcc0h)		;4615
	jp 0001ch		;4619   ; BIOS CALSLT - Executes inter-slot call

; ----------------------------------------------------------------------
; DATOS biron_desde_hasta: De donde (pagina y direccion) y a donde
;   0x461c..0x4622  (6 bytes)
DATA_biron_desde_hasta:
	defb 000h,000h,000h,000h,000h,000h	; 461c

; ======================================================================
; CODIGO 0x4622..0x4ac2  (1184 bytes)
; ======================================================================


orden_biron:		; _BIRON(pagina,donde,pagina,a donde): descomprime un dibujo de la VRAM en otro sitio de la VRAM
	ld a,(hl)			;4622
	cp 028h		;4623   ; hace falta el parentesis
	jp nz,error_sintaxis		;4625   ; error_sintaxis: "Syntax error" del BASIC
	inc hl			;4628
	call basic_byte		;4629   ; en que pagina esta el dibujo comprimido
	ld (0461ch),a		;462c   ; 0x461C pagina del dibujo comprimido
	ld a,(hl)			;462f
	inc hl			;4630
	cp 02ch		;4631
	jp nz,error_sintaxis		;4633   ; error_sintaxis: "Syntax error" del BASIC
	call basic_palabra		;4636   ; y desde donde
	ld (0461dh),de		;4639   ; 0x461D y su direccion
	ld a,(hl)			;463d
	inc hl			;463e
	cp 02ch		;463f
	jp nz,error_sintaxis		;4641   ; error_sintaxis: "Syntax error" del BASIC
	call basic_byte		;4644   ; a que pagina va
	ld (0461fh),a		;4647   ; 0x461F pagina de destino
	ld a,(hl)			;464a
	inc hl			;464b
	cp 02ch		;464c
	jp nz,error_sintaxis		;464e   ; error_sintaxis: "Syntax error" del BASIC
	call basic_palabra		;4651   ; y a que punto de ella
	inc hl			;4654
	push hl			;4655
	ld (04620h),de		;4656   ; 0x4620 y su direccion
	ld ix,0461ch		;465a   ; 0x461C pagina del dibujo comprimido
	call biron_sitio		;465e   ; biron_sitio: Pagina y direccion, como las quiere el VDP: los tres bits altos van aparte
	ld ix,0461fh		;4661   ; 0x461F pagina de destino
	call biron_sitio		;4665   ; biron_sitio: Pagina y direccion, como las quiere el VDP: los tres bits altos van aparte
	call pagina0_memoria		;4668   ; pagina0_memoria: Pone memoria en la pagina 0, donde esta la BIOS
	ld hl,01000h		;466b   ; el bufer: 0x1000 de la memoria, 8 KB
	call biron_todo		;466e   ; biron_todo: Trae los primeros 8 KB comprimidos y empieza
	jp king_fin		;4671   ; vuelve la BIOS y sigue el BASIC
biron_sitio:		; Pagina y direccion, como las quiere el VDP: los tres bits altos van aparte
	ld a,(ix+000h)		;4674   ; +0x00 que suena
	ld l,(ix+001h)		;4677   ; +0x01 volumen
	ld h,(ix+002h)		;467a   ; +0x02 envolvente
	or a			;467d
	ret z			;467e
	cp 001h		;467f
	jr z,biron_pagina1		;4681   ; biron_pagina1: La pagina 1 empieza en 0x8000
	ld (ix+000h),004h		;4683   ; las paginas 2 y 3 empiezan en 0x10000
	cp 002h		;4687
	ret z			;4689
	jr biron_suma		;468a   ; biron_suma: La mitad de arriba
biron_pagina1:		; La pagina 1 empieza en 0x8000
	ld (ix+000h),000h		;468c   ; +0x00 que suena
biron_suma:		; La mitad de arriba
	ld de,08000h		;4690
	add hl,de			;4693
	ld (ix+001h),l		;4694   ; +0x01 volumen
	ld (ix+002h),h		;4697   ; +0x02 envolvente
	ret			;469a
biron_todo:		; Trae los primeros 8 KB comprimidos y empieza
	push hl			;469b
	push de			;469c
	ld hl,(0461dh)		;469d   ; 0x461D y su direccion
	ld a,(0461ch)		;46a0   ; 0x461C pagina del dibujo comprimido
	ld (04478h),a		;46a3   ; 0x4478 los bits altos de la direccion
	ld de,01000h		;46a6
	ld bc,02100h		;46a9   ; 8 KB y 256 bytes de propina: asi una pareja no se parte
	call de_la_vram		;46ac   ; vram_a_memoria: Lee BC bytes de la VRAM
	pop de			;46af
	pop hl			;46b0
	ex de,hl			;46b1
	ld a,(0461fh)		;46b2   ; 0x461F pagina de destino
	ld (04478h),a		;46b5   ; 0x4478 los bits altos de la direccion
	ld hl,(04620h)		;46b8   ; 0x4620 y su direccion
	call vram_escribe		;46bb   ; a escribir en el destino
	ex de,hl			;46be
	ld a,(04477h)		;46bf   ; 0x4477 el puerto de escribir la VRAM
	ld c,a			;46c2
biron_orden:		; Un byte que dice cuantos
	ld b,(hl)			;46c3
	inc hl			;46c4
	ld a,h			;46c5
	cp 030h		;46c6   ; se ha pasado de los 8 KB: a por mas
	call z,biron_mas		;46c8   ; biron_mas: Los 8 KB siguientes
	ld a,b			;46cb
	or a			;46cc
	jp m,biron_repite		;46cd   ; con el bit 7, repetido
	ret z			;46d0   ; un cero: se acabo
	ld b,a			;46d1
biron_tal_cual:		; Esos bytes, tal cual
	outi		;46d2
	inc de			;46d4
	jr nz,biron_tal_cual		;46d5   ; biron_tal_cual: Esos bytes, tal cual
	jp biron_orden		;46d7   ; biron_orden: Un byte que dice cuantos
biron_repite:		; El byte siguiente, tantas veces
	and 07fh		;46da   ; sin el bit 7
	ld b,a			;46dc
	ld a,(hl)			;46dd
	inc hl			;46de
biron_repite_byte:		; Uno
	out (c),a		;46df
	inc de			;46e1
	djnz biron_repite_byte		;46e2   ; biron_repite_byte: Uno
	jp biron_orden		;46e4   ; biron_orden: Un byte que dice cuantos
biron_mas:		; Los 8 KB siguientes
	push hl			;46e7
	push bc			;46e8
	push de			;46e9
	ld a,(0461ch)		;46ea   ; 0x461C pagina del dibujo comprimido
	ld (04478h),a		;46ed   ; 0x4478 los bits altos de la direccion
	ld hl,(0461dh)		;46f0   ; 0x461D y su direccion
	ld bc,02000h		;46f3   ; 8 KB mas alla
	add hl,bc			;46f6
	ld (0461dh),hl		;46f7   ; 0x461D y su direccion
	ld bc,02100h		;46fa
	ld de,01000h		;46fd
	call de_la_vram		;4700   ; vram_a_memoria: Lee BC bytes de la VRAM
	pop hl			;4703
	ld a,(0461fh)		;4704   ; 0x461F pagina de destino
	ld (04478h),a		;4707   ; 0x4478 los bits altos de la direccion
	call vram_escribe		;470a   ; vram_escribe: Prepara el VDP para escribir en HL
	pop bc			;470d
	pop de			;470e
	ex de,hl			;470f
	ld h,010h		;4710   ; y el puntero, 8 KB mas atras
	ret			;4712
king_mueve:		; _KING(n): 0, guarda la voz en la VRAM; 1, la trae; 2, la carga de la pagina 3 a la memoria
	cp 029h		;4713   ; tiene que cerrar el parentesis
	jp nz,error_sintaxis		;4715
	push hl			;4718
	call pagina0_memoria		;4719   ; la memoria de la pagina 0
	ld a,(04475h)		;471c
	or a			;471f   ; con 0
	jr nz,king_trae		;4720
	ld a,004h		;4722   ; los bits altos: la segunda mitad de la VRAM
	ld (04478h),a		;4724
	ld hl,08000h		;4727   ; la pagina 3, donde la acaba de dejar `BLOAD ...,S`
	ld de,00100h		;472a   ; a 0x0100 de la memoria
	ld bc,03f00h		;472d   ; 16.128 bytes: lo que quepa hasta la linea 126
	call de_la_vram		;4730
	ld hl,01700h		;4733   ; y ahora la reparte por debajo de la linea 212 de tres paginas: el segundo trozo
	ld de,06a00h		;4736   ; a la pagina 2
	ld bc,01600h		;4739
	call a_la_vram		;473c
	ld hl,02d00h		;473f   ; el tercero
	ld de,0ea00h		;4742   ; a la pagina 3
	ld bc,01300h		;4745
	call a_la_vram		;4748
	xor a			;474b   ; la primera mitad de la VRAM
	ld (04478h),a		;474c
	ld hl,00100h		;474f   ; el primero
	ld de,0ea00h		;4752   ; a la pagina 1
	ld bc,01600h		;4755
	call a_la_vram		;4758
	jp king_fin		;475b
king_trae:		; _KING(1): la junta otra vez en la memoria
	cp 001h		;475e
	jr nz,king_carga		;4760   ; con 2 en adelante, cargar
	xor a			;4762
	ld (04478h),a		;4763
	ld hl,0ea00h		;4766   ; los tres trozos, en el mismo orden en que van
	ld de,00100h		;4769
	ld bc,01600h		;476c
	call de_la_vram		;476f
	ld a,004h		;4772
	ld (04478h),a		;4774
	ld hl,06a00h		;4777
	ld de,01700h		;477a
	ld bc,01600h		;477d
	call de_la_vram		;4780
	ld hl,0ea00h		;4783
	ld de,02d00h		;4786
	ld bc,01300h		;4789
	call de_la_vram		;478c
	jp king_fin		;478f
king_carga:		; _KING(2): de la pagina 3 a la memoria, y nada mas
	ld a,004h		;4792
	ld (04478h),a		;4794
	ld hl,08000h		;4797   ; de la pagina 3
	ld de,00100h		;479a   ; a 0x0100, que es donde la busca king_toca
	ld bc,03f00h		;479d   ; 16.128 bytes
	call de_la_vram		;47a0
	jp king_fin		;47a3   ; vuelve la BIOS y sigue el BASIC

; ----------------------------------------------------------------------
; ===== LOS KANJI DE CADA ESCENA =====
; ----------------------------------------------------------------------
orden_koron:		; _KORON: los kanji de la pagina 3, a la pagina 0, con un punto por bit convertido en cuatro
	push hl			;47a6   ; por donde va el BASIC
	call pagina0_memoria		;47a7
	ld a,004h		;47aa   ; la segunda mitad de la VRAM: la pagina 3
	ld (04478h),a		;47ac
	ld hl,08000h		;47af
	ld de,00ffeh		;47b2   ; el largo cae en 0x0FFE y los dibujos en 0x1000
	ld bc,02002h		;47b5   ; dos bytes de largo y hasta 8 KB
	call de_la_vram		;47b8
	xor a			;47bb   ; y ahora, a la pagina 0
	ld (04478h),a		;47bc
	ld hl,01000h		;47bf   ; desde arriba del todo: tapa las dos primeras filas del juego de letras
	ld de,00000h		;47c2
	ld bc,(00ffeh)		;47c5   ; el largo que dice el fichero
	push bc			;47c9
	ex de,hl			;47ca
	call vram_escribe		;47cb
	ex de,hl			;47ce
	pop de			;47cf
	srl d		;47d0   ; entre cuatro: el largo viene contado en bytes de pantalla, y cada byte de letra da cuatro
	rr e		;47d2
	srl d		;47d4
	rr e		;47d6
	ld bc,(04476h)		;47d8   ; el puerto de escribir, que se guardo antes de quitar la BIOS
koron_byte:		; Un byte de letra: ocho puntos, cuatro bytes de pantalla
	ld b,004h		;47dc
koron_pareja:		; Dos puntos
	xor a			;47de
	rlc (hl)		;47df
	jr nc,koron_derecha		;47e1   ; a la izquierda
	ld a,0f0h		;47e3   ; encendido: color 15
koron_derecha:		; El de la derecha
	rlc (hl)		;47e5
	jr nc,koron_pon		;47e7
	or 00fh		;47e9
koron_pon:		; Los dos, a la VRAM
	out (c),a		;47eb
	djnz koron_pareja		;47ed
	inc hl			;47ef   ; el siguiente
	dec de			;47f0
	ld a,d			;47f1
	or e			;47f2
	jr nz,koron_byte		;47f3
	jp king_fin		;47f5
vram_escribe:		; Prepara el VDP para escribir en HL
	di			;47f8
	ld a,(04477h)		;47f9   ; 0x4477 el puerto de escribir la VRAM
	ld c,a			;47fc
	inc c			;47fd
	ld a,h			;47fe
	rlca			;47ff
	rlca			;4800
	and 003h		;4801
	ld b,a			;4803
	ld a,(04478h)		;4804   ; 0x4478 los bits altos de la direccion
	or b			;4807
	out (c),a		;4808
	ld a,08eh		;480a   ; R#14: los bits altos de la direccion
	out (c),a		;480c
	out (c),l		;480e
	ld a,h			;4810
	and 03fh		;4811
	or 040h		;4813   ; el bit 6 dice que es para escribir
	out (c),a		;4815
	dec c			;4817
	ret			;4818
vram_para_leer:		; Prepara el VDP para leer desde HL
	di			;4819
	ld a,(04477h)		;481a   ; 0x4477 el puerto de escribir la VRAM
	ld c,a			;481d
	inc c			;481e
	ld a,h			;481f
	rlca			;4820
	rlca			;4821
	and 003h		;4822
	push hl			;4824
	ld hl,04478h		;4825   ; 0x4478 los bits altos de la direccion
	or (hl)			;4828
	pop hl			;4829
	out (c),a		;482a
	ld a,08eh		;482c   ; R#14: los bits altos de la direccion
	out (c),a		;482e
	out (c),l		;4830
	ld a,h			;4832
	and 03fh		;4833
	out (c),a		;4835
	dec c			;4837
	ret			;4838
a_la_vram:		; BC bytes de HL a la VRAM, en DE
	push bc			;4839
	ex de,hl			;483a
	call vram_escribe		;483b
	ex de,hl			;483e
	pop de			;483f
	ld b,e			;4840   ; el resto de 256
	inc b			;4841
	dec b			;4842
	jr z,a_la_vram_tanda		;4843
	inc d			;4845   ; si lo hay, una vuelta mas
a_la_vram_tanda:		; De 256 en 256
	otir		;4846
	dec d			;4848
	jp nz,a_la_vram_tanda		;4849
	ret			;484c
de_la_vram:		; BC bytes de la VRAM, desde HL, a DE
	push bc			;484d
	call vram_para_leer		;484e
	ex de,hl			;4851
	pop de			;4852
	ld b,e			;4853
	inc b			;4854
	dec b			;4855
	jr z,de_la_vram_junta		;4856
	dec b			;4858   ; este `dec b` sobra: come una de las vueltas del resto
de_la_vram_junta:		; Sin resto, o con el
	jr z,de_la_vram_tanda		;4859
	inc d			;485b
de_la_vram_tanda:		; De 256 en 256
	inir		;485c
	dec d			;485e
	jp nz,de_la_vram_tanda		;485f
	ret			;4862
cuadro:		; Las trece voces y, al final, lo que haya cambiado a los chips
	ld hl,07d02h		;4863   ; avisos del motor
	bit 2,(hl)		;4866
	ret nz			;4868
	call calla_chips		;4869   ; a los chips lo del cuadro anterior
	set 2,(hl)		;486c   ; ya dentro
	bit 0,(hl)		;486e   ; bit 0: todas las voces como repetidas, siguen por donde iban
	jp z,cuadro_voces		;4870   ; cuadro_voces: En pausa, o si suena la voz 12, solo ella
	res 0,(hl)		;4873   ; ya no: piden pausa
	push hl			;4875
	sub a			;4876
	call pon_sonido		;4877   ; pon_sonido: Reparte las voces del sonido A
	ld hl,07d6ch		;487a   ; 0x7D6C mas avisos de la primera voz
	ld de,00028h		;487d   ; 0x28 bytes por ficha
	ld b,00ah		;4880
cuadro_4882:
	set 1,(hl)		;4882
	add hl,de			;4884   ; a la ficha siguiente
	djnz cuadro_4882		;4885
	pop hl			;4887
	jr cuadro_voces		;4888   ; cuadro_voces: En pausa, o si suena la voz 12, solo ella
cuadro_sola:		; Solo la voz 12
	ld b,001h		;488a
	ld ix,07ec8h		;488c   ; 0x7EC8 la voz 12, la que calla a las demas
	jr voz		;4890   ; voz: Una voz, si esta en marcha
cuadro_voces:		; En pausa, o si suena la voz 12, solo ella
	bit 1,(hl)		;4892
	jr nz,cuadro_sola		;4894   ; cuadro_sola: Solo la voz 12
	ld a,(07ec8h)		;4896   ; 0x7EC8 la voz 12, la que calla a las demas
	and a			;4899
	jr nz,cuadro_sola		;489a   ; cuadro_sola: Solo la voz 12
	ld b,009h		;489c
	ld ix,07d60h		;489e   ; 0x7D60 la primera voz
voz:		; Una voz, si esta en marcha
	ld a,(ix+000h)		;48a2   ; +0x00 que suena
	and a			;48a5
	jp z,voz_siguiente		;48a6   ; voz_siguiente: La ficha siguiente, 0x28 bytes mas alla
	ld d,a			;48a9
	ld e,(ix+00bh)		;48aa   ; +0x0B avisos de la voz
	ld c,(ix+00ch)		;48ad   ; +0x0C mas avisos
	exx			;48b0   ; el otro juego de registros: D que suena, E y C marcas
	ld a,(ix+005h)		;48b1   ; +0x05 lo deprisa que va
	and a			;48b4   ; velocidad 0: una cuenta por cuadro
	jr z,voz_avanza		;48b5   ; voz_avanza: Un tiempo mas de la nota
	add a,(ix+00fh)		;48b7   ; +0x0F cuenta del tiempo
	ld (ix+00fh),a		;48ba   ; la cuenta se pasa de 255: avanza la nota
	jr nc,voz_volumen		;48bd   ; voz_volumen: Con envolvente o el volumen tal cual
voz_avanza:		; Un tiempo mas de la nota
	ld b,(ix+00dh)		;48bf   ; +0x0D cuadros que lleva la nota
	exx			;48c2   ; al otro juego de registros: los avisos
	bit 2,e		;48c3   ; ya cortada
	exx			;48c5
	jr z,voz_tiempo		;48c6   ; voz_tiempo: Al acabar la nota, la orden siguiente
	ld a,(ix+015h)		;48c8   ; el corte: positivo, tiempos antes del final
	and a			;48cb
	jr z,voz_tiempo		;48cc   ; voz_tiempo: Al acabar la nota, la orden siguiente
	jp m,voz_corte		;48ce   ; voz_corte: Negativo: tiempos desde el principio
	add a,b			;48d1
	jr c,voz_suelta		;48d2   ; voz_suelta: Suelta la nota
	cp (ix+00eh)		;48d4   ; +0x0E cuadros de la nota
	jr c,voz_tiempo		;48d7   ; voz_tiempo: Al acabar la nota, la orden siguiente
	jp voz_suelta		;48d9   ; voz_suelta: Suelta la nota
voz_corte:		; Negativo: tiempos desde el principio
	and 07fh		;48dc
	cp b			;48de
	jr z,voz_suelta		;48df   ; voz_suelta: Suelta la nota
	jr nc,voz_tiempo		;48e1   ; voz_tiempo: Al acabar la nota, la orden siguiente
voz_suelta:		; Suelta la nota
	exx			;48e3   ; cambia de registros
	res 2,e		;48e4   ; ya no: nota soltada
	ld (ix+00bh),e		;48e6   ; +0x0B avisos de la voz
	exx			;48e9   ; cambia de registros
voz_tiempo:		; Al acabar la nota, la orden siguiente
	inc b			;48ea
	ld (ix+00dh),b		;48eb   ; +0x0D cuadros que lleva la nota
	ld a,b			;48ee
	cp (ix+00eh)		;48ef   ; +0x0E cuadros de la nota
	call z,lee		;48f2   ; lee: La orden siguiente
voz_volumen:		; Con envolvente o el volumen tal cual
	ld a,(ix+002h)		;48f5   ; +0x02 envolvente
	add a,a			;48f8   ; x2
	jr z,voz_volumen_4902		;48f9
	bit 4,(ix+001h)		;48fb   ; +0x01 volumen
	jp z,voz_envolvente		;48ff   ; voz_envolvente: Con envolvente
voz_volumen_4902:
	ld a,(ix+001h)		;4902   ; +0x01 volumen
	ld (07d5fh),a		;4905   ; 0x7D5F volumen de esta voz
	jp voz_envolvente_490E		;4908
voz_envolvente:		; Con envolvente
	call envolvente		;490b   ; envolvente: El volumen de este cuadro
voz_envolvente_490E:
	exx			;490e   ; al otro juego de registros: los avisos
	bit 0,c		;490f
	exx			;4911
	call nz,portamento		;4912   ; portamento: Acerca el periodo que suena (+0x16) al de la nota (+0x1C)
voz_vibrato:		; Vibrato, ruido y deslizado
	ld a,(ix+003h)		;4915   ; +0x03 temblor
	and 03fh		;4918   ; el numero de temblor, sin los dos bits altos
	add a,a			;491a   ; x2
	call nz,vibrato		;491b   ; vibrato: Lo que se suma al periodo este cuadro
	exx			;491e   ; al otro juego de registros: los avisos
	bit 1,d		;491f   ; ¿suena ruido?
	exx			;4921
	call nz,ruido_cambia		;4922   ; ruido_cambia: El ruido cambia por cuadro
	exx			;4925   ; al otro juego de registros: los avisos
	bit 7,e		;4926   ; ¿desliza?
	exx			;4928
	call nz,desliza		;4929   ; desliza: Pasa de una nota a otra: de semitono en semitono, o por fracciones
	call voz_chip		;492c   ; voz_chip: El tono y el volumen de la voz, al canal que le toca
	exx			;492f   ; cambia de registros
	bit 5,e		;4930   ; ¿va bajando el volumen?
	jp z,voz_guarda		;4932   ; ¿va bajando el volumen?
	ld a,(ix+018h)		;4935   ; +0x18 lo deprisa que cambia el volumen
	add a,(ix+019h)		;4938   ; +0x19 cuenta del volumen
	ld (ix+019h),a		;493b   ; cuando se pasa de 255, un punto menos
	jr nc,voz_guarda		;493e   ; voz_guarda: Guarda sus marcas
	ld a,(ix+001h)		;4940   ; +0x01 volumen
	cp (ix+01ah)		;4943   ; +0x1A hasta que volumen
	jp nz,voz_baja		;4946   ; voz_baja: Un punto menos
	set 1,e		;4949   ; ha llegado al volumen
	jp voz_guarda		;494b   ; voz_guarda: Guarda sus marcas
voz_baja:		; Un punto menos
	res 1,e		;494e   ; ya no: ha llegado al volumen
	ld a,(ix+001h)		;4950   ; +0x01 volumen
	dec a			;4953
	bit 4,e		;4954
	jr nz,voz_baja_495A		;4956
	add a,002h		;4958
voz_baja_495A:
	ld (ix+001h),a		;495a   ; +0x01 volumen
voz_guarda:		; Guarda sus marcas
	ld (ix+00bh),e		;495d   ; +0x0B avisos de la voz
voz_siguiente:		; La ficha siguiente, 0x28 bytes mas alla
	ld a,(07d02h)		;4960   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	and 03fh		;4963   ; ya no hay notas nuevas
	ld (07d02h),a		;4965   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ld de,00028h		;4968   ; 0x28 bytes por ficha
	add ix,de		;496b
	dec b			;496d
	jp nz,voz		;496e   ; voz: Una voz, si esta en marcha
	ld hl,07d02h		;4971   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 5,a		;4974   ; ¿hay un fundido de todas las voces?
	jr z,voz_siguiente_499F		;4976
	ld de,(07d14h)		;4978   ; 7D14 cuenta y 7D15 volumen al que va; 7D13, la rapidez
	ld a,(07d13h)		;497c   ; 0x7D13 cada cuantos cuadros baja el volumen general
	add a,e			;497f
	ld (07d14h),a		;4980   ; 0x7D14 cuenta del volumen general
	jr nc,voz_siguiente_499F		;4983
	ld a,(07d16h)		;4985   ; 0x7D16 volumen general
	cp d			;4988
	jr z,voz_siguiente_499F		;4989
	bit 4,(hl)		;498b   ; bit 4: hacia arriba
	jr nz,voz_siguiente_499B		;498d
	inc a			;498f
	ld (07d16h),a		;4990   ; 0x7D16 volumen general
	cp d			;4993
	jr nz,voz_siguiente_499F		;4994
	call funde_quita		;4996   ; ha llegado: deja de fundir
	jr voz_siguiente_499F		;4999
voz_siguiente_499B:
	dec a			;499b   ; hacia abajo
	ld (07d16h),a		;499c   ; 0x7D16 volumen general
voz_siguiente_499F:
	ld hl,07d02h		;499f   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	res 2,(hl)		;49a2   ; ya se puede volver a entrar

; ----------------------------------------------------------------------
; ===== A LOS CHIPS =====
; ----------------------------------------------------------------------
a_los_chips:		; Manda solo lo que ha cambiado
	ld a,(07d5dh)		;49a4   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;49a7   ; sin FM, solo el PSG
	jp p,psg		;49a8   ; psg: Los once primeros registros del PSG, siempre

; ----------------------------------------------------------------------
; ===== MSX-MUSIC (puertos 0x7C y 0x7D) =====
; ----------------------------------------------------------------------
music:		; El instrumento propio, si ha cambiado
	ld hl,07d5bh		;49ab   ; 0x7D5B instrumento propio
	bit 7,(hl)		;49ae
	jr z,music_canales		;49b0   ; music_canales: Seis canales o nueve
	ld bc,057c2h		;49b2
	res 7,(hl)		;49b5
	ld a,(hl)			;49b7
	ld l,a			;49b8
	ld h,000h		;49b9
	add hl,hl			;49bb   ; x2
	add hl,hl			;49bc   ; x4
	add hl,hl			;49bd   ; x8
	add hl,bc			;49be
	ld bc,00800h		;49bf   ; registros 0 a 7
music_byte:		; Un byte
	ld a,c			;49c2
	out (07ch),a		;49c3   ; registro del MSX-MUSIC
	ld a,(hl)			;49c5   ; el valor
	out (07dh),a		;49c6   ; su valor
	inc c			;49c8
	inc hl			;49c9   ; el siguiente
	push hl			;49ca
	pop hl			;49cb
	bit 0,a		;49cc   ; tiempo
	bit 0,a		;49ce   ; tiempo
	djnz music_byte		;49d0   ; music_byte: Un byte
music_canales:		; Seis canales o nueve
	ld hl,07d17h		;49d2   ; 0x7D17 tonos de FM, byte bajo
	ld de,07d20h		;49d5   ; 0x7D20 tonos de FM, byte alto
	ld bc,07d29h		;49d8   ; 0x7D29 volumen e instrumento de FM
	exx			;49db   ; cambia de registros
	ld de,07d46h		;49dc
	ld hl,07d4fh		;49df
	ld c,000h		;49e2
	ld b,006h		;49e4
	bit 6,a		;49e6
	jr z,music_canal		;49e8   ; music_canal: Un canal: registro 0x30, instrumento y volumen
	ld b,009h		;49ea
music_canal:		; Un canal: registro 0x30, instrumento y volumen
	ld a,c			;49ec
	or 030h		;49ed
	exx			;49ef   ; cambia de registros
	out (07ch),a		;49f0   ; registro del MSX-MUSIC
	ld a,(de)			;49f2
	and a			;49f3
	jr nz,music_nota		;49f4   ; music_nota: Con nota: instrumento, volumen y tono
	ld a,01fh		;49f6   ; sin nota: volumen a cero
	out (07dh),a		;49f8   ; su valor
	ld a,(de)			;49fa
	inc bc			;49fb
	inc de			;49fc
	inc hl			;49fd
	exx			;49fe   ; cambia de registros
	cp (hl)			;49ff
	jr z,music_otro		;4a00   ; music_otro: El canal siguiente
	ld (hl),a			;4a02
	ld a,c			;4a03
	or 020h		;4a04   ; registros 0x20: suelta la tecla
	out (07ch),a		;4a06   ; registro del MSX-MUSIC
	ld a,(hl)			;4a08
	out (07dh),a		;4a09   ; su valor
	nop			;4a0b   ; tiempo
	nop			;4a0c   ; tiempo
	jp music_otro		;4a0d   ; music_otro: El canal siguiente
music_salta:		; No ha cambiado el tono alto
	inc de			;4a10
	inc hl			;4a11
	exx			;4a12   ; cambia de registros
music_otro:		; El canal siguiente
	inc de			;4a13
	inc hl			;4a14
	inc c			;4a15
	djnz music_canal		;4a16   ; music_canal: Un canal: registro 0x30, instrumento y volumen
	jp music_tambores		;4a18   ; music_tambores: Registro 0x0E: los tambores
music_nota:		; Con nota: instrumento, volumen y tono
	ld a,(bc)			;4a1b
	out (07dh),a		;4a1c   ; su valor
	inc bc			;4a1e
	ld a,(de)			;4a1f
	exx			;4a20   ; cambia de registros
	cp (hl)			;4a21
	jp z,music_tono		;4a22   ; music_tono: Registro 0x10: tono, bajo
	bit 6,a		;4a25   ; bit 6: hay que volver a pulsar
	ex af,af'			;4a27
	ld a,c			;4a28
	set 5,a		;4a29
	exx			;4a2b   ; cambia de registros
	out (07ch),a		;4a2c   ; registro del MSX-MUSIC
	ex af,af'			;4a2e
	jr z,music_pulsa		;4a2f   ; music_pulsa: Registro 0x20
	and 0efh		;4a31
	out (07dh),a		;4a33   ; su valor
	or 010h		;4a35
	call espera_chip		;4a37   ; espera_chip: Una espera entre escrituras al chip
	and 0ffh		;4a3a   ; no hace nada: pierde tiempo
	nop			;4a3c   ; tiempo
music_pulsa:		; Registro 0x20
	out (07dh),a		;4a3d   ; su valor
	and 09fh		;4a3f
	exx			;4a41   ; cambia de registros
	ld (hl),a			;4a42
music_tono:		; Registro 0x10: tono, bajo
	ld a,(de)			;4a43
	exx			;4a44   ; cambia de registros
	cp (hl)			;4a45
	jp z,music_salta		;4a46   ; music_salta: No ha cambiado el tono alto
	exx			;4a49   ; cambia de registros
	ld a,c			;4a4a
	or 010h		;4a4b
	exx			;4a4d   ; cambia de registros
	out (07ch),a		;4a4e   ; registro del MSX-MUSIC
	ld a,(hl)			;4a50
	out (07dh),a		;4a51   ; su valor
	inc de			;4a53
	inc hl			;4a54
	exx			;4a55   ; cambia de registros
	ld (de),a			;4a56
	inc de			;4a57
	inc hl			;4a58
	inc c			;4a59
	dec b			;4a5a
	jp nz,music_canal		;4a5b   ; music_canal: Un canal: registro 0x30, instrumento y volumen
music_tambores:		; Registro 0x0E: los tambores
	ld a,00eh		;4a5e
	out (07ch),a		;4a60   ; registro del MSX-MUSIC
	ld a,(07d45h)		;4a62
	out (07dh),a		;4a65   ; su valor
	ld c,a			;4a67
	ld a,(07d44h)		;4a68
	cp c			;4a6b
	jp z,music_vol_tambores		;4a6c   ; music_vol_tambores: Sus volumenes
	push hl			;4a6f
	pop hl			;4a70
	and 0ffh		;4a71   ; no hace nada: pierde tiempo
	and 0ffh		;4a73   ; no hace nada: pierde tiempo
	out (07dh),a		;4a75   ; su valor
music_vol_tambores:		; Sus volumenes
	and a			;4a77
	jr z,psg		;4a78   ; psg: Los once primeros registros del PSG, siempre
	ld bc,00336h		;4a7a
	ld de,07d2fh		;4a7d
	ld hl,07d58h		;4a80
music_tambor:		; Registros 0x36 a 0x38
	ld a,(de)			;4a83
	cp (hl)			;4a84
	jr z,music_tambor2		;4a85   ; music_tambor2: El siguiente
	ex af,af'			;4a87
	ld a,c			;4a88
	out (07ch),a		;4a89   ; registro del MSX-MUSIC
	ex af,af'			;4a8b
	out (07dh),a		;4a8c   ; su valor
	ld (hl),a			;4a8e
music_tambor2:		; El siguiente
	inc c			;4a8f
	inc de			;4a90
	inc hl			;4a91
	djnz music_tambor		;4a92   ; music_tambor: Registros 0x36 a 0x38
psg:		; Los once primeros registros del PSG, siempre
	ld hl,07d03h		;4a94   ; 0x7D03 registros del PSG
	sub a			;4a97
psg_registro:		; Uno, con la BIOS
	ld e,(hl)			;4a98
	call 00093h		;4a99   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc hl			;4a9c
	inc a			;4a9d
	cp 00bh		;4a9e
	jp nz,psg_registro		;4aa0   ; psg_registro: Uno, con la BIOS
	ld a,(hl)			;4aa3   ; la forma de la envolvente propia del PSG
	and a			;4aa4
	ret z			;4aa5   ; no se usa
	res 7,a		;4aa6   ; el bit 7 dice si ya estaba puesta
	ld (07d11h),a		;4aa8   ; 0x7D11 la forma puesta en el PSG
	jp m,psg_ritmo		;4aab   ; escribir R#13 la hace empezar de nuevo: solo si toca
	ld e,a			;4aae
	ld a,00dh		;4aaf
	call 00093h		;4ab1   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
psg_ritmo:		; Lo deprisa que va: registros 11 y 12
	inc hl			;4ab4
	ld a,00bh		;4ab5
	ld e,(hl)			;4ab7
	call 00093h		;4ab8   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG
	inc hl			;4abb
	ld a,00ch		;4abc
	ld e,(hl)			;4abe
	jp 00093h		;4abf   ; BIOS WRTPSG - Writes data to PSG-register | WRTPSG

; ----------------------------------------------------------------------
; DATOS espera_larga: `push hl` y `pop hl`: una espera algo mas larga, a la
;   que nadie salta
;   0x4ac2..0x4ac4  (2 bytes)
DATA_espera_larga:
	defb 0e5h,0e1h	; 4ac2

; ======================================================================
; CODIGO 0x4ac4..0x4b60  (156 bytes)
; ======================================================================


espera_chip:		; Una espera entre escrituras al chip
	push hl			;4ac4
	pop hl			;4ac5
espera_corta:		; Solo la llamada y el `ret`
	ret			;4ac6

; ----------------------------------------------------------------------
; ===== DESLIZAR EL TONO =====
; ----------------------------------------------------------------------
desliza:		; Pasa de una nota a otra: de semitono en semitono, o por fracciones
	ld a,(ix+020h)		;4ac7   ; +0x20 paso del deslizamiento
	cp 040h		;4aca
	jp c,desliza_fraccion		;4acc   ; desliza_fraccion: Suma o resta una parte del periodo
	and 03fh		;4acf   ; 0x40 en adelante: semitonos por cuadro
	ld c,a			;4ad1
	ld a,(07d02h)		;4ad2   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;4ad5   ; nota nueva: de ella parte
	jr z,desliza_semitonos		;4ad7   ; desliza_semitonos: La siguiente nota
	ld a,(ix+013h)		;4ad9   ; +0x13 la nota
	and a			;4adc
	jr z,desliza_parte		;4add   ; desliza_parte: La nota de partida
	add a,(ix+004h)		;4adf   ; +0x04 cuanto se transporta
desliza_parte:		; La nota de partida
	ld (ix+01bh),a		;4ae2   ; +0x1B cuanto se acerca el tono
	ret			;4ae5
desliza_semitonos:		; La siguiente nota
	ld a,(ix+01bh)		;4ae6   ; +0x1B cuanto se acerca el tono
	and a			;4ae9
	ret z			;4aea
	exx			;4aeb   ; al otro juego de registros: los avisos
	bit 6,e		;4aec   ; ¿desliza hacia arriba?
	exx			;4aee
	jr nz,desliza_arriba		;4aef   ; hacia arriba o hacia abajo
	sub c			;4af1
	jr desliza_mira		;4af2   ; desliza_mira: ¿Se sale de la tabla?
desliza_arriba:		; Hacia arriba
	add a,c			;4af4
desliza_mira:		; ¿Se sale de la tabla?
	jr z,desliza_calla		;4af5   ; desliza_calla: Callada
	ld b,(ix+009h)		;4af7   ; +0x09 instrumento de FM
	rlc b		;4afa
	jr z,desliza_psg		;4afc   ; desliza_psg: PSG: 120
	ld hl,055d6h		;4afe
	cp 061h		;4b01
	jr desliza_tono		;4b03   ; desliza_tono: Su periodo
desliza_psg:		; PSG: 120
	ld hl,05696h		;4b05
	cp 079h		;4b08
desliza_tono:		; Su periodo
	jr nc,desliza_fin		;4b0a   ; desliza_fin: Fuera de la tabla
	ld (ix+01bh),a		;4b0c   ; +0x1B cuanto se acerca el tono
	add a,a			;4b0f   ; x2
	ld e,a			;4b10
	ld d,000h		;4b11
	add hl,de			;4b13
	ld e,(hl)			;4b14
	inc hl			;4b15
	ld d,(hl)			;4b16
	ld (ix+016h),e		;4b17   ; +0x16 periodo, byte bajo
	ld (ix+017h),d		;4b1a   ; +0x17 periodo, byte alto
	ret			;4b1d
desliza_fin:		; Fuera de la tabla
	sub a			;4b1e
desliza_calla:		; Callada
	ld (ix+01bh),a		;4b1f   ; +0x1B cuanto se acerca el tono
	ld (ix+016h),a		;4b22   ; +0x16 periodo, byte bajo
	ld (ix+017h),a		;4b25   ; +0x17 periodo, byte alto
	ret			;4b28
desliza_fraccion:		; Suma o resta una parte del periodo
	ld l,(ix+016h)		;4b29   ; +0x16 periodo, byte bajo
	ld h,(ix+017h)		;4b2c   ; +0x17 periodo, byte alto
	ld b,h			;4b2f
	ld c,l			;4b30
desliza_divide:		; Dividido por dos tantas veces
	srl b		;4b31
	rr c		;4b33
	dec a			;4b35
	jp nz,desliza_divide		;4b36   ; desliza_divide: Dividido por dos tantas veces
	exx			;4b39   ; al otro juego de registros: los avisos
	bit 6,e		;4b3a   ; ¿desliza hacia arriba?
	exx			;4b3c
	jr nz,desliza_resta		;4b3d   ; desliza_resta: Mas agudo en el PSG
	add hl,bc			;4b3f
	ld a,h			;4b40
	cp 010h		;4b41
	jr c,desliza_guarda		;4b43   ; desliza_guarda: Lo apunta
	jp desliza_tope		;4b45   ; desliza_tope: Sin pasar de cero
desliza_resta:		; Mas agudo en el PSG
	and a			;4b48
	sbc hl,bc		;4b49
	jr nc,desliza_guarda		;4b4b   ; desliza_guarda: Lo apunta
desliza_tope:		; Sin pasar de cero
	ld hl,00000h		;4b4d
desliza_guarda:		; Lo apunta
	ld (ix+016h),l		;4b50   ; +0x16 periodo, byte bajo
	ld (ix+017h),h		;4b53   ; +0x17 periodo, byte alto
	ret			;4b56

; ----------------------------------------------------------------------
; ===== LEER LA PARTITURA =====
; ----------------------------------------------------------------------
lee:		; La orden siguiente
	ld e,(ix+007h)		;4b57   ; +0x07 la partitura, byte bajo
	ld d,(ix+008h)		;4b5a   ; +0x08 la partitura, byte alto
	jp lee_byte		;4b5d   ; lee_byte: Menos de 0x80, nota; de 0x80 a 0xBF, orden; de 0xC0 a 0xDF, tambor; de 0xE0 en adelante, sigue la misma nota

; ----------------------------------------------------------------------
; DATOS lee_vuelta: Un `inc de`: a el vuelven las ordenes, porque es la
;   direccion que se deja en la pila
;   0x4b60..0x4b61  (1 bytes)
DATA_lee_vuelta:
	defb 013h	; 4b60

; ======================================================================
; CODIGO 0x4b61..0x4b7e  (29 bytes)
; ======================================================================


lee_byte:		; Menos de 0x80, nota; de 0x80 a 0xBF, orden; de 0xC0 a 0xDF, tambor; de 0xE0 en adelante, sigue la misma nota
	ld a,(de)			;4b61
	and a			;4b62
	jp p,nota		;4b63   ; nota: Una nota: su periodo y lo que dura
	cp 0c0h		;4b66
	jp nc,nota_tambor		;4b68   ; nota_tambor: 0xC0 a 0xDF: un tambor
	inc de			;4b6b
	ld hl,04b60h		;4b6c   ; la orden vuelve a 49F1
	push hl			;4b6f
	ld hl,04b7eh		;4b70
	ld b,000h		;4b73
	add a,a			;4b75   ; x2
	ld c,a			;4b76
	add hl,bc			;4b77
	ld a,(hl)			;4b78
	inc hl			;4b79
	ld h,(hl)			;4b7a
	ld l,a			;4b7b
	ld a,(de)			;4b7c   ; el parametro
	jp (hl)			;4b7d

; ----------------------------------------------------------------------
; DATOS ordenes: Las 43 ordenes de las partituras, de la 0x80 a la 0xAA
;   0x4b7e..0x4bd4  (86 bytes)
DATA_ordenes:
	defw 04bd6h,04bddh,04bfah,04c04h,04c0ch,04cf7h,04bf4h,04c63h	; 4b7e
	defw 04c08h,04c20h,04c4dh,04c67h,04bdbh,04c30h,04c39h,04c3dh	; 4b8e
	defw 04c49h,04c77h,04da5h,04c90h,04cb5h,04cd1h,04cf7h,04d88h	; 4b9e
	defw 04d19h,04cfbh,04d05h,04d12h,04c7dh,04d1dh,04cdah,04d21h	; 4bae
	defw 04d8fh,04ce3h,04cedh,04dd8h,04de3h,04de7h,04df2h,04dfbh	; 4bbe
	defw 04e03h,04e0dh,059bah	; 4bce  -> o_si_voz_otra o_forma o_recuerda

; ----------------------------------------------------------------------
; DATOS ordenes_resto: Una mas, la 0xAB: guardar la musica que suena. Ninguna
;   partitura la usa
;   0x4bd4..0x4bd6  (2 bytes)
DATA_ordenes_resto:
	defw 059d3h	; 4bd4  -> guarda_musica

; ======================================================================
; CODIGO 0x4bd6..0x52e5  (1807 bytes)
; ======================================================================


o_salta:		; 0x80: sigue en otra direccion
	ld l,a			;4bd6
	inc de			;4bd7   ; al parametro
	ld a,(de)			;4bd8
	ld h,a			;4bd9
	ex de,hl			;4bda
o_nada:		; 0x8C: no hace nada mas que saltarse a si misma
	dec de			;4bdb
	ret			;4bdc
o_repite:		; 0x81: repite; 0x11, con la cuenta de fuera, y lo demas con la de dentro
	inc de			;4bdd
	cp 011h		;4bde
	jr z,o_repite2		;4be0   ; o_repite2: La cuenta de fuera
	dec (ix+010h)		;4be2   ; +0x10 repeticion de dentro
	ld a,(de)			;4be5
	jp nz,o_salta		;4be6   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4be9
	ret			;4bea
o_repite2:		; La cuenta de fuera
	dec (ix+011h)		;4beb   ; +0x11 repeticion de fuera
	ld a,(de)			;4bee
	jp nz,o_salta		;4bef   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4bf2
	ret			;4bf3
o_acaba_y:		; 0x86: acaba y deja su numero en 7D00
	ld a,(ix+014h)		;4bf4   ; +0x14 que sonido es
	ld (07d00h),a		;4bf7   ; 0x7D00 aviso del sonido, para el BASIC
o_acaba:		; 0x82: la voz se para
	ld (ix+000h),000h		;4bfa   ; +0x00 que suena
o_deja:		; Sale sin tocar mas esta voz
	pop hl			;4bfe
	pop hl			;4bff
	exx			;4c00   ; cambia de registros
	jp voz_siguiente		;4c01   ; voz_siguiente: La ficha siguiente, 0x28 bytes mas alla
o_vibrato:		; 0x83: vibrato
	ld (ix+003h),a		;4c04   ; +0x03 temblor
	ret			;4c07
o_envolvente:		; 0x88: envolvente
	ld (ix+002h),a		;4c08   ; +0x02 envolvente
	ret			;4c0b
o_portamento:		; 0x84: la nota no salta al tono, se acerca de A en A
	and a			;4c0c
	jr z,o_portamento_no		;4c0d   ; o_portamento_no: Con 0, ya no
	ld (ix+020h),a		;4c0f   ; el paso
	set 0,(ix+00ch)		;4c12   ; +0x0C mas avisos
	ld (ix+013h),000h		;4c16   ; +0x13 la nota
	ret			;4c1a
o_portamento_no:		; Con 0, ya no
	res 0,(ix+00ch)		;4c1b   ; +0x0C mas avisos
	ret			;4c1f
o_transporta:		; 0x89: sube o baja tantos semitonos
	cp 080h		;4c20
	jr z,o_sin_transporte		;4c22   ; o_sin_transporte: 0x80: ninguno
	add a,(ix+004h)		;4c24   ; +0x04 cuanto se transporta
	ld (ix+004h),a		;4c27   ; +0x04 cuanto se transporta
	ret			;4c2a
o_sin_transporte:		; 0x80: ninguno
	ld (ix+004h),000h		;4c2b   ; +0x04 cuanto se transporta
	ret			;4c2f
o_escribe:		; 0x8D: un valor en cualquier byte de la ficha
	ld c,a			;4c30
	push ix		;4c31
	pop hl			;4c33
	add hl,bc			;4c34
	inc de			;4c35   ; al parametro
	ld a,(de)			;4c36
	ld (hl),a			;4c37
	ret			;4c38
o_ruido_paso:		; 0x8E: cuanto cambia el ruido por cuadro
	ld (ix+01ch),a		;4c39   ; +0x1C tono de llegada, byte bajo
	ret			;4c3c
o_ruido:		; 0x8F: suma al periodo del ruido; con 0, a cero
	and a			;4c3d
	jr z,o_ruido_pon		;4c3e   ; o_ruido_pon: De 0 a 31
	add a,(ix+01dh)		;4c40   ; +0x1D tono de llegada, byte alto, o el ruido
	and 01fh		;4c43
o_ruido_pon:		; De 0 a 31
	ld (ix+01dh),a		;4c45   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;4c48
o_que_suena:		; 0x90: tono, ruido y como
	ld (ix+000h),a		;4c49   ; +0x00 que suena
	ret			;4c4c
o_volumen:		; 0x8A: sube o baja el volumen
	ld c,(ix+001h)		;4c4d   ; +0x01 volumen
	and a			;4c50
	jp p,o_volumen_mas		;4c51   ; o_volumen_mas: Hasta 15
	add a,c			;4c54
	jr c,o_volumen_pon		;4c55   ; o_volumen_pon: 0x87: el volumen tal cual
	ld (ix+001h),000h		;4c57   ; +0x01 volumen
	ret			;4c5b
o_volumen_mas:		; Hasta 15
	add a,c			;4c5c
	cp 010h		;4c5d
	jr c,o_volumen_pon		;4c5f   ; o_volumen_pon: 0x87: el volumen tal cual
	ld a,00fh		;4c61
o_volumen_pon:		; 0x87: el volumen tal cual
	ld (ix+001h),a		;4c63   ; +0x01 volumen
	ret			;4c66
o_toca:		; 0x8B: toca otro sonido; si le quita esta voz, lo deja
	ld b,(ix+014h)		;4c67   ; +0x14 que sonido es
	push bc			;4c6a
	call pide		;4c6b   ; pide: Toca el sonido A sin tocar los registros de quien llama
	pop bc			;4c6e
	ld a,b			;4c6f
	cp (ix+014h)		;4c70   ; +0x14 que sonido es
	ret z			;4c73
	jp o_deja		;4c74   ; o_deja: Sale sin tocar mas esta voz
o_avisa:		; 0x91: pone bits en 7D00
	ld hl,07d00h		;4c77   ; 0x7D00 aviso del sonido, para el BASIC
	or (hl)			;4c7a
	ld (hl),a			;4c7b
	ret			;4c7c
o_transporta_tabla:		; 0x9C: transporta segun las vueltas que queden
	sub (ix+010h)		;4c7d   ; +0x10 repeticion de dentro
	ld c,a			;4c80
	inc de			;4c81   ; al parametro
	ld a,(de)			;4c82
	ld l,a			;4c83
	inc de			;4c84   ; al parametro
	ld a,(de)			;4c85
	ld h,a			;4c86
	add hl,bc			;4c87
	ld a,(hl)			;4c88
	add a,(ix+004h)		;4c89   ; +0x04 cuanto se transporta
	ld (ix+004h),a		;4c8c   ; +0x04 cuanto se transporta
	ret			;4c8f
o_baja_volumen:		; 0x93: va bajando el volumen hasta un valor
	ld c,(ix+00bh)		;4c90   ; +0x0B avisos de la voz
	res 1,c		;4c93   ; ya no: repetida, no suena
	res 4,c		;4c95   ; bit 7 del dato: en vez de bajar, sube
	and a			;4c97
	jp p,o_baja_volumen_4C9D		;4c98
	set 4,c		;4c9b
o_baja_volumen_4C9D:
	and 00fh		;4c9d
	ld (ix+01ah),a		;4c9f   ; +0x1A hasta que volumen
	inc de			;4ca2   ; al parametro
	ld a,(de)			;4ca3
	ld (ix+018h),a		;4ca4   ; +0x18 lo deprisa que cambia el volumen
	ld (ix+019h),b		;4ca7   ; +0x19 cuenta del volumen
	set 5,c		;4caa
	and a			;4cac
	jr nz,o_baja_marca		;4cad   ; o_baja_marca: Con paso 0, ya no
	res 5,c		;4caf
o_baja_marca:		; Con paso 0, ya no
	ld (ix+00bh),c		;4cb1   ; +0x0B avisos de la voz
	ret			;4cb4
o_desliza:		; 0x94: desliza el tono
	ld b,(ix+00bh)		;4cb5   ; +0x0B avisos de la voz
	res 6,b		;4cb8
	and a			;4cba
	jp p,o_desliza_paso		;4cbb   ; o_desliza_paso: El paso; con 0, no desliza
	set 6,b		;4cbe
o_desliza_paso:		; El paso; con 0, no desliza
	set 7,b		;4cc0
	and 07fh		;4cc2
	jr z,o_desliza_no		;4cc4   ; o_desliza_no: Ya no
	ld (ix+020h),a		;4cc6   ; +0x20 paso del deslizamiento
o_desliza_guarda:		; Lo apunta
	ld (ix+00bh),b		;4cc9   ; +0x0B avisos de la voz
	ret			;4ccc
o_desliza_no:		; Ya no
	res 7,b		;4ccd
	jr o_desliza_guarda		;4ccf   ; o_desliza_guarda: Lo apunta
o_si_baja:		; 0x95: salta mientras el volumen no haya llegado
	bit 1,(ix+00bh)		;4cd1   ; +0x0B avisos de la voz
	jp z,o_salta		;4cd5   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4cd8
	ret			;4cd9
o_si_nuevo:		; 0x9E: salta si el sonido no se habia pedido ya
	bit 2,(ix+00ch)		;4cda   ; +0x0C mas avisos
	jp nz,o_salta		;4cde   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4ce1
	ret			;4ce2
o_si_fm:		; 0xA1: salta si hay FM
	ld a,(07d5dh)		;4ce3   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;4ce6
	ld a,(de)			;4ce7
	jp m,o_salta		;4ce8   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4ceb
	ret			;4cec
o_si_psg:		; 0xA2: salta si no hay FM
	ld a,(07d5dh)		;4ced   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;4cf0
	ld a,(de)			;4cf1
	jp p,o_salta		;4cf2   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4cf5
	ret			;4cf6
o_velocidad:		; 0x96: la velocidad
	ld (ix+005h),a		;4cf7   ; +0x05 lo deprisa que va
	ret			;4cfa
o_ligada:		; 0x99: une o separa las notas
	ld a,(ix+000h)		;4cfb   ; +0x00 que suena
	xor 010h		;4cfe
	ld (ix+000h),a		;4d00   ; +0x00 que suena
	dec de			;4d03
	ret			;4d04
o_llama:		; 0x9A: va a otra direccion y apunta por donde seguir
	ld c,a			;4d05
	inc de			;4d06
	ld a,(de)			;4d07
	ld (ix+026h),e		;4d08   ; +0x26: por donde seguir
	ld (ix+027h),d		;4d0b   ; +0x27 por donde seguir, byte alto
	ld e,c			;4d0e
	ld d,a			;4d0f
	dec de			;4d10
	ret			;4d11
o_vuelve:		; 0x9B: vuelve
	ld e,(ix+026h)		;4d12   ; +0x26 por donde seguir, byte bajo
	ld d,(ix+027h)		;4d15   ; +0x27 por donde seguir, byte alto
	ret			;4d18
o_canal:		; 0x98, 0x9A y 0x9B: el canal del chip
	ld (ix+006h),a		;4d19   ; +0x06 su voz
	ret			;4d1c
o_corte:		; 0x9D: cuando se corta la nota
	ld (ix+015h),a		;4d1d   ; +0x15 cuando se corta
	ret			;4d20
o_funde:		; 0x9F: fundido de varias voces a la vez
	ld hl,07d02h		;4d21   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	cp 0ffh		;4d24   ; 0xFF lo quita
	jr nz,o_funde_pon		;4d26   ; o_funde_pon: Volumen de llegada, sentido y rapidez
funde_quita:		; Todas las voces a su volumen, sin fundido
	res 5,(hl)		;4d28   ; ya no: hay fundido
	ld a,00fh		;4d2a
	ld (07d16h),a		;4d2c   ; 0x7D16 volumen general
	ld bc,00028h		;4d2f
	ld hl,07d6bh		;4d32   ; 0x7D6B los avisos de la primera voz
	ld a,009h		;4d35
funde_quita_4D37:
	res 3,(hl)		;4d37
	add hl,bc			;4d39
	dec a			;4d3a
	jr nz,funde_quita_4D37		;4d3b
	ret			;4d3d
o_funde_pon:		; Volumen de llegada, sentido y rapidez
	ld c,a			;4d3e
	inc de			;4d3f   ; al parametro
	ld a,(de)			;4d40
	ld b,a			;4d41
	and 00fh		;4d42
	ld (07d15h),a		;4d44   ; 0x7D15 volumen general al que va
	res 4,(hl)		;4d47
	set 5,(hl)		;4d49
	bit 7,b		;4d4b
	jr z,o_funde_pon_4D51		;4d4d
	set 4,(hl)		;4d4f
o_funde_pon_4D51:
	sub a			;4d51
	ld (07d14h),a		;4d52   ; 0x7D14 cuenta del volumen general
	inc de			;4d55   ; al parametro
	ld a,(de)			;4d56
	ld (07d13h),a		;4d57   ; 0x7D13 cada cuantos cuadros baja el volumen general
	inc de			;4d5a   ; al parametro
	ld a,(de)			;4d5b
	and a			;4d5c
	jp m,o_funde_pon_4D63		;4d5d
	ld (07d16h),a		;4d60   ; y desde que volumen, si no es negativo
o_funde_pon_4D63:
	push de			;4d63
	ld a,c			;4d64
	and 00fh		;4d65   ; cuantas voces (mitad baja) y desde cual (mitad alta)
	ld b,a			;4d67
	ld a,c			;4d68
	rrca			;4d69
	rrca			;4d6a
	rrca			;4d6b
	and 01eh		;4d6c
	ld e,a			;4d6e
	ld d,000h		;4d6f
	ld hl,055bch		;4d71
	add hl,de			;4d74
	ld e,(hl)			;4d75
	inc hl			;4d76
	ld d,(hl)			;4d77
	ld hl,0000bh		;4d78
	add hl,de			;4d7b
	ld de,00028h		;4d7c   ; 0x28 bytes por ficha
o_funde_pon_4D7F:
	set 3,(hl)		;4d7f   ; cada una, marcada
	add hl,de			;4d81
	dec b			;4d82
	jp p,o_funde_pon_4D7F		;4d83
	pop de			;4d86
	ret			;4d87
o_desafina:		; 0x97: desafina
	add a,(ix+021h)		;4d88   ; +0x21 desafina
	ld (ix+021h),a		;4d8b   ; +0x21 desafina
	ret			;4d8e
o_doble:		; 0xA0: la voz suena tambien en otro canal, con su volumen e instrumento
	and a			;4d8f
	jr nz,o_doble_pon		;4d90   ; o_doble_pon: Donde estan sus cuatro bytes
	res 0,(ix+00bh)		;4d92   ; +0x0B avisos de la voz
	ret			;4d96
o_doble_pon:		; Donde estan sus cuatro bytes
	set 0,(ix+00bh)		;4d97   ; la otra voz, la que dobla a esta
	ld (ix+022h),e		;4d9b
	ld (ix+023h),d		;4d9e
	inc de			;4da1
	inc de			;4da2
	inc de			;4da3
	ret			;4da4
o_modo_tambores:		; 0x92: con MSX-MUSIC, pasa de tambores a nueve canales, o vuelve con 6
	ld hl,07d5dh		;4da5   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 7,(hl)		;4da8   ; hay FM
	ret p			;4daa   ; sin FM no hay nada que hacer
	cp 006h		;4dab
	jr z,o_modo_seis		;4dad   ; o_modo_seis: De vuelta a seis canales y tambores
	bit 6,(hl)		;4daf   ; sin tambores
	ret nz			;4db1
	set 6,(hl)		;4db2   ; sin tambores
	ld c,016h		;4db4
o_modo_tambores_4DB6:
	push de			;4db6
	ld de,07d4ch		;4db7
	ld hl,07d55h		;4dba
	ld b,003h		;4dbd
	call prepara_vol_5403		;4dbf   ; sus tres teclas sueltas
	pop de			;4dc2
	sub a			;4dc3
	ld (07d44h),a		;4dc4
	ret			;4dc7
o_modo_seis:		; De vuelta a seis canales y tambores
	bit 6,(hl)		;4dc8
	ret z			;4dca
	res 6,(hl)		;4dcb
	push de			;4dcd
	call prepara_53C9		;4dce   ; otra vez los tonos de los tambores
	pop de			;4dd1
	ld a,020h		;4dd2
	ld (07d44h),a		;4dd4
	ret			;4dd7
o_instrumento:		; 0xA3: el instrumento de FM
	ld hl,07d5dh		;4dd8   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	bit 7,(hl)		;4ddb   ; hay FM
	jr z,o_instrumento_fin		;4ddd   ; o_instrumento_fin: Sin FM no se toca
	ld (ix+009h),a		;4ddf   ; +0x09 instrumento de FM
o_instrumento_fin:		; Sin FM no se toca
	ret			;4de2
o_tambor:		; 0xA4: el tambor
	ld (ix+00ah),a		;4de3   ; +0x0A octava o tambor
	ret			;4de6
o_solo_fm:		; 0xA5: con FM, se salta la orden siguiente
	ld a,(07d5dh)		;4de7   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;4dea
	jp p,o_no_salta		;4deb   ; o_no_salta: Ninguno
o_salta_una:		; Un byte mas
	inc de			;4dee
	ret			;4def
o_no_salta:		; Ninguno
	dec de			;4df0
	ret			;4df1
o_solo_psg:		; 0xA6: sin FM, se salta la siguiente
	ld a,(07d5dh)		;4df2   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;4df5
	jp p,o_salta_una		;4df6   ; o_salta_una: Un byte mas
	jr o_no_salta		;4df9   ; o_no_salta: Ninguno
o_si_canal:		; 0xA7: salta si la voz esta en ese canal
	cp (ix+006h)		;4dfb   ; +0x06 su voz
	jr z,o_si_canal_4E02		;4dfe   ; si es su voz
	inc de			;4e00
	inc de			;4e01
o_si_canal_4E02:
	ret			;4e02
o_si_voz_otra:		; Si no es su voz, mira la pareja siguiente
	inc de			;4e03   ; si no, mira otra
	cp (ix+006h)		;4e04   ; +0x06 su voz
	ld a,(de)			;4e07
	jp z,o_salta		;4e08   ; o_salta: 0x80: sigue en otra direccion
	inc de			;4e0b
	ret			;4e0c
o_forma:		; 0xA9: usa la envolvente propia del PSG: forma y rapidez
	and a			;4e0d
	jp z,o_forma_no		;4e0e   ; con 0, la quita
	ld (ix+002h),a		;4e11   ; +0x02 envolvente
	set 4,(ix+001h)		;4e14   ; volumen 16: el que manda es el PSG
	inc de			;4e18
	ld a,(de)			;4e19
	ld (ix+024h),a		;4e1a   ; +0x24 periodo de la envolvente propia, byte bajo
	inc de			;4e1d
	ld a,(de)			;4e1e
	ld (ix+025h),a		;4e1f   ; +0x25 periodo de la envolvente propia, byte alto
	ret			;4e22
o_forma_no:		; Vuelve a la envolvente del programa
	res 4,(ix+001h)		;4e23   ; +0x01 volumen
	inc de			;4e27
	ld a,(de)			;4e28
	ld (ix+002h),a		;4e29   ; +0x02 envolvente
	inc de			;4e2c
	ret			;4e2d

; ----------------------------------------------------------------------
; ===== NOTAS =====
; ----------------------------------------------------------------------
nota_misma:		; 0xE0 en adelante: la misma nota, otra vez
	ld a,(ix+013h)		;4e2e   ; +0x13 la nota
	jp nota_pon		;4e31   ; nota_pon: La apunta
nota_tambor:		; 0xC0 a 0xDF: un tambor
	cp 0e0h		;4e34
	jp nc,nota_misma		;4e36   ; nota_misma: 0xE0 en adelante: la misma nota, otra vez
	sub 0c0h		;4e39   ; cuatro bytes cada uno
	jr c,nota_misma		;4e3b   ; nota_misma: 0xE0 en adelante: la misma nota, otra vez
	add a,a			;4e3d   ; x8: ocho bytes por tambor
	add a,a			;4e3e   ; x2
	add a,a			;4e3f   ; x4
	ld c,a			;4e40
	ld b,000h		;4e41
	ld a,(ix+009h)		;4e43   ; +0x09 instrumento de FM
	and a			;4e46
	jr z,tambor_psg		;4e47   ; tambor_psg: En el PSG: envolvente, deslizado y ruido
	ld hl,05982h		;4e49   ; con FM
	jp tambor_psg_4E52		;4e4c
tambor_psg:		; En el PSG: envolvente, deslizado y ruido
	ld hl,0594ah		;4e4f
tambor_psg_4E52:
	add hl,bc			;4e52
	ld a,(hl)			;4e53   ; el instrumento de FM
	ld (ix+009h),a		;4e54   ; +0x09 instrumento de FM
	inc hl			;4e57
	ld a,(hl)			;4e58
	ld (ix+002h),a		;4e59   ; +0x02 envolvente
tambor_ruido:		; Su periodo de ruido y que suena
	inc hl			;4e5c
	ld a,(hl)			;4e5d
	ld c,a			;4e5e
	inc hl			;4e5f
	ld a,(hl)			;4e60
	ld b,a			;4e61
	and 01fh		;4e62
	ld (ix+01dh),a		;4e64   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (ix+00ah),a		;4e67   ; +0x0A octava o tambor
	ld a,b			;4e6a
	and 060h		;4e6b
	rlca			;4e6d
	rlca			;4e6e
	rlca			;4e6f
	ld b,a			;4e70
	ld a,(ix+000h)		;4e71   ; +0x00 que suena
	and 0fch		;4e74
	or b			;4e76
	ld (ix+000h),a		;4e77   ; +0x00 que suena
	bit 7,(hl)		;4e7a   ; ¿desliza?
	jr nz,tambor_ruido_4E85		;4e7c
	res 7,(ix+00bh)		;4e7e   ; +0x0B avisos de la voz
	jp tambor_vibra		;4e82   ; tambor_vibra: Su vibrato
tambor_ruido_4E85:
	ld a,c			;4e85
tambor_desliza:		; Con deslizado
	call o_desliza		;4e86   ; o_desliza: 0x94: desliza el tono
	ld c,000h		;4e89
tambor_vibra:		; Su vibrato
	ld (ix+003h),c		;4e8b   ; +0x03 temblor
	inc hl			;4e8e
	ld a,(hl)			;4e8f
nota:		; Una nota: su periodo y lo que dura
	inc de			;4e90
nota_pon:		; La apunta
	ex af,af'			;4e91
	ld a,(ix+013h)		;4e92   ; +0x13 la nota
	and a			;4e95
	ex af,af'			;4e96
	ld (ix+013h),a		;4e97   ; +0x13 la nota
	call periodo		;4e9a   ; periodo: El periodo de la nota A, con su transporte y su desafinado
	ld a,(ix+013h)		;4e9d   ; +0x13 la nota
	and a			;4ea0
	jr z,nota_pon_4EB8		;4ea1
	bit 0,(ix+00ch)		;4ea3   ; +0x0C mas avisos
	jr z,nota_pon_4EB8		;4ea7
	ld (ix+01dh),b		;4ea9   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (ix+01ch),c		;4eac   ; +0x1C tono de llegada, byte bajo
	ex af,af'			;4eaf
	jp z,nota_pon_4EB7		;4eb0
	ex af,af'			;4eb3
	jp nota_pon_4EBE		;4eb4
nota_pon_4EB7:
	ex af,af'			;4eb7
nota_pon_4EB8:
	ld (ix+017h),b		;4eb8   ; +0x17 periodo, byte alto
	ld (ix+016h),c		;4ebb   ; +0x16 periodo, byte bajo
nota_pon_4EBE:
	ld a,(de)			;4ebe
	cp 0e0h		;4ebf
	jp nc,nota_larga		;4ec1   ; nota_larga: Otra duracion
	ld a,(ix+012h)		;4ec4   ; si no la trae, la de costumbre
	jp nota_empieza		;4ec7   ; nota_empieza: La cuenta a cero, y la envolvente y el vibrato tambien si no esta ligada
nota_larga:		; Otra duracion
	sub 0e0h		;4eca
	jp nz,nota_tabla		;4ecc   ; nota_tabla: 0xE1 en adelante: una de las de la tabla
	inc de			;4ecf   ; al parametro
	ld a,(de)			;4ed0
	jp nota_dura		;4ed1   ; nota_dura: La lee
nota_tabla:		; 0xE1 en adelante: una de las de la tabla
	ld hl,05a03h		;4ed4
	ld c,a			;4ed7
	ld b,000h		;4ed8
	add hl,bc			;4eda
	ld a,(hl)			;4edb
nota_dura:		; La lee
	inc de			;4edc
nota_empieza:		; La cuenta a cero, y la envolvente y el vibrato tambien si no esta ligada
	ld (ix+00eh),a		;4edd   ; +0x0E cuadros de la nota
	ld (ix+012h),a		;4ee0   ; +0x12 la duracion de antes
	ld hl,07d02h		;4ee3   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	sub a			;4ee6
	ld (ix+00dh),a		;4ee7   ; +0x0D cuadros que lleva la nota
	ld (ix+01fh),a		;4eea   ; +0x1F por donde va el temblor
	ex af,af'			;4eed
	jr z,nota_nueva		;4eee   ; nota_nueva: Desde el principio
	bit 4,(ix+000h)		;4ef0   ; +0x00 que suena
	jr nz,nota_guarda		;4ef4   ; nota_guarda: Por donde sigue la partitura
nota_nueva:		; Desde el principio
	ld (ix+01eh),000h		;4ef6   ; +0x1E por donde va la envolvente
	set 2,(ix+00bh)		;4efa   ; +0x0B avisos de la voz
	set 6,(hl)		;4efe
nota_guarda:		; Por donde sigue la partitura
	res 1,(ix+00ch)		;4f00   ; +0x0C mas avisos
	set 7,(hl)		;4f04
	ld (ix+008h),d		;4f06   ; +0x08 la partitura, byte alto
	ld (ix+007h),e		;4f09   ; +0x07 la partitura, byte bajo
	exx			;4f0c   ; cambia de registros
	ld d,(ix+000h)		;4f0d   ; +0x00 que suena
	ld e,(ix+00bh)		;4f10   ; +0x0B avisos de la voz
	ld c,(ix+00ch)		;4f13   ; +0x0C mas avisos
	exx			;4f16   ; cambia de registros
	ret			;4f17
periodo:		; El periodo de la nota A, con su transporte y su desafinado
	ld bc,00000h		;4f18
	and a			;4f1b
	ret z			;4f1c
	bit 3,(ix+000h)		;4f1d   ; bit 3: la nota es el periodo del ruido
	jr nz,periodo_ruido		;4f21   ; periodo_ruido: La nota, al ruido
	add a,(ix+004h)		;4f23   ; +0x04 cuanto se transporta
	add a,a			;4f26   ; x2
	ld c,a			;4f27
	ld a,(ix+009h)		;4f28   ; +0x09 instrumento de FM
	and a			;4f2b
	jr z,periodo_psg		;4f2c   ; periodo_psg: PSG
	ld hl,055d6h		;4f2e
	jp periodo_lee		;4f31   ; periodo_lee: De la tabla
periodo_psg:		; PSG
	ld hl,05696h		;4f34
periodo_lee:		; De la tabla
	add hl,bc			;4f37
	ld c,(hl)			;4f38
	inc hl			;4f39
	ld b,(hl)			;4f3a
	ld a,(ix+021h)		;4f3b   ; +0x21 desafina
	and a			;4f3e
	ret z			;4f3f
	ld h,000h		;4f40
	jp p,periodo_desafina		;4f42   ; periodo_desafina: El desafinado, con signo
	dec h			;4f45
periodo_desafina:		; El desafinado, con signo
	ld l,a			;4f46
	add hl,bc			;4f47
	ld c,l			;4f48
	ld b,h			;4f49
	ret			;4f4a
periodo_ruido:		; La nota, al ruido
	ld c,a			;4f4b
	add a,(ix+004h)		;4f4c   ; +0x04 cuanto se transporta
	dec a			;4f4f
	ld (ix+01dh),a		;4f50   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;4f53

; ----------------------------------------------------------------------
; ===== ENVOLVENTE Y VIBRATO =====
; ----------------------------------------------------------------------
envolvente:		; El volumen de este cuadro
	ld hl,05afch		;4f54
	ld c,a			;4f57
	ld b,000h		;4f58
	add hl,bc			;4f5a
	ld e,(hl)			;4f5b
	inc hl			;4f5c
	ld d,(hl)			;4f5d
	ex de,hl			;4f5e
	ld c,(ix+01eh)		;4f5f   ; +0x1E por donde va la envolvente
	add hl,bc			;4f62
	ld a,(hl)			;4f63
	and a			;4f64
	jp p,env_paso		;4f65   ; env_paso: Un paso mas
	cp 080h		;4f68
	jr nz,env_orden		;4f6a   ; env_orden: 0x81 a 0x84: ordenes
	dec hl			;4f6c
	ld a,(hl)			;4f6d
	jp env_suma		;4f6e   ; env_suma: Mas el volumen de la voz, sin pasar de cero
env_orden:		; 0x81 a 0x84: ordenes
	call orden_curva		;4f71   ; orden_curva: Ordenes de las envolventes y los vibratos
env_paso:		; Un paso mas
	inc c			;4f74
	ld (ix+01eh),c		;4f75   ; +0x1E por donde va la envolvente
env_suma:		; Mas el volumen de la voz, sin pasar de cero
	add a,(ix+001h)		;4f78   ; +0x01 volumen
	sub 00fh		;4f7b
	jp nc,env_guarda		;4f7d   ; env_guarda: El volumen de la voz
	sub a			;4f80
env_guarda:		; El volumen de la voz
	ld (07d5fh),a		;4f81   ; 0x7D5F volumen de esta voz
	ret			;4f84
orden_curva:		; Ordenes de las envolventes y los vibratos
	cp 081h		;4f85
	jp nz,curva_vuelve		;4f87   ; curva_vuelve: 0x82: al principio
curva_salta:		; 0x81: al punto que diga el byte siguiente
	inc hl			;4f8a   ; a donde
	ld a,c			;4f8b
	ld c,(hl)			;4f8c
	sbc hl,bc		;4f8d
	sub c			;4f8f   ; el paso nuevo
	ld c,a			;4f90
	dec hl			;4f91
	ld a,(hl)			;4f92
	ret			;4f93
curva_vuelve:		; 0x82: al principio
	cp 082h		;4f94
	jp nz,curva_espera		;4f96   ; curva_espera: 0x83: se queda hasta que se suelte la nota
	sbc hl,bc		;4f99
	ld a,(hl)			;4f9b
	ld c,000h		;4f9c
	ret			;4f9e
curva_espera:		; 0x83: se queda hasta que se suelte la nota
	cp 083h		;4f9f
	jp nz,curva_repite		;4fa1   ; curva_repite: 0x84: salta mientras no se suelte
	exx			;4fa4   ; al otro juego de registros: los avisos
	bit 2,e		;4fa5   ; ¿nota soltada?
	exx			;4fa7
	jr z,curva_suelta		;4fa8   ; curva_suelta: Ya soltada: sigue
	dec hl			;4faa
	ld a,(hl)			;4fab
	dec c			;4fac
	ret			;4fad
curva_suelta:		; Ya soltada: sigue
	inc c			;4fae
	inc hl			;4faf
	ld a,(hl)			;4fb0
	ret			;4fb1
curva_repite:		; 0x84: salta mientras no se suelte
	exx			;4fb2   ; al otro juego de registros: los avisos
	bit 2,e		;4fb3   ; ¿nota soltada?
	exx			;4fb5
	jr nz,curva_salta		;4fb6   ; curva_salta: 0x81: al punto que diga el byte siguiente
	inc c			;4fb8
	inc c			;4fb9
	inc hl			;4fba
	inc hl			;4fbb
	ld a,(hl)			;4fbc
	ret			;4fbd
vibrato:		; Lo que se suma al periodo este cuadro
	ld hl,05a7ch		;4fbe
	ld c,a			;4fc1
	ld b,000h		;4fc2
	add hl,bc			;4fc4
	ld e,(hl)			;4fc5
	inc hl			;4fc6
	ld d,(hl)			;4fc7
	ex de,hl			;4fc8
	ld c,(ix+01fh)		;4fc9   ; +0x1F por donde va el temblor
	add hl,bc			;4fcc
	ld a,(hl)			;4fcd
	and a			;4fce
	jp p,vib_paso		;4fcf   ; vib_paso: Un paso mas
	cp 085h		;4fd2
	jp nc,vib_paso		;4fd4   ; vib_paso: Un paso mas
	call orden_curva		;4fd7   ; orden_curva: Ordenes de las envolventes y los vibratos
vib_paso:		; Un paso mas
	inc c			;4fda
	ld (ix+01fh),c		;4fdb   ; +0x1F por donde va el temblor
	ld e,(ix+003h)		;4fde   ; +0x03 temblor
	bit 7,e		;4fe1   ; ¿desliza?
	jp z,vib_suma		;4fe3   ; bit 7: al reves
	cpl			;4fe6
	inc a			;4fe7
vib_suma:		; Se resta del periodo
	and a			;4fe8
	ret z			;4fe9
	ld b,000h		;4fea
	ld c,a			;4fec
	jp p,vib_pon		;4fed   ; vib_pon: Lo apunta
	dec b			;4ff0
vib_pon:		; Lo apunta
	ld l,(ix+016h)		;4ff1   ; +0x16 periodo, byte bajo
	ld h,(ix+017h)		;4ff4   ; +0x17 periodo, byte alto
	ld a,h			;4ff7
	or l			;4ff8
	ret z			;4ff9
	ld a,h			;4ffa
	sbc hl,bc		;4ffb
	bit 6,e		;4ffd
	jp z,vib_pon_5013		;4fff
	cp h			;5002
	jr z,vib_pon_5013		;5003
	bit 7,b		;5005
	jr z,vib_pon_500E		;5007
	ld (ix+016h),0ffh		;5009   ; el que sale, al tope
	ret			;500d
vib_pon_500E:
	ld (ix+016h),000h		;500e   ; +0x16 periodo, byte bajo
	ret			;5012
vib_pon_5013:
	ld (ix+016h),l		;5013   ; +0x16 periodo, byte bajo
	ld (ix+017h),h		;5016   ; +0x17 periodo, byte alto
	ret			;5019
portamento:		; Acerca el periodo que suena (+0x16) al de la nota (+0x1C)
	ld h,(ix+017h)		;501a   ; +0x17 periodo, byte alto
	ld l,(ix+016h)		;501d   ; +0x16 periodo, byte bajo
	ld a,l			;5020   ; ¿HL = 0?
	or h			;5021
	ret z			;5022
	ld b,(ix+01dh)		;5023   ; +0x1D tono de llegada, byte alto, o el ruido
	ld c,(ix+01ch)		;5026   ; +0x1C tono de llegada, byte bajo
	ld a,(ix+009h)		;5029   ; +0x09 instrumento de FM
	and a			;502c
	jp nz,portamento_fm		;502d   ; en FM se compara la octava aparte
	push hl			;5030
	sbc hl,bc		;5031
	pop hl			;5033
	ret z			;5034   ; ya esta
	jr c,portamento_mas		;5035   ; portamento_mas: PSG, hacia arriba
	ld a,l			;5037
	sub (ix+020h)		;5038   ; +0x20 paso del deslizamiento
	ld l,a			;503b
	jr nc,portamento_menos		;503c   ; portamento_menos: Sin pasarse
	dec h			;503e
	jp portamento_menos		;503f   ; portamento_menos: Sin pasarse
portamento_mas:		; PSG, hacia arriba
	ld a,l			;5042
	add a,(ix+020h)		;5043   ; +0x20 paso del deslizamiento
	ld l,a			;5046
	jr nc,portamento_mas_504A		;5047
	inc h			;5049
portamento_mas_504A:
	push hl			;504a
	and a			;504b
	sbc hl,bc		;504c
	pop hl			;504e
	jr z,portamento_guarda		;504f   ; portamento_guarda: Lo apunta
	jr c,portamento_guarda		;5051   ; portamento_guarda: Lo apunta
portamento_llega:		; Ya: justo en la nota
	ld (ix+017h),b		;5053   ; +0x17 periodo, byte alto
	ld (ix+016h),c		;5056   ; +0x16 periodo, byte bajo
	ret			;5059
portamento_menos:		; Sin pasarse
	push hl			;505a
	and a			;505b
	sbc hl,bc		;505c
	pop hl			;505e
	jr c,portamento_llega		;505f   ; portamento_llega: Ya: justo en la nota
portamento_guarda:		; Lo apunta
	ld (ix+017h),h		;5061   ; +0x17 periodo, byte alto
	ld (ix+016h),l		;5064   ; +0x16 periodo, byte bajo
portamento_guarda_5067:
	ret			;5067
portamento_fm:		; FM: con la misma octava se compara el numero F
	ld a,h			;5068
	cp b			;5069
	jr nz,portamento_octava		;506a   ; portamento_octava: De otra octava: suma o resta y, al pasar de 256, cambia de octava
	ld a,l			;506c
	cp c			;506d
	jr z,portamento_guarda_5067		;506e
	jr c,portamento_fm_507E		;5070
	sub (ix+020h)		;5072   ; +0x20 paso del deslizamiento
	jr c,portamento_fm_507A		;5075
portamento_fm_5077:
	cp c			;5077
	jr nc,portamento_fm_5086		;5078
portamento_fm_507A:
	ld (ix+016h),c		;507a   ; +0x16 periodo, byte bajo
	ret			;507d
portamento_fm_507E:
	add a,(ix+020h)		;507e   ; +0x20 paso del deslizamiento
	jr c,portamento_fm_507A		;5081
portamento_fm_5083:
	cp c			;5083
	jr nc,portamento_fm_507A		;5084
portamento_fm_5086:
	ld (ix+016h),a		;5086   ; +0x16 periodo, byte bajo
	ret			;5089
portamento_octava:		; De otra octava: suma o resta y, al pasar de 256, cambia de octava
	ld a,l			;508a
	jr c,portamento_octava_50A4		;508b
	sub (ix+020h)		;508d   ; +0x20 paso del deslizamiento
	jr z,portamento_octava_5094		;5090
	jr nc,portamento_fm_5086		;5092
portamento_octava_5094:
	sub 001h		;5094
	ld l,a			;5096
	dec h			;5097
	dec h			;5098
	ld (ix+017h),h		;5099   ; +0x17 periodo, byte alto
	ld a,h			;509c
	cp b			;509d
	jr nz,portamento_octava_50B5		;509e
	ld a,l			;50a0
	jp portamento_fm_5077		;50a1
portamento_octava_50A4:
	add a,(ix+020h)		;50a4   ; +0x20 paso del deslizamiento
	jr nc,portamento_fm_5086		;50a7
	inc a			;50a9
	ld l,a			;50aa
	inc h			;50ab
	inc h			;50ac
	ld (ix+017h),h		;50ad   ; +0x17 periodo, byte alto
	ld a,h			;50b0
	cp b			;50b1
	ld a,l			;50b2
	jr z,portamento_fm_5083		;50b3
portamento_octava_50B5:
	ld (ix+016h),l		;50b5   ; +0x16 periodo, byte bajo
	ret			;50b8
ruido_cambia:		; El ruido cambia por cuadro
	ld a,(ix+01ch)		;50b9   ; +0x1C tono de llegada, byte bajo
	and a			;50bc
	ret z			;50bd
	jp m,ruido_tono		;50be   ; ruido_tono: Negativo: sale del propio tono
	add a,(ix+01dh)		;50c1   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (ix+01dh),a		;50c4   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;50c7
ruido_tono:		; Negativo: sale del propio tono
	ld a,(ix+016h)		;50c8   ; +0x16 periodo, byte bajo
	rrca			;50cb
	rrca			;50cc
	and 01fh		;50cd
	ld (ix+01dh),a		;50cf   ; +0x1D tono de llegada, byte alto, o el ruido
	ret			;50d2

; ----------------------------------------------------------------------
; ===== PREPARAR LO QUE VA A LOS CHIPS =====
; ----------------------------------------------------------------------
calla_chips:		; Mezclador cerrado y volumenes a cero
	ld a,0b8h		;50d3
	ld (07d0ah),a		;50d5   ; 0x7D0A PSG, R7: mezclador
	sub a			;50d8
	ld (07d0bh),a		;50d9   ; 0x7D0B PSG, volumen de A
	ld (07d0ch),a		;50dc
	ld (07d0dh),a		;50df
	ld (07d0eh),a		;50e2   ; 0x7D0E PSG, R13: la forma
	ld a,(07d5dh)		;50e5   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;50e8
	ret p			;50e9   ; sin FM, ya esta
	and 040h		;50ea
	xor 040h		;50ec
	srl a		;50ee
	ld (07d44h),a		;50f0
	ld (07d45h),a		;50f3
	sub a			;50f6   ; los nueve canales de FM
	ld (07d20h),a		;50f7   ; 0x7D20 tonos de FM, byte alto
	ld (07d21h),a		;50fa
	ld (07d22h),a		;50fd
	ld (07d23h),a		;5100
	ld (07d24h),a		;5103
	ld (07d25h),a		;5106
	ld (07d26h),a		;5109
	ld (07d27h),a		;510c
	ld (07d28h),a		;510f
	dec a			;5112
	ld (07d2fh),a		;5113
	ld (07d30h),a		;5116
	ld (07d31h),a		;5119
	ret			;511c
voz_chip:		; El tono y el volumen de la voz, al canal que le toca
	exx			;511d   ; al otro juego de registros: los avisos
	ld a,d			;511e
	exx			;511f
	ld b,a			;5120
	bit 5,a		;5121   ; bit 5: calla los demas
	call nz,calla_chips		;5123   ; calla_chips: Mezclador cerrado y volumenes a cero
	exx			;5126   ; cambia de registros
	ld a,e			;5127
	bit 1,c		;5128   ; ¿repetida, no suena?
	exx			;512a   ; cambia de registros
	ret nz			;512b
	bit 3,a		;512c   ; ¿esta en el fundido?
	jr z,voz_chip_514F		;512e
	ld de,(07d16h)		;5130   ; 0x7D16 volumen general
	ld a,(07d5fh)		;5134   ; 0x7D5F volumen de esta voz
	cp 010h		;5137   ; volumen 16: el que manda es el PSG
	jr c,voz_chip_5146		;5139
	ld a,(07d16h)		;513b   ; 0x7D16 volumen general
	cp 00fh		;513e   ; apagandose: suena como si fuera 15
	jp c,voz_chip_514F		;5140
	jp voz_chip_514B		;5143
voz_chip_5146:
	add a,e			;5146   ; su volumen, menos lo que haya bajado el fundido
	sub 00fh		;5147
	jr nc,voz_chip_514C		;5149
voz_chip_514B:
	sub a			;514b
voz_chip_514C:
	ld (07d5fh),a		;514c   ; 0x7D5F volumen de esta voz
voz_chip_514F:
	ld e,(ix+016h)		;514f   ; +0x16 periodo, byte bajo
	ld d,(ix+017h)		;5152   ; +0x17 periodo, byte alto
	ld c,(ix+006h)		;5155   ; +0x06 su voz
	exx			;5158   ; al otro juego de registros: los avisos
	bit 0,e		;5159   ; ¿suena tambien en otro canal?
	exx			;515b
	jp z,canal		;515c   ; canal: Un canal: FM si tiene instrumento, PSG si no
	ld a,(ix+013h)		;515f   ; +0x13 la nota
	and a			;5162
	ret z			;5163   ; callada
	push bc			;5164
	ld h,(ix+009h)		;5165   ; +0x09 instrumento de FM
	ld a,(07d5fh)		;5168   ; 0x7D5F volumen de esta voz
	ld l,a			;516b
	push hl			;516c
	ld l,(ix+022h)		;516d
	ld h,(ix+023h)		;5170
	push hl			;5173
	ld a,(hl)			;5174
	and a			;5175   ; volumen propio o el de la voz
	jp p,doble_primera		;5176   ; doble_primera: La primera
	exx			;5179   ; al otro juego de registros: los avisos
	bit 3,e		;517a   ; y la segunda voz, igual
	exx			;517c
	ld a,(ix+001h)		;517d   ; +0x01 volumen
	jp z,voz_chip_518D		;5180
	ld hl,(07d16h)		;5183   ; 0x7D16 volumen general
	add a,l			;5186
	sub 00fh		;5187
	jp nc,voz_chip_518D		;5189
	sub a			;518c
voz_chip_518D:
	ld (07d5fh),a		;518d   ; 0x7D5F volumen de esta voz
doble_primera:		; La primera
	push de			;5190
	call canal		;5191   ; canal: Un canal: FM si tiene instrumento, PSG si no
	pop de			;5194
	pop hl			;5195
	pop bc			;5196
	ld a,(hl)			;5197
	add a,c			;5198
	and 07fh		;5199
	sub 00fh		;519b
	jr nc,doble_segunda		;519d   ; su volumen
	sub a			;519f
doble_segunda:		; El segundo canal, con su instrumento, octava y desafinado
	ld (07d5fh),a		;51a0   ; 0x7D5F volumen de esta voz
	inc hl			;51a3
	ld a,(hl)			;51a4
	ld (ix+009h),a		;51a5   ; +0x09 instrumento de FM
	inc hl			;51a8
	ld c,(hl)			;51a9
	inc hl			;51aa
	and a			;51ab
	ld a,(hl)			;51ac
	jp nz,doble_fm		;51ad   ; en el PSG, la octava divide
	and 0f0h		;51b0
	jr z,doble_desafina		;51b2   ; doble_desafina: El desafinado, con signo
	jp m,doble_aguda		;51b4   ; doble_aguda: Una octava mas grave
doble_grave:		; Una octava mas aguda
	srl d		;51b7
	rr e		;51b9
	sub 010h		;51bb
	jr nz,doble_grave		;51bd   ; doble_grave: Una octava mas aguda
	jp doble_desafina		;51bf   ; doble_desafina: El desafinado, con signo
doble_aguda:		; Una octava mas grave
	sla e		;51c2
	rl d		;51c4
	add a,010h		;51c6
	jr nz,doble_aguda		;51c8   ; doble_aguda: Una octava mas grave
	jp doble_desafina		;51ca   ; doble_desafina: El desafinado, con signo
doble_fm:		; En FM se suma a la octava
	and 0f0h		;51cd
	rrca			;51cf   ; de 16 en 16
	rrca			;51d0
	rrca			;51d1
	add a,d			;51d2
	and 00fh		;51d3   ; la octava
	ld d,a			;51d5
doble_desafina:		; El desafinado, con signo
	ld a,b			;51d6
	ld b,000h		;51d7
	bit 7,c		;51d9
	jr z,doble_toca		;51db   ; doble_toca: La segunda
	dec b			;51dd
doble_toca:		; La segunda
	ex de,hl			;51de
	add hl,bc			;51df
	ex de,hl			;51e0
	pop bc			;51e1
	push af			;51e2
	ld a,(hl)			;51e3
	and 00fh		;51e4
	ld c,a			;51e6
	call canal		;51e7   ; canal: Un canal: FM si tiene instrumento, PSG si no
	pop af			;51ea
	ld (ix+009h),a		;51eb   ; +0x09 instrumento de FM
	ret			;51ee
canal:		; Un canal: FM si tiene instrumento, PSG si no
	ld a,(ix+009h)		;51ef   ; +0x09 instrumento de FM
	and a			;51f2
	jp z,canal_psg		;51f3   ; canal_psg: Un canal del PSG
	bit 0,b		;51f6
	jp z,tambores		;51f8   ; tambores: El tambor de la voz, si suena ruido
	ld hl,07d17h		;51fb   ; 0x7D17 tonos de FM, byte bajo
	ld b,000h		;51fe
	add hl,bc			;5200
	ld c,009h		;5201
	ld a,d			;5203   ; sin periodo: apagado
	or e			;5204
	jr nz,canal_fm		;5205   ; canal_fm: Tono, tecla, instrumento y volumen
	add hl,bc			;5207
	ld (hl),000h		;5208
	add hl,bc			;520a
	ld (hl),01fh		;520b
	jp tambores		;520d   ; tambores: El tambor de la voz, si suena ruido
canal_fm:		; Tono, tecla, instrumento y volumen
	ld (hl),e			;5210
	add hl,bc			;5211
	ld a,(ix+00ah)		;5212   ; +0x0A octava o tambor
	and 020h		;5215   ; sostenida
	or d			;5217
	or 080h		;5218
	exx			;521a   ; al otro juego de registros: los avisos
	bit 2,e		;521b   ; ¿nota soltada?
	exx			;521d
	jr z,canal_tecla		;521e   ; canal_tecla: La tecla
	set 4,a		;5220
canal_tecla:		; La tecla
	ld (hl),a			;5222
	ld a,(07d02h)		;5223   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;5226   ; nota nueva
	jr z,canal_instrumento		;5228   ; canal_instrumento: El instrumento
	bit 6,a		;522a   ; nota nueva: hay que volver a pulsar
	jr z,canal_instrumento		;522c   ; canal_instrumento: El instrumento
	set 6,(hl)		;522e
canal_instrumento:		; El instrumento
	add hl,bc			;5230
canal_music:		; En MSX-MUSIC, los 15 de la ROM del chip o el propio
	ld a,(ix+009h)		;5231   ; +0x09 instrumento de FM
	ld b,a			;5234
	cp 010h		;5235
	jr c,canal_propio		;5237   ; canal_propio: De 16 en adelante, el propio
	sub a			;5239
canal_propio:		; De 16 en adelante, el propio
	rlca			;523a
	rlca			;523b
	rlca			;523c
	rlca			;523d
	ld c,a			;523e
	jr nz,canal_volumen		;523f   ; canal_volumen: El volumen va al reves
	ld a,(07d5bh)		;5241   ; 0x7D5B instrumento propio
	cp b			;5244   ; ¿es otro?
	jr z,canal_volumen		;5245   ; canal_volumen: El volumen va al reves
	ld a,b			;5247
	set 7,a		;5248
	ld (07d5bh),a		;524a   ; 0x7D5B instrumento propio
canal_volumen:		; El volumen va al reves
	ld a,(07d5fh)		;524d   ; 0x7D5F volumen de esta voz
	xor 00fh		;5250
	or c			;5252
	ld (hl),a			;5253

; ----------------------------------------------------------------------
; ===== TAMBORES DE FM =====
; ----------------------------------------------------------------------
tambores:		; El tambor de la voz, si suena ruido
	exx			;5254   ; al otro juego de registros: los avisos
	bit 1,d		;5255   ; ¿suena ruido?
	exx			;5257
	ret z			;5258
	ld a,(ix+00ah)		;5259   ; +0x0A octava o tambor
	and 007h		;525c
	cp 005h		;525e   ; cinco tambores; de 5 en adelante, el ruido del PSG
	ld b,000h		;5260
	jr c,tambor_fm		;5262   ; tambor_fm: Uno de los cinco
	sub 005h		;5264
	ld c,a			;5266
	ld a,e			;5267   ; ¿DE = 0?
	or d			;5268
	jr nz,tambor_ruido_psg		;5269   ; tambor_ruido_psg: Al ruido del PSG
	ld (07d5fh),a		;526b   ; 0x7D5F volumen de esta voz
	jp psg_sin_ruido		;526e   ; psg_sin_ruido: Cierra el ruido de su canal
tambor_ruido_psg:		; Al ruido del PSG
	ld de,00000h		;5271
	jp psg_con_ruido		;5274   ; psg_con_ruido: Abre el ruido
tambor_fm:		; Uno de los cinco
	ld c,a			;5277
	ld hl,052e5h		;5278
	add hl,bc			;527b
	ld a,e			;527c   ; ¿DE = 0?
	or d			;527d
	jr nz,tambor_pulsa		;527e   ; tambor_pulsa: Suena
	call tambor_quita		;5280   ; tambor_quita: Lo suelta
	ld e,00fh		;5283
	jp tambor_donde		;5285   ; tambor_donde: El registro y la mitad que le toca
tambor_quita:		; Lo suelta
	ld a,(hl)			;5288   ; el bit de ese tambor, a cero
	xor 0ffh		;5289
	ld b,a			;528b
	ld a,(07d44h)		;528c
	and b			;528f
	ld (07d44h),a		;5290
	ld (07d45h),a		;5293
	ret			;5296
tambor_pulsa:		; Suena
	exx			;5297   ; al otro juego de registros: los avisos
	bit 2,e		;5298   ; ¿nota soltada?
	exx			;529a
	jr nz,tambor_nuevo		;529b   ; tambor_nuevo: Y si es nota nueva, se vuelve a pulsar
	call tambor_quita		;529d   ; tambor_quita: Lo suelta
	jp tambor_volumen		;52a0   ; tambor_volumen: Su volumen, al reves
tambor_nuevo:		; Y si es nota nueva, se vuelve a pulsar
	ld a,(07d44h)		;52a3
	or (hl)			;52a6
	ld (07d44h),a		;52a7
	ld a,(07d02h)		;52aa   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,a		;52ad   ; nota nueva
	jr nz,tambor_volumen		;52af   ; tambor_volumen: Su volumen, al reves
	ld a,(07d45h)		;52b1
	or (hl)			;52b4
	ld (07d45h),a		;52b5
tambor_volumen:		; Su volumen, al reves
	ld a,(07d5fh)		;52b8   ; 0x7D5F volumen de esta voz
	xor 00fh		;52bb
	ld e,a			;52bd
tambor_donde:		; El registro y la mitad que le toca
	ld hl,07d2fh		;52be
	ld a,c			;52c1
	cp 003h		;52c2
	jr c,tambor_donde2		;52c4   ; tambor_donde2: Los otros
	inc hl			;52c6
tambor_donde2:		; Los otros
	cp 001h		;52c7
	jr c,tambor_mitad		;52c9   ; tambor_mitad: Mitad alta o baja
	inc hl			;52cb
	inc a			;52cc
tambor_mitad:		; Mitad alta o baja
	and 001h		;52cd
	jr nz,tambor_alta		;52cf   ; tambor_alta: La mitad alta
	ld a,(hl)			;52d1
	and 0f0h		;52d2
	or e			;52d4
	ld (hl),a			;52d5
	ret			;52d6
tambor_alta:		; La mitad alta
	ld a,(hl)			;52d7
	and 00fh		;52d8   ; la mitad baja se queda
	rlc e		;52da   ; a la mitad alta
	rlc e		;52dc
	rlc e		;52de
	rlc e		;52e0
	or e			;52e2
	ld (hl),a			;52e3   ; las dos mitades
	ret			;52e4

; ----------------------------------------------------------------------
; DATOS tambores_bits: El bit de cada tambor en el registro 0x0E
;   0x52e5..0x52ea  (5 bytes)
DATA_tambores_bits:
	defb 010h,008h,001h,002h,004h	; 52e5

; ======================================================================
; CODIGO 0x52ea..0x53b3  (201 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PSG =====
; ----------------------------------------------------------------------
canal_psg:		; Un canal del PSG
	ld a,e			;52ea   ; ¿DE = 0?
	or d			;52eb
	jr nz,canal_psg_52F9		;52ec
	exx			;52ee   ; al otro juego de registros: los avisos
	bit 2,d		;52ef   ; ¿sin tocar el volumen?
	exx			;52f1
	ret nz			;52f2
	ld (07d5fh),a		;52f3   ; 0x7D5F volumen de esta voz
	jp forma_mira		;52f6   ; forma_mira: ¿Suena con la envolvente propia del PSG?
canal_psg_52F9:
	ld a,(07d5fh)		;52f9   ; 0x7D5F volumen de esta voz
	and a			;52fc
	jr nz,forma_mira		;52fd   ; forma_mira: ¿Suena con la envolvente propia del PSG?
	exx			;52ff   ; al otro juego de registros: los avisos
	bit 2,d		;5300   ; ¿sin tocar el volumen?
	exx			;5302
	ret nz			;5303
forma_mira:		; ¿Suena con la envolvente propia del PSG?
	bit 4,a		;5304
	jp z,psg_tono		;5306   ; psg_tono: Con tono
	bit 2,(ix+00bh)		;5309   ; +0x0B avisos de la voz
	jr z,forma_espera		;530d   ; forma_espera: No le toca todavia
	ld a,(07d11h)		;530f   ; la forma que hay puesta
	xor (ix+002h)		;5312   ; +0x02 envolvente
	and 07fh		;5315
	jr nz,forma_otra		;5317   ; forma_otra: Es otra forma
	ld a,(07d12h)		;5319   ; 0x7D12 de que sonido es la forma
	cp (ix+014h)		;531c   ; de quien es
	ld a,(ix+002h)		;531f   ; +0x02 envolvente
	jr nz,forma_nueva		;5322   ; forma_nueva: Es otro sonido
	bit 7,a		;5324   ; si es la misma y ya la puso, no se repite
	jp nz,forma_pon		;5326   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
	ld hl,07d02h		;5329   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,(hl)		;532c
	jp nz,forma_pon		;532e   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
	jp psg_tono		;5331   ; psg_tono: Con tono
forma_otra:		; Es otra forma
	ld a,(ix+002h)		;5334   ; +0x02 envolvente
forma_nueva:		; Es otro sonido
	bit 7,a		;5337
	res 7,a		;5339
	jp nz,forma_pon		;533b   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
	ld hl,07d02h		;533e   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,(hl)		;5341
	jp nz,forma_pon		;5343   ; forma_pon: La forma y su rapidez, a la espera de ir al PSG
forma_espera:		; No le toca todavia
	set 1,(ix+00ch)		;5346   ; +0x0C mas avisos
	ret			;534a
forma_pon:		; La forma y su rapidez, a la espera de ir al PSG
	ld (07d0eh),a		;534b   ; 0x7D0E PSG, R13: la forma
	ld a,(ix+024h)		;534e   ; +0x24 periodo de la envolvente propia, byte bajo
	ld (07d0fh),a		;5351   ; 0x7D0F PSG, R11: rapidez de la envolvente, byte bajo
	ld a,(ix+025h)		;5354   ; +0x25 periodo de la envolvente propia, byte alto
	ld (07d10h),a		;5357   ; 0x7D10 PSG, R12: byte alto
	ld a,(ix+014h)		;535a   ; +0x14 que sonido es
	ld (07d12h),a		;535d   ; 0x7D12 de que sonido es la forma
psg_tono:		; Con tono
	bit 0,b		;5360
	jr nz,psg_ruido		;5362   ; psg_ruido: Con ruido
	ld de,00000h		;5364
psg_ruido:		; Con ruido
	bit 1,b		;5367
	ld b,000h		;5369
	jr nz,psg_con_ruido		;536b   ; psg_con_ruido: Abre el ruido
psg_sin_ruido:		; Cierra el ruido de su canal
	ld hl,053b6h		;536d
	add hl,bc			;5370
	ld a,(07d0ah)		;5371   ; 0x7D0A PSG, R7: mezclador
	or (hl)			;5374
	jp psg_pon		;5375   ; psg_pon: Mezclador, volumen y periodo del canal
psg_con_ruido:		; Abre el ruido
	ld a,(ix+01dh)		;5378   ; +0x1D tono de llegada, byte alto, o el ruido
	ld (07d09h),a		;537b   ; 0x7D09 PSG, R6: ruido
	ld hl,053b3h		;537e
	add hl,bc			;5381
	ld a,(07d0ah)		;5382   ; 0x7D0A PSG, R7: mezclador
	and (hl)			;5385
psg_pon:		; Mezclador, volumen y periodo del canal
	push af			;5386
	ld hl,07d0bh		;5387   ; 0x7D0B PSG, volumen de A
	add hl,bc			;538a
	ld a,(hl)			;538b
	and a			;538c
	ld a,(07d5fh)		;538d   ; 0x7D5F volumen de esta voz
	jr z,psg_periodo		;5390   ; psg_periodo: El periodo
	exx			;5392   ; ¿se guarda el volumen que tuviera?
	bit 3,d		;5393   ; ¿la nota es el ruido?
	exx			;5395
	jr z,psg_periodo		;5396   ; psg_periodo: El periodo
	exx			;5398   ; al otro juego de registros: los avisos
	bit 2,d		;5399   ; ¿sin tocar el volumen?
	exx			;539b
	jr z,psg_periodo		;539c   ; psg_periodo: El periodo
	ld (hl),a			;539e
	pop af			;539f
	ld (07d0ah),a		;53a0   ; 0x7D0A PSG, R7: mezclador
	ret			;53a3
psg_periodo:		; El periodo
	ld (hl),a			;53a4
	ld hl,07d03h		;53a5   ; 0x7D03 registros del PSG
	sla c		;53a8   ; x2
	add hl,bc			;53aa
	ld (hl),e			;53ab
	inc hl			;53ac
	ld (hl),d			;53ad
	pop af			;53ae
	ld (07d0ah),a		;53af   ; 0x7D0A PSG, R7: mezclador
	ret			;53b2

; ----------------------------------------------------------------------
; DATOS psg_bits: Los bits del mezclador: tres para abrir y tres para cerrar
;   0x53b3..0x53b9  (6 bytes)
DATA_psg_bits:
	defb 0f7h,0efh,0dfh,008h,010h,020h	; 53b3

; ======================================================================
; CODIGO 0x53b9..0x54f1  (312 bytes)
; ======================================================================



; ----------------------------------------------------------------------
; ===== PREPARAR LOS CHIPS =====
; ----------------------------------------------------------------------
prepara:		; Apunta que chip hay y lo deja en su sitio
	ld (07d5dh),a		;53b9   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;53bc
	jp z,prepara_fin		;53bd   ; prepara_fin: Sin instrumento propio ni nota nueva
	ld b,009h		;53c0
	bit 6,a		;53c2   ; sin tambores no hace falta su tono
	call z,prepara_53C9		;53c4
	jr prepara_vol_53F6		;53c7
prepara_53C9:
	ld hl,0579ah		;53c9   ; los tonos de los tambores
	ld bc,0067ch		;53cc
prepara_tono:		; Registro y valor
	ld a,(hl)			;53cf
	inc hl			;53d0
	out (c),a		;53d1
	inc c			;53d3
	ld a,(hl)			;53d4
	out (c),a		;53d5
	inc hl			;53d7
	dec c			;53d8
	call espera_chip		;53d9   ; espera_chip: Una espera entre escrituras al chip
	djnz prepara_tono		;53dc   ; prepara_tono: Registro y valor
prepara_music:		; Los volumenes de los tambores del MSX-MUSIC, a cero
	ld bc,00336h		;53de
	ld hl,07d58h		;53e1
prepara_vol:		; Uno
	ld a,c			;53e4
	out (07ch),a		;53e5   ; registro del MSX-MUSIC
	ld a,0ffh		;53e7
	out (07dh),a		;53e9   ; su valor
	ld (hl),a			;53eb
	inc c			;53ec
	inc hl			;53ed
	call espera_chip		;53ee   ; espera_chip: Una espera entre escrituras al chip
	djnz prepara_vol		;53f1   ; prepara_vol: Uno
	ld b,006h		;53f3
	ret			;53f5
prepara_vol_53F6:
	call prepara_vol_tres		;53f6
	jr prepara_fin		;53f9
prepara_vol_tres:		; Los tres registros de volumen de los tambores, desde el 0x10
	ld c,010h		;53fb
prepara_vol_53FD:
	ld de,07d46h		;53fd
	ld hl,07d4fh		;5400
prepara_vol_5403:
	ld a,c			;5403
prepara_vol_5404:
	out (07ch),a		;5404   ; registro del MSX-MUSIC
	sub a			;5406
	out (07dh),a		;5407   ; su valor
prepara_copia:		; Y su copia
	ld (de),a			;5409
	ld (hl),0ffh		;540a
	inc de			;540c
	inc hl			;540d
	inc c			;540e
	call espera_corta		;540f   ; espera_corta: Solo la llamada y el `ret`
	djnz prepara_vol_5403		;5412
	ret			;5414
prepara_fin:		; Sin instrumento propio ni nota nueva
	sub a			;5415
	ld (07d5bh),a		;5416   ; 0x7D5B instrumento propio
	sub a			;5419
	ld (07d02h),a		;541a   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ld (07d11h),a		;541d   ; 0x7D11 la forma puesta en el PSG
	dec a			;5420
	ld (07d0ch),a		;5421

; ----------------------------------------------------------------------
; ===== PARAR, PAUSAR Y TOCAR =====
; ----------------------------------------------------------------------
calla_todo:		; Las trece voces paradas y los chips callados
	push ix		;5424
	ld ix,07d60h		;5426   ; la primera voz
	ld de,00028h		;542a
	ld b,00ah		;542d
	sub a			;542f
calla_voz:		; Una voz
	ld (ix+000h),a		;5430   ; +0x00 que suena
	add ix,de		;5433
	djnz calla_voz		;5435   ; calla_voz: Una voz
	pop ix		;5437
	ld a,(07d02h)		;5439   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	res 5,a		;543c   ; ya no: hay fundido
	ld (07d02h),a		;543e   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ld a,00fh		;5441
	ld (07d16h),a		;5443   ; 0x7D16 volumen general
calla_voz_5446:
	di			;5446
	call calla_chips		;5447   ; calla_chips: Mezclador cerrado y volumenes a cero
	call a_los_chips		;544a
	ld a,(07d5dh)		;544d   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	ret			;5450
pide:		; Toca el sonido A sin tocar los registros de quien llama
	push bc			;5451
	push de			;5452
	push hl			;5453   ; lo guarda todo
	push ix		;5454
	di			;5456   ; sin interrupciones mientras reparte
	call pon_sonido		;5457   ; pon_sonido: Reparte las voces del sonido A
	ei			;545a
	pop ix		;545b
	pop hl			;545d
	pop de			;545e
	pop bc			;545f
	ret			;5460

; ----------------------------------------------------------------------
; ===== FUNDIDO =====
; ----------------------------------------------------------------------
funde:		; Fundido de B voces desde la 0, con rapidez A, hasta C; con el bit 7, hacia arriba
	di			;5461
	push de			;5462
	push hl			;5463
	push ix		;5464
	ld (07d13h),a		;5466   ; 0x7D13 cada cuantos cuadros baja el volumen general
	sub a			;5469
	ld (07d14h),a		;546a   ; 0x7D14 cuenta del volumen general
	ld ix,07d60h		;546d   ; la primera voz
funde_5471:
	ld e,a			;5471
	ld a,(ix+000h)		;5472   ; +0x00 que suena
	and a			;5475
	ld a,e			;5476
	jr z,funde_5480		;5477
	or (ix+00bh)		;5479   ; las que suenan
	set 3,(ix+00bh)		;547c   ; +0x0B avisos de la voz
funde_5480:
	ld de,00028h		;5480   ; 0x28 bytes por ficha
	add ix,de		;5483
	djnz funde_5471		;5485
	pop ix		;5487
	push af			;5489
	ld hl,07d02h		;548a   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	bit 7,c		;548d
	res 7,c		;548f
	jr nz,funde_arriba		;5491   ; funde_arriba: Hacia arriba
	res 4,(hl)		;5493   ; ya no: fundido hacia arriba
	ld a,c			;5495
	ld (07d15h),a		;5496   ; 0x7D15 volumen general al que va
	ld c,000h		;5499
	jr funde_pon		;549b   ; funde_pon: En marcha; si ya habia otro, desde donde iba
funde_arriba:		; Hacia arriba
	set 4,(hl)		;549d   ; fundido hacia arriba
	ld a,c			;549f
	ld (07d15h),a		;54a0   ; 0x7D15 volumen general al que va
	ld c,00fh		;54a3
funde_pon:		; En marcha; si ya habia otro, desde donde iba
	pop af			;54a5
	bit 5,(hl)		;54a6   ; hay fundido
	set 5,(hl)		;54a8   ; hay fundido
	jr z,funde_pon_54B0		;54aa
	bit 3,a		;54ac
	jr nz,funde_pon_54B4		;54ae
funde_pon_54B0:
	ld a,c			;54b0
	ld (07d16h),a		;54b1   ; 0x7D16 volumen general
funde_pon_54B4:
	pop hl			;54b4
	pop de			;54b5
	ei			;54b6
	ret			;54b7
sonido_elige:		; 0 pausa, 1 sigue, 2 borra el aviso, y lo demas lo lee
	and a			;54b8
	jr nz,sigue_sonido3_54C5		;54b9
pausa_sonido:		; Pide pausa
	ld a,003h		;54bb
pausa_pon:		; La apunta
	ld (07d02h),a		;54bd   ; 0x7D02 avisos del motor: 0 pedir pausa, 1 en pausa, 2 dentro, 4 y 5 fundido, 6 y 7 nota nueva
	ret			;54c0
sigue_sonido3:		; Quita la pausa
	ld a,001h		;54c1
	jr pausa_pon		;54c3   ; pausa_pon: La apunta
sigue_sonido3_54C5:
	cp 001h		;54c5
	jr z,sigue_sonido3		;54c7   ; sigue_sonido3: Quita la pausa
	cp 002h		;54c9
	jr nz,lee_aviso		;54cb   ; lee_aviso: El aviso del sonido, y lo borra
	sub a			;54cd
	ld (07d00h),a		;54ce   ; 0x7D00 aviso del sonido, para el BASIC
	ret			;54d1
lee_aviso:		; El aviso del sonido, y lo borra
	di			;54d2
	ld a,(07d00h)		;54d3   ; 0x7D00 aviso del sonido, para el BASIC
	push af			;54d6
	sub a			;54d7
	ld (07d00h),a		;54d8   ; 0x7D00 aviso del sonido, para el BASIC
	pop af			;54db
	ei			;54dc
	ret			;54dd

; ----------------------------------------------------------------------
; ===== PONER EN MARCHA UN SONIDO =====
; ----------------------------------------------------------------------
pon_sonido:		; Reparte las voces del sonido A
	ld c,a			;54de
	add a,a			;54df   ; x2
	ld e,a			;54e0
	ld d,000h		;54e1
	ld hl,05a14h		;54e3   ; la tabla de los sonidos
	add hl,de			;54e6
	ld e,(hl)			;54e7
	inc hl			;54e8
	ld d,(hl)			;54e9
	ex de,hl			;54ea
	ld a,(hl)			;54eb
	inc hl			;54ec
	and a			;54ed
	jr nz,$+48		;54ee   ; si empieza por 0, lo que sigue es codigo
	jp (hl)			;54f0

; ----------------------------------------------------------------------
; DATOS para_sonido3: Codigo al que nadie salta: para la voz de un sonido si
;   aun es suya
;   0x54f1..0x551e  (45 bytes)
DATA_para_sonido3:
	defb 0e1h,07eh,087h,05fh,016h,000h,023h,0e5h,021h,0bch,055h,019h,05eh,023h,056h,0d5h	; 54f1  .~._..#.!.U.^#V.
	defb 0ddh,0e1h,0ddh,07eh,011h,0feh,0ffh,020h,010h,0ddh,07eh,014h,0b9h,020h,00ah,0ddh	; 5501  ...~... ..~.. ..
	defb 07eh,000h,0a7h,028h,004h,0ddh,036h,000h,001h,0e1h,07eh,023h,0a7h	; 5511  ~..(..6...~#.

; ======================================================================
; CODIGO 0x551e..0x55bc  (158 bytes)
; ======================================================================


pon_reparto:		; Cuantas voces; con el bit 7, hay dos versiones
	ld b,a			;551e
	jp p,pon_voz		;551f   ; pon_voz: En que ficha va
	ld a,(07d5dh)		;5522   ; sin FM...
	and a			;5525
	jp p,pon_psg		;5526   ; pon_psg: La direccion de la version del PSG
	inc hl			;5529
	jp pon_cuantas		;552a   ; pon_cuantas: Con el bit 7 sigue siendo FM: 11 bytes por voz
pon_psg:		; La direccion de la version del PSG
	ld a,(hl)			;552d   ; ...se va a la del PSG
	inc hl			;552e
	ld h,(hl)			;552f
	ld l,a			;5530
	ld b,(hl)			;5531
pon_cuantas:		; Con el bit 7 sigue siendo FM: 11 bytes por voz
	inc hl			;5532
	ld a,b			;5533
	and 07fh		;5534
	jp nz,pon_voz		;5536   ; pon_voz: En que ficha va
	jp (hl)			;5539   ; cero voces: codigo
pon_voz:		; En que ficha va
	ld a,(hl)			;553a
	inc hl			;553b
	push hl			;553c
	add a,a			;553d   ; x2
	ld e,a			;553e
	ld d,000h		;553f
	ld hl,055bch		;5541
	add hl,de			;5544
	ld e,(hl)			;5545
	inc hl			;5546
	ld d,(hl)			;5547
	pop hl			;5548
	ld a,(hl)			;5549
	and a			;554a
	jr z,pon_para		;554b   ; un 0: esa voz se para
	ld a,(de)			;554d
	bit 6,a		;554e   ; bit 6: esta voz no se deja quitar
	ret nz			;5550
	push de			;5551
	pop ix		;5552
	ld (ix+00ch),000h		;5554   ; +0x0C mas avisos
	and a			;5558
	jr z,pon_nueva		;5559   ; pon_nueva: De quien es
	ld a,c			;555b   ; ¿ya era de este sonido?
	cp (ix+014h)		;555c   ; +0x14 que sonido es
	jr nz,pon_nueva		;555f   ; pon_nueva: De quien es
	set 2,(ix+00ch)		;5561   ; se apunta que se repite
	jp pon_formato		;5565   ; pon_formato: 9 u 11 bytes
pon_nueva:		; De quien es
	ld (ix+014h),c		;5568   ; +0x14 que sonido es
pon_formato:		; 9 u 11 bytes
	ld a,(07d5dh)		;556b   ; 0x7D5D que chip hay: bit 7 FM, 5 MSX-AUDIO, 6 sin tambores
	and a			;556e
	jp m,pon_larga		;556f   ; pon_larga: Con instrumento y tambor
pon_corta:		; Sin instrumento: para el PSG
	ld (ix+009h),000h		;5572   ; +0x09 instrumento de FM
	ld (ix+00ah),000h		;5576   ; +0x0A octava o tambor
	ld c,009h		;557a
	jp pon_copia		;557c   ; pon_copia: Copia su cabecera
pon_larga:		; Con instrumento y tambor
	bit 7,b		;557f
	jr z,pon_corta		;5581   ; pon_corta: Sin instrumento: para el PSG
	ld c,00bh		;5583
pon_copia:		; Copia su cabecera
	ld a,b			;5585
	ld b,000h		;5586
	ldir		;5588
	ld b,a			;558a
	ld c,(ix+014h)		;558b   ; +0x14 que sonido es
	ld a,(ix+005h)		;558e   ; para que la primera nota salga en el primer cuadro
	cpl			;5591
	inc a			;5592
	ld (ix+00fh),a		;5593   ; +0x0F cuenta del tiempo
	sub a			;5596
	ld (ix+00bh),a		;5597   ; +0x0B avisos de la voz
	ld (ix+00dh),a		;559a   ; +0x0D cuadros que lleva la nota
	ld (ix+015h),a		;559d   ; +0x15 cuando se corta
	ld (ix+021h),a		;55a0   ; +0x21 desafina
	ld (ix+013h),a		;55a3   ; +0x13 la nota
	ld (ix+01ch),a		;55a6   ; +0x1C tono de llegada, byte bajo
	ld (ix+01dh),a		;55a9   ; +0x1D tono de llegada, byte alto, o el ruido
	inc a			;55ac
	ld (ix+00eh),a		;55ad   ; +0x0E cuadros de la nota
	jr pon_otra		;55b0   ; pon_otra: La voz siguiente
pon_para:		; Parada
	ld (de),a			;55b2
	inc hl			;55b3
pon_otra:		; La voz siguiente
	dec b			;55b4
	ld a,b			;55b5
	and 07fh		;55b6
	jp nz,pon_voz		;55b8   ; pon_voz: En que ficha va
	ret			;55bb

; ----------------------------------------------------------------------
; DATOS fichas_voz: Donde esta la ficha de cada voz
;   0x55bc..0x55d6  (26 bytes)
DATA_fichas_voz:
	defw 07d60h,07d88h,07db0h,07dd8h,07e00h,07e28h,07e50h	; 55bc
	defw 07e78h,07ea0h,07ec8h,07ef0h,07f18h,07f40h	; 55ca

; ----------------------------------------------------------------------
; DATOS notas_fm: Numero F y octava de las 96 notas del FM
;   0x55d6..0x5696  (192 bytes)
DATA_notas_fm:
	defw 07f68h,00101h,00110h,00120h,00131h,00143h,00157h,0016bh,00181h,00198h,001b0h,001cah	; 55d6
	defw 001e5h,00301h,00310h,00320h,00331h,00343h,00357h,0036bh,00381h,00398h,003b0h,003cah	; 55ee
	defw 003e5h,00501h,00510h,00520h,00531h,00543h,00557h,0056bh,00581h,00598h,005b0h,005cah	; 5606
	defw 005e5h,00701h,00710h,00720h,00731h,00743h,00757h,0076bh,00781h,00798h,007b0h,007cah	; 561e
	defw 007e5h,00901h,00910h,00920h,00931h,00943h,00957h,0096bh,00981h,00998h,009b0h,009cah	; 5636
	defw 009e5h,00b01h,00b10h,00b20h,00b31h,00b43h,00b57h,00b6bh,00b81h,00b98h,00bb0h,00bcah	; 564e
	defw 00be5h,00d01h,00d10h,00d20h,00d31h,00d43h,00d57h,00d6bh,00d81h,00d98h,00db0h,00dcah	; 5666
	defw 00de5h,00f01h,00f10h,00f20h,00f31h,00f43h,00f57h,00f6bh,00f81h,00f98h,00fb0h,00fcah	; 567e

; ----------------------------------------------------------------------
; DATOS notas_psg: Periodo de las 121 notas del PSG
;   0x5696..0x5788  (242 bytes)
DATA_notas_psg:
	defw 00fe5h,00ffch,00f1ch,00e40h,00d74h,00cb4h,00bfch,00b50h,00aach,00a14h,00984h,008fch	; 5696
	defw 00878h,007feh,0078eh,00720h,006bah,0065ah,005feh,005a8h,00556h,0050ah,004c2h,0047eh	; 56ae
	defw 0043ch,003ffh,003c7h,00390h,0035dh,0032dh,002ffh,002d4h,002abh,00285h,00261h,0023fh	; 56c6
	defw 0021eh,001ffh,001e3h,001c8h,001aeh,00196h,0017fh,0016ah,00155h,00142h,00130h,0011fh	; 56de
	defw 0010fh,000ffh,000f1h,000e4h,000d7h,000cbh,000bfh,000b5h,000aah,000a1h,00098h,0008fh	; 56f6
	defw 00087h,0007fh,00078h,00072h,0006bh,00065h,0005fh,0005ah,00055h,00050h,0004ch,00047h	; 570e
	defw 00043h,0003fh,0003ch,00039h,00035h,00032h,0002fh,0002dh,0002ah,00028h,00026h,00023h	; 5726
	defw 00021h,0001fh,0001eh,0001ch,0001ah,00019h,00017h,00016h,00015h,00014h,00013h,00011h	; 573e
	defw 00010h,0000fh,0000fh,0000eh,0000dh,0000ch,0000bh,0000bh,0000ah,0000ah,00009h,00008h	; 5756
	defw 00008h,00007h,00007h,00007h,00006h,00006h,00005h,00005h,00005h,00005h,00004h,00004h	; 576e
	defw 00004h	; 5786

; ----------------------------------------------------------------------
; DATOS apaga_todo: Dos trozos de codigo a los que nadie salta: apagar el
;   sonido a ritmo fijo, hasta cero o hasta el volumen 15
;   0x5788..0x579a  (18 bytes)
DATA_apaga_todo:
	defb 006h,009h,03eh,020h,00eh,080h,0c3h,061h,054h,006h,009h,03eh,020h,00eh,00fh,0c3h	; 5788  ..> ...aT..> ...
	defb 061h,054h	; 5798

; ----------------------------------------------------------------------
; DATOS prepara_music_datos: Tonos y volumenes de los tambores del MSX-MUSIC:
;   registro y valor
;   0x579a..0x57a6  (12 bytes)
DATA_prepara_music_datos:
	defb 016h,020h	; 579a
	defb 017h,050h	; 579c
	defb 018h,0c0h	; 579e
	defb 026h,005h	; 57a0
	defb 027h,000h	; 57a2
	defb 028h,001h	; 57a4

; ----------------------------------------------------------------------
; DATOS prepara_audio_datos: Los del MSX-AUDIO
;   0x57a6..0x57b2  (12 bytes)
DATA_prepara_audio_datos:
	defb 0a6h,080h	; 57a6
	defb 0a7h,060h	; 57a8
	defb 0a8h,013h	; 57aa
	defb 0b6h,000h	; 57ac
	defb 0b7h,000h	; 57ae
	defb 0b8h,010h	; 57b0

; ----------------------------------------------------------------------
; DATOS prepara_ops: Los seis operadores de los tambores del MSX-AUDIO:
;   registros 0x30, 0x50, 0x70 y 0x90
;   0x57b2..0x57ca  (24 bytes)
DATA_prepara_ops:
	defb 002h,03fh,0f8h,046h	; 57b2
	defb 00eh,03fh,0f8h,046h	; 57b6
	defb 00fh,03fh,0f8h,047h	; 57ba
	defb 008h,03fh,0f8h,046h	; 57be
	defb 000h,03fh,0f8h,046h	; 57c2
	defb 000h,03fh,0f8h,045h	; 57c6

; ----------------------------------------------------------------------
; DATOS instrumentos: 48 instrumentos de FM de 8 bytes, del 1 en adelante
;   0x57ca..0x594a  (384 bytes)
DATA_instrumentos:
	defb 061h,021h,014h,047h,0ffh,051h,024h,016h	; 57ca  a!.G.Q$.
	defb 003h,041h,05fh,047h,0f4h,0e4h,0d5h,032h	; 57d2  .A_G...2
	defb 003h,011h,064h,005h,0d3h,0b2h,0e1h,0f6h	; 57da  ..d.....
	defb 071h,071h,024h,005h,05ch,043h,018h,026h	; 57e2  qq$.\C.&
	defb 022h,021h,01dh,005h,099h,063h,004h,016h	; 57ea  "!...c..
	defb 031h,033h,008h,002h,07ah,052h,03fh,01ah	; 57f2  13..zR?.
	defb 061h,021h,01ch,007h,073h,072h,016h,007h	; 57fa  a!..sr..
	defb 023h,021h,065h,047h,0fah,061h,008h,006h	; 5802  #!eG.a..
	defb 061h,061h,01ah,046h,065h,072h,010h,009h	; 580a  aa.Fer..
	defb 061h,061h,04ch,007h,0e5h,094h,030h,016h	; 5812  aaL...0.
	defb 013h,002h,048h,041h,0f0h,0e4h,0f0h,0c4h	; 581a  ..HA....
	defb 0b9h,0d1h,026h,002h,0ffh,0f1h,030h,0e1h	; 5822  ..&...0.
	defb 051h,050h,04ah,005h,0f7h,0f5h,001h,033h	; 582a  QPJ....3
	defb 011h,011h,017h,004h,0c2h,0c1h,0f0h,051h	; 5832  .......Q
	defb 061h,045h,014h,002h,0e3h,0ddh,05ch,013h	; 583a  aE....\.
	defb 030h,030h,00bh,017h,0f0h,0e0h,002h,0ffh	; 5842  00......
	defb 000h,000h,005h,002h,0f0h,0e0h,002h,0ffh	; 584a  ........
	defb 043h,042h,000h,000h,0a0h,080h,0f0h,0f0h	; 5852  CB......
	defb 061h,020h,000h,004h,083h,0f0h,030h,0f5h	; 585a  a ....0.
	defb 061h,020h,000h,005h,083h,0f0h,030h,0f5h	; 5862  a ....0.
	defb 020h,061h,04ah,007h,0f7h,0f5h,001h,033h	; 586a   aJ....3
	defb 021h,025h,000h,005h,0d0h,0f2h,000h,005h	; 5872  !%......
	defb 005h,002h,080h,01dh,021h,0f0h,073h,03ah	; 587a  ....!.s:
	defb 030h,030h,00bh,017h,0f0h,0e0h,002h,0ffh	; 5882  00......
	defb 000h,000h,005h,002h,0f0h,0e0h,002h,0ffh	; 588a  ........
	defb 027h,020h,000h,003h,0fah,0f8h,0f0h,0ffh	; 5892  ' ......
	defb 000h,002h,000h,005h,0f0h,0f0h,0f0h,0fdh	; 589a  ........
	defb 040h,00fh,000h,007h,0f7h,0d4h,090h,044h	; 58a2  @......D
	defb 021h,000h,000h,005h,0f6h,0f0h,060h,0f1h	; 58aa  !.....`.
	defb 0a1h,000h,000h,005h,0ffh,030h,000h,0f1h	; 58b2  .....0..
	defb 020h,023h,000h,003h,0f7h,0f9h,040h,0ffh	; 58ba   #....@.
	defb 02fh,020h,000h,005h,0ffh,0ffh,000h,00fh	; 58c2  / ......
	defb 0a0h,028h,002h,005h,0ffh,0ffh,000h,00fh	; 58ca  .(......
	defb 030h,020h,000h,003h,0f8h,0f9h,0f0h,0ffh	; 58d2  0 ......
	defb 032h,020h,005h,004h,0c6h,0f6h,0f0h,0ffh	; 58da  2 ......
	defb 06fh,020h,00fh,015h,074h,0f0h,0f0h,0f4h	; 58e2  o ..t...
	defb 0a0h,000h,000h,006h,0f2h,0f1h,020h,0ffh	; 58ea  ...... .
	defb 0a0h,000h,000h,005h,0f2h,0f1h,010h,0ffh	; 58f2  ........
	defb 041h,021h,000h,004h,070h,060h,000h,0ffh	; 58fa  A!..p`..
	defb 060h,022h,006h,006h,020h,0f0h,000h,001h	; 5902  `".. ...
	defb 060h,020h,000h,004h,0f3h,0f2h,070h,063h	; 590a  ` ....pc
	defb 06ch,020h,000h,004h,0f3h,0f2h,070h,063h	; 5912  l ....pc
	defb 020h,026h,00fh,007h,0f3h,0f2h,070h,063h	; 591a   &....pc
	defb 000h,000h,006h,00ch,0f0h,0f0h,0f0h,0ffh	; 5922  ........
	defb 06ch,028h,000h,006h,0f5h,0f9h,025h,03fh	; 592a  l(....%?
	defb 0a1h,000h,008h,007h,0f6h,0f0h,020h,0f2h	; 5932  ...... .
	defb 024h,001h,0c0h,003h,0f8h,0f6h,020h,0f0h	; 593a  $..... .
	defb 000h,002h,000h,005h,0f0h,0f0h,0f0h,0fdh	; 5942  ........

; ----------------------------------------------------------------------
; DATOS tambores_psg: Los 7 tambores del PSG: instrumento, envolvente,
;   deslizado, ruido y nota
;   0x594a..0x5982  (56 bytes)
DATA_tambores_psg:
	defb 000h,002h,000h,044h,019h,000h,000h,000h	; 594a  ...D....
	defb 000h,00eh,000h,04fh,019h,000h,000h,000h	; 5952  ...O....
	defb 000h,00fh,000h,044h,019h,000h,000h,000h	; 595a  ...D....
	defb 000h,00eh,000h,04fh,019h,000h,000h,000h	; 5962  ...O....
	defb 000h,00eh,000h,044h,019h,000h,000h,000h	; 596a  ...D....
	defb 000h,002h,041h,0e1h,027h,000h,000h,000h	; 5972  ..A.'...
	defb 000h,002h,041h,0a0h,018h,000h,000h,000h	; 597a  ..A.....

; ----------------------------------------------------------------------
; DATOS tambores_fm: Los 7 del FM
;   0x5982..0x59ba  (56 bytes)
DATA_tambores_fm:
	defb 001h,000h,000h,041h,019h,000h,000h,000h	; 5982  ...A....
	defb 001h,000h,000h,040h,019h,000h,000h,000h	; 598a  ...@....
	defb 001h,00fh,000h,041h,019h,000h,000h,000h	; 5992  ...A....
	defb 001h,000h,000h,043h,019h,000h,000h,000h	; 599a  ...C....
	defb 001h,000h,000h,044h,019h,000h,000h,000h	; 59a2  ...D....
	defb 000h,002h,041h,0e1h,027h,000h,000h,000h	; 59aa  ..A.'...
	defb 000h,002h,041h,0a0h,018h,000h,000h,000h	; 59b2  ..A.....

; ======================================================================
; CODIGO 0x59ba..0x5a04  (74 bytes)
; ======================================================================


o_recuerda:		; 0xAA: acaba y vuelve a tocar la musica que habia antes
	ld a,(07d01h)		;59ba   ; 0x7D01 la musica que hay que recordar
	and a			;59bd   ; no habia ninguna
	jp z,o_acaba		;59be   ; o_acaba: 0x82: la voz se para
	ld b,(ix+014h)		;59c1   ; el sonido que acaba
	push bc			;59c4
	call pide		;59c5   ; toca el de antes
	pop bc			;59c8
	ld a,b			;59c9
	cp (ix+014h)		;59ca   ; si le ha quitado la voz, esta no se para
	jp z,o_acaba		;59cd   ; o_acaba: 0x82: la voz se para
	jp o_deja		;59d0   ; o_deja: Sale sin tocar mas esta voz
guarda_musica:		; La llama el propio sonido 0x0C al empezar: apunta que musica sonaba
	ld ix,07d60h		;59d3   ; la primera voz
	ld b,009h		;59d7
	ld de,00028h		;59d9
guarda_voz:		; Una voz
	ld a,(ix+000h)		;59dc   ; +0x00 que suena
	and a			;59df
	jr z,guarda_otra		;59e0   ; guarda_otra: La voz siguiente
	ld a,(ix+014h)		;59e2   ; +0x14 que sonido es
	cp 020h		;59e5   ; un ruido: no se guarda
	jr nc,guarda_sigue		;59e7   ; guarda_sigue: Y sigue leyendo el sonido por donde iba
	cp c			;59e9
	jr z,guarda_sigue		;59ea   ; el mismo sonido: tampoco
	push af			;59ec
	push bc			;59ed
	call calla_todo		;59ee   ; calla la musica
	pop bc			;59f1
	pop af			;59f2
	jr guarda_apunta		;59f3   ; guarda_apunta: 0 si no sonaba nada
guarda_otra:		; La voz siguiente
	add ix,de		;59f5
	djnz guarda_voz		;59f7   ; guarda_voz: Una voz
	sub a			;59f9
guarda_apunta:		; 0 si no sonaba nada
	ld (07d01h),a		;59fa   ; 0x7D01 la musica que hay que recordar
guarda_sigue:		; Y sigue leyendo el sonido por donde iba
	pop hl			;59fd
	ld a,(hl)			;59fe
	inc hl			;59ff
	and a			;5a00
	jp pon_reparto		;5a01   ; pon_reparto: Cuantas voces; con el bit 7, hay dos versiones

; ----------------------------------------------------------------------
; DATOS duraciones: Las duraciones de 0xE1 a 0xF0
;   0x5a04..0x5a14  (16 bytes)
DATA_duraciones:
	defb 001h,002h,003h,004h,006h,008h,00ch,010h,018h,020h,030h,009h,012h,01eh,024h,02ah	; 5a04  ......... 0...$*

; ----------------------------------------------------------------------
; DATOS sonidos: Los 53 sonidos, del 0x00 al 0x34. Los que no existen apuntan
;   a otro que si
;   0x5a14..0x5a7e  (106 bytes)
DATA_sonidos:
	defw 05cdch,05cdch,05cdch,05cdch,05cdch,0630eh,06f6bh,06f6bh	; 5a14
	defw 0717eh,0717eh,0751ah,0751ah,0751ah,0751ah,0751ah,0751ah	; 5a24
	defw 0751ah,0762ah,0762ah,0762ah,0762ah,0762ah,0762ah,0762ah	; 5a34
	defw 0762ah,0762ah,0762ah,0762ah,0762ah,0762ah,0762ah,0762ah	; 5a44
	defw 0762ah,076abh,076c9h,07718h,07769h,07788h,077afh,07809h	; 5a54
	defw 07844h,0788eh,078b7h,07914h,0794dh,0794dh,07984h,079e0h	; 5a64
	defw 07a5bh,07ad4h,07b08h,07b96h,07bf0h	; 5a74

; ----------------------------------------------------------------------
; DATOS vibratos: Donde empieza cada uno de los siete vibratos
;   0x5a7e..0x5a8c  (14 bytes)
DATA_vibratos:
	defw 05a8ch,05a95h,05aa2h,05aafh,05ac4h,05acdh,05ad5h	; 5a7e

; ----------------------------------------------------------------------
; DATOS vibratos_datos: Sus pasos
;   0x5a8c..0x5afe  (114 bytes)
DATA_vibratos_datos:
	defb 002h,001h,000h,0ffh,0feh,0ffh,000h,001h,082h,000h,000h,000h,001h,000h,000h,000h	; 5a8c  ................
	defb 000h,000h,0ffh,000h,000h,082h,000h,028h,000h,0d8h,0d8h,028h,032h,0ceh,0ceh,032h	; 5a9c  .......(...(2..2
	defb 032h,0ceh,082h,000h,005h,000h,0fbh,000h,0fbh,000h,005h,000h,005h,000h,0fbh,000h	; 5aac  2...............
	defb 0fbh,000h,005h,000h,005h,000h,0fbh,082h,004h,002h,000h,0feh,0fch,0feh,000h,001h	; 5abc  ................
	defb 082h,0ceh,0d8h,0e2h,0ech,0f6h,000h,000h,080h,000h,000h,000h,000h,000h,000h,000h	; 5acc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h,000h	; 5adc  ................
	defb 000h,000h,000h,000h,000h,000h,000h,000h,006h,003h,000h,0fdh,0fah,0fdh,000h,003h	; 5aec  ................
	defb 081h,008h	; 5afc

; ----------------------------------------------------------------------
; DATOS envolventes: Donde empieza cada una de las 16 envolventes
;   0x5afe..0x5b1e  (32 bytes)
DATA_envolventes:
	defw 05b1eh,05b4ch,05b57h,05b60h,05b88h,05b97h,05bbbh,05be6h	; 5afe
	defw 05bf3h,05c2eh,05c3bh,05c3eh,05c89h,05c94h,05cabh,05cb2h	; 5b0e

; ----------------------------------------------------------------------
; DATOS envolventes_datos: Sus volumenes, cuadro a cuadro
;   0x5b1e..0x5cdc  (446 bytes)
DATA_envolventes_datos:
	defb 000h,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh,00fh	; 5b1e  ................
	defb 00fh,00fh,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah	; 5b2e  ................
	defb 00ah,009h,009h,009h,009h,008h,008h,008h,007h,007h,005h,005h,000h,080h,00fh,00eh	; 5b3e  ................
	defb 00dh,00ch,00bh,00ah,008h,006h,004h,000h,080h,00fh,00dh,00bh,00ah,00ah,00ah,008h	; 5b4e  ................
	defb 000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh	; 5b5e  ................
	defb 00bh,00bh,00bh,00ah,00ah,00ah,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h	; 5b6e  ................
	defb 006h,006h,005h,005h,004h,004h,003h,003h,000h,080h,00dh,00eh,00fh,00fh,00eh,00eh	; 5b7e  ................
	defb 00dh,00dh,00ch,00ch,00bh,00ah,009h,008h,080h,000h,00fh,083h,00fh,00eh,00eh,00eh	; 5b8e  ................
	defb 00dh,00dh,00dh,00ch,00ch,00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h	; 5b9e  ................
	defb 008h,008h,008h,007h,007h,007h,005h,004h,003h,002h,001h,000h,080h,008h,00ch,00eh	; 5bae  ................
	defb 00fh,083h,00eh,00eh,00dh,00dh,00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah,00ah	; 5bbe  ................
	defb 009h,009h,009h,009h,009h,008h,008h,008h,008h,008h,007h,007h,007h,006h,006h,005h	; 5bce  ................
	defb 005h,004h,004h,003h,002h,001h,000h,080h,008h,00bh,00dh,00eh,00fh,00fh,00fh,00eh	; 5bde  ................
	defb 00dh,00ch,00bh,00ah,080h,00fh,00fh,00fh,00fh,00eh,00eh,00eh,00eh,00dh,00dh,00dh	; 5bee  ................
	defb 00dh,00dh,00ch,00ch,00ch,00ch,00ch,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00bh,00ah	; 5bfe  ................
	defb 00ah,00ah,00ah,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,009h,007h,007h,007h	; 5c0e  ................
	defb 007h,007h,005h,005h,005h,005h,005h,003h,003h,003h,002h,002h,002h,002h,000h,080h	; 5c1e  ................
	defb 00ah,00ch,00eh,00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00ch,080h,00fh,000h,080h	; 5c2e  ................
	defb 000h,00fh,00fh,00fh,00eh,00eh,00eh,00dh,00dh,00dh,00ch,00ch,00ch,00bh,00bh,00bh	; 5c3e  ................
	defb 00bh,00bh,00bh,00ah,00ah,00ah,000h,00ch,00ch,00bh,00bh,00ah,00ah,009h,009h,009h	; 5c4e  ................
	defb 008h,008h,008h,008h,008h,008h,008h,008h,007h,007h,007h,000h,009h,009h,009h,009h	; 5c5e  ................
	defb 009h,009h,009h,009h,008h,008h,008h,007h,007h,007h,006h,006h,006h,005h,005h,005h	; 5c6e  ................
	defb 004h,004h,004h,003h,003h,002h,002h,001h,001h,000h,080h,00fh,00fh,00fh,00eh,00eh	; 5c7e  ................
	defb 00dh,00ch,00bh,00ah,000h,080h,00fh,00fh,00eh,00eh,00dh,00dh,00ch,00ch,00ch,00bh	; 5c8e  ................
	defb 00bh,00bh,00ah,00ah,00ah,009h,008h,007h,006h,005h,004h,000h,080h,00ch,00bh,008h	; 5c9e  ................
	defb 006h,004h,000h,080h,00fh,00fh,00dh,00bh,009h,007h,00dh,083h,00eh,00eh,00dh,00dh	; 5cae  ................
	defb 00ch,00ch,00bh,00bh,00bh,00ah,00ah,00ah,00ah,00ah,009h,009h,009h,009h,009h,008h	; 5cbe  ................
	defb 008h,008h,008h,008h,007h,007h,007h,006h,006h,005h,005h,004h,004h,080h	; 5cce  ..............

; ----------------------------------------------------------------------
; DATOS son_00: Musica 0x00 (y del 0x01 al 0x04): la pelea
;   0x5cdc..0x630e  (1586 bytes)
DATA_son_00:
	defb 086h,027h,05dh,000h,001h,00ah,000h,000h,000h,073h,000h,048h,05dh,019h,000h,001h	; 5cdc  .']......s.H]...
	defb 001h,008h,000h,000h,000h,073h,001h,046h,05dh,019h,000h,002h,001h,008h,000h,000h	; 5cec  .....s.F].......
	defb 000h,073h,002h,091h,05fh,019h,000h,003h,001h,008h,000h,000h,000h,073h,003h,070h	; 5cfc  .s.._........s.p
	defb 060h,019h,000h,004h,001h,00bh,000h,000h,000h,073h,004h,071h,061h,00eh,000h,005h	; 5d0c  `........s.qa...
	defb 002h,00dh,000h,000h,000h,073h,005h,043h,062h,001h,001h,003h,000h,001h,00ah,000h	; 5d1c  .....s.Cb.......
	defb 000h,000h,073h,000h,048h,05dh,001h,001h,00ah,009h,000h,000h,073h,001h,070h,060h	; 5d2c  ..s.H]......s.p`
	defb 002h,002h,00bh,004h,000h,000h,073h,002h,043h,062h,000h,0e5h,08ch,000h,0e7h,035h	; 5d3c  ......s.Cb.....5
	defb 0e0h,060h,035h,038h,0e4h,037h,036h,035h,034h,033h,032h,031h,030h,02fh,02eh,02dh	; 5d4c  .`58.76543210/.-
	defb 02ch,02bh,02ah,029h,028h,027h,026h,025h,024h,023h,022h,021h,084h,053h,099h,020h	; 5d5c  ,+*)('&%$#"!.S. 
	defb 0e2h,050h,0e0h,02eh,084h,000h,099h,02eh,0e3h,030h,031h,033h,035h,036h,038h,03ah	; 5d6c  .P.......013568:
	defb 03ch,03ah,038h,03ah,03ch,03dh,03fh,0e5h,08dh,010h,00ah,084h,005h,099h,03fh,0e2h	; 5d7c  <:8:<=?.......?.
	defb 041h,0e4h,084h,000h,099h,041h,0e3h,081h,010h,087h,05dh,084h,005h,099h,03fh,0e2h	; 5d8c  A....A....]...?.
	defb 041h,0e4h,084h,000h,099h,08dh,010h,002h,044h,0e2h,041h,03fh,041h,044h,041h,046h	; 5d9c  A.......D.A?ADAF
	defb 041h,044h,041h,03fh,041h,044h,041h,046h,041h,044h,041h,03fh,041h,044h,041h,046h	; 5dac  ADA?ADAFADA?ADAF
	defb 041h,081h,010h,0a4h,05dh,044h,042h,041h,03fh,042h,041h,03fh,03dh,041h,03fh,03dh	; 5dbc  A...]DBA?BA?=A?=
	defb 03ch,03fh,03dh,03ch,03ah,03dh,03ch,03ah,038h,03ch,03ah,038h,036h,03ah,038h,036h	; 5dcc  <?=<:=<:8<:86:86
	defb 035h,038h,036h,035h,033h,036h,035h,033h,031h,035h,033h,031h,030h,033h,031h,030h	; 5ddc  5865365315310310
	defb 02eh,031h,030h,02eh,02ch,02eh,0e4h,030h,031h,033h,035h,036h,038h,03ah,03dh,0e0h	; 5dec  .10.,..013568:=.
	defb 010h,084h,005h,099h,03fh,0e3h,00fh,0e0h,02dh,084h,000h,099h,03fh,0e5h,041h,0e3h	; 5dfc  ....?...-...?.A.
	defb 046h,0e9h,044h,0e3h,042h,0e5h,041h,042h,0e3h,041h,03fh,03dh,041h,03fh,03dh,03ch	; 5e0c  F.D.B.AB.A?=A?=<
	defb 084h,005h,099h,02eh,0e5h,052h,0e0h,021h,084h,000h,099h,0a5h,088h,009h,046h,0e4h	; 5e1c  .....R.!......F.
	defb 04bh,050h,054h,050h,04bh,046h,0e0h,021h,04dh,0e2h,048h,044h,08ah,0feh,04dh,048h	; 5e2c  KPTPKF.!M.HD..MH
	defb 044h,08ah,0ffh,04dh,048h,044h,08ah,0ffh,04dh,048h,044h,0a5h,088h,001h,08ah,004h	; 5e3c  D..MHD..MHD.....
	defb 03dh,0e6h,03ch,03dh,03fh,03dh,03ch,03dh,03ch,03dh,041h,03fh,03dh,03dh,03ch,03dh	; 5e4c  =.<=?=<=<=A?==<=
	defb 03fh,03dh,03ch,03dh,03ch,03ah,039h,03ah,03ch,03dh,03ch,03dh,03fh,03dh,03ch,03dh	; 5e5c  ?=<=<:9:<=<=?=<=
	defb 03ch,03dh,041h,03fh,03dh,03dh,03ch,03dh,03fh,03dh,03ch,042h,0e3h,041h,03fh,03dh	; 5e6c  <=A?==<=?=<B.A?=
	defb 03ch,03ah,038h,036h,035h,0e9h,0a6h,08ah,002h,0a3h,00ah,08dh,010h,006h,03fh,0e2h	; 5e7c  <:865.........?.
	defb 041h,044h,041h,081h,010h,08ah,05eh,08dh,010h,006h,03fh,0e2h,041h,046h,041h,081h	; 5e8c  ADA...^...?.AFA.
	defb 010h,096h,05eh,03fh,041h,048h,041h,03fh,041h,048h,041h,03fh,041h,048h,041h,046h	; 5e9c  ..^?AHA?AHA?AHAF
	defb 046h,046h,048h,048h,048h,049h,049h,049h,04bh,04bh,04bh,04dh,04dh,04dh,04dh,0a6h	; 5eac  FFHHHIIIKKKMMMM.
	defb 083h,003h,0a5h,088h,006h,0a5h,083h,001h,04dh,0e0h,028h,083h,000h,0a3h,00eh,088h	; 5ebc  ........M.(.....
	defb 004h,022h,0e5h,022h,0e3h,022h,000h,02eh,02ch,02ah,022h,029h,02ah,027h,022h,022h	; 5ecc  ."."."..,*")*'""
	defb 02ah,027h,022h,022h,027h,029h,022h,022h,02ch,02ah,029h,022h,02eh,030h,02ah,022h	; 5edc  *'""')"",*)".0*"
	defb 02ch,029h,022h,022h,02eh,023h,02fh,024h,030h,025h,031h,026h,032h,027h,033h,028h	; 5eec  ,)"".#/$0%1&2'3(
	defb 034h,029h,022h,02ah,029h,022h,022h,027h,02ah,02ch,029h,022h,028h,025h,022h,022h	; 5efc  4)"*)""'*,)"(%""
	defb 02ch,029h,022h,028h,025h,028h,02ch,027h,022h,027h,02ah,025h,022h,022h,02ah,029h	; 5f0c  ,)"(%(,'"'*%""*)
	defb 022h,027h,022h,022h,02eh,02ch,022h,022h,02ch,02ah,022h,02ah,029h,022h,027h,022h	; 5f1c  "'"".,"",*"*)"'"
	defb 025h,024h,025h,022h,022h,02ah,029h,02eh,02ch,02ah,02ah,022h,02eh,0e2h,023h,02fh	; 5f2c  %$%""*).,**"..#/
	defb 024h,030h,025h,031h,026h,032h,022h,0e3h,02eh,021h,02dh,020h,02ch,01fh,02bh,01eh	; 5f3c  $0%1&2"..!- ,.+.
	defb 02ah,01dh,0e2h,029h,01ch,028h,01bh,027h,01ah,026h,019h,0a6h,08ah,0feh,0a3h,019h	; 5f4c  *..).(.'.&......
	defb 088h,000h,083h,006h,048h,0e6h,047h,046h,045h,044h,043h,042h,041h,040h,03fh,03eh	; 5f5c  ....H.GFEDCBA@?>
	defb 03dh,03ch,03bh,03ah,039h,038h,037h,083h,000h,04bh,0e2h,04ah,048h,047h,046h,044h	; 5f6c  =<;:987..K.JHGFD
	defb 04bh,04ah,048h,047h,046h,044h,04bh,04ah,048h,047h,046h,044h,042h,041h,03fh,03dh	; 5f7c  KJHGFDKJHGFDBA?=
	defb 03ch,03ah,080h,084h,05dh,08ch,000h,0e7h,000h,0e5h,031h,0e3h,000h,0e5h,030h,0e3h	; 5f8c  <:..].....1...0.
	defb 000h,0e5h,031h,0e3h,000h,0e5h,030h,0e3h,000h,0e5h,030h,000h,031h,0e3h,000h,0e5h	; 5f9c  ..1...0...0.1...
	defb 030h,0e3h,000h,0e5h,031h,0e3h,000h,0e5h,030h,0e3h,000h,0e5h,02eh,000h,031h,0e3h	; 5fac  0...1...0.....1.
	defb 000h,0e5h,030h,0e3h,000h,0e5h,031h,0e3h,000h,0e5h,030h,0e3h,000h,0e5h,030h,000h	; 5fbc  ..0...1...0...0.
	defb 031h,0e3h,000h,0e5h,030h,0e3h,000h,0e5h,02eh,0e9h,000h,0e7h,030h,000h,0ech,030h	; 5fcc  1...0.......0..0
	defb 0e5h,030h,0ech,000h,0e7h,030h,000h,029h,0e3h,02ch,030h,035h,000h,0e7h,030h,000h	; 5fdc  .0...0.).,05..0.
	defb 0ech,030h,0e5h,030h,0ech,000h,0e7h,030h,000h,0e3h,02bh,000h,02ch,000h,02dh,000h	; 5fec  .0.0...0..+.,.-.
	defb 02eh,08dh,010h,003h,000h,0e5h,031h,0e3h,000h,0e5h,030h,0e3h,000h,0e5h,031h,0e3h	; 5ffc  ......1...0...1.
	defb 000h,0e5h,030h,0e3h,000h,0e5h,030h,000h,031h,0e3h,000h,0e5h,030h,0e3h,000h,0e5h	; 600c  ..0...0.1...0...
	defb 031h,0e3h,000h,0e5h,030h,0e3h,000h,0e5h,02eh,081h,010h,000h,060h,000h,031h,0e3h	; 601c  1...0.......`.1.
	defb 000h,0e5h,030h,0e3h,000h,0e5h,031h,0e3h,000h,0e5h,030h,0e3h,000h,0e5h,030h,000h	; 602c  ..0...1...0...0.
	defb 031h,0e3h,000h,0e5h,030h,0e3h,000h,0e5h,02eh,0e9h,000h,0e7h,030h,000h,0ech,030h	; 603c  1...0.......0..0
	defb 0e5h,030h,0ech,000h,0e7h,030h,000h,029h,0e3h,02ch,030h,035h,000h,0e7h,030h,000h	; 604c  .0...0.).,05..0.
	defb 0ech,030h,0e5h,030h,0ech,000h,0e7h,030h,000h,0e3h,02bh,000h,02ch,000h,02dh,000h	; 605c  .0.0...0..+.,.-.
	defb 02eh,080h,0fdh,05fh,08ch,000h,0e7h,022h,0e3h,022h,02eh,022h,022h,02ch,022h,022h	; 606c  ..._..."."."",""
	defb 02eh,022h,022h,02ch,022h,022h,02ch,0e5h,022h,0e3h,022h,02eh,022h,022h,02ch,022h	; 607c  ."","",."."."","
	defb 022h,02eh,022h,022h,02ch,022h,022h,02ah,0e5h,022h,0e3h,022h,02eh,022h,022h,02ch	; 608c  "."",""*."."."",
	defb 022h,022h,02eh,022h,022h,02ch,022h,022h,02ch,0e5h,022h,0e3h,022h,02eh,022h,022h	; 609c  ""."","",.".".""
	defb 02ch,022h,022h,02ah,0e9h,01dh,0e3h,01dh,01dh,01dh,029h,0e7h,01dh,0e3h,01dh,01dh	; 60ac  ,""*......).....
	defb 02ch,0e5h,02ch,0ech,01dh,0e3h,01dh,01dh,01dh,029h,0e7h,01dh,0e3h,01dh,01dh,01fh	; 60bc  ,.,......)......
	defb 0e0h,00fh,01dh,0e3h,01dh,01dh,01dh,029h,0e7h,01dh,0e3h,01dh,01dh,02ch,0e5h,02ch	; 60cc  .......).....,.,
	defb 0ech,01dh,0e3h,01dh,01dh,01dh,029h,0e7h,01dh,0e3h,024h,01dh,025h,01dh,026h,01dh	; 60dc  ......)...$.%.&.
	defb 027h,08dh,010h,003h,022h,0e3h,022h,02eh,022h,022h,02ch,022h,022h,02eh,022h,022h	; 60ec  '..."."."","".""
	defb 02ch,022h,022h,02ch,0e5h,022h,0e3h,022h,02eh,022h,022h,02ch,022h,022h,02eh,022h	; 60fc  ,"",."."."",""."
	defb 022h,02ch,022h,022h,02ah,0e5h,081h,010h,0f0h,060h,022h,0e3h,022h,02eh,022h,022h	; 610c  ",""*....`".".""
	defb 02ch,022h,022h,02eh,022h,022h,02ch,022h,022h,02ch,0e5h,022h,0e3h,022h,02eh,022h	; 611c  ,""."","",."."."
	defb 022h,02ch,022h,022h,02ah,0e9h,01dh,0e3h,01dh,01dh,01dh,029h,0e7h,01dh,0e3h,01dh	; 612c  ",""*......)....
	defb 01dh,02ch,0e5h,02ch,0ech,01dh,0e3h,01dh,01dh,01dh,029h,0e7h,01dh,0e3h,01dh,01dh	; 613c  .,.,......).....
	defb 01fh,0e0h,00fh,01dh,0e3h,01dh,01dh,01dh,029h,0e7h,01dh,0e3h,01dh,01dh,02ch,0e5h	; 614c  ........).....,.
	defb 02ch,0ech,01dh,0e3h,01dh,01dh,01dh,029h,0e7h,01dh,0e3h,024h,01dh,025h,01dh,026h	; 615c  ,......)...$.%.&
	defb 01dh,027h,080h,0edh,060h,08ch,000h,0e7h,08dh,010h,003h,016h,0e3h,016h,016h,016h	; 616c  .'..`...........
	defb 016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,081h,010h,077h,061h	; 617c  ..............wa
	defb 016h,016h,016h,016h,016h,016h,01dh,01bh,016h,01bh,019h,016h,018h,016h,018h,014h	; 618c  ................
	defb 011h,011h,011h,011h,01dh,0e7h,011h,0e3h,011h,011h,01bh,0e5h,019h,0e3h,018h,016h	; 619c  ................
	defb 011h,011h,011h,011h,01dh,0e7h,016h,0e3h,018h,019h,018h,019h,01bh,019h,01bh,011h	; 61ac  ................
	defb 011h,011h,011h,01dh,0e7h,011h,0e3h,011h,011h,01bh,0e5h,019h,0e3h,018h,016h,011h	; 61bc  ................
	defb 011h,011h,011h,01dh,0e7h,011h,0e3h,018h,011h,019h,011h,01ah,011h,01bh,08dh,010h	; 61cc  ................
	defb 007h,016h,0e3h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h,016h	; 61dc  ................
	defb 016h,016h,081h,010h,0ddh,061h,016h,016h,016h,016h,016h,016h,01dh,01bh,016h,01bh	; 61ec  .....a..........
	defb 019h,016h,018h,016h,018h,014h,011h,011h,011h,011h,01dh,0e7h,011h,0e3h,011h,011h	; 61fc  ................
	defb 01bh,0e5h,019h,0e3h,018h,016h,011h,011h,011h,011h,01dh,0e7h,016h,0e3h,018h,019h	; 620c  ................
	defb 018h,019h,01bh,019h,01bh,011h,011h,011h,011h,01dh,0e7h,011h,0e3h,011h,011h,01bh	; 621c  ................
	defb 0e5h,019h,0e3h,018h,016h,011h,011h,011h,011h,01dh,0e7h,011h,0e3h,018h,011h,019h	; 622c  ................
	defb 011h,01ah,011h,01bh,080h,0dah,061h,0c1h,0e2h,0c1h,0c0h,0e0h,008h,08dh,010h,004h	; 623c  ......a.........
	defb 0c1h,0e5h,0c0h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0c0h,0e3h,0c1h,0e5h,0c1h,0e3h,0c0h	; 624c  ................
	defb 0e5h,081h,010h,04ch,062h,0c1h,0e3h,0c1h,0c1h,0c1h,0c0h,0e7h,0c1h,0e3h,0c1h,0c1h	; 625c  ...Lb...........
	defb 0c0h,0c1h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c1h,0c1h,0c0h,0e7h,0c0h,0e3h,0c1h,0c0h	; 626c  ................
	defb 0c1h,0c1h,0c1h,0c1h,0c0h,0c1h,0c1h,0c1h,0c1h,0c0h,0e7h,0c1h,0e3h,0c1h,0c1h,0c0h	; 627c  ................
	defb 0c1h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c1h,0c1h,0c0h,0e7h,0c0h,0e3h,0c1h,0c0h,0c1h	; 628c  ................
	defb 0c0h,0c0h,0c0h,0c0h,08dh,010h,007h,0c1h,0e5h,0c0h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 629c  ................
	defb 0c0h,0e3h,0c1h,0e5h,0c1h,0e3h,0c0h,0e5h,081h,010h,0a3h,062h,0c1h,0c0h,0c1h,0e3h	; 62ac  ...........b....
	defb 0c1h,0c0h,0e5h,0c0h,0e2h,0c0h,0c1h,0c1h,0c0h,0c0h,0c1h,0c1h,0c0h,0c0h,0c1h,0c1h	; 62bc  ................
	defb 0c1h,0e3h,0c1h,0c1h,0c1h,0c0h,0e7h,0c1h,0e3h,0c1h,0c1h,0c0h,0c1h,0c1h,0c0h,0e5h	; 62cc  ................
	defb 0c1h,0e3h,0c1h,0c1h,0c1h,0c0h,0e7h,0c0h,0e3h,0c1h,0c0h,0c1h,0c1h,0c1h,0c1h,0c0h	; 62dc  ................
	defb 0c1h,0c1h,0c1h,0c1h,0c0h,0e7h,0c1h,0e3h,0c1h,0c1h,0c0h,0c1h,0c1h,0c0h,0e5h,0c1h	; 62ec  ................
	defb 0e3h,0c1h,0c1h,0c1h,0c0h,0e7h,0c0h,0e3h,0c1h,0c0h,0c1h,0c0h,0c0h,0c0h,0c0h,080h	; 62fc  ................
	defb 0a0h,062h	; 630c

; ----------------------------------------------------------------------
; DATOS son_05: Musica 0x05: la transformacion, y la furia
;   0x630e..0x6f6b  (3165 bytes)
DATA_son_05:
	defb 086h,059h,063h,000h,001h,00dh,000h,000h,000h,073h,000h,07ah,063h,00ah,000h,001h	; 630e  .Yc......s.zc...
	defb 001h,00ch,000h,000h,000h,073h,001h,078h,063h,00ah,000h,002h,001h,009h,000h,000h	; 631e  .....s.xc.......
	defb 000h,073h,002h,09bh,065h,019h,000h,003h,001h,009h,000h,000h,000h,073h,003h,012h	; 632e  .s..e........s..
	defb 068h,019h,000h,004h,001h,00ch,009h,000h,000h,073h,004h,08dh,06ah,00eh,000h,005h	; 633e  h........s..j...
	defb 002h,00dh,000h,000h,000h,073h,005h,07ch,06ch,001h,001h,003h,000h,001h,00bh,000h	; 634e  .....s.|l.......
	defb 002h,000h,073h,000h,07ah,063h,001h,001h,00ah,006h,000h,000h,073h,001h,012h,068h	; 635e  ..s.zc......s..h
	defb 002h,002h,00bh,001h,000h,000h,073h,002h,07ch,06ch,000h,0e7h,084h,005h,099h,025h	; 636e  ......s.|l.....%
	defb 0e4h,03ah,0e0h,0bch,084h,000h,099h,084h,005h,099h,025h,0e4h,03ah,0e0h,0bch,084h	; 637e  .:........%.:...
	defb 000h,099h,084h,005h,099h,03ah,0e5h,025h,0e0h,02ah,084h,000h,099h,0a2h,0a4h,063h	; 638e  .....:.%.*.....c
	defb 0a7h,001h,08ah,0f6h,0a3h,007h,08ah,0ffh,02eh,0e3h,02eh,02eh,02eh,000h,0e0h,009h	; 639e  ................
	defb 031h,0e5h,030h,0e3h,031h,0e5h,033h,0ech,031h,0e3h,035h,0e0h,030h,02eh,0e3h,02eh	; 63ae  1.0.1.3.1.5.0...
	defb 02eh,02eh,000h,0e0h,009h,031h,0e5h,030h,0e3h,031h,0e5h,033h,0ech,031h,0e3h,035h	; 63be  .....1.0.1.3.1.5
	defb 0e0h,030h,033h,0e3h,033h,033h,000h,033h,033h,031h,030h,0e0h,01bh,031h,0e3h,031h	; 63ce  .03.33.3310..1.1
	defb 031h,031h,031h,031h,030h,02eh,0e0h,01bh,030h,0e3h,030h,030h,030h,030h,02eh,0e5h	; 63de  11110...0.0000..
	defb 02dh,0e3h,000h,0e7h,02dh,0e4h,02eh,030h,0a2h,001h,064h,0a7h,001h,08ah,00ah,0a3h	; 63ee  -...-..0..d.....
	defb 00ah,08ah,001h,084h,005h,099h,02eh,0e4h,03ah,0e0h,0bch,084h,000h,099h,0a2h,017h	; 63fe  ........:.......
	defb 064h,0a7h,001h,08ah,0f6h,0a3h,007h,08ah,0ffh,031h,0e3h,031h,031h,031h,0e7h,000h	; 640e  d........1.111..
	defb 0e3h,035h,035h,035h,035h,0e7h,000h,0e3h,02eh,02eh,02eh,02eh,0e7h,000h,0e3h,031h	; 641e  .5555..........1
	defb 0e5h,031h,0e3h,031h,0e7h,000h,0e3h,02eh,030h,030h,030h,02eh,030h,030h,030h,02eh	; 642e  .1.1....000.000.
	defb 030h,030h,030h,031h,0e5h,030h,0e3h,035h,0e0h,033h,033h,0e5h,033h,033h,033h,036h	; 643e  0001.0.5.33.3336
	defb 0e3h,036h,036h,035h,0e0h,00fh,03ah,0e5h,03ah,03ah,03ah,03dh,0e7h,041h,03fh,0e5h	; 644e  .665..:.:::=.A?.
	defb 04bh,04bh,049h,03ch,000h,03dh,03ch,03ah,0ebh,0a3h,019h,0a6h,08ah,0ffh,038h,0e2h	; 645e  KKI<.=<:......8.
	defb 035h,031h,02ch,031h,035h,038h,035h,031h,02ch,031h,035h,038h,035h,031h,02ch,031h	; 646e  51,15851,15851,1
	defb 035h,038h,035h,031h,02ch,031h,035h,035h,0e2h,036h,035h,036h,033h,035h,033h,035h	; 647e  5851,155.6563535
	defb 031h,0e1h,033h,031h,033h,030h,031h,030h,031h,02eh,0e5h,030h,031h,035h,038h,0e2h	; 648e  1.3130101..0158.
	defb 035h,031h,02ch,031h,035h,038h,035h,031h,02ch,031h,035h,038h,035h,031h,02ch,031h	; 649e  51,15851,15851,1
	defb 035h,038h,035h,031h,02ch,031h,035h,035h,0e2h,036h,035h,036h,033h,035h,033h,035h	; 64ae  5851,155.6563535
	defb 031h,0e1h,033h,031h,033h,030h,031h,030h,031h,02eh,0e5h,030h,031h,035h,033h,0edh	; 64be  1.3130101..0153.
	defb 031h,0e2h,033h,031h,030h,0e9h,031h,0edh,030h,0e2h,031h,030h,02eh,0e9h,030h,0e3h	; 64ce  1.310.1.0.10..0.
	defb 02eh,02dh,02eh,031h,02eh,02dh,02eh,033h,02eh,02dh,02eh,031h,02eh,02dh,02eh,033h	; 64de  .-.1.-.3.-.1.-.3
	defb 0e2h,035h,033h,035h,033h,035h,033h,035h,030h,031h,030h,031h,030h,031h,030h,031h	; 64ee  .535353501010101
	defb 0e1h,02eh,030h,02eh,030h,02eh,030h,02eh,030h,02dh,02eh,02dh,02eh,02dh,02eh,02dh	; 64fe  ..0.0.0.0-.-.-.-
	defb 02eh,02dh,036h,0edh,035h,0e2h,036h,035h,033h,0e9h,038h,0edh,036h,0e2h,038h,036h	; 650e  .-6.5.653.8.6.86
	defb 035h,0e9h,030h,0e5h,031h,033h,035h,036h,035h,033h,02dh,0a2h,030h,065h,0a7h,001h	; 651e  5.0.135653-.0e..
	defb 08ah,00ah,02eh,0ebh,0a2h,03dh,065h,0a7h,001h,08ah,0f6h,0a3h,007h,08ah,001h,031h	; 652e  .....=e........1
	defb 0e3h,031h,031h,031h,0e7h,000h,0e3h,035h,035h,035h,035h,0e7h,000h,0e3h,02eh,02eh	; 653e  .111...5555.....
	defb 02eh,02eh,0e7h,000h,0e3h,031h,0e5h,031h,0e3h,031h,0e7h,000h,0e3h,02eh,030h,030h	; 654e  .....1.1.1....00
	defb 030h,02eh,030h,030h,030h,02eh,030h,030h,030h,031h,0e5h,030h,0e3h,035h,0e0h,033h	; 655e  0.000.0001.0.5.3
	defb 033h,0e5h,033h,033h,033h,036h,0e3h,036h,036h,035h,0e0h,00fh,03ah,0e5h,03ah,03ah	; 656e  3.3336.665..:.::
	defb 03ah,03dh,0e7h,041h,03fh,0e5h,03fh,03fh,03dh,03ch,000h,03dh,03ch,03ah,0ebh,0a2h	; 657e  :=.A?.??=<.=<:..
	defb 098h,065h,0a7h,001h,08ah,00ah,0a3h,00ah,08ah,001h,080h,07ah,063h,029h,0e3h,029h	; 658e  .e.........zc).)
	defb 02eh,000h,02ch,000h,02eh,000h,030h,000h,02eh,0e5h,02ch,0e3h,02eh,02ch,029h,0e0h	; 659e  ..,...0...,..,).
	defb 006h,029h,0e3h,02eh,000h,02ch,000h,02eh,000h,030h,0e7h,031h,0ech,029h,0e0h,006h	; 65ae  .)...,...0.1.)..
	defb 029h,0e3h,02eh,000h,02ch,000h,02eh,000h,030h,000h,02eh,0e5h,02ch,0e3h,02eh,02ch	; 65be  )...,...0...,..,
	defb 029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h,02eh,000h,031h,033h,031h,030h,031h	; 65ce  )..)...,...13101
	defb 030h,02eh,029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h,02eh,000h,030h,000h,02eh	; 65de  0.)..)...,...0..
	defb 0e5h,02ch,0e3h,02eh,02ch,029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h,02eh,000h	; 65ee  .,..,)..)...,...
	defb 030h,0e7h,031h,0ech,029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h,02eh,000h,030h	; 65fe  0.1.)..)...,...0
	defb 000h,02eh,0e5h,02ch,0e3h,02eh,02ch,029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h	; 660e  ...,..,)..)...,.
	defb 02eh,000h,027h,025h,024h,024h,025h,024h,016h,0e0h,036h,029h,0e3h,029h,029h,000h	; 661e  ..'%$$%$..6).)).
	defb 0e0h,02dh,035h,0e3h,000h,0e5h,035h,0e3h,000h,0e5h,035h,0e3h,000h,0e5h,035h,0e0h	; 662e  .-5...5...5...5.
	defb 00fh,029h,0e3h,029h,029h,000h,0e0h,02dh,035h,0e3h,000h,0e5h,035h,0e3h,000h,0e5h	; 663e  .).))..-5...5...
	defb 035h,0e3h,000h,0e5h,035h,0e0h,00fh,000h,0e5h,033h,0e3h,000h,0e5h,033h,0e3h,000h	; 664e  5...5....3...3..
	defb 0e0h,00ch,030h,0e3h,000h,0e5h,030h,0e3h,000h,0e0h,00ch,031h,0e3h,000h,0e5h,031h	; 665e  ..0...0....1...1
	defb 0e3h,000h,0e0h,00ch,02eh,0e3h,000h,0e5h,02eh,0e3h,000h,0e0h,00ch,030h,0e3h,000h	; 666e  .............0..
	defb 0e5h,030h,0e3h,000h,0e0h,01eh,029h,0e3h,029h,02eh,000h,02ch,000h,02eh,000h,030h	; 667e  .0....).)..,...0
	defb 000h,02eh,0e5h,02ch,0e3h,02eh,02ch,029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h	; 668e  ...,..,)..)...,.
	defb 02eh,000h,030h,0e7h,031h,0ech,029h,0e0h,006h,029h,0e3h,02eh,000h,02ch,000h,02eh	; 669e  ..0.1.)..)...,..
	defb 000h,030h,000h,02eh,0e5h,02ch,0e3h,02eh,02ch,029h,0e0h,006h,029h,0e3h,02eh,000h	; 66ae  .0...,..,)..)...
	defb 02ch,000h,02eh,000h,027h,025h,024h,024h,025h,024h,016h,0e5h,000h,02ch,0edh,000h	; 66be  ,...'%$$%$...,..
	defb 0e5h,030h,0edh,000h,0e5h,029h,0edh,000h,0e5h,02ch,0edh,029h,0e3h,02bh,02bh,02bh	; 66ce  .0...)...,.).+++
	defb 029h,02bh,02bh,02bh,029h,02bh,02bh,02bh,029h,02bh,02bh,02bh,029h,0e7h,02bh,02ch	; 66de  )+++)+++)+++).+,
	defb 030h,000h,0e5h,02eh,0edh,033h,0e3h,000h,0e5h,031h,0e0h,00fh,000h,0e5h,029h,0edh	; 66ee  0....3...1....).
	defb 02eh,0e3h,000h,0e5h,031h,0e0h,00fh,02bh,0e3h,02bh,02bh,0e5h,02bh,0e3h,02bh,029h	; 66fe  ....1..+.++.+.+)
	defb 0e5h,028h,000h,028h,0e4h,029h,02bh,029h,0e3h,029h,029h,029h,029h,029h,029h,000h	; 670e  .(.(.)+).)))))).
	defb 0e0h,01bh,02ch,0e3h,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; 671e  ..,.,,,,,,,,,,,,
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,029h,029h,02bh,02bh,02ch	; 672e  ,,,,,,,,,,,))++,
	defb 02ch,030h,030h,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch	; 673e  ,00,,,,,,,,,,,,,
	defb 02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,02ch,029h,029h,02bh,02bh,02ch	; 674e  ,,,,,,,,,,,))++,
	defb 02ch,030h,030h,000h,0e5h,02eh,0edh,000h,0e5h,030h,0edh,000h,0e5h,029h,0edh,000h	; 675e  ,00......0...)..
	defb 0e5h,02ch,0edh,029h,0e3h,02bh,02bh,02bh,029h,02bh,02bh,02bh,029h,02bh,02bh,02bh	; 676e  .,.).+++)+++)+++
	defb 029h,02bh,02bh,02bh,029h,0e7h,02bh,02ch,030h,000h,0e5h,02eh,0edh,033h,0e3h,000h	; 677e  )+++).+,0....3..
	defb 0e5h,031h,0e0h,00fh,000h,0e5h,029h,0edh,02eh,0e3h,000h,0e5h,031h,0e0h,00fh,02bh	; 678e  .1....).....1..+
	defb 0e3h,02bh,02bh,0e5h,02bh,0e3h,02bh,029h,0e5h,028h,000h,028h,0e4h,029h,02bh,029h	; 679e  .++.+.+).(.(.)+)
	defb 0e3h,029h,029h,029h,029h,029h,029h,000h,0e0h,01bh,000h,0e5h,02ch,0edh,000h,0e5h	; 67ae  .)))))).....,...
	defb 030h,0edh,000h,0e5h,029h,0edh,000h,0e5h,02ch,0edh,029h,0e3h,02bh,02bh,02bh,029h	; 67be  0...)...,.).+++)
	defb 02bh,02bh,02bh,029h,02bh,02bh,02bh,029h,02bh,02bh,02bh,029h,0e7h,02bh,02ch,030h	; 67ce  +++)+++)+++).+,0
	defb 000h,0e5h,02eh,0edh,033h,0e3h,000h,0e5h,031h,0e0h,00fh,000h,0e5h,029h,0edh,02eh	; 67de  ....3...1....)..
	defb 0e3h,000h,0e5h,031h,0e0h,00fh,02bh,0e3h,02bh,02bh,0e5h,02bh,0e3h,02bh,029h,0e5h	; 67ee  ...1..+.++.+.+).
	defb 028h,000h,028h,0e4h,029h,02bh,029h,0e3h,029h,029h,029h,029h,029h,029h,000h,0e0h	; 67fe  (.(.)+).))))))..
	defb 01bh,080h,09bh,065h,022h,0e3h,022h,031h,022h,030h,022h,031h,022h,033h,022h,031h	; 680e  ...e"."1"0"1"3"1
	defb 0e5h,030h,0e3h,031h,030h,022h,0e0h,006h,022h,0e3h,031h,022h,030h,022h,031h,022h	; 681e  .0.10"..".1"0"1"
	defb 033h,0e7h,035h,0ech,022h,0e0h,006h,022h,0e3h,031h,022h,030h,022h,031h,022h,033h	; 682e  3.5."..".1"0"1"3
	defb 022h,031h,0e5h,030h,0e3h,031h,030h,022h,0e0h,006h,022h,0e3h,031h,022h,030h,022h	; 683e  "1.0.10"..".1"0"
	defb 031h,022h,031h,0e7h,030h,0ech,022h,0e0h,006h,022h,0e3h,031h,022h,030h,022h,031h	; 684e  1"1.0."..".1"0"1
	defb 022h,033h,022h,031h,0e5h,030h,0e3h,031h,030h,022h,0e0h,006h,022h,0e3h,031h,022h	; 685e  "3"1.0.10"..".1"
	defb 030h,022h,031h,022h,033h,0e7h,035h,0ech,022h,0e0h,006h,022h,0e3h,031h,022h,030h	; 686e  0"1"3.5."..".1"0
	defb 022h,031h,022h,033h,022h,031h,0e5h,030h,0e3h,031h,030h,022h,0e0h,006h,022h,0e3h	; 687e  "1"3"1.0.10"..".
	defb 031h,022h,030h,022h,031h,022h,033h,031h,030h,030h,031h,030h,022h,0e0h,036h,022h	; 688e  1"0"1"310010".6"
	defb 0e3h,022h,022h,000h,0e0h,027h,029h,0e3h,029h,030h,029h,029h,030h,029h,029h,030h	; 689e  .""..').)0))0))0
	defb 029h,029h,030h,0e0h,00fh,022h,0e3h,022h,022h,000h,0e0h,027h,029h,0e3h,029h,030h	; 68ae  ))0..".""..').)0
	defb 029h,029h,030h,029h,029h,030h,029h,029h,030h,0e0h,00fh,027h,0e3h,027h,02eh,027h	; 68be  ))0))0))0..'.'.'
	defb 027h,02eh,027h,027h,024h,024h,02bh,024h,024h,02bh,024h,024h,025h,025h,02ch,025h	; 68ce  '.''$$+$$+$$%%,%
	defb 025h,02ch,025h,024h,022h,022h,029h,022h,022h,029h,022h,022h,024h,024h,02bh,024h	; 68de  %,%$"")"")""$$+$
	defb 024h,02bh,0e5h,021h,0e3h,000h,0e7h,021h,0e4h,022h,024h,022h,0e3h,022h,031h,022h	; 68ee  $+.!...!."$"."1"
	defb 030h,022h,031h,022h,033h,022h,031h,0e5h,030h,0e3h,031h,030h,022h,0e0h,006h,022h	; 68fe  0"1"3"1.0.10".."
	defb 0e3h,031h,022h,030h,022h,031h,022h,033h,0e7h,035h,0ech,022h,0e0h,006h,022h,0e3h	; 690e  .1"0"1"3.5."..".
	defb 031h,022h,030h,022h,031h,022h,033h,022h,031h,0e5h,030h,0e3h,031h,030h,022h,0e0h	; 691e  1"0"1"3"1.0.10".
	defb 006h,022h,0e3h,031h,022h,030h,022h,031h,022h,033h,031h,030h,030h,031h,030h,022h	; 692e  .".1"0"1"310010"
	defb 0e5h,019h,025h,0edh,01dh,0e5h,029h,0edh,016h,0e5h,022h,0edh,019h,0e5h,025h,0edh	; 693e  ..%...)..."...%.
	defb 022h,0e3h,024h,024h,024h,022h,024h,024h,024h,022h,024h,024h,024h,022h,024h,024h	; 694e  ".$$$"$$$"$$$"$$
	defb 024h,022h,0e7h,024h,025h,029h,01bh,0e5h,027h,0edh,02ah,0e3h,000h,0e5h,029h,0e0h	; 695e  $".$%)..'.*...).
	defb 00fh,016h,0e5h,022h,0edh,025h,0e3h,000h,0e5h,029h,0e0h,00fh,024h,0e3h,024h,024h	; 696e  ...".%...)..$.$$
	defb 0e5h,024h,0e3h,024h,022h,0e5h,021h,000h,021h,0e4h,022h,024h,022h,0e3h,022h,022h	; 697e  .$.$".!.!."$".""
	defb 022h,022h,022h,022h,022h,022h,000h,0e0h,015h,025h,0e3h,025h,025h,025h,025h,025h	; 698e  """"""...%.%%%%%
	defb 025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 699e  %%%%%%%%%%%%%%%%
	defb 025h,025h,022h,022h,024h,024h,025h,025h,029h,029h,025h,025h,025h,025h,025h,025h	; 69ae  %%""$$%%))%%%%%%
	defb 025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h,025h	; 69be  %%%%%%%%%%%%%%%%
	defb 025h,025h,022h,022h,024h,024h,025h,025h,029h,029h,01bh,0e5h,027h,0edh,01dh,0e5h	; 69ce  %%""$$%%))..'...
	defb 029h,0edh,016h,0e5h,022h,0edh,019h,0e5h,025h,0edh,022h,0e3h,024h,024h,024h,022h	; 69de  )..."...%.".$$$"
	defb 024h,024h,024h,022h,024h,024h,024h,022h,024h,024h,024h,022h,0e7h,024h,025h,029h	; 69ee  $$$"$$$"$$$".$%)
	defb 01bh,0e5h,027h,0edh,02ah,0e3h,000h,0e5h,029h,0e0h,00fh,016h,0e5h,022h,0edh,025h	; 69fe  ..'.*...)....".%
	defb 0e3h,000h,0e5h,029h,0e0h,00fh,024h,0e3h,024h,024h,0e5h,024h,0e3h,024h,022h,0e5h	; 6a0e  ...)..$.$$.$.$".
	defb 021h,000h,021h,0e4h,022h,024h,022h,0e3h,022h,022h,022h,022h,022h,022h,022h,022h	; 6a1e  !.!."$".""""""""
	defb 000h,0e0h,015h,019h,0e5h,025h,0edh,01dh,0e5h,029h,0edh,016h,0e5h,022h,0edh,019h	; 6a2e  .....%...)..."..
	defb 0e5h,025h,0edh,022h,0e3h,024h,024h,024h,022h,024h,024h,024h,022h,024h,024h,024h	; 6a3e  .%.".$$$"$$$"$$$
	defb 022h,024h,024h,024h,022h,0e7h,024h,025h,029h,01bh,0e5h,027h,0edh,02ah,0e3h,000h	; 6a4e  "$$$".$%)..'.*..
	defb 0e5h,029h,0e0h,00fh,016h,0e5h,022h,0edh,025h,0e3h,000h,0e5h,029h,0e0h,00fh,024h	; 6a5e  .)....".%...)..$
	defb 0e3h,024h,024h,0e5h,024h,0e3h,024h,022h,0e5h,021h,000h,021h,0e4h,022h,024h,022h	; 6a6e  .$$.$.$".!.!."$"
	defb 0e3h,022h,022h,022h,022h,022h,022h,022h,022h,000h,0e0h,015h,080h,012h,068h,016h	; 6a7e  ."""""""".....h.
	defb 0e3h,016h,08dh,010h,048h,016h,016h,081h,010h,093h,06ah,016h,000h,0e0h,027h,018h	; 6a8e  ....H.....j...'.
	defb 0e3h,019h,01bh,01dh,0e0h,01bh,01dh,0e3h,01bh,019h,018h,016h,016h,016h,000h,0e0h	; 6a9e  ................
	defb 027h,018h,0e3h,019h,01bh,01dh,0e0h,01bh,01dh,0e3h,01bh,019h,018h,01bh,01bh,01bh	; 6aae  '...............
	defb 0e5h,01bh,0e3h,019h,0e5h,018h,0e3h,018h,018h,018h,018h,018h,018h,018h,018h,019h	; 6abe  ................
	defb 019h,019h,0e5h,019h,0e3h,019h,018h,0e5h,016h,0e3h,016h,016h,016h,016h,016h,016h	; 6ace  ................
	defb 016h,018h,018h,018h,018h,018h,016h,0e5h,015h,0e3h,000h,0e7h,015h,0e4h,016h,018h	; 6ade  ................
	defb 016h,0e3h,016h,08dh,010h,01bh,016h,016h,081h,010h,0f4h,06ah,027h,025h,024h,024h	; 6aee  ...........j'%$$
	defb 025h,024h,016h,0e5h,019h,0e3h,019h,019h,019h,019h,019h,019h,018h,01dh,01dh,01dh	; 6afe  %$..............
	defb 01dh,01dh,01bh,019h,018h,016h,016h,016h,016h,016h,016h,016h,015h,019h,019h,019h	; 6b0e  ................
	defb 019h,019h,019h,019h,019h,016h,018h,018h,018h,016h,018h,018h,018h,016h,018h,018h	; 6b1e  ................
	defb 018h,016h,018h,018h,018h,016h,0e7h,018h,019h,01dh,01bh,0e3h,01bh,01bh,01bh,01bh	; 6b2e  ................
	defb 01bh,01bh,01bh,01eh,000h,0e5h,01dh,0e0h,00fh,016h,0e3h,016h,016h,016h,016h,016h	; 6b3e  ................
	defb 016h,016h,019h,000h,0e5h,019h,0e0h,00fh,018h,0e3h,018h,018h,0e5h,018h,0e3h,018h	; 6b4e  ................
	defb 016h,0e5h,015h,000h,015h,0e4h,016h,018h,016h,0e3h,016h,016h,016h,016h,016h,016h	; 6b5e  ................
	defb 016h,016h,000h,0e0h,015h,019h,0e3h,019h,08dh,010h,00bh,019h,019h,081h,010h,079h	; 6b6e  ...............y
	defb 06bh,016h,016h,018h,018h,019h,019h,01dh,01dh,08dh,010h,00ch,019h,019h,081h,010h	; 6b7e  k...............
	defb 08ah,06bh,016h,022h,020h,022h,016h,020h,01eh,01dh,01bh,01bh,01bh,01bh,01bh,01bh	; 6b8e  .k." ". ........
	defb 019h,018h,01dh,01dh,01dh,01dh,01dh,01bh,019h,018h,016h,016h,016h,016h,016h,016h	; 6b9e  ................
	defb 016h,015h,019h,019h,019h,019h,019h,019h,019h,019h,016h,018h,018h,018h,016h,018h	; 6bae  ................
	defb 018h,018h,016h,018h,018h,018h,016h,018h,018h,018h,016h,0e7h,018h,019h,01dh,01bh	; 6bbe  ................
	defb 0e3h,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01eh,000h,0e5h,01dh,0e0h,00fh,016h,0e3h	; 6bce  ................
	defb 016h,016h,016h,016h,016h,016h,016h,019h,000h,0e5h,019h,0e0h,00fh,018h,0e3h,018h	; 6bde  ................
	defb 018h,0e5h,018h,0e3h,018h,016h,0e5h,015h,000h,015h,0e4h,016h,018h,016h,0e3h,016h	; 6bee  ................
	defb 016h,016h,016h,016h,016h,016h,016h,000h,0e0h,015h,019h,0e3h,019h,019h,019h,019h	; 6bfe  ................
	defb 019h,019h,018h,01dh,01dh,01dh,01dh,01dh,01bh,019h,018h,016h,016h,016h,016h,016h	; 6c0e  ................
	defb 016h,016h,015h,019h,019h,019h,019h,019h,019h,019h,019h,016h,018h,018h,018h,016h	; 6c1e  ................
	defb 018h,018h,018h,016h,018h,018h,018h,016h,018h,018h,018h,016h,0e7h,018h,019h,01dh	; 6c2e  ................
	defb 01bh,0e3h,01bh,01bh,01bh,01bh,01bh,01bh,01bh,01eh,000h,0e5h,01dh,0e0h,00fh,016h	; 6c3e  ................
	defb 0e3h,016h,016h,016h,016h,016h,016h,016h,019h,000h,0e5h,019h,0e0h,00fh,018h,0e3h	; 6c4e  ................
	defb 018h,018h,0e5h,018h,0e3h,018h,016h,0e5h,015h,000h,015h,0e4h,016h,018h,016h,0e3h	; 6c5e  ................
	defb 016h,016h,016h,016h,016h,016h,016h,016h,000h,0e0h,015h,080h,08dh,06ah,08dh,010h	; 6c6e  .............j..
	defb 008h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h	; 6c7e  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,081h,010h,07fh,06ch,0c0h,0e3h,0c0h,0c0h,000h,0e5h,0c0h	; 6c8e  ........l.......
	defb 0e3h,0c0h,0c0h,000h,0e5h,0c0h,0e3h,0c0h,0c1h,0c1h,0c0h,0c0h,0c0h,0c0h,0c0h,000h	; 6c9e  ................
	defb 0e0h,027h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 6cae  .'..............
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c0h,0e3h,0c0h,0c0h,000h,0e0h,027h,0c1h,0e3h,0c1h	; 6cbe  ............'...
	defb 0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 6cce  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h	; 6cde  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6cee  ................
	defb 0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h	; 6cfe  ................
	defb 0c1h,0c0h,0e5h,000h,0e0h,00fh,0c1h,0e4h,0c1h,0c1h,0e1h,0c1h,0e3h,0c1h,0c0h,0e5h	; 6d0e  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6d1e  ................
	defb 0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h	; 6d2e  ................
	defb 0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h	; 6d3e  ................
	defb 0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 6d4e  ................
	defb 0e5h,0c0h,0e3h,0c0h,0c0h,0c0h,0c0h,0c0h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6d5e  ................
	defb 0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h	; 6d6e  ................
	defb 0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h	; 6d7e  ................
	defb 0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0c1h,0c1h,0c1h,0c0h,0c1h,0c1h,0c1h,0c0h,0c1h,0c1h	; 6d8e  ................
	defb 0c1h,0c0h,0c1h,0c0h,0c1h,0ech,0c0h,0e3h,0c1h,0ech,0c0h,0e3h,0c1h,0ech,0c0h,0e3h	; 6d9e  ................
	defb 0c1h,0ech,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c0h,0e3h,000h,0e5h	; 6dae  ................
	defb 0c0h,0e7h,000h,0e3h,0c1h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c0h,0e3h,000h	; 6dbe  ................
	defb 0e5h,0c0h,0e7h,000h,0e3h,0c1h,0c1h,0c0h,0c1h,0c1h,0c1h,0c0h,0c1h,0c0h,0e5h,000h	; 6dce  ................
	defb 0c0h,0e4h,0c0h,0c0h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c0h,000h	; 6dde  ................
	defb 0e0h,012h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 6dee  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h	; 6dfe  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6e0e  ................
	defb 0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h	; 6e1e  ................
	defb 0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h	; 6e2e  ................
	defb 0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 6e3e  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h	; 6e4e  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6e5e  ................
	defb 0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h	; 6e6e  ................
	defb 0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h	; 6e7e  ................
	defb 0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 6e8e  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h	; 6e9e  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6eae  ................
	defb 0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h	; 6ebe  ................
	defb 0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h	; 6ece  ................
	defb 0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h	; 6ede  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h	; 6eee  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h,0e3h,0c1h,0c0h,0c1h,0c1h	; 6efe  ................
	defb 0c1h,0c0h,0c1h,0c1h,0c1h,0c0h,0c1h,0c1h,0c1h,0c0h,0c1h,0c0h,0c1h,0ech,0c0h,0e3h	; 6f0e  ................
	defb 0c1h,0ech,0c0h,0e3h,0c1h,0ech,0c0h,0e3h,0c1h,0ech,0c1h,0e3h,0c1h,0c0h,0e5h,0c1h	; 6f1e  ................
	defb 0e3h,0c1h,0c0h,0e5h,0c0h,0e3h,000h,0e5h,0c0h,0e7h,000h,0e3h,0c1h,0c1h,0c0h,0e5h	; 6f2e  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e5h,0c0h,0e3h,000h,0e5h,0c0h,0e7h,000h,0e3h,0c1h,0c1h,0c0h	; 6f3e  ................
	defb 0c1h,0c1h,0c1h,0c0h,0c1h,0c0h,0e5h,000h,0c0h,0e4h,0c0h,0c0h,0c1h,0e3h,0c1h,0c0h	; 6f4e  ................
	defb 0e5h,0c1h,0e3h,0c1h,0c0h,0e5h,0c0h,000h,0e0h,012h,080h,07ch,06ch	; 6f5e  ...........|l

; ----------------------------------------------------------------------
; DATOS son_06: Musica 0x06 (y 0x07): la mujer del pelo gris
;   0x6f6b..0x717e  (531 bytes)
DATA_son_06:
	defb 086h,0b6h,06fh,000h,001h,00ch,000h,000h,000h,066h,000h,0d5h,06fh,00ah,000h,001h	; 6f6b  ..o......f..o...
	defb 001h,00ah,006h,000h,0f4h,066h,001h,0d5h,06fh,00bh,000h,002h,001h,00ch,000h,000h	; 6f7b  .....f..o.......
	defb 000h,066h,002h,096h,070h,00ah,000h,003h,001h,00ch,004h,000h,000h,066h,003h,015h	; 6f8b  .f..p........f..
	defb 071h,00eh,000h,004h,001h,00ah,002h,000h,000h,066h,004h,015h,071h,00bh,000h,005h	; 6f9b  q........f..q...
	defb 001h,00eh,000h,000h,000h,066h,005h,067h,071h,001h,001h,003h,000h,001h,009h,000h	; 6fab  .....f.gq.......
	defb 001h,000h,066h,000h,0d5h,06fh,001h,001h,009h,000h,001h,000h,066h,001h,096h,070h	; 6fbb  ..f..o......f..p
	defb 002h,001h,00bh,004h,000h,000h,066h,002h,015h,071h,08dh,010h,002h,029h,0e3h,02ch	; 6fcb  ......f..q...).,
	defb 02fh,029h,02ch,02fh,029h,02ch,02fh,029h,02ch,02fh,029h,02ch,02fh,030h,0e0h,033h	; 6fdb  /),/),/),/),/0.3
	defb 081h,010h,0d8h,06fh,033h,0edh,032h,0e0h,01eh,02eh,0e6h,032h,02eh,033h,032h,02fh	; 6feb  ...o3.2....2.32/
	defb 033h,0edh,032h,0e0h,01eh,0a2h,00bh,070h,0a7h,000h,0a3h,019h,0a7h,000h,08ah,0feh	; 6ffb  3.2....p........
	defb 02eh,0e2h,02fh,032h,08ah,000h,02eh,02fh,032h,08ah,0ffh,02eh,02fh,032h,08ah,000h	; 700b  ../2.../2.../2..
	defb 02eh,02fh,032h,08ah,0ffh,02eh,02fh,032h,08ah,000h,02eh,02fh,032h,08ah,0ffh,02eh	; 701b  ./2.../2.../2...
	defb 02fh,032h,08ah,000h,02eh,02fh,032h,0a2h,03dh,070h,0a7h,000h,0a3h,00ah,0a7h,000h	; 702b  /2.../2.=p......
	defb 08ah,002h,08ah,003h,036h,0edh,035h,0e0h,01eh,030h,0e6h,033h,030h,036h,035h,033h	; 703b  ....6.5..0.30653
	defb 036h,0edh,035h,0e0h,01eh,035h,0e2h,036h,039h,08ah,000h,035h,036h,039h,08ah,0ffh	; 704b  6.5..5.69..569..
	defb 035h,036h,039h,08ah,000h,035h,036h,039h,08ah,0ffh,035h,036h,039h,08ah,000h,035h	; 705b  569..569..569..5
	defb 036h,039h,08ah,0ffh,035h,036h,039h,08ah,000h,035h,036h,039h,08ah,003h,039h,0e6h	; 706b  69..569..569..9.
	defb 03ah,03ch,03dh,03ch,03ah,039h,03ah,039h,036h,035h,0e8h,039h,0e6h,03ah,03ch,03dh	; 707b  :<=<:9:965.9.:<=
	defb 03ch,03ah,039h,03ah,039h,03ch,0e0h,048h,080h,0efh,06fh,08dh,010h,002h,000h,0e0h	; 708b  <:9:9<.H..o.....
	defb 02dh,02ch,0e0h,033h,081h,010h,099h,070h,08ah,000h,02fh,0edh,02eh,0e0h,01eh,029h	; 709b  -,.3...p../....)
	defb 0e6h,02eh,029h,02fh,02eh,02ah,02fh,0edh,02eh,0e0h,01eh,000h,0ebh,032h,0edh,030h	; 70ab  ..)/.*/......2.0
	defb 0e0h,01eh,02bh,0e6h,02fh,02bh,032h,030h,02fh,032h,0edh,030h,0e0h,01eh,000h,0ebh	; 70bb  ..+./+20/2.0....
	defb 08ah,0ffh,083h,001h,000h,0e5h,039h,0e6h,03ah,03ch,03dh,03ch,03ah,039h,03ah,039h	; 70cb  ......9.:<=<:9:9
	defb 036h,035h,0e8h,039h,0e6h,03ah,03ch,03dh,03ch,03ah,039h,03ah,039h,03ch,0e0h,01ah	; 70db  65.9.:<=<:9:9<..
	defb 0a3h,005h,03ch,0e2h,03ah,08ah,001h,03dh,03ch,03ah,08ah,000h,03dh,03ch,03ah,08ah	; 70eb  ..<.:..=<:..=<:.
	defb 0ffh,03dh,03ch,03ah,08ah,000h,03dh,03ch,03ah,08ah,0ffh,03dh,03ch,03ah,08ah,000h	; 70fb  .=<:..=<:..=<:..
	defb 03dh,03ch,03ah,08ah,002h,0a3h,00ah,080h,0a3h,070h,08dh,010h,002h,011h,0e5h,01dh	; 710b  =<:......p......
	defb 0e3h,01eh,011h,011h,01dh,01bh,011h,0e5h,01dh,0e3h,01eh,012h,012h,012h,02eh,081h	; 711b  ................
	defb 010h,018h,071h,011h,0e5h,01dh,0e3h,01eh,011h,011h,01dh,01bh,011h,022h,020h,011h	; 712b  ..q.........." .
	defb 020h,01eh,011h,01eh,011h,020h,01eh,011h,01eh,01dh,011h,01dh,01bh,011h,01bh,019h	; 713b   .... ..........
	defb 011h,011h,0e2h,011h,011h,029h,0e3h,011h,0e5h,01dh,0e3h,01eh,011h,011h,01dh,01bh	; 714b  .....)..........
	defb 011h,0e5h,01dh,0e3h,01eh,012h,012h,012h,02eh,080h,052h,071h,0c1h,0e5h,0c1h,0e3h	; 715b  ..........Rq....
	defb 0c1h,0c0h,0c1h,0e5h,0c1h,0e3h,0c1h,0e5h,0c1h,0e3h,0c1h,0c0h,0c1h,0e5h,0c1h,0e3h	; 716b  ................
	defb 080h,067h,071h	; 717b

; ----------------------------------------------------------------------
; DATOS son_08: Musica 0x08 (y 0x09): el samurai dentro de Yoshitaka
;   0x717e..0x751a  (924 bytes)
DATA_son_08:
	defb 086h,0c9h,071h,000h,001h,00bh,000h,000h,000h,066h,000h,0e8h,071h,007h,000h,001h	; 717e  ..q......f..q...
	defb 001h,00bh,000h,000h,0f4h,066h,001h,0e8h,071h,00bh,000h,002h,001h,00bh,000h,000h	; 718e  .....f..q.......
	defb 000h,066h,002h,0e6h,072h,007h,000h,003h,001h,00bh,000h,000h,0f4h,066h,003h,0e6h	; 719e  .f..r........f..
	defb 072h,00bh,000h,004h,001h,00bh,000h,000h,0f4h,066h,004h,089h,073h,00bh,000h,005h	; 71ae  r........f..s...
	defb 002h,00dh,000h,000h,000h,066h,005h,09ch,073h,001h,001h,003h,000h,001h,00bh,009h	; 71be  .....f..s.......
	defb 001h,000h,066h,000h,0e8h,071h,001h,001h,00bh,009h,001h,000h,066h,001h,0e6h,072h	; 71ce  ..f..q......f..r
	defb 002h,001h,00bh,004h,000h,000h,066h,002h,089h,073h,000h,0e0h,024h,01dh,0e5h,01eh	; 71de  ......f..s..$...
	defb 0e0h,01eh,000h,0e7h,01dh,0e5h,01eh,0e0h,012h,01dh,0e5h,01eh,0e0h,012h,01dh,0e5h	; 71ee  ................
	defb 01eh,0e0h,01eh,000h,0e9h,0a7h,001h,0a3h,014h,04dh,0e3h,048h,045h,08ah,0ffh,04dh	; 71fe  .........M.HE..M
	defb 048h,045h,08ah,0ffh,04dh,048h,045h,08ah,0ffh,04dh,048h,045h,0a7h,001h,0a3h,00bh	; 720e  HE..MHE..MHE....
	defb 08ah,003h,021h,0e5h,022h,0e0h,01eh,000h,0e7h,021h,0e5h,022h,0e0h,012h,021h,0e5h	; 721e  ..!."....!."..!.
	defb 022h,0e0h,012h,021h,0e5h,022h,0e0h,01eh,000h,0e9h,0a7h,001h,0a3h,014h,035h,0e2h	; 722e  "..!."........5.
	defb 034h,08ah,0ffh,035h,034h,08ah,0ffh,035h,034h,08ah,0ffh,035h,034h,08ah,000h,035h	; 723e  4..54..54..54..5
	defb 034h,08ah,0ffh,035h,034h,08ah,0ffh,035h,034h,08ah,000h,035h,034h,08ah,001h,035h	; 724e  4..54..54..54..5
	defb 034h,08ah,001h,035h,034h,08ah,001h,035h,034h,08ah,001h,035h,034h,0a7h,001h,0a3h	; 725e  4..54..54..54...
	defb 00bh,08ah,001h,01dh,0e5h,000h,01dh,000h,01dh,000h,01dh,01dh,000h,0e7h,018h,0e5h	; 726e  ................
	defb 018h,000h,0e9h,01dh,0e5h,000h,01dh,000h,01dh,000h,01dh,01dh,08dh,010h,002h,000h	; 727e  ................
	defb 0e7h,018h,0e5h,018h,000h,0e7h,018h,0e5h,018h,081h,010h,08dh,072h,0a7h,001h,0a3h	; 728e  ............r...
	defb 014h,000h,0e0h,02ah,035h,0e3h,036h,041h,0e1h,040h,03fh,03eh,03dh,03ch,03bh,03ah	; 729e  ...*5.6A.@?>=<;:
	defb 039h,038h,037h,036h,035h,034h,033h,032h,031h,030h,02fh,02eh,02dh,02ch,02bh,02ah	; 72ae  9876543210/.-,+*
	defb 029h,028h,027h,026h,025h,024h,023h,022h,021h,020h,01fh,01eh,01dh,01ch,01bh,01ah	; 72be  )('&%$#"! ......
	defb 019h,00ch,00bh,00ah,009h,008h,007h,006h,0a5h,088h,000h,006h,0e0h,054h,0a5h,088h	; 72ce  .............T..
	defb 009h,0a7h,001h,0a3h,00bh,080h,0ebh,071h,000h,0e0h,024h,018h,0e5h,019h,0e0h,01eh	; 72de  .......q..$.....
	defb 000h,0e7h,018h,0e5h,019h,0e0h,012h,018h,0e5h,019h,0e0h,012h,018h,0e5h,019h,0e0h	; 72ee  ................
	defb 01eh,000h,0e0h,03ch,01dh,0e5h,01eh,0e0h,01eh,000h,0e7h,01dh,0e5h,01eh,0e0h,012h	; 72fe  ...<............
	defb 01dh,0e5h,01eh,0e0h,012h,01dh,0e5h,01eh,0e0h,01eh,000h,0e0h,048h,018h,0e5h,000h	; 730e  ............H...
	defb 019h,000h,01bh,000h,019h,018h,000h,0e7h,01eh,0e5h,01dh,000h,0e9h,018h,0e5h,000h	; 731e  ................
	defb 019h,000h,01bh,000h,019h,018h,000h,0e7h,01eh,0e5h,01dh,000h,0e7h,020h,0e5h,01eh	; 732e  ............. ..
	defb 000h,0e7h,022h,0e5h,020h,000h,0e7h,024h,0e5h,01dh,000h,0e0h,02dh,08ah,0ffh,035h	; 733e  ..". ..$....-..5
	defb 0e3h,036h,041h,0e1h,040h,03fh,03eh,03dh,03ch,03bh,03ah,039h,038h,037h,036h,035h	; 734e  .6A.@?>=<;:98765
	defb 034h,033h,032h,031h,030h,02fh,02eh,02dh,02ch,02bh,02ah,029h,028h,027h,026h,025h	; 735e  43210/.-,+*)('&%
	defb 024h,023h,022h,021h,020h,01fh,01eh,01dh,01ch,01bh,01ah,019h,00ch,00bh,00ah,009h	; 736e  $#"! ...........
	defb 008h,007h,006h,08ah,001h,000h,0e0h,02dh,080h,0e6h,072h,08dh,010h,004h,011h,0e5h	; 737e  .......-..r.....
	defb 011h,011h,011h,011h,011h,011h,011h,081h,010h,08ch,073h,080h,089h,073h,0c1h,0e5h	; 738e  ..........s..s..
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0e3h,0c1h,0c0h,0e7h,0c1h,0e3h	; 739e  ................
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h	; 73ae  ................
	defb 0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0c1h,0e5h,0c1h,0e3h,0c1h,0c0h,0e7h,0c1h,0e5h	; 73be  ................
	defb 0c1h,0e3h,0c1h,0c1h,0e5h,08ah,000h,0c0h,0e3h,0c0h,0c0h,08ah,0ffh,0c0h,0c0h,0c0h	; 73ce  ................
	defb 08ah,0ffh,0c0h,0c0h,0c0h,08ah,0feh,0c0h,0c0h,0c0h,08ah,004h,0c1h,0e5h,0c1h,0c1h	; 73de  ................
	defb 0c1h,0c1h,0e3h,0c1h,0c0h,0e7h,0c1h,0e3h,0c1h,0e5h,0c1h,0e3h,0c1h,0c1h,0c1h,0e5h	; 73ee  ................
	defb 0c1h,0e3h,0c1h,0c1h,0c1h,0e5h,0c1h,0e3h,0c1h,0c1h,0c1h,0e5h,0c1h,0e3h,0c1h,0c1h	; 73fe  ................
	defb 0c1h,0c1h,0e5h,0c1h,0c1h,0e3h,0c1h,0c0h,0e7h,0c1h,0e5h,0c1h,0e2h,0c1h,0c1h,0c1h	; 740e  ................
	defb 0e5h,08ah,0fbh,0c0h,0e2h,0c0h,08ah,001h,0c0h,0c0h,08ah,001h,0c0h,0c0h,08ah,001h	; 741e  ................
	defb 0c0h,0c0h,08ah,001h,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah,0ffh	; 742e  ................
	defb 0c0h,0c0h,08ah,0ffh,0c0h,0c0h,08ah,0ffh,0c0h,0c0h,08ah,0ffh,0c0h,0c0h,08ah,0ffh	; 743e  ................
	defb 0c0h,0c0h,08ah,006h,0c1h,0e5h,0c1h,0e3h,0c1h,0c1h,0e5h,0c1h,0e3h,0c1h,0c1h,0e5h	; 744e  ................
	defb 0c1h,0e3h,0c1h,0c0h,0e7h,0c1h,0e5h,0c1h,0c1h,0c0h,0e7h,0c1h,0e3h,0c1h,0c1h,0e5h	; 745e  ................
	defb 0c1h,0e3h,0c1h,0c1h,0e5h,0c1h,0c1h,0e7h,0c1h,0e2h,0c1h,0c1h,0c1h,0e5h,0c1h,0c1h	; 746e  ................
	defb 0c0h,0e7h,0c0h,0c1h,0e5h,0c1h,0c1h,0e3h,0c1h,0c1h,0e5h,0c1h,0c1h,0c0h,0e7h,0c1h	; 747e  ................
	defb 0e5h,0c1h,0e2h,0c1h,0c1h,0c1h,0e5h,0c1h,0c0h,0e7h,0c1h,0e5h,0c1h,0c1h,0c1h,0c0h	; 748e  ................
	defb 0c0h,0e1h,0c0h,08ah,000h,0c0h,0c0h,08ah,0ffh,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah	; 749e  ................
	defb 0ffh,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah,0ffh,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah	; 74ae  ................
	defb 000h,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah,0ffh,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah	; 74be  ................
	defb 000h,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah,0ffh,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah	; 74ce  ................
	defb 000h,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah,0ffh,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah	; 74de  ................
	defb 000h,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah,0ffh,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah	; 74ee  ................
	defb 000h,0c0h,0c0h,08ah,000h,0c0h,0c0h,08ah,0ffh,0c0h,0c0h,08ah,008h,0c1h,0e5h,0c1h	; 74fe  ................
	defb 0c1h,0e3h,0c1h,0c1h,0e5h,0c1h,0c1h,0c1h,0c1h,080h,09ch,073h	; 750e  ...........s

; ----------------------------------------------------------------------
; DATOS son_0A: Musica 0x0A (y del 0x0B al 0x10): los rotulos del arranque
;   0x751a..0x762a  (272 bytes)
DATA_son_0A:
	defb 086h,065h,075h,000h,001h,00dh,002h,000h,000h,06eh,000h,08eh,075h,007h,000h,004h	; 751a  .eu......n..u...
	defb 001h,00ah,003h,000h,000h,06eh,004h,0aah,075h,00bh,000h,001h,001h,009h,000h,001h	; 752a  .....n..u.......
	defb 000h,06eh,001h,0aah,075h,007h,000h,005h,001h,00bh,007h,001h,000h,06eh,005h,0a8h	; 753a  .n..u........n..
	defb 075h,004h,000h,002h,001h,00ch,004h,000h,000h,06eh,002h,0b9h,075h,00eh,000h,003h	; 754a  u........n..u...
	defb 002h,00ch,004h,000h,000h,06eh,003h,0ech,075h,001h,001h,004h,000h,001h,00ah,003h	; 755a  .....n..u.......
	defb 000h,000h,06eh,000h,08eh,075h,001h,001h,00ah,00ah,001h,000h,06eh,001h,0aah,075h	; 756a  ..n..u......n..u
	defb 002h,001h,009h,003h,001h,000h,06eh,002h,0b9h,075h,003h,00eh,00ah,002h,000h,000h	; 757a  ......n..u......
	defb 06eh,002h,0ech,075h,08dh,010h,00bh,025h,0e5h,02ah,028h,0e3h,02ah,028h,0e5h,025h	; 758a  n..u...%.*(.*(.%
	defb 0e3h,023h,0e5h,023h,0e3h,025h,0e7h,081h,010h,091h,075h,091h,001h,082h,097h,003h	; 759a  .#.#.%....u.....
	defb 08dh,010h,002h,000h,0ebh,081h,010h,0adh,075h,03ah,0edh,02eh,0e0h,0aeh,082h,08dh	; 75aa  ........u:......
	defb 010h,002h,000h,0ebh,081h,010h,0bch,075h,08dh,010h,004h,01eh,0e5h,000h,01eh,000h	; 75ba  .......u........
	defb 01eh,000h,000h,0e7h,081h,010h,0c5h,075h,08dh,010h,004h,083h,001h,036h,0e5h,03ah	; 75ca  .......u.....6.:
	defb 038h,0e3h,03ah,038h,0e5h,036h,0e3h,034h,0e5h,034h,0e3h,036h,0e7h,081h,010h,0d5h	; 75da  8.:8.6.4.4.6....
	defb 075h,082h,08dh,010h,002h,000h,0ebh,081h,010h,0efh,075h,08dh,010h,004h,000h,0e5h	; 75ea  u.........u.....
	defb 0c2h,0e3h,0c2h,000h,0e5h,0c2h,0e3h,0c2h,000h,0e5h,0c2h,0e3h,0c2h,0c2h,0e5h,000h	; 75fa  ................
	defb 081h,010h,0f8h,075h,08dh,010h,004h,0c2h,0e5h,0c0h,0e3h,0c0h,0c2h,0e5h,0c0h,0e3h	; 760a  ...u............
	defb 0c0h,0c2h,0e5h,0c0h,0e3h,0c0h,0c0h,0e5h,0c2h,0e3h,0c2h,081h,010h,011h,076h,082h	; 761a  ..............v.

; ----------------------------------------------------------------------
; DATOS son_11: Ruido 0x11 (y del 0x12 al 0x20): la energia, antes de la pelea
;   0x762a..0x76ab  (129 bytes)
DATA_son_11:
	defb 082h,045h,076h,006h,001h,00ch,000h,000h,000h,000h,001h,052h,076h,030h,000h,007h	; 762a  .Ev........Rv0..
	defb 001h,00bh,001h,000h,000h,000h,002h,050h,076h,030h,000h,001h,003h,003h,00dh,000h	; 763a  .......Pv0......
	defb 000h,000h,000h,001h,08ch,076h,000h,0e5h,061h,0e1h,055h,049h,03dh,031h,025h,019h	; 764a  .....v..a.UI=1%.
	defb 00dh,001h,08ah,0fah,093h,00bh,00bh,094h,041h,00dh,0e5h,094h,0c1h,001h,0e5h,089h	; 765a  ........A.......
	defb 001h,095h,061h,076h,08dh,010h,00ah,094h,041h,00dh,0e5h,094h,0c1h,001h,0e5h,081h	; 766a  ..av....A.......
	defb 010h,071h,076h,093h,084h,050h,094h,041h,00dh,0e5h,094h,0c1h,001h,0e5h,095h,080h	; 767a  .qv..P.A........
	defb 076h,082h,093h,00ch,00ah,094h,003h,00dh,0e5h,094h,083h,001h,0e5h,089h,001h,095h	; 768a  v...............
	defb 08fh,076h,093h,084h,030h,094h,003h,014h,0e5h,094h,083h,008h,0e5h,095h,09fh,076h	; 769a  .v..0..........v
	defb 082h	; 76aa

; ----------------------------------------------------------------------
; DATOS son_21: Ruido 0x21: ningun programa lo pide
;   0x76ab..0x76c9  (30 bytes)
DATA_son_21:
	defb 081h,0bah,076h,006h,001h,00fh,000h,000h,000h,03ch,001h,0c5h,076h,01fh,000h,001h	; 76ab  ..v......<..v...
	defb 003h,003h,00eh,003h,000h,000h,03ch,001h,0c5h,076h,025h,0e5h,025h,082h	; 76bb  ......<..v%.%.

; ----------------------------------------------------------------------
; DATOS son_22: Ruido 0x22: concentrarse, y el ninio que se va
;   0x76c9..0x7718  (79 bytes)
DATA_son_22:
	defb 083h,0f0h,076h,006h,001h,00ch,000h,000h,000h,000h,002h,00fh,077h,001h,001h,007h	; 76c9  ..v.........w...
	defb 003h,00bh,000h,000h,000h,000h,000h,0fbh,076h,000h,000h,008h,003h,00ch,001h,000h	; 76d9  ........v.......
	defb 000h,0fah,001h,0fbh,076h,000h,000h,001h,003h,003h,00ch,000h,000h,000h,000h,001h	; 76e9  ....v...........
	defb 0fbh,076h,061h,0e1h,019h,02ch,031h,03dh,049h,055h,055h,090h,001h,093h,084h,020h	; 76f9  .va..,1=IUU.... 
	defb 055h,061h,095h,009h,077h,082h,093h,084h,030h,0c3h,0e1h,095h,012h,077h,082h	; 7709  Ua..w...0....w.

; ----------------------------------------------------------------------
; DATOS son_23: Ruido 0x23: un golpe en clase, y el corte
;   0x7718..0x7769  (81 bytes)
DATA_son_23:
	defb 081h,027h,077h,006h,002h,005h,000h,000h,000h,000h,002h,032h,077h,000h,000h,001h	; 7718  .'w........2w...
	defb 003h,002h,00dh,000h,000h,000h,000h,001h,04fh,077h,08dh,010h,005h,025h,0e3h,08ah	; 7728  ........Ow...%..
	defb 002h,081h,010h,035h,077h,090h,001h,0a3h,022h,093h,084h,060h,02ch,0e1h,08ah,0fdh	; 7738  ...5w..."..`,...
	defb 02ch,08ah,003h,095h,044h,077h,082h,08dh,010h,004h,025h,0e3h,08ah,002h,081h,010h	; 7748  ,...Dw....%.....
	defb 052h,077h,090h,003h,08ah,0ffh,093h,084h,060h,025h,0e1h,001h,019h,095h,061h,077h	; 7758  Rw......`%....aw
	defb 082h	; 7768

; ----------------------------------------------------------------------
; DATOS son_24: Ruido 0x24: la puerta del aula, y la que se rompe
;   0x7769..0x7788  (31 bytes)
DATA_son_24:
	defb 081h,078h,077h,006h,001h,00dh,000h,000h,000h,078h,005h,083h,077h,01bh,000h,001h	; 7769  .xw......x..w...
	defb 003h,001h,00dh,000h,000h,000h,000h,001h,083h,077h,094h,043h,020h,0e5h,082h	; 7779  .........w.C ..

; ----------------------------------------------------------------------
; DATOS son_25: Ruido 0x25: el suelo revienta
;   0x7788..0x77af  (39 bytes)
DATA_son_25:
	defb 081h,097h,077h,006h,001h,00fh,000h,000h,000h,078h,000h,0a2h,077h,023h,000h,001h	; 7788  ..w......x..w#..
	defb 003h,003h,00dh,000h,000h,000h,078h,001h,0a8h,077h,001h,0e5h,08ah,0fdh,001h,082h	; 7798  ......x..w......
	defb 061h,0e1h,094h,042h,020h,0ebh,082h	; 77a8

; ----------------------------------------------------------------------
; DATOS son_26: Ruido 0x26: la onda de choque, y las garras
;   0x77af..0x7809  (90 bytes)
DATA_son_26:
	defb 083h,0d6h,077h,006h,003h,00dh,000h,000h,000h,000h,000h,0ebh,077h,000h,000h,007h	; 77af  ..w.........w...
	defb 001h,00dh,000h,000h,000h,064h,001h,004h,078h,01ch,000h,008h,001h,00dh,001h,000h	; 77bf  .....d..x.......
	defb 000h,064h,002h,002h,078h,01ch,000h,002h,003h,003h,00ch,000h,000h,000h,000h,001h	; 77cf  .d..x...........
	defb 004h,078h,004h,003h,00ch,000h,000h,000h,000h,002h,0ebh,077h,08fh,001h,061h,0e1h	; 77df  .x.........w..a.
	defb 055h,049h,03dh,031h,025h,019h,00dh,001h,093h,084h,020h,094h,083h,025h,0e5h,095h	; 77ef  UI=1%..... ..%..
	defb 0fah,077h,082h,000h,0e5h,094h,042h,059h,0ebh,082h	; 77ff  .w....BY..

; ----------------------------------------------------------------------
; DATOS son_27: Ruido 0x27: el rayo
;   0x7809..0x7844  (59 bytes)
DATA_son_27:
	defb 081h,018h,078h,006h,001h,00dh,000h,000h,000h,03ch,001h,023h,078h,020h,000h,001h	; 7809  ..x......<.#x ..
	defb 003h,003h,00bh,003h,000h,000h,000h,001h,02eh,078h,024h,0e9h,093h,084h,060h,024h	; 7819  .........x$...`$
	defb 0e3h,095h,028h,078h,082h,08dh,010h,05ah,08fh,001h,055h,0e1h,08fh,00eh,055h,08fh	; 7829  ..(x...Z..U...U.
	defb 0fbh,055h,08fh,0feh,08fh,055h,081h,010h,031h,078h,082h	; 7839  .U...U..1x.

; ----------------------------------------------------------------------
; DATOS son_28: Ruido 0x28: ningun programa lo pide
;   0x7844..0x788e  (74 bytes)
DATA_son_28:
	defb 082h,05fh,078h,006h,001h,00eh,000h,000h,000h,032h,000h,080h,078h,021h,000h,007h	; 7844  ._x......2..x!..
	defb 001h,00eh,001h,000h,000h,032h,001h,07eh,078h,021h,000h,003h,003h,001h,00ch,009h	; 7854  .....2.~x!......
	defb 000h,000h,032h,000h,0fdh,078h,004h,001h,00ch,000h,000h,000h,032h,001h,000h,079h	; 7864  ..2..x......2..y
	defb 005h,003h,00ch,000h,000h,000h,032h,002h,083h,078h,000h,0e5h,001h,0ebh,082h,094h	; 7874  ......2..x......
	defb 084h,093h,084h,010h,001h,0e5h,095h,088h,078h,082h	; 7884  ........x.

; ----------------------------------------------------------------------
; DATOS son_29: Ruido 0x29: las llamas del samurai
;   0x788e..0x78b7  (41 bytes)
DATA_son_29:
	defb 081h,0a0h,078h,006h,001h,00dh,000h,000h,000h,03ch,001h,09dh,078h,024h,000h,001h	; 788e  ..x......<..x$..
	defb 0e9h,082h,001h,003h,003h,00eh,000h,000h,000h,000h,001h,0abh,078h,093h,084h,030h	; 789e  ............x..0
	defb 019h,0e1h,025h,089h,001h,095h,0aeh,078h,082h	; 78ae  ..%....x.

; ----------------------------------------------------------------------
; DATOS son_2A: Ruido 0x2A: ningun programa lo pide
;   0x78b7..0x7914  (93 bytes)
DATA_son_2A:
	defb 083h,0deh,078h,006h,001h,00dh,009h,000h,000h,064h,002h,0fdh,078h,01dh,000h,007h	; 78b7  ..x......d..x...
	defb 001h,00dh,000h,000h,000h,032h,001h,000h,079h,01dh,000h,008h,001h,00dh,000h,000h	; 78c7  .....2..y.......
	defb 000h,032h,000h,009h,079h,01dh,000h,003h,003h,001h,00dh,009h,000h,000h,032h,000h	; 78d7  .2..y.........2.
	defb 0fdh,078h,004h,001h,00dh,000h,000h,000h,032h,001h,000h,079h,005h,001h,00dh,000h	; 78e7  .x......2..y....
	defb 000h,000h,032h,002h,009h,079h,008h,0ebh,082h,093h,084h,008h,001h,0e3h,095h,003h	; 78f7  ..2..y..........
	defb 079h,082h,094h,0c1h,093h,084h,008h,001h,0e5h,095h,00eh,079h,082h	; 7907  y..........y.

; ----------------------------------------------------------------------
; DATOS son_2B: Ruido 0x2B: el samurai aparece
;   0x7914..0x794d  (57 bytes)
DATA_son_2B:
	defb 081h,023h,079h,006h,001h,00eh,000h,000h,000h,03ch,001h,02eh,079h,024h,000h,001h	; 7914  .#y......<..y$..
	defb 003h,003h,00dh,000h,000h,000h,000h,001h,031h,079h,029h,0e9h,082h,08fh,001h,001h	; 7924  ........1y).....
	defb 0e7h,002h,0e2h,003h,004h,005h,006h,007h,008h,009h,00ah,00bh,00ch,00dh,00eh,00fh	; 7934  ................
	defb 093h,084h,020h,012h,0e3h,095h,047h,079h,082h	; 7944  .. ...Gy.

; ----------------------------------------------------------------------
; DATOS son_2C: Ruido 0x2C (y 0x2D): un golpe seco: el que mas se usa
;   0x794d..0x7984  (55 bytes)
DATA_son_2C:
	defb 081h,05ch,079h,006h,001h,00eh,000h,000h,000h,03ch,001h,067h,079h,01ch,000h,001h	; 794d  .\y......<.gy...
	defb 003h,003h,00dh,000h,000h,000h,000h,001h,06ah,079h,025h,0e9h,082h,061h,0e1h,055h	; 795d  ........jy%..a.U
	defb 05ch,031h,025h,019h,055h,055h,090h,001h,093h,080h,010h,08ah,0ffh,055h,08ah,0fdh	; 796d  \1%.UU.......U..
	defb 055h,08ah,003h,095h,078h,079h,082h	; 797d

; ----------------------------------------------------------------------
; DATOS son_2E: Ruido 0x2E: los fogonazos de la barrera
;   0x7984..0x79e0  (92 bytes)
DATA_son_2E:
	defb 000h,0cdh,0d3h,059h,084h,0bbh,079h,001h,001h,00dh,000h,000h,000h,03ch,005h,0d0h	; 7984  ...Y..y......<..
	defb 079h,025h,000h,002h,001h,00dh,001h,000h,000h,03ch,004h,0d0h,079h,025h,000h,003h	; 7994  y%.......<..y%..
	defb 001h,00ah,000h,000h,000h,078h,003h,0d3h,079h,025h,000h,004h,001h,008h,001h,000h	; 79a4  .....x..y%......
	defb 000h,078h,002h,0d5h,079h,025h,000h,002h,001h,003h,00bh,000h,000h,000h,078h,001h	; 79b4  .x..y%........x.
	defb 0d3h,079h,002h,003h,009h,000h,000h,000h,078h,002h,0d5h,079h,00eh,0ebh,082h,000h	; 79c4  .y......x..y....
	defb 0e5h,084h,004h,099h,061h,0e5h,005h,0ebh,084h,004h,099h,0aah	; 79d4  ....a.......

; ----------------------------------------------------------------------
; DATOS son_2F: Ruido 0x2F: el rayo cae sobre el monstruo
;   0x79e0..0x7a5b  (123 bytes)
DATA_son_2F:
	defb 000h,0cdh,0d3h,059h,084h,017h,07ah,001h,003h,00ch,000h,000h,000h,000h,000h,036h	; 79e0  ...Y..z........6
	defb 07ah,000h,000h,002h,001h,00ch,000h,000h,000h,064h,002h,04fh,07ah,02ch,000h,003h	; 79f0  z........d.Oz,..
	defb 001h,00ch,001h,000h,000h,064h,003h,04dh,07ah,02ch,000h,004h,001h,00ch,000h,000h	; 7a00  .....d.Mz,......
	defb 000h,000h,004h,04dh,07ah,02ch,000h,003h,003h,003h,00dh,000h,000h,000h,000h,000h	; 7a10  ...Mz,..........
	defb 04fh,07ah,004h,003h,00dh,000h,000h,000h,000h,001h,04dh,07ah,005h,003h,00dh,000h	; 7a20  Oz........Mz....
	defb 000h,000h,000h,002h,036h,07ah,08fh,001h,061h,0e1h,055h,049h,03dh,031h,025h,019h	; 7a30  ....6z..a.UI=1%.
	defb 00dh,001h,093h,084h,020h,094h,081h,001h,0e5h,095h,045h,07ah,0aah,000h,0e5h,061h	; 7a40  .... .....Ez...a
	defb 0e1h,055h,093h,084h,029h,005h,0e1h,095h,055h,07ah,0aah	; 7a50  .U..)...Uz.

; ----------------------------------------------------------------------
; DATOS son_30: Ruido 0x30: el demonio de detras del rubio
;   0x7a5b..0x7ad4  (121 bytes)
DATA_son_30:
	defb 000h,0cdh,0d3h,059h,085h,09eh,07ah,001h,061h,00ch,000h,000h,000h,028h,000h,0c2h	; 7a5b  ...Y..z.a....(..
	defb 07ah,028h,000h,002h,001h,00ch,001h,000h,000h,028h,001h,0c2h,07ah,028h,000h,003h	; 7a6b  z(.......(..z(..
	defb 001h,00ch,000h,000h,000h,078h,002h,0b5h,07ah,028h,000h,004h,001h,00ch,000h,000h	; 7a7b  .....x..z(......
	defb 000h,028h,003h,0c0h,07ah,028h,000h,005h,001h,00ch,006h,000h,000h,028h,004h,0c0h	; 7a8b  .(..z(.......(..
	defb 07ah,028h,000h,002h,000h,001h,00dh,000h,000h,000h,078h,000h,0b5h,07ah,001h,001h	; 7a9b  z(........x..z..
	defb 00dh,000h,000h,000h,000h,001h,0b3h,07ah,000h,0e5h,093h,084h,010h,094h,0c1h,001h	; 7aab  .......z........
	defb 0e7h,095h,0b8h,07ah,0aah,000h,0e5h,011h,0ebh,093h,084h,010h,011h,0e5h,089h,0ffh	; 7abb  ...z............
	defb 095h,0c7h,07ah,0aah,094h,004h,055h,0ebh,0aah	; 7acb  ..z...U..

; ----------------------------------------------------------------------
; DATOS son_31: Ruido 0x31: el extintor, y el fuego
;   0x7ad4..0x7b08  (52 bytes)
DATA_son_31:
	defb 001h,006h,003h,00bh,000h,000h,000h,000h,001h,0dfh,07ah,061h,0e1h,025h,020h,019h	; 7ad4  ..........za.% .
	defb 014h,00dh,008h,001h,08fh,01fh,08ah,0fah,08dh,010h,007h,08fh,0fdh,08ah,001h,019h	; 7ae4  ................
	defb 0e3h,001h,00dh,089h,001h,081h,010h,0efh,07ah,093h,084h,020h,019h,0e3h,001h,00dh	; 7af4  ........z.. ....
	defb 095h,000h,07bh,082h	; 7b04

; ----------------------------------------------------------------------
; DATOS son_32: Ruido 0x32: las explosiones, y el tajo
;   0x7b08..0x7b96  (142 bytes)
DATA_son_32:
	defb 000h,0cdh,0d3h,059h,085h,04bh,07bh,001h,063h,00bh,000h,000h,000h,000h,000h,06ah	; 7b08  ...Y.K{.c......j
	defb 07bh,000h,000h,002h,001h,00dh,000h,000h,000h,03ch,005h,087h,07bh,02eh,000h,003h	; 7b18  {........<..{...
	defb 001h,00dh,001h,000h,00ch,03ch,004h,087h,07bh,02eh,000h,004h,001h,00dh,000h,000h	; 7b28  .....<..{.......
	defb 000h,03ch,003h,085h,07bh,02eh,000h,005h,001h,00dh,001h,000h,00ch,03ch,002h,085h	; 7b38  .<..{........<..
	defb 07bh,02eh,000h,003h,003h,003h,009h,000h,000h,000h,000h,000h,06ah,07bh,004h,001h	; 7b48  {...........j{..
	defb 00dh,000h,000h,000h,03ch,001h,087h,07bh,005h,001h,00dh,000h,000h,001h,03ch,002h	; 7b58  ....<..{......<.
	defb 085h,07bh,08fh,001h,061h,0e1h,055h,049h,03dh,031h,025h,019h,00dh,001h,090h,002h	; 7b68  .{..a.UI=1%.....
	defb 096h,028h,093h,084h,007h,025h,0e5h,08fh,003h,095h,07dh,07bh,0aah,000h,0e3h,005h	; 7b78  .(...%....}{....
	defb 0e3h,005h,005h,093h,084h,007h,005h,0e7h,089h,0ffh,095h,08eh,07bh,082h	; 7b88  ............{.

; ----------------------------------------------------------------------
; DATOS son_33: Ruido 0x33: el petardo, y los edificios que caen
;   0x7b96..0x7bf0  (90 bytes)
DATA_son_33:
	defb 000h,0cdh,0d3h,059h,083h,0c1h,07bh,001h,001h,00eh,000h,000h,000h,03ch,005h,0d6h	; 7b96  ...Y..{......<..
	defb 07bh,026h,000h,002h,001h,00eh,001h,000h,000h,03ch,004h,0d6h,07bh,026h,000h,003h	; 7ba6  {&.......<..{&..
	defb 002h,00ch,001h,000h,000h,03ch,002h,0d9h,07bh,000h,000h,002h,001h,002h,00dh,000h	; 7bb6  .....<..{.......
	defb 000h,000h,03ch,001h,0d9h,07bh,002h,001h,00bh,000h,000h,000h,03ch,002h,0e6h,07bh	; 7bc6  ..<..{......<..{
	defb 001h,0ebh,0aah,08fh,01fh,093h,084h,010h,025h,0e3h,08fh,0ffh,095h,0deh,07bh,082h	; 7bd6  ........%.....{.
	defb 084h,004h,099h,008h,0e7h,001h,084h,000h,099h,0aah	; 7be6  ..........

; ----------------------------------------------------------------------
; DATOS son_34: Ruido 0x34: el periquito pliega las alas
;   0x7bf0..0x7c33  (67 bytes)
DATA_son_34:
	defb 082h,00bh,07ch,006h,001h,00ch,000h,000h,000h,000h,002h,022h,07ch,004h,000h,007h	; 7bf0  ..|........"|...
	defb 001h,00bh,000h,000h,000h,000h,003h,020h,07ch,004h,000h,002h,003h,001h,00bh,000h	; 7c00  ....... |.......
	defb 000h,000h,000h,001h,022h,07ch,004h,001h,00ah,000h,000h,000h,000h,002h,020h,07ch	; 7c10  ...."|........ |
	defb 000h,0e5h,094h,042h,08dh,010h,001h,05eh,0e5h,060h,05dh,05fh,000h,0e9h,081h,010h	; 7c20  ...B...^.`]_....
	defb 027h,07ch,082h	; 7c30
