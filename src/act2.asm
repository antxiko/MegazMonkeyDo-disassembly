; MEGAZ MONKEY DO - MSX2 (MONKEYDO, COMPILE, 1989) - ACT2.BAS: la casa, la escuela, el parque y las tiendas, 552 lineas
; El mismo programa, solo en texto: src/act2.bas. Generado por tools/programa.py con las notas de src/act2.notes
;
; Cada linea: lo que hace; donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
; Los nombres de sitios y rutinas son nuestros: el BASIC solo conoce los numeros de linea.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   C0    la opcion marcada antes, para borrarle la barra
;   C1    la opcion marcada
;   CM    cuantas opciones hay
;   CM$() los nombres de las opciones
;   CX    columna de la ventana, en casillas de 8 puntos
;   CY    fila de la ventana
;   F()   los avisos de la partida: que se ha hecho ya
;   GX    columna de la letra
;   GY    su fila
;   HP    nada: aqui nadie la mira
;   I     cuentas; en los menus, 0 el teclado y 1 el mando
;   I$    el nombre de una opcion, segun se lee
;   I2    1 al volver de la biblioteca: no hay que empezar el acto
;   J     cuentas
;   M$    el mensaje que se va a escribir
;   M1$   la letra que toca
;   MC    su numero en el juego de letras
;   MM    cuantas letras faltan
;   MX    columna en la que se escribe, de 1 a 23
;   MY    renglon, de 1 a 3
;   N     nada: STRIG(N) la usa sin haberla puesto, y vale 0, la barra
;   S0    hacia donde apunta la palanca o los cursores
;   SC    la opcion elegida
;   SI    la entrada gradual de la musica; siempre 0
;   SN    la musica que se pide; 0, silencio
;   W     cuanto se espera; en la ventana, hacia donde va en vertical
;   W1    cuenta de la espera; en la ventana, hacia donde va en horizontal
;   X     cual de los dibujos del pajaro toca
;   X2    el punto de la pantalla donde cae la letra
;   Y2    su fila, en puntos

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; ===== PREPARAR LA PANTALLA =====
; SCREEN 5 con la pagina 3 a la vista; la memoria desde D600, para los colores de A2.PLL
l10:	defw l10_fin,10		;8001   10
	defb 0c5h,016h,02ch,02ch,011h,03ah	;8005   SCREEN5,,0:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;800b   SETPAGE3,3:
	defb 09fh,03ah	;8014   CLS:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;8016   COLOR15,1,1:
	defb 092h,01ch,02ch,001h,02ch,00ch,0ffh,0d5h	;801e   CLEAR300,&HD5FF
	defb 000h
l10_fin:
; Pagina 3, borrada
l20:	defw l20_fin,20		;8027   20
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;802b   SETPAGE3,3:
	defb 09fh	;8034   CLS
	defb 000h
l20_fin:
; Apaga la pantalla (R#1, bit 6): lo que se prepare no se vera
l30:	defw l30_fin,30		;8036   30
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f6h,00ch,0bfh,000h	;803a   VDP(1)=VDP(1)AND&HBF
	defb 000h
l30_fin:
; Los errores, a la 800; Control-Stop no hace nada: va a un RETURN
l40:	defw l40_fin,40		;8048   40
	defb 020h,095h,0a6h,089h,00eh,020h,003h,03ah	;804c    ONERRORGOTO800:
	defb 095h,090h,08dh,00eh,04eh,002h,03ah	;8054   ONSTOPGOSUB590:
	defb 090h,095h	;805b   STOPON
	defb 000h
l40_fin:
; Busca el chip de FM y calla lo que sonara
l50:	defw l50_fin,50		;805e   50
	defb 020h,05fh,050h,053h,047h,049h,04eh,054h,028h,012h,029h,03ah	;8062    _PSGINT(1):
	defb 05fh,043h,04ch,052h,053h,044h	;806e   _CLRSD
	defb 000h
l50_fin:
; A cargar letras y colores
l90:	defw l90_fin,90		;8075   90
	defb 020h,089h,00eh,0e8h,003h	;8079    GOTO1000
	defb 000h
l90_fin:
; A cargar los dibujos
l100:	defw l100_fin,100		;807f   100
	defb 089h,00eh,0a0h,00fh	;8083   GOTO4000
	defb 000h
l100_fin:


; ===== ESCRIBIR UN MENSAJE =====

mensaje:
; Escribe M$ letra a letra en tres renglones de 23. Dentro van ordenes: 0 borra, 1 cambia de renglon y 2 hace una pausa
l200:	defw l200_fin,200		;8088   200
	defb 03ah,08fh,0e6h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh	;808c   ' メッセーシ゛
	defb 000h
l200_fin:
;     Mensajes
; Empieza arriba a la izquierda
l210:	defw l210_fin,210		;8097   210
	defb 04dh,058h,0efh,012h,03ah	;809b   MX=1:
	defb 04dh,059h,0efh,012h	;80a0   MY=1
	defb 000h
l210_fin:

mensaje_letra:
; Las que quedan
l220:	defw l220_fin,220		;80a5   220
	defb 04dh,04dh,0efh,0ffh,092h,028h,04dh,024h,029h	;80a9   MM=LEN(M$)
	defb 000h
l220_fin:
; No queda ninguna
l230:	defw l230_fin,230		;80b3   230
	defb 08bh,04dh,04dh,0efh,011h,0dah	;80b7   IFMM=0THEN
	defb 08eh	;80bd   RETURN
	defb 000h
l230_fin:
; La primera
l240:	defw l240_fin,240		;80bf   240
	defb 04dh,031h,024h,0efh,0ffh,081h,028h,04dh,024h,02ch,012h,029h	;80c3   M1$=LEFT$(M$,1)
	defb 000h
l240_fin:
; Las seis que no se dibujan como las demas: las tres ordenes, el espacio, la coma y el punto
l245:	defw l245_fin,245		;80d0   245
	defb 047h,058h,0efh,0e5h,028h,022h,030h,031h,032h,020h,0a4h,0a1h,022h,02ch,04dh,031h,024h,029h,03ah	;80d4   GX=INSTR("012 、。",M1$):
	defb 095h,047h,058h,089h,00eh,0fah,000h,02ch,00eh,004h,001h,02ch,00eh,00eh,001h,02ch,00eh,018h,001h,02ch,00eh,022h,001h,02ch	;80e7   ONGXGOTO250,260,270,280,290,290
	defb 00eh,022h,001h	;80ff
	defb 000h
l245_fin:
; Una letra normal
l248:	defw l248_fin,248		;8103   248
	defb 089h,00eh,02ch,001h	;8107   GOTO300
	defb 000h
l248_fin:
; Un 0: borra los tres renglones
l250:	defw l250_fin,250		;810c   250
	defb 0afh,028h,00fh,018h,02ch,00fh,088h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;8110   LINE(24,136)-(231,191),0,BF:
	defb 089h,00eh,054h,001h	;8126   GOTO340
	defb 000h
l250_fin:
; Un 1: al renglon de abajo; desde el tercero, hay que subir el texto
l260:	defw l260_fin,260		;812b   260
	defb 04dh,058h,0efh,012h,03ah	;812f   MX=1:
	defb 04dh,059h,0efh,04dh,059h,0f1h,012h,03ah	;8134   MY=MY+1:
	defb 08bh,04dh,059h,0eeh,014h,0dah	;813c   IFMY>3THEN
	defb 04dh,024h,0efh,0ffh,082h,028h,04dh,024h,02ch,04dh,04dh,0f2h,012h,029h,03ah	;8142   M$=RIGHT$(M$,MM-1):
	defb 089h,00eh,0d6h,001h	;8151   GOTO470
	defb 03ah,0a1h,089h,00eh,054h,001h	;8155   ELSEGOTO340
	defb 000h
l260_fin:
; Un 2: una pausa, que se salta con la barra o el boton
l270:	defw l270_fin,270		;815c   270
	defb 057h,0efh,00fh,03ch,03ah	;8160   W=60:
	defb 08dh,00eh,0f4h,001h,03ah	;8165   GOSUB500:
	defb 089h,00eh,054h,001h	;816a   GOTO340
	defb 000h
l270_fin:
; Un espacio: al principio de un renglon no cuenta
l280:	defw l280_fin,280		;816f   280
	defb 08bh,04dh,058h,0efh,012h,0dah	;8173   IFMX=1THEN
	defb 089h,00eh,054h,001h	;8179   GOTO340
	defb 03ah,0a1h,089h,00eh,04ah,001h	;817d   ELSEGOTO330
	defb 000h
l280_fin:
; Una coma o un punto nunca abren renglon: vuelven al final del anterior
l290:	defw l290_fin,290		;8184   290
	defb 08bh,04dh,058h,0efh,012h,0dah	;8188   IFMX=1THEN
	defb 04dh,058h,0efh,00fh,018h,03ah	;818e   MX=24:
	defb 04dh,059h,0efh,04dh,059h,0f2h,012h	;8194   MY=MY-1
	defb 000h
l290_fin:
; Los dibujos de las letras empiezan en el caracter 64: 32 por fila, de 8 x 16
l300:	defw l300_fin,300		;819c   300
	defb 04dh,043h,0efh,0ffh,095h,028h,04dh,031h,024h,029h,0f2h,00fh,01fh	;81a0   MC=ASC(M1$)-31
	defb 000h
l300_fin:
; Columna y fila del dibujo. Las dos primeras filas son los kanji de la escena, puestos en el sitio de las letras latinas
l310:	defw l310_fin,310		;81ae   310
	defb 047h,058h,0efh,04dh,043h,0fbh,00fh,020h,0f2h,012h,03ah	;81b2   GX=MCMOD32-1:
	defb 047h,059h,0efh,04dh,043h,0fch,00fh,020h,0f2h,012h	;81bd   GY=MC\32-1
	defb 000h
l310_fin:
; El resto 0 es la ultima columna de la fila de antes
l315:	defw l315_fin,315		;81c8   315
	defb 08bh,047h,058h,0f0h,011h,0dah	;81cc   IFGX<0THEN
	defb 047h,058h,0efh,00fh,01fh,03ah	;81d2   GX=31:
	defb 047h,059h,0efh,047h,059h,0f2h,012h	;81d8   GY=GY-1
	defb 000h
l315_fin:
; En puntos; en la pantalla hay un punto de aire entre letras y dos entre renglones
l318:	defw l318_fin,318		;81e0   318
	defb 047h,058h,0efh,047h,058h,0f3h,019h,03ah	;81e4   GX=GX*8:
	defb 047h,059h,0efh,047h,059h,0f3h,00fh,010h,03ah	;81ec   GY=GY*16:
	defb 058h,032h,0efh,04dh,058h,0f3h,019h,0f1h,04dh,058h,0f1h,00fh,00fh,03ah	;81f5   X2=MX*8+MX+15:
	defb 059h,032h,0efh,04dh,059h,0f3h,00fh,010h,0f1h,00fh,078h,0f1h,028h,04dh,059h,0f2h,012h,029h,0f3h,013h	;8203   Y2=MY*16+120+(MY-1)*2
	defb 000h
l318_fin:
; Copia la letra desde la pagina 0, sin su fondo
l320:	defw l320_fin,320		;8218   320
	defb 0d6h,028h,047h,058h,02ch,047h,059h,029h,0f2h,028h,047h,058h,0f1h,018h,02ch,047h,059h,0f1h,00fh,00fh,029h,02ch,011h,0d9h	;821c   COPY(GX,GY)-(GX+7,GY+15),0TO(X2,Y2),3,TPSET
	defb 028h,058h,032h,02ch,059h,032h,029h,02ch,014h,02ch,054h,0c2h	;8234
	defb 000h
l320_fin:
; A la columna siguiente, y tras la 23, al otro renglon
l330:	defw l330_fin,330		;8241   330
	defb 04dh,058h,0efh,04dh,058h,0f1h,012h,03ah	;8245   MX=MX+1:
	defb 08bh,04dh,058h,0eeh,00fh,017h,0dah	;824d   IFMX>23THEN
	defb 04dh,059h,0efh,04dh,059h,0f1h,012h,03ah	;8254   MY=MY+1:
	defb 04dh,058h,0efh,012h	;825c   MX=1
	defb 000h
l330_fin:
; Tras el tercero, a subir el texto
l335:	defw l335_fin,335		;8261   335
	defb 08bh,04dh,059h,0eeh,014h,0dah	;8265   IFMY>3THEN
	defb 020h,00eh,0d6h,001h	;826b    470
	defb 000h
l335_fin:
; Quita la letra escrita
l340:	defw l340_fin,340		;8270   340
	defb 04dh,024h,0efh,0ffh,082h,028h,04dh,024h,02ch,04dh,04dh,0f2h,012h,029h	;8274   M$=RIGHT$(M$,MM-1)
	defb 000h
l340_fin:
; Mira la que viene
l350:	defw l350_fin,350		;8283   350
	defb 04dh,031h,024h,0efh,0ffh,081h,028h,04dh,024h,02ch,012h,029h	;8287   M1$=LEFT$(M$,1)
	defb 000h
l350_fin:
; El dakuten y el handakuten van encima de la que se acaba de poner
l360:	defw l360_fin,360		;8294   360
	defb 08bh,04dh,031h,024h,0efh,022h,0deh,022h,0f7h,04dh,031h,024h,0efh,022h,0dfh,022h,0dah	;8298   IFM1$="゛"ORM1$="゜"THEN
	defb 089h,00eh,090h,001h	;82a9   GOTO400
	defb 000h
l360_fin:
; Apagada: con ella, la barra cortaria el mensaje
l380:	defw l380_fin,380		;82ae   380
	defb 03ah,08fh,0e6h,049h,046h,053h,054h,052h,049h,047h,028h,04eh,029h,054h,048h,045h,04eh,052h,045h,054h,055h,052h,04eh	;82b2   'IFSTRIG(N)THENRETURN
	defb 000h
l380_fin:
; Otra letra
l390:	defw l390_fin,390		;82ca   390
	defb 089h,020h,00eh,0dch,000h	;82ce   GOTO 220
	defb 000h
l390_fin:
; El signo: su dibujo esta en el juego como una letra mas
l400:	defw l400_fin,400		;82d4   400
	defb 04dh,043h,0efh,0ffh,095h,028h,04dh,031h,024h,029h,0f2h,00fh,01fh	;82d8   MC=ASC(M1$)-31
	defb 000h
l400_fin:
; Vuelve a la columna de la letra anterior
l410:	defw l410_fin,410		;82e6   410
	defb 047h,058h,0efh,04dh,043h,0fbh,00fh,020h,0f2h,012h,03ah	;82ea   GX=MCMOD32-1:
	defb 047h,059h,0efh,04dh,043h,0fch,00fh,020h,0f2h,012h,03ah	;82f5   GY=MC\32-1:
	defb 04dh,058h,0efh,04dh,058h,0f2h,012h,03ah	;8300   MX=MX-1:
	defb 08bh,04dh,058h,0f0h,012h,0dah	;8308   IFMX<1THEN
	defb 04dh,059h,0efh,04dh,059h,0f2h,012h,03ah	;830e   MY=MY-1:
	defb 04dh,058h,0efh,00fh,017h	;8316   MX=23
	defb 000h
l410_fin:
; La misma cuenta de la ultima columna
l415:	defw l415_fin,415		;831c   415
	defb 08bh,047h,058h,0f0h,011h,0dah	;8320   IFGX<0THEN
	defb 047h,058h,0efh,00fh,01fh,03ah	;8326   GX=31:
	defb 047h,059h,0efh,047h,059h,0f2h,012h	;832c   GY=GY-1
	defb 000h
l415_fin:
; El mismo sitio en puntos
l418:	defw l418_fin,418		;8334   418
	defb 047h,058h,0efh,047h,058h,0f3h,019h,03ah	;8338   GX=GX*8:
	defb 047h,059h,0efh,047h,059h,0f3h,00fh,010h,03ah	;8340   GY=GY*16:
	defb 058h,032h,0efh,04dh,058h,0f3h,019h,0f1h,04dh,058h,0f1h,00fh,00fh,03ah	;8349   X2=MX*8+MX+15:
	defb 059h,032h,0efh,04dh,059h,0f3h,00fh,010h,0f1h,00fh,078h,0f1h,028h,04dh,059h,0f2h,012h,029h,0f3h,013h	;8357   Y2=MY*16+120+(MY-1)*2
	defb 000h
l418_fin:
; Lo mezcla con OR, para no borrar la letra que hay debajo
l420:	defw l420_fin,420		;836c   420
	defb 0d6h,028h,047h,058h,02ch,047h,059h,029h,0f2h,028h,047h,058h,0f1h,018h,02ch,047h,059h,0f1h,00fh,00fh,029h,02ch,011h,0d9h	;8370   COPY(GX,GY)-(GX+7,GY+15),0TO(X2,Y2),3,TOR
	defb 028h,058h,032h,02ch,059h,032h,029h,02ch,014h,02ch,0d9h,052h	;8388
	defb 000h
l420_fin:
; Y sigue donde iba
l430:	defw l430_fin,430		;8395   430
	defb 04dh,058h,0efh,04dh,058h,0f1h,012h,03ah	;8399   MX=MX+1:
	defb 08bh,04dh,058h,0eeh,00fh,017h,0dah	;83a1   IFMX>23THEN
	defb 04dh,059h,0efh,04dh,059h,0f1h,012h,03ah	;83a8   MY=MY+1:
	defb 04dh,058h,0efh,012h	;83b0   MX=1
	defb 000h
l430_fin:
; Quita dos: la letra y su signo
l440:	defw l440_fin,440		;83b5   440
	defb 04dh,024h,0efh,0ffh,082h,028h,04dh,024h,02ch,04dh,04dh,0f2h,013h,029h	;83b9   M$=RIGHT$(M$,MM-2)
	defb 000h
l440_fin:
; Tras el tercer renglon, a subir
l450:	defw l450_fin,450		;83c8   450
	defb 08bh,04dh,059h,0eeh,014h,0dah	;83cc   IFMY>3THEN
	defb 020h,00eh,0d6h,001h	;83d2    470
	defb 000h
l450_fin:
; Otra letra
l460:	defw l460_fin,460		;83d7   460
	defb 089h,020h,00eh,0dch,000h	;83db   GOTO 220
	defb 000h
l460_fin:
; Sube el texto dos puntos, nueve veces: un renglon entero
l470:	defw l470_fin,470		;83e1   470
	defb 082h,049h,0efh,011h,0d9h,019h,03ah	;83e5   FORI=0TO8:
	defb 0d6h,028h,00fh,018h,02ch,00fh,08ah,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,014h,0d9h,028h,00fh,018h,02ch,00fh	;83ec   COPY(24,138)-(231,191),3TO(24,136),3
	defb 088h,029h,02ch,014h	;8404
	defb 000h
l470_fin:
; Limpia el ultimo renglon y sigue escribiendo en el
l480:	defw l480_fin,480		;8409   480
	defb 0afh,028h,00fh,018h,02ch,00fh,0bbh,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;840d   LINE(24,187)-(231,191),0,BF:
	defb 083h,03ah	;8423   NEXT:
	defb 04dh,058h,0efh,012h,03ah	;8425   MX=1:
	defb 04dh,059h,0efh,014h,03ah	;842a   MY=3:
	defb 089h,00eh,0dch,000h	;842f   GOTO220
	defb 000h
l480_fin:


; ===== ESPERAR =====

espera_o_boton:
; Espera W vueltas; la barra o el boton la cortan
l500:	defw l500_fin,500		;8434   500
	defb 03ah,08fh,0e6h,020h,057h,041h,049h,054h	;8438   ' WAIT
	defb 000h
l500_fin:
; Mira los dos mandos en cada vuelta
l510:	defw l510_fin,510		;8441   510
	defb 082h,057h,031h,0efh,011h,0d9h,057h,03ah	;8445   FORW1=0TOW:
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;844d   FORI=0TO1:
	defb 08bh,0ffh,0a3h,028h,049h,029h,0f0h,0eeh,011h,0dah	;8454   IFSTRIG(I)<>0THEN
	defb 057h,031h,0efh,057h	;845e   W1=W
	defb 000h
l510_fin:
; W1 llega a W antes de tiempo si se ha pulsado
l520:	defw l520_fin,520		;8463   520
	defb 083h,03ah	;8467   NEXT:
	defb 083h,03ah	;8469   NEXT:
	defb 08eh	;846b   RETURN
	defb 000h
l520_fin:

espera:
; La misma espera, sin poder cortarla
l530:	defw l530_fin,530		;846d   530
	defb 082h,057h,031h,0efh,011h,0d9h,057h,03ah	;8471   FORW1=0TOW:
	defb 083h,03ah	;8479   NEXT:
	defb 08eh	;847b   RETURN
	defb 000h
l530_fin:

nada:
; Aqui viene Control-Stop: se queda como estaba
l590:	defw l590_fin,590		;847d   590
	defb 08eh	;8481   RETURN
	defb 000h
l590_fin:


; ===== LA MUSICA =====

musica:
; Cambia de musica: SN dice cual
l600:	defw l600_fin,600		;8483   600
	defb 03ah,08fh,0e6h,020h,053h,04fh,055h,04eh,044h,020h,043h,041h,04ch,04ch	;8487   ' SOUND CALL
	defb 000h
l600_fin:
; Apaga la que suena, espera a que se calle y corta
l610:	defw l610_fin,610		;8496   610
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,028h,029h,03ah	;849a   _MGSND(4,&H80,40):
	defb 057h,0efh,01ch,0e8h,003h,03ah	;84ab   W=1000:
	defb 08dh,00eh,012h,002h,03ah	;84b1   GOSUB530:
	defb 05fh,043h,04ch,052h,053h,044h	;84b6   _CLRSD
	defb 000h
l610_fin:
; Con 0, silencio
l615:	defw l615_fin,615		;84bd   615
	defb 08bh,053h,04eh,0efh,011h,0dah	;84c1   IFSN=0THEN
	defb 08eh	;84c7   RETURN
	defb 000h
l615_fin:
; La nueva
l630:	defw l630_fin,630		;84c9   630
	defb 05fh,053h,04fh,055h,054h,028h,053h,04eh,02ch,011h,029h,03ah	;84cd   _SOUT(SN,0):
	defb 08eh	;84d9   RETURN
	defb 000h
l630_fin:


; ===== SI FALLA EL DISCO =====

error_de_disco:
; Cualquier error del BASIC acaba aqui
l800:	defw l800_fin,800		;84db   800
	defb 03ah,08fh,0e6h,020h,045h,052h,052h,04fh,052h	;84df   ' ERROR
	defb 000h
l800_fin:
; Enciende la pantalla con sus colores, por si estaba apagada
l805:	defw l805_fin,805		;84e9   805
	defb 0bdh,0efh,08ch,03ah	;84ed   COLOR=RESTORE:
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f7h,00ch,040h,000h	;84f1   VDP(1)=VDP(1)OR&H40
	defb 000h
l805_fin:
; 70: no hay disco en la unidad
l810:	defw l810_fin,810		;84ff   810
	defb 08bh,0e2h,0efh,00fh,046h,0dah	;8503   IFERR=70THEN
	defb 00eh,052h,003h	;8509   850
	defb 000h
l810_fin:
; 53: el fichero no esta
l820:	defw l820_fin,820		;850d   820
	defb 08bh,0e2h,0efh,00fh,035h,0dah	;8511   IFERR=53THEN
	defb 00eh,05ch,003h	;8517   860
	defb 000h
l820_fin:
; 69: no se puede leer
l830:	defw l830_fin,830		;851b   830
	defb 08bh,0e2h,0efh,00fh,045h,0dah	;851f   IFERR=69THEN
	defb 00eh,066h,003h	;8525   870
	defb 000h
l830_fin:
; Con los demas no hay arreglo: que el BASIC lo ensenie y pare
l840:	defw l840_fin,840		;8529   840
	defb 095h,0a6h,089h,00eh,000h,000h	;852d   ONERRORGOTO0
	defb 000h
l840_fin:
; Pide que se meta el disco
l850:	defw l850_fin,850		;8534   850
	defb 04dh,024h,0efh,022h,030h,0c3h,0deh,0a8h,0bdh,0b8h,096h,0deh,020h,0eah,092h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,031h,032h	;8538   M$="0テ゛ィスクか゛ はいっていません。12テ゛ィスクをいれて、キーをおしてくた゛さい。":
	defb 0c3h,0deh,0a8h,0bdh,0b8h,086h,092h,0fah,0e3h,0a4h,0b7h,0b0h,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h,03ah	;8550
	defb 08dh,00eh,0c8h,000h,03ah	;8568   GOSUB200:
	defb 089h,00eh,070h,003h	;856d   GOTO880
	defb 000h
l850_fin:
;     No hay disco. / Mete el disco y pulsa una tecla.
; Dice que ese disco no es
l860:	defw l860_fin,860		;8572   860
	defb 04dh,024h,0efh,022h,030h,0c3h,0deh,0a8h,0bdh,0b8h,096h,0deh,0e1h,096h,0deh,092h,0efh,09dh,0a1h,032h,031h,0c3h,0deh,0a8h	;8576   M$="0テ゛ィスクか゛ちか゛います。21テ゛ィスクをいれて、キーをおしてくた゛さい。":
	defb 0bdh,0b8h,086h,092h,0fah,0e3h,0a4h,0b7h,0b0h,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h,03ah	;858e
	defb 08dh,00eh,0c8h,000h,03ah	;85a3   GOSUB200:
	defb 089h,00eh,070h,003h	;85a8   GOTO880
	defb 000h
l860_fin:
;     Este disco no es. / Mete el disco y pulsa una tecla.
; "El disco esta roto. No hay nada que hacer", y lo repite para siempre
l870:	defw l870_fin,870		;85ad   870
	defb 04dh,024h,0efh,022h,030h,0c3h,0deh,0a8h,0bdh,0b8h,096h,0deh,09ah,0fch,0fah,0e3h,092h,0efh,09dh,021h,021h,031h,0c0h,0deh	;85b1   M$="0テ゛ィスクか゛こわれています!!1タ゛メタ゛、コリャ。":
	defb 0d2h,0c0h,0deh,0a4h,0bah,0d8h,0ach,0a1h,022h,03ah	;85c9
	defb 08dh,00eh,0c8h,000h,03ah	;85d3   GOSUB200:
	defb 089h,00eh,066h,003h	;85d8   GOTO870
	defb 000h
l870_fin:
;     El disco esta roto!! / Nada, no hay manera.
; Con la barra, repite la orden que fallo
l880:	defw l880_fin,880		;85dd   880
	defb 08bh,0ffh,0a3h,028h,04eh,029h,0dah	;85e1   IFSTRIG(N)THEN
	defb 0a7h	;85e8   RESUME
	defb 000h
l880_fin:
; Mientras no se pulse, aqui
l890:	defw l890_fin,890		;85ea   890
	defb 089h,00eh,070h,003h	;85ee   GOTO880
	defb 000h
l890_fin:


; ===== MOVER LA VENTANA =====
; Con el bloqueo de mayusculas puesto, los cursores mueven la ventana de ordenes
l900:	defw l900_fin,900		;85f3   900
	defb 03ah,08fh,0e6h,057h,049h,04eh,044h,04fh,057h	;85f7   'WINDOW
	defb 000h
l900_fin:
; La pinta entera en su sitio
l910:	defw l910_fin,910		;8601   910
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,05fh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h,028h	;8605   COPY(0,112)-(95,CM*8+127),0TO(CX*8,CY*8),3,TPSET
	defb 043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,02ch,054h,0c2h	;861d
	defb 000h
l910_fin:
; Teclado y mando
l920:	defw l920_fin,920		;862d   920
	defb 057h,0efh,011h,03ah	;8631   W=0:
	defb 057h,031h,0efh,011h,03ah	;8635   W1=0:
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;863a   FORI=0TO1:
	defb 053h,030h,0efh,0ffh,0a2h,028h,049h,029h	;8641   S0=STICK(I)
	defb 000h
l920_fin:
; Al quitar las mayusculas, vuelve al menu
l925:	defw l925_fin,925		;864a   925
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,011h,0dah	;864e   IFPEEK(&HFCAB)=0THEN
	defb 00eh,018h,006h	;8659   1560
	defb 000h
l925_fin:
; Arriba, tambien en diagonal
l930:	defw l930_fin,930		;865d   930
	defb 08bh,053h,030h,0efh,012h,0f7h,053h,030h,0efh,013h,0f7h,053h,030h,0efh,019h,0dah	;8661   IFS0=1ORS0=2ORS0=8THEN
	defb 057h,0efh,0f2h,012h	;8671   W=-1
	defb 000h
l930_fin:
; A la derecha
l940:	defw l940_fin,940		;8676   940
	defb 08bh,053h,030h,0efh,013h,0f7h,053h,030h,0efh,014h,0f7h,053h,030h,0efh,015h,0dah	;867a   IFS0=2ORS0=3ORS0=4THEN
	defb 057h,031h,0efh,012h	;868a   W1=1
	defb 000h
l940_fin:
; Abajo
l950:	defw l950_fin,950		;868f   950
	defb 08bh,053h,030h,0efh,015h,0f7h,053h,030h,0efh,016h,0f7h,053h,030h,0efh,017h,0dah	;8693   IFS0=4ORS0=5ORS0=6THEN
	defb 057h,0efh,012h	;86a3   W=1
	defb 000h
l950_fin:
; A la izquierda
l960:	defw l960_fin,960		;86a7   960
	defb 08bh,053h,030h,0efh,017h,0f7h,053h,030h,0efh,018h,0f7h,053h,030h,0efh,019h,0dah	;86ab   IFS0=6ORS0=7ORS0=8THEN
	defb 057h,031h,0efh,0f2h,012h	;86bb   W1=-1
	defb 000h
l960_fin:
; El otro
l963:	defw l963_fin,963		;86c1   963
	defb 083h	;86c5   NEXT
	defb 000h
l963_fin:
; Nadie la mueve
l965:	defw l965_fin,965		;86c7   965
	defb 08bh,057h,0efh,011h,0f6h,057h,031h,0efh,011h,0dah	;86cb   IFW=0ANDW1=0THEN
	defb 00eh,08eh,003h	;86d5   910
	defb 000h
l965_fin:
; Devuelve el trozo de dibujo que tapaba, guardado en la pagina 0
l970:	defw l970_fin,970		;86d9   970
	defb 0d6h,028h,00fh,060h,02ch,00fh,070h,029h,0f2h,028h,00fh,0bfh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h	;86dd   COPY(96,112)-(191,CM*8+127),0TO(CX*8,CY*8),3
	defb 028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h	;86f5
	defb 000h
l970_fin:
; El sitio nuevo
l975:	defw l975_fin,975		;8703   975
	defb 043h,059h,0efh,043h,059h,0f1h,057h,03ah	;8707   CY=CY+W:
	defb 043h,058h,0efh,043h,058h,0f1h,057h,031h	;870f   CX=CX+W1
	defb 000h
l975_fin:
; Sin salirse por la izquierda
l980:	defw l980_fin,980		;8718   980
	defb 08bh,043h,058h,0f0h,011h,0dah	;871c   IFCX<0THEN
	defb 043h,058h,0efh,011h	;8722   CX=0
	defb 000h
l980_fin:
; Ni por la derecha: la ventana mide 12 casillas de las 32
l982:	defw l982_fin,982		;8727   982
	defb 08bh,043h,058h,0eeh,00fh,014h,0dah	;872b   IFCX>20THEN
	defb 043h,058h,0efh,00fh,014h	;8732   CX=20
	defb 000h
l982_fin:
; Ni por abajo
l984:	defw l984_fin,984		;8738   984
	defb 08bh,043h,059h,0eeh,00fh,00eh,0dah	;873c   IFCY>14THEN
	defb 043h,059h,0efh,00fh,00eh	;8743   CY=14
	defb 000h
l984_fin:
; Ni por arriba
l986:	defw l986_fin,986		;8749   986
	defb 08bh,043h,059h,0f0h,011h,0dah	;874d   IFCY<0THEN
	defb 043h,059h,0efh,011h	;8753   CY=0
	defb 000h
l986_fin:
; Guarda el dibujo que va a tapar ahora
l988:	defw l988_fin,988		;8758   988
	defb 0d6h,028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h,019h,0f1h,00fh,05fh,02ch,043h,059h	;875c   COPY(CX*8,CY*8)-(CX*8+95,CY*8+CM*8+15),3TO(96,112),0
	defb 0f3h,019h,0f1h,043h,04dh,0f3h,019h,0f1h,00fh,00fh,029h,02ch,014h,0d9h,028h,00fh,060h,02ch,00fh,070h,029h,02ch,011h	;8774
	defb 000h
l988_fin:
; Y mientras sigan puestas, a mirar otra vez
l990:	defw l990_fin,990		;878c   990
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,011h,0dah	;8790   IFPEEK(&HFCAB)=0THEN
	defb 00eh,018h,006h	;879b   1560
	defb 03ah,0a1h,089h,00eh,08eh,003h	;879e   ELSEGOTO910
	defb 000h
l990_fin:


; ===== CARGAR LO COMUN =====

prepara:
; Su comentario dice "ajustes iniciales"
l1000:	defw l1000_fin,1000		;87a5   1000
	defb 03ah,08fh,0e6h,020h,0bch,0aeh,0b7h,0beh,0afh,0c3h,0b2h	;87a9   ' ショキセッテイ
	defb 000h
l1000_fin:
;     Ajustes iniciales
; El canal 1, para escribir con PRINT sobre la pantalla grafica
l1010:	defw l1010_fin,1010		;87b5   1010
	defb 0b0h,022h,047h,052h,050h,03ah,022h,082h,09ch,0b3h,041h,053h,023h,012h	;87b9   OPEN"GRP:"FOROUTPUTAS#1
	defb 000h
l1010_fin:
; Las letras y el marco de la ventana, descomprimidos en la pagina 0
l1040:	defw l1040_fin,1040		;87c8   1040
	defb 020h,0d2h,050h,041h,047h,045h,02ch,014h,03ah	;87cc    SETPAGE,3:
	defb 09fh,03ah	;87d5   CLS:
	defb 0cfh,022h,041h,053h,043h,043h,02eh,043h,04fh,04dh,022h,02ch,053h,03ah	;87d7   BLOAD"ASCC.COM",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,011h,02ch,011h,029h	;87e5   _BIRON(3,0,0,0)
	defb 000h
l1040_fin:
; Repite un trozo de fondo liso cinco veces en la pagina 0: con el se borran las escenas
l1045:	defw l1045_fin,1045		;87f5   1045
	defb 082h,049h,0efh,011h,0d9h,015h,03ah	;87f9   FORI=0TO4:
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,077h,029h,02ch,011h,0d9h,028h,00fh,0c0h,02ch,049h	;8800   COPY(192,96)-(255,119),0TO(192,I*24+120),0:
	defb 0f3h,00fh,018h,0f1h,00fh,078h,029h,02ch,011h,03ah	;8818
	defb 083h	;8822   NEXT
	defb 000h
l1045_fin:
; Los nueve juegos de colores; pone el tercero
l1052:	defw l1052_fin,1052		;8824   1052
	defb 020h,0cfh,022h,041h,032h,02eh,050h,06ch,04ch,022h,03ah	;8828    BLOAD"A2.PlL":
	defb 08dh,00eh,0b6h,008h	;8833   GOSUB2230
	defb 000h
l1052_fin:
; Los kanji del cuarto
l1054:	defw l1054_fin,1054		;8838   1054
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;883c   SETPAGE,3:
	defb 0cfh,022h,06dh,072h,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;8844   BLOAD"mr-f.dat",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh,03ah	;8852   _KORON:
	defb 09fh	;8859   CLS
	defb 000h
l1054_fin:
; Pagina 3 otra vez
l1055:	defw l1055_fin,1055		;885b   1055
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h	;885f   SETPAGE3,3
	defb 000h
l1055_fin:
; Diez opciones y 21 avisos
l1060:	defw l1060_fin,1060		;8868   1060
	defb 086h,043h,04dh,024h,028h,00fh,00ah,029h,02ch,046h,028h,00fh,014h,029h	;886c   DIMCM$(10),F(20)
	defb 000h
l1060_fin:
; Aqui hubo algo
l1070:	defw l1070_fin,1070		;887b   1070
	defb 03ah,08fh,0e6h	;887f   '
	defb 000h
l1070_fin:
; Los avisos vienen de la VRAM, en 0x7000 de la pagina 0: ahi los dejan KZ.BAS y este mismo programa al cambiar de uno a otro
l1080:	defw l1080_fin,1080		;8883   1080
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;8887   SETPAGE,0:
	defb 082h,049h,0efh,011h,0d9h,01ah,03ah	;888f   FORI=0TO9:
	defb 046h,028h,049h,029h,0efh,0ffh,098h,028h,00ch,000h,070h,0f1h,049h,029h,03ah	;8896   F(I)=VPEEK(&H7000+I):
	defb 083h,03ah	;88a5   NEXT:
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;88a7   SETPAGE,3
	defb 000h
l1080_fin:
; Si F(5) vale 1 se viene de la biblioteca: los avisos valen
l1090:	defw l1090_fin,1090		;88af   1090
	defb 08bh,046h,028h,016h,029h,0f0h,0eeh,012h,0dah	;88b3   IFF(5)<>1THEN
	defb 049h,032h,0efh,011h	;88bc   I2=0
	defb 03ah,0a1h,049h,032h,0efh,012h,03ah	;88c0   ELSEI2=1:
	defb 089h,00eh,060h,004h	;88c7   GOTO1120
	defb 000h
l1090_fin:
; Los avisos, a cero, salvo los dos ultimos
l1115:	defw l1115_fin,1115		;88cc   1115
	defb 082h,049h,0efh,011h,0d9h,00fh,012h,03ah	;88d0   FORI=0TO18:
	defb 046h,028h,049h,029h,0efh,011h,03ah	;88d8   F(I)=0:
	defb 083h	;88df   NEXT
	defb 000h
l1115_fin:
; Todas las variables nombradas de antemano: el BASIC las encuentra antes
l1120:	defw l1120_fin,1120		;88e1   1120
	defb 043h,04dh,0efh,011h,03ah	;88e5   CM=0:
	defb 043h,058h,0efh,012h,03ah	;88ea   CX=1:
	defb 043h,059h,0efh,012h,03ah	;88ef   CY=1:
	defb 053h,043h,0efh,011h,03ah	;88f4   SC=0:
	defb 043h,030h,0efh,012h,03ah	;88f9   C0=1:
	defb 043h,031h,0efh,012h,03ah	;88fe   C1=1:
	defb 046h,028h,011h,029h,0efh,016h,03ah	;8903   F(0)=5:
	defb 057h,0efh,011h,03ah	;890a   W=0:
	defb 057h,031h,0efh,011h,03ah	;890e   W1=0:
	defb 053h,04eh,0efh,011h,03ah	;8913   SN=0:
	defb 053h,049h,0efh,011h,03ah	;8918   SI=0:
	defb 04dh,04dh,0efh,011h,03ah	;891d   MM=0:
	defb 04dh,043h,0efh,011h	;8922   MC=0
	defb 000h
l1120_fin:
; Las del texto, igual
l1125:	defw l1125_fin,1125		;8927   1125
	defb 04dh,058h,0efh,011h,03ah	;892b   MX=0:
	defb 04dh,059h,0efh,011h,03ah	;8930   MY=0:
	defb 047h,058h,0efh,011h,03ah	;8935   GX=0:
	defb 047h,059h,0efh,011h,03ah	;893a   GY=0:
	defb 058h,032h,0efh,011h,03ah	;893f   X2=0:
	defb 059h,032h,0efh,011h,03ah	;8944   Y2=0:
	defb 048h,050h,0efh,016h	;8949   HP=5
	defb 000h
l1125_fin:
; R#8 sin el bit 5: el color 0 vuelve a ser transparente. En los listados VDP(9) es el registro 8
l1130:	defw l1130_fin,1130		;894e   1130
	defb 0c8h,028h,01ah,029h,0efh,0c8h,028h,01ah,029h,0f6h,00ch,0dfh,000h	;8952   VDP(9)=VDP(9)AND&HDF
	defb 000h
l1130_fin:
; Y con el bit 1: sin sprites, que aqui no se usan; el VDP copia mas deprisa
l1140:	defw l1140_fin,1140		;8960   1140
	defb 0c8h,028h,01ah,029h,0efh,0c8h,028h,01ah,029h,0f7h,00ch,002h,000h	;8964   VDP(9)=VDP(9)OR&H2
	defb 000h
l1140_fin:
; Si se empieza el acto, a la primera escena
l1150:	defw l1150_fin,1150		;8972   1150
	defb 08bh,049h,032h,0efh,011h,0dah	;8976   IFI2=0THEN
	defb 00eh,064h,000h	;897c   100
	defb 000h
l1150_fin:
; Si no, otra vez los dibujos: el y su cuarto
l1160:	defw l1160_fin,1160		;8980   1160
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8984   SETPAGE,3:
	defb 09fh,03ah	;898c   CLS:
	defb 0cfh,022h,061h,032h,02dh,031h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;898e   BLOAD"a2-1.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;899c   _BIRON(3,0,2,0)
	defb 000h
l1160_fin:
; Y los sitios
l1170:	defw l1170_fin,1170		;89ac   1170
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;89b0   SETPAGE,3:
	defb 09fh,03ah	;89b8   CLS:
	defb 0cfh,022h,061h,032h,02dh,033h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;89ba   BLOAD"a2-3.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;89c8   _BIRON(3,0,1,0)
	defb 000h
l1170_fin:
; Y sale en la escuela, con los avisos puestos
l1180:	defw l1180_fin,1180		;89d8   1180
	defb 089h,00eh,0eeh,01bh	;89dc   GOTO7150
	defb 000h
l1180_fin:


; ===== EL MENU DE ORDENES =====

menu:
; Ensenia CM ordenes, leidas de los DATA que se hayan elegido con RESTORE, y devuelve en SC la escogida
l1500:	defw l1500_fin,1500		;89e1   1500
	defb 03ah,08fh,0e6h,020h,043h,04fh,04dh,020h,0c3h,0b2h,0b7h,0deh	;89e5   ' COM テイキ゛
	defb 000h
l1500_fin:
;     Definir las ordenes
; Lee los nombres
l1510:	defw l1510_fin,1510		;89f2   1510
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;89f6   FORI=1TOCM:
	defb 087h,049h,024h,03ah	;89fe   READI$:
	defb 043h,04dh,024h,028h,049h,029h,0efh,049h,024h,03ah	;8a02   CM$(I)=I$:
	defb 083h	;8a0c   NEXT
	defb 000h
l1510_fin:
; Se monta en la pagina 0, que no se ve; marcada, la primera
l1520:	defw l1520_fin,1520		;8a0e   1520
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;8a12   SETPAGE,0:
	defb 043h,031h,0efh,012h,03ah	;8a1a   C1=1:
	defb 043h,030h,0efh,012h	;8a1f   C0=1
	defb 000h
l1520_fin:
; Un renglon vacio de ventana por cada orden
l1530:	defw l1530_fin,1530		;8a24   1530
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;8a28   FORI=1TOCM:
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,0d9h,028h,011h,02ch,049h,0f3h,019h	;8a30   COPY(0,96)-(95,103),0TO(0,I*8+112),0:
	defb 0f1h,00fh,070h,029h,02ch,011h,03ah	;8a48
	defb 083h	;8a4f   NEXT
	defb 000h
l1530_fin:
; Y el borde de abajo
l1535:	defw l1535_fin,1535		;8a51   1535
	defb 0d6h,028h,011h,02ch,00fh,068h,029h,0f2h,028h,00fh,05fh,02ch,00fh,06fh,029h,02ch,011h,0d9h,028h,011h,02ch,043h,04dh,0f3h	;8a55   COPY(0,104)-(95,111),0TO(0,CM*8+120),0
	defb 019h,0f1h,00fh,078h,029h,02ch,011h	;8a6d
	defb 000h
l1535_fin:
; Los nombres, con las letras del propio ordenador
l1540:	defw l1540_fin,1540		;8a75   1540
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;8a79   FORI=1TOCM:
	defb 0c2h,028h,019h,02ch,049h,0f3h,019h,0f1h,00fh,070h,029h,03ah	;8a81   PSET(8,I*8+112):
	defb 091h,023h,012h,02ch,043h,04dh,024h,028h,049h,029h,03ah	;8a8d   PRINT#1,CM$(I):
	defb 083h,03ah	;8a98   NEXT:
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;8a9a   SETPAGE,3
	defb 000h
l1540_fin:
; Guarda lo que la ventana va a tapar
l1550:	defw l1550_fin,1550		;8aa2   1550
	defb 0d6h,028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h,019h,0f1h,00fh,05fh,02ch,043h,059h	;8aa6   COPY(CX*8,CY*8)-(CX*8+95,CY*8+CM*8+15),3TO(96,112),0
	defb 0f3h,019h,0f1h,043h,04dh,0f3h,019h,0f1h,00fh,00fh,029h,02ch,014h,0d9h,028h,00fh,060h,02ch,00fh,070h,029h,02ch,011h	;8abe
	defb 000h
l1550_fin:
; Y la pone encima
l1560:	defw l1560_fin,1560		;8ad6   1560
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,05fh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h,028h	;8ada   COPY(0,112)-(95,CM*8+127),0TO(CX*8,CY*8),3,TPSET
	defb 043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,02ch,054h,0c2h	;8af2
	defb 000h
l1560_fin:
; Marca la orden cambiando sus colores con XOR
l1570:	defw l1570_fin,1570		;8b02   1570
	defb 0afh,028h,043h,058h,0f3h,019h,0f1h,019h,02ch,043h,059h,0f3h,019h,0f1h,043h,031h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h	;8b06   LINE(CX*8+8,CY*8+C1*8)-(CX*8+87,CY*8+C1*8+7),5,BF,XOR
	defb 019h,0f1h,00fh,057h,02ch,043h,059h,0f3h,019h,0f1h,043h,031h,0f3h,019h,0f1h,018h,029h,02ch,016h,02ch,042h,046h,02ch,0f8h	;8b1e
	defb 000h
l1570_fin:
; Con las mayusculas puestas, a mover la ventana
l1575:	defw l1575_fin,1575		;8b37   1575
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,012h,0dah	;8b3b   IFPEEK(&HFCAB)=1THEN
	defb 00eh,084h,003h	;8b46   900
	defb 000h
l1575_fin:
; Primero el teclado
l1580:	defw l1580_fin,1580		;8b4a   1580
	defb 043h,030h,0efh,043h,031h,03ah	;8b4e   C0=C1:
	defb 049h,0efh,011h	;8b54   I=0
	defb 000h
l1580_fin:
; Cursores o palanca
l1582:	defw l1582_fin,1582		;8b58   1582
	defb 053h,030h,0efh,0ffh,0a2h,028h,049h,029h	;8b5c   S0=STICK(I)
	defb 000h
l1582_fin:
; Las mayusculas, otra vez
l1585:	defw l1585_fin,1585		;8b65   1585
	defb 08bh,020h,0ffh,097h,028h,00ch,0abh,0fch,029h,0f0h,0eeh,011h,0dah	;8b69   IF PEEK(&HFCAB)<>0THEN
	defb 00eh,084h,003h	;8b76   900
	defb 000h
l1585_fin:
; Arriba
l1590:	defw l1590_fin,1590		;8b7a   1590
	defb 08bh,053h,030h,0efh,012h,0dah	;8b7e   IFS0=1THEN
	defb 043h,031h,0efh,043h,031h,0f2h,012h,03ah	;8b84   C1=C1-1:
	defb 089h,00eh,05eh,006h	;8b8c   GOTO1630
	defb 000h
l1590_fin:
; Abajo
l1600:	defw l1600_fin,1600		;8b91   1600
	defb 08bh,053h,030h,0efh,016h,0dah	;8b95   IFS0=5THEN
	defb 043h,031h,0efh,043h,031h,0f1h,012h,03ah	;8b9b   C1=C1+1:
	defb 089h,00eh,05eh,006h	;8ba3   GOTO1630
	defb 000h
l1600_fin:
; La barra o el boton eligen
l1610:	defw l1610_fin,1610		;8ba8   1610
	defb 08bh,0ffh,0a3h,028h,049h,029h,0dah	;8bac   IFSTRIG(I)THEN
	defb 053h,043h,0efh,043h,031h,03ah	;8bb3   SC=C1:
	defb 089h,00eh,086h,006h	;8bb9   GOTO1670
	defb 000h
l1610_fin:
; Y luego el mando
l1615:	defw l1615_fin,1615		;8bbe   1615
	defb 049h,0efh,049h,0f1h,012h,03ah	;8bc2   I=I+1:
	defb 08bh,049h,0eeh,012h,0dah	;8bc8   IFI>1THEN
	defb 00eh,02ch,006h	;8bcd   1580
	defb 000h
l1615_fin:
; Sigue mirando
l1620:	defw l1620_fin,1620		;8bd1   1620
	defb 089h,00eh,02eh,006h	;8bd5   GOTO1582
	defb 000h
l1620_fin:
; De la primera hacia arriba se pasa a la ultima
l1630:	defw l1630_fin,1630		;8bda   1630
	defb 08bh,043h,031h,0f0h,012h,0dah	;8bde   IFC1<1THEN
	defb 043h,031h,0efh,043h,04dh	;8be4   C1=CM
	defb 000h
l1630_fin:
; Y al reves
l1640:	defw l1640_fin,1640		;8bea   1640
	defb 08bh,043h,031h,0eeh,043h,04dh,0dah	;8bee   IFC1>CMTHEN
	defb 043h,031h,0efh,012h	;8bf5   C1=1
	defb 000h
l1640_fin:
; Desmarca la de antes: el mismo XOR la deja como estaba
l1650:	defw l1650_fin,1650		;8bfa   1650
	defb 0afh,028h,043h,058h,0f3h,019h,0f1h,019h,02ch,043h,059h,0f3h,019h,0f1h,043h,030h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h	;8bfe   LINE(CX*8+8,CY*8+C0*8)-(CX*8+87,CY*8+C0*8+7),5,BF,XOR
	defb 019h,0f1h,00fh,057h,02ch,043h,059h,0f3h,019h,0f1h,043h,030h,0f3h,019h,0f1h,018h,029h,02ch,016h,02ch,042h,046h,02ch,0f8h	;8c16
	defb 000h
l1650_fin:
; Y marca la nueva
l1660:	defw l1660_fin,1660		;8c2f   1660
	defb 089h,00eh,022h,006h	;8c33   GOTO1570
	defb 000h
l1660_fin:
; Elegida: devuelve el dibujo de debajo
l1670:	defw l1670_fin,1670		;8c38   1670
	defb 0d6h,028h,00fh,060h,02ch,00fh,070h,029h,0f2h,028h,00fh,0bfh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h	;8c3c   COPY(96,112)-(191,CM*8+127),0TO(CX*8,CY*8),3:
	defb 028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,03ah	;8c54
	defb 08eh	;8c62   RETURN
	defb 000h
l1670_fin:


; ===== BORRAR Y APAGAR =====

borra_escena:
; Quita la escena de izquierda a derecha, con un barrido
l2000:	defw l2000_fin,2000		;8c64   2000
	defb 03ah,08fh,0e6h,020h,043h,04ch,053h	;8c68   ' CLS
	defb 000h
l2000_fin:
; De 8 en 8 puntos
l2010:	defw l2010_fin,2010		;8c70   2010
	defb 082h,049h,0efh,011h,0d9h,00fh,01eh	;8c74   FORI=0TO30
	defb 000h
l2010_fin:
; Un bloque de fondo liso cada vez
l2020:	defw l2020_fin,2020		;8c7c   2020
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,011h,0d9h,028h,049h,0f3h,019h,02ch	;8c80   COPY(192,96)-(255,207),0TO(I*8,16),3,TPSET
	defb 00fh,010h,029h,02ch,014h,02ch,054h,0c2h	;8c98
	defb 000h
l2020_fin:
; Hasta el borde
l2030:	defw l2030_fin,2030		;8ca1   2030
	defb 083h,03ah	;8ca5   NEXT:
	defb 08eh	;8ca7   RETURN
	defb 000h
l2030_fin:

borra_escena_ya:
; Quita la escena de golpe
l2040:	defw l2040_fin,2040		;8ca9   2040
	defb 0afh,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,00fh,07fh,029h,02ch,011h,02ch,042h,046h,03ah	;8cad   LINE(16,16)-(239,127),0,BF:
	defb 08eh	;8cc3   RETURN
	defb 000h
l2040_fin:

borra_texto:
; Limpia los tres renglones
l2050:	defw l2050_fin,2050		;8cc5   2050
	defb 0afh,028h,00fh,018h,02ch,00fh,088h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;8cc9   LINE(24,136)-(231,191),0,BF:
	defb 08eh	;8cdf   RETURN
	defb 000h
l2050_fin:

enciende_pantalla:
; Un ratito y enciende la pantalla
l2100:	defw l2100_fin,2100		;8ce1   2100
	defb 057h,0efh,00fh,0c8h,03ah	;8ce5   W=200:
	defb 08dh,00eh,012h,002h,03ah	;8cea   GOSUB530:
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f7h,00ch,040h,000h,03ah	;8cef   VDP(1)=VDP(1)OR&H40:
	defb 08eh	;8cfd   RETURN
	defb 000h
l2100_fin:

apaga_pantalla:
; La apaga: asi no se ve como se dibuja la siguiente
l2110:	defw l2110_fin,2110		;8cff   2110
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f6h,00ch,0bfh,000h,03ah	;8d03   VDP(1)=VDP(1)AND&HBF:
	defb 08eh	;8d11   RETURN
	defb 000h
l2110_fin:


; ===== LOS COLORES =====
; Los juegos de colores, 32 bytes cada uno, que se leyeron del disco
l2200:	defw l2200_fin,2200		;8d13   2200   (nadie salta aqui)
	defb 03ah,08fh,0e6h,050h,04ch,045h,054h	;8d17   'PLET
	defb 000h
l2200_fin:

colores_1:
; Pone el primero donde los busca el BASIC, en 0x7680 de la VRAM, y COLOR=RESTORE los manda al VDP
l2210:	defw l2210_fin,2210		;8d1f   2210
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d23   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,000h,0d6h,0f1h,049h,029h,03ah	;8d2b   VPOKE&H7680+I,PEEK(&HD600+I):
	defb 083h,03ah	;8d3c   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d3e   COLOR=RESTORE:
	defb 08eh	;8d42   RETURN
	defb 000h
l2210_fin:

colores_2:
; El segundo: casi toda la aventura
l2220:	defw l2220_fin,2220		;8d44   2220
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d48   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,020h,0d6h,0f1h,049h,029h,03ah	;8d50   VPOKE&H7680+I,PEEK(&HD620+I):
	defb 083h,03ah	;8d61   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d63   COLOR=RESTORE:
	defb 08eh	;8d67   RETURN
	defb 000h
l2220_fin:

colores_3:
; El tercero
l2230:	defw l2230_fin,2230		;8d69   2230
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d6d   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,040h,0d6h,0f1h,049h,029h,03ah	;8d75   VPOKE&H7680+I,PEEK(&HD640+I):
	defb 083h,03ah	;8d86   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d88   COLOR=RESTORE:
	defb 08eh	;8d8c   RETURN
	defb 000h
l2230_fin:

colores_4:
; El cuarto
l2240:	defw l2240_fin,2240		;8d8e   2240   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d92   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,060h,0d6h,0f1h,049h,029h,03ah	;8d9a   VPOKE&H7680+I,PEEK(&HD660+I):
	defb 083h,03ah	;8dab   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8dad   COLOR=RESTORE:
	defb 08eh	;8db1   RETURN
	defb 000h
l2240_fin:

colores_5:
; El quinto
l2250:	defw l2250_fin,2250		;8db3   2250   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8db7   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,080h,0d6h,0f1h,049h,029h,03ah	;8dbf   VPOKE&H7680+I,PEEK(&HD680+I):
	defb 083h,03ah	;8dd0   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8dd2   COLOR=RESTORE:
	defb 08eh	;8dd6   RETURN
	defb 000h
l2250_fin:

colores_6:
; El sexto
l2260:	defw l2260_fin,2260		;8dd8   2260   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8ddc   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0a0h,0d6h,0f1h,049h,029h,03ah	;8de4   VPOKE&H7680+I,PEEK(&HD6A0+I):
	defb 083h,03ah	;8df5   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8df7   COLOR=RESTORE:
	defb 08eh	;8dfb   RETURN
	defb 000h
l2260_fin:

colores_7:
; El septimo
l2270:	defw l2270_fin,2270		;8dfd   2270
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8e01   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0c0h,0d6h,0f1h,049h,029h,03ah	;8e09   VPOKE&H7680+I,PEEK(&HD6C0+I):
	defb 083h,03ah	;8e1a   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8e1c   COLOR=RESTORE:
	defb 08eh	;8e20   RETURN
	defb 000h
l2270_fin:

colores_8:
; El octavo
l2280:	defw l2280_fin,2280		;8e22   2280
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8e26   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0e0h,0d6h,0f1h,049h,029h,03ah	;8e2e   VPOKE&H7680+I,PEEK(&HD6E0+I):
	defb 083h,03ah	;8e3f   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8e41   COLOR=RESTORE:
	defb 08eh	;8e45   RETURN
	defb 000h
l2280_fin:


; ===== LOS DIBUJOS DEL ACTO =====
; El en su cuarto
l4000:	defw l4000_fin,4000		;8e47   4000
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8e4b   SETPAGE,3:
	defb 09fh,03ah	;8e53   CLS:
	defb 0cfh,022h,061h,032h,02dh,031h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;8e55   BLOAD"a2-1.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;8e63   _BIRON(3,0,2,0)
	defb 000h
l4000_fin:
; El parque, las tiendas, la puerta de la hermana, los edificios y la escuela
l4010:	defw l4010_fin,4010		;8e73   4010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8e77   SETPAGE,3:
	defb 09fh,03ah	;8e7f   CLS:
	defb 0cfh,022h,061h,032h,02dh,033h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;8e81   BLOAD"a2-3.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;8e8f   _BIRON(3,0,1,0)
	defb 000h
l4010_fin:


; ===== EL CUARTO =====

cuarto:
; Sitio 1. F(15), cuanto se ha escuchado; F(16), si ya se ha pensado
l5000:	defw l5000_fin,5000		;8e9f   5000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;8ea3   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;8eab   F(16)=0:
	defb 046h,028h,011h,029h,0efh,012h,03ah	;8eb3   F(0)=1:
	defb 03ah,08fh,0e6h,023h,031h	;8eba   '#1
	defb 000h
l5000_fin:
; Lo dibuja a oscuras
l5030:	defw l5030_fin,5030		;8ec0   5030
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;8ec4   SETPAGE3,3:
	defb 09fh,03ah	;8ecd   CLS:
	defb 08dh,00eh,086h,015h,03ah	;8ecf   GOSUB5510:
	defb 08dh,00eh,0b6h,008h,03ah	;8ed4   GOSUB2230:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,014h,029h	;8ed9   _FO(-1,20)
	defb 000h
l5030_fin:
; Y lo enciende
l5040:	defw l5040_fin,5040		;8ee4   5040
	defb 08dh,00eh,034h,008h,03ah	;8ee8   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00fh,029h	;8eed   _FI(-1,15)
	defb 000h
l5040_fin:

cuarto_menu:
; Mirar, escuchar, quedarse quieto, irse
l5100:	defw l5100_fin,5100		;8ef8   5100
	defb 020h,08dh,00eh,002h,008h,03ah	;8efc    GOSUB2050:
	defb 043h,04dh,0efh,015h,03ah	;8f02   CM=4:
	defb 08ch,00eh,0f6h,013h,03ah	;8f07   RESTORE5110:
	defb 08dh,00eh,0dch,005h,03ah	;8f0c   GOSUB1500:
	defb 089h,00eh,000h,014h	;8f11   GOTO5120
	defb 000h
l5100_fin:
; Sus nombres
l5110:	defw l5110_fin,5110		;8f16   5110
	defb 084h,020h,0f0h,0f9h,02ch,097h,098h,02ch,09ch,0deh,08fh,0e4h,09ch,0e3h,092h,0f9h,02ch,092h,0e4h,0deh,093h,09dh,0f9h	;8f1a   DATA みる,きく,し゛っとしている,いと゛うする
	defb 000h
l5110_fin:
;     Quedarse quieto
;     Moverse
; A donde lleva cada una
l5120:	defw l5120_fin,5120		;8f32   5120
	defb 095h,053h,043h,089h,00eh,00ah,014h,02ch,00eh,046h,014h,02ch,00eh,0aah,014h,02ch,00eh,058h,01bh	;8f36   ONSCGOTO5130,5190,5290,7000
	defb 000h
l5120_fin:
; Mirar
l5130:	defw l5130_fin,5130		;8f4a   5130
	defb 03ah,08fh,0e6h,0f0h,0f9h	;8f4e   'みる
	defb 000h
l5130_fin:
; Alrededor o la pared
l5140:	defw l5140_fin,5140		;8f54   5140
	defb 020h,043h,04dh,0efh,013h,03ah	;8f58    CM=2:
	defb 08ch,00eh,01eh,014h,03ah	;8f5e   RESTORE5150:
	defb 08dh,00eh,0dch,005h,03ah	;8f63   GOSUB1500:
	defb 089h,00eh,028h,014h	;8f68   GOTO5160
	defb 000h
l5140_fin:
; Sus nombres
l5150:	defw l5150_fin,5150		;8f6d   5150
	defb 084h,020h,091h,0e0h,0f8h,02ch,096h,0edh,0deh	;8f71   DATA あたり,かへ゛
	defb 000h
l5150_fin:
;     Alrededor
; A donde llevan
l5160:	defw l5160_fin,5160		;8f7b   5160
	defb 095h,053h,043h,089h,00eh,032h,014h,02ch,00eh,03ch,014h	;8f7f   ONSCGOTO5170,5180
	defb 000h
l5160_fin:
; Un cuarto a oscuras
l5170:	defw l5170_fin,5170		;8f8b   5170
	defb 04dh,024h,0efh,022h,030h,093h,09dh,04dh,092h,051h,052h,0e0h,0deh,0a1h,022h,03ah	;8f8f   M$="0うすMいQRた゛。":
	defb 08dh,00eh,0c8h,000h,03ah	;8f9f   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8fa4   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;8fa9   GOSUB500:
	defb 089h,00eh,0ech,013h	;8fae   GOTO5100
	defb 000h
l5170_fin:
;     Un cuarto en penumbra.
; Al otro lado esta el de la hermana
l5180:	defw l5180_fin,5180		;8fb3   5180
	defb 04dh,024h,0efh,022h,030h,09ah,0e9h,04fh,0e9h,020h,0f1h,09ah,093h,0eah,020h,050h,0e9h,051h,052h,0a1h,022h,03ah	;8fb7   M$="0このOの むこうは PのQR。":
	defb 08dh,00eh,0c8h,000h,03ah	;8fcd   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8fd2   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;8fd7   GOSUB500:
	defb 089h,00eh,0ech,013h	;8fdc   GOTO5100
	defb 000h
l5180_fin:
;     Al otro lado de esta pared esta el cuarto de mi hermana.
; Escuchar
l5190:	defw l5190_fin,5190		;8fe1   5190
	defb 03ah,08fh,0e6h,097h,098h	;8fe5   'きく
	defb 000h
l5190_fin:
; Cada vez se oye algo distinto
l5200:	defw l5200_fin,5200		;8feb   5200
	defb 095h,046h,028h,00fh,00fh,029h,089h,00eh,064h,014h,02ch,00eh,06eh,014h,02ch,00eh,082h,014h,02ch,00eh,096h,014h,02ch,00eh	;8fef   ONF(15)GOTO5220,5230,5250,5270,5280
	defb 0a0h,014h	;9007
	defb 000h
l5200_fin:
; Las voces de sus padres, en el piso de abajo
l5210:	defw l5210_fin,5210		;900a   5210
	defb 04dh,024h,0efh,022h,030h,041h,053h,096h,0f7h,020h,054h,055h,0e9h,056h,096h,0deh,020h,057h,09ah,094h,0e3h,098h,0f9h,0a1h	;900e   M$="0ASから TUのVか゛ Wこえてくる。":
	defb 022h,03ah	;9026
	defb 08dh,00eh,0c8h,000h,03ah	;9028   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;902d   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9032   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;9037   F(15)=1:
	defb 089h,00eh,0ech,013h	;903f   GOTO5100
	defb 000h
l5210_fin:
;     De la planta baja llega la voz de mis padres.
; Su madre, a punto de llorar
l5220:	defw l5220_fin,5220		;9044   5220
	defb 04dh,024h,0efh,022h,030h,059h,0e9h,056h,0eah,020h,092h,0efh,0e6h,0f3h,020h,07eh,097h,0e0h,0deh,09ch,09fh,093h,0e3h,0deh	;9048   M$="0YのVは いまにも ~きた゛しそうて゛、}は なんた゛か MいZ[になってしまう。":
	defb 0a4h,07dh,0eah,020h,0e5h,0fdh,0e0h,0deh,096h,020h,04dh,092h,05ah,05bh,0e6h,0e5h,08fh,0e3h,09ch,0efh,093h,0a1h,022h,03ah	;9060
	defb 08dh,00eh,0c8h,000h,03ah	;9078   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;907d   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9082   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,013h,03ah	;9087   F(15)=2:
	defb 089h,00eh,0ech,013h	;908f   GOTO5100
	defb 000h
l5220_fin:
;     Mi madre esta a punto de llorar, y a mi me entra una pena...
; La discusion: "Por que? Por que Yoshitaka tambien...?"
l5230:	defw l5230_fin,5230		;9094   5230
	defb 04dh,024h,0efh,022h,030h,059h,083h,0e4h,0deh,093h,09ch,0e3h,0a4h,032h,0e4h,0deh,093h,09ch,0e3h,0a4h,05ch,05dh,0efh,0e3h	;9098   M$="0Y♦と゛うして、2と゛うして、\]まて゛・・・○":
	defb 0deh,0a5h,0a5h,0a5h,084h,022h,03ah	;90b0
	defb 08dh,00eh,0c8h,000h,03ah	;90b7   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;90bc   W=200:
	defb 08dh,00eh,0f4h,001h	;90c1   GOSUB500
	defb 000h
l5230_fin:
;     Madre: "Por que? Por que Yoshitaka tambien...?"
; El padre: "Calmate"
l5232:	defw l5232_fin,5232		;90c6   5232
	defb 04dh,024h,0efh,022h,030h,058h,083h,095h,0e1h,0e2h,099h,084h,022h,03ah	;90ca   M$="0X♦おちつけ○":
	defb 08dh,00eh,0c8h,000h,03ah	;90d8   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;90dd   W=200:
	defb 08dh,00eh,0f4h,001h	;90e2   GOSUB500
	defb 000h
l5232_fin:
;     Padre: "Calmate."
; La madre: "Pero es que Yoshimi tambien esta asi..."
l5234:	defw l5234_fin,5234		;90e7   5234
	defb 04dh,024h,0efh,022h,030h,059h,083h,0e3h,0deh,0f3h,0a4h,032h,0e3h,0deh,0f3h,0a4h,05ch,05eh,0f3h,0a4h,091h,0fdh,0e5h,0ech	;90eb   M$="0Y♦て゛も、2て゛も、\^も、あんなふうた゛し○":
	defb 093h,0e0h,0deh,09ch,084h,022h,03ah	;9103
	defb 08dh,00eh,0c8h,000h,03ah	;910a   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;910f   W=200:
	defb 08dh,00eh,0f4h,001h	;9114   GOSUB500
	defb 000h
l5234_fin:
;     Madre: "Pero es que... Yoshimi tambien esta asi..."
; El padre: "No digas eso, que eres su madre"
l5236:	defw l5236_fin,5236		;9119   5236
	defb 04dh,024h,0efh,022h,030h,058h,083h,0eah,0deh,096h,0a1h,032h,059h,055h,0e9h,095h,0efh,094h,096h,0deh,0a4h,09fh,0fdh,0e5h	;911d   M$="0X♦は゛か。2YUのおまえか゛、そんな_いかたをするんし゛ゃないよ○":
	defb 05fh,092h,096h,0e0h,086h,09dh,0f9h,0fdh,09ch,0deh,08ch,0e5h,092h,0f6h,084h,022h,03ah	;9135
	defb 08dh,00eh,0c8h,000h,03ah	;9146   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;914b   W=200:
	defb 08dh,00eh,0f4h,001h	;9150   GOSUB500
	defb 000h
l5236_fin:
;     Padre: "Tonta. Eres su madre: no hables asi."
; La madre: "Pero ver un samurai no es normal"
l5238:	defw l5238_fin,5238		;9155   5238
	defb 04dh,024h,0efh,022h,030h,059h,083h,0e3h,0deh,0f3h,0a4h,0bbh,0d1h,0d7h,0b2h,096h,0deh,0f0h,094h,0f9h,0e5h,0fdh,0e3h,0a4h	;9159   M$="0Y♦て゛も、サムライか゛みえるなんて、せ゛ったい、おかしいわ・・・。○":
	defb 09eh,0deh,08fh,0e0h,092h,0a4h,095h,096h,09ch,092h,0fch,0a5h,0a5h,0a5h,0a1h,084h,022h,03ah	;9171
	defb 08dh,00eh,0c8h,000h,03ah	;9183   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9188   W=200:
	defb 08dh,00eh,0f4h,001h	;918d   GOSUB500
	defb 000h
l5238_fin:
;     Madre: "Pero ver un samurai no es normal, no lo es..."
; Y le echa la culpa a la familia de el. Las seis frases van seguidas
l5240:	defw l5240_fin,5240		;9192   5240
	defb 04dh,024h,0efh,022h,030h,059h,083h,0e8h,094h,0a4h,032h,091h,0e5h,0e0h,0e9h,020h,060h,061h,0e6h,020h,09fh,093h,092h,08fh	;9196   M$="0Y♦ねえ、2あなたの `aに そういったおかしいbか゛いるんし゛ゃないの♣○":
	defb 0e0h,095h,096h,09ch,092h,062h,096h,0deh,092h,0f9h,0fdh,09ch,0deh,08ch,0e5h,092h,0e9h,082h,084h,022h,03ah	;91ae
	defb 08dh,00eh,0c8h,000h,03ah	;91c3   GOSUB200:
	defb 046h,028h,00fh,00fh,029h,0efh,014h,03ah	;91c8   F(15)=3:
	defb 057h,0efh,00fh,0c8h,03ah	;91d0   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;91d5   GOSUB500:
	defb 089h,00eh,0ech,013h	;91da   GOTO5100
	defb 000h
l5240_fin:
;     Madre: "Oye, no habra en tu familia alguien que no este bien?"
; Del padre solo se oye que le tiembla la voz
l5250:	defw l5250_fin,5250		;91df   5250
	defb 04dh,024h,0efh,022h,030h,09fh,0e9h,091h,0e4h,0e9h,058h,0e9h,056h,0eah,020h,0ech,0f9h,094h,0e3h,092h,0e3h,020h,057h,097h	;91e3   M$="0そのあとのXのVは ふるえていて Wきとれなかった。":
	defb 0e4h,0fah,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;91fb
	defb 08dh,00eh,0c8h,000h,03ah	;9204   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9209   W=200:
	defb 08dh,00eh,0f4h,001h	;920e   GOSUB500
	defb 000h
l5250_fin:
;     Lo que dijo mi padre despues no se entendio: le temblaba la voz.
; Y la madre sigue llorando
l5260:	defw l5260_fin,5260		;9213   5260
	defb 04dh,024h,0efh,022h,030h,09fh,09ch,0e3h,0a4h,032h,0e5h,0e6h,096h,086h,020h,05fh,092h,0e5h,096h,0deh,0f7h,07eh,097h,09ch	;9217   M$="0そして、2なにかを _いなか゛ら~きし゛ゃくるYのVか゛ いつまて゛も つつ゛いた。":
	defb 0deh,08ch,098h,0f9h,059h,0e9h,056h,096h,0deh,020h,092h,0e2h,0efh,0e3h,0deh,0f3h,020h,0e2h,0e2h,0deh,092h,0e0h,0a1h,022h	;922f
	defb 03ah	;9247
	defb 08dh,00eh,0c8h,000h,03ah	;9248   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;924d   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9252   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,015h,03ah	;9257   F(15)=4:
	defb 089h,00eh,0ech,013h	;925f   GOTO5100
	defb 000h
l5260_fin:
;     Y mi madre siguio llorando y diciendo cosas, sin parar.
; El se tapa los oidos
l5270:	defw l5270_fin,5270		;9264   5270
	defb 04dh,024h,0efh,022h,030h,07dh,0eah,0a4h,063h,05bh,0e9h,051h,052h,0e9h,04dh,04eh,0e9h,06fh,0e3h,0deh,020h,064h,086h,0ech	;9268   M$="0}は、c[のQRのMNのoて゛ dをふさいて゛、し゛っとしていた。":
	defb 09bh,092h,0e3h,0deh,0a4h,09ch,0deh,08fh,0e4h,09ch,0e3h,092h,0e0h,0a1h,022h,03ah	;9280
	defb 08dh,00eh,0c8h,000h,03ah	;9290   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9295   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;929a   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,016h,03ah	;929f   F(15)=5:
	defb 089h,00eh,0ech,013h	;92a7   GOTO5100
	defb 000h
l5270_fin:
;     Me tape los oidos y me quede quieto en la oscuridad de mi cuarto.
; Y se sigue oyendo
l5280:	defw l5280_fin,5280		;92ac   5280
	defb 04dh,024h,0efh,022h,030h,064h,086h,020h,0ech,09bh,092h,0e3h,0deh,092h,0e3h,0f3h,0a4h,056h,096h,0deh,020h,057h,09ah,094h	;92b0   M$="0dを ふさいて゛いても、Vか゛ Wこえる。":
	defb 0f9h,0a1h,022h,03ah	;92c8
	defb 08dh,00eh,0c8h,000h,03ah	;92cc   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;92d1   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;92d6   GOSUB500:
	defb 089h,00eh,0ech,013h	;92db   GOTO5100
	defb 000h
l5280_fin:
;     Aunque me tape los oidos, oigo las voces.
; Quedarse quieto
l5290:	defw l5290_fin,5290		;92e0   5290
	defb 03ah,08fh,0e6h,09ch,0deh,08fh,0e4h	;92e4   'し゛っと
	defb 000h
l5290_fin:
;     Quieto
; La segunda vez puede pasar algo
l5300:	defw l5300_fin,5300		;92ec   5300
	defb 08bh,046h,028h,00fh,010h,029h,0efh,012h,089h,00eh,0c8h,014h	;92f0   IFF(16)=1GOTO5320
	defb 000h
l5300_fin:
; Se pregunta que le esta pasando
l5310:	defw l5310_fin,5310		;92fd   5310
	defb 04dh,024h,0efh,022h,030h,051h,052h,0e3h,0deh,020h,065h,094h,0e3h,092h,0e0h,0a1h,031h,032h,07dh,0eah,0a4h,092h,08fh,0e0h	;9301   M$="0QRて゛ eえていた。12}は、いったいと゛うしちまったんた゛。":
	defb 092h,0e4h,0deh,093h,09ch,0e1h,0efh,08fh,0e0h,0fdh,0e0h,0deh,0a1h,022h,03ah	;9319
	defb 08dh,00eh,0c8h,000h,03ah	;9328   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;932d   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9332   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,012h,03ah	;9337   F(16)=1:
	defb 089h,00eh,0ech,013h	;933f   GOTO5100
	defb 000h
l5310_fin:
;     Me puse a pensar en mi cuarto. / Que me esta pasando?
; Si la hermana ya ha hablado y aun no hay espada, sale el samurai
l5320:	defw l5320_fin,5320		;9344   5320
	defb 08bh,046h,028h,012h,029h,0efh,012h,0f6h,046h,028h,013h,029h,0efh,011h,0dah	;9348   IFF(1)=1ANDF(2)=0THEN
	defb 00eh,0d2h,014h	;9357   5330
	defb 03ah,0a1h,00eh,0beh,014h	;935a   ELSE5310
	defb 000h
l5320_fin:
; A negro
l5330:	defw l5330_fin,5330		;9360   5330
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00fh,029h,03ah	;9364   _FO(-1,15):
	defb 08dh,00eh,03eh,008h,03ah	;936f   GOSUB2110:
	defb 08dh,00eh,0f8h,007h	;9374   GOSUB2040
	defb 000h
l5330_fin:
; El samurai en llamas, la espada y las caras
l5340:	defw l5340_fin,5340		;9379   5340
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;937d   SETPAGE,3:
	defb 09fh,03ah	;9385   CLS:
	defb 0cfh,022h,061h,032h,02dh,032h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;9387   BLOAD"a2-2.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h,03ah	;9395   _BIRON(3,0,1,0):
	defb 09fh	;93a5   CLS
	defb 000h
l5340_fin:
; El plano se desplaza, los ojos se mueven y aparece el, con su musica
l5350:	defw l5350_fin,5350		;93a7   5350
	defb 08dh,00eh,086h,015h,03ah	;93ab   GOSUB5510:
	defb 08dh,00eh,034h,008h,03ah	;93b0   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,019h,029h,03ah	;93b5   _FI(-1,8):
	defb 053h,04eh,0efh,014h,03ah	;93bf   SN=3:
	defb 08dh,00eh,058h,002h,03ah	;93c4   GOSUB600:
	defb 08dh,00eh,090h,015h,03ah	;93c9   GOSUB5520:
	defb 057h,0efh,01ch,0e8h,003h,03ah	;93ce   W=1000:
	defb 08dh,00eh,012h,002h,03ah	;93d4   GOSUB530:
	defb 08dh,00eh,0c2h,015h,03ah	;93d9   GOSUB5570:
	defb 08dh,00eh,09ah,015h,03ah	;93de   GOSUB5530:
	defb 057h,0efh,01ch,02ch,001h,03ah	;93e3   W=300:
	defb 08dh,00eh,0f4h,001h	;93e9   GOSUB500
	defb 000h
l5350_fin:
; "Otra vez tu? Desaparece. Y si no, matame. Ya me da igual."
l5360:	defw l5360_fin,5360		;93ee   5360
	defb 04dh,024h,0efh,022h,030h,0a2h,0efh,0e0h,020h,091h,0f7h,0fch,0fah,0e0h,096h,0a5h,0a5h,0a5h,0a1h,032h,031h,020h,04ch,094h	;93f2   M$="0「また あらわれたか・・・。21 Lえてくれよ、2そうし゛ゃなけれは゛、fせよ。12 いいよ、2もう、と゛うた゛って・・・。」":
	defb 0e3h,098h,0fah,0f6h,0a4h,032h,09fh,093h,09ch,0deh,08ch,0e5h,099h,0fah,0eah,0deh,0a4h,066h,09eh,0f6h,0a1h,031h,032h,020h	;940a
	defb 092h,092h,0f6h,0a4h,032h,0f3h,093h,0a4h,0e4h,0deh,093h,0e0h,0deh,08fh,0e3h,0a5h,0a5h,0a5h,0a1h,0a3h,022h,03ah	;9422
	defb 08dh,00eh,0c8h,000h,03ah	;9438   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;943d   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9442   GOSUB500:
	defb 089h,00eh,070h,017h	;9447   GOTO6000
	defb 000h
l5360_fin:
;     "Otra vez tu...? / Desaparece. Y si no, matame. / Ya me da todo igual..."


; ===== EL CUARTO: SUS DIBUJOS =====
; Las rutinas del cuarto
l5500:	defw l5500_fin,5500		;944c   5500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,031h,061h	;9450   '#1a
	defb 000h
l5500_fin:

cuarto_dibuja:
; La habitacion y el delante
l5510:	defw l5510_fin,5510		;9457   5510
	defb 0d6h,028h,00fh,058h,02ch,011h,029h,0f2h,028h,00fh,0afh,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,040h,02ch,00fh,020h	;945b   COPY(88,0)-(175,79),2TO(64,32),3:
	defb 029h,02ch,014h,03ah	;9473
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,057h,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,068h,02ch,00fh,020h,029h	;9477   COPY(0,0)-(87,79),2TO(104,32),3,TPSET:
	defb 02ch,014h,02ch,054h,0c2h,03ah	;948f
	defb 08eh	;9495   RETURN
	defb 000h
l5510_fin:

cuarto_mueve:
; La habitacion se desplaza 64 puntos y el solo 16: parece que hay fondo
l5520:	defw l5520_fin,5520		;9497   5520
	defb 082h,049h,0efh,011h,0d9h,00fh,03fh,03ah	;949b   FORI=0TO63:
	defb 0d6h,028h,00fh,058h,0f1h,049h,0f3h,012h,02ch,011h,029h,0f2h,028h,00fh,0d7h,0f1h,049h,0f3h,012h,02ch,00fh,04fh,029h,02ch	;94a3   COPY(88+I*1,0)-(215+I*1,79),2TO(0,80),2:
	defb 013h,0d9h,028h,011h,02ch,00fh,050h,029h,02ch,013h,03ah	;94bb
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,057h,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,028h,0f1h,049h,0f4h,015h	;94c6   COPY(0,0)-(87,79),2TO(40+I/4,80),2,TPSET:
	defb 02ch,00fh,050h,029h,02ch,013h,02ch,054h,0c2h,03ah	;94de
	defb 0d6h,028h,011h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,09fh,029h,02ch,013h,0d9h,028h,00fh,040h,02ch,00fh,020h	;94e8   COPY(0,80)-(127,159),2TO(64,32):
	defb 029h,03ah	;9500
	defb 083h,03ah	;9502   NEXT:
	defb 08eh	;9504   RETURN
	defb 000h
l5520_fin:

cuarto_llama:
; Una llama, con ruido
l5530:	defw l5530_fin,5530		;9506   5530
	defb 05fh,053h,04fh,055h,054h,028h,00ch,029h,000h,029h,03ah	;950a   _SOUT(&H29):
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,01fh,02ch,00fh,04fh,029h,02ch,012h,0d9h,028h,00fh,050h,02ch,00fh,020h,029h	;9515   COPY(0,0)-(31,79),1TO(80,32),3:
	defb 02ch,014h,03ah	;952d
	defb 057h,0efh,00fh,014h,03ah	;9530   W=20:
	defb 08dh,00eh,012h,002h	;9535   GOSUB530
	defb 000h
l5530_fin:
; Mas alta
l5540:	defw l5540_fin,5540		;953a   5540
	defb 020h,0d6h,028h,00fh,020h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,04fh,029h,02ch,012h,0d9h,028h,00fh,050h,02ch,00fh	;953e    COPY(32,0)-(63,79),1TO(80,32),3:
	defb 020h,029h,02ch,014h,03ah	;9556
	defb 057h,0efh,00fh,014h,03ah	;955b   W=20:
	defb 08dh,00eh,012h,002h	;9560   GOSUB530
	defb 000h
l5540_fin:
; Tres dibujos mas: la figura dentro de la luz
l5550:	defw l5550_fin,5550		;9565   5550
	defb 020h,082h,049h,0efh,011h,0d9h,013h,03ah	;9569    FORI=0TO2:
	defb 0d6h,028h,00fh,040h,0f1h,049h,0f3h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,0f1h,049h,0f3h,00fh,040h,02ch,00fh,04fh	;9571   COPY(64+I*64,0)-(127+I*64,79),1TO(64,32),3:
	defb 029h,02ch,012h,0d9h,028h,00fh,040h,02ch,00fh,020h,029h,02ch,014h,03ah	;9589
	defb 057h,0efh,00fh,014h,03ah	;9597   W=20:
	defb 08dh,00eh,012h,002h,03ah	;959c   GOSUB530:
	defb 083h	;95a1   NEXT
	defb 000h
l5550_fin:
; Y el samurai en la oscuridad
l5560:	defw l5560_fin,5560		;95a3   5560
	defb 020h,0d6h,028h,011h,02ch,00fh,050h,029h,0f2h,028h,00fh,03fh,02ch,00fh,09fh,029h,02ch,012h,0d9h,028h,00fh,040h,02ch,00fh	;95a7    COPY(0,80)-(63,159),1TO(64,32),3:
	defb 020h,029h,02ch,014h,03ah	;95bf
	defb 08eh	;95c4   RETURN
	defb 000h
l5560_fin:

cuarto_luces:
; Dos puntos de luz caen a la vez por la pared
l5570:	defw l5570_fin,5570		;95c6   5570
	defb 082h,049h,0efh,011h,0d9h,00fh,040h,03ah	;95ca   FORI=0TO64:
	defb 0d6h,028h,00fh,0b0h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,050h,029h	;95d2   COPY(176,0)-(191,79),2TO(0,80),2:
	defb 02ch,013h,03ah	;95ea
	defb 0d6h,028h,00fh,090h,02ch,00fh,090h,029h,0f2h,028h,00fh,09fh,02ch,00fh,09fh,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,050h	;95ed   COPY(144,144)-(159,159),1TO(0,80+I),2,TPSET:
	defb 0f1h,049h,029h,02ch,013h,02ch,054h,0c2h,03ah	;9605
	defb 0d6h,028h,011h,02ch,00fh,050h,029h,0f2h,028h,00fh,00fh,02ch,00fh,09fh,029h,02ch,013h,0d9h,028h,00fh,059h,02ch,00fh,020h	;960e   COPY(0,80)-(15,159),2TO(89,32),3
	defb 029h,02ch,014h	;9626
	defb 000h
l5570_fin:
; El segundo
l5580:	defw l5580_fin,5580		;962a   5580
	defb 0d6h,028h,00fh,080h,02ch,00fh,090h,029h,0f2h,028h,00fh,08fh,02ch,00fh,09fh,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,050h	;962e   COPY(128,144)-(143,159),1TO(0,80+I),2,TPSET:
	defb 0f1h,049h,029h,02ch,013h,02ch,054h,0c2h,03ah	;9646
	defb 0d6h,028h,011h,02ch,00fh,050h,029h,0f2h,028h,00fh,00fh,02ch,00fh,09fh,029h,02ch,013h,0d9h,028h,00fh,059h,02ch,00fh,020h	;964f   COPY(0,80)-(15,159),2TO(89,32),3:
	defb 029h,02ch,014h,03ah	;9667
	defb 083h,03ah	;966b   NEXT:
	defb 08eh	;966d   RETURN
	defb 000h
l5580_fin:

cuarto_cara:
; El entra desde la derecha
l5590:	defw l5590_fin,5590		;966f   5590
	defb 082h,049h,0efh,00fh,090h,0d9h,00fh,020h,0dch,0f2h,019h,03ah	;9673   FORI=144TO32STEP-8:
	defb 0d6h,028h,00fh,080h,02ch,00fh,050h,029h,0f2h,028h,00fh,0d7h,02ch,00fh,08fh,029h,02ch,012h,0d9h,028h,049h,02ch,00fh,040h	;967f   COPY(128,80)-(215,143),1TO(I,64),3:
	defb 029h,02ch,014h,03ah	;9697
	defb 083h	;969b   NEXT
	defb 000h
l5590_fin:
; Y enfrente, la mascara
l5600:	defw l5600_fin,5600		;969d   5600
	defb 020h,0d6h,028h,00fh,040h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,09fh,029h,02ch,012h,0d9h,028h,00fh,0a0h,02ch	;96a1    COPY(64,80)-(127,159),1TO(160,16),3:
	defb 00fh,010h,029h,02ch,014h,03ah	;96b9
	defb 08eh	;96bf   RETURN
	defb 000h
l5600_fin:


; ===== EL SAMURAI EN EL CUARTO =====

aparece:
; F(15), cuanto se ha hablado
l6000:	defw l6000_fin,6000		;96c1   6000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;96c5   F(15)=0:
	defb 03ah,08fh,0e6h,023h,031h,02dh,032h	;96cd   '#1-2
	defb 000h
l6000_fin:

aparece_menu:
; Mirar, hablar, concentrarse
l6100:	defw l6100_fin,6100		;96d5   6100
	defb 020h,08dh,00eh,002h,008h,03ah	;96d9    GOSUB2050:
	defb 043h,04dh,0efh,014h,03ah	;96df   CM=3:
	defb 08ch,00eh,0deh,017h,03ah	;96e4   RESTORE6110:
	defb 08dh,00eh,0dch,005h,03ah	;96e9   GOSUB1500:
	defb 089h,00eh,0e8h,017h	;96ee   GOTO6120
	defb 000h
l6100_fin:
; Sus nombres
l6110:	defw l6110_fin,6110		;96f3   6110
	defb 084h,020h,0f0h,0f9h,02ch,0eah,0e5h,09dh,02ch,097h,086h,09ch,08dh,093h,0e1h,08dh,093h,09dh,0f9h	;96f7   DATA みる,はなす,きをしゅうちゅうする
	defb 000h
l6110_fin:
;     Hablar
;     Concentrarse
; Las dos primeras hacen lo mismo
l6120:	defw l6120_fin,6120		;970b   6120
	defb 095h,053h,043h,089h,00eh,0f2h,017h,02ch,00eh,0f2h,017h,02ch,00eh,038h,018h	;970f   ONSCGOTO6130,6130,6200
	defb 000h
l6120_fin:
; Mirar y hablar
l6130:	defw l6130_fin,6130		;971f   6130
	defb 03ah,08fh,0e6h,0f0h,0f9h,026h,0eah,0e5h,09dh	;9723   'みる&はなす
	defb 000h
l6130_fin:
;     Mirar y hablar
; Con la espada dada: le explica que donde haya tres pilares en triangulo se puede levantar una barrera. Hace falta en el acto 3
l6140:	defw l6140_fin,6140		;972d   6140
	defb 08bh,046h,028h,013h,029h,0efh,012h,0dah	;9731   IFF(2)=1THEN
	defb 04dh,024h,0efh,022h,030h,083h,076h,0e2h,0e9h,079h,096h,0deh,020h,076h,077h,078h,086h,096h,0e0h,0e1h,0e2h,0deh,098h,0f9h	;9739   M$="0♦vつのyか゛ vwxをかたちつ゛くるところ、21 Zをnoすれは゛、{|をつくることか゛ て゛きる・・・。○":
	defb 0e4h,09ah,0fbh,0a4h,032h,031h,020h,05ah,086h,06eh,06fh,09dh,0fah,0eah,0deh,0a4h,07bh,07ch,086h,0e2h,098h,0f9h,09ah,0e4h	;9751
	defb 096h,0deh,020h,0e3h,0deh,097h,0f9h,0a5h,0a5h,0a5h,0a1h,084h,022h,03ah	;9769
	defb 08dh,00eh,0c8h,000h,03ah	;9777   GOSUB200:
	defb 057h,0efh,01ch,02ch,001h,03ah	;977c   W=300:
	defb 08dh,00eh,0f4h,001h,03ah	;9782   GOSUB500:
	defb 04dh,024h,0efh,022h,030h,09fh,093h,05fh,093h,0e4h,020h,0bbh,0d1h,0d7h,0b2h,0eah,020h,04ch,094h,0e3h,09ch,0efh,08fh,0e0h	;9787   M$="0そう_うと サムライは Lえてしまった。":
	defb 0a1h,022h,03ah	;979f
	defb 08dh,00eh,0c8h,000h,03ah	;97a2   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;97a7   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;97ac   GOSUB500:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00fh,029h,03ah	;97b1   _FO(-1,15):
	defb 08dh,00eh,03eh,008h,03ah	;97bc   GOSUB2110:
	defb 089h,00eh,0aah,00fh	;97c1   GOTO4010
	defb 000h
l6140_fin:
;     "Donde tres pilares dibujen un triangulo, / si te concentras podras levantar una barrera..."
;     Dicho esto, el samurai desaparecio.
; Lo que toca decir
l6150:	defw l6150_fin,6150		;97c6   6150
	defb 095h,046h,028h,00fh,00fh,029h,089h,00eh,01ah,018h,02ch,00eh,02eh,018h	;97ca   ONF(15)GOTO6170,6190
	defb 000h
l6150_fin:
; "No debes morir. No estas loco: ese es tu poder"
l6160:	defw l6160_fin,6160		;97d9   6160
	defb 04dh,024h,0efh,022h,030h,083h,067h,0fdh,0e3h,0deh,0eah,020h,0e5h,0f7h,0e7h,0a1h,032h,095h,0e7h,09ch,0eah,020h,05ah,096h	;97dd   M$="0♦gんて゛は ならぬ。2おぬしは Zか゛hっているのて゛も おかしくなったのて゛もない。21それは おぬしの ちからし゛ゃ。○":
	defb 0deh,068h,08fh,0e3h,092h,0f9h,0e9h,0e3h,0deh,0f3h,020h,095h,096h,09ch,098h,0e5h,08fh,0e0h,0e9h,0e3h,0deh,0f3h,0e5h,092h	;97f5
	defb 0a1h,032h,031h,09fh,0fah,0eah,020h,095h,0e7h,09ch,0e9h,020h,0e1h,096h,0f7h,09ch,0deh,08ch,0a1h,084h,022h,03ah	;980d
	defb 08dh,00eh,0c8h,000h,03ah	;9823   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9828   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;982d   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;9832   F(15)=1:
	defb 089h,00eh,0d4h,017h	;983a   GOTO6100
	defb 000h
l6160_fin:
;     "No debes morir. Ni estas loco ni te has vuelto raro. / Eso es tu poder."
; Se ven las caras
l6170:	defw l6170_fin,6170		;983f   6170
	defb 08dh,00eh,0d0h,007h,03ah	;9843   GOSUB2000:
	defb 08dh,00eh,0d6h,015h	;9848   GOSUB5590
	defb 000h
l6170_fin:
; "Mi poder?" "Cuando sea fuerte, llamame"
l6180:	defw l6180_fin,6180		;984d   6180
	defb 04dh,024h,0efh,022h,030h,0a2h,0e1h,096h,0f7h,082h,0a3h,022h,03ah	;9851   M$="0「ちから♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;985e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9863   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9868   GOSUB500:
	defb 04dh,024h,0efh,022h,030h,083h,095h,0e7h,09ch,0eah,020h,0e1h,096h,0f7h,086h,020h,0f3h,08fh,0e3h,092h,0f9h,0e9h,09ch,0deh	;986d   M$="0♦おぬしは ちからを もっているのし゛ゃ。21おぬしのちからか゛ jくなったk、2せっしゃを mふ゛のし゛ゃ。○":
	defb 08ch,0a1h,032h,031h,095h,0e7h,09ch,0e9h,0e1h,096h,0f7h,096h,0deh,020h,06ah,098h,0e5h,08fh,0e0h,06bh,0a4h,032h,09eh,08fh	;9885
	defb 09ch,08ch,086h,020h,06dh,0ech,0deh,0e9h,09ch,0deh,08ch,0a1h,084h,022h,03ah	;989d
	defb 08dh,00eh,0c8h,000h,03ah	;98ac   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;98b1   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;98b6   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,013h,03ah	;98bb   F(15)=2:
	defb 089h,00eh,0d4h,017h	;98c3   GOTO6100
	defb 000h
l6180_fin:
;     "Mi poder?"
;     "Tu tienes un poder. / Cuando se haga fuerte, llamame."
; Que se concentre
l6190:	defw l6190_fin,6190		;98c8   6190
	defb 04dh,024h,0efh,022h,030h,083h,05ah,086h,06eh,06fh,09dh,0f9h,0e9h,0e0h,0deh,0a1h,05ch,05dh,0a1h,084h,022h,03ah	;98cc   M$="0♦Zをnoするのた゛。\]。○":
	defb 08dh,00eh,0c8h,000h,03ah	;98e2   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;98e7   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;98ec   GOSUB500:
	defb 089h,00eh,0d4h,017h	;98f1   GOTO6100
	defb 000h
l6190_fin:
;     "Concentrate, Yoshitaka."
; Concentrarse
l6200:	defw l6200_fin,6200		;98f6   6200
	defb 03ah,08fh,0e6h,097h	;98fa   'き
	defb 000h
l6200_fin:
; Antes de hablar dos veces, no pasa nada; con la espada, tampoco
l6210:	defw l6210_fin,6210		;98ff   6210
	defb 08bh,046h,028h,013h,029h,0efh,012h,0f7h,046h,028h,00fh,00fh,029h,0f0h,013h,0dah	;9903   IFF(2)=1ORF(15)<2THEN
	defb 04dh,024h,0efh,022h,030h,05ah,086h,06eh,06fh,09ch,0e0h,0a1h,032h,096h,0deh,0a4h,032h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h	;9913   M$="0Zをnoした。2か゛、2なにも おこらない。":
	defb 0e5h,092h,0a1h,022h,03ah	;992b
	defb 08dh,00eh,0c8h,000h,03ah	;9930   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9935   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;993a   GOSUB500:
	defb 089h,00eh,0d4h,017h	;993f   GOTO6100
	defb 000h
l6210_fin:
;     Me concentre. Pero no paso nada.
; "Hasta entonces, protegete con esto"
l6220:	defw l6220_fin,6220		;9944   6220
	defb 04dh,024h,0efh,022h,030h,083h,09fh,0e9h,06bh,0efh,0e3h,0deh,020h,09ah,0fah,0e3h,0deh,020h,070h,086h,071h,0fah,0a1h,084h	;9948   M$="0♦そのkまて゛ これて゛ pをqれ。○":
	defb 022h,03ah	;9960
	defb 08dh,00eh,0c8h,000h,03ah	;9962   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;9967   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;996c   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;9971   GOSUB2050:
	defb 08dh,00eh,0d0h,007h,03ah	;9976   GOSUB2000:
	defb 08dh,00eh,06eh,019h	;997b   GOSUB6510
	defb 000h
l6220_fin:
;     "Hasta entonces, protegete con esto."
; La espada Sohaken: por ahora no puede mandarle mas. F(2) a 1
l6230:	defw l6230_fin,6230		;9980   6230
	defb 04dh,024h,0efh,022h,030h,083h,092h,0efh,0e9h,020h,09eh,08fh,09ch,08ch,0e4h,020h,095h,0e7h,09ch,0e9h,0e1h,096h,0f7h,0e3h	;9984   M$="0♦いまの せっしゃと おぬしのちからて゛は この rstしか uることか゛ て゛きぬ。○":
	defb 0deh,0eah,020h,09ah,0e9h,020h,072h,073h,074h,09ch,096h,020h,075h,0f9h,09ah,0e4h,096h,0deh,020h,0e3h,0deh,097h,0e7h,0a1h	;999c
	defb 084h,022h,03ah	;99b4
	defb 08dh,00eh,0c8h,000h,03ah	;99b7   GOSUB200:
	defb 057h,0efh,01ch,02ch,001h,03ah	;99bc   W=300:
	defb 08dh,00eh,0f4h,001h,03ah	;99c2   GOSUB500:
	defb 046h,028h,013h,029h,0efh,012h,03ah	;99c7   F(2)=1:
	defb 089h,00eh,0d4h,017h	;99ce   GOTO6100
	defb 000h
l6230_fin:
;     "Con tu poder y el mio, por ahora solo puedo mandarte esta Sohaken."
; Sus dibujos
l6500:	defw l6500_fin,6500		;99d3   6500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;99d7   '#a
	defb 000h
l6500_fin:

aparece_espada:
; La espada se abre desde el centro, y luego su nombre, 壮破剣
l6510:	defw l6510_fin,6510		;99dd   6510
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02bh,000h,029h,03ah	;99e1   _SOUT(&H2B):
	defb 082h,049h,0efh,011h,0d9h,00fh,027h,03ah	;99ec   FORI=0TO39:
	defb 0d6h,028h,00fh,0d8h,02ch,00fh,077h,0f2h,049h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,078h,0f1h,049h,029h,02ch,012h,0d9h,028h	;99f4   COPY(216,119-I)-(255,120+I),1TO(108,55-I),3:
	defb 00fh,06ch,02ch,00fh,037h,0f2h,049h,029h,02ch,014h,03ah	;9a0c
	defb 083h,03ah	;9a17   NEXT:
	defb 057h,0efh,01ch,0e8h,003h,03ah	;9a19   W=1000:
	defb 08dh,00eh,012h,002h,03ah	;9a1f   GOSUB530:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h,03ah	;9a24   _SOUT(&H2D):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,090h,029h,0f2h,028h,00fh,0d7h,02ch,00fh,09fh,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh	;9a2f   COPY(160,144)-(215,159),1TO(96,104),3,TPSET:
	defb 068h,029h,02ch,014h,02ch,054h,0c2h,03ah	;9a47
	defb 057h,0efh,00fh,0c8h,03ah	;9a4f   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9a54   GOSUB500:
	defb 08eh	;9a59   RETURN
	defb 000h
l6510_fin:


; ===== A DONDE IR =====

elige_sitio:
; "transe", pone en el programa
l7000:	defw l7000_fin,7000		;9a5b   7000
	defb 03ah,08fh,0e6h,023h,074h,072h,061h,06eh,073h,065h	;9a5f   '#transe
	defb 000h
l7000_fin:
; Borra la escena
l7010:	defw l7010_fin,7010		;9a6a   7010
	defb 08dh,00eh,0d0h,007h,03ah	;9a6e   GOSUB2000:
	defb 08dh,00eh,034h,008h	;9a73   GOSUB2100
	defb 000h
l7010_fin:
; Seis sitios
l7100:	defw l7100_fin,7100		;9a78   7100
	defb 020h,08dh,00eh,002h,008h,03ah	;9a7c    GOSUB2050:
	defb 043h,04dh,0efh,017h,03ah	;9a82   CM=6:
	defb 08ch,00eh,0c6h,01bh,03ah	;9a87   RESTORE7110:
	defb 08dh,00eh,0dch,005h,03ah	;9a8c   GOSUB1500:
	defb 089h,00eh,0d0h,01bh	;9a91   GOTO7120
	defb 000h
l7100_fin:
; Su cuarto, el de la hermana, la escuela, el parque, las tiendas, los edificios
l7110:	defw l7110_fin,7110		;9a96   7110
	defb 084h,020h,09ch,0deh,0ech,0deh,0fdh,0e9h,0edh,0f4h,02ch,092h,0f3h,093h,0e4h,0e9h,0edh,0f4h,02ch,096h,0deh,08fh,09ah,093h	;9a9a   DATA し゛ふ゛んのへや,いもうとのへや,か゛っこう,こうえん,しょうてんか゛い,ヒ゛ルか゛い
	defb 02ch,09ah,093h,094h,0fdh,02ch,09ch,08eh,093h,0e3h,0fdh,096h,0deh,092h,02ch,0cbh,0deh,0d9h,096h,0deh,092h	;9ab2
	defb 000h
l7110_fin:
;     Mi cuarto
;     El de mi hermana
;     La escuela
;     El parque
;     Las tiendas
;     Los edificios
; Pantalla apagada y a cada uno
l7120:	defw l7120_fin,7120		;9ac8   7120
	defb 08dh,00eh,03eh,008h,03ah	;9acc   GOSUB2110:
	defb 095h,053h,043h,089h,00eh,0dah,01bh,02ch,00eh,0e4h,01bh,02ch,00eh,0eeh,01bh,02ch,00eh,0f8h,01bh,02ch,00eh,002h,01ch,02ch	;9ad1   ONSCGOTO7130,7140,7150,7160,7170,7180
	defb 00eh,00ch,01ch	;9ae9
	defb 000h
l7120_fin:
; Su cuarto. Si ya se esta ahi no hay que volver a leer los kanji del disco
l7130:	defw l7130_fin,7130		;9aed   7130
	defb 08bh,046h,028h,011h,029h,0efh,053h,043h,0dah	;9af1   IFF(0)=SCTHEN
	defb 089h,00eh,088h,013h	;9afa   GOTO5000
	defb 03ah,0a1h,03ah	;9afe   ELSE:
	defb 08dh,00eh,03eh,008h,03ah	;9b01   GOSUB2110:
	defb 0cfh,022h,06dh,072h,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;9b06   BLOAD"mr-f.dat",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh,03ah	;9b14   _KORON:
	defb 09fh,03ah	;9b1b   CLS:
	defb 089h,00eh,088h,013h	;9b1d   GOTO5000
	defb 000h
l7130_fin:
; El de la hermana: ademas, el ruido de llamar a la puerta
l7140:	defw l7140_fin,7140		;9b22   7140
	defb 08bh,046h,028h,011h,029h,0efh,053h,043h,0dah	;9b26   IFF(0)=SCTHEN
	defb 089h,00eh,040h,01fh	;9b2f   GOTO8000
	defb 03ah,0a1h,03ah	;9b33   ELSE:
	defb 08dh,00eh,03eh,008h,03ah	;9b36   GOSUB2110:
	defb 0cfh,022h,069h,072h,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;9b3b   BLOAD"ir-f.dat",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh,03ah	;9b49   _KORON:
	defb 09fh,03ah	;9b50   CLS:
	defb 0cfh,022h,06bh,06eh,06fh,063h,06bh,02eh,070h,063h,06dh,022h,02ch,053h,03ah	;9b52   BLOAD"knock.pcm",S:
	defb 05fh,04bh,049h,04eh,047h,028h,013h,029h,03ah	;9b61   _KING(2):
	defb 09fh,03ah	;9b6a   CLS:
	defb 089h,00eh,040h,01fh	;9b6c   GOTO8000
	defb 000h
l7140_fin:

va_a_la_escuela:
; La escuela
l7150:	defw l7150_fin,7150		;9b71   7150
	defb 08bh,046h,028h,011h,029h,0efh,053h,043h,0dah	;9b75   IFF(0)=SCTHEN
	defb 089h,00eh,010h,027h	;9b7e   GOTO10000
	defb 03ah,0a1h,03ah	;9b82   ELSE:
	defb 08dh,00eh,03eh,008h,03ah	;9b85   GOSUB2110:
	defb 0cfh,022h,073h,06bh,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;9b8a   BLOAD"sk-f.dat",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh,03ah	;9b98   _KORON:
	defb 09fh,03ah	;9b9f   CLS:
	defb 089h,00eh,010h,027h	;9ba1   GOTO10000
	defb 000h
l7150_fin:
; El parque
l7160:	defw l7160_fin,7160		;9ba6   7160
	defb 08bh,046h,028h,011h,029h,0efh,053h,043h,0dah	;9baa   IFF(0)=SCTHEN
	defb 089h,00eh,0f8h,02ah	;9bb3   GOTO11000
	defb 03ah,0a1h,03ah	;9bb7   ELSE:
	defb 08dh,00eh,03eh,008h,03ah	;9bba   GOSUB2110:
	defb 0cfh,022h,06bh,06fh,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;9bbf   BLOAD"ko-f.dat",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh,03ah	;9bcd   _KORON:
	defb 09fh,03ah	;9bd4   CLS:
	defb 089h,00eh,0f8h,02ah	;9bd6   GOTO11000
	defb 000h
l7160_fin:
; Las tiendas
l7170:	defw l7170_fin,7170		;9bdb   7170
	defb 08bh,046h,028h,011h,029h,0efh,053h,043h,0dah	;9bdf   IFF(0)=SCTHEN
	defb 089h,00eh,0e0h,02eh	;9be8   GOTO12000
	defb 03ah,0a1h,03ah	;9bec   ELSE:
	defb 08dh,00eh,03eh,008h,03ah	;9bef   GOSUB2110:
	defb 0cfh,022h,073h,06fh,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;9bf4   BLOAD"so-f.dat",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh,03ah	;9c02   _KORON:
	defb 09fh,03ah	;9c09   CLS:
	defb 089h,00eh,0e0h,02eh	;9c0b   GOTO12000
	defb 000h
l7170_fin:
; Los edificios
l7180:	defw l7180_fin,7180		;9c10   7180
	defb 08bh,046h,028h,011h,029h,0efh,053h,043h,0dah	;9c14   IFF(0)=SCTHEN
	defb 089h,00eh,0b0h,036h	;9c1d   GOTO14000
	defb 03ah,0a1h,03ah	;9c21   ELSE:
	defb 08dh,00eh,03eh,008h,03ah	;9c24   GOSUB2110:
	defb 0cfh,022h,062h,06ch,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;9c29   BLOAD"bl-f.dat",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh,03ah	;9c37   _KORON:
	defb 09fh,03ah	;9c3e   CLS:
	defb 089h,00eh,0b0h,036h	;9c40   GOTO14000
	defb 000h
l7180_fin:


; ===== LA PUERTA DE LA HERMANA =====

puerta:
; Sitio 2. F(15), si esta abierta; F(16), si ya ha llamado
l8000:	defw l8000_fin,8000		;9c45   8000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;9c49   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;9c51   F(16)=0:
	defb 046h,028h,011h,029h,0efh,013h,03ah	;9c59   F(0)=2:
	defb 03ah,08fh,0e6h,023h,032h	;9c60   '#2
	defb 000h
l8000_fin:
; La puerta, con su cartel: "Yoshimi"
l8010:	defw l8010_fin,8010		;9c66   8010
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;9c6a   SETPAGE3,3:
	defb 09fh,03ah	;9c73   CLS:
	defb 08dh,00eh,03eh,021h,03ah	;9c75   GOSUB8510:
	defb 08dh,00eh,0deh,008h,03ah	;9c7a   GOSUB2270:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,014h,029h	;9c7f   _FO(-1,20)
	defb 000h
l8010_fin:
; La enciende
l8020:	defw l8020_fin,8020		;9c8a   8020
	defb 08dh,00eh,034h,008h,03ah	;9c8e   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;9c93   _FI(-1,10)
	defb 000h
l8020_fin:

puerta_menu:
; Entrar, abrir, llamar, llamarla, irse
l8100:	defw l8100_fin,8100		;9c9e   8100
	defb 020h,08dh,00eh,002h,008h,03ah	;9ca2    GOSUB2050:
	defb 043h,04dh,0efh,016h,03ah	;9ca8   CM=5:
	defb 08ch,00eh,0aeh,01fh,03ah	;9cad   RESTORE8110:
	defb 08dh,00eh,0dch,005h,03ah	;9cb2   GOSUB1500:
	defb 089h,00eh,0b8h,01fh	;9cb7   GOTO8120
	defb 000h
l8100_fin:
; Sus nombres
l8110:	defw l8110_fin,8110		;9cbc   8110
	defb 084h,020h,0eah,092h,0f9h,02ch,091h,099h,0f9h,02ch,0c9h,0afh,0b8h,09dh,0f9h,02ch,0f6h,0ech,0deh,02ch,092h,0e4h,0deh,093h	;9cc0   DATA はいる,あける,ノックする,よふ゛,いと゛う
	defb 000h
l8110_fin:
;     Entrar
;     Abrir
;     Llamar a la puerta
;     Irse
; Irse va directo a elegir sitio
l8120:	defw l8120_fin,8120		;9cd9   8120
	defb 095h,053h,043h,089h,00eh,0c2h,01fh,02ch,00eh,0e0h,01fh,02ch,00eh,0feh,01fh,02ch,00eh,030h,020h,02ch,00eh,058h,01bh	;9cdd   ONSCGOTO8130,8160,8190,8240,7000
	defb 000h
l8120_fin:
; Entrar
l8130:	defw l8130_fin,8130		;9cf5   8130
	defb 03ah,08fh,0e6h,0eah,092h,0f9h	;9cf9   'はいる
	defb 000h
l8130_fin:
;     Entrar
; Cerrada, se da con la cabeza
l8140:	defw l8140_fin,8140		;9d00   8140
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,011h,0f7h,046h,028h,014h,029h,0efh,011h,0dah	;9d04   IFF(15)=0ORF(3)=0THEN
	defb 04dh,024h,0efh,022h,030h,0c4h,0deh,0b1h,0e6h,020h,04ah,086h,020h,0ech,0deh,0e2h,099h,0e0h,0a1h,022h,03ah	;9d14   M$="0ト゛アに Jを ふ゛つけた。":
	defb 08dh,00eh,0c8h,000h,03ah	;9d29   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9d2e   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9d33   GOSUB500:
	defb 089h,00eh,0a4h,01fh	;9d38   GOTO8100
	defb 000h
l8140_fin:
;     Me di con la cabeza en la puerta.
; Despues de hablar con ella, la deja tranquila
l8145:	defw l8145_fin,8145		;9d3d   8145
	defb 08bh,046h,028h,012h,029h,0efh,012h,0dah	;9d41   IFF(1)=1THEN
	defb 04dh,024h,0efh,022h,030h,092h,0f4h,0a4h,032h,09fh,08fh,0e4h,09ch,0e3h,095h,092h,0e3h,091h,099h,0deh,0f6h,093h,0a1h,022h	;9d49   M$="0いや、2そっとしておいてあけ゛よう。":
	defb 03ah	;9d61
	defb 08dh,00eh,0c8h,000h,03ah	;9d62   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9d67   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9d6c   GOSUB500:
	defb 089h,00eh,0a4h,01fh	;9d71   GOTO8100
	defb 000h
l8145_fin:
;     No, mejor la dejo tranquila.
; Adentro
l8150:	defw l8150_fin,8150		;9d76   8150
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00fh,029h,03ah	;9d7a   _FO(-1,15):
	defb 08dh,00eh,03eh,008h,03ah	;9d85   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;9d8a   GOSUB2040:
	defb 089h,00eh,028h,023h	;9d8f   GOTO9000
	defb 000h
l8150_fin:
; Abrir
l8160:	defw l8160_fin,8160		;9d94   8160
	defb 03ah,08fh,0e6h,091h,099h,0f9h	;9d98   'あける
	defb 000h
l8160_fin:
;     Abrir
; Esta cerrada mientras no se haya ido a clase. El juego no lo dice en ningun sitio
l8170:	defw l8170_fin,8170		;9d9f   8170
	defb 08bh,046h,028h,014h,029h,0efh,011h,0dah	;9da3   IFF(3)=0THEN
	defb 04dh,024h,0efh,022h,030h,0b6h,0b7h,0deh,096h,0deh,020h,09ch,0efh,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;9dab   M$="0カキ゛か゛ しまっている。":
	defb 08dh,00eh,0c8h,000h,03ah	;9dbf   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9dc4   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9dc9   GOSUB500:
	defb 089h,00eh,0a4h,01fh	;9dce   GOTO8100
	defb 000h
l8170_fin:
;     Esta cerrado con llave.
; Ahora si se abre. F(15) a 1
l8180:	defw l8180_fin,8180		;9dd3   8180
	defb 04dh,024h,0efh,022h,030h,0b6h,0b7h,0deh,0eah,020h,096h,096h,08fh,0e3h,0e5h,092h,0f6h,093h,0e0h,0deh,0a1h,031h,032h,0c4h	;9dd7   M$="0カキ゛は かかってないようた゛。12ト゛アを あけた。":
	defb 0deh,0b1h,086h,020h,091h,099h,0e0h,0a1h,022h,03ah	;9def
	defb 08dh,00eh,0c8h,000h,03ah	;9df9   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9dfe   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9e03   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;9e08   F(15)=1:
	defb 089h,00eh,0a4h,01fh	;9e10   GOTO8100
	defb 000h
l8180_fin:
;     Parece que no esta cerrada con llave. / Abri la puerta.
; Llamar a la puerta
l8190:	defw l8190_fin,8190		;9e15   8190
	defb 03ah,08fh,0e6h,0c9h,0afh,0b8h	;9e19   'ノック
	defb 000h
l8190_fin:
;     Llamar
; Si ya ha hablado con ella, la deja tranquila
l8195:	defw l8195_fin,8195		;9e20   8195
	defb 08bh,046h,028h,012h,029h,0efh,012h,0dah	;9e24   IFF(1)=1THEN
	defb 00eh,0d1h,01fh	;9e2c   8145
	defb 000h
l8195_fin:
; De la segunda vez en adelante, tres golpes; nadie contesta
l8200:	defw l8200_fin,8200		;9e30   8200
	defb 08bh,046h,028h,00fh,010h,029h,0efh,012h,0dah	;9e34   IFF(16)=1THEN
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;9e3d   _KING(0,0):
	defb 057h,0efh,00fh,050h,03ah	;9e48   W=80:
	defb 08dh,00eh,012h,002h,03ah	;9e4d   GOSUB530:
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;9e52   _KING(0,0):
	defb 057h,0efh,00fh,050h,03ah	;9e5d   W=80:
	defb 08dh,00eh,012h,002h,03ah	;9e62   GOSUB530:
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;9e67   _KING(0,0):
	defb 057h,0efh,00fh,064h,03ah	;9e72   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;9e77   GOSUB500:
	defb 04dh,024h,0efh,022h,030h,04bh,0e9h,0eah,0fdh,0e9h,093h,0f3h,0e5h,092h,0a1h,022h,03ah	;9e7c   M$="0Kのはんのうもない。":
	defb 08dh,00eh,0c8h,000h,03ah	;9e8d   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9e92   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9e97   GOSUB500:
	defb 089h,00eh,0a4h,01fh	;9e9c   GOTO8100
	defb 000h
l8200_fin:
;     No contesta nadie.
; La primera, dos golpes
l8210:	defw l8210_fin,8210		;9ea1   8210
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;9ea5   _KING(0,0):
	defb 057h,0efh,00fh,064h,03ah	;9eb0   W=100:
	defb 08dh,00eh,012h,002h,03ah	;9eb5   GOSUB530:
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;9eba   _KING(0,0):
	defb 057h,0efh,00fh,064h,03ah	;9ec5   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;9eca   GOSUB500:
	defb 04dh,024h,0efh,022h,030h,04bh,0e9h,0eah,0fdh,0e9h,093h,0f3h,0e5h,092h,0a1h,022h,03ah	;9ecf   M$="0Kのはんのうもない。":
	defb 08dh,00eh,0c8h,000h,03ah	;9ee0   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9ee5   W=200:
	defb 08dh,00eh,0f4h,001h	;9eea   GOSUB500
	defb 000h
l8210_fin:
;     No contesta nadie.
; El se siente inutil
l8220:	defw l8220_fin,8220		;9eef   8220
	defb 04dh,024h,0efh,022h,030h,04dh,0eah,020h,04ch,0e9h,09ah,0e4h,086h,020h,04eh,094h,0f9h,0e4h,020h,04fh,050h,0e5h,051h,052h	;9ef3   M$="0Mは Lのことを Nえると OPなQRか゛ いやになってくる。":
	defb 096h,0deh,020h,092h,0f4h,0e6h,0e5h,08fh,0e3h,098h,0f9h,0a1h,022h,03ah	;9f0b
	defb 08dh,00eh,0c8h,000h,03ah	;9f19   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9f1e   W=200:
	defb 08dh,00eh,0f4h,001h	;9f23   GOSUB500
	defb 000h
l8220_fin:
;     Cuando pienso en mi hermana me da rabia no poder hacer nada.
; Hace siete anios que ella no habla con nadie
l8230:	defw l8230_fin,8230		;9f28   8230
	defb 04dh,024h,0efh,022h,030h,047h,053h,0efh,094h,096h,0f7h,020h,04ch,0eah,020h,054h,086h,0e4h,09bh,0deh,09ch,0e3h,020h,0e0h	;9f2c   M$="0GSまえから Lは Tをとさ゛して た゛れとも はなしをしない・・・。":
	defb 0deh,0fah,0e4h,0f3h,020h,0eah,0e5h,09ch,086h,09ch,0e5h,092h,0a5h,0a5h,0a5h,0a1h,022h,03ah	;9f44
	defb 08dh,00eh,0c8h,000h,03ah	;9f56   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9f5b   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9f60   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,012h,03ah	;9f65   F(16)=1:
	defb 089h,00eh,0a4h,01fh	;9f6d   GOTO8100
	defb 000h
l8230_fin:
;     Desde hace siete anios esta encerrada en si misma y no habla con nadie...
; Llamarla por su nombre
l8240:	defw l8240_fin,8240		;9f72   8240
	defb 03ah,08fh,0e6h,0f6h,0ech,0deh	;9f76   'よふ゛
	defb 000h
l8240_fin:
; Lo mismo: la deja tranquila
l8245:	defw l8245_fin,8245		;9f7d   8245
	defb 08bh,046h,028h,012h,029h,0efh,012h,0dah	;9f81   IFF(1)=1THEN
	defb 00eh,0d1h,01fh	;9f89   8145
	defb 000h
l8245_fin:
; "Yoshimi, me abres?"
l8250:	defw l8250_fin,8250		;9f8d   8250
	defb 04dh,024h,0efh,022h,030h,0a2h,055h,056h,0a4h,032h,055h,056h,0a1h,091h,099h,0e3h,098h,0fah,0e5h,092h,096h,082h,0a3h,022h	;9f91   M$="0「UV、2UV。あけてくれないか♣」":
	defb 03ah	;9fa9
	defb 08dh,00eh,0c8h,000h,03ah	;9faa   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9faf   W=200:
	defb 08dh,00eh,0f4h,001h	;9fb4   GOSUB500
	defb 000h
l8250_fin:
;     "Yoshimi, Yoshimi. Me abres?"
; No contesta
l8255:	defw l8255_fin,8255		;9fb9   8255
	defb 04dh,024h,0efh,022h,030h,04bh,0e9h,0eah,0fdh,0e9h,093h,0f3h,0e5h,092h,0a1h,022h,03ah	;9fbd   M$="0Kのはんのうもない。":
	defb 08dh,00eh,0c8h,000h,03ah	;9fce   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9fd3   W=200:
	defb 08dh,00eh,0f4h,001h	;9fd8   GOSUB500
	defb 000h
l8255_fin:
;     No contesta nadie.
; Si ya se puede abrir, ni una palabra mas
l8260:	defw l8260_fin,8260		;9fdd   8260
	defb 08bh,046h,028h,014h,029h,0efh,012h,0dah	;9fe1   IFF(3)=1THEN
	defb 089h,00eh,0a4h,01fh	;9fe9   GOTO8100
	defb 000h
l8260_fin:
; Vive encerrada
l8270:	defw l8270_fin,8270		;9fee   8270
	defb 04dh,024h,0efh,022h,030h,04ch,0eah,020h,054h,086h,020h,0e4h,09bh,0deh,09ch,0e3h,0a4h,09dh,0deh,08fh,0e4h,05ah,09ch,0deh	;9ff2   M$="0Lは Tを とさ゛して、す゛っとZし゛こもっている。":
	defb 09ah,0f3h,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;a00a
	defb 08dh,00eh,0c8h,000h,03ah	;a013   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a018   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a01d   GOSUB500:
	defb 089h,00eh,0a4h,01fh	;a022   GOTO8100
	defb 000h
l8270_fin:
;     Mi hermana se ha encerrado en si misma y no sale nunca.
; Su dibujo
l8500:	defw l8500_fin,8500		;a027   8500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;a02b   '#a
	defb 000h
l8500_fin:

puerta_dibuja:
; La puerta
l8510:	defw l8510_fin,8510		;a031   8510
	defb 0d6h,028h,00fh,0a8h,02ch,011h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,057h,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh,020h	;a035   COPY(168,0)-(231,87),1TO(32,32),3:
	defb 029h,02ch,014h,03ah	;a04d
	defb 08eh	;a051   RETURN
	defb 000h
l8510_fin:


; ===== LA HERMANA =====

hermana:
; F(15), cuanto se le ha contado
l9000:	defw l9000_fin,9000		;a053   9000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;a057   F(15)=0:
	defb 03ah,08fh,0e6h,023h,049h,052h,02dh,032h	;a05f   '#IR-2
	defb 000h
l9000_fin:
; Pantalla apagada
l9010:	defw l9010_fin,9010		;a068   9010
	defb 08dh,00eh,03eh,008h,03ah	;a06c   GOSUB2110:
	defb 0bdh,0efh,08ch	;a071   COLOR=RESTORE
	defb 000h
l9010_fin:
; Ella en la ventana, los dos abrazados y el periquito volando
l9020:	defw l9020_fin,9020		;a075   9020
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;a079   SETPAGE3,3:
	defb 09fh,03ah	;a082   CLS:
	defb 0cfh,022h,061h,032h,02dh,034h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;a084   BLOAD"a2-4.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;a092   _BIRON(3,0,2,0):
	defb 09fh	;a0a2   CLS
	defb 000h
l9020_fin:
; Los colores: el octavo juego
l9030:	defw l9030_fin,9030		;a0a4   9030
	defb 08dh,00eh,0f8h,007h,03ah	;a0a8   GOSUB2040:
	defb 08dh,00eh,002h,008h,03ah	;a0ad   GOSUB2050:
	defb 08dh,00eh,0e8h,008h	;a0b2   GOSUB2280
	defb 000h
l9030_fin:
; Con su musica
l9040:	defw l9040_fin,9040		;a0b7   9040
	defb 08dh,00eh,026h,025h,03ah	;a0bb   GOSUB9510:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h,03ah	;a0c0   _FO(-1,1):
	defb 08dh,00eh,034h,008h,03ah	;a0ca   GOSUB2100:
	defb 053h,04eh,0efh,012h,03ah	;a0cf   SN=1:
	defb 08dh,00eh,058h,002h,03ah	;a0d4   GOSUB600:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;a0d9   _FI(-1,10):
	defb 057h,0efh,00fh,064h,03ah	;a0e4   W=100:
	defb 08dh,00eh,0f4h,001h	;a0e9   GOSUB500
	defb 000h
l9040_fin:
; No habla con nadie
l9050:	defw l9050_fin,9050		;a0ee   9050
	defb 04dh,024h,0efh,022h,030h,04ch,0eah,0a4h,0e0h,0deh,0fah,0e4h,0f3h,020h,09ch,08ch,0edh,0deh,0f7h,0e5h,092h,0a1h,022h,03ah	;a0f2   M$="0Lは、た゛れとも しゃへ゛らない。":
	defb 08dh,00eh,0c8h,000h,03ah	;a10a   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a10f   W=200:
	defb 08dh,00eh,0f4h,001h	;a114   GOSUB500
	defb 000h
l9050_fin:
;     Mi hermana no habla con nadie.
; Desde los seis anios
l9060:	defw l9060_fin,9060		;a119   9060
	defb 04dh,024h,0efh,022h,030h,046h,057h,0e6h,0e5h,08fh,0e3h,0a4h,058h,059h,0a4h,09ch,08ch,0edh,0deh,0f7h,0e5h,098h,0e5h,08fh	;a11d   M$="0FWになって、XY、しゃへ゛らなくなった。":
	defb 0e0h,0a1h,022h,03ah	;a135
	defb 08dh,00eh,0c8h,000h,03ah	;a139   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a13e   W=200:
	defb 08dh,00eh,0f4h,001h	;a143   GOSUB500
	defb 000h
l9060_fin:
;     A los seis anios, de repente, dejo de hablar.
; Algo la asusto. El periquito vuela hasta ella
l9070:	defw l9070_fin,9070		;a148   9070
	defb 04dh,024h,0efh,022h,030h,04bh,096h,0e6h,020h,0ebh,0e4h,0deh,098h,095h,0ebh,0deh,094h,0a4h,051h,052h,0e9h,096h,0f7h,0e9h	;a14c   M$="0Kかに ひと゛くおひ゛え、QRのからのなかに Zし゛こもってしまった。":
	defb 0e5h,096h,0e6h,020h,05ah,09ch,0deh,09ah,0f3h,08fh,0e3h,09ch,0efh,08fh,0e0h,0a1h,022h,03ah	;a164
	defb 08dh,00eh,0c8h,000h,03ah	;a176   GOSUB200:
	defb 08dh,00eh,04eh,025h	;a17b   GOSUB9550
	defb 000h
l9070_fin:
;     Algo la asusto muchisimo y se encerro en su cascaron.
; Y se le posa en la mano
l9080:	defw l9080_fin,9080		;a180   9080
	defb 057h,0efh,01ch,0f4h,001h,03ah	;a184   W=500:
	defb 08dh,00eh,012h,002h,03ah	;a18a   GOSUB530:
	defb 08dh,00eh,0b2h,025h	;a18f   GOSUB9650
	defb 000h
l9080_fin:

hermana_menu:
; Hablar, mirar, pensar
l9100:	defw l9100_fin,9100		;a194   9100
	defb 020h,08dh,00eh,002h,008h,03ah	;a198    GOSUB2050:
	defb 043h,04dh,0efh,014h,03ah	;a19e   CM=3:
	defb 08ch,00eh,096h,023h,03ah	;a1a3   RESTORE9110:
	defb 08dh,00eh,0dch,005h,03ah	;a1a8   GOSUB1500:
	defb 089h,00eh,0a0h,023h	;a1ad   GOTO9120
	defb 000h
l9100_fin:
; Sus nombres
l9110:	defw l9110_fin,9110		;a1b2   9110
	defb 084h,020h,0eah,0e5h,09dh,02ch,0f0h,0f9h,02ch,096h,0fdh,096h,0deh,094h,0f9h	;a1b6   DATA はなす,みる,かんか゛える
	defb 000h
l9110_fin:
;     Hablar
;     Pensar
; A donde lleva cada una
l9120:	defw l9120_fin,9120		;a1c6   9120
	defb 095h,053h,043h,089h,00eh,00eh,024h,02ch,00eh,0aah,023h,02ch,00eh,0fah,023h	;a1ca   ONSCGOTO9230,9130,9210
	defb 000h
l9120_fin:
; Mirar
l9130:	defw l9130_fin,9130		;a1da   9130
	defb 03ah,08fh,0e6h,0f0h,0f9h	;a1de   'みる
	defb 000h
l9130_fin:
; A ella, al periquito o alrededor
l9140:	defw l9140_fin,9140		;a1e4   9140
	defb 020h,08dh,00eh,002h,008h,03ah	;a1e8    GOSUB2050:
	defb 043h,04dh,0efh,014h,03ah	;a1ee   CM=3:
	defb 08ch,00eh,0beh,023h,03ah	;a1f3   RESTORE9150:
	defb 08dh,00eh,0dch,005h,03ah	;a1f8   GOSUB1500:
	defb 089h,00eh,0c8h,023h	;a1fd   GOTO9160
	defb 000h
l9140_fin:
; Sus nombres
l9150:	defw l9150_fin,9150		;a202   9150
	defb 084h,020h,092h,0f3h,093h,0e4h,02ch,092h,0fdh,09ah,02ch,091h,0e0h,0f8h	;a206   DATA いもうと,いんこ,あたり
	defb 000h
l9150_fin:
;     Mi hermana
;     El periquito
;     Alrededor
; A donde llevan
l9160:	defw l9160_fin,9160		;a215   9160
	defb 095h,053h,043h,089h,00eh,0d2h,023h,02ch,00eh,0e6h,023h,02ch,00eh,0dch,023h	;a219   ONSCGOTO9170,9190,9180
	defb 000h
l9160_fin:
; Silencio
l9170:	defw l9170_fin,9170		;a229   9170
	defb 04dh,024h,0efh,022h,030h,083h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,084h,022h,03ah	;a22d   M$="0♦・・・・・・○":
	defb 08dh,00eh,0c8h,000h,03ah	;a23c   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a241   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a246   GOSUB500:
	defb 089h,00eh,08ch,023h	;a24b   GOTO9100
	defb 000h
l9170_fin:
;     "..."
; Una cama y poco mas
l9180:	defw l9180_fin,9180		;a250   9180
	defb 04dh,024h,0efh,022h,030h,0cdh,0deh,0afh,0c4h,05bh,05ch,0e6h,0eah,020h,0eeh,0e4h,0fdh,0e4h,0deh,020h,0e5h,0e6h,0f3h,0e5h	;a254   M$="0ヘ゛ット[\には ほとんと゛ なにもない]^。":
	defb 092h,05dh,05eh,0a1h,022h,03ah	;a26c
	defb 08dh,00eh,0c8h,000h,03ah	;a272   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a277   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a27c   GOSUB500:
	defb 089h,00eh,08ch,023h	;a281   GOTO9100
	defb 000h
l9180_fin:
;     Aparte de la cama, casi no hay nada en el cuarto.
; El periquito lo encontro herido ella, con cinco anios
l9190:	defw l9190_fin,9190		;a286   9190
	defb 04dh,024h,0efh,022h,030h,0b9h,0b6h,0deh,086h,09ch,0e0h,0b2h,0ddh,0bah,086h,020h,0ebh,0fbh,08fh,0e3h,097h,0e0h,0e9h,0eah	;a28a   M$="0ケカ゛をしたインコを ひろってきたのは UVか゛EWのとき。":
	defb 020h,055h,056h,096h,0deh,045h,057h,0e9h,0e4h,097h,0a1h,022h,03ah	;a2a2
	defb 08dh,00eh,0c8h,000h,03ah	;a2af   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a2b4   W=200:
	defb 08dh,00eh,0f4h,001h	;a2b9   GOSUB500
	defb 000h
l9190_fin:
;     Yoshimi tenia cinco anios cuando se encontro un periquito herido.
; Se curo enseguida: otra pista de lo que ella sabe hacer, que se explica en el epilogo
l9200:	defw l9200_fin,9200		;a2be   9200
	defb 04dh,024h,0efh,022h,030h,0b2h,0ddh,0bah,0e9h,0b9h,0b6h,0deh,0eah,020h,0f0h,0f9h,0f0h,0f9h,0e5h,095h,08fh,0e3h,020h,04ch	;a2c2   M$="0インコのケカ゛は みるみるなおって Lの]^を _ひ゛`るようになった。":
	defb 0e9h,05dh,05eh,086h,020h,05fh,0ebh,0deh,060h,0f9h,0f6h,093h,0e6h,0e5h,08fh,0e0h,0a1h,022h,03ah	;a2da
	defb 08dh,00eh,0c8h,000h,03ah	;a2ed   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a2f2   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a2f7   GOSUB500:
	defb 089h,00eh,08ch,023h	;a2fc   GOTO9100
	defb 000h
l9200_fin:
;     El periquito se curo enseguida, y se puso a volar por su cuarto.
; Pensar
l9210:	defw l9210_fin,9210		;a301   9210
	defb 03ah,08fh,0e6h,096h,0fdh,096h,0deh,094h,0f9h	;a305   'かんか゛える
	defb 000h
l9210_fin:
;     Pensar
; Se siente inutil
l9220:	defw l9220_fin,9220		;a30f   9220
	defb 04dh,024h,0efh,022h,030h,055h,056h,0e9h,09ah,0e4h,086h,020h,04eh,094h,0e0h,0a1h,031h,032h,09fh,09ch,0e3h,020h,032h,051h	;a313   M$="0UVのことを Nえた。12そして 2QRのOPさを のろった。":
	defb 052h,0e9h,04fh,050h,09bh,086h,020h,0e9h,0fbh,08fh,0e0h,0a1h,022h,03ah	;a32b
	defb 08dh,00eh,0c8h,000h,03ah	;a339   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a33e   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a343   GOSUB500:
	defb 089h,00eh,08ch,023h	;a348   GOTO9100
	defb 000h
l9220_fin:
;     Pense en Yoshimi. / Y maldije no poder hacer nada.
; Hablar
l9230:	defw l9230_fin,9230		;a34d   9230
	defb 03ah,08fh,0e6h,0eah,0e5h,09dh	;a351   'はなす
	defb 000h
l9230_fin:
;     Hablar
; Lo que toca
l9240:	defw l9240_fin,9240		;a358   9240
	defb 095h,046h,028h,00fh,00fh,029h,089h,00eh,04ah,024h,02ch,00eh,072h,024h,02ch,00eh,09ah,024h	;a35c   ONF(15)GOTO9290,9330,9370
	defb 000h
l9240_fin:
; La primera: "Puedo contarte una tonteria?"
l9250:	defw l9250_fin,9250		;a36f   9250
	defb 08dh,00eh,0d0h,007h,03ah	;a373   GOSUB2000:
	defb 08dh,00eh,030h,025h,03ah	;a378   GOSUB9520:
	defb 04dh,024h,0efh,022h,030h,0a2h,055h,056h,0a4h,032h,0eah,0deh,096h,0e5h,09ah,0e4h,096h,0f3h,09ch,0fah,0e5h,092h,099h,0e4h	;a37d   M$="0「UV、2は゛かなことかもしれないけと゛、fいていいかい♣」":
	defb 0deh,0a4h,066h,092h,0e3h,092h,092h,096h,092h,082h,0a3h,022h,03ah	;a395
	defb 08dh,00eh,0c8h,000h,03ah	;a3a2   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a3a7   W=200:
	defb 08dh,00eh,0f4h,001h	;a3ac   GOSUB500
	defb 000h
l9250_fin:
;     "Yoshimi, igual es una tonteria, pero puedo contarte algo?"
; Silencio
l9260:	defw l9260_fin,9260		;a3b1   9260
	defb 04dh,024h,0efh,022h,030h,083h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,084h,022h,03ah	;a3b5   M$="0♦・・・・・・○":
	defb 08dh,00eh,0c8h,000h,03ah	;a3c4   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a3c9   W=200:
	defb 08dh,00eh,0f4h,001h	;a3ce   GOSUB500
	defb 000h
l9260_fin:
;     "..."
; "Me habre vuelto loco?"
l9270:	defw l9270_fin,9270		;a3d3   9270
	defb 04dh,024h,0efh,022h,030h,0a2h,04dh,0eah,0a4h,062h,096h,0deh,061h,0e6h,0e5h,08fh,0e1h,08ch,08fh,0e0h,0fdh,0e0h,0deh,0fbh	;a3d7   M$="0「Mは、bか゛aになっちゃったんた゛ろうか♣」":
	defb 093h,096h,082h,0a3h,022h,03ah	;a3ef
	defb 08dh,00eh,0c8h,000h,03ah	;a3f5   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a3fa   W=200:
	defb 08dh,00eh,0f4h,001h	;a3ff   GOSUB500
	defb 000h
l9270_fin:
;     "Me habre vuelto loco?"
; Silencio. F(15) a 1
l9280:	defw l9280_fin,9280		;a404   9280
	defb 04dh,024h,0efh,022h,030h,083h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,084h,022h,03ah	;a408   M$="0♦・・・・・・○":
	defb 08dh,00eh,0c8h,000h,03ah	;a417   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a41c   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a421   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;a426   F(15)=1:
	defb 089h,00eh,08ch,023h	;a42e   GOTO9100
	defb 000h
l9280_fin:
;     "..."
; La segunda: "He visto un samurai"
l9290:	defw l9290_fin,9290		;a433   9290
	defb 020h,04dh,024h,0efh,022h,030h,0a2h,04dh,0eah,0a4h,0bbh,0d1h,0d7h,0b2h,086h,063h,0e0h,0fdh,0e0h,0deh,0a1h,0a3h,022h,03ah	;a437    M$="0「Mは、サムライをcたんた゛。」":
	defb 08dh,00eh,0c8h,000h,03ah	;a44f   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a454   W=200:
	defb 08dh,00eh,0f4h,001h	;a459   GOSUB500
	defb 000h
l9290_fin:
;     "He visto un samurai."
; Silencio
l9300:	defw l9300_fin,9300		;a45e   9300
	defb 04dh,024h,0efh,022h,030h,083h,0a5h,0a5h,0a5h,0a5h,0a5h,0a5h,084h,022h,03ah	;a462   M$="0♦・・・・・・○":
	defb 08dh,00eh,0c8h,000h,03ah	;a471   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a476   W=200:
	defb 08dh,00eh,0f4h,001h	;a47b   GOSUB500
	defb 000h
l9300_fin:
;     "..."
; "Tu que crees?"
l9310:	defw l9310_fin,9310		;a480   9310
	defb 020h,04dh,024h,0efh,022h,030h,0a2h,0e8h,094h,0a4h,032h,0e4h,0deh,093h,064h,093h,082h,0a3h,022h,03ah	;a484    M$="0「ねえ、2と゛うdう♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;a498   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a49d   W=200:
	defb 08dh,00eh,0f4h,001h	;a4a2   GOSUB500
	defb 000h
l9310_fin:
;     "Di, tu que crees?"
; Ella dice que no con la cabeza y llora. F(15) a 2
l9320:	defw l9320_fin,9320		;a4a7   9320
	defb 04dh,024h,0efh,022h,030h,09fh,093h,092h,093h,0e4h,020h,055h,056h,0eah,0a4h,098h,0ebh,0deh,086h,0ech,0f8h,020h,0e5h,0f0h	;a4ab   M$="0そういうと UVは、くひ゛をふり なみた゛をなか゛した。":
	defb 0e0h,0deh,086h,0e5h,096h,0deh,09ch,0e0h,0a1h,022h,03ah	;a4c3
	defb 08dh,00eh,0c8h,000h,03ah	;a4ce   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a4d3   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a4d8   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,013h,03ah	;a4dd   F(15)=2:
	defb 089h,00eh,08ch,023h	;a4e5   GOTO9100
	defb 000h
l9320_fin:
;     Al oirlo, Yoshimi nego con la cabeza y se le cayeron las lagrimas.
; La tercera: "No me digas que..."
l9330:	defw l9330_fin,9330		;a4ea   9330
	defb 04dh,024h,0efh,022h,030h,0a2h,0f3h,09ch,096h,09ch,0e3h,0a5h,0a5h,0a5h,0a3h,022h,03ah	;a4ee   M$="0「もしかして・・・」":
	defb 08dh,00eh,0c8h,000h,03ah	;a4ff   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a504   W=200:
	defb 08dh,00eh,0f4h,001h	;a509   GOSUB500
	defb 000h
l9330_fin:
;     "No me digas que..."
; Ella tambien los ve, y por eso dejo de hablar
l9340:	defw l9340_fin,9340		;a50e   9340
	defb 04dh,024h,0efh,022h,030h,0a2h,055h,056h,0a4h,032h,095h,0efh,094h,0f3h,063h,0f9h,0e9h,096h,082h,032h,031h,095h,0efh,094h	;a512   M$="0「UV、2おまえもcるのか♣21おまえか゛しゃへ゛らなくなったのは、あのサムライをcたせいなのか♣♠」":
	defb 096h,0deh,09ch,08ch,0edh,0deh,0f7h,0e5h,098h,0e5h,08fh,0e0h,0e9h,0eah,0a4h,091h,0e9h,0bbh,0d1h,0d7h,0b2h,086h,063h,0e0h	;a52a
	defb 09eh,092h,0e5h,0e9h,096h,082h,080h,0a3h,022h,03ah	;a542
	defb 08dh,00eh,0c8h,000h,03ah	;a54c   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a551   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a556   GOSUB500:
	defb 08dh,00eh,0d0h,007h,03ah	;a55b   GOSUB2000:
	defb 08dh,00eh,03ah,025h	;a560   GOSUB9530
	defb 000h
l9340_fin:
;     "Yoshimi, tu tambien lo ves? / Dejaste de hablar por haber visto a ese samurai?"
; "Tengo... miedo..."
l9350:	defw l9350_fin,9350		;a565   9350
	defb 04dh,024h,0efh,022h,030h,083h,09ah,0a5h,0a5h,0fch,0a5h,0a5h,092h,0a5h,0a5h,0f6h,0a4h,031h,032h,09ah,0a5h,0a5h,0fch,0a5h	;a569   M$="0♦こ・・わ・・い・・よ、12こ・・わ・・い・・よ・・○":
	defb 0a5h,092h,0a5h,0a5h,0f6h,0a5h,0a5h,084h,022h,03ah	;a581
	defb 08dh,00eh,0c8h,000h,03ah	;a58b   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a590   W=200:
	defb 08dh,00eh,0f4h,001h	;a595   GOSUB500
	defb 000h
l9350_fin:
;     "Ten... go... mie... do... / Ten... go... mie... do..."
; La primera vez en siete anios. F(15) a 3
l9360:	defw l9360_fin,9360		;a59a   9360
	defb 04dh,024h,0efh,022h,030h,04dh,0eah,0a4h,047h,053h,0ech,0deh,0f8h,0e6h,020h,04ch,0e9h,065h,086h,020h,066h,092h,0e0h,0a1h	;a59e   M$="0Mは、GSふ゛りに Lのeを fいた。":
	defb 022h,03ah	;a5b6
	defb 08dh,00eh,0c8h,000h,03ah	;a5b8   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a5bd   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a5c2   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,014h,03ah	;a5c7   F(15)=3:
	defb 089h,00eh,08ch,023h	;a5cf   GOTO9100
	defb 000h
l9360_fin:
;     Oi la voz de mi hermana por primera vez en siete anios.
; La cuarta: "Tranquila"
l9370:	defw l9370_fin,9370		;a5d4   9370
	defb 04dh,024h,0efh,022h,030h,0a2h,055h,056h,0a4h,032h,0e0h,0deh,092h,09ch,0deh,08eh,093h,0ech,0deh,0e0h,0deh,0f6h,0a1h,0a3h	;a5d8   M$="0「UV、2た゛いし゛ょうふ゛た゛よ。」":
	defb 022h,03ah	;a5f0
	defb 08dh,00eh,0c8h,000h,03ah	;a5f2   GOSUB200:
	defb 057h,0efh,01ch,02ch,001h,03ah	;a5f7   W=300:
	defb 08dh,00eh,0f4h,001h,03ah	;a5fd   GOSUB500:
	defb 053h,04eh,0efh,011h,03ah	;a602   SN=0:
	defb 08dh,00eh,058h,002h,03ah	;a607   GOSUB600:
	defb 08dh,00eh,002h,008h,03ah	;a60c   GOSUB2050:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00fh,029h,03ah	;a611   _FO(-1,15):
	defb 08dh,00eh,03eh,008h,03ah	;a61c   GOSUB2110:
	defb 08dh,00eh,0f8h,007h	;a621   GOSUB2040
	defb 000h
l9370_fin:
;     "Yoshimi, tranquila."
; F(1) a 1: ya puede salir el samurai en el cuarto. Vuelve a la puerta
l9380:	defw l9380_fin,9380		;a626   9380
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a62a   SETPAGE,3:
	defb 09fh,03ah	;a632   CLS:
	defb 0cfh,022h,061h,032h,02dh,031h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;a634   BLOAD"a2-1.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;a642   _BIRON(3,0,2,0):
	defb 09fh,03ah	;a652   CLS:
	defb 0bdh,0efh,08ch,03ah	;a654   COLOR=RESTORE:
	defb 046h,028h,012h,029h,0efh,012h,03ah	;a658   F(1)=1:
	defb 089h,00eh,040h,01fh	;a65f   GOTO8000
	defb 000h
l9380_fin:


; ===== LA HERMANA: SUS DIBUJOS =====
; Las rutinas del cuarto de ella
l9500:	defw l9500_fin,9500		;a664   9500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,041h	;a668   'A
	defb 000h
l9500_fin:

hermana_ventana:
; Ella en la ventana
l9510:	defw l9510_fin,9510		;a66d   9510
	defb 0d6h,028h,011h,02ch,00fh,048h,029h,0f2h,028h,00fh,06fh,02ch,00fh,097h,029h,02ch,013h,0d9h,028h,00fh,048h,02ch,00fh,020h	;a671   COPY(0,72)-(111,151),2TO(72,32),3:
	defb 029h,02ch,014h,03ah	;a689
	defb 08eh	;a68d   RETURN
	defb 000h
l9510_fin:

hermana_caras:
; Las dos caras
l9520:	defw l9520_fin,9520		;a68f   9520
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,047h,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh,020h,029h	;a693   COPY(0,0)-(63,71),2TO(32,32),3:
	defb 02ch,014h,03ah	;a6ab
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,047h,029h,02ch,013h,0d9h,028h,00fh,0b0h,02ch,00fh,028h	;a6ae   COPY(64,0)-(111,71),2TO(176,40),3:
	defb 029h,02ch,014h,03ah	;a6c6
	defb 08eh	;a6ca   RETURN
	defb 000h
l9520_fin:

hermana_abraza:
; El se agacha
l9530:	defw l9530_fin,9530		;a6cc   9530
	defb 0d6h,028h,00fh,070h,02ch,00fh,048h,029h,0f2h,028h,00fh,0afh,02ch,00fh,08fh,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh	;a6d0   COPY(112,72)-(175,143),2TO(96,32),3:
	defb 020h,029h,02ch,014h,03ah	;a6e8
	defb 057h,0efh,01ch,02ch,001h,03ah	;a6ed   W=300:
	defb 08dh,00eh,012h,002h	;a6f3   GOSUB530
	defb 000h
l9530_fin:
; La abraza: dos dibujos
l9540:	defw l9540_fin,9540		;a6f8   9540
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;a6fc   FORI=0TO1:
	defb 0d6h,028h,00fh,070h,0f1h,049h,0f3h,00fh,048h,02ch,011h,029h,0f2h,028h,00fh,0afh,0f1h,049h,0f3h,00fh,048h,02ch,00fh,047h	;a703   COPY(112+I*72,0)-(175+I*72,71),2TO(96,32),3:
	defb 029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh,020h,029h,02ch,014h,03ah	;a71b
	defb 057h,0efh,00fh,064h,03ah	;a729   W=100:
	defb 08dh,00eh,012h,002h,03ah	;a72e   GOSUB530:
	defb 083h,03ah	;a733   NEXT:
	defb 08eh	;a735   RETURN
	defb 000h
l9540_fin:

hermana_pajaro:
; El periquito cruza la habitacion en quince pasos
l9550:	defw l9550_fin,9550		;a737   9550
	defb 058h,0efh,011h,03ah	;a73b   X=0:
	defb 082h,049h,0efh,011h,0d9h,00fh,00eh,03ah	;a73f   FORI=0TO14:
	defb 08dh,00eh,048h,026h	;a747   GOSUB9800
	defb 000h
l9550_fin:
; Tres dibujos de las alas, que se turnan
l9570:	defw l9570_fin,9570		;a74c   9570
	defb 0d6h,028h,00fh,0d8h,02ch,00fh,048h,0f1h,058h,0f3h,00fh,020h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,067h,0f1h,058h,0f3h,00fh	;a750   COPY(216,72+X*32)-(255,103+X*32),2TO(40+I*8,168-I*4),0,TPSET
	defb 020h,029h,02ch,013h,0d9h,028h,00fh,028h,0f1h,049h,0f3h,019h,02ch,00fh,0a8h,0f2h,049h,0f3h,015h,029h,02ch,011h,02ch,054h	;a768
	defb 0c2h	;a780
	defb 000h
l9570_fin:
; A la pantalla
l9600:	defw l9600_fin,9600		;a782   9600
	defb 08dh,00eh,052h,026h	;a786   GOSUB9810
	defb 000h
l9600_fin:
; El dibujo siguiente
l9610:	defw l9610_fin,9610		;a78b   9610
	defb 058h,0efh,058h,0f1h,012h,03ah	;a78f   X=X+1:
	defb 08bh,058h,0eeh,013h,0dah	;a795   IFX>2THEN
	defb 058h,0efh,011h	;a79a   X=0
	defb 000h
l9610_fin:
; Otro paso
l9620:	defw l9620_fin,9620		;a79e   9620
	defb 083h,03ah	;a7a2   NEXT:
	defb 08eh	;a7a4   RETURN
	defb 000h
l9620_fin:

hermana_posa:
; Y vuelve bajando: 29 pasos
l9650:	defw l9650_fin,9650		;a7a6   9650
	defb 058h,0efh,014h,03ah	;a7aa   X=3:
	defb 082h,049h,0efh,011h,0d9h,00fh,038h,0dch,013h,03ah	;a7ae   FORI=0TO56STEP2:
	defb 08dh,00eh,048h,026h	;a7b8   GOSUB9800
	defb 000h
l9650_fin:
; Otros cuatro dibujos
l9670:	defw l9670_fin,9670		;a7bd   9670
	defb 020h,0d6h,028h,058h,0f3h,00fh,018h,02ch,00fh,098h,029h,0f2h,028h,058h,0f3h,00fh,018h,0f1h,00fh,017h,02ch,00fh,0bfh,029h	;a7c1    COPY(X*24,152)-(X*24+23,191),2TO(152-I,120+I/2),0,TPSET
	defb 02ch,013h,0d9h,028h,00fh,098h,0f2h,049h,02ch,00fh,078h,0f1h,049h,0f4h,013h,029h,02ch,011h,02ch,054h,0c2h	;a7d9
	defb 000h
l9670_fin:
; A la pantalla
l9710:	defw l9710_fin,9710		;a7ef   9710
	defb 08dh,00eh,052h,026h	;a7f3   GOSUB9810
	defb 000h
l9710_fin:
; El siguiente
l9720:	defw l9720_fin,9720		;a7f8   9720
	defb 058h,0efh,058h,0f1h,012h,03ah	;a7fc   X=X+1:
	defb 08bh,058h,0eeh,014h,0dah	;a802   IFX>3THEN
	defb 058h,0efh,011h	;a807   X=0
	defb 000h
l9720_fin:
; Otro paso
l9730:	defw l9730_fin,9730		;a80b   9730
	defb 083h	;a80f   NEXT
	defb 000h
l9730_fin:
; Frena
l9740:	defw l9740_fin,9740		;a811   9740
	defb 08dh,00eh,048h,026h,03ah	;a815   GOSUB9800:
	defb 0d6h,028h,00fh,060h,02ch,00fh,098h,029h,0f2h,028h,00fh,077h,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh	;a81a   COPY(96,152)-(119,191),2TO(96,148),0,TPSET:
	defb 094h,029h,02ch,011h,02ch,054h,0c2h,03ah	;a832
	defb 08dh,00eh,052h,026h	;a83a   GOSUB9810
	defb 000h
l9740_fin:
; Se posa, en tres dibujos
l9750:	defw l9750_fin,9750		;a83f   9750
	defb 082h,049h,0efh,011h,0d9h,013h,03ah	;a843   FORI=0TO2:
	defb 08dh,00eh,048h,026h,03ah	;a84a   GOSUB9800:
	defb 0d6h,028h,00fh,078h,0f1h,049h,0f3h,00fh,020h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,097h,0f1h,049h,0f3h,00fh,020h,02ch,00fh	;a84f   COPY(120+I*32,160)-(151+I*32,191),2TO(88,156),0,TPSET:
	defb 0bfh,029h,02ch,013h,0d9h,028h,00fh,058h,02ch,00fh,09ch,029h,02ch,011h,02ch,054h,0c2h,03ah	;a867
	defb 08dh,00eh,052h,026h,03ah	;a879   GOSUB9810:
	defb 083h	;a87e   NEXT
	defb 000h
l9750_fin:
; Pliega las alas, con su ruido: el unico sitio donde suena
l9760:	defw l9760_fin,9760		;a880   9760
	defb 057h,0efh,00fh,0c8h,03ah	;a884   W=200:
	defb 08dh,00eh,012h,002h,03ah	;a889   GOSUB530:
	defb 08dh,00eh,048h,026h,03ah	;a88e   GOSUB9800:
	defb 0d6h,028h,00fh,0d8h,02ch,00fh,0a8h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,058h,02ch,00fh	;a893   COPY(216,168)-(255,191),2TO(88,164),0,TPSET:
	defb 0a4h,029h,02ch,011h,02ch,054h,0c2h,03ah	;a8ab
	defb 08dh,00eh,052h,026h,03ah	;a8b3   GOSUB9810:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,034h,000h,029h,03ah	;a8b8   _SOUT(&H34):
	defb 057h,0efh,01ch,02ch,001h,03ah	;a8c3   W=300:
	defb 08dh,00eh,012h,002h	;a8c9   GOSUB530
	defb 000h
l9760_fin:
; Y se queda
l9770:	defw l9770_fin,9770		;a8ce   9770
	defb 08dh,00eh,048h,026h,03ah	;a8d2   GOSUB9800:
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,0d7h,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,058h,02ch,00fh	;a8d7   COPY(184,160)-(215,191),2TO(88,156),0,TPSET:
	defb 09ch,029h,02ch,011h,02ch,054h,0c2h,03ah	;a8ef
	defb 08dh,00eh,052h,026h,03ah	;a8f7   GOSUB9810:
	defb 08eh	;a8fc   RETURN
	defb 000h
l9770_fin:

hermana_fondo:
; El fondo limpio, en la pagina 0
l9800:	defw l9800_fin,9800		;a8fe   9800
	defb 0d6h,028h,011h,02ch,00fh,048h,029h,0f2h,028h,00fh,06fh,02ch,00fh,097h,029h,02ch,013h,0d9h,028h,00fh,028h,02ch,00fh,078h	;a902   COPY(0,72)-(111,151),2TO(40,120),0:
	defb 029h,02ch,011h,03ah	;a91a
	defb 08eh	;a91e   RETURN
	defb 000h
l9800_fin:

hermana_copia:
; Lo montado, a la pantalla
l9810:	defw l9810_fin,9810		;a920   9810
	defb 0d6h,028h,00fh,028h,02ch,00fh,078h,029h,0f2h,028h,00fh,097h,02ch,00fh,0c7h,029h,02ch,011h,0d9h,028h,00fh,048h,02ch,00fh	;a924   COPY(40,120)-(151,199),0TO(72,32),3:
	defb 020h,029h,02ch,014h,03ah	;a93c
	defb 08eh	;a941   RETURN
	defb 000h
l9810_fin:


; ===== LA ESCUELA =====

escuela:
; Sitio 3. F(15), si ya se ha mirado
l10000:	defw l10000_fin,10000		;a943   10000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;a947   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;a94f   F(16)=0:
	defb 046h,028h,011h,029h,0efh,014h,03ah	;a957   F(0)=3:
	defb 03ah,08fh,0e6h,023h,073h,06bh	;a95e   '#sk
	defb 000h
l10000_fin:
; El edificio, con el cielo rojo
l10010:	defw l10010_fin,10010		;a965   10010
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;a969   SETPAGE3,3:
	defb 09fh,03ah	;a972   CLS:
	defb 08dh,00eh,00eh,029h,03ah	;a974   GOSUB10510:
	defb 08dh,00eh,0deh,008h,03ah	;a979   GOSUB2270:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;a97e   _FO(-1,1)
	defb 000h
l10010_fin:
; Lo enciende
l10020:	defw l10020_fin,10020		;a988   10020
	defb 08dh,00eh,034h,008h,03ah	;a98c   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;a991   _FI(-1,10)
	defb 000h
l10020_fin:

escuela_menu:
; Mirar o moverse
l10100:	defw l10100_fin,10100		;a99c   10100
	defb 020h,08dh,00eh,002h,008h,03ah	;a9a0    GOSUB2050:
	defb 043h,04dh,0efh,013h,03ah	;a9a6   CM=2:
	defb 08ch,00eh,07eh,027h,03ah	;a9ab   RESTORE10110:
	defb 08dh,00eh,0dch,005h,03ah	;a9b0   GOSUB1500:
	defb 089h,00eh,088h,027h	;a9b5   GOTO10120
	defb 000h
l10100_fin:
; Sus nombres
l10110:	defw l10110_fin,10110		;a9ba   10110
	defb 084h,020h,0f0h,0f9h,02ch,092h,0e4h,0deh,093h,09dh,0f9h	;a9be   DATA みる,いと゛うする
	defb 000h
l10110_fin:
;     Moverse
; A donde llevan
l10120:	defw l10120_fin,10120		;a9ca   10120
	defb 095h,053h,043h,089h,00eh,0d8h,027h,02ch,00eh,092h,027h	;a9ce   ONSCGOTO10200,10130
	defb 000h
l10120_fin:
; Moverse
l10130:	defw l10130_fin,10130		;a9da   10130
	defb 03ah,08fh,0e6h,092h,0e4h,0deh,093h	;a9de   'いと゛う
	defb 000h
l10130_fin:
;     Irse
; Tres sitios
l10140:	defw l10140_fin,10140		;a9e6   10140
	defb 020h,08dh,00eh,002h,008h,03ah	;a9ea    GOSUB2050:
	defb 043h,04dh,0efh,014h,03ah	;a9f0   CM=3:
	defb 08ch,00eh,0a6h,027h,03ah	;a9f5   RESTORE10150:
	defb 08dh,00eh,0dch,005h,03ah	;a9fa   GOSUB1500:
	defb 089h,00eh,0b0h,027h	;a9ff   GOTO10160
	defb 000h
l10140_fin:
; El aula, la biblioteca u otro lugar
l10150:	defw l10150_fin,10150		;aa04   10150
	defb 084h,020h,097h,08eh,093h,09ch,0e2h,02ch,0e4h,09ch,08eh,09ch,0e2h,02ch,0eeh,096h,0e9h,0eah,0deh,09ch,08eh	;aa08   DATA きょうしつ,としょしつ,ほかのは゛しょ
	defb 000h
l10150_fin:
;     El aula
;     La biblioteca
;     Otro lugar
; El tercero, a elegir sitio
l10160:	defw l10160_fin,10160		;aa1e   10160
	defb 095h,053h,043h,089h,00eh,0c4h,027h,02ch,00eh,0ceh,027h,02ch,00eh,058h,01bh	;aa22   ONSCGOTO10180,10190,7000
	defb 000h
l10160_fin:
; El aula, con sus dibujos
l10180:	defw l10180_fin,10180		;aa32   10180
	defb 08dh,00eh,0d0h,007h,03ah	;aa36   GOSUB2000:
	defb 09fh,03ah	;aa3b   CLS:
	defb 08dh,00eh,03eh,008h,03ah	;aa3d   GOSUB2110:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;aa42   SETPAGE,3:
	defb 09fh,03ah	;aa4a   CLS:
	defb 0cfh,022h,061h,032h,02dh,035h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;aa4c   BLOAD"a2-5.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;aa5a   _BIRON(3,0,2,0):
	defb 089h,00eh,0f6h,027h	;aa6a   GOTO10230
	defb 000h
l10180_fin:
; La biblioteca
l10190:	defw l10190_fin,10190		;aa6f   10190
	defb 08dh,00eh,0d0h,007h,03ah	;aa73   GOSUB2000:
	defb 09fh,03ah	;aa78   CLS:
	defb 08dh,00eh,03eh,008h,03ah	;aa7a   GOSUB2110:
	defb 089h,00eh,098h,03ah	;aa7f   GOTO15000
	defb 000h
l10190_fin:
; Mirar
l10200:	defw l10200_fin,10200		;aa84   10200
	defb 03ah,08fh,0e6h,0f0h,0f9h	;aa88   'みる
	defb 000h
l10200_fin:
; La segunda vez: de repente oscurece
l10210:	defw l10210_fin,10210		;aa8e   10210
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,012h,0dah	;aa92   IFF(15)=1THEN
	defb 04dh,024h,0efh,022h,030h,0a5h,0a5h,0a5h,095h,096h,09ch,092h,0a1h,032h,06bh,0e6h,020h,052h,098h,0e5h,08fh,0e3h,097h,0e0h	;aa9b   M$="0・・・おかしい。2kに Rくなってきた。":
	defb 0a1h,022h,03ah	;aab3
	defb 08dh,00eh,0c8h,000h,03ah	;aab6   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;aabb   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;aac0   GOSUB500:
	defb 089h,00eh,074h,027h	;aac5   GOTO10100
	defb 000h
l10210_fin:
;     ...Que raro. De repente se ha puesto oscuro.
; La primera: un colegio enorme, con secundaria y bachillerato juntos
l10220:	defw l10220_fin,10220		;aaca   10220
	defb 04dh,024h,0efh,022h,030h,04dh,09ch,0deh,04ah,04bh,04ch,0e6h,020h,04eh,04fh,0e4h,020h,051h,050h,096h,0deh,091h,0f9h,0cfh	;aace   M$="0Mし゛JKLに NOと QPか゛あるマンモスPた゛。":
	defb 0ddh,0d3h,0bdh,050h,0e0h,0deh,0a1h,022h,03ah	;aae6
	defb 08dh,00eh,0c8h,000h,03ah	;aaef   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;aaf4   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;aaf9   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;aafe   F(15)=1:
	defb 089h,00eh,074h,027h	;ab06   GOTO10100
	defb 000h
l10220_fin:
;     Es un colegio enorme, con secundaria y bachillerato en el mismo recinto.


; ===== EL AULA =====

aula:
; F(3) a 1 solo con entrar: con eso ya se abre la puerta de la hermana y sale el ninio del parque
l10230:	defw l10230_fin,10230		;ab0b   10230
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;ab0f   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;ab17   F(16)=0:
	defb 046h,028h,014h,029h,0efh,012h,03ah	;ab1f   F(3)=1:
	defb 03ah,08fh,0e6h,023h,063h,06ch	;ab26   '#cl
	defb 000h
l10230_fin:
; Los companieros
l10240:	defw l10240_fin,10240		;ab2d   10240
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;ab31   SETPAGE3,3:
	defb 09fh,03ah	;ab3a   CLS:
	defb 08dh,00eh,018h,029h,03ah	;ab3c   GOSUB10520:
	defb 08dh,00eh,0a2h,008h,03ah	;ab41   GOSUB2210:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;ab46   _FO(-1,1)
	defb 000h
l10240_fin:
; La enciende
l10250:	defw l10250_fin,10250		;ab50   10250
	defb 08dh,00eh,034h,008h,03ah	;ab54   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;ab59   _FI(-1,10)
	defb 000h
l10250_fin:

aula_menu:
; Mirar, hablar, salir
l10260:	defw l10260_fin,10260		;ab64   10260
	defb 020h,08dh,00eh,002h,008h,03ah	;ab68    GOSUB2050:
	defb 043h,04dh,0efh,014h,03ah	;ab6e   CM=3:
	defb 08ch,00eh,01eh,028h,03ah	;ab73   RESTORE10270:
	defb 08dh,00eh,0dch,005h,03ah	;ab78   GOSUB1500:
	defb 089h,00eh,028h,028h	;ab7d   GOTO10280
	defb 000h
l10260_fin:
; Sus nombres
l10270:	defw l10270_fin,10270		;ab82   10270
	defb 084h,020h,0f0h,0f9h,02ch,0eah,0e5h,09dh,02ch,0e3h,0deh,0f9h	;ab86   DATA みる,はなす,て゛る
	defb 000h
l10270_fin:
;     Hablar
; A donde llevan
l10280:	defw l10280_fin,10280		;ab93   10280
	defb 095h,053h,043h,089h,00eh,032h,028h,02ch,00eh,096h,028h,02ch,00eh,0d2h,028h	;ab97   ONSCGOTO10290,10390,10450
	defb 000h
l10280_fin:
; Mirar: lo que cuchichean de el
l10290:	defw l10290_fin,10290		;aba7   10290
	defb 03ah,08fh,0e6h,0f0h,0f9h	;abab   'みる
	defb 000h
l10290_fin:
; Despues de lo de la biblioteca, dicen otra cosa
l10300:	defw l10300_fin,10300		;abb1   10300
	defb 08bh,046h,028h,016h,029h,0efh,012h,0dah	;abb5   IFF(5)=1THEN
	defb 00eh,064h,028h	;abbd   10340
	defb 03ah,0a1h,095h,046h,028h,00fh,00fh,029h,089h,00eh,05ah,028h	;abc0   ELSEONF(15)GOTO10330
	defb 000h
l10300_fin:
; "Creo que esta un poco..."
l10310:	defw l10310_fin,10310		;abcd   10310
	defb 08dh,00eh,022h,029h,03ah	;abd1   GOSUB10530:
	defb 04dh,024h,0efh,022h,030h,083h,0a5h,0a5h,0a5h,097h,08fh,0e4h,0a4h,09ah,09ah,096h,0deh,020h,0e1h,08eh,08fh,0e4h,020h,0b1h	;abd6   M$="0♦・・・きっと、ここか゛ ちょっと アレなのよ・・・○":
	defb 0dah,0e5h,0e9h,0f6h,0a5h,0a5h,0a5h,084h,022h,03ah	;abee
	defb 08dh,00eh,0c8h,000h,03ah	;abf8   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;abfd   W=200:
	defb 08dh,00eh,0f4h,001h	;ac02   GOSUB500
	defb 000h
l10310_fin:
;     "... Seguro que esta un poco de aqui..."
; "A ver si le da otra vez." F(15) a 1
l10320:	defw l10320_fin,10320		;ac07   10320
	defb 08dh,00eh,02ch,029h,03ah	;ac0b   GOSUB10540:
	defb 04dh,024h,0efh,022h,030h,083h,0e3h,0deh,0f3h,0a4h,068h,069h,096h,0deh,06ah,092h,0e5h,0a1h,032h,0efh,0e0h,06bh,0e6h,020h	;ac10   M$="0♦て゛も、hiか゛jいな。2またkに あは゛れるかもしれないし・・・○":
	defb 091h,0eah,0deh,0fah,0f9h,096h,0f3h,09ch,0fah,0e5h,092h,09ch,0a5h,0a5h,0a5h,084h,022h,03ah	;ac28
	defb 08dh,00eh,0c8h,000h,03ah	;ac3a   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ac3f   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ac44   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;ac49   F(15)=1:
	defb 089h,00eh,014h,028h	;ac51   GOTO10260
	defb 000h
l10320_fin:
;     "Pero que mal rollo. A ver si le da otra vez de repente..."
; "Que asco"
l10330:	defw l10330_fin,10330		;ac56   10330
	defb 08dh,00eh,036h,029h,03ah	;ac5a   GOSUB10550:
	defb 04dh,024h,0efh,022h,030h,083h,092h,0f4h,0e8h,0a4h,084h,022h,03ah	;ac5f   M$="0♦いやね、○":
	defb 08dh,00eh,0c8h,000h,03ah	;ac6c   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ac71   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ac76   GOSUB500:
	defb 089h,00eh,014h,028h	;ac7b   GOTO10260
	defb 000h
l10330_fin:
;     "Que asco."
; Despues: la segunda vez se salta las dos primeras frases
l10340:	defw l10340_fin,10340		;ac80   10340
	defb 095h,046h,028h,00fh,00fh,029h,089h,00eh,082h,028h	;ac84   ONF(15)GOTO10370
	defb 000h
l10340_fin:
; "Dicen que llamo monstruo a Tatsuma." El rubio de la biblioteca, seguramente
l10350:	defw l10350_fin,10350		;ac8f   10350
	defb 08dh,00eh,022h,029h,03ah	;ac93   GOSUB10530:
	defb 04dh,024h,0efh,022h,030h,083h,0c0h,0c2h,0cfh,06ch,086h,0a4h,06dh,06eh,0f6h,0eah,0deh,0fch,0f8h,09ch,0e0h,0f7h,09ch,092h	;ac98   M$="0♦タツマlを、mnよは゛わりしたらしいわよ・・・○":
	defb 0fch,0f6h,0a5h,0a5h,0a5h,084h,022h,03ah	;acb0
	defb 08dh,00eh,0c8h,000h,03ah	;acb8   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;acbd   W=200:
	defb 08dh,00eh,0f4h,001h	;acc2   GOSUB500
	defb 000h
l10350_fin:
;     "Dicen que llamo monstruo a Tatsuma..."
; "No se lo perdono"
l10360:	defw l10360_fin,10360		;acc7   10360
	defb 04dh,024h,0efh,022h,030h,083h,0f5h,0f9h,09eh,0e5h,092h,0fch,0e8h,0a5h,0a5h,0a5h,084h,022h,03ah	;accb   M$="0♦ゆるせないわね・・・○":
	defb 08dh,00eh,0c8h,000h,03ah	;acde   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ace3   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ace8   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h	;aced   F(15)=1
	defb 000h
l10360_fin:
;     "No se lo perdono..."
; "Que lo lleven al psiquiatrico"
l10370:	defw l10370_fin,10370		;acf5   10370
	defb 08dh,00eh,02ch,029h,03ah	;acf9   GOSUB10540:
	defb 04dh,024h,0efh,022h,030h,083h,06fh,0e9h,070h,0eah,0a4h,0e5h,0e6h,09ch,0e3h,0fdh,0e0h,0deh,0fbh,0a5h,0a5h,0a5h,031h,032h	;acfe   M$="0♦oのpは、なにしてんた゛ろ・・・12qrstに つれていけは゛ いいのに・・・○":
	defb 071h,072h,073h,074h,0e6h,020h,0e2h,0fah,0e3h,092h,099h,0eah,0deh,020h,092h,092h,0e9h,0e6h,0a5h,0a5h,0a5h,084h,022h,03ah	;ad16
	defb 08dh,00eh,0c8h,000h,03ah	;ad2e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ad33   W=200:
	defb 08dh,00eh,0f4h,001h	;ad38   GOSUB500
	defb 000h
l10370_fin:
;     "Y su familia que hace? / Podian llevarlo al psiquiatrico..."
; "En esa familia estan todos mal"
l10380:	defw l10380_fin,10380		;ad3d   10380
	defb 08dh,00eh,036h,029h,03ah	;ad41   GOSUB10550:
	defb 04dh,024h,0efh,022h,030h,083h,0e3h,0deh,0f3h,0e8h,0a4h,091h,09fh,09ah,0e9h,06fh,0e9h,070h,0eah,0a4h,0f0h,0e5h,020h,095h	;ad46   M$="0♦て゛もね、あそこのoのpは、みな おかしいらしいわよ・・・○":
	defb 096h,09ch,092h,0f7h,09ch,092h,0fch,0f6h,0a5h,0a5h,0a5h,084h,022h,03ah	;ad5e
	defb 08dh,00eh,0c8h,000h,03ah	;ad6c   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ad71   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ad76   GOSUB500:
	defb 089h,00eh,014h,028h	;ad7b   GOTO10260
	defb 000h
l10380_fin:
;     "Pues dicen que en esa casa estan todos mal..."
; Hablar: con Osawa
l10390:	defw l10390_fin,10390		;ad80   10390
	defb 03ah,08fh,0e6h,0eah,0e5h,09dh	;ad84   'はなす
	defb 000h
l10390_fin:
;     Hablar
; Cada vez, algo distinto
l10400:	defw l10400_fin,10400		;ad8b   10400
	defb 095h,046h,028h,00fh,010h,029h,089h,00eh,0b4h,028h,02ch,00eh,0beh,028h,02ch,00eh,0c8h,028h	;ad8f   ONF(16)GOTO10420,10430,10440
	defb 000h
l10400_fin:
; No le mira a los ojos
l10410:	defw l10410_fin,10410		;ada2   10410
	defb 04dh,024h,0efh,022h,030h,075h,076h,0eah,020h,060h,086h,091h,0fch,09eh,0e5h,092h,0f6h,093h,0e6h,09ch,0e3h,092h,0f9h,0a1h	;ada6   M$="0uvは `をあわせないようにしている。":
	defb 022h,03ah	;adbe
	defb 08dh,00eh,0c8h,000h,03ah	;adc0   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;adc5   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;adca   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,012h,03ah	;adcf   F(16)=1:
	defb 089h,00eh,014h,028h	;add7   GOTO10260
	defb 000h
l10410_fin:
;     Osawa evita mirarme.
; "Que te he hecho? No me mires asi"
l10420:	defw l10420_fin,10420		;addc   10420
	defb 04dh,024h,0efh,022h,030h,083h,0e5h,0a4h,0e5h,0fdh,0e0h,0deh,0f6h,0a4h,095h,0fah,096h,0deh,020h,0e5h,0e6h,09ch,0e0h,0fdh	;ade0   M$="0♦な、なんた゛よ、おれか゛ なにしたんた゛よ。2にらむなよ。○":
	defb 0e0h,0deh,0f6h,0a1h,032h,0e6h,0f7h,0f1h,0e5h,0f6h,0a1h,084h,022h,03ah	;adf8
	defb 08dh,00eh,0c8h,000h,03ah	;ae06   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ae0b   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ae10   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,013h,03ah	;ae15   F(16)=2:
	defb 089h,00eh,014h,028h	;ae1d   GOTO10260
	defb 000h
l10420_fin:
;     "Q-que pasa? Que he hecho yo? No me mires asi."
; "Que no me mires!"
l10430:	defw l10430_fin,10430		;ae22   10430
	defb 04dh,024h,0efh,022h,030h,083h,0e6h,0f7h,0f1h,0e5h,0f6h,0a4h,032h,095h,092h,080h,084h,022h,03ah	;ae26   M$="0♦にらむなよ、2おい♠○":
	defb 08dh,00eh,0c8h,000h,03ah	;ae39   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ae3e   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ae43   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,014h,03ah	;ae48   F(16)=3:
	defb 089h,00eh,014h,028h	;ae50   GOTO10260
	defb 000h
l10430_fin:
;     "Eh, que no me mires asi!"
; "Oye, Osawa"
l10440:	defw l10440_fin,10440		;ae55   10440
	defb 04dh,024h,0efh,022h,030h,0a2h,0e5h,091h,0a4h,032h,075h,076h,0a3h,022h,03ah	;ae59   M$="0「なあ、2uv」":
	defb 08dh,00eh,0c8h,000h,03ah	;ae68   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ae6d   W=200:
	defb 08dh,00eh,0f4h,001h	;ae72   GOSUB500
	defb 000h
l10440_fin:
;     "Oye, Osawa."
; Hace como que no oye
l10445:	defw l10445_fin,10445		;ae77   10445
	defb 04dh,024h,0efh,022h,030h,075h,076h,0eah,020h,097h,09ah,094h,0e5h,092h,0ech,0f8h,086h,09ch,0e3h,092h,0f9h,0a1h,022h,03ah	;ae7b   M$="0uvは きこえないふりをしている。":
	defb 08dh,00eh,0c8h,000h,03ah	;ae93   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ae98   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ae9d   GOSUB500:
	defb 089h,00eh,014h,028h	;aea2   GOTO10260
	defb 000h
l10445_fin:
;     Osawa hace como que no me oye.
; Salir: otra vez la escuela por fuera
l10450:	defw l10450_fin,10450		;aea7   10450
	defb 08dh,00eh,0d0h,007h,03ah	;aeab   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;aeb0   GOSUB2110:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;aeb5   SETPAGE,3:
	defb 09fh,03ah	;aebd   CLS:
	defb 0cfh,022h,061h,032h,02dh,031h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;aebf   BLOAD"a2-1.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;aecd   _BIRON(3,0,2,0):
	defb 089h,00eh,010h,027h	;aedd   GOTO10000
	defb 000h
l10450_fin:
; Los dibujos de la escuela y el aula
l10500:	defw l10500_fin,10500		;aee2   10500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;aee6   '#a
	defb 000h
l10500_fin:

escuela_dibuja:
; El edificio
l10510:	defw l10510_fin,10510		;aeec   10510
	defb 0d6h,028h,00fh,050h,02ch,00fh,058h,029h,0f2h,028h,00fh,0efh,02ch,00fh,09fh,029h,02ch,012h,0d9h,028h,00fh,040h,02ch,00fh	;aef0   COPY(80,88)-(239,159),1TO(64,40),3:
	defb 028h,029h,02ch,014h,03ah	;af08
	defb 08eh	;af0d   RETURN
	defb 000h
l10510_fin:

aula_dibuja:
; El aula vacia y los companieros encima
l10520:	defw l10520_fin,10520		;af0f   10520
	defb 0d6h,028h,00fh,018h,02ch,011h,029h,0f2h,028h,00fh,0d7h,02ch,00fh,057h,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh,018h	;af13   COPY(24,0)-(215,87),2TO(32,24),3:
	defb 029h,02ch,014h,03ah	;af2b
	defb 0d6h,028h,011h,02ch,00fh,058h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,097h,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh,030h	;af2f   COPY(0,88)-(191,151),2TO(32,48),3,TPSET:
	defb 029h,02ch,014h,02ch,054h,0c2h,03ah	;af47
	defb 08eh	;af4e   RETURN
	defb 000h
l10520_fin:

aula_ojo:
; Un ojo, de reojo
l10530:	defw l10530_fin,10530		;af50   10530
	defb 0d6h,028h,00fh,030h,02ch,00fh,098h,029h,0f2h,028h,00fh,05fh,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,030h,02ch,00fh	;af54   COPY(48,152)-(95,191),2TO(48,16),3:
	defb 010h,029h,02ch,014h,03ah	;af6c
	defb 08eh	;af71   RETURN
	defb 000h
l10530_fin:

aula_oreja:
; Una boca al oido
l10540:	defw l10540_fin,10540		;af73   10540
	defb 0d6h,028h,011h,02ch,00fh,098h,029h,0f2h,028h,00fh,02fh,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,0c0h,02ch,00fh,030h	;af77   COPY(0,152)-(47,191),2TO(192,48),3:
	defb 029h,02ch,014h,03ah	;af8f
	defb 08eh	;af93   RETURN
	defb 000h
l10540_fin:

aula_boca:
; Y otra boca
l10550:	defw l10550_fin,10550		;af95   10550
	defb 0d6h,028h,00fh,060h,02ch,00fh,098h,029h,0f2h,028h,00fh,08fh,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh	;af99   COPY(96,152)-(143,191),2TO(96,88),3:
	defb 058h,029h,02ch,014h,03ah	;afb1
	defb 08eh	;afb6   RETURN
	defb 000h
l10550_fin:


; ===== EL PARQUE =====

parque:
; Sitio 4. F(15), por donde va; F(16), si el ninio le ha mirado; F(17), si le ha hablado; F(18), si hay otros dibujos cargados
l11000:	defw l11000_fin,11000		;afb8   11000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;afbc   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;afc4   F(16)=0:
	defb 046h,028h,00fh,011h,029h,0efh,011h,03ah	;afcc   F(17)=0:
	defb 046h,028h,00fh,012h,029h,0efh,011h,03ah	;afd4   F(18)=0:
	defb 046h,028h,011h,029h,0efh,015h,03ah	;afdc   F(0)=4:
	defb 03ah,08fh,0e6h,023h,06bh,06fh	;afe3   '#ko
	defb 000h
l11000_fin:
; El parque vacio
l11010:	defw l11010_fin,11010		;afea   11010
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;afee   SETPAGE3,3:
	defb 09fh,03ah	;aff7   CLS:
	defb 08dh,00eh,0f6h,02ch,03ah	;aff9   GOSUB11510:
	defb 08dh,00eh,0deh,008h,03ah	;affe   GOSUB2270:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;b003   _FO(-1,1)
	defb 000h
l11010_fin:
; Lo enciende
l11020:	defw l11020_fin,11020		;b00d   11020
	defb 08dh,00eh,034h,008h,03ah	;b011   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;b016   _FI(-1,10)
	defb 000h
l11020_fin:

parque_menu:
; Hablar solo se ofrece si hay ninio y le ha mirado
l11100:	defw l11100_fin,11100		;b021   11100
	defb 020h,08dh,00eh,002h,008h,03ah	;b025    GOSUB2050:
	defb 08bh,046h,028h,00fh,010h,029h,0efh,012h,0dah	;b02b   IFF(16)=1THEN
	defb 043h,04dh,0efh,014h	;b034   CM=3
	defb 03ah,0a1h,043h,04dh,0efh,013h	;b038   ELSECM=2
	defb 000h
l11100_fin:
; Lee los nombres
l11105:	defw l11105_fin,11105		;b03f   11105
	defb 020h,08ch,00eh,066h,02bh,03ah	;b043    RESTORE11110:
	defb 08dh,00eh,0dch,005h,03ah	;b049   GOSUB1500:
	defb 089h,00eh,070h,02bh	;b04e   GOTO11120
	defb 000h
l11105_fin:
; Mirar, moverse, hablar
l11110:	defw l11110_fin,11110		;b053   11110
	defb 084h,020h,0f0h,0f9h,02ch,092h,0e4h,0deh,093h,09dh,0f9h,02ch,0eah,0e5h,09dh	;b057   DATA みる,いと゛うする,はなす
	defb 000h
l11110_fin:
;     Moverse
;     Hablar
; Moverse, a la 11420
l11120:	defw l11120_fin,11120		;b067   11120
	defb 095h,053h,043h,089h,00eh,07ah,02bh,02ch,00eh,09ch,02ch,02ch,00eh,0c0h,02bh	;b06b   ONSCGOTO11130,11420,11200
	defb 000h
l11120_fin:
; Mirar
l11130:	defw l11130_fin,11130		;b07b   11130
	defb 03ah,08fh,0e6h,0f0h,0f9h	;b07f   'みる
	defb 000h
l11130_fin:
; Al ninio, cuando ya se le ha visto
l11140:	defw l11140_fin,11140		;b085   11140
	defb 020h,08dh,00eh,002h,008h,03ah	;b089    GOSUB2050:
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,012h,0dah	;b08f   IFF(15)=1THEN
	defb 043h,04dh,0efh,013h	;b098   CM=2
	defb 03ah,0a1h,043h,04dh,0efh,012h	;b09c   ELSECM=1
	defb 000h
l11140_fin:
; Lee los nombres
l11145:	defw l11145_fin,11145		;b0a3   11145
	defb 020h,08ch,00eh,08eh,02bh,03ah	;b0a7    RESTORE11150:
	defb 08dh,00eh,0dch,005h,03ah	;b0ad   GOSUB1500:
	defb 089h,00eh,098h,02bh	;b0b2   GOTO11160
	defb 000h
l11145_fin:
; Alrededor o al ninio
l11150:	defw l11150_fin,11150		;b0b7   11150
	defb 084h,020h,091h,0e0h,0f8h,02ch,09ah,0e4h,0deh,0f3h	;b0bb   DATA あたり,こと゛も
	defb 000h
l11150_fin:
;     Alrededor
;     El ninio
; A donde llevan
l11160:	defw l11160_fin,11160		;b0c6   11160
	defb 095h,053h,043h,089h,00eh,0a2h,02bh,02ch,00eh,0b6h,02bh	;b0ca   ONSCGOTO11170,11190
	defb 000h
l11160_fin:
; Nadie: si aun no se ha ido a clase o si el ninio ya se fue
l11170:	defw l11170_fin,11170		;b0d6   11170
	defb 08bh,046h,028h,014h,029h,0efh,011h,0f7h,046h,028h,017h,029h,0efh,012h,0dah	;b0da   IFF(3)=0ORF(6)=1THEN
	defb 04dh,024h,0efh,022h,030h,091h,0e0h,0f8h,0e6h,0eah,020h,0e0h,0deh,0fah,0f3h,092h,0e5h,092h,0a1h,022h,03ah	;b0e9   M$="0あたりには た゛れもいない。":
	defb 08dh,00eh,0c8h,000h,03ah	;b0fe   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b103   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b108   GOSUB500:
	defb 089h,00eh,05ch,02bh	;b10d   GOTO11100
	defb 000h
l11170_fin:
;     No hay nadie por aqui.
; Si ya se le ha visto, solo la frase
l11172:	defw l11172_fin,11172		;b112   11172
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,012h,0dah	;b116   IFF(15)=1THEN
	defb 00eh,0ach,02bh	;b11f   11180
	defb 000h
l11172_fin:
; Cambia de dibujos: el cajon de arena de cerca
l11175:	defw l11175_fin,11175		;b123   11175
	defb 08dh,00eh,0d0h,007h,03ah	;b127   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;b12c   GOSUB2110:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;b131   SETPAGE,3:
	defb 09fh,03ah	;b139   CLS:
	defb 0cfh,022h,061h,032h,02dh,038h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;b13b   BLOAD"a2-8.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;b149   _BIRON(3,0,2,0):
	defb 09fh,03ah	;b159   CLS:
	defb 08dh,00eh,0deh,008h,03ah	;b15b   GOSUB2270:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h,03ah	;b160   _FO(-1,1):
	defb 08dh,00eh,000h,02dh,03ah	;b16a   GOSUB11520:
	defb 08dh,00eh,005h,02dh,03ah	;b16f   GOSUB11525:
	defb 08dh,00eh,034h,008h,03ah	;b174   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;b179   _FI(-1,10):
	defb 046h,028h,00fh,012h,029h,0efh,012h	;b184   F(18)=1
	defb 000h
l11175_fin:
; Un ninio que juega. F(15) a 1
l11180:	defw l11180_fin,11180		;b18c   11180
	defb 04dh,024h,0efh,022h,030h,0e1h,092h,09bh,0e5h,04ah,04bh,096h,0deh,020h,04ch,04dh,0e3h,0deh,04eh,0fdh,0e3h,0deh,092h,0f9h	;b190   M$="0ちいさなJKか゛ LMて゛Nんて゛いる。":
	defb 0a1h,022h,03ah	;b1a8
	defb 08dh,00eh,0c8h,000h,03ah	;b1ab   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b1b0   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b1b5   GOSUB500:
	defb 08dh,00eh,00ah,02dh,03ah	;b1ba   GOSUB11530:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;b1bf   F(15)=1:
	defb 089h,00eh,05ch,02bh	;b1c7   GOTO11100
	defb 000h
l11180_fin:
;     Un ninio pequenio juega en el cajon de arena.
; El ninio le mira y se rie. F(16) a 1: ya se le puede hablar
l11190:	defw l11190_fin,11190		;b1cc   11190
	defb 04dh,024h,0efh,022h,030h,04ah,04bh,0f3h,020h,09ah,0e1h,0f7h,086h,04fh,0e0h,0a1h,020h,050h,051h,052h,0e6h,053h,08fh,0e3h	;b1d0   M$="0JKも こちらをOた。 PQRにSっている。":
	defb 092h,0f9h,0a1h,022h,03ah	;b1e8
	defb 08dh,00eh,0c8h,000h,03ah	;b1ed   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b1f2   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b1f7   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,012h,03ah	;b1fc   F(16)=1:
	defb 089h,00eh,05ch,02bh	;b204   GOTO11100
	defb 000h
l11190_fin:
;     El ninio tambien me mira. Se rie con inocencia.
; Hablar
l11200:	defw l11200_fin,11200		;b209   11200
	defb 03ah,08fh,0e6h,023h	;b20d   '#
	defb 000h
l11200_fin:
; La segunda vez, ofrecerse
l11210:	defw l11210_fin,11210		;b212   11210
	defb 095h,046h,028h,00fh,011h,029h,089h,00eh,0e8h,02bh	;b216   ONF(17)GOTO11240
	defb 000h
l11210_fin:
; "Que haces?"
l11220:	defw l11220_fin,11220		;b221   11220
	defb 04dh,024h,0efh,022h,030h,0a2h,0e5h,0e6h,09ch,0e3h,0fdh,0e9h,082h,0a3h,022h,03ah	;b225   M$="0「なにしてんの♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;b235   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;b23a   W=100:
	defb 08dh,00eh,0f4h,001h	;b23f   GOSUB500
	defb 000h
l11220_fin:
;     "Que haces?"
; "Una base secreta"; habla como un ninio muy pequenio
l11230:	defw l11230_fin,11230		;b244   11230
	defb 04dh,024h,0efh,022h,030h,083h,097h,0e1h,086h,020h,056h,08fh,0e3h,0f9h,0e9h,0e3h,0deh,09ch,08dh,084h,022h,03ah	;b248   M$="0♦きちを Vってるのて゛しゅ○":
	defb 08dh,00eh,0c8h,000h,03ah	;b25e   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;b263   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;b268   GOSUB500:
	defb 046h,028h,00fh,011h,029h,0efh,012h,03ah	;b26d   F(17)=1:
	defb 089h,00eh,05ch,02bh	;b275   GOTO11100
	defb 000h
l11230_fin:
;     "Eztoy haziendo una baze zecreta."
; "Te ayudo?"
l11240:	defw l11240_fin,11240		;b27a   11240
	defb 04dh,024h,0efh,022h,030h,0a2h,056h,0f9h,0e9h,020h,057h,058h,08fh,0e3h,020h,092h,092h,096h,0e5h,082h,0a3h,022h,03ah	;b27e   M$="0「Vるの WXって いいかな♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;b295   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;b29a   W=100:
	defb 08dh,00eh,0f4h,001h	;b29f   GOSUB500
	defb 000h
l11240_fin:
;     "Puedo ayudarte?"
; "Lo haras bien?"
l11250:	defw l11250_fin,11250		;b2a4   11250
	defb 04dh,024h,0efh,022h,030h,083h,0fdh,0fdh,0fdh,0a1h,097h,0e1h,0fdh,0e4h,020h,0e3h,0e2h,0e0h,0deh,08fh,0e3h,098h,0fah,0efh	;b2a8   M$="0♦んんん。きちんと てつた゛ってくれましゅか♣○":
	defb 09ch,08dh,096h,082h,084h,022h,03ah	;b2c0
	defb 08dh,00eh,0c8h,000h,03ah	;b2c7   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b2cc   W=200:
	defb 08dh,00eh,0f4h,001h	;b2d1   GOSUB500
	defb 000h
l11250_fin:
;     "Mmm. Me ayudaraz bien?"
; "Claro"
l11260:	defw l11260_fin,11260		;b2d6   11260
	defb 04dh,024h,0efh,022h,030h,0a2h,0f3h,0e1h,0fbh,0fdh,0a1h,0a3h,022h,03ah	;b2da   M$="0「もちろん。」":
	defb 08dh,00eh,0c8h,000h,03ah	;b2e8   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b2ed   W=200:
	defb 08dh,00eh,0f4h,001h	;b2f2   GOSUB500
	defb 000h
l11260_fin:
;     "Claro."
; "Entonces..." y desaparece
l11270:	defw l11270_fin,11270		;b2f7   11270
	defb 04dh,024h,0efh,022h,030h,083h,09fh,0fah,09ch,0deh,08ch,0a5h,0a5h,0a5h,084h,022h,03ah	;b2fb   M$="0♦それし゛ゃ・・・○":
	defb 08dh,00eh,0c8h,000h,03ah	;b30c   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;b311   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;b316   GOSUB500:
	defb 08dh,00eh,000h,02dh,03ah	;b31b   GOSUB11520:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h	;b320   _SOUT(&H22)
	defb 000h
l11270_fin:
;     "Entonzez..."

parque_menu_2:
; Huir solo se ofrece cuando el ninio ya ha hablado desde arriba
l11280:	defw l11280_fin,11280		;b32b   11280
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,016h,0dah	;b32f   IFF(15)=5THEN
	defb 043h,04dh,0efh,014h	;b338   CM=3
	defb 03ah,0a1h,043h,04dh,0efh,013h	;b33c   ELSECM=2
	defb 000h
l11280_fin:
; Lee los nombres
l11290:	defw l11290_fin,11290		;b343   11290
	defb 020h,08dh,00eh,002h,008h,03ah	;b347    GOSUB2050:
	defb 08ch,00eh,024h,02ch,03ah	;b34d   RESTORE11300:
	defb 08dh,00eh,0dch,005h,03ah	;b352   GOSUB1500:
	defb 089h,00eh,02eh,02ch	;b357   GOTO11310
	defb 000h
l11290_fin:
; Mirar, hablar, huir
l11300:	defw l11300_fin,11300		;b35c   11300
	defb 084h,020h,0f0h,0f9h,02ch,0eah,0e5h,09dh,02ch,0e6h,099h,0deh,0f9h	;b360   DATA みる,はなす,にけ゛る
	defb 000h
l11300_fin:
;     Hablar
;     Huir
; A donde llevan
l11310:	defw l11310_fin,11310		;b36e   11310
	defb 095h,053h,043h,089h,00eh,033h,02ch,02ch,00eh,07eh,02ch,02ch,00eh,092h,02ch	;b372   ONSCGOTO11315,11390,11410
	defb 000h
l11310_fin:
; Con el ninio encima, mirar es escucharle
l11315:	defw l11315_fin,11315		;b382   11315
	defb 020h,08bh,046h,028h,00fh,00fh,029h,0eeh,014h,0dah	;b386    IFF(15)>3THEN
	defb 00eh,07eh,02ch	;b390   11390
	defb 000h
l11315_fin:
; Cuatro sitios donde mirar
l11320:	defw l11320_fin,11320		;b394   11320
	defb 020h,08dh,00eh,002h,008h,03ah	;b398    GOSUB2050:
	defb 043h,04dh,0efh,015h,03ah	;b39e   CM=4:
	defb 08ch,00eh,042h,02ch,03ah	;b3a3   RESTORE11330:
	defb 08dh,00eh,0dch,005h,03ah	;b3a8   GOSUB1500:
	defb 089h,00eh,04ch,02ch	;b3ad   GOTO11340
	defb 000h
l11320_fin:
; La arena, la izquierda, la derecha, arriba
l11330:	defw l11330_fin,11330		;b3b2   11330
	defb 084h,020h,09dh,0e5h,0eah,0deh,02ch,0ebh,0e0h,0deh,0f8h,02ch,0f0h,097h,0deh,02ch,093h,094h	;b3b6   DATA すなは゛,ひた゛り,みき゛,うえ
	defb 000h
l11330_fin:
;     La arena
;     La izquierda
; A donde llevan
l11340:	defw l11340_fin,11340		;b3c9   11340
	defb 095h,053h,043h,089h,00eh,056h,02ch,02ch,00eh,060h,02ch,02ch,00eh,06ah,02ch,02ch,00eh,074h,02ch	;b3cd   ONSCGOTO11350,11360,11370,11380
	defb 000h
l11340_fin:
; Ha desaparecido
l11350:	defw l11350_fin,11350		;b3e1   11350
	defb 020h,04dh,024h,0efh,022h,030h,04ah,04bh,096h,0deh,020h,059h,094h,0e0h,0a1h,022h,03ah	;b3e5    M$="0JKか゛ Yえた。":
	defb 08dh,00eh,0c8h,000h,03ah	;b3f6   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b3fb   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b400   GOSUB500:
	defb 089h,00eh,010h,02ch	;b405   GOTO11280
	defb 000h
l11350_fin:
;     El ninio ha desaparecido.
; A la izquierda, no
l11360:	defw l11360_fin,11360		;b40a   11360
	defb 020h,08dh,00eh,014h,02dh,03ah	;b40e    GOSUB11540:
	defb 04dh,024h,0efh,022h,030h,092h,0e5h,092h,0a1h,022h,03ah	;b414   M$="0いない。":
	defb 08dh,00eh,0c8h,000h,03ah	;b41f   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b424   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b429   GOSUB500:
	defb 089h,00eh,010h,02ch	;b42e   GOTO11280
	defb 000h
l11360_fin:
;     No esta.
; A la derecha, tampoco
l11370:	defw l11370_fin,11370		;b433   11370
	defb 020h,08dh,00eh,01eh,02dh,03ah	;b437    GOSUB11550:
	defb 04dh,024h,0efh,022h,030h,092h,0e5h,092h,0a1h,022h,03ah	;b43d   M$="0いない。":
	defb 08dh,00eh,0c8h,000h,03ah	;b448   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b44d   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b452   GOSUB500:
	defb 089h,00eh,010h,02ch	;b457   GOTO11280
	defb 000h
l11370_fin:
;     No esta.
; Arriba: se le echa encima desde el cielo. F(15) a 4
l11380:	defw l11380_fin,11380		;b45c   11380
	defb 020h,08dh,00eh,028h,02dh,03ah	;b460    GOSUB11560:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,029h,03ah	;b466   _SOUT(&HB):
	defb 04dh,024h,0efh,022h,030h,093h,0fch,091h,091h,091h,087h,022h,03ah	;b471   M$="0うわあああぁ":
	defb 08dh,00eh,0c8h,000h,03ah	;b47e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b483   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b488   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,015h,03ah	;b48d   F(15)=4:
	defb 089h,00eh,010h,02ch	;b495   GOTO11280
	defb 000h
l11380_fin:
;     Uaaaah
; "Quieres morir?" F(15) a 5: ya se puede huir
l11390:	defw l11390_fin,11390		;b49a   11390
	defb 08bh,046h,028h,00fh,00fh,029h,0eeh,014h,0dah	;b49e   IFF(15)>3THEN
	defb 08dh,00eh,028h,02dh,03ah	;b4a7   GOSUB11560:
	defb 04dh,024h,0efh,022h,030h,083h,05ah,0e6h,0e0h,092h,0e3h,0deh,09ch,08dh,096h,082h,084h,022h,03ah	;b4ac   M$="0♦Zにたいて゛しゅか♣○":
	defb 08dh,00eh,0c8h,000h,03ah	;b4bf   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b4c4   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b4c9   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,016h,03ah	;b4ce   F(15)=5:
	defb 089h,00eh,010h,02ch	;b4d6   GOTO11280
	defb 000h
l11390_fin:
;     "Quierez morir?"
; Si aun no se le ha visto: "Donde se ha metido?"
l11400:	defw l11400_fin,11400		;b4db   11400
	defb 04dh,024h,0efh,022h,030h,059h,094h,0e0h,082h,032h,020h,0e4h,0deh,09ah,0e6h,0a5h,0a5h,0a5h,022h,03ah	;b4df   M$="0Yえた♣2 と゛こに・・・":
	defb 08dh,00eh,0c8h,000h,03ah	;b4f3   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b4f8   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b4fd   GOSUB500:
	defb 089h,00eh,010h,02ch	;b502   GOTO11280
	defb 000h
l11400_fin:
;     Ha desaparecido? Donde...?
; Huye. F(6) a 1
l11410:	defw l11410_fin,11410		;b507   11410
	defb 04dh,024h,0efh,022h,0eeh,0deh,098h,0eah,0a4h,05ah,0e6h,0f3h,0e9h,098h,0deh,0f9h,092h,0e3h,0deh,020h,05bh,099h,0deh,0e0h	;b50b   M$="ほ゛くは、Zにものく゛るいて゛ [け゛た。":
	defb 0a1h,022h,03ah	;b523
	defb 08dh,00eh,0c8h,000h,03ah	;b526   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b52b   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b530   GOSUB500:
	defb 046h,028h,017h,029h,0efh,012h,03ah	;b535   F(6)=1:
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,028h,029h	;b53c   _MGSND(4,&H80,40)
	defb 000h
l11410_fin:
;     Hui como alma que lleva el diablo.
; Si habia otros dibujos, vuelve a cargar los de antes; y a elegir sitio
l11420:	defw l11420_fin,11420		;b54d   11420
	defb 08bh,046h,028h,00fh,012h,029h,0efh,012h,0dah	;b551   IFF(18)=1THEN
	defb 08dh,00eh,0d0h,007h,03ah	;b55a   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;b55f   GOSUB2110:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;b564   SETPAGE,3:
	defb 09fh,03ah	;b56c   CLS:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;b56e   _CLRSD:
	defb 0cfh,022h,061h,032h,02dh,031h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;b575   BLOAD"a2-1.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;b583   _BIRON(3,0,2,0):
	defb 09fh,03ah	;b593   CLS:
	defb 089h,00eh,058h,01bh	;b595   GOTO7000
	defb 03ah,0a1h,089h,00eh,058h,01bh	;b599   ELSEGOTO7000
	defb 000h
l11420_fin:
; Los dibujos del parque
l11500:	defw l11500_fin,11500		;b5a0   11500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;b5a4   '#a
	defb 000h
l11500_fin:

parque_dibuja:
; El parque entero
l11510:	defw l11510_fin,11510		;b5aa   11510
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,057h,02ch,00fh,057h,029h,02ch,012h,0d9h,028h,00fh,050h,02ch,00fh,020h,029h	;b5ae   COPY(0,0)-(87,87),1TO(80,32),3:
	defb 02ch,014h,03ah	;b5c6
	defb 08eh	;b5c9   RETURN
	defb 000h
l11510_fin:

parque_arena:
; El cajon de arena de cerca
l11520:	defw l11520_fin,11520		;b5cb   11520
	defb 0d6h,028h,00fh,060h,02ch,00fh,050h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,09fh,029h,02ch,013h,0d9h,028h,00fh,048h,02ch,00fh	;b5cf   COPY(96,80)-(207,159),2TO(72,32),3:
	defb 020h,029h,02ch,014h,03ah	;b5e7
	defb 08eh	;b5ec   RETURN
	defb 000h
l11520_fin:

parque_nino:
; El ninio, agachado
l11525:	defw l11525_fin,11525		;b5ee   11525
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,050h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,077h,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh	;b5f2   COPY(208,80)-(231,119),2TO(96,72),3:
	defb 048h,029h,02ch,014h,03ah	;b60a
	defb 08eh	;b60f   RETURN
	defb 000h
l11525_fin:

parque_juega:
; Juega: dos dibujos, once veces
l11530:	defw l11530_fin,11530		;b611   11530
	defb 082h,049h,0efh,011h,0d9h,00fh,00ah,03ah	;b615   FORI=0TO10:
	defb 082h,04ah,0efh,011h,0d9h,012h,03ah	;b61d   FORJ=0TO1:
	defb 0d6h,028h,00fh,0d0h,0f1h,04ah,0f3h,00fh,018h,02ch,00fh,050h,029h,0f2h,028h,00fh,0e7h,0f1h,04ah,0f3h,00fh,018h,02ch,00fh	;b624   COPY(208+J*24,80)-(231+J*24,119),2TO(96,72),3:
	defb 077h,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh,048h,029h,02ch,014h,03ah	;b63c
	defb 057h,0efh,00fh,064h,03ah	;b64b   W=100:
	defb 08dh,00eh,012h,002h,03ah	;b650   GOSUB530:
	defb 083h,03ah	;b655   NEXT:
	defb 083h,03ah	;b657   NEXT:
	defb 08eh	;b659   RETURN
	defb 000h
l11530_fin:

parque_izquierda:
; A la izquierda
l11540:	defw l11540_fin,11540		;b65b   11540
	defb 0d6h,028h,00fh,070h,02ch,011h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,010h,02ch,00fh,030h	;b65f   COPY(112,0)-(223,79),2TO(16,48),3:
	defb 029h,02ch,014h,03ah	;b677
	defb 08eh	;b67b   RETURN
	defb 000h
l11540_fin:

parque_derecha:
; A la derecha
l11550:	defw l11550_fin,11550		;b67d   11550
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,080h,02ch,00fh,030h,029h	;b681   COPY(0,0)-(111,79),2TO(128,48),3:
	defb 02ch,014h,03ah	;b699
	defb 08eh	;b69c   RETURN
	defb 000h
l11550_fin:

parque_arriba:
; El ninio, cayendo del cielo
l11560:	defw l11560_fin,11560		;b69e   11560
	defb 0d6h,028h,011h,02ch,00fh,050h,029h,0f2h,028h,00fh,05fh,02ch,00fh,0a7h,029h,02ch,013h,0d9h,028h,00fh,050h,02ch,00fh,010h	;b6a2   COPY(0,80)-(95,167),2TO(80,16),3:
	defb 029h,02ch,014h,03ah	;b6ba
	defb 08eh	;b6be   RETURN
	defb 000h
l11560_fin:


; ===== LAS TIENDAS =====

tiendas:
; Sitio 5. F(15) y F(16), si se ha visto el mechero; F(17), si ha pedido el petardo
l12000:	defw l12000_fin,12000		;b6c0   12000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;b6c4   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;b6cc   F(16)=0:
	defb 046h,028h,00fh,011h,029h,0efh,011h,03ah	;b6d4   F(17)=0:
	defb 046h,028h,011h,029h,0efh,016h,03ah	;b6dc   F(0)=5:
	defb 03ah,08fh,0e6h,023h,073h,06fh	;b6e3   '#so
	defb 000h
l12000_fin:
; La galeria comercial
l12010:	defw l12010_fin,12010		;b6ea   12010
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;b6ee   SETPAGE3,3:
	defb 09fh,03ah	;b6f7   CLS:
	defb 08dh,00eh,0deh,030h,03ah	;b6f9   GOSUB12510:
	defb 08dh,00eh,0deh,008h,03ah	;b6fe   GOSUB2270:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;b703   _FO(-1,1)
	defb 000h
l12010_fin:
; La enciende
l12020:	defw l12020_fin,12020		;b70d   12020
	defb 08dh,00eh,034h,008h,03ah	;b711   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;b716   _FI(-1,10)
	defb 000h
l12020_fin:

tiendas_menu:
; Tres ordenes
l12100:	defw l12100_fin,12100		;b721   12100
	defb 020h,08dh,00eh,002h,008h,03ah	;b725    GOSUB2050:
	defb 043h,04dh,0efh,014h	;b72b   CM=3
	defb 000h
l12100_fin:
; Lee los nombres
l12105:	defw l12105_fin,12105		;b730   12105
	defb 020h,08ch,00eh,04eh,02fh,03ah	;b734    RESTORE12110:
	defb 08dh,00eh,0dch,005h,03ah	;b73a   GOSUB1500:
	defb 089h,00eh,058h,02fh	;b73f   GOTO12120
	defb 000h
l12105_fin:
; Mirar, coger, moverse
l12110:	defw l12110_fin,12110		;b744   12110
	defb 084h,020h,0f0h,0f9h,02ch,0e4h,0f9h,02ch,092h,0e4h,0deh,093h,09dh,0f9h	;b748   DATA みる,とる,いと゛うする
	defb 000h
l12110_fin:
;     Moverse
; A donde llevan
l12120:	defw l12120_fin,12120		;b757   12120
	defb 095h,053h,043h,089h,00eh,062h,02fh,02ch,00eh,094h,02fh,02ch,00eh,0b2h,02fh	;b75b   ONSCGOTO12130,12180,12210
	defb 000h
l12120_fin:
; Mirar
l12130:	defw l12130_fin,12130		;b76b   12130
	defb 03ah,08fh,0e6h,0f0h,0f9h	;b76f   'みる
	defb 000h
l12130_fin:
; La segunda vez se mira al suelo
l12140:	defw l12140_fin,12140		;b775   12140
	defb 095h,046h,028h,00fh,00fh,029h,089h,00eh,080h,02fh	;b779   ONF(15)GOTO12160
	defb 000h
l12140_fin:
; Tiendas antiguas donde hay de todo
l12150:	defw l12150_fin,12150		;b784   12150
	defb 04dh,024h,0efh,022h,030h,09ah,0e9h,091h,0e0h,0f8h,0e9h,04ah,04bh,04ch,0eah,0a4h,0ech,0f9h,098h,096h,0f7h,0e9h,04bh,0f3h	;b788   M$="0このあたりのJKLは、ふるくからのKも のこっていて、いろいろかわったものを Mっている。":
	defb 020h,0e9h,09ah,08fh,0e3h,092h,0e3h,0a4h,092h,0fbh,092h,0fbh,096h,0fch,08fh,0e0h,0f3h,0e9h,086h,020h,04dh,08fh,0e3h,092h	;b7a0
	defb 0f9h,0a1h,022h,03ah	;b7b8
	defb 08dh,00eh,0c8h,000h,03ah	;b7bc   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b7c1   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b7c6   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;b7cb   F(15)=1:
	defb 089h,00eh,044h,02fh	;b7d3   GOTO12100
	defb 000h
l12150_fin:
;     En esta galeria quedan tiendas antiguas, y se vende de todo.
; Con el mechero cogido, mirar al suelo solo deprime
l12160:	defw l12160_fin,12160		;b7d8   12160
	defb 08bh,046h,028h,018h,029h,0efh,012h,0dah	;b7dc   IFF(7)=1THEN
	defb 04dh,024h,0efh,022h,030h,09ch,0e0h,086h,020h,051h,0e3h,092h,0f9h,0e4h,020h,097h,0f3h,0e1h,096h,0deh,059h,0e1h,09ah,0fdh	;b7e4   M$="0したを Qていると きもちか゛Yちこんて゛くる。":
	defb 0e3h,0deh,098h,0f9h,0a1h,022h,03ah	;b7fc
	defb 08dh,00eh,0c8h,000h,03ah	;b803   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b808   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b80d   GOSUB500:
	defb 089h,00eh,044h,02fh	;b812   GOTO12100
	defb 000h
l12160_fin:
;     Mirar al suelo me va deprimiendo.
; Hay un mechero en el suelo. F(16) a 1
l12170:	defw l12170_fin,12170		;b817   12170
	defb 04dh,024h,0efh,022h,030h,0d7h,0b2h,0c0h,0b0h,096h,0deh,020h,059h,0e1h,0e3h,092h,0f9h,0a1h,022h,03ah	;b81b   M$="0ライターか゛ Yちている。":
	defb 08dh,00eh,0c8h,000h,03ah	;b82f   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b834   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b839   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,012h,03ah	;b83e   F(16)=1:
	defb 089h,00eh,044h,02fh	;b846   GOTO12100
	defb 000h
l12170_fin:
;     Hay un mechero en el suelo.
; Coger
l12180:	defw l12180_fin,12180		;b84b   12180
	defb 03ah,08fh,0e6h,0c4h,0d9h	;b84f   'トル
	defb 000h
l12180_fin:
; Si no lo ha visto o ya lo tiene, nada que coger
l12190:	defw l12190_fin,12190		;b855   12190
	defb 08bh,046h,028h,00fh,010h,029h,0efh,011h,0f7h,046h,028h,018h,029h,0efh,012h,0dah	;b859   IFF(16)=0ORF(7)=1THEN
	defb 04dh,024h,0efh,022h,0e5h,0e6h,086h,020h,0e4h,0fbh,093h,096h,082h,022h,03ah	;b869   M$="なにを とろうか♣":
	defb 08dh,00eh,0c8h,000h,03ah	;b878   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b87d   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b882   GOSUB500:
	defb 089h,00eh,044h,02fh	;b887   GOTO12100
	defb 000h
l12190_fin:
;     El que?
; El mechero. F(7) a 1
l12200:	defw l12200_fin,12200		;b88c   12200
	defb 04dh,024h,0efh,022h,0d7h,0b2h,0c0h,0b0h,086h,020h,0ebh,0fbh,08fh,0e0h,0a1h,022h,03ah	;b890   M$="ライターを ひろった。":
	defb 08dh,00eh,0c8h,000h,03ah	;b8a1   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b8a6   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b8ab   GOSUB500:
	defb 046h,028h,018h,029h,0efh,012h,03ah	;b8b0   F(7)=1:
	defb 089h,00eh,044h,02fh	;b8b7   GOTO12100
	defb 000h
l12200_fin:
;     Recogi el mechero.
; Moverse
l12210:	defw l12210_fin,12210		;b8bc   12210
	defb 03ah,08fh,0e6h,0b2h,0c4h,0deh,0b3h	;b8c0   'イト゛ウ
	defb 000h
l12210_fin:
;     Moverse
; Con el mechero, el petardo y la escopeta, sale el perro. Solo una vez
l12215:	defw l12215_fin,12215		;b8c8   12215
	defb 08bh,046h,028h,015h,029h,0efh,011h,0f6h,046h,028h,018h,029h,0efh,012h,0f6h,046h,028h,019h,029h,0efh,012h,0f6h,046h,028h	;b8cc   IFF(4)=0ANDF(7)=1ANDF(8)=1ANDF(9)=1THEN
	defb 01ah,029h,0efh,012h,0dah	;b8e4
	defb 089h,00eh,0c8h,032h	;b8e9   GOTO13000
	defb 000h
l12215_fin:
; Lee los nombres
l12230:	defw l12230_fin,12230		;b8ee   12230
	defb 020h,08ch,00eh,0d0h,02fh,03ah	;b8f2    RESTORE12240:
	defb 08dh,00eh,0dch,005h,03ah	;b8f8   GOSUB1500:
	defb 089h,00eh,0dah,02fh	;b8fd   GOTO12250
	defb 000h
l12230_fin:
; La tienda de armas de juguete, la de fuegos artificiales, otro lugar
l12240:	defw l12240_fin,12240		;b902   12240
	defb 084h,020h,0b6h,0deh,0ddh,0a5h,0bch,0aeh,0afh,0cch,0dfh,02ch,0eah,0e5h,0ebh,0deh,0f4h,02ch,0eeh,096h,0e9h,0eah,0deh,09ch	;b906   DATA カ゛ン・ショッフ゜,はなひ゛や,ほかのは゛しょ
	defb 08eh	;b91e
	defb 000h
l12240_fin:
;     Armas de juguete
;     Fuegos artificiales
;     Otro lugar
; A donde llevan
l12250:	defw l12250_fin,12250		;b920   12250
	defb 095h,053h,043h,089h,00eh,0e4h,02fh,02ch,00eh,038h,031h,02ch,00eh,058h,01bh	;b924   ONSCGOTO12260,12600,7000
	defb 000h
l12250_fin:
; La de armas
l12260:	defw l12260_fin,12260		;b934   12260
	defb 03ah,08fh,0e6h,0b6h,0deh,0ddh	;b938   'カ゛ン
	defb 000h
l12260_fin:
; El dependiente acaricia una pistola de imitacion
l12270:	defw l12270_fin,12270		;b93f   12270
	defb 04dh,024h,0efh,022h,030h,04bh,0e9h,050h,096h,0deh,020h,0c6h,0d4h,0c6h,0d4h,09ch,0e5h,096h,0deh,0f7h,020h,0d3h,0c3h,0deh	;b943   M$="0KのPか゛ ニヤニヤしなか゛ら モテ゛ルカ゛ンをさわっている。":
	defb 0d9h,0b6h,0deh,0ddh,086h,09bh,0fch,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;b95b
	defb 08dh,00eh,0c8h,000h,03ah	;b969   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b96e   W=200:
	defb 08dh,00eh,0f4h,001h	;b973   GOSUB500
	defb 000h
l12270_fin:
;     El de la tienda acaricia una pistola de imitacion, con una sonrisita.

tiendas_armas:
; Vale CM=3 de antes
l12280:	defw l12280_fin,12280		;b978   12280
	defb 020h,08dh,00eh,002h,008h,03ah	;b97c    GOSUB2050:
	defb 08ch,00eh,002h,030h,03ah	;b982   RESTORE12290:
	defb 08dh,00eh,0dch,005h,03ah	;b987   GOSUB1500:
	defb 089h,00eh,00ch,030h	;b98c   GOTO12300
	defb 000h
l12280_fin:
; Hablar, comprar, salir
l12290:	defw l12290_fin,12290		;b991   12290
	defb 084h,020h,0eah,0e5h,09dh,02ch,096h,093h,02ch,0e3h,0deh,0f9h	;b995   DATA はなす,かう,て゛る
	defb 000h
l12290_fin:
;     Hablar
; A donde llevan
l12300:	defw l12300_fin,12300		;b9a2   12300
	defb 095h,053h,043h,089h,00eh,016h,030h,02ch,00eh,020h,030h,02ch,00eh,09ch,031h	;b9a6   ONSCGOTO12310,12320,12700
	defb 000h
l12300_fin:
; "Bienvenido", con acento de Osaka
l12310:	defw l12310_fin,12310		;b9b6   12310
	defb 04dh,024h,0efh,022h,030h,083h,092h,0f7h,08fh,09ch,08ch,092h,0efh,0eeh,0b0h,084h,022h,03ah	;b9ba   M$="0♦いらっしゃいまほー○":
	defb 08dh,00eh,0c8h,000h,03ah	;b9cc   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;b9d1   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;b9d6   GOSUB500:
	defb 089h,00eh,0f8h,02fh	;b9db   GOTO12280
	defb 000h
l12310_fin:
;     "Bienvenidooo!"
; Con la escopeta ya comprada, le ofrece mas
l12320:	defw l12320_fin,12320		;b9e0   12320
	defb 08bh,046h,028h,01ah,029h,0efh,012h,0dah	;b9e4   IFF(9)=1THEN
	defb 04dh,024h,0efh,022h,030h,083h,09bh,0e3h,0a4h,0e5h,0e6h,086h,020h,05eh,093h,0fdh,0e3h,0deh,08fh,096h,082h,031h,032h,0e4h	;b9ec   M$="0♦さて、なにを ^うんて゛っか♣12と゛れて゛も よろしいて゛っせー。○":
	defb 0deh,0fah,0e3h,0deh,0f3h,020h,0f6h,0fbh,09ch,092h,0e3h,0deh,08fh,09eh,0b0h,0a1h,084h,022h,03ah	;ba04
	defb 08dh,00eh,0c8h,000h,03ah	;ba17   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;ba1c   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;ba21   GOSUB500:
	defb 089h,00eh,0f8h,02fh	;ba26   GOTO12280
	defb 000h
l12320_fin:
;     "A ver, que te llevas? / Lo que quieras, chaval."
; Compra una escopeta de aire. F(9) a 1. No hay dinero en el juego
l12330:	defw l12330_fin,12330		;ba2b   12330
	defb 04dh,024h,0efh,022h,030h,05bh,05ch,05dh,086h,020h,05eh,08fh,0e0h,0a1h,022h,03ah	;ba2f   M$="0[\]を ^った。":
	defb 08dh,00eh,0c8h,000h,03ah	;ba3f   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;ba44   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;ba49   GOSUB500:
	defb 046h,028h,01ah,029h,0efh,012h,03ah	;ba4e   F(9)=1:
	defb 089h,00eh,0f8h,02fh	;ba55   GOTO12280
	defb 000h
l12330_fin:
;     Compre una escopeta de aire comprimido.
; Su dibujo
l12500:	defw l12500_fin,12500		;ba5a   12500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;ba5e   '#a
	defb 000h
l12500_fin:

tiendas_dibuja:
; La galeria
l12510:	defw l12510_fin,12510		;ba64   12510
	defb 0d6h,028h,00fh,058h,02ch,011h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,04fh,029h,02ch,012h,0d9h,028h,00fh,058h,02ch,00fh,020h	;ba68   COPY(88,0)-(167,79),1TO(88,32),3:
	defb 029h,02ch,014h,03ah	;ba80
	defb 08eh	;ba84   RETURN
	defb 000h
l12510_fin:
; La de fuegos artificiales
l12600:	defw l12600_fin,12600		;ba86   12600
	defb 03ah,08fh,0e6h,0eah,0e5h,0ebh,0deh	;ba8a   'はなひ゛
	defb 000h
l12600_fin:
;     Fuegos artificiales
; Un senior que los fabrica
l12610:	defw l12610_fin,12610		;ba92   12610
	defb 04dh,024h,0efh,022h,030h,054h,097h,0e5h,0b6h,0deh,0d7h,0bdh,055h,0e9h,056h,086h,020h,0e9h,09fh,0deh,098h,0e4h,020h,095h	;ba96   M$="0Tきなカ゛ラスUのVを のそ゛くと おし゛さんか゛ うちあけ゛WXを つくっている":
	defb 09ch,0deh,09bh,0fdh,096h,0deh,020h,093h,0e1h,091h,099h,0deh,057h,058h,086h,020h,0e2h,098h,08fh,0e3h,092h,0f9h,022h,03ah	;baae
	defb 08dh,00eh,0c8h,000h,03ah	;bac6   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;bacb   W=200:
	defb 08dh,00eh,0f4h,001h	;bad0   GOSUB500
	defb 000h
l12610_fin:
;     Miro por la gran puerta de cristal: un senior esta fabricando fuegos artificiales.

tiendas_fuegos:
; Lee los nombres
l12620:	defw l12620_fin,12620		;bad5   12620
	defb 020h,08dh,00eh,002h,008h,03ah	;bad9    GOSUB2050:
	defb 08ch,00eh,056h,031h,03ah	;badf   RESTORE12630:
	defb 08dh,00eh,0dch,005h,03ah	;bae4   GOSUB1500:
	defb 089h,00eh,060h,031h	;bae9   GOTO12640
	defb 000h
l12620_fin:
; Hablar, comprar, salir
l12630:	defw l12630_fin,12630		;baee   12630
	defb 084h,020h,0eah,0e5h,09dh,02ch,096h,093h,02ch,0e3h,0deh,0f9h	;baf2   DATA はなす,かう,て゛る
	defb 000h
l12630_fin:
;     Hablar
; A donde llevan
l12640:	defw l12640_fin,12640		;baff   12640
	defb 095h,053h,043h,089h,00eh,06ah,031h,02ch,00eh,074h,031h,02ch,00eh,09ch,031h	;bb03   ONSCGOTO12650,12660,12700
	defb 000h
l12640_fin:
; "Queria algo?", en dialecto de Hiroshima, de donde era Compile
l12650:	defw l12650_fin,12650		;bb13   12650
	defb 04dh,024h,0efh,022h,083h,0e5h,0fdh,096h,020h,0f6h,093h,096h,0e9h,082h,084h,022h,03ah	;bb17   M$="♦なんか ようかの♣○":
	defb 08dh,00eh,0c8h,000h,03ah	;bb28   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;bb2d   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;bb32   GOSUB500:
	defb 089h,00eh,04ch,031h	;bb37   GOTO12620
	defb 000h
l12650_fin:
;     "Queria algo, usted?"
; Con el petardo o sin el
l12660:	defw l12660_fin,12660		;bb3c   12660
	defb 08bh,046h,028h,019h,029h,0efh,012h,0dah	;bb40   IFF(8)=1THEN
	defb 00eh,092h,031h	;bb48   12690
	defb 03ah,0a1h,095h,046h,028h,00fh,011h,029h,089h,00eh,088h,031h	;bb4b   ELSEONF(17)GOTO12680
	defb 000h
l12660_fin:
; La primera vez: no esta en venta. F(17) a 1
l12670:	defw l12670_fin,12670		;bb58   12670
	defb 04dh,024h,0efh,022h,083h,092h,0fdh,0f4h,020h,09ah,0fah,0eah,020h,04dh,0f8h,0d3h,0ddh,09ch,0deh,08ch,0e5h,092h,099h,0b0h	;bb5c   M$="♦いんや これは Mりモンし゛ゃないけー わりぃけと゛ Mれんのし゛ゃー○":
	defb 020h,0fch,0f8h,088h,099h,0e4h,0deh,020h,04dh,0fah,0fdh,0e9h,09ch,0deh,08ch,0b0h,084h,022h,03ah	;bb74
	defb 08dh,00eh,0c8h,000h,03ah	;bb87   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;bb8c   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;bb91   GOSUB500:
	defb 046h,028h,00fh,011h,029h,0efh,012h,03ah	;bb96   F(17)=1:
	defb 089h,00eh,04ch,031h	;bb9e   GOTO12620
	defb 000h
l12670_fin:
;     "Quia, esto no se vende. Lo siento, majo, pero no te lo puedo vender."
; Insistiendo, le regala uno pequenio. F(8) a 1
l12680:	defw l12680_fin,12680		;bba3   12680
	defb 04dh,024h,0efh,022h,083h,09fh,09ah,0efh,0e3h,0deh,092h,093h,0fdh,09ch,0deh,08ch,08fh,0e0h,0f7h,020h,0ebh,0e4h,0e2h,020h	;bba7   M$="♦そこまて゛いうんし゛ゃったら ひとつ _さいのを もってかえりんさい。12し゛ゃけと゛ ケカ゛しても しらんて゛ー。○":
	defb 05fh,09bh,092h,0e9h,086h,020h,0f3h,08fh,0e3h,096h,094h,0f8h,0fdh,09bh,092h,0a1h,031h,032h,09ch,0deh,08ch,099h,0e4h,0deh	;bbbf
	defb 020h,0b9h,0b6h,0deh,09ch,0e3h,0f3h,020h,09ch,0f7h,0fdh,0e3h,0deh,0b0h,0a1h,084h,022h,03ah	;bbd7
	defb 08dh,00eh,0c8h,000h,03ah	;bbe9   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;bbee   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;bbf3   GOSUB500:
	defb 046h,028h,019h,029h,0efh,012h,03ah	;bbf8   F(8)=1:
	defb 089h,00eh,04ch,031h	;bbff   GOTO12620
	defb 000h
l12680_fin:
;     "Bueno, si te pones asi, llevate uno pequenio. / Pero si te haces danio, alla tu."
; "Algo mas?"
l12690:	defw l12690_fin,12690		;bc04   12690
	defb 04dh,024h,0efh,022h,083h,0e5h,0fdh,09ch,0deh,08ch,0a4h,032h,0efh,0e0h,0deh,020h,0f6h,093h,096h,082h,084h,022h,03ah	;bc08   M$="♦なんし゛ゃ、2また゛ ようか♣○":
	defb 08dh,00eh,0c8h,000h,03ah	;bc1f   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;bc24   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;bc29   GOSUB500:
	defb 089h,00eh,04ch,031h	;bc2e   GOTO12620
	defb 000h
l12690_fin:
;     "Que, aun quieres algo mas?"
; Sale de la tienda
l12700:	defw l12700_fin,12700		;bc33   12700
	defb 04dh,024h,0efh,022h,04bh,086h,020h,060h,0e0h,0a1h,022h,03ah	;bc37   M$="Kを `た。":
	defb 08dh,00eh,0c8h,000h,03ah	;bc43   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;bc48   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;bc4d   GOSUB500:
	defb 089h,00eh,044h,02fh	;bc52   GOTO12100
	defb 000h
l12700_fin:
;     Sali de la tienda.


; ===== EL PERRO =====

perro:
; F(15), si le ha abierto la boca con el petardo encendido; F(16): 1, el mechero encendido; 2, el petardo
l13000:	defw l13000_fin,13000		;bc57   13000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;bc5b   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;bc63   F(16)=0:
	defb 046h,028h,00fh,011h,029h,0efh,011h,03ah	;bc6b   F(17)=0:
	defb 046h,028h,011h,029h,0efh,017h,03ah	;bc73   F(0)=6:
	defb 03ah,08fh,0e6h,023h,064h,06fh,067h	;bc7a   '#dog
	defb 000h
l13000_fin:
; El perro y ella
l13002:	defw l13002_fin,13002		;bc82   13002
	defb 08dh,00eh,0d0h,007h,03ah	;bc86   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;bc8b   GOSUB2110:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;bc90   SETPAGE,3:
	defb 09fh,03ah	;bc98   CLS:
	defb 0cfh,022h,061h,032h,02dh,039h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;bc9a   BLOAD"a2-9.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;bca8   _BIRON(3,0,2,0)
	defb 000h
l13002_fin:
; El ladrido
l13005:	defw l13005_fin,13005		;bcb8   13005
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;bcbc   SETPAGE,3:
	defb 09fh,03ah	;bcc4   CLS:
	defb 0cfh,022h,064h,06fh,067h,02eh,070h,063h,06dh,022h,02ch,053h,03ah	;bcc6   BLOAD"dog.pcm",S:
	defb 05fh,04bh,049h,04eh,047h,028h,013h,029h,03ah	;bcd3   _KING(2):
	defb 09fh	;bcdc   CLS
	defb 000h
l13005_fin:
; La mujer del pelo gris con su doberman
l13010:	defw l13010_fin,13010		;bcde   13010
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;bce2   SETPAGE3,3:
	defb 09fh,03ah	;bceb   CLS:
	defb 08dh,00eh,0c6h,034h,03ah	;bced   GOSUB13510:
	defb 08dh,00eh,0deh,008h,03ah	;bcf2   GOSUB2270:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;bcf7   _FO(-1,1)
	defb 000h
l13010_fin:
; Lo enciende
l13020:	defw l13020_fin,13020		;bd01   13020
	defb 08dh,00eh,034h,008h,03ah	;bd05   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;bd0a   _FI(-1,10)
	defb 000h
l13020_fin:
; "A ese Yoshitaka hay que matarlo ya"
l13030:	defw l13030_fin,13030		;bd15   13030
	defb 04dh,024h,0efh,022h,030h,083h,091h,0e9h,061h,062h,08fh,0e3h,0b6h,0deh,0b7h,0eah,020h,09bh,08fh,09bh,0e4h,063h,09ch,0e3h	;bd19   M$="0♦あのabってカ゛キは さっさとcしてしまうへ゛きた゛わ。○":
	defb 09ch,0efh,093h,0edh,0deh,097h,0e0h,0deh,0fch,0a1h,084h,022h,03ah	;bd31
	defb 08dh,00eh,0c8h,000h,03ah	;bd3e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;bd43   W=200:
	defb 08dh,00eh,0f4h,001h	;bd48   GOSUB500
	defb 000h
l13030_fin:
;     "A ese crio de Yoshitaka habria que matarlo cuanto antes."
; "Vamos, Death Hopper"; el perro abre la boca
l13040:	defw l13040_fin,13040		;bd4d   13040
	defb 04dh,024h,0efh,022h,030h,083h,09bh,091h,0a4h,0c3h,0deh,0bdh,0a5h,0ceh,0afh,0cah,0dfh,0b0h,084h,022h,03ah	;bd51   M$="0♦さあ、テ゛ス・ホッハ゜ー○":
	defb 08dh,00eh,0c8h,000h,03ah	;bd66   GOSUB200:
	defb 057h,0efh,00fh,032h,03ah	;bd6b   W=50:
	defb 08dh,00eh,0f4h,001h,03ah	;bd70   GOSUB500:
	defb 08dh,00eh,0d0h,034h	;bd75   GOSUB13520
	defb 000h
l13040_fin:
;     "Vamos, Death Hopper."
; "El ninio te espera. Acaba con el!" y ladra
l13050:	defw l13050_fin,13050		;bd7a   13050
	defb 04dh,024h,0efh,022h,030h,083h,0ceh,0deh,0b3h,0d4h,096h,0deh,020h,066h,08fh,0e3h,092h,0f9h,0fch,0a1h,032h,031h,0f4h,08fh	;bd7e   M$="0♦ホ゛ウヤか゛ fっているわ。21やっておしまい♠○":
	defb 0e3h,095h,09ch,0efh,092h,080h,084h,022h,03ah	;bd96
	defb 08dh,00eh,0c8h,000h,03ah	;bd9f   GOSUB200:
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;bda4   _KING(0,0):
	defb 057h,0efh,00fh,0c8h,03ah	;bdaf   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;bdb4   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;bdb9   GOSUB2050:
	defb 08dh,00eh,0d0h,007h	;bdbe   GOSUB2000
	defb 000h
l13050_fin:
;     "El ninio te esta esperando. / Acaba con el!"
; "Eh?" y la cabeza del perro asoma
l13060:	defw l13060_fin,13060		;bdc3   13060
	defb 04dh,024h,0efh,022h,030h,0fdh,082h,022h,03ah	;bdc7   M$="0ん♣":
	defb 08dh,00eh,0c8h,000h,03ah	;bdd0   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;bdd5   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;bdda   GOSUB500:
	defb 08dh,00eh,0dah,034h	;bddf   GOSUB13530
	defb 000h
l13060_fin:
; "Un doberman!" Se ven los ojos de uno y la boca del otro
l13070:	defw l13070_fin,13070		;bde4   13070
	defb 04dh,024h,0efh,022h,030h,0fch,0a4h,032h,0fch,091h,0a4h,032h,0e5h,0a4h,0e5h,0fdh,0e0h,0deh,0f6h,0a4h,031h,032h,0c4h,0deh	;bde8   M$="0わ、2わあ、2な、なんた゛よ、12ト゛ーヘ゛ルマン♠♣":
	defb 0b0h,0cdh,0deh,0d9h,0cfh,0ddh,080h,082h,022h,03ah	;be00
	defb 08dh,00eh,0c8h,000h,03ah	;be0a   GOSUB200:
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;be0f   _KING(0,0):
	defb 057h,0efh,00fh,0c8h,03ah	;be1a   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;be1f   GOSUB500:
	defb 08dh,00eh,0d0h,034h,03ah	;be24   GOSUB13520:
	defb 08dh,00eh,002h,008h,03ah	;be29   GOSUB2050:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ch,000h,029h,03ah	;be2e   _SOUT(&HC):
	defb 08dh,00eh,0d0h,007h,03ah	;be39   GOSUB2000:
	defb 08dh,00eh,0e4h,034h	;be3e   GOSUB13540
	defb 000h
l13070_fin:
;     Aah! Q-que...? / Un doberman!?

perro_menu:
; Cinco ordenes; todas acaban igual
l13100:	defw l13100_fin,13100		;be43   13100
	defb 020h,08dh,00eh,002h,008h,03ah	;be47    GOSUB2050:
	defb 043h,04dh,0efh,016h	;be4d   CM=5
	defb 000h
l13100_fin:
; Lee los nombres
l13105:	defw l13105_fin,13105		;be52   13105
	defb 020h,08ch,00eh,036h,033h,03ah	;be56    RESTORE13110:
	defb 08dh,00eh,0dch,005h,03ah	;be5c   GOSUB1500:
	defb 089h,00eh,040h,033h	;be61   GOTO13120
	defb 000h
l13105_fin:
; Mirar, hablar, usar, dar una patada, huir
l13110:	defw l13110_fin,13110		;be66   13110
	defb 084h,020h,0f0h,0f9h,02ch,0eah,0e5h,09dh,02ch,0e2h,096h,093h,02ch,099h,0f9h,02ch,0e6h,099h,0deh,0f9h	;be6a   DATA みる,はなす,つかう,ける,にけ゛る
	defb 000h
l13110_fin:
;     Hablar
;     Usar
;     Huir
; A donde llevan
l13120:	defw l13120_fin,13120		;be7f   13120
	defb 095h,053h,043h,089h,00eh,04ah,033h,02ch,00eh,04fh,033h,02ch,00eh,054h,033h,02ch,00eh,090h,033h,02ch,00eh,09ah,033h	;be83   ONSCGOTO13130,13135,13140,13200,13210
	defb 000h
l13120_fin:
; "Queee?"
l13130:	defw l13130_fin,13130		;be9b   13130
	defb 04dh,024h,0efh,022h,030h,0a2h,0e5h,0e6h,088h,080h,0a3h,022h,03ah	;be9f   M$="0「なにぃ♠」":
	defb 089h,00eh,086h,033h	;beac   GOTO13190
	defb 000h
l13130_fin:
;     "Queee?"
; "Vamos a hablar tranquilaaaaaah"
l13135:	defw l13135_fin,13135		;beb1   13135
	defb 04dh,024h,0efh,022h,030h,0a2h,0efh,091h,0a4h,059h,0e1h,0e2h,092h,0e3h,020h,04fh,09ch,091h,095h,093h,093h,095h,093h,0fch	;beb5   M$="0「まあ、Yちついて Oしあおううおうわああああ♠」":
	defb 091h,091h,091h,091h,080h,0a3h,022h,03ah	;becd
	defb 089h,00eh,086h,033h	;bed5   GOTO13190
	defb 000h
l13135_fin:
;     "Bueno, vamos a hablar tranquilaaaaaah!"
; Usar: dos cosas
l13140:	defw l13140_fin,13140		;beda   13140
	defb 020h,043h,04dh,0efh,013h,03ah	;bede    CM=2:
	defb 08ch,00eh,05eh,033h,03ah	;bee4   RESTORE13150:
	defb 08dh,00eh,0dch,005h,03ah	;bee9   GOSUB1500:
	defb 089h,00eh,068h,033h	;beee   GOTO13160
	defb 000h
l13140_fin:
; El mechero o la escopeta
l13150:	defw l13150_fin,13150		;bef3   13150
	defb 084h,020h,0d7h,0b2h,0c0h,0b0h,02ch,098h,093h,097h,09ch,0deh,08dh,093h	;bef7   DATA ライター,くうきし゛ゅう
	defb 000h
l13150_fin:
;     El mechero
;     La escopeta de aire
; A donde llevan
l13160:	defw l13160_fin,13160		;bf06   13160
	defb 095h,053h,043h,089h,00eh,072h,033h,02ch,00eh,07ch,033h	;bf0a   ONSCGOTO13170,13180
	defb 000h
l13160_fin:
; Enciende el mechero, y nada
l13170:	defw l13170_fin,13170		;bf16   13170
	defb 04dh,024h,0efh,022h,030h,0d7h,0b2h,0c0h,0b0h,0e9h,058h,086h,020h,0e2h,099h,0e0h,0a1h,022h,03ah	;bf1a   M$="0ライターのXを つけた。":
	defb 08dh,00eh,0c8h,000h,03ah	;bf2d   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;bf32   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;bf37   GOSUB500:
	defb 089h,00eh,081h,033h	;bf3c   GOTO13185
	defb 000h
l13170_fin:
;     Encendi el mechero.
; El perro muerde la escopeta. Es lo unico que se puede hacer con ella
l13180:	defw l13180_fin,13180		;bf41   13180
	defb 04dh,024h,0efh,022h,030h,05bh,05ch,05dh,086h,020h,096h,0efh,094h,0e0h,0a1h,032h,031h,0c4h,0deh,0b0h,0cdh,0deh,0d9h,0cfh	;bf45   M$="0[\]を かまえた。21ト゛ーヘ゛ルマンは [\]に かみついた。":
	defb 0ddh,0eah,020h,05bh,05ch,05dh,0e6h,020h,096h,0f0h,0e2h,092h,0e0h,0a1h,022h,03ah	;bf5d
	defb 08dh,00eh,0c8h,000h,03ah	;bf6d   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;bf72   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;bf77   GOSUB500:
	defb 089h,00eh,081h,033h	;bf7c   GOTO13185
	defb 000h
l13180_fin:
;     Apunte con la escopeta de aire. / El doberman mordio la escopeta.
; Se cae y se da en la cabeza
l13185:	defw l13185_fin,13185		;bf81   13185
	defb 04dh,024h,0efh,022h,030h,04eh,0eah,020h,054h,064h,0e6h,020h,095h,0f3h,092h,097h,0f8h,020h,06ch,086h,0ech,0deh,0e2h,099h	;bf85   M$="0Nは Tdに おもいきり lをふ゛つけ mれた。":
	defb 020h,06dh,0fah,0e0h,0a1h,022h,03ah	;bf9d
	defb 089h,00eh,086h,033h	;bfa4   GOTO13190
	defb 000h
l13185_fin:
;     Me cai al suelo y me di un golpe tremendo en la cabeza.
; Escribe lo que toque, y el perro salta
l13190:	defw l13190_fin,13190		;bfa9   13190
	defb 08dh,00eh,0c8h,000h,03ah	;bfad   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;bfb2   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;bfb7   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;bfbc   GOSUB2050:
	defb 08dh,00eh,002h,035h,03ah	;bfc1   GOSUB13570:
	defb 089h,00eh,0aeh,033h	;bfc6   GOTO13230
	defb 000h
l13190_fin:
; Le da una patada y le muerde el brazo
l13200:	defw l13200_fin,13200		;bfcb   13200
	defb 04dh,024h,0efh,022h,030h,0c4h,0deh,0b0h,0cdh,0deh,0d9h,0cfh,0ddh,086h,020h,099h,08fh,0e0h,0a1h,032h,031h,09ch,096h,09ch	;bfcf   M$="0ト゛ーヘ゛ルマンを けった。21しかし jったより ト゛ーヘ゛ルマンのちからは つよく、kに くらいついてきた。":
	defb 020h,06ah,08fh,0e0h,0f6h,0f8h,020h,0c4h,0deh,0b0h,0cdh,0deh,0d9h,0cfh,0ddh,0e9h,0e1h,096h,0f7h,0eah,020h,0e2h,0f6h,098h	;bfe7
	defb 0a4h,06bh,0e6h,020h,098h,0f7h,092h,0e2h,092h,0e3h,097h,0e0h,0a1h,022h,03ah	;bfff
	defb 089h,00eh,086h,033h	;c00e   GOTO13190
	defb 000h
l13200_fin:
;     Le di una patada al doberman. / Pero tenia mas fuerza de lo que pensaba, y me mordio el brazo.
; El perro corre mas
l13210:	defw l13210_fin,13210		;c013   13210
	defb 04dh,024h,0efh,022h,030h,04eh,0eah,020h,06eh,099h,0deh,0f6h,093h,0e4h,09ch,0e0h,096h,0deh,0a4h,0c4h,0deh,0b0h,0cdh,0deh	;c017   M$="0Nは nけ゛ようとしたか゛、ト゛ーヘ゛ルマンのほうか゛ompに スヒ゜ート゛か゛ qい。12kを かまれ、rsか゛はしる♠":
	defb 0d9h,0cfh,0ddh,0e9h,0eeh,093h,096h,0deh,06fh,06dh,070h,0e6h,020h,0bdh,0cbh,0dfh,0b0h,0c4h,0deh,096h,0deh,020h,071h,092h	;c02f
	defb 0a1h,031h,032h,06bh,086h,020h,096h,0efh,0fah,0a4h,072h,073h,096h,0deh,0eah,09ch,0f9h,080h,022h,03ah	;c047
	defb 089h,00eh,086h,033h	;c05b   GOTO13190
	defb 000h
l13210_fin:
;     Intente huir, pero el doberman corre muchisimo mas. / Me muerde el brazo y me da un dolor terrible!
; El perro encima
l13230:	defw l13230_fin,13230		;c060   13230
	defb 03ah,08fh,0e6h,023h	;c064   '#
	defb 000h
l13230_fin:
; El dibujo con los dos en el suelo
l13240:	defw l13240_fin,13240		;c069   13240
	defb 08dh,00eh,0d0h,007h,03ah	;c06d   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;c072   GOSUB2110:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h,03ah	;c077   _FO(-1,1):
	defb 08dh,00eh,02ah,035h,03ah	;c081   GOSUB13610:
	defb 08dh,00eh,034h,008h,03ah	;c086   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00fh,029h	;c08b   _FI(-1,15)
	defb 000h
l13240_fin:

perro_encima:
; Cuatro ordenes
l13250:	defw l13250_fin,13250		;c096   13250
	defb 020h,08dh,00eh,002h,008h,03ah	;c09a    GOSUB2050:
	defb 043h,04dh,0efh,015h,03ah	;c0a0   CM=4:
	defb 08ch,00eh,0cch,033h,03ah	;c0a5   RESTORE13260:
	defb 08dh,00eh,0dch,005h,03ah	;c0aa   GOSUB1500:
	defb 089h,00eh,0d6h,033h	;c0af   GOTO13270
	defb 000h
l13250_fin:
; Abrirle la boca, patada, usar, huir
l13260:	defw l13260_fin,13260		;c0b4   13260
	defb 084h,020h,0ebh,0f7h,098h,02ch,099h,0f9h,02ch,0e2h,096h,093h,02ch,0e6h,099h,0deh,0f9h	;c0b8   DATA ひらく,ける,つかう,にけ゛る
	defb 000h
l13260_fin:
;     Abrirle la boca
;     Usar
;     Huir
; Solo la patada saca de aqui
l13270:	defw l13270_fin,13270		;c0ca   13270
	defb 095h,053h,043h,089h,00eh,0e0h,033h,02ch,00eh,0feh,033h,02ch,00eh,0e0h,033h,02ch,00eh,0f4h,033h	;c0ce   ONSCGOTO13280,13310,13280,13300
	defb 000h
l13270_fin:
; Con lo demas, "maldita sea!"
l13280:	defw l13280_fin,13280		;c0e2   13280
	defb 04dh,024h,0efh,022h,030h,0a2h,098h,0a4h,032h,098h,09fh,08bh,0a3h,022h,03ah	;c0e6   M$="0「く、2くそぉ」":
	defb 08dh,00eh,0c8h,000h,03ah	;c0f5   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c0fa   W=200:
	defb 08dh,00eh,0f4h,001h	;c0ff   GOSUB500
	defb 000h
l13280_fin:
;     "M-maldita sea!"
; El brazo no se le mueve
l13290:	defw l13290_fin,13290		;c104   13290
	defb 04dh,024h,0efh,022h,030h,074h,0e6h,096h,0efh,0fah,0e3h,092h,0f9h,06bh,096h,0deh,020h,075h,076h,0e6h,077h,096h,0e5h,092h	;c108   M$="0tにかまれているkか゛ uvにwかない。":
	defb 0a1h,022h,03ah	;c120
	defb 08dh,00eh,0c8h,000h,03ah	;c123   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c128   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c12d   GOSUB500:
	defb 089h,00eh,0c2h,033h	;c132   GOTO13250
	defb 000h
l13290_fin:
;     No puedo mover el brazo que me ha mordido el perro.
; Huir: no hay manera
l13300:	defw l13300_fin,13300		;c137   13300
	defb 04dh,024h,0efh,022h,030h,0a2h,098h,09fh,08fh,080h,032h,06eh,099h,0deh,0fah,0f4h,09ch,0e5h,092h,08fh,080h,0a3h,022h,03ah	;c13b   M$="0「くそっ♠2nけ゛れやしないっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;c153   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c158   W=200:
	defb 08dh,00eh,0f4h,001h	;c15d   GOSUB500
	defb 000h
l13300_fin:
;     "Mierda! Asi no hay quien huya!"
; El perro pesa demasiado. Vuelve al menu con GOSUB en vez de GOTO: cada intento deja una vuelta pendiente en la pila
l13305:	defw l13305_fin,13305		;c162   13305
	defb 04dh,024h,0efh,022h,030h,074h,0eah,020h,04eh,0e9h,065h,0e6h,0e9h,09ch,096h,096h,0f8h,0a4h,06eh,099h,0deh,0f7h,0fah,0e5h	;c166   M$="0tは Nのeにのしかかり、nけ゛られないっ♠":
	defb 092h,08fh,080h,022h,03ah	;c17e
	defb 08dh,00eh,0c8h,000h,03ah	;c183   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c188   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c18d   GOSUB500:
	defb 08dh,00eh,0c2h,033h	;c192   GOSUB13250
	defb 000h
l13305_fin:
;     El perro esta encima de mi y no puedo huir!
; La patada
l13310:	defw l13310_fin,13310		;c197   13310
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;c19b   F(15)=0:
	defb 03ah,08fh,0e6h,023h	;c1a3   '#
	defb 000h
l13310_fin:
; "Sueltame!"
l13315:	defw l13315_fin,13315		;c1a8   13315
	defb 04dh,024h,0efh,022h,030h,0a2h,0eah,0e5h,0fah,0fbh,0f6h,08fh,080h,0a3h,022h,03ah	;c1ac   M$="0「はなれろよっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;c1bc   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c1c1   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c1c6   GOSUB500:
	defb 08dh,00eh,002h,008h	;c1cb   GOSUB2050
	defb 000h
l13315_fin:
;     "Sueltame!"
; Otra vez los ojos y la boca
l13320:	defw l13320_fin,13320		;c1d0   13320
	defb 08dh,00eh,0d0h,007h,03ah	;c1d4   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;c1d9   GOSUB2110:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h,03ah	;c1de   _FO(-1,1):
	defb 08dh,00eh,0e4h,034h,03ah	;c1e8   GOSUB13540:
	defb 08dh,00eh,034h,008h,03ah	;c1ed   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00fh,029h	;c1f2   _FI(-1,15)
	defb 000h
l13320_fin:
; El perro vuelve a saltar
l13322:	defw l13322_fin,13322		;c1fd   13322
	defb 04dh,024h,0efh,022h,030h,074h,0eah,020h,0e0h,092h,09eh,092h,086h,020h,0e0h,0e3h,0e5h,095h,09ch,0a4h,0ech,0e0h,0e0h,0ebh	;c201   M$="0tは たいせいを たてなおし、ふたたひ゛ とひ゛かかってくる♠":
	defb 0deh,020h,0e4h,0ebh,0deh,096h,096h,08fh,0e3h,098h,0f9h,080h,022h,03ah	;c219
	defb 08dh,00eh,0c8h,000h,03ah	;c227   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c22c   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c231   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;c236   GOSUB2050:
	defb 08dh,00eh,002h,035h	;c23b   GOSUB13570
	defb 000h
l13322_fin:
;     El perro se recupera y vuelve a saltar!
; Y otra vez encima
l13324:	defw l13324_fin,13324		;c240   13324
	defb 08dh,00eh,0d0h,007h,03ah	;c244   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;c249   GOSUB2110:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h,03ah	;c24e   _FO(-1,1):
	defb 08dh,00eh,02ah,035h,03ah	;c258   GOSUB13610:
	defb 08dh,00eh,034h,008h,03ah	;c25d   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00fh,029h	;c262   _FI(-1,15)
	defb 000h
l13324_fin:

perro_final:
; Meterle algo solo se ofrece con la boca abierta y el petardo encendido
l13330:	defw l13330_fin,13330		;c26d   13330
	defb 020h,08dh,00eh,002h,008h,03ah	;c271    GOSUB2050:
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,012h,0dah	;c277   IFF(15)=1THEN
	defb 043h,04dh,0efh,015h	;c280   CM=4
	defb 03ah,0a1h,043h,04dh,0efh,014h	;c284   ELSECM=3
	defb 000h
l13330_fin:
; Lee los nombres
l13335:	defw l13335_fin,13335		;c28b   13335
	defb 020h,08ch,00eh,01ch,034h,03ah	;c28f    RESTORE13340:
	defb 08dh,00eh,0dch,005h,03ah	;c295   GOSUB1500:
	defb 089h,00eh,026h,034h	;c29a   GOTO13350
	defb 000h
l13335_fin:
; Abrirle la boca, usar, huir, meterselo
l13340:	defw l13340_fin,13340		;c29f   13340
	defb 084h,020h,0ebh,0f7h,098h,02ch,0e2h,096h,093h,02ch,0e6h,099h,0deh,0f9h,02ch,095h,09ch,09ah,0f1h	;c2a3   DATA ひらく,つかう,にけ゛る,おしこむ
	defb 000h
l13340_fin:
;     Abrirle la boca
;     Usar
;     Huir
;     Meterselo
; A donde llevan
l13350:	defw l13350_fin,13350		;c2b7   13350
	defb 095h,053h,043h,089h,00eh,030h,034h,02ch,00eh,094h,034h,02ch,00eh,044h,034h,02ch,00eh,058h,034h	;c2bb   ONSCGOTO13360,13460,13380,13400
	defb 000h
l13350_fin:
; Abrir sin nada encendido: no sabe que, le muerde y vuelve a la 13250
l13360:	defw l13360_fin,13360		;c2cf   13360
	defb 08bh,046h,028h,00fh,010h,029h,0efh,011h,0dah	;c2d3   IFF(16)=0THEN
	defb 04dh,024h,0efh,022h,030h,0e5h,0e6h,086h,020h,0ebh,0f7h,09ah,093h,082h,031h,032h,0a2h,093h,0fch,091h,087h,0a3h,022h,03ah	;c2dc   M$="0なにを ひらこう♣12「うわあぁ」":
	defb 08dh,00eh,0c8h,000h,03ah	;c2f4   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c2f9   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c2fe   GOSUB500:
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;c303   _KING(0,0):
	defb 08dh,00eh,002h,008h,03ah	;c30e   GOSUB2050:
	defb 089h,00eh,0c2h,033h	;c313   GOTO13250
	defb 000h
l13360_fin:
;     Abrir que? / "Uaah!"
; Le abre la boca a la fuerza. Con el petardo encendido, F(15) a 1
l13370:	defw l13370_fin,13370		;c318   13370
	defb 04dh,024h,0efh,022h,030h,0b1h,0bah,0deh,086h,0f3h,0e1h,0a4h,032h,09ah,09ch,0deh,091h,099h,0f9h,0f6h,093h,0e6h,09ch,0e3h	;c31c   M$="0アコ゛をもち、2こし゛あけるようにして くちを ひらく。":
	defb 020h,098h,0e1h,086h,020h,0ebh,0f7h,098h,0a1h,022h,03ah	;c334
	defb 08dh,00eh,0c8h,000h,03ah	;c33f   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c344   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c349   GOSUB500:
	defb 08dh,00eh,034h,035h,03ah	;c34e   GOSUB13620:
	defb 08bh,046h,028h,00fh,010h,029h,0efh,013h,0dah	;c353   IFF(16)=2THEN
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;c35c   F(15)=1:
	defb 089h,00eh,012h,034h	;c364   GOTO13330
	defb 03ah,0a1h,00eh,012h,034h	;c368   ELSE13330
	defb 000h
l13370_fin:
;     Le cojo la mandibula y le abro la boca a la fuerza.
; Huir
l13380:	defw l13380_fin,13380		;c36e   13380
	defb 04dh,024h,0efh,022h,030h,0a2h,098h,09fh,095h,08fh,080h,0a3h,022h,03ah	;c372   M$="0「くそおっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;c380   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c385   W=200:
	defb 08dh,00eh,0f4h,001h	;c38a   GOSUB500
	defb 000h
l13380_fin:
;     "Maldita sea!"
; Tampoco: el mismo GOSUB que la 13305
l13390:	defw l13390_fin,13390		;c38f   13390
	defb 04dh,024h,0efh,022h,030h,074h,0eah,020h,04eh,0e9h,065h,0e6h,0e9h,09ch,096h,096h,0f8h,0a4h,06eh,099h,0deh,0f7h,0fah,0e5h	;c393   M$="0tは Nのeにのしかかり、nけ゛られないっ♠":
	defb 092h,08fh,080h,022h,03ah	;c3ab
	defb 08dh,00eh,0c8h,000h,03ah	;c3b0   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c3b5   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c3ba   GOSUB500:
	defb 08dh,00eh,012h,034h	;c3bf   GOSUB13330
	defb 000h
l13390_fin:
;     El perro esta encima de mi y no puedo huir!
; "Te voy a meter el petardo por la boca!" Explosion
l13400:	defw l13400_fin,13400		;c3c4   13400
	defb 04dh,024h,0efh,022h,030h,0a2h,0e3h,0f2h,094h,0e9h,056h,0e6h,0a4h,057h,058h,086h,020h,095h,09ch,09ah,0fdh,0e3h,0deh,0f4h	;c3c8   M$="0「てめえのVに、WXを おしこんて゛やる♠」":
	defb 0f9h,080h,0a3h,022h,03ah	;c3e0
	defb 08dh,00eh,0c8h,000h,03ah	;c3e5   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c3ea   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c3ef   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;c3f4   GOSUB2050:
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,028h,029h,03ah	;c3f9   _MGSND(4,&H80,40):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00fh,029h,03ah	;c40a   _FO(-1,15):
	defb 08dh,00eh,03eh,008h,03ah	;c415   GOSUB2110:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;c41a   _CLRSD:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,033h,000h,029h	;c421   _SOUT(&H33)
	defb 000h
l13400_fin:
;     "Te voy a meter el petardo por la boca!"
; Lo que queda del perro
l13410:	defw l13410_fin,13410		;c42c   13410
	defb 08dh,00eh,0f8h,007h,03ah	;c430   GOSUB2040:
	defb 08dh,00eh,048h,035h,03ah	;c435   GOSUB13640:
	defb 08dh,00eh,034h,008h,03ah	;c43a   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;c43f   _FI(-1,10)
	defb 000h
l13410_fin:
; Se va de las tiendas. F(4) a 1
l13420:	defw l13420_fin,13420		;c44a   13420
	defb 04dh,024h,0efh,022h,04eh,0eah,0a4h,04ah,04bh,04ch,086h,020h,091h,0e4h,0e6h,09ch,0e0h,0a1h,022h,03ah	;c44e   M$="Nは、JKLを あとにした。":
	defb 08dh,00eh,0c8h,000h,03ah	;c462   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c467   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c46c   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;c471   GOSUB2050:
	defb 08dh,00eh,0d0h,007h,03ah	;c476   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;c47b   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;c480   GOSUB2040:
	defb 046h,028h,015h,029h,0efh,012h	;c485   F(4)=1
	defb 000h
l13420_fin:
;     Deje atras la galeria.
; Repone los dibujos y a elegir sitio
l13450:	defw l13450_fin,13450		;c48c   13450
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;c490   SETPAGE,3:
	defb 09fh,03ah	;c498   CLS:
	defb 0cfh,022h,061h,032h,02dh,031h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;c49a   BLOAD"a2-1.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;c4a8   _BIRON(3,0,2,0):
	defb 09fh,03ah	;c4b8   CLS:
	defb 089h,020h,00eh,058h,01bh	;c4ba   GOTO 7000
	defb 000h
l13450_fin:
; Usar. El RESTORE dice 13370, que no tiene DATA; funciona porque los primeros que hay detras son los de la 13470
l13460:	defw l13460_fin,13460		;c4c0   13460
	defb 020h,043h,04dh,0efh,013h,03ah	;c4c4    CM=2:
	defb 08ch,00eh,03ah,034h,03ah	;c4ca   RESTORE13370:
	defb 08dh,00eh,0dch,005h,03ah	;c4cf   GOSUB1500:
	defb 089h,00eh,0a8h,034h	;c4d4   GOTO13480
	defb 000h
l13460_fin:
; El mechero o el petardo
l13470:	defw l13470_fin,13470		;c4d9   13470   (nadie salta aqui)
	defb 084h,020h,0d7h,0b2h,0c0h,0b0h,02ch,0eah,0e5h,0ebh,0deh	;c4dd   DATA ライター,はなひ゛
	defb 000h
l13470_fin:
;     El mechero
;     Fuegos artificiales
; A donde llevan
l13480:	defw l13480_fin,13480		;c4e9   13480
	defb 095h,053h,043h,089h,00eh,0b2h,034h,02ch,00eh,0b6h,034h	;c4ed   ONSCGOTO13490,13494
	defb 000h
l13480_fin:
; Enciende el mechero. F(16) a 1
l13490:	defw l13490_fin,13490		;c4f9   13490
	defb 08bh,046h,028h,00fh,010h,029h,0efh,011h,0dah	;c4fd   IFF(16)=0THEN
	defb 04dh,024h,0efh,022h,030h,0d7h,0b2h,0c0h,0b0h,086h,020h,0e2h,099h,0e0h,0a1h,022h,03ah	;c506   M$="0ライターを つけた。":
	defb 08dh,00eh,0c8h,000h,03ah	;c517   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c51c   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c521   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,012h,03ah	;c526   F(16)=1:
	defb 089h,00eh,012h,034h	;c52e   GOTO13330
	defb 000h
l13490_fin:
;     Encendi el mechero.
; Si ya lo estaba, se apaga
l13492:	defw l13492_fin,13492		;c533   13492
	defb 08bh,046h,028h,00fh,010h,029h,0efh,012h,0dah	;c537   IFF(16)=1THEN
	defb 04dh,024h,0efh,022h,030h,0d7h,0b2h,0c0h,0b0h,096h,0deh,020h,097h,094h,0e3h,09ch,0efh,08fh,0e0h,0a1h,022h,03ah	;c540   M$="0ライターか゛ きえてしまった。":
	defb 08dh,00eh,0c8h,000h,03ah	;c556   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c55b   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c560   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;c565   F(16)=0:
	defb 089h,00eh,012h,034h	;c56d   GOTO13330
	defb 000h
l13492_fin:
;     El mechero se apago.
; Con el petardo encendido: "ya esta encendido"
l13493:	defw l13493_fin,13493		;c572   13493
	defb 04dh,024h,0efh,022h,030h,0f3h,093h,0a4h,0e2h,092h,0e3h,092h,0f9h,0a1h,022h,03ah	;c576   M$="0もう、ついている。":
	defb 08dh,00eh,0c8h,000h,03ah	;c586   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c58b   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c590   GOSUB500:
	defb 089h,00eh,012h,034h	;c595   GOTO13330
	defb 000h
l13493_fin:
;     Ya esta encendido.
; Enciende el petardo. F(16) a 2
l13494:	defw l13494_fin,13494		;c59a   13494
	defb 08bh,046h,028h,00fh,010h,029h,0efh,012h,0dah	;c59e   IFF(16)=1THEN
	defb 04dh,024h,0efh,022h,030h,057h,058h,0e6h,020h,058h,086h,0e2h,099h,0e0h,0a1h,022h,03ah	;c5a7   M$="0WXに Xをつけた。":
	defb 08dh,00eh,0c8h,000h,03ah	;c5b8   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c5bd   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c5c2   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,013h,03ah	;c5c7   F(16)=2:
	defb 089h,00eh,012h,034h	;c5cf   GOTO13330
	defb 000h
l13494_fin:
;     Encendi el petardo.
; Sin fuego: no hay tiempo de pensar como
l13496:	defw l13496_fin,13496		;c5d4   13496
	defb 04dh,024h,0efh,022h,030h,0e4h,0deh,093h,0f4h,08fh,0e3h,0e2h,096h,095h,093h,082h,032h,031h,0e5h,0e4h,0deh,0e4h,020h,07bh	;c5d8   M$="0と゛うやってつかおう♣21なと゛と {えてるヒマはなかった。":
	defb 094h,0e3h,0f9h,0cbh,0cfh,0eah,0e5h,096h,08fh,0e0h,0a1h,022h,03ah	;c5f0
	defb 08dh,00eh,0c8h,000h,03ah	;c5fd   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c602   W=200:
	defb 08dh,00eh,0f4h,001h	;c607   GOSUB500
	defb 000h
l13496_fin:
;     Como lo uso? / No habia tiempo de pensarlo.
; Grita y vuelve a la 13250, tambien con GOSUB
l13498:	defw l13498_fin,13498		;c60c   13498
	defb 04dh,024h,0efh,022h,030h,0a2h,093h,0fch,091h,087h,0a3h,022h,03ah	;c610   M$="0「うわあぁ」":
	defb 08dh,00eh,0c8h,000h,03ah	;c61d   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;c622   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;c627   GOSUB500:
	defb 08dh,00eh,0c2h,033h	;c62c   GOSUB13250
	defb 000h
l13498_fin:
;     "Uaah!"


; ===== EL PERRO: SUS DIBUJOS =====
; Las rutinas del perro
l13500:	defw l13500_fin,13500		;c631   13500
	defb 03ah,08fh,0e6h,023h,041h	;c635   '#A
	defb 000h
l13500_fin:

perro_duena:
; Ella con el perro al lado
l13510:	defw l13510_fin,13510		;c63b   13510
	defb 0afh,028h,00fh,058h,02ch,00fh,020h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,077h,029h,02ch,014h,02ch,042h,046h,03ah	;c63f   LINE(88,32)-(167,119),3,BF:
	defb 0d6h,028h,00fh,0b0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,057h,029h,02ch,013h,0d9h,028h,00fh,058h,02ch,00fh,020h	;c655   COPY(176,0)-(255,87),2TO(88,32),3,TPSET:
	defb 029h,02ch,014h,02ch,054h,0c2h,03ah	;c66d
	defb 08eh	;c674   RETURN
	defb 000h
l13510_fin:

perro_boca:
; El perro abre y cierra la boca, dos veces
l13520:	defw l13520_fin,13520		;c676   13520
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;c67a   FORI=0TO1:
	defb 0d6h,028h,00fh,048h,02ch,00fh,058h,029h,0f2h,028h,00fh,057h,02ch,00fh,067h,029h,02ch,013h,0d9h,028h,00fh,098h,02ch,00fh	;c681   COPY(72,88)-(87,103),2TO(152,64),3:
	defb 040h,029h,02ch,014h,03ah	;c699
	defb 057h,0efh,00fh,014h,03ah	;c69e   W=20:
	defb 08dh,00eh,012h,002h,03ah	;c6a3   GOSUB530:
	defb 0d6h,028h,00fh,0c8h,02ch,00fh,058h,029h,0f2h,028h,00fh,0d7h,02ch,00fh,067h,029h,02ch,013h,0d9h,028h,00fh,098h,02ch,00fh	;c6a8   COPY(200,88)-(215,103),2TO(152,64),3:
	defb 040h,029h,02ch,014h,03ah	;c6c0
	defb 057h,0efh,00fh,032h,03ah	;c6c5   W=50:
	defb 08dh,00eh,012h,002h,03ah	;c6ca   GOSUB530:
	defb 083h,03ah	;c6cf   NEXT:
	defb 08eh	;c6d1   RETURN
	defb 000h
l13520_fin:

perro_cabeza:
; La cabeza del perro, sola
l13530:	defw l13530_fin,13530		;c6d3   13530
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,058h,029h,0f2h,028h,00fh,0d7h,02ch,00fh,08fh,029h,02ch,013h,0d9h,028h,00fh,088h,02ch,00fh	;c6d7   COPY(184,88)-(215,143),2TO(136,64),3:
	defb 040h,029h,02ch,014h,03ah	;c6ef
	defb 08eh	;c6f4   RETURN
	defb 000h
l13530_fin:

perro_ojos:
; Los ojos de el. Con las mayusculas puestas, en vez de los ojos sale una cara de tebeo llorando: una broma escondida
l13540:	defw l13540_fin,13540		;c6f6   13540
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0f0h,0eeh,011h,0dah	;c6fa   IFPEEK(&HFCAB)<>0THEN
	defb 0d6h,028h,00fh,058h,02ch,00fh,098h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0b7h,029h,02ch,013h,0d9h,028h,00fh,098h,02ch,00fh	;c706   COPY(88,152)-(159,183),2TO(152,32),3
	defb 020h,029h,02ch,014h	;c71e
	defb 03ah,0a1h,0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,047h,02ch,00fh,01fh,029h,02ch,013h,0d9h,028h,00fh,098h,02ch,00fh	;c722   ELSECOPY(0,0)-(71,31),2TO(152,32),3
	defb 020h,029h,02ch,014h	;c73a
	defb 000h
l13540_fin:
; Y debajo, el morro del perro
l13550:	defw l13550_fin,13550		;c73f   13550
	defb 0d6h,028h,011h,02ch,00fh,030h,029h,0f2h,028h,00fh,047h,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh,048h	;c743   COPY(0,48)-(71,79),2TO(32,72),3:
	defb 029h,02ch,014h,03ah	;c75b
	defb 08eh	;c75f   RETURN
	defb 000h
l13550_fin:

perro_verde:
; Un hueco en la pagina 0
l13560:	defw l13560_fin,13560		;c761   13560
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;c765   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,047h,02ch,00fh,097h,029h,02ch,014h,02ch,042h,046h,03ah	;c76d   LINE(0,120)-(71,151),3,BF:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;c782   SETPAGE3,3:
	defb 08eh	;c78b   RETURN
	defb 000h
l13560_fin:

perro_salta:
; El morro pasa hacia la derecha en cuatro golpes. El primero
l13570:	defw l13570_fin,13570		;c78d   13570
	defb 08dh,00eh,0f8h,034h,03ah	;c791   GOSUB13560:
	defb 0d6h,028h,011h,02ch,00fh,020h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,019h,02ch,00fh,078h,029h	;c796   COPY(0,32)-(63,63),2TO(8,120),0:
	defb 02ch,011h,03ah	;c7ae
	defb 08dh,00eh,020h,035h	;c7b1   GOSUB13600
	defb 000h
l13570_fin:
; El segundo
l13580:	defw l13580_fin,13580		;c7b6   13580
	defb 08dh,00eh,0f8h,034h,03ah	;c7ba   GOSUB13560:
	defb 0d6h,028h,011h,02ch,00fh,028h,029h,0f2h,028h,00fh,02fh,02ch,00fh,047h,029h,02ch,013h,0d9h,028h,00fh,018h,02ch,00fh,078h	;c7bf   COPY(0,40)-(47,71),2TO(24,120),0:
	defb 029h,02ch,011h,03ah	;c7d7
	defb 08dh,00eh,020h,035h	;c7db   GOSUB13600
	defb 000h
l13580_fin:
; El tercero
l13590:	defw l13590_fin,13590		;c7e0   13590
	defb 08dh,00eh,0f8h,034h,03ah	;c7e4   GOSUB13560:
	defb 0d6h,028h,011h,02ch,00fh,038h,029h,0f2h,028h,00fh,01fh,02ch,00fh,057h,029h,02ch,013h,0d9h,028h,00fh,028h,02ch,00fh,078h	;c7e9   COPY(0,56)-(31,87),2TO(40,120),0:
	defb 029h,02ch,011h,03ah	;c801
	defb 08dh,00eh,020h,035h	;c805   GOSUB13600
	defb 000h
l13590_fin:
; Ya casi fuera
l13592:	defw l13592_fin,13592		;c80a   13592
	defb 08dh,00eh,0f8h,034h,03ah	;c80e   GOSUB13560:
	defb 0d6h,028h,011h,02ch,00fh,050h,029h,0f2h,028h,018h,02ch,00fh,05fh,029h,02ch,013h,0d9h,028h,00fh,040h,02ch,00fh,088h,029h	;c813   COPY(0,80)-(7,95),2TO(64,136),0:
	defb 02ch,011h,03ah	;c82b
	defb 08dh,00eh,020h,035h	;c82e   GOSUB13600
	defb 000h
l13592_fin:
; Se ha ido
l13595:	defw l13595_fin,13595		;c833   13595
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;c837   SETPAGE3,3:
	defb 0afh,028h,00fh,020h,02ch,00fh,048h,029h,0f2h,028h,00fh,067h,02ch,00fh,067h,029h,02ch,014h,02ch,042h,046h,03ah	;c840   LINE(32,72)-(103,103),3,BF:
	defb 057h,0efh,00fh,01eh,03ah	;c856   W=30:
	defb 08dh,00eh,0f4h,001h,03ah	;c85b   GOSUB500:
	defb 08eh	;c860   RETURN
	defb 000h
l13595_fin:

perro_copia:
; El hueco, a la pantalla
l13600:	defw l13600_fin,13600		;c862   13600
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,047h,02ch,00fh,097h,029h,02ch,011h,0d9h,028h,00fh,020h,02ch,00fh,048h	;c866   COPY(0,120)-(71,151),0TO(32,72),3:
	defb 029h,02ch,014h,03ah	;c87e
	defb 08eh	;c882   RETURN
	defb 000h
l13600_fin:

perro_muerde:
; El perro mordiendole el brazo
l13610:	defw l13610_fin,13610		;c884   13610
	defb 0d6h,028h,00fh,048h,02ch,011h,029h,0f2h,028h,00fh,0afh,02ch,00fh,057h,029h,02ch,013h,0d9h,028h,00fh,048h,02ch,00fh,020h	;c888   COPY(72,0)-(175,87),2TO(72,32),3:
	defb 029h,02ch,014h,03ah	;c8a0
	defb 08eh	;c8a4   RETURN
	defb 000h
l13610_fin:

perro_abre:
; Las dos manos le abren la boca: dos dibujos, siete veces
l13620:	defw l13620_fin,13620		;c8a6   13620
	defb 082h,049h,0efh,011h,0d9h,017h,03ah	;c8aa   FORI=0TO6:
	defb 0d6h,028h,00fh,058h,02ch,00fh,058h,029h,0f2h,028h,00fh,087h,02ch,00fh,097h,029h,02ch,013h,0d9h,028h,00fh,068h,02ch,00fh	;c8b1   COPY(88,88)-(135,151),2TO(104,16),3:
	defb 010h,029h,02ch,014h,03ah	;c8c9
	defb 057h,0efh,00fh,032h,03ah	;c8ce   W=50:
	defb 08dh,00eh,012h,002h	;c8d3   GOSUB530
	defb 000h
l13620_fin:
; El otro
l13630:	defw l13630_fin,13630		;c8d8   13630
	defb 0d6h,028h,00fh,088h,02ch,00fh,058h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,097h,029h,02ch,013h,0d9h,028h,00fh,068h,02ch,00fh	;c8dc   COPY(136,88)-(183,151),2TO(104,16),3:
	defb 010h,029h,02ch,014h,03ah	;c8f4
	defb 057h,0efh,00fh,028h,03ah	;c8f9   W=40:
	defb 08dh,00eh,012h,002h,03ah	;c8fe   GOSUB530:
	defb 083h,03ah	;c903   NEXT:
	defb 08eh	;c905   RETURN
	defb 000h
l13630_fin:

perro_muerto:
; El perro reventado
l13640:	defw l13640_fin,13640		;c907   13640
	defb 0d6h,028h,011h,02ch,00fh,068h,029h,0f2h,028h,00fh,057h,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,058h,02ch,00fh,020h	;c90b   COPY(0,104)-(87,191),2TO(88,32),3:
	defb 029h,02ch,014h,03ah	;c923
	defb 08eh	;c927   RETURN
	defb 000h
l13640_fin:


; ===== LOS EDIFICIOS =====

edificios:
; Aqui F(0) se queda en 6, que es tambien el numero de los edificios
l14000:	defw l14000_fin,14000		;c929   14000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;c92d   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;c935   F(16)=0:
	defb 046h,028h,00fh,011h,029h,0efh,011h,03ah	;c93d   F(17)=0:
	defb 046h,028h,011h,029h,0efh,017h,03ah	;c945   F(0)=6:
	defb 03ah,08fh,0e6h,023h,073h,06fh	;c94c   '#so
	defb 000h
l14000_fin:
; Con la espada, la biblioteca y el ninio vistos, al acto 3
l14005:	defw l14005_fin,14005		;c953   14005
	defb 08bh,046h,028h,013h,029h,0efh,012h,0f6h,046h,028h,016h,029h,0efh,012h,0f6h,046h,028h,017h,029h,0efh,012h,0dah	;c957   IFF(2)=1ANDF(5)=1ANDF(6)=1THEN
	defb 089h,00eh,078h,037h	;c96d   GOTO14200
	defb 000h
l14005_fin:
; La ciudad desde arriba
l14010:	defw l14010_fin,14010		;c972   14010
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;c976   SETPAGE3,3:
	defb 09fh,03ah	;c97f   CLS:
	defb 08dh,00eh,0aeh,038h,03ah	;c981   GOSUB14510:
	defb 08dh,00eh,0deh,008h,03ah	;c986   GOSUB2270:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;c98b   _FO(-1,1)
	defb 000h
l14010_fin:
; La enciende
l14020:	defw l14020_fin,14020		;c995   14020
	defb 08dh,00eh,034h,008h,03ah	;c999   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;c99e   _FI(-1,10)
	defb 000h
l14020_fin:

edificios_menu:
; Dos ordenes
l14100:	defw l14100_fin,14100		;c9a9   14100
	defb 020h,08dh,00eh,002h,008h,03ah	;c9ad    GOSUB2050:
	defb 043h,04dh,0efh,013h	;c9b3   CM=2
	defb 000h
l14100_fin:
; Lee los nombres
l14105:	defw l14105_fin,14105		;c9b8   14105
	defb 020h,08ch,00eh,01eh,037h,03ah	;c9bc    RESTORE14110:
	defb 08dh,00eh,0dch,005h,03ah	;c9c2   GOSUB1500:
	defb 089h,00eh,028h,037h	;c9c7   GOTO14120
	defb 000h
l14105_fin:
; Mirar o moverse
l14110:	defw l14110_fin,14110		;c9cc   14110
	defb 084h,020h,0f0h,0f9h,02ch,092h,0e4h,0deh,093h,09dh,0f9h	;c9d0   DATA みる,いと゛うする
	defb 000h
l14110_fin:
;     Moverse
; A donde llevan
l14120:	defw l14120_fin,14120		;c9dc   14120
	defb 095h,053h,043h,089h,00eh,032h,037h,02ch,00eh,058h,01bh	;c9e0   ONSCGOTO14130,7000
	defb 000h
l14120_fin:
; Muchos rascacielos. Todavia no hay nada que hacer
l14130:	defw l14130_fin,14130		;c9ec   14130
	defb 04dh,024h,0efh,022h,030h,0e0h,098h,09bh,0fdh,0e9h,020h,04ch,04dh,0cbh,0deh,0d9h,096h,0deh,020h,0e0h,0e1h,0e5h,0f7h,0fdh	;c9f0   M$="0たくさんの LMヒ゛ルか゛ たちならんて゛いる。":
	defb 0e3h,0deh,092h,0f9h,0a1h,022h,03ah	;ca08
	defb 08dh,00eh,0c8h,000h,03ah	;ca0f   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ca14   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ca19   GOSUB500:
	defb 089h,00eh,014h,037h	;ca1e   GOTO14100
	defb 000h
l14130_fin:
;     Hay muchisimos rascacielos.
; Cambia de motor y al acto 3
l14200:	defw l14200_fin,14200		;ca23   14200
	defb 08dh,00eh,03eh,008h,03ah	;ca27   GOSUB2110:
	defb 09fh,03ah	;ca2c   CLS:
	defb 08ah,022h,073h,074h,075h,070h,033h,02eh,062h,061h,073h,022h	;ca2e   RUN"stup3.bas"
	defb 000h
l14200_fin:

edificios_dibuja:
; Su dibujo
l14510:	defw l14510_fin,14510		;ca3b   14510
	defb 03ah,08fh,0e6h,023h,061h	;ca3f   '#a
	defb 000h
l14510_fin:
; La ciudad
l14520:	defw l14520_fin,14520		;ca45   14520
	defb 0d6h,028h,011h,02ch,00fh,058h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0afh,029h,02ch,012h,0d9h,028h,00fh,068h,02ch,00fh,020h	;ca49   COPY(0,88)-(79,175),1TO(104,32),3:
	defb 029h,02ch,014h,03ah	;ca61
	defb 08eh	;ca65   RETURN
	defb 000h
l14520_fin:


; ===== LA BIBLIOTECA =====

biblioteca:
; F(15), si se ha visto el libro; F(16), si se ha cogido
l15000:	defw l15000_fin,15000		;ca67   15000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;ca6b   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;ca73   F(16)=0:
	defb 046h,028h,00fh,011h,029h,0efh,011h,03ah	;ca7b   F(17)=0:
	defb 046h,028h,011h,029h,0efh,014h,03ah	;ca83   F(0)=3:
	defb 03ah,08fh,0e6h,023h,064h,06fh,067h	;ca8a   '#dog
	defb 000h
l15000_fin:
; Los dibujos de la biblioteca
l15002:	defw l15002_fin,15002		;ca92   15002
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;ca96   SETPAGE3,3:
	defb 09fh,03ah	;ca9f   CLS:
	defb 0cfh,022h,061h,032h,02dh,036h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;caa1   BLOAD"a2-6.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;caaf   _BIRON(3,0,2,0):
	defb 09fh	;cabf   CLS
	defb 000h
l15002_fin:
; Con la espada y el perro vencido, la primera vez que se entra sigue en otro programa
l15005:	defw l15005_fin,15005		;cac1   15005
	defb 08bh,046h,028h,013h,029h,0efh,012h,0f6h,046h,028h,015h,029h,0efh,012h,0f6h,046h,028h,016h,029h,0efh,011h,0dah	;cac5   IFF(2)=1ANDF(4)=1ANDF(5)=0THEN
	defb 00eh,0a0h,03ah	;cadb   15008
	defb 03ah,0a1h,00eh,0a2h,03ah	;cade   ELSE15010
	defb 000h
l15005_fin:
; Deja los diez avisos en la VRAM, donde RUN no los borra, y ejecuta KZ.BAS
l15008:	defw l15008_fin,15008		;cae4   15008
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;cae8   SETPAGE,0:
	defb 082h,049h,0efh,011h,0d9h,01ah,03ah	;caf0   FORI=0TO9:
	defb 0c6h,00ch,000h,070h,0f1h,049h,02ch,046h,028h,049h,029h,03ah	;caf7   VPOKE&H7000+I,F(I):
	defb 083h,03ah	;cb03   NEXT:
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;cb05   SETPAGE,0:
	defb 08ah,022h,06bh,07ah,02eh,062h,061h,073h,022h	;cb0d   RUN"kz.bas"
	defb 000h
l15008_fin:
; La biblioteca
l15010:	defw l15010_fin,15010		;cb17   15010
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;cb1b   SETPAGE3,3:
	defb 09fh,03ah	;cb24   CLS:
	defb 08dh,00eh,096h,03ch,03ah	;cb26   GOSUB15510:
	defb 08dh,00eh,0ach,008h,03ah	;cb2b   GOSUB2220:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;cb30   _FO(-1,1)
	defb 000h
l15010_fin:
; La enciende
l15020:	defw l15020_fin,15020		;cb3a   15020
	defb 08dh,00eh,034h,008h,03ah	;cb3e   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;cb43   _FI(-1,10)
	defb 000h
l15020_fin:

biblioteca_menu:
; Tres ordenes
l15100:	defw l15100_fin,15100		;cb4e   15100
	defb 020h,08dh,00eh,002h,008h,03ah	;cb52    GOSUB2050:
	defb 043h,04dh,0efh,014h	;cb58   CM=3
	defb 000h
l15100_fin:
; Lee los nombres
l15105:	defw l15105_fin,15105		;cb5d   15105
	defb 020h,08ch,00eh,006h,03bh,03ah	;cb61    RESTORE15110:
	defb 08dh,00eh,0dch,005h,03ah	;cb67   GOSUB1500:
	defb 089h,00eh,010h,03bh	;cb6c   GOTO15120
	defb 000h
l15105_fin:
; Mirar, coger, salir
l15110:	defw l15110_fin,15110		;cb71   15110
	defb 084h,020h,0f0h,0f9h,02ch,0e4h,0f9h,02ch,0e3h,0deh,0f9h	;cb75   DATA みる,とる,て゛る
	defb 000h
l15110_fin:
; A donde llevan
l15120:	defw l15120_fin,15120		;cb81   15120
	defb 095h,053h,043h,089h,00eh,01ah,03bh,02ch,00eh,074h,03bh,02ch,00eh,088h,03bh	;cb85   ONSCGOTO15130,15220,15240
	defb 000h
l15120_fin:
; Mirar
l15130:	defw l15130_fin,15130		;cb95   15130
	defb 03ah,08fh,0e6h	;cb99   '
	defb 000h
l15130_fin:
; El libro se ofrece si se ha cogido
l15140:	defw l15140_fin,15140		;cb9d   15140
	defb 020h,08bh,046h,028h,00fh,010h,029h,0efh,012h,0dah	;cba1    IFF(16)=1THEN
	defb 043h,04dh,0efh,014h	;cbab   CM=3
	defb 03ah,0a1h,043h,04dh,0efh,013h	;cbaf   ELSECM=2
	defb 000h
l15140_fin:
; Lee los nombres
l15150:	defw l15150_fin,15150		;cbb6   15150
	defb 020h,08ch,00eh,038h,03bh,03ah	;cbba    RESTORE15160:
	defb 08dh,00eh,0dch,005h,03ah	;cbc0   GOSUB1500:
	defb 089h,00eh,042h,03bh	;cbc5   GOTO15170
	defb 000h
l15150_fin:
; Alrededor, la estanteria, el libro
l15160:	defw l15160_fin,15160		;cbca   15160
	defb 084h,020h,091h,0e0h,0f8h,02ch,0eeh,0fdh,0e0h,0deh,0e5h,02ch,0eeh,0fdh	;cbce   DATA あたり,ほんた゛な,ほん
	defb 000h
l15160_fin:
;     Alrededor
;     La estanteria
; A donde llevan
l15170:	defw l15170_fin,15170		;cbdd   15170
	defb 095h,053h,043h,089h,00eh,04ch,03bh,02ch,00eh,056h,03bh,02ch,00eh,06ah,03bh	;cbe1   ONSCGOTO15180,15190,15210
	defb 000h
l15170_fin:
; Muchos libros
l15180:	defw l15180_fin,15180		;cbf1   15180
	defb 04dh,024h,0efh,022h,030h,0e0h,098h,09bh,0fdh,0e9h,055h,096h,0deh,091h,0f9h,0a1h,022h,03ah	;cbf5   M$="0たくさんのUか゛ある。":
	defb 08dh,00eh,0c8h,000h,03ah	;cc07   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;cc0c   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;cc11   GOSUB500:
	defb 089h,00eh,0fch,03ah	;cc16   GOTO15100
	defb 000h
l15180_fin:
;     Hay muchos libros.
; La estanteria
l15190:	defw l15190_fin,15190		;cc1b   15190
	defb 04dh,024h,0efh,022h,030h,055h,05bh,086h,020h,05ch,0e0h,0a1h,022h,03ah	;cc1f   M$="0U[を \た。":
	defb 08dh,00eh,0c8h,000h,03ah	;cc2d   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;cc32   W=200:
	defb 08dh,00eh,0f4h,001h	;cc37   GOSUB500
	defb 000h
l15190_fin:
;     Mire la estanteria.
; Despues de lo de la biblioteca, el libro ya no esta
l15195:	defw l15195_fin,15195		;cc3c   15195
	defb 08bh,046h,028h,016h,029h,0efh,012h,0dah	;cc40   IFF(5)=1THEN
	defb 04dh,024h,0efh,022h,030h,0e5h,092h,08fh,080h,032h,083h,05dh,05eh,05fh,084h,096h,0deh,020h,0e5h,092h,08fh,080h,022h,03ah	;cc48   M$="0ないっ♠2♦]^_○か゛ ないっ♠":
	defb 08dh,00eh,0c8h,000h,03ah	;cc60   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;cc65   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;cc6a   GOSUB500:
	defb 089h,00eh,0fch,03ah	;cc6f   GOTO15100
	defb 000h
l15195_fin:
;     No esta! "La leyenda del samurai" no esta!
; "La leyenda del samurai" llama la atencion. F(15) a 1
l15200:	defw l15200_fin,15200		;cc74   15200
	defb 08dh,00eh,0a0h,03ch,03ah	;cc78   GOSUB15520:
	defb 04dh,024h,0efh,022h,030h,083h,05dh,05eh,05fh,084h,020h,0e4h,092h,093h,055h,096h,0deh,020h,060h,0e6h,0e2h,098h,0a1h,022h	;cc7d   M$="0♦]^_○ というUか゛ `につく。":
	defb 03ah	;cc95
	defb 08dh,00eh,0c8h,000h,03ah	;cc96   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;cc9b   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;cca0   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;cca5   F(15)=1:
	defb 089h,00eh,0fch,03ah	;ccad   GOTO15100
	defb 000h
l15200_fin:
;     Me llama la atencion un libro: "La leyenda del samurai".
; Lo hojea: nada importante. En KZ.BAS, el mismo libro esta en blanco
l15210:	defw l15210_fin,15210		;ccb2   15210
	defb 04dh,024h,0efh,022h,030h,055h,086h,020h,0cah,0dfh,0d7h,0cah,0dfh,0d7h,0e4h,020h,0f2h,098h,08fh,0e3h,05ch,0e0h,0a1h,032h	;ccb6   M$="0Uを ハ゜ラハ゜ラと めくって\た。21たいしたことは、Wかれてないようた゛った。":
	defb 031h,0e0h,092h,09ch,0e0h,09ah,0e4h,0eah,0a4h,057h,096h,0fah,0e3h,0e5h,092h,0f6h,093h,0e0h,0deh,08fh,0e0h,0a1h,022h,03ah	;ccce
	defb 08dh,00eh,0c8h,000h,03ah	;cce6   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;cceb   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ccf0   GOSUB500:
	defb 089h,00eh,0fch,03ah	;ccf5   GOTO15100
	defb 000h
l15210_fin:
;     Hojee el libro. / No parecia decir nada importante.
; Lo coge. F(16) a 1
l15220:	defw l15220_fin,15220		;ccfa   15220
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,012h,0dah	;ccfe   IFF(15)=1THEN
	defb 04dh,024h,0efh,022h,030h,083h,05dh,05eh,05fh,084h,086h,020h,0e4h,08fh,0e0h,0a1h,022h,03ah	;cd07   M$="0♦]^_○を とった。":
	defb 08dh,00eh,0c8h,000h,03ah	;cd19   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;cd1e   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;cd23   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,012h,03ah	;cd28   F(16)=1:
	defb 089h,00eh,0fch,03ah	;cd30   GOTO15100
	defb 000h
l15220_fin:
;     Cogi "La leyenda del samurai".
; Aun no ha visto ninguno
l15230:	defw l15230_fin,15230		;cd35   15230
	defb 04dh,024h,0efh,022h,030h,0e4h,0deh,0e9h,055h,086h,020h,05ch,0f6h,093h,096h,082h,022h,03ah	;cd39   M$="0と゛のUを \ようか♣":
	defb 08dh,00eh,0c8h,000h,03ah	;cd4b   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;cd50   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;cd55   GOSUB500:
	defb 089h,00eh,0fch,03ah	;cd5a   GOTO15100
	defb 000h
l15230_fin:
;     Que libro miro?
; Al salir, lo deja en su sitio
l15240:	defw l15240_fin,15240		;cd5f   15240
	defb 08bh,046h,028h,00fh,010h,029h,0efh,012h,0dah	;cd63   IFF(16)=1THEN
	defb 04dh,024h,0efh,022h,030h,083h,05dh,05eh,05fh,084h,086h,020h,0f3h,0e4h,0deh,09ch,0e3h,095h,092h,0e0h,0a1h,022h,03ah	;cd6c   M$="0♦]^_○を もと゛しておいた。":
	defb 08dh,00eh,0c8h,000h,03ah	;cd83   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;cd88   W=200:
	defb 08dh,00eh,0f4h,001h	;cd8d   GOSUB500
	defb 000h
l15240_fin:
;     Deje "La leyenda del samurai" en su sitio.
; A la escuela
l15250:	defw l15250_fin,15250		;cd92   15250
	defb 08dh,00eh,002h,008h,03ah	;cd96   GOSUB2050:
	defb 08dh,00eh,0d0h,007h,03ah	;cd9b   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;cda0   GOSUB2110:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;cda5   SETPAGE,3:
	defb 09fh,03ah	;cdad   CLS:
	defb 0cfh,022h,061h,032h,02dh,031h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;cdaf   BLOAD"a2-1.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;cdbd   _BIRON(3,0,2,0):
	defb 089h,00eh,010h,027h	;cdcd   GOTO10000
	defb 000h
l15250_fin:
; Sus dibujos
l15500:	defw l15500_fin,15500		;cdd2   15500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;cdd6   '#a
	defb 000h
l15500_fin:

biblioteca_dibuja:
; La sala
l15510:	defw l15510_fin,15510		;cddc   15510
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,087h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh,020h	;cde0   COPY(64,0)-(135,63),2TO(32,32),3:
	defb 029h,02ch,014h,03ah	;cdf8
	defb 08eh	;cdfc   RETURN
	defb 000h
l15510_fin:

biblioteca_libro:
; El lomo del libro
l15520:	defw l15520_fin,15520		;cdfe   15520
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,01fh,02ch,00fh,067h,029h,02ch,013h,0d9h,028h,00fh,080h,02ch,00fh,030h	;ce02   COPY(0,64)-(31,103),2TO(128,48),3:
	defb 029h,02ch,014h,03ah	;ce1a
	defb 08eh	;ce1e   RETURN
	defb 000h
l15520_fin:

; No hay mas lineas
	defw 00000h		;ce20
