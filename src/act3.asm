; MEGAZ MONKEY DO - MSX2 (MONKEYDO, COMPILE, 1989) - ACT3.BAS: los edificios y la casa, 338 lineas
; El mismo programa, solo en texto: src/act3.bas. Generado por tools/programa.py con las notas de src/act3.notes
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
;   GX    columna del dibujo de la letra en la pagina 0
;   GY    su fila
;   HP    nada: aqui nadie la mira
;   I     cuentas; en los menus, 0 el teclado y 1 el mando
;   I$    el nombre de una opcion, segun se lee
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
;   X     cual de los tres dibujos toca
;   X2    el punto de la pantalla donde cae la letra
;   Y     hasta que fila del demonio se copia, para que no se salga del hueco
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
l600:	defw l600_fin,600		;8483   600   (nadie salta aqui)
	defb 03ah,08fh,0e6h,020h,053h,04fh,055h,04eh,044h,020h,043h,041h,04ch,04ch	;8487   ' SOUND CALL
	defb 000h
l600_fin:
; Apaga la que suena, espera a que se calle y corta
l610:	defw l610_fin,610		;8496   610   (nadie salta aqui)
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,028h,029h,03ah	;849a   _MGSND(4,&H80,40):
	defb 057h,0efh,01ch,0e8h,003h,03ah	;84ab   W=1000:
	defb 08dh,00eh,012h,002h,03ah	;84b1   GOSUB530:
	defb 05fh,043h,04ch,052h,053h,044h	;84b6   _CLRSD
	defb 000h
l610_fin:
; Con 0, silencio
l615:	defw l615_fin,615		;84bd   615   (nadie salta aqui)
	defb 08bh,053h,04eh,0efh,011h,0dah	;84c1   IFSN=0THEN
	defb 08eh	;84c7   RETURN
	defb 000h
l615_fin:
; La nueva
l630:	defw l630_fin,630		;84c9   630   (nadie salta aqui)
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
	defb 020h,0cfh,022h,041h,032h,02eh,050h,04ch,04ch,022h,03ah	;8828    BLOAD"A2.PLL":
	defb 08dh,00eh,0b6h,008h	;8833   GOSUB2230
	defb 000h
l1052_fin:
; Los kanji de la calle
l1054:	defw l1054_fin,1054		;8838   1054
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;883c   SETPAGE,3:
	defb 0cfh,022h,062h,06ch,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;8844   BLOAD"bl-f.dat",S:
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
; Los avisos, a cero, salvo los dos ultimos
l1115:	defw l1115_fin,1115		;8883   1115
	defb 082h,049h,0efh,011h,0d9h,00fh,012h,03ah	;8887   FORI=0TO18:
	defb 046h,028h,049h,029h,0efh,011h,03ah	;888f   F(I)=0:
	defb 083h	;8896   NEXT
	defb 000h
l1115_fin:
; Todas las variables nombradas de antemano: el BASIC las encuentra antes
l1120:	defw l1120_fin,1120		;8898   1120
	defb 043h,04dh,0efh,011h,03ah	;889c   CM=0:
	defb 043h,058h,0efh,012h,03ah	;88a1   CX=1:
	defb 043h,059h,0efh,012h,03ah	;88a6   CY=1:
	defb 053h,043h,0efh,011h,03ah	;88ab   SC=0:
	defb 043h,030h,0efh,012h,03ah	;88b0   C0=1:
	defb 043h,031h,0efh,012h,03ah	;88b5   C1=1:
	defb 046h,028h,011h,029h,0efh,016h,03ah	;88ba   F(0)=5:
	defb 057h,0efh,011h,03ah	;88c1   W=0:
	defb 057h,031h,0efh,011h,03ah	;88c5   W1=0:
	defb 053h,04eh,0efh,011h,03ah	;88ca   SN=0:
	defb 053h,049h,0efh,011h,03ah	;88cf   SI=0:
	defb 04dh,04dh,0efh,011h,03ah	;88d4   MM=0:
	defb 04dh,043h,0efh,011h	;88d9   MC=0
	defb 000h
l1120_fin:
; Las del texto, igual
l1125:	defw l1125_fin,1125		;88de   1125
	defb 04dh,058h,0efh,011h,03ah	;88e2   MX=0:
	defb 04dh,059h,0efh,011h,03ah	;88e7   MY=0:
	defb 047h,058h,0efh,011h,03ah	;88ec   GX=0:
	defb 047h,059h,0efh,011h,03ah	;88f1   GY=0:
	defb 058h,032h,0efh,011h,03ah	;88f6   X2=0:
	defb 059h,032h,0efh,011h,03ah	;88fb   Y2=0:
	defb 048h,050h,0efh,016h	;8900   HP=5
	defb 000h
l1125_fin:
; R#8 sin el bit 5: el color 0 vuelve a ser transparente. En los listados VDP(9) es el registro 8
l1130:	defw l1130_fin,1130		;8905   1130
	defb 0c8h,028h,01ah,029h,0efh,0c8h,028h,01ah,029h,0f6h,00ch,0dfh,000h	;8909   VDP(9)=VDP(9)AND&HDF
	defb 000h
l1130_fin:
; Y con el bit 1: sin sprites, que aqui no se usan; el VDP copia mas deprisa
l1140:	defw l1140_fin,1140		;8917   1140
	defb 0c8h,028h,01ah,029h,0efh,0c8h,028h,01ah,029h,0f7h,00ch,002h,000h	;891b   VDP(9)=VDP(9)OR&H2
	defb 000h
l1140_fin:
; A la primera escena
l1150:	defw l1150_fin,1150		;8929   1150
	defb 089h,00eh,064h,000h	;892d   GOTO100
	defb 000h
l1150_fin:


; ===== EL MENU DE ORDENES =====

menu:
; Ensenia CM ordenes, leidas de los DATA que se hayan elegido con RESTORE, y devuelve en SC la escogida
l1500:	defw l1500_fin,1500		;8932   1500
	defb 03ah,08fh,0e6h,020h,043h,04fh,04dh,020h,0c3h,0b2h,0b7h,0deh	;8936   ' COM テイキ゛
	defb 000h
l1500_fin:
;     Definir las ordenes
; Lee los nombres
l1510:	defw l1510_fin,1510		;8943   1510
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;8947   FORI=1TOCM:
	defb 087h,049h,024h,03ah	;894f   READI$:
	defb 043h,04dh,024h,028h,049h,029h,0efh,049h,024h,03ah	;8953   CM$(I)=I$:
	defb 083h	;895d   NEXT
	defb 000h
l1510_fin:
; Se monta en la pagina 0, que no se ve; marcada, la primera
l1520:	defw l1520_fin,1520		;895f   1520
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;8963   SETPAGE,0:
	defb 043h,031h,0efh,012h,03ah	;896b   C1=1:
	defb 043h,030h,0efh,012h	;8970   C0=1
	defb 000h
l1520_fin:
; Un renglon vacio de ventana por cada orden
l1530:	defw l1530_fin,1530		;8975   1530
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;8979   FORI=1TOCM:
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,0d9h,028h,011h,02ch,049h,0f3h,019h	;8981   COPY(0,96)-(95,103),0TO(0,I*8+112),0:
	defb 0f1h,00fh,070h,029h,02ch,011h,03ah	;8999
	defb 083h	;89a0   NEXT
	defb 000h
l1530_fin:
; Y el borde de abajo
l1535:	defw l1535_fin,1535		;89a2   1535
	defb 0d6h,028h,011h,02ch,00fh,068h,029h,0f2h,028h,00fh,05fh,02ch,00fh,06fh,029h,02ch,011h,0d9h,028h,011h,02ch,043h,04dh,0f3h	;89a6   COPY(0,104)-(95,111),0TO(0,CM*8+120),0
	defb 019h,0f1h,00fh,078h,029h,02ch,011h	;89be
	defb 000h
l1535_fin:
; Los nombres, con las letras del propio ordenador
l1540:	defw l1540_fin,1540		;89c6   1540
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;89ca   FORI=1TOCM:
	defb 0c2h,028h,019h,02ch,049h,0f3h,019h,0f1h,00fh,070h,029h,03ah	;89d2   PSET(8,I*8+112):
	defb 091h,023h,012h,02ch,043h,04dh,024h,028h,049h,029h,03ah	;89de   PRINT#1,CM$(I):
	defb 083h,03ah	;89e9   NEXT:
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;89eb   SETPAGE,3
	defb 000h
l1540_fin:
; Guarda lo que la ventana va a tapar
l1550:	defw l1550_fin,1550		;89f3   1550
	defb 0d6h,028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h,019h,0f1h,00fh,05fh,02ch,043h,059h	;89f7   COPY(CX*8,CY*8)-(CX*8+95,CY*8+CM*8+15),3TO(96,112),0
	defb 0f3h,019h,0f1h,043h,04dh,0f3h,019h,0f1h,00fh,00fh,029h,02ch,014h,0d9h,028h,00fh,060h,02ch,00fh,070h,029h,02ch,011h	;8a0f
	defb 000h
l1550_fin:
; Y la pone encima
l1560:	defw l1560_fin,1560		;8a27   1560
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,05fh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h,028h	;8a2b   COPY(0,112)-(95,CM*8+127),0TO(CX*8,CY*8),3,TPSET
	defb 043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,02ch,054h,0c2h	;8a43
	defb 000h
l1560_fin:
; Marca la orden cambiando sus colores con XOR
l1570:	defw l1570_fin,1570		;8a53   1570
	defb 0afh,028h,043h,058h,0f3h,019h,0f1h,019h,02ch,043h,059h,0f3h,019h,0f1h,043h,031h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h	;8a57   LINE(CX*8+8,CY*8+C1*8)-(CX*8+87,CY*8+C1*8+7),5,BF,XOR
	defb 019h,0f1h,00fh,057h,02ch,043h,059h,0f3h,019h,0f1h,043h,031h,0f3h,019h,0f1h,018h,029h,02ch,016h,02ch,042h,046h,02ch,0f8h	;8a6f
	defb 000h
l1570_fin:
; Con las mayusculas puestas, a mover la ventana
l1575:	defw l1575_fin,1575		;8a88   1575
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,012h,0dah	;8a8c   IFPEEK(&HFCAB)=1THEN
	defb 00eh,084h,003h	;8a97   900
	defb 000h
l1575_fin:
; Primero el teclado
l1580:	defw l1580_fin,1580		;8a9b   1580
	defb 043h,030h,0efh,043h,031h,03ah	;8a9f   C0=C1:
	defb 049h,0efh,011h	;8aa5   I=0
	defb 000h
l1580_fin:
; Cursores o palanca
l1582:	defw l1582_fin,1582		;8aa9   1582
	defb 053h,030h,0efh,0ffh,0a2h,028h,049h,029h	;8aad   S0=STICK(I)
	defb 000h
l1582_fin:
; Las mayusculas, otra vez
l1585:	defw l1585_fin,1585		;8ab6   1585
	defb 08bh,020h,0ffh,097h,028h,00ch,0abh,0fch,029h,0f0h,0eeh,011h,0dah	;8aba   IF PEEK(&HFCAB)<>0THEN
	defb 00eh,084h,003h	;8ac7   900
	defb 000h
l1585_fin:
; Arriba
l1590:	defw l1590_fin,1590		;8acb   1590
	defb 08bh,053h,030h,0efh,012h,0dah	;8acf   IFS0=1THEN
	defb 043h,031h,0efh,043h,031h,0f2h,012h,03ah	;8ad5   C1=C1-1:
	defb 089h,00eh,05eh,006h	;8add   GOTO1630
	defb 000h
l1590_fin:
; Abajo
l1600:	defw l1600_fin,1600		;8ae2   1600
	defb 08bh,053h,030h,0efh,016h,0dah	;8ae6   IFS0=5THEN
	defb 043h,031h,0efh,043h,031h,0f1h,012h,03ah	;8aec   C1=C1+1:
	defb 089h,00eh,05eh,006h	;8af4   GOTO1630
	defb 000h
l1600_fin:
; La barra o el boton eligen
l1610:	defw l1610_fin,1610		;8af9   1610
	defb 08bh,0ffh,0a3h,028h,049h,029h,0dah	;8afd   IFSTRIG(I)THEN
	defb 053h,043h,0efh,043h,031h,03ah	;8b04   SC=C1:
	defb 089h,00eh,086h,006h	;8b0a   GOTO1670
	defb 000h
l1610_fin:
; Y luego el mando
l1615:	defw l1615_fin,1615		;8b0f   1615
	defb 049h,0efh,049h,0f1h,012h,03ah	;8b13   I=I+1:
	defb 08bh,049h,0eeh,012h,0dah	;8b19   IFI>1THEN
	defb 00eh,02ch,006h	;8b1e   1580
	defb 000h
l1615_fin:
; Sigue mirando
l1620:	defw l1620_fin,1620		;8b22   1620
	defb 089h,00eh,02eh,006h	;8b26   GOTO1582
	defb 000h
l1620_fin:
; De la primera hacia arriba se pasa a la ultima
l1630:	defw l1630_fin,1630		;8b2b   1630
	defb 08bh,043h,031h,0f0h,012h,0dah	;8b2f   IFC1<1THEN
	defb 043h,031h,0efh,043h,04dh	;8b35   C1=CM
	defb 000h
l1630_fin:
; Y al reves
l1640:	defw l1640_fin,1640		;8b3b   1640
	defb 08bh,043h,031h,0eeh,043h,04dh,0dah	;8b3f   IFC1>CMTHEN
	defb 043h,031h,0efh,012h	;8b46   C1=1
	defb 000h
l1640_fin:
; Desmarca la de antes: el mismo XOR la deja como estaba
l1650:	defw l1650_fin,1650		;8b4b   1650
	defb 0afh,028h,043h,058h,0f3h,019h,0f1h,019h,02ch,043h,059h,0f3h,019h,0f1h,043h,030h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h	;8b4f   LINE(CX*8+8,CY*8+C0*8)-(CX*8+87,CY*8+C0*8+7),5,BF,XOR
	defb 019h,0f1h,00fh,057h,02ch,043h,059h,0f3h,019h,0f1h,043h,030h,0f3h,019h,0f1h,018h,029h,02ch,016h,02ch,042h,046h,02ch,0f8h	;8b67
	defb 000h
l1650_fin:
; Y marca la nueva
l1660:	defw l1660_fin,1660		;8b80   1660
	defb 089h,00eh,022h,006h	;8b84   GOTO1570
	defb 000h
l1660_fin:
; Elegida: devuelve el dibujo de debajo
l1670:	defw l1670_fin,1670		;8b89   1670
	defb 0d6h,028h,00fh,060h,02ch,00fh,070h,029h,0f2h,028h,00fh,0bfh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h	;8b8d   COPY(96,112)-(191,CM*8+127),0TO(CX*8,CY*8),3:
	defb 028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,03ah	;8ba5
	defb 08eh	;8bb3   RETURN
	defb 000h
l1670_fin:


; ===== BORRAR Y APAGAR =====

borra_escena:
; Quita la escena de izquierda a derecha, con un barrido
l2000:	defw l2000_fin,2000		;8bb5   2000
	defb 03ah,08fh,0e6h,020h,043h,04ch,053h	;8bb9   ' CLS
	defb 000h
l2000_fin:
; De 8 en 8 puntos
l2010:	defw l2010_fin,2010		;8bc1   2010
	defb 082h,049h,0efh,011h,0d9h,00fh,01eh	;8bc5   FORI=0TO30
	defb 000h
l2010_fin:
; Un bloque de fondo liso cada vez
l2020:	defw l2020_fin,2020		;8bcd   2020
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,011h,0d9h,028h,049h,0f3h,019h,02ch	;8bd1   COPY(192,96)-(255,207),0TO(I*8,16),3,TPSET
	defb 00fh,010h,029h,02ch,014h,02ch,054h,0c2h	;8be9
	defb 000h
l2020_fin:
; Hasta el borde
l2030:	defw l2030_fin,2030		;8bf2   2030
	defb 083h,03ah	;8bf6   NEXT:
	defb 08eh	;8bf8   RETURN
	defb 000h
l2030_fin:

borra_escena_ya:
; Quita la escena de golpe
l2040:	defw l2040_fin,2040		;8bfa   2040
	defb 0afh,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,00fh,07fh,029h,02ch,011h,02ch,042h,046h,03ah	;8bfe   LINE(16,16)-(239,127),0,BF:
	defb 08eh	;8c14   RETURN
	defb 000h
l2040_fin:

borra_texto:
; Limpia los tres renglones
l2050:	defw l2050_fin,2050		;8c16   2050
	defb 0afh,028h,00fh,018h,02ch,00fh,088h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;8c1a   LINE(24,136)-(231,191),0,BF:
	defb 08eh	;8c30   RETURN
	defb 000h
l2050_fin:

enciende_pantalla:
; Un ratito y enciende la pantalla
l2100:	defw l2100_fin,2100		;8c32   2100
	defb 057h,0efh,00fh,0c8h,03ah	;8c36   W=200:
	defb 08dh,00eh,012h,002h,03ah	;8c3b   GOSUB530:
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f7h,00ch,040h,000h,03ah	;8c40   VDP(1)=VDP(1)OR&H40:
	defb 08eh	;8c4e   RETURN
	defb 000h
l2100_fin:

apaga_pantalla:
; La apaga: asi no se ve como se dibuja la siguiente
l2110:	defw l2110_fin,2110		;8c50   2110
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f6h,00ch,0bfh,000h,03ah	;8c54   VDP(1)=VDP(1)AND&HBF:
	defb 08eh	;8c62   RETURN
	defb 000h
l2110_fin:


; ===== LOS COLORES =====
; Los juegos de colores, 32 bytes cada uno, que se leyeron del disco
l2200:	defw l2200_fin,2200		;8c64   2200   (nadie salta aqui)
	defb 03ah,08fh,0e6h,050h,04ch,045h,054h	;8c68   'PLET
	defb 000h
l2200_fin:

colores_1:
; Pone el primero donde los busca el BASIC, en 0x7680 de la VRAM, y COLOR=RESTORE los manda al VDP
l2210:	defw l2210_fin,2210		;8c70   2210
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8c74   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,000h,0d6h,0f1h,049h,029h,03ah	;8c7c   VPOKE&H7680+I,PEEK(&HD600+I):
	defb 083h,03ah	;8c8d   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8c8f   COLOR=RESTORE:
	defb 08eh	;8c93   RETURN
	defb 000h
l2210_fin:

colores_2:
; El segundo: casi toda la aventura
l2220:	defw l2220_fin,2220		;8c95   2220   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8c99   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,020h,0d6h,0f1h,049h,029h,03ah	;8ca1   VPOKE&H7680+I,PEEK(&HD620+I):
	defb 083h,03ah	;8cb2   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8cb4   COLOR=RESTORE:
	defb 08eh	;8cb8   RETURN
	defb 000h
l2220_fin:

colores_3:
; El tercero
l2230:	defw l2230_fin,2230		;8cba   2230
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8cbe   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,040h,0d6h,0f1h,049h,029h,03ah	;8cc6   VPOKE&H7680+I,PEEK(&HD640+I):
	defb 083h,03ah	;8cd7   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8cd9   COLOR=RESTORE:
	defb 08eh	;8cdd   RETURN
	defb 000h
l2230_fin:

colores_4:
; El cuarto
l2240:	defw l2240_fin,2240		;8cdf   2240   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8ce3   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,060h,0d6h,0f1h,049h,029h,03ah	;8ceb   VPOKE&H7680+I,PEEK(&HD660+I):
	defb 083h,03ah	;8cfc   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8cfe   COLOR=RESTORE:
	defb 08eh	;8d02   RETURN
	defb 000h
l2240_fin:

colores_5:
; El quinto
l2250:	defw l2250_fin,2250		;8d04   2250   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d08   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,080h,0d6h,0f1h,049h,029h,03ah	;8d10   VPOKE&H7680+I,PEEK(&HD680+I):
	defb 083h,03ah	;8d21   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d23   COLOR=RESTORE:
	defb 08eh	;8d27   RETURN
	defb 000h
l2250_fin:

colores_6:
; El sexto
l2260:	defw l2260_fin,2260		;8d29   2260   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d2d   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0a0h,0d6h,0f1h,049h,029h,03ah	;8d35   VPOKE&H7680+I,PEEK(&HD6A0+I):
	defb 083h,03ah	;8d46   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d48   COLOR=RESTORE:
	defb 08eh	;8d4c   RETURN
	defb 000h
l2260_fin:

colores_7:
; El septimo
l2270:	defw l2270_fin,2270		;8d4e   2270
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d52   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0c0h,0d6h,0f1h,049h,029h,03ah	;8d5a   VPOKE&H7680+I,PEEK(&HD6C0+I):
	defb 083h,03ah	;8d6b   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d6d   COLOR=RESTORE:
	defb 08eh	;8d71   RETURN
	defb 000h
l2270_fin:

colores_8:
; El octavo
l2280:	defw l2280_fin,2280		;8d73   2280   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d77   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0e0h,0d6h,0f1h,049h,029h,03ah	;8d7f   VPOKE&H7680+I,PEEK(&HD6E0+I):
	defb 083h,03ah	;8d90   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d92   COLOR=RESTORE:
	defb 08eh	;8d96   RETURN
	defb 000h
l2280_fin:


; ===== LOS DIBUJOS Y LAS VOCES =====
; El ninio, el monstruo y los edificios
l4000:	defw l4000_fin,4000		;8d98   4000
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8d9c   SETPAGE,3:
	defb 09fh,03ah	;8da4   CLS:
	defb 0cfh,022h,061h,033h,02dh,032h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;8da6   BLOAD"a3-2.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;8db4   _BIRON(3,0,1,0)
	defb 000h
l4000_fin:
; Los ojos y los rayos
l4010:	defw l4010_fin,4010		;8dc4   4010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8dc8   SETPAGE,3:
	defb 09fh,03ah	;8dd0   CLS:
	defb 0cfh,022h,061h,033h,02dh,033h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;8dd2   BLOAD"a3-3.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;8de0   _BIRON(3,0,2,0)
	defb 000h
l4010_fin:
; La explosion no cabe en la memoria con lo otro: se carga y se guarda por debajo de la parte visible de la VRAM
l4015:	defw l4015_fin,4015		;8df0   4015
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8df4   SETPAGE,3:
	defb 09fh,03ah	;8dfc   CLS:
	defb 0cfh,022h,062h,061h,06bh,075h,068h,061h,074h,075h,02eh,070h,063h,06dh,022h,02ch,053h,03ah	;8dfe   BLOAD"bakuhatu.pcm",S:
	defb 05fh,04bh,049h,04eh,047h,028h,011h,029h	;8e10   _KING(0)
	defb 000h
l4015_fin:
; Y el grito, que se queda en la memoria
l4020:	defw l4020_fin,4020		;8e19   4020
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8e1d   SETPAGE,3:
	defb 09fh,03ah	;8e25   CLS:
	defb 0cfh,022h,06bh,069h,065h,074h,079h,061h,065h,02eh,070h,063h,06dh,022h,02ch,053h,03ah	;8e27   BLOAD"kietyae.pcm",S:
	defb 05fh,04bh,049h,04eh,047h,028h,013h,029h	;8e38   _KING(2)
	defb 000h
l4020_fin:


; ===== 1. EL NINO =====

calle:
; F(15) y F(16), a cero
l5000:	defw l5000_fin,5000		;8e41   5000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;8e45   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;8e4d   F(16)=0:
	defb 046h,028h,011h,029h,0efh,012h,03ah	;8e55   F(0)=1:
	defb 03ah,08fh,0e6h,023h,031h	;8e5c   '#1
	defb 000h
l5000_fin:
; El edificio de la izquierda
l5030:	defw l5030_fin,5030		;8e62   5030
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;8e66   SETPAGE3,3:
	defb 09fh,03ah	;8e6f   CLS:
	defb 08dh,00eh,086h,015h,03ah	;8e71   GOSUB5510:
	defb 08dh,00eh,0a2h,008h,03ah	;8e76   GOSUB2210:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;8e7b   _FO(-1,1)
	defb 000h
l5030_fin:
; Lo enciende
l5040:	defw l5040_fin,5040		;8e85   5040
	defb 08dh,00eh,034h,008h,03ah	;8e89   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00fh,029h	;8e8e   _FI(-1,15)
	defb 000h
l5040_fin:

calle_menu:
; Mirar o moverse
l5100:	defw l5100_fin,5100		;8e99   5100
	defb 020h,08dh,00eh,002h,008h,03ah	;8e9d    GOSUB2050:
	defb 043h,04dh,0efh,013h,03ah	;8ea3   CM=2:
	defb 08ch,00eh,0f6h,013h,03ah	;8ea8   RESTORE5110:
	defb 08dh,00eh,0dch,005h,03ah	;8ead   GOSUB1500:
	defb 089h,00eh,000h,014h	;8eb2   GOTO5120
	defb 000h
l5100_fin:
; Sus nombres
l5110:	defw l5110_fin,5110		;8eb7   5110
	defb 084h,020h,0f0h,0f9h,02ch,092h,0e4h,0deh,093h,09dh,0f9h	;8ebb   DATA みる,いと゛うする
	defb 000h
l5110_fin:
;     Moverse
; A donde llevan
l5120:	defw l5120_fin,5120		;8ec7   5120
	defb 095h,053h,043h,089h,00eh,00ah,014h,02ch,00eh,032h,014h	;8ecb   ONSCGOTO5130,5170
	defb 000h
l5120_fin:
; El de la derecha
l5130:	defw l5130_fin,5130		;8ed7   5130
	defb 08dh,00eh,090h,015h,03ah	;8edb   GOSUB5520:
	defb 04dh,024h,0efh,022h,030h,04ah,04bh,0e6h,020h,04ch,04dh,0cbh,0deh,0d9h,096h,0deh,020h,0e0h,08fh,0e3h,092h,0f9h,0a1h,022h	;8ee0   M$="0JKに LMヒ゛ルか゛ たっている。":
	defb 03ah	;8ef8
	defb 08dh,00eh,0c8h,000h,03ah	;8ef9   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8efe   W=200:
	defb 08dh,00eh,0f4h,001h	;8f03   GOSUB500
	defb 000h
l5130_fin:
;     A izquierda y derecha hay rascacielos.
; "Tu eres el del parque"
l5140:	defw l5140_fin,5140		;8f08   5140
	defb 08dh,00eh,0aeh,015h,03ah	;8f0c   GOSUB5550:
	defb 04dh,024h,0efh,022h,030h,0a2h,091h,08fh,080h,032h,095h,0efh,094h,0eah,020h,054h,055h,0e6h,092h,0e0h,0a5h,0a5h,0a5h,0a3h	;8f11   M$="0「あっ♠2おまえは TUにいた・・・」":
	defb 022h,03ah	;8f29
	defb 08dh,00eh,0c8h,000h,03ah	;8f2b   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8f30   W=200:
	defb 08dh,00eh,0f4h,001h	;8f35   GOSUB500
	defb 000h
l5140_fin:
;     "Ah! Tu eres el del parque..."
; "Pobre, vas a morir"
l5150:	defw l5150_fin,5150		;8f3a   5150
	defb 08dh,00eh,0aeh,015h,03ah	;8f3e   GOSUB5550:
	defb 04dh,024h,0efh,022h,030h,083h,096h,0fch,092h,09fh,093h,0e3h,0deh,09ch,08dh,096h,0deh,0a4h,059h,0fdh,0e3h,0deh,0f3h,0f7h	;8f43   M$="0♦かわいそうて゛しゅか゛、Yんて゛もらいましゅよ。○":
	defb 092h,0efh,09ch,08dh,0f6h,0a1h,084h,022h,03ah	;8f5b
	defb 08dh,00eh,0c8h,000h,03ah	;8f64   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8f69   W=200:
	defb 08dh,00eh,0f4h,001h	;8f6e   GOSUB500
	defb 000h
l5150_fin:
;     "Pobrezito, pero vaz a morir."
; Un grito grabado, mas lento de lo normal; el ninio desaparece y en su sitio crece un monstruo
l5160:	defw l5160_fin,5160		;8f73   5160
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,02ch,019h,029h,03ah	;8f77   _KING(0,0,8):
	defb 05fh,053h,04fh,055h,054h,028h,00ch,030h,000h,029h,03ah	;8f84   _SOUT(&H30):
	defb 08dh,00eh,0b8h,015h,03ah	;8f8f   GOSUB5560:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00bh,000h,02ch,011h,029h,03ah	;8f94   _SOUT(&HB,0):
	defb 08dh,00eh,0c2h,015h,03ah	;8fa1   GOSUB5570:
	defb 089h,00eh,070h,017h	;8fa6   GOTO6000
	defb 000h
l5160_fin:
; Moverse: hay algo ahi
l5170:	defw l5170_fin,5170		;8fab   5170
	defb 04dh,024h,0efh,022h,030h,0e5h,0e6h,096h,0a4h,092h,0f9h,09fh,0deh,0a5h,0a5h,0a5h,022h,03ah	;8faf   M$="0なにか、いるそ゛・・・":
	defb 08dh,00eh,0c8h,000h,03ah	;8fc1   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8fc6   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;8fcb   GOSUB500:
	defb 089h,00eh,0ech,013h	;8fd0   GOTO5100
	defb 000h
l5170_fin:
;     Hay algo ahi...
; Los dibujos de la calle
l5500:	defw l5500_fin,5500		;8fd5   5500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;8fd9   '#a
	defb 000h
l5500_fin:

calle_izquierda:
; El edificio de la izquierda
l5510:	defw l5510_fin,5510		;8fdf   5510
	defb 0d6h,028h,00fh,038h,02ch,00fh,040h,029h,0f2h,028h,00fh,04fh,02ch,00fh,087h,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh	;8fe3   COPY(56,64)-(79,135),1TO(32,16),3:
	defb 010h,029h,02ch,014h,03ah	;8ffb
	defb 0d6h,028h,011h,02ch,00fh,058h,029h,0f2h,028h,00fh,037h,02ch,00fh,06fh,029h,02ch,012h,0d9h,028h,00fh,010h,02ch,00fh,040h	;9000   COPY(0,88)-(55,111),1TO(16,64),3,TPSET:
	defb 029h,02ch,014h,02ch,054h,0c2h,03ah	;9018
	defb 08eh	;901f   RETURN
	defb 000h
l5510_fin:

calle_derecha:
; El de la derecha
l5520:	defw l5520_fin,5520		;9021   5520
	defb 0d6h,028h,00fh,038h,02ch,00fh,040h,029h,0f2h,028h,00fh,04fh,02ch,00fh,087h,029h,02ch,012h,0d9h,028h,00fh,0c8h,02ch,00fh	;9025   COPY(56,64)-(79,135),1TO(200,16),3:
	defb 010h,029h,02ch,014h,03ah	;903d
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,037h,02ch,00fh,057h,029h,02ch,012h,0d9h,028h,00fh,0b8h,02ch,00fh,040h	;9042   COPY(0,64)-(55,87),1TO(184,64),3,TPSET:
	defb 029h,02ch,014h,02ch,054h,0c2h,03ah	;905a
	defb 08eh	;9061   RETURN
	defb 000h
l5520_fin:

calle_hueco:
; Un hueco azul en la pagina 0
l5530:	defw l5530_fin,5530		;9063   5530
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;9067   SETPAGE,0:
	defb 0afh,028h,00fh,060h,02ch,00fh,060h,029h,0f2h,028h,00fh,0afh,02ch,00fh,0bfh,029h,02ch,013h,02ch,042h,046h,03ah	;906f   LINE(96,96)-(175,191),2,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9085   SETPAGE,3:
	defb 08eh	;908d   RETURN
	defb 000h
l5530_fin:

calle_copia:
; El hueco, a la pantalla
l5540:	defw l5540_fin,5540		;908f   5540
	defb 0d6h,028h,00fh,060h,02ch,00fh,060h,029h,0f2h,028h,00fh,0afh,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,058h,02ch,00fh	;9093   COPY(96,96)-(175,191),0TO(88,32),3:
	defb 020h,029h,02ch,014h,03ah	;90ab
	defb 08eh	;90b0   RETURN
	defb 000h
l5540_fin:

calle_nino:
; El ninio
l5550:	defw l5550_fin,5550		;90b2   5550
	defb 08dh,00eh,09ah,015h,03ah	;90b6   GOSUB5530:
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,05fh,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,078h,02ch,00fh,080h	;90bb   COPY(64,0)-(95,63),1TO(120,128),0,TPSET:
	defb 029h,02ch,011h,02ch,054h,0c2h,03ah	;90d3
	defb 08dh,00eh,0a4h,015h,03ah	;90da   GOSUB5540:
	defb 08eh	;90df   RETURN
	defb 000h
l5550_fin:

calle_nino_va:
; Baja mientras se le quitan filas: desaparece por abajo
l5560:	defw l5560_fin,5560		;90e1   5560
	defb 082h,049h,0efh,011h,0d9h,00fh,040h,0dch,013h,03ah	;90e5   FORI=0TO64STEP2:
	defb 08dh,00eh,09ah,015h,03ah	;90ef   GOSUB5530:
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,01fh,02ch,00fh,03fh,0f2h,049h,029h,02ch,012h,0d9h,028h,00fh,078h,02ch,00fh	;90f4   COPY(0,0)-(31,63-I),1TO(120,128+I),0,TPSET:
	defb 080h,0f1h,049h,029h,02ch,011h,02ch,054h,0c2h,03ah	;910c
	defb 08dh,00eh,0a4h,015h,03ah	;9116   GOSUB5540:
	defb 083h,03ah	;911b   NEXT:
	defb 08eh	;911d   RETURN
	defb 000h
l5560_fin:

calle_monstruo_viene:
; El monstruo sube igual
l5570:	defw l5570_fin,5570		;911f   5570
	defb 082h,049h,0efh,011h,0d9h,00fh,05fh,0dch,015h,03ah	;9123   FORI=0TO95STEP4:
	defb 08dh,00eh,09ah,015h,03ah	;912d   GOSUB5530:
	defb 0d6h,028h,00fh,060h,02ch,011h,029h,0f2h,028h,00fh,0afh,02ch,049h,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,0bfh,0f2h	;9132   COPY(96,0)-(175,I),1TO(96,191-I),0,TPSET:
	defb 049h,029h,02ch,011h,02ch,054h,0c2h,03ah	;914a
	defb 08dh,00eh,0a4h,015h,03ah	;9152   GOSUB5540:
	defb 083h,03ah	;9157   NEXT:
	defb 08eh	;9159   RETURN
	defb 000h
l5570_fin:


; ===== 2. EL MONSTRUO =====

monstruo:
; F(15), cuantas veces se ha huido; F(16), si ya ha disparado aqui
l6000:	defw l6000_fin,6000		;915b   6000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;915f   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;9167   F(16)=0:
	defb 046h,028h,00fh,011h,029h,0efh,011h,03ah	;916f   F(17)=0:
	defb 03ah,08fh,0e6h,023h,032h	;9177   '#2
	defb 000h
l6000_fin:

monstruo_menu:
; Mirar, concentrarse, huir
l6100:	defw l6100_fin,6100		;917d   6100
	defb 020h,08dh,00eh,002h,008h,03ah	;9181    GOSUB2050:
	defb 043h,04dh,0efh,014h,03ah	;9187   CM=3:
	defb 08ch,00eh,0deh,017h,03ah	;918c   RESTORE6110:
	defb 08dh,00eh,0dch,005h,03ah	;9191   GOSUB1500:
	defb 089h,00eh,0e8h,017h	;9196   GOTO6120
	defb 000h
l6100_fin:
; Sus nombres
l6110:	defw l6110_fin,6110		;919b   6110
	defb 084h,020h,0f0h,0f9h,02ch,097h,086h,09ch,08dh,093h,0e1h,08dh,093h,09dh,0f9h,02ch,0e6h,099h,0deh,0f9h	;919f   DATA みる,きをしゅうちゅうする,にけ゛る
	defb 000h
l6110_fin:
;     Concentrarse
;     Huir
; A donde llevan
l6120:	defw l6120_fin,6120		;91b4   6120
	defb 095h,053h,043h,089h,00eh,0f2h,017h,02ch,00eh,024h,018h,02ch,00eh,006h,018h	;91b8   ONSCGOTO6130,6180,6150
	defb 000h
l6120_fin:
; Este ON no sirve: lleva a la linea de debajo
l6130:	defw l6130_fin,6130		;91c8   6130
	defb 020h,095h,046h,028h,00fh,00fh,029h,089h,00eh,0fch,017h	;91cc    ONF(15)GOTO6140
	defb 000h
l6130_fin:
; Los dos edificios; si ya ha disparado, "los edificios!"
l6140:	defw l6140_fin,6140		;91d8   6140
	defb 08bh,046h,028h,00fh,010h,029h,0efh,011h,0dah	;91dc   IFF(16)=0THEN
	defb 08dh,00eh,086h,015h,03ah	;91e5   GOSUB5510:
	defb 08dh,00eh,090h,015h	;91ea   GOSUB5520
	defb 03ah,0a1h,04dh,024h,0efh,022h,030h,0a2h,0cbh,0deh,0a4h,032h,0cbh,0deh,0d9h,096h,0deh,0a5h,0a5h,0a5h,0a3h,022h,03ah	;91ee   ELSEM$="0「ヒ゛、2ヒ゛ルか゛・・・」":
	defb 08dh,00eh,0c8h,000h,03ah	;9205   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;920a   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;920f   GOSUB500:
	defb 089h,00eh,0d4h,017h	;9214   GOTO6100
	defb 000h
l6140_fin:
;     "L-los edificios...!"
; A los lados, rascacielos
l6145:	defw l6145_fin,6145		;9219   6145
	defb 04dh,024h,0efh,022h,030h,04ah,04bh,0e6h,020h,04ch,04dh,0cbh,0deh,0d9h,096h,0deh,020h,0e0h,08fh,0e3h,092h,0f9h,0a1h,022h	;921d   M$="0JKに LMヒ゛ルか゛ たっている。":
	defb 03ah	;9235
	defb 08dh,00eh,0c8h,000h,03ah	;9236   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;923b   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9240   GOSUB500:
	defb 089h,00eh,0d4h,017h	;9245   GOTO6100
	defb 000h
l6145_fin:
;     A izquierda y derecha hay rascacielos.
; Tampoco sirve
l6150:	defw l6150_fin,6150		;924a   6150
	defb 020h,095h,046h,028h,00fh,00fh,029h,089h,00eh,010h,018h	;924e    ONF(15)GOTO6160
	defb 000h
l6150_fin:
; Huir hacia el norte. A la segunda, el sitio de los tres edificios
l6160:	defw l6160_fin,6160		;925a   6160
	defb 08dh,00eh,0d0h,007h,03ah	;925e   GOSUB2000:
	defb 04dh,024h,0efh,022h,030h,04fh,0edh,0f1h,099h,0e3h,020h,0eah,09ch,08fh,0e0h,0a1h,022h,03ah	;9263   M$="0Oへむけて はしった。":
	defb 08dh,00eh,0c8h,000h,03ah	;9275   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;927a   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;927f   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,046h,028h,00fh,00fh,029h,0f1h,012h,03ah	;9284   F(15)=F(15)+1:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;9292   F(16)=0:
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,013h,0dah	;929a   IFF(15)=2THEN
	defb 00eh,058h,01bh	;92a3   7000
	defb 03ah,0a1h,089h,00eh,0fch,017h	;92a6   ELSEGOTO6140
	defb 000h
l6160_fin:
;     Corri hacia el norte.
; Un callejon sin salida, que no llega a salir: no hay ningun salto que venga aqui
l6170:	defw l6170_fin,6170		;92ad   6170   (nadie salta aqui)
	defb 04dh,024h,0efh,022h,030h,098h,09fh,08fh,080h,032h,092h,097h,0e4h,0deh,0efh,0f8h,0e0h,0deh,080h,022h,03ah	;92b1   M$="0くそっ♠2いきと゛まりた゛♠":
	defb 08dh,00eh,0c8h,000h,03ah	;92c6   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;92cb   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;92d0   GOSUB500:
	defb 08dh,00eh,0d4h,017h	;92d5   GOSUB6100
	defb 000h
l6170_fin:
;     Mierda! No hay salida!
; Concentrarse: el monstruo sale y dispara; falla y derriba los edificios
l6180:	defw l6180_fin,6180		;92da   6180
	defb 020h,08bh,046h,028h,00fh,00fh,029h,0f0h,013h,0dah	;92de    IFF(15)<2THEN
	defb 08dh,00eh,06eh,019h,03ah	;92e8   GOSUB6510:
	defb 04dh,024h,0efh,022h,030h,083h,05bh,05ch,09bh,0efh,0e9h,020h,09ch,0f3h,0edh,0deh,0e6h,020h,0e5h,0f9h,0e9h,0e0h,0deh,08fh	;92ed   M$="0♦[\さまの しもへ゛に なるのた゛っ♠○":
	defb 080h,084h,022h,03ah	;9305
	defb 08dh,00eh,0c8h,000h,03ah	;9309   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;930e   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;9313   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;9318   GOSUB2050:
	defb 08bh,046h,028h,00fh,010h,029h,0efh,012h,0dah	;931d   IFF(16)=1THEN
	defb 00eh,0d4h,017h	;9326   6100
	defb 03ah,0a1h,08dh,00eh,078h,019h,03ah	;9329   ELSEGOSUB6520:
	defb 08dh,00eh,08ch,019h,03ah	;9330   GOSUB6540:
	defb 04dh,024h,0efh,022h,030h,083h,0e1h,08fh,0a4h,032h,0eah,09dh,0deh,0fah,0e0h,096h,084h,022h,03ah	;9335   M$="0♦ちっ、2はす゛れたか○":
	defb 08dh,00eh,0c8h,000h,03ah	;9348   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;934d   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;9352   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,012h,03ah	;9357   F(16)=1:
	defb 089h,00eh,0d4h,017h	;935f   GOTO6100
	defb 000h
l6180_fin:
;     "Vas a servir al dios maligno!"
;     "Tch, he fallado."
; Los dibujos del monstruo
l6500:	defw l6500_fin,6500		;9364   6500
	defb 03ah,08fh,0e6h,023h,061h	;9368   '#a
	defb 000h
l6500_fin:

monstruo_dibuja:
; Con los brazos levantados
l6510:	defw l6510_fin,6510		;936e   6510
	defb 08dh,00eh,09ah,015h,03ah	;9372   GOSUB5530:
	defb 0d6h,028h,00fh,060h,02ch,011h,029h,0f2h,028h,00fh,0afh,02ch,00fh,05fh,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,060h	;9377   COPY(96,0)-(175,95),1TO(96,96),0,TPSET:
	defb 029h,02ch,011h,02ch,054h,0c2h,03ah	;938f
	defb 08dh,00eh,0a4h,015h,03ah	;9396   GOSUB5540:
	defb 08eh	;939b   RETURN
	defb 000h
l6510_fin:

monstruo_dispara:
; Y disparando
l6520:	defw l6520_fin,6520		;939d   6520
	defb 08dh,00eh,09ah,015h,03ah	;93a1   GOSUB5530:
	defb 0d6h,028h,00fh,0b0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,05fh,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,060h	;93a6   COPY(176,0)-(255,95),1TO(96,96),0,TPSET:
	defb 029h,02ch,011h,02ch,054h,0c2h,03ah	;93be
	defb 08dh,00eh,0a4h,015h	;93c5   GOSUB5540
	defb 000h
l6520_fin:
; Un fogonazo
l6530:	defw l6530_fin,6530		;93ca   6530
	defb 0bdh,0efh,028h,012h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;93ce   COLOR=(1,7,7,7):
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;93da   _SOUT(&H27):
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;93e5   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;93ef   COLOR=(1,I,I,I):
	defb 083h,03ah	;93fb   NEXT:
	defb 08eh	;93fd   RETURN
	defb 000h
l6530_fin:

monstruo_derrumba:
; Los dos edificios se hunden en 64 pasos
l6540:	defw l6540_fin,6540		;93ff   6540
	defb 020h,058h,0efh,011h,03ah	;9403    X=0:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,033h,000h,029h,03ah	;9408   _SOUT(&H33):
	defb 082h,049h,0efh,011h,0d9h,00fh,03fh,03ah	;9413   FORI=0TO63:
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;941b   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,06fh,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;9423   LINE(0,120)-(111,191),0,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;9438   SETPAGE,3
	defb 000h
l6540_fin:
; El de la izquierda, con una nube de polvo de tres dibujos
l6550:	defw l6550_fin,6550		;9440   6550
	defb 0d6h,028h,00fh,038h,02ch,00fh,040h,029h,0f2h,028h,00fh,04fh,02ch,00fh,087h,0f2h,049h,029h,02ch,012h,0d9h,028h,00fh,010h	;9444   COPY(56,64)-(79,135-I),1TO(16,120+I),0:
	defb 02ch,00fh,078h,0f1h,049h,029h,02ch,011h,03ah	;945c
	defb 0d6h,028h,00fh,090h,02ch,058h,0f3h,00fh,018h,029h,0f2h,028h,00fh,0c7h,02ch,058h,0f3h,00fh,018h,0f1h,00fh,017h,029h,02ch	;9465   COPY(144,X*24)-(199,X*24+23),2TO(0,168),0,TPSET:
	defb 013h,0d9h,028h,011h,02ch,00fh,0a8h,029h,02ch,011h,02ch,054h,0c2h,03ah	;947d
	defb 058h,0efh,058h,0f1h,012h,03ah	;948b   X=X+1:
	defb 08bh,058h,0eeh,013h,0dah	;9491   IFX>2THEN
	defb 058h,0efh,011h	;9496   X=0
	defb 000h
l6550_fin:
; El de la derecha
l6560:	defw l6560_fin,6560		;949a   6560
	defb 0d6h,028h,00fh,038h,02ch,00fh,040h,029h,0f2h,028h,00fh,04fh,02ch,00fh,087h,0f2h,049h,029h,02ch,012h,0d9h,028h,00fh,048h	;949e   COPY(56,64)-(79,135-I),1TO(72,120+I),0:
	defb 02ch,00fh,078h,0f1h,049h,029h,02ch,011h,03ah	;94b6
	defb 0d6h,028h,00fh,090h,02ch,058h,0f3h,00fh,018h,029h,0f2h,028h,00fh,0c7h,02ch,058h,0f3h,00fh,018h,0f1h,00fh,017h,029h,02ch	;94bf   COPY(144,X*24)-(199,X*24+23),2TO(56,168),0,TPSET:
	defb 013h,0d9h,028h,00fh,038h,02ch,00fh,0a8h,029h,02ch,011h,02ch,054h,0c2h,03ah	;94d7
	defb 058h,0efh,058h,0f1h,012h,03ah	;94e6   X=X+1:
	defb 08bh,058h,0eeh,013h,0dah	;94ec   IFX>2THEN
	defb 058h,0efh,011h	;94f1   X=0
	defb 000h
l6560_fin:
; Los dos a la vez a la pantalla
l6570:	defw l6570_fin,6570		;94f5   6570
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,037h,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,010h,02ch,00fh,010h	;94f9   COPY(0,120)-(55,191),0TO(16,16),3:
	defb 029h,02ch,014h,03ah	;9511
	defb 0d6h,028h,00fh,038h,02ch,00fh,078h,029h,0f2h,028h,00fh,06fh,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,0b8h,02ch,00fh	;9515   COPY(56,120)-(111,191),0TO(184,16),3:
	defb 010h,029h,02ch,014h,03ah	;952d
	defb 083h,03ah	;9532   NEXT:
	defb 08eh	;9534   RETURN
	defb 000h
l6570_fin:


; ===== 3. LOS TRES EDIFICIOS =====

pilares:
; F(15), cuanto se ha entendido; 4, ya se puede usar la barrera
l7000:	defw l7000_fin,7000		;9536   7000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;953a   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;9542   F(16)=0:
	defb 046h,028h,00fh,011h,029h,0efh,011h,03ah	;954a   F(17)=0:
	defb 03ah,08fh,0e6h,023h,033h	;9552   '#3
	defb 000h
l7000_fin:
; Tres edificios: los tres pilares de los que hablo el samurai
l7010:	defw l7010_fin,7010		;9558   7010
	defb 08dh,00eh,086h,015h,03ah	;955c   GOSUB5510:
	defb 08dh,00eh,090h,015h,03ah	;9561   GOSUB5520:
	defb 08dh,00eh,056h,01dh	;9566   GOSUB7510
	defb 000h
l7010_fin:

pilares_menu:
; Mirar, concentrarse, huir
l7100:	defw l7100_fin,7100		;956b   7100
	defb 020h,08dh,00eh,002h,008h,03ah	;956f    GOSUB2050:
	defb 043h,04dh,0efh,014h,03ah	;9575   CM=3:
	defb 08ch,00eh,0c6h,01bh,03ah	;957a   RESTORE7110:
	defb 08dh,00eh,0dch,005h,03ah	;957f   GOSUB1500:
	defb 089h,00eh,0d0h,01bh	;9584   GOTO7120
	defb 000h
l7100_fin:
; Sus nombres
l7110:	defw l7110_fin,7110		;9589   7110
	defb 084h,020h,0f0h,0f9h,02ch,097h,086h,09ch,08dh,093h,0e1h,08dh,093h,09dh,0f9h,02ch,0e6h,099h,0deh,0f9h	;958d   DATA みる,きをしゅうちゅうする,にけ゛る
	defb 000h
l7110_fin:
;     Concentrarse
;     Huir
; A donde llevan
l7120:	defw l7120_fin,7120		;95a2   7120
	defb 095h,053h,043h,089h,00eh,0dah,01bh,02ch,00eh,016h,01ch,02ch,00eh,002h,01ch	;95a6   ONSCGOTO7130,7190,7170
	defb 000h
l7120_fin:
; Mirar, segun las veces
l7130:	defw l7130_fin,7130		;95b6   7130
	defb 020h,095h,046h,028h,00fh,00fh,029h,089h,00eh,0eeh,01bh,02ch,00eh,0f8h,01bh,02ch,00eh,00ch,01ch,02ch,00eh,00ch,01ch	;95ba    ONF(15)GOTO7150,7160,7180,7180
	defb 000h
l7130_fin:
; La primera: hay uno delante y dos a los lados
l7140:	defw l7140_fin,7140		;95d2   7140
	defb 04dh,024h,0efh,022h,030h,04ah,04bh,0e4h,020h,052h,053h,0e6h,020h,04ch,04dh,0cbh,0deh,0d9h,096h,0deh,020h,0e0h,08fh,0e3h	;95d6   M$="0JKと RSに LMヒ゛ルか゛ たっている。":
	defb 092h,0f9h,0a1h,022h,03ah	;95ee
	defb 08dh,00eh,0c8h,000h,03ah	;95f3   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;95f8   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;95fd   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;9602   F(15)=1:
	defb 089h,00eh,0bch,01bh	;960a   GOTO7100
	defb 000h
l7140_fin:
;     A izquierda, a derecha y delante hay rascacielos.
; La segunda: el monstruo ataca
l7150:	defw l7150_fin,7150		;960f   7150
	defb 08dh,00eh,0d0h,007h,03ah	;9613   GOSUB2000:
	defb 08dh,00eh,06eh,019h,03ah	;9618   GOSUB6510:
	defb 04dh,024h,0efh,022h,030h,083h,096h,0fdh,0e8h,0fdh,09ch,0fbh,080h,084h,022h,03ah	;961d   M$="0♦かんねんしろ♠○":
	defb 08dh,00eh,0c8h,000h,03ah	;962d   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9632   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9637   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,013h,03ah	;963c   F(15)=2:
	defb 089h,00eh,0bch,01bh	;9644   GOTO7100
	defb 000h
l7150_fin:
;     "Rindete!"
; La tercera: se acuerda. "Con tres pilares se puede levantar una barrera"
l7160:	defw l7160_fin,7160		;9649   7160
	defb 08dh,00eh,0d0h,007h,03ah	;964d   GOSUB2000:
	defb 08dh,00eh,086h,015h,03ah	;9652   GOSUB5510:
	defb 08dh,00eh,056h,01dh,03ah	;9657   GOSUB7510:
	defb 08dh,00eh,090h,015h,03ah	;965c   GOSUB5520:
	defb 04dh,024h,0efh,022h,030h,0bbh,0ddh,0ceh,0deh,0ddh,0c9h,020h,0cah,0bch,0d7h,0a5h,0a5h,0a5h,031h,032h,062h,063h,0a6h,020h	;9661   M$="0サンホ゛ンノ ハシラ・・・12bcヲ ハルコトカ゛ テ゛キル・・・":
	defb 0cah,0d9h,0bah,0c4h,0b6h,0deh,020h,0c3h,0deh,0b7h,0d9h,0a5h,0a5h,0a5h,022h,03ah	;9679
	defb 08dh,00eh,0c8h,000h,03ah	;9689   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;968e   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9693   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,014h,03ah	;9698   F(15)=3:
	defb 089h,00eh,0bch,01bh	;96a0   GOTO7100
	defb 000h
l7160_fin:
;     Tres pilares... / Se puede levantar una barrera...
; Huir: no hay salida. Llama al menu con GOSUB: si se sale de el por mirar, la llamada queda pendiente
l7170:	defw l7170_fin,7170		;96a5   7170
	defb 04dh,024h,0efh,022h,030h,098h,09fh,08fh,080h,032h,092h,097h,0e4h,0deh,0efh,0f8h,0e0h,0deh,080h,022h,03ah	;96a9   M$="0くそっ♠2いきと゛まりた゛♠":
	defb 08dh,00eh,0c8h,000h,03ah	;96be   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;96c3   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;96c8   GOSUB500:
	defb 08dh,00eh,0bch,01bh	;96cd   GOSUB7100
	defb 000h
l7170_fin:
;     Mierda! No hay salida!
; La cuarta: sus ojos van de un edificio a otro
l7180:	defw l7180_fin,7180		;96d2   7180
	defb 08bh,046h,028h,00fh,00fh,029h,0f0h,0efh,014h,0dah	;96d6   IFF(15)<=3THEN
	defb 08dh,00eh,060h,01dh	;96e0   GOSUB7520
	defb 000h
l7180_fin:
; "Es aqui!" F(15) a 4
l7185:	defw l7185_fin,7185		;96e5   7185
	defb 04dh,024h,0efh,022h,030h,0a2h,09fh,093h,096h,080h,032h,0fch,096h,08fh,0e0h,09fh,0deh,080h,031h,032h,09ah,09ah,096h,0deh	;96e9   M$="0「そうか♠2わかったそ゛♠12ここか゛ bcをはれるハ゛ショなんた゛♠」":
	defb 020h,062h,063h,086h,0eah,0fah,0f9h,0cah,0deh,0bch,0aeh,0e5h,0fdh,0e0h,0deh,080h,0a3h,022h,03ah	;9701
	defb 08dh,00eh,0c8h,000h,03ah	;9714   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9719   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;971e   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,015h,03ah	;9723   F(15)=4:
	defb 089h,00eh,0bch,01bh	;972b   GOTO7100
	defb 000h
l7185_fin:
;     "Eso es! Ya lo tengo! / Aqui es donde se puede levantar la barrera!"
; Concentrarse: hace falta haberlo entendido
l7190:	defw l7190_fin,7190		;9730   7190
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,015h,0dah	;9734   IFF(15)=4THEN
	defb 00eh,02ah,01ch	;973d   7210
	defb 000h
l7190_fin:
; Si no, no pasa nada
l7200:	defw l7200_fin,7200		;9741   7200
	defb 04dh,024h,0efh,022h,030h,0e0h,0deh,0f2h,0e0h,0deh,080h,032h,0e5h,0e6h,0f3h,020h,095h,09ah,0f7h,0e5h,092h,080h,022h,03ah	;9745   M$="0た゛めた゛♠2なにも おこらない♠":
	defb 08dh,00eh,0c8h,000h,03ah	;975d   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9762   W=200:
	defb 089h,00eh,0bch,01bh	;9767   GOTO7100
	defb 000h
l7200_fin:
;     Nada! No pasa nada!
; "Barrera de la bala maligna!"
l7210:	defw l7210_fin,7210		;976c   7210
	defb 08dh,00eh,0d0h,007h,03ah	;9770   GOSUB2000:
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,0c7h,02ch,00fh,09fh,029h,02ch,013h,0d9h,028h,00fh,038h,02ch,00fh	;9775   COPY(64,72)-(199,159),2TO(56,32),3:
	defb 020h,029h,02ch,014h,03ah	;978d
	defb 08dh,00eh,074h,01dh,03ah	;9792   GOSUB7540:
	defb 04dh,024h,0efh,022h,030h,0a2h,05bh,05fh,060h,061h,062h,063h,080h,0a3h,022h,03ah	;9797   M$="0「[_`abc♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;97a7   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;97ac   W=200:
	defb 08dh,00eh,0f4h,001h	;97b1   GOSUB500
	defb 000h
l7210_fin:
;     "Barrera que sella a los demonios!"
; Tres fogonazos, y a negro
l7220:	defw l7220_fin,7220		;97b6   7220
	defb 082h,04ah,0efh,011h,0d9h,013h,03ah	;97ba   FORJ=0TO2:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02eh,000h,029h,03ah	;97c1   _SOUT(&H2E):
	defb 082h,049h,0efh,011h,0d9h,018h,03ah	;97cc   FORI=0TO7:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;97d3   COLOR=(1,I,I,I):
	defb 083h,03ah	;97df   NEXT:
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;97e1   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;97eb   COLOR=(1,I,I,I):
	defb 083h,03ah	;97f7   NEXT:
	defb 083h,03ah	;97f9   NEXT:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;97fb   _FO(-1,5):
	defb 08dh,00eh,03eh,008h,03ah	;9805   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;980a   GOSUB2040:
	defb 08dh,00eh,002h,008h	;980f   GOSUB2050
	defb 000h
l7220_fin:
; El rayo cae sobre el monstruo; trae la explosion de la VRAM y la toca
l7230:	defw l7230_fin,7230		;9814   7230
	defb 0d6h,028h,011h,02ch,00fh,090h,029h,0f2h,028h,00fh,01fh,02ch,00fh,0b7h,029h,02ch,013h,0d9h,028h,00fh,070h,02ch,00fh,060h	;9818   COPY(0,144)-(31,183),2TO(112,96),3:
	defb 029h,02ch,014h,03ah	;9830
	defb 08dh,00eh,034h,008h,03ah	;9834   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;9839   _FI(-1,10):
	defb 0d6h,028h,00fh,020h,02ch,00fh,090h,029h,0f2h,028h,00fh,03fh,02ch,00fh,0b7h,029h,02ch,013h,0d9h,028h,00fh,070h,02ch,00fh	;9844   COPY(32,144)-(63,183),2TO(112,96),3:
	defb 060h,029h,02ch,014h,03ah	;985c
	defb 057h,0efh,00fh,064h,03ah	;9861   W=100:
	defb 08dh,00eh,012h,002h,03ah	;9866   GOSUB530:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;986b   _CLRSD:
	defb 05fh,04bh,049h,04eh,047h,028h,012h,029h,03ah	;9872   _KING(1):
	defb 0d6h,028h,00fh,0c8h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,077h,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh,020h	;987b   COPY(200,0)-(255,119),2TO(96,32):
	defb 029h,03ah	;9893
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;9895   _KING(0,0):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;98a0   _FO(-1,5):
	defb 08dh,00eh,03eh,008h,03ah	;98aa   GOSUB2110:
	defb 09fh,03ah	;98af   CLS:
	defb 0bdh,0efh,08ch,03ah	;98b1   COLOR=RESTORE:
	defb 08dh,00eh,034h,008h	;98b5   GOSUB2100
	defb 000h
l7230_fin:
; Los dos dibujos se turnan, y otra explosion
l7240:	defw l7240_fin,7240		;98ba   7240
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02fh,000h,029h,03ah	;98be   _SOUT(&H2F):
	defb 082h,049h,0efh,011h,0d9h,00fh,00bh,03ah	;98c9   FORI=0TO11:
	defb 0d6h,028h,011h,02ch,00fh,048h,029h,0f2h,028h,00fh,03fh,02ch,00fh,08fh,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh,020h	;98d1   COPY(0,72)-(63,143),2TO(96,32),3:
	defb 029h,02ch,014h,03ah	;98e9
	defb 0d6h,028h,00fh,050h,02ch,011h,029h,0f2h,028h,00fh,08fh,02ch,00fh,047h,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh,020h	;98ed   COPY(80,0)-(143,71),2TO(96,32),3:
	defb 029h,02ch,014h,03ah	;9905
	defb 083h,03ah	;9909   NEXT:
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;990b   _KING(0,0):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;9916   _FO(-1,5):
	defb 08dh,00eh,03eh,008h,03ah	;9920   GOSUB2110:
	defb 09fh,03ah	;9925   CLS:
	defb 08dh,00eh,034h,008h,03ah	;9927   GOSUB2100:
	defb 0bdh,0efh,08ch	;992c   COLOR=RESTORE
	defb 000h
l7240_fin:
; "He... ganado"
l7250:	defw l7250_fin,7250		;9930   7250
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,0c7h,02ch,00fh,09fh,029h,02ch,013h,0d9h,028h,00fh,038h,02ch,00fh	;9934   COPY(64,72)-(199,159),2TO(56,32),3:
	defb 020h,029h,02ch,014h,03ah	;994c
	defb 08dh,00eh,074h,01dh,03ah	;9951   GOSUB7540:
	defb 04dh,024h,0efh,022h,030h,0a2h,096h,0a4h,032h,096h,08fh,0e0h,0a5h,0a5h,0a5h,0a3h,022h,03ah	;9956   M$="0「か、2かった・・・」":
	defb 08dh,00eh,0c8h,000h,03ah	;9968   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;996d   W=200:
	defb 08dh,00eh,0f4h,001h	;9972   GOSUB500
	defb 000h
l7250_fin:
;     "He... he ganado..."
; "De donde ha salido esta espada?"
l7260:	defw l7260_fin,7260		;9977   7260
	defb 04dh,024h,0efh,022h,030h,0a2h,082h,032h,020h,0e5h,0a4h,032h,0e5h,0fdh,0e0h,0deh,080h,032h,09ah,0e9h,0b9h,0ddh,0eah,0a5h	;997b   M$="0「♣2 な、2なんた゛♠2このケンは・・・♣」":
	defb 0a5h,0a5h,082h,0a3h,022h,03ah	;9993
	defb 08dh,00eh,0c8h,000h,03ah	;9999   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;999e   W=200:
	defb 08dh,00eh,0f4h,001h	;99a3   GOSUB500
	defb 000h
l7260_fin:
;     "Eh? Q-que es esta espada?"
; "Yoshitaka, vuelve deprisa a casa"
l7270:	defw l7270_fin,7270		;99a8   7270
	defb 04dh,024h,0efh,022h,030h,083h,0d6h,0bch,0c0h,0b6h,0a5h,0a5h,0a5h,031h,032h,020h,0b2h,0bfh,0b2h,0c3h,0deh,020h,0b2h,0b4h	;99ac   M$="0♦ヨシタカ・・・12 イソイテ゛ イエニ モト゛ルノタ゛・・・・」":
	defb 0c6h,020h,0d3h,0c4h,0deh,0d9h,0c9h,0c0h,0deh,0a5h,0a5h,0a5h,0a5h,0a3h,022h,03ah	;99c4
	defb 08dh,00eh,0c8h,000h,03ah	;99d4   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;99d9   W=200:
	defb 08dh,00eh,0f4h,001h	;99de   GOSUB500
	defb 000h
l7270_fin:
;     "Yoshitaka... / Vuelve deprisa a casa..."
; Es la voz del samurai
l7280:	defw l7280_fin,7280		;99e3   7280
	defb 04dh,024h,0efh,022h,030h,0a2h,09fh,0e9h,09ah,094h,0eah,020h,032h,0bbh,0d1h,0d7h,0b2h,0a5h,0a5h,0a5h,031h,032h,092h,094h	;99e7   M$="0「そのこえは 2サムライ・・・12いえに なにか゛ おこったんた゛♠♣2まさか・・・」":
	defb 0e6h,020h,0e5h,0e6h,096h,0deh,020h,095h,09ah,08fh,0e0h,0fdh,0e0h,0deh,080h,082h,032h,0efh,09bh,096h,0a5h,0a5h,0a5h,0a3h	;99ff
	defb 022h,03ah	;9a17
	defb 08dh,00eh,0c8h,000h,03ah	;9a19   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9a1e   W=200:
	defb 08dh,00eh,0f4h,001h	;9a23   GOSUB500
	defb 000h
l7280_fin:
;     "Esa voz es la del samurai... / Ha pasado algo en casa? No sera..."
; A la casa
l7290:	defw l7290_fin,7290		;9a28   7290
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;9a2c   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;9a37   GOSUB2110:
	defb 09fh,03ah	;9a3c   CLS:
	defb 0bdh,0efh,08ch,03ah	;9a3e   COLOR=RESTORE:
	defb 089h,00eh,040h,01fh	;9a42   GOTO8000
	defb 000h
l7290_fin:
; Los dibujos de los pilares
l7500:	defw l7500_fin,7500		;9a47   7500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;9a4b   '#a
	defb 000h
l7500_fin:

pilares_centro:
; El edificio del medio
l7510:	defw l7510_fin,7510		;9a51   7510
	defb 0d6h,028h,00fh,038h,02ch,00fh,040h,029h,0f2h,028h,00fh,04fh,02ch,00fh,087h,029h,02ch,012h,0d9h,028h,00fh,074h,02ch,00fh	;9a55   COPY(56,64)-(79,135),1TO(116,16),3:
	defb 010h,029h,02ch,014h,03ah	;9a6d
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,037h,02ch,00fh,087h,029h,02ch,012h,0d9h,028h,00fh,064h,02ch,00fh,040h	;9a72   COPY(0,112)-(55,135),1TO(100,64),3,TPSET:
	defb 029h,02ch,014h,02ch,054h,0c2h,03ah	;9a8a
	defb 08eh	;9a91   RETURN
	defb 000h
l7510_fin:

pilares_ojos:
; Los ojos, de frente
l7520:	defw l7520_fin,7520		;9a93   7520
	defb 0d6h,028h,00fh,040h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,04ch,02ch,00fh	;9a97   COPY(64,160)-(167,191),2TO(76,48),3:
	defb 030h,029h,02ch,014h,03ah	;9aaf
	defb 057h,0efh,01ch,0f4h,001h,03ah	;9ab4   W=500:
	defb 08dh,00eh,012h,002h,03ah	;9aba   GOSUB530:
	defb 082h,049h,0efh,011h,0d9h,013h	;9abf   FORI=0TO2
	defb 000h
l7520_fin:
; Y mirando a los lados, tres veces
l7530:	defw l7530_fin,7530		;9ac6   7530
	defb 0d6h,028h,011h,02ch,049h,0f3h,00fh,018h,029h,0f2h,028h,00fh,027h,02ch,049h,0f3h,00fh,018h,0f1h,00fh,017h,029h,02ch,013h	;9aca   COPY(0,I*24)-(39,I*24+23),2TO(76,56),3:
	defb 0d9h,028h,00fh,04ch,02ch,00fh,038h,029h,02ch,014h,03ah	;9ae2
	defb 0d6h,028h,00fh,028h,02ch,049h,0f3h,00fh,018h,029h,0f2h,028h,00fh,04fh,02ch,049h,0f3h,00fh,018h,0f1h,00fh,017h,029h,02ch	;9aed   COPY(40,I*24)-(79,I*24+23),2TO(140,56),3:
	defb 013h,0d9h,028h,00fh,08ch,02ch,00fh,038h,029h,02ch,014h,03ah	;9b05
	defb 057h,0efh,01ch,0f4h,001h,03ah	;9b11   W=500:
	defb 08dh,00eh,012h,002h,03ah	;9b17   GOSUB530:
	defb 083h,03ah	;9b1c   NEXT:
	defb 08eh	;9b1e   RETURN
	defb 000h
l7530_fin:

pilares_espada:
; El con la espada
l7540:	defw l7540_fin,7540		;9b20   7540
	defb 0d6h,028h,00fh,050h,02ch,00fh,060h,029h,0f2h,028h,00fh,087h,02ch,00fh,0b7h,029h,02ch,012h,0d9h,028h,00fh,038h,02ch,00fh	;9b24   COPY(80,96)-(135,183),1TO(56,32),3,TPSET:
	defb 020h,029h,02ch,014h,02ch,054h,0c2h,03ah	;9b3c
	defb 08eh	;9b44   RETURN
	defb 000h
l7540_fin:


; ===== 4. LA CALLE DE SU CASA =====

casa:
; El con la espada
l8000:	defw l8000_fin,8000		;9b46   8000
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9b4a   SETPAGE,3:
	defb 09fh,03ah	;9b52   CLS:
	defb 0cfh,022h,061h,033h,02dh,031h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;9b54   BLOAD"a3-1.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;9b62   _BIRON(3,0,1,0)
	defb 000h
l8000_fin:
; La casa y los demonios
l8010:	defw l8010_fin,8010		;9b72   8010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9b76   SETPAGE,3:
	defb 09fh,03ah	;9b7e   CLS:
	defb 0cfh,022h,061h,033h,02dh,034h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;9b80   BLOAD"a3-4.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;9b8e   _BIRON(3,0,2,0)
	defb 000h
l8010_fin:
; Los kanji de la casa
l8015:	defw l8015_fin,8015		;9b9e   8015
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9ba2   SETPAGE,3:
	defb 09fh,03ah	;9baa   CLS:
	defb 0cfh,022h,069h,065h,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;9bac   BLOAD"ie-f.dat",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh	;9bba   _KORON
	defb 000h
l8015_fin:
; El ruido de los demonios
l8020:	defw l8020_fin,8020		;9bc1   8020
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9bc5   SETPAGE,3:
	defb 09fh,03ah	;9bcd   CLS:
	defb 0cfh,022h,06dh,06fh,073h,075h,072h,061h,02eh,070h,063h,06dh,022h,02ch,053h,03ah	;9bcf   BLOAD"mosura.pcm",S:
	defb 05fh,04bh,049h,04eh,047h,028h,013h,029h	;9bdf   _KING(2)
	defb 000h
l8020_fin:
; F(15), si se ha concentrado
l8030:	defw l8030_fin,8030		;9be8   8030
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;9bec   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;9bf4   F(16)=0:
	defb 046h,028h,011h,029h,0efh,012h,03ah	;9bfc   F(0)=1:
	defb 03ah,08fh,0e6h,023h,031h	;9c03   '#1
	defb 000h
l8030_fin:
; La casa
l8040:	defw l8040_fin,8040		;9c09   8040
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;9c0d   SETPAGE3,3:
	defb 09fh,03ah	;9c16   CLS:
	defb 08dh,00eh,03eh,021h,03ah	;9c18   GOSUB8510:
	defb 08dh,00eh,0a2h,008h,03ah	;9c1d   GOSUB2210:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;9c22   _FO(-1,1)
	defb 000h
l8040_fin:
; La enciende
l8050:	defw l8050_fin,8050		;9c2c   8050
	defb 08dh,00eh,034h,008h,03ah	;9c30   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00fh,029h	;9c35   _FI(-1,15)
	defb 000h
l8050_fin:

casa_menu:
; Mirar o moverse
l8100:	defw l8100_fin,8100		;9c40   8100
	defb 020h,08dh,00eh,002h,008h,03ah	;9c44    GOSUB2050:
	defb 043h,04dh,0efh,013h,03ah	;9c4a   CM=2:
	defb 08ch,00eh,0aeh,01fh,03ah	;9c4f   RESTORE8110:
	defb 08dh,00eh,0dch,005h,03ah	;9c54   GOSUB1500:
	defb 089h,00eh,0b8h,01fh	;9c59   GOTO8120
	defb 000h
l8100_fin:
; Sus nombres
l8110:	defw l8110_fin,8110		;9c5e   8110
	defb 084h,020h,0f0h,0f9h,02ch,092h,0e4h,0deh,093h,09dh,0f9h	;9c62   DATA みる,いと゛うする
	defb 000h
l8110_fin:
;     Moverse
; A donde llevan
l8120:	defw l8120_fin,8120		;9c6e   8120
	defb 095h,053h,043h,089h,00eh,0c2h,01fh,02ch,00eh,0cch,01fh	;9c72   ONSCGOTO8130,8140
	defb 000h
l8120_fin:
; "Que habra pasado?"
l8130:	defw l8130_fin,8130		;9c7e   8130
	defb 04dh,024h,0efh,022h,030h,0a2h,065h,062h,0a4h,050h,096h,0deh,020h,095h,09ah,08fh,0e0h,0e9h,0e0h,0deh,0fbh,093h,0a5h,0a5h	;9c82   M$="0「eb、Pか゛ おこったのた゛ろう・・・」":
	defb 0a5h,0a3h,022h,03ah	;9c9a
	defb 08dh,00eh,0c8h,000h,03ah	;9c9e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9ca3   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9ca8   GOSUB500:
	defb 089h,00eh,0a4h,01fh	;9cad   GOTO8100
	defb 000h
l8130_fin:
;     "Que habra pasado...?"
; Moverse: los demonios le caen encima
l8140:	defw l8140_fin,8140		;9cb2   8140
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;9cb6   _KING(0,0):
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00ah,000h,029h,03ah	;9cc1   _SOUT(&HA):
	defb 08dh,00eh,048h,021h,03ah	;9ccc   GOSUB8520:
	defb 04dh,024h,0efh,022h,030h,0a2h,093h,0fch,091h,091h,091h,087h,0a3h,032h,031h,04ah,04bh,096h,0deh,020h,095h,09fh,092h,096h	;9cd1   M$="0「うわあああぁ」21JKか゛ おそいかかってきた。":
	defb 096h,08fh,0e3h,097h,0e0h,0a1h,022h,03ah	;9ce9
	defb 08dh,00eh,0c8h,000h,03ah	;9cf1   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9cf6   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9cfb   GOSUB500:
	defb 089h,00eh,008h,020h	;9d00   GOTO8200
	defb 000h
l8140_fin:
;     "Uaaaah!" / Los demonios se me echaron encima.

casa_lucha:
; Cortar o concentrarse
l8200:	defw l8200_fin,8200		;9d05   8200
	defb 020h,08dh,00eh,002h,008h,03ah	;9d09    GOSUB2050:
	defb 043h,04dh,0efh,013h,03ah	;9d0f   CM=2:
	defb 08ch,00eh,012h,020h,03ah	;9d14   RESTORE8210:
	defb 08dh,00eh,0dch,005h,03ah	;9d19   GOSUB1500:
	defb 089h,00eh,01ch,020h	;9d1e   GOTO8220
	defb 000h
l8200_fin:
; Sus nombres
l8210:	defw l8210_fin,8210		;9d23   8210
	defb 084h,020h,097h,0f9h,02ch,097h,086h,09ch,08dh,093h,0e1h,08dh,093h	;9d27   DATA きる,きをしゅうちゅう
	defb 000h
l8210_fin:
;     Concentrarse
; A donde llevan
l8220:	defw l8220_fin,8220		;9d35   8220
	defb 095h,053h,043h,089h,00eh,026h,020h,02ch,00eh,030h,020h	;9d39   ONSCGOTO8230,8240
	defb 000h
l8220_fin:
; Cortar sin concentrarse: le dan. No quita nada: se puede repetir
l8230:	defw l8230_fin,8230		;9d45   8230
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,011h,0dah	;9d49   IFF(15)=0THEN
	defb 08dh,00eh,0d0h,007h,03ah	;9d52   GOSUB2000:
	defb 08dh,00eh,098h,021h,03ah	;9d57   GOSUB8600:
	defb 04dh,024h,0efh,022h,030h,0a2h,098h,0deh,093h,089h,08fh,080h,080h,0a3h,022h,03ah	;9d5c   M$="0「く゛うぅっ♠♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;9d6c   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9d71   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9d76   GOSUB500:
	defb 089h,00eh,008h,020h	;9d7b   GOTO8200
	defb 000h
l8230_fin:
;     "Aagh!!"
; Con F(15) a 1, los corta
l8235:	defw l8235_fin,8235		;9d80   8235
	defb 08dh,00eh,0d0h,007h,03ah	;9d84   GOSUB2000:
	defb 08dh,00eh,0ach,021h,03ah	;9d89   GOSUB8620:
	defb 057h,0efh,00fh,0c8h,03ah	;9d8e   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9d93   GOSUB500:
	defb 089h,00eh,03ah,020h	;9d98   GOTO8250
	defb 000h
l8235_fin:
; "Kihado! Sohaken!" F(15) a 1
l8240:	defw l8240_fin,8240		;9d9d   8240
	defb 08dh,00eh,0d0h,007h,03ah	;9da1   GOSUB2000:
	defb 08dh,00eh,08eh,021h,03ah	;9da6   GOSUB8590:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h,03ah	;9dab   _SOUT(&H2D):
	defb 04dh,024h,0efh,022h,030h,0a2h,05ah,05bh,05ch,080h,032h,020h,05dh,05bh,05eh,080h,080h,0a3h,022h,03ah	;9db6   M$="0「Z[\♠2 ][^♠♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;9dca   GOSUB200:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;9dcf   F(15)=1:
	defb 057h,0efh,00fh,0c8h,03ah	;9dd7   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9ddc   GOSUB500:
	defb 089h,00eh,008h,020h	;9de1   GOTO8200
	defb 000h
l8240_fin:
;     "Kihado! Sohaken!!"
; No tiene tiempo para ellos: adentro
l8250:	defw l8250_fin,8250		;9de6   8250
	defb 08dh,00eh,0d0h,007h,03ah	;9dea   GOSUB2000:
	defb 08dh,00eh,08eh,021h,03ah	;9def   GOSUB8590:
	defb 04dh,024h,0efh,022h,030h,0a2h,09ah,0fdh,0e5h,04ah,04bh,0e0h,0e1h,0e6h,020h,096h,0efh,08fh,0e3h,0f9h,0cbh,0cfh,0eah,0e5h	;9df4   M$="0「こんなJKたちに かまってるヒマはない♠1いそか゛なきゃ。」":
	defb 092h,080h,031h,092h,09fh,096h,0deh,0e5h,097h,08ch,0a1h,0a3h,022h,03ah	;9e0c
	defb 08dh,00eh,0c8h,000h,03ah	;9e1a   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9e1f   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9e24   GOSUB500:
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,028h,029h,03ah	;9e29   _MGSND(4,&H80,40):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;9e3a   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;9e45   GOSUB2110:
	defb 0bdh,0efh,08ch,03ah	;9e4a   COLOR=RESTORE:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;9e4e   _CLRSD:
	defb 089h,00eh,028h,023h	;9e55   GOTO9000
	defb 000h
l8250_fin:
;     "No tengo tiempo para estos demonios! / Tengo que darme prisa."
; Los dibujos de la casa
l8500:	defw l8500_fin,8500		;9e5a   8500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;9e5e   '#a
	defb 000h
l8500_fin:

casa_dibuja:
; La casa
l8510:	defw l8510_fin,8510		;9e64   8510
	defb 0d6h,028h,011h,02ch,00fh,058h,029h,0f2h,028h,00fh,04fh,02ch,00fh,097h,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh,020h	;9e68   COPY(0,88)-(79,151),2TO(32,32),3:
	defb 029h,02ch,014h,03ah	;9e80
	defb 08eh	;9e84   RETURN
	defb 000h
l8510_fin:

casa_caen:
; 49 vueltas con las rayas del fondo
l8520:	defw l8520_fin,8520		;9e86   8520
	defb 082h,049h,0efh,011h,0d9h,00fh,030h,03ah	;9e8a   FORI=0TO48:
	defb 082h,04ah,0efh,011h,0d9h,014h,03ah	;9e92   FORJ=0TO3:
	defb 0d6h,028h,00fh,078h,02ch,00fh,030h,029h,0f2h,028h,00fh,0c7h,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh	;9e99   COPY(120,48)-(199,79),2TO(96,96+J*32),0:
	defb 060h,0f1h,04ah,0f3h,00fh,020h,029h,02ch,011h,03ah	;9eb1
	defb 083h	;9ebb   NEXT
	defb 000h
l8520_fin:
; El primer demonio, el doble de deprisa. Y corta el dibujo si ya casi ha salido
l8530:	defw l8530_fin,8530		;9ebd   8530
	defb 08bh,00fh,0f0h,0f2h,049h,0f3h,014h,0eeh,00fh,0b4h,0dah	;9ec1   IF240-I*3>180THEN
	defb 059h,0efh,00fh,068h	;9ecc   Y=104
	defb 03ah,0a1h,059h,0efh,00fh,0a7h,03ah	;9ed0   ELSEY=167:
	defb 0d6h,028h,00fh,050h,02ch,00fh,068h,029h,0f2h,028h,00fh,087h,02ch,059h,029h,02ch,013h,0d9h,028h,00fh,080h,02ch,00fh,0f0h	;9ed7   COPY(80,104)-(135,Y),2TO(128,240-I*3),0,TPSET
	defb 0f2h,049h,0f3h,014h,029h,02ch,011h,02ch,054h,0c2h	;9eef
	defb 000h
l8530_fin:
; El segundo
l8540:	defw l8540_fin,8540		;9efa   8540
	defb 08bh,00fh,0d8h,0f2h,049h,0f3h,013h,0eeh,00fh,0bfh,0dah	;9efe   IF216-I*2>191THEN
	defb 059h,0efh,00fh,068h	;9f09   Y=104
	defb 03ah,0a1h,059h,0efh,00fh,0a7h,03ah	;9f0d   ELSEY=167:
	defb 0d6h,028h,00fh,088h,02ch,00fh,060h,020h,029h,0f2h,028h,00fh,0bfh,02ch,059h,029h,02ch,013h,0d9h,028h,00fh,058h,02ch,00fh	;9f14   COPY(136,96 )-(191,Y),2TO(88,216-I*2),0,TPSET
	defb 0d8h,0f2h,049h,0f3h,013h,029h,02ch,011h,02ch,054h,0c2h	;9f2c
	defb 000h
l8540_fin:
; El tercero, despacio
l8550:	defw l8550_fin,8550		;9f38   8550
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,0a7h,029h,02ch,013h,0d9h,028h,00fh,070h,02ch,00fh	;9f3c   COPY(192,96)-(247,167),2TO(112,184-I),0,TPSET
	defb 0b8h,0f2h,049h,029h,02ch,011h,02ch,054h,0c2h	;9f54
	defb 000h
l8550_fin:
; Y el sube desde abajo
l8560:	defw l8560_fin,8560		;9f5e   8560
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,04fh,02ch,00fh,057h,0f2h,049h,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh	;9f62   COPY(0,0)-(79,87-I),2TO(96,120+I),0,TPSET
	defb 078h,0f1h,049h,029h,02ch,011h,02ch,054h,0c2h	;9f7a
	defb 000h
l8560_fin:
; A la pantalla
l8570:	defw l8570_fin,8570		;9f84   8570
	defb 0d6h,028h,00fh,060h,02ch,00fh,060h,029h,0f2h,028h,00fh,0afh,02ch,00fh,0cfh,029h,02ch,011h,0d9h,028h,00fh,060h,02ch,00fh	;9f88   COPY(96,96)-(175,207),0TO(96,16),3:
	defb 010h,029h,02ch,014h,03ah	;9fa0
	defb 083h,03ah	;9fa5   NEXT:
	defb 08eh	;9fa7   RETURN
	defb 000h
l8570_fin:

casa_hueco:
; Un hueco azul
l8580:	defw l8580_fin,8580		;9fa9   8580
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;9fad   SETPAGE,0:
	defb 0afh,028h,00fh,060h,02ch,00fh,060h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0c7h,029h,02ch,014h,02ch,042h,046h,03ah	;9fb5   LINE(96,96)-(159,199),3,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9fcb   SETPAGE,3:
	defb 08eh	;9fd3   RETURN
	defb 000h
l8580_fin:

casa_copia:
; A la pantalla
l8585:	defw l8585_fin,8585		;9fd5   8585
	defb 0d6h,028h,00fh,060h,02ch,00fh,060h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0c7h,029h,02ch,011h,0d9h,028h,00fh,060h,02ch,00fh	;9fd9   COPY(96,96)-(159,199),0TO(96,16),3:
	defb 010h,029h,02ch,014h,03ah	;9ff1
	defb 08eh	;9ff6   RETURN
	defb 000h
l8585_fin:

casa_espada:
; El, con la espada en alto
l8590:	defw l8590_fin,8590		;9ff8   8590
	defb 08dh,00eh,084h,021h,03ah	;9ffc   GOSUB8580:
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,067h,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,060h,029h	;a001   COPY(0,0)-(63,103),1TO(96,96),0,TPSET:
	defb 02ch,011h,02ch,054h,0c2h,03ah	;a019
	defb 08dh,00eh,089h,021h,03ah	;a01f   GOSUB8585:
	defb 08eh	;a024   RETURN
	defb 000h
l8590_fin:

casa_herido:
; Dos golpes con dos fogonazos
l8600:	defw l8600_fin,8600		;a026   8600
	defb 08dh,00eh,084h,021h,03ah	;a02a   GOSUB8580:
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,057h,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,060h	;a02f   COPY(64,0)-(127,87),1TO(96,96),0,TPSET:
	defb 029h,02ch,011h,02ch,054h,0c2h,03ah	;a047
	defb 0d6h,028h,00fh,060h,02ch,00fh,060h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0b7h,029h,02ch,011h,0d9h,028h,00fh,060h,02ch,00fh	;a04e   COPY(96,96)-(159,183),0TO(96,32),3:
	defb 020h,029h,02ch,014h,03ah	;a066
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h,03ah	;a06b   _SOUT(&H26):
	defb 0bdh,0efh,028h,012h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;a076   COLOR=(1,7,7,7):
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;a082   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;a08c   COLOR=(1,I,I,I):
	defb 083h,03ah	;a098   NEXT:
	defb 0bdh,0efh,028h,012h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;a09a   COLOR=(1,7,7,7):
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02bh,000h,029h,03ah	;a0a6   _SOUT(&H2B):
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;a0b1   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;a0bb   COLOR=(1,I,I,I):
	defb 083h,03ah	;a0c7   NEXT:
	defb 057h,0efh,00fh,01eh,03ah	;a0c9   W=30:
	defb 08dh,00eh,012h,002h,03ah	;a0ce   GOSUB530:
	defb 08eh	;a0d3   RETURN
	defb 000h
l8600_fin:

casa_hueco_2:
; Otro hueco, mas ancho
l8610:	defw l8610_fin,8610		;a0d5   8610
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;a0d9   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,097h,02ch,00fh,0afh,029h,02ch,014h,02ch,042h,046h,03ah	;a0e1   LINE(0,120)-(151,175),3,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a0f6   SETPAGE,3:
	defb 08eh	;a0fe   RETURN
	defb 000h
l8610_fin:

casa_copia_2:
; A la pantalla
l8615:	defw l8615_fin,8615		;a100   8615   (nadie salta aqui)
	defb 0d6h,028h,00fh,020h,02ch,00fh,078h,029h,0f2h,028h,00fh,087h,02ch,00fh,0afh,029h,02ch,011h,0d9h,028h,00fh,048h,02ch,00fh	;a104   COPY(32,120)-(135,175),0TO(72,32),3:
	defb 020h,029h,02ch,014h,03ah	;a11c
	defb 08eh	;a121   RETURN
	defb 000h
l8615_fin:

casa_corta:
; El tajo: el primer trazo
l8620:	defw l8620_fin,8620		;a123   8620
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02bh,000h,029h,03ah	;a127   _SOUT(&H2B):
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,02fh,029h,02ch,012h,0d9h,028h,00fh,070h,02ch,00fh,010h	;a132   COPY(128,0)-(159,47),1TO(112,16),3
	defb 029h,02ch,014h	;a14a
	defb 000h
l8620_fin:
; Otros dos, y a negro
l8630:	defw l8630_fin,8630		;a14e   8630
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;a152   FORI=0TO1:
	defb 0d6h,028h,00fh,0a0h,0f1h,049h,0f3h,00fh,030h,02ch,011h,029h,0f2h,028h,00fh,0cfh,0f1h,049h,0f3h,00fh,030h,02ch,00fh,057h	;a159   COPY(160+I*48,0)-(207+I*48,87),1TO(96,16),3:
	defb 029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,010h,029h,02ch,014h,03ah	;a171
	defb 083h,03ah	;a17f   NEXT:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;a181   _FO(-1,5):
	defb 08dh,00eh,0f8h,007h,03ah	;a18b   GOSUB2040:
	defb 0bdh,0efh,08ch	;a190   COLOR=RESTORE
	defb 000h
l8630_fin:
; El que corta, en el centro
l8640:	defw l8640_fin,8640		;a194   8640
	defb 05fh,053h,04fh,055h,054h,028h,00ch,032h,000h,029h,03ah	;a198   _SOUT(&H32):
	defb 082h,049h,0efh,011h,0d9h,00fh,030h,0dch,013h,03ah	;a1a3   FORI=0TO48STEP2:
	defb 08dh,00eh,0a2h,021h,03ah	;a1ad   GOSUB8610:
	defb 0d6h,028h,011h,02ch,00fh,068h,029h,0f2h,028h,00fh,047h,02ch,00fh,09fh,029h,02ch,012h,0d9h,028h,00fh,028h,02ch,00fh,078h	;a1b2   COPY(0,104)-(71,159),1TO(40,120),0,TPSET
	defb 029h,02ch,011h,02ch,054h,0c2h	;a1ca
	defb 000h
l8640_fin:
; Una mitad del demonio se va a la izquierda
l8650:	defw l8650_fin,8650		;a1d1   8650
	defb 0d6h,028h,00fh,070h,02ch,00fh,058h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,08fh,029h,02ch,012h,0d9h,028h,00fh,030h,0f2h,049h	;a1d5   COPY(112,88)-(167,143),1TO(48-I,120),0,TPSET
	defb 02ch,00fh,078h,029h,02ch,011h,02ch,054h,0c2h	;a1ed
	defb 000h
l8650_fin:
; Y la otra a la derecha
l8660:	defw l8660_fin,8660		;a1f7   8660
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,058h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,08fh,029h,02ch,012h,0d9h,028h,00fh,030h,0f1h,049h	;a1fb   COPY(168,88)-(223,143),1TO(48+I,120),0,TPSET
	defb 02ch,00fh,078h,029h,02ch,011h,02ch,054h,0c2h	;a213
	defb 000h
l8660_fin:
; A la pantalla
l8670:	defw l8670_fin,8670		;a21d   8670
	defb 0d6h,028h,00fh,040h,0f2h,049h,02ch,00fh,078h,029h,0f2h,028h,00fh,04fh,0f1h,049h,02ch,00fh,0afh,029h,02ch,011h,0d9h,028h	;a221   COPY(64-I,120)-(79+I,175),0TO(120-I,32),3:
	defb 00fh,078h,0f2h,049h,02ch,00fh,020h,029h,02ch,014h,03ah	;a239
	defb 083h,03ah	;a244   NEXT:
	defb 08eh	;a246   RETURN
	defb 000h
l8670_fin:


; ===== 5. LA ENTRADA =====

entrada:
; Las habitaciones
l9000:	defw l9000_fin,9000		;a248   9000
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a24c   SETPAGE,3:
	defb 09fh,03ah	;a254   CLS:
	defb 0cfh,022h,061h,033h,02dh,035h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;a256   BLOAD"a3-5.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;a264   _BIRON(3,0,1,0)
	defb 000h
l9000_fin:
; Los dos ruidos de la casa
l9010:	defw l9010_fin,9010		;a274   9010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a278   SETPAGE,3:
	defb 09fh,03ah	;a280   CLS:
	defb 0cfh,022h,068h,06fh,06dh,065h,02eh,070h,063h,06dh,022h,02ch,053h,03ah	;a282   BLOAD"home.pcm",S:
	defb 05fh,04bh,049h,04eh,047h,028h,013h,029h	;a290   _KING(2)
	defb 000h
l9010_fin:
; F(15), si ya se ha mirado
l9030:	defw l9030_fin,9030		;a299   9030
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;a29d   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;a2a5   F(16)=0:
	defb 046h,028h,011h,029h,0efh,012h,03ah	;a2ad   F(0)=1:
	defb 03ah,08fh,0e6h,023h,031h	;a2b4   '#1
	defb 000h
l9030_fin:
; La entrada, llena de sangre
l9040:	defw l9040_fin,9040		;a2ba   9040
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;a2be   SETPAGE3,3:
	defb 09fh,03ah	;a2c7   CLS:
	defb 08dh,00eh,026h,025h,03ah	;a2c9   GOSUB9510:
	defb 08dh,00eh,0a2h,008h,03ah	;a2ce   GOSUB2210:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;a2d3   _FO(-1,1)
	defb 000h
l9040_fin:
; Con otra musica
l9050:	defw l9050_fin,9050		;a2dd   9050
	defb 08dh,00eh,034h,008h,03ah	;a2e1   GOSUB2100:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,008h,000h,029h,03ah	;a2e6   _SOUT(&H8):
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00fh,029h	;a2f1   _FI(-1,15)
	defb 000h
l9050_fin:

entrada_menu:
; Mirar, hablar, moverse
l9100:	defw l9100_fin,9100		;a2fc   9100
	defb 020h,08dh,00eh,002h,008h,03ah	;a300    GOSUB2050:
	defb 043h,04dh,0efh,014h,03ah	;a306   CM=3:
	defb 08ch,00eh,096h,023h,03ah	;a30b   RESTORE9110:
	defb 08dh,00eh,0dch,005h,03ah	;a310   GOSUB1500:
	defb 089h,00eh,0a0h,023h	;a315   GOTO9120
	defb 000h
l9100_fin:
; Sus nombres
l9110:	defw l9110_fin,9110		;a31a   9110
	defb 084h,020h,0f0h,0f9h,02ch,0eah,0e5h,09dh,02ch,092h,0e4h,0deh,093h,09dh,0f9h	;a31e   DATA みる,はなす,いと゛うする
	defb 000h
l9110_fin:
;     Hablar
;     Moverse
; A donde llevan
l9120:	defw l9120_fin,9120		;a32e   9120
	defb 095h,053h,043h,089h,00eh,0aah,023h,02ch,00eh,0beh,023h,02ch,00eh,010h,027h	;a332   ONSCGOTO9130,9150,10000
	defb 000h
l9120_fin:
; La sangre se ha pegado por todas partes
l9130:	defw l9130_fin,9130		;a342   9130
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,011h,0dah	;a346   IFF(15)=0THEN
	defb 04dh,024h,0efh,022h,030h,066h,067h,096h,0deh,0a4h,0edh,0deh,08fh,0e4h,0f8h,0e4h,068h,069h,09ch,0e3h,092h,0f9h,0a1h,022h	;a34f   M$="0fgか゛、へ゛っとりとhiしている。":
	defb 03ah	;a367
	defb 08dh,00eh,0c8h,000h,03ah	;a368   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a36d   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a372   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;a377   F(15)=1:
	defb 089h,00eh,08ch,023h	;a37f   GOTO9100
	defb 000h
l9130_fin:
;     Esta todo pegajoso de sangre.
; Es casi negra: no parece de persona
l9140:	defw l9140_fin,9140		;a384   9140
	defb 04dh,024h,0efh,022h,030h,066h,0eah,020h,091h,096h,098h,0deh,0fbh,098h,0a4h,079h,07ah,0e9h,0f3h,0e9h,0e3h,0deh,0eah,0e5h	;a388   M$="0fは あかく゛ろく、yzのものて゛はないようた゛。":
	defb 092h,0f6h,093h,0e0h,0deh,0a1h,022h,03ah	;a3a0
	defb 08dh,00eh,0c8h,000h,03ah	;a3a8   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a3ad   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a3b2   GOSUB500:
	defb 089h,00eh,08ch,023h	;a3b7   GOTO9100
	defb 000h
l9140_fin:
;     La sangre es casi negra: no parece de persona.
; "Papa! Mama! Yoshimi!"
l9150:	defw l9150_fin,9150		;a3bc   9150
	defb 04dh,024h,0efh,022h,030h,0a2h,077h,09bh,0fdh,08fh,080h,032h,078h,09bh,0fdh,08fh,080h,032h,06ah,06bh,08fh,080h,0a3h,022h	;a3c0   M$="0「wさんっ♠2xさんっ♠2jkっ♠」":
	defb 03ah	;a3d8
	defb 08dh,00eh,0c8h,000h,03ah	;a3d9   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a3de   W=200:
	defb 08dh,00eh,0f4h,001h	;a3e3   GOSUB500
	defb 000h
l9150_fin:
;     "Papa! Mama! Yoshimi!"
; Nadie contesta
l9160:	defw l9160_fin,9160		;a3e8   9160
	defb 04dh,024h,0efh,022h,030h,06ch,06dh,0eah,020h,0e5h,092h,0a1h,022h,03ah	;a3ec   M$="0lmは ない。":
	defb 08dh,00eh,0c8h,000h,03ah	;a3fa   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a3ff   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a404   GOSUB500:
	defb 089h,00eh,08ch,023h	;a409   GOTO9100
	defb 000h
l9160_fin:
;     No contesta nadie.
; Su dibujo
l9500:	defw l9500_fin,9500		;a40e   9500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;a412   '#a
	defb 000h
l9500_fin:

entrada_dibuja:
; La entrada
l9510:	defw l9510_fin,9510		;a418   9510
	defb 0d6h,028h,00fh,0a0h,02ch,011h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,04fh,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh,020h	;a41c   COPY(160,0)-(223,79),1TO(32,32),3:
	defb 029h,02ch,014h,03ah	;a434
	defb 08eh	;a438   RETURN
	defb 000h
l9510_fin:

pasos:
; Por la casa
l10000:	defw l10000_fin,10000		;a43a   10000
	defb 03ah,08fh,0e6h	;a43e   '
	defb 000h
l10000_fin:
; Borra la escena
l10010:	defw l10010_fin,10010		;a442   10010
	defb 08dh,00eh,0d0h,007h	;a446   GOSUB2000
	defb 000h
l10010_fin:
; Tres sitios
l10020:	defw l10020_fin,10020		;a44b   10020
	defb 020h,08dh,00eh,002h,008h,03ah	;a44f    GOSUB2050:
	defb 043h,04dh,0efh,014h,03ah	;a455   CM=3:
	defb 08ch,00eh,02eh,027h,03ah	;a45a   RESTORE10030:
	defb 08dh,00eh,0dch,005h,03ah	;a45f   GOSUB1500:
	defb 089h,00eh,038h,027h	;a464   GOTO10040
	defb 000h
l10020_fin:
; La escalera, la cocina, la sala
l10030:	defw l10030_fin,10030		;a469   10030
	defb 084h,020h,096h,092h,0e0h,0deh,0fdh,02ch,0e0h,0deh,092h,0e4h,0deh,09ah,0fbh,02ch,092h,0efh	;a46d   DATA かいた゛ん,た゛いと゛ころ,いま
	defb 000h
l10030_fin:
;     La escalera
;     La cocina
; A donde llevan
l10040:	defw l10040_fin,10040		;a480   10040
	defb 095h,053h,043h,089h,00eh,0c8h,032h,02ch,00eh,0f8h,02ah,02ch,00eh,0e0h,02eh	;a484   ONSCGOTO13000,11000,12000
	defb 000h
l10040_fin:


; ===== 6. LA COCINA =====

cocina:
; F(15), si ha visto los demonios de los fogones; F(16), si hay demonios; F(1), si ya los ha quemado. No hace falta para acabar
l11000:	defw l11000_fin,11000		;a494   11000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;a498   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;a4a0   F(16)=0:
	defb 03ah,08fh,0e6h,023h,031h	;a4a8   '#1
	defb 000h
l11000_fin:
; La cocina
l11010:	defw l11010_fin,11010		;a4ae   11010
	defb 08dh,00eh,03eh,008h,03ah	;a4b2   GOSUB2110:
	defb 08dh,00eh,0deh,008h,03ah	;a4b7   GOSUB2270:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;a4bc   SETPAGE3,3:
	defb 09fh,03ah	;a4c5   CLS:
	defb 08dh,00eh,0f6h,02ch,03ah	;a4c7   GOSUB11510:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;a4cc   _FO(-1,1)
	defb 000h
l11010_fin:
; La enciende
l11020:	defw l11020_fin,11020		;a4d6   11020
	defb 08dh,00eh,034h,008h,03ah	;a4da   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00fh,029h	;a4df   _FI(-1,15)
	defb 000h
l11020_fin:

cocina_menu:
; El fuego se ofrece si ya los ha visto bien
l11030:	defw l11030_fin,11030		;a4ea   11030
	defb 020h,08dh,00eh,002h,008h,03ah	;a4ee    GOSUB2050:
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,012h,0dah	;a4f4   IFF(15)=1THEN
	defb 043h,04dh,0efh,016h	;a4fd   CM=5
	defb 03ah,0a1h,043h,04dh,0efh,015h	;a501   ELSECM=4
	defb 000h
l11030_fin:
; Lee los nombres
l11035:	defw l11035_fin,11035		;a508   11035
	defb 020h,08ch,00eh,020h,02bh,03ah	;a50c    RESTORE11040:
	defb 08dh,00eh,0dch,005h,03ah	;a512   GOSUB1500:
	defb 089h,00eh,02ah,02bh	;a517   GOTO11050
	defb 000h
l11035_fin:
; Mirar, registrar, concentrarse, moverse, encender el gas
l11040:	defw l11040_fin,11040		;a51c   11040
	defb 084h,020h,0f0h,0f9h,02ch,09ch,0f7h,0edh,0deh,0f9h,02ch,097h,086h,09ch,08dh,093h,0e1h,08dh,093h,09dh,0f9h,02ch,092h,0e4h	;a520   DATA みる,しらへ゛る,きをしゅうちゅうする,いと゛うする,カ゛スコンロをつける
	defb 0deh,093h,09dh,0f9h,02ch,0b6h,0deh,0bdh,0bah,0ddh,0dbh,086h,0e2h,099h,0f9h	;a538
	defb 000h
l11040_fin:
;     Registrar
;     Concentrarse
;     Moverse
;     Encender el gas
; A donde llevan
l11050:	defw l11050_fin,11050		;a548   11050
	defb 095h,053h,043h,089h,00eh,034h,02bh,02ch,00eh,048h,02bh,02ch,00eh,05ch,02bh,02ch,00eh,0a2h,02bh,02ch,00eh,0b6h,02bh	;a54c   ONSCGOTO11060,11080,11100,11170,11190
	defb 000h
l11050_fin:
; Tambien la han destrozado
l11060:	defw l11060_fin,11060		;a564   11060
	defb 08bh,046h,028h,00fh,010h,029h,0efh,011h,0dah	;a568   IFF(16)=0THEN
	defb 04dh,024h,0efh,022h,030h,09ah,09ah,0f3h,020h,091h,0f7h,09bh,0fah,0e0h,091h,0e4h,096h,0deh,091h,0f9h,0a1h,022h,03ah	;a571   M$="0ここも あらされたあとか゛ある。":
	defb 08dh,00eh,0c8h,000h,03ah	;a588   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a58d   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a592   GOSUB500:
	defb 089h,00eh,016h,02bh	;a597   GOTO11030
	defb 000h
l11060_fin:
;     Aqui tambien lo han destrozado todo.
; "Aqui tambien hay demonios!"
l11070:	defw l11070_fin,11070		;a59c   11070
	defb 04dh,024h,0efh,022h,030h,0a2h,09ah,0fdh,0e5h,0e4h,09ah,0fbh,0e6h,0f3h,020h,04ah,04bh,096h,0deh,080h,0a3h,022h,03ah	;a5a0   M$="0「こんなところにも JKか゛♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a5b7   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a5bc   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a5c1   GOSUB500:
	defb 089h,00eh,016h,02bh	;a5c6   GOTO11030
	defb 000h
l11070_fin:
;     "Hasta aqui hay demonios!"
; Registrar: nada raro, si no se ha concentrado antes
l11080:	defw l11080_fin,11080		;a5cb   11080
	defb 08bh,046h,028h,00fh,010h,029h,0efh,011h,0dah	;a5cf   IFF(16)=0THEN
	defb 04dh,024h,0efh,022h,030h,0e4h,0deh,09ah,0e6h,0f3h,020h,092h,09ch,0deh,08eh,093h,0eah,0e5h,092h,0f6h,093h,0e0h,0deh,0a1h	;a5d8   M$="0と゛こにも いし゛ょうはないようた゛。":
	defb 022h,03ah	;a5f0
	defb 08dh,00eh,0c8h,000h,03ah	;a5f2   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a5f7   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a5fc   GOSUB500:
	defb 089h,00eh,016h,02bh	;a601   GOTO11030
	defb 000h
l11080_fin:
;     No parece que haya nada raro.
; "Estos son..." y la pista: F(15) a 1
l11090:	defw l11090_fin,11090		;a606   11090
	defb 05fh,04bh,049h,04eh,047h,028h,012h,02ch,011h,029h,03ah	;a60a   _KING(1,0):
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;a615   F(15)=1:
	defb 04dh,024h,0efh,022h,030h,0a2h,09ah,092h,0e2h,0f7h,0eah,0a5h,0a5h,0a5h,0a3h,022h,03ah	;a61d   M$="0「こいつらは・・・」":
	defb 08dh,00eh,0c8h,000h,03ah	;a62e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a633   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a638   GOSUB500:
	defb 089h,00eh,016h,02bh	;a63d   GOTO11030
	defb 000h
l11090_fin:
;     "Estos son..."
; Concentrarse: con ellos a la vista, ataca; despues de quemarlos, no queda nada
l11100:	defw l11100_fin,11100		;a642   11100
	defb 08bh,046h,028h,00fh,010h,029h,0eeh,011h,0dah	;a646   IFF(16)>0THEN
	defb 00eh,070h,02bh	;a64f   11120
	defb 03ah,0a1h,08bh,046h,028h,012h,029h,0efh,012h,0dah	;a652   ELSEIFF(1)=1THEN
	defb 04dh,024h,0efh,022h,030h,0a2h,0e5h,0e6h,0f3h,020h,092h,0e5h,092h,0a5h,0a5h,0a5h,0a3h,022h,03ah	;a65c   M$="0「なにも いない・・・」":
	defb 08dh,00eh,0c8h,000h,03ah	;a66f   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a674   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a679   GOSUB500:
	defb 089h,00eh,016h,02bh	;a67e   GOTO11030
	defb 000h
l11100_fin:
;     "No hay nada..."
; Se concentra y aparecen
l11105:	defw l11105_fin,11105		;a683   11105
	defb 04dh,024h,0efh,022h,030h,0a2h,0eah,087h,08fh,080h,0a3h,022h,03ah	;a687   M$="0「はぁっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a694   GOSUB200:
	defb 0d6h,028h,00fh,050h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,028h,02ch,00fh,038h	;a699   COPY(80,0)-(159,63),1TO(40,56),3
	defb 029h,02ch,014h	;a6b1
	defb 000h
l11105_fin:
;     "Haaa!"
; "Hay demonios!" F(16) a 1
l11110:	defw l11110_fin,11110		;a6b5   11110
	defb 04dh,024h,0efh,022h,030h,0a2h,091h,08fh,080h,04ah,04bh,096h,0deh,092h,0f9h,08fh,080h,0a3h,022h,03ah	;a6b9   M$="0「あっ♠JKか゛いるっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a6cd   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a6d2   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a6d7   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,012h,03ah	;a6dc   F(16)=1:
	defb 089h,00eh,016h,02bh	;a6e4   GOTO11030
	defb 000h
l11110_fin:
;     "Ah! Hay demonios!"
; "Kihado, Sohaken!" Los corta, y vuelven
l11120:	defw l11120_fin,11120		;a6e9   11120
	defb 04dh,024h,0efh,022h,030h,0a2h,05ah,05bh,05ch,0a4h,05dh,05bh,05eh,080h,0a3h,022h,03ah	;a6ed   M$="0「Z[\、][^♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a6fe   GOSUB200:
	defb 08dh,00eh,000h,02dh,03ah	;a703   GOSUB11520:
	defb 095h,046h,028h,00fh,010h,029h,089h,00eh,07ah,02bh,02ch,00eh,084h,02bh,02ch,00eh,08eh,02bh,02ch,00eh,098h,02bh	;a708   ONF(16)GOTO11130,11140,11150,11160
	defb 000h
l11120_fin:
;     "Kihado, Sohaken!"
; La primera vez, sin decir nada
l11130:	defw l11130_fin,11130		;a71f   11130
	defb 046h,028h,00fh,010h,029h,0efh,013h,03ah	;a723   F(16)=2:
	defb 089h,00eh,016h,02bh	;a72b   GOTO11030
	defb 000h
l11130_fin:
; "Asi no se acaban!"
l11140:	defw l11140_fin,11140		;a730   11140
	defb 04dh,024h,0efh,022h,030h,0a2h,098h,09fh,08fh,080h,020h,09ah,0fah,09ch,0deh,08ch,091h,020h,097h,0f8h,096h,0deh,0e5h,092h	;a734   M$="0「くそっ♠ これし゛ゃあ きりか゛ないっ♠」":
	defb 08fh,080h,0a3h,022h,03ah	;a74c
	defb 08dh,00eh,0c8h,000h,03ah	;a751   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a756   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a75b   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,014h,03ah	;a760   F(16)=3:
	defb 089h,00eh,016h,02bh	;a768   GOTO11030
	defb 000h
l11140_fin:
;     "Mierda! Asi no se acaban nunca!"
; "De verdad que no se acaban!"
l11150:	defw l11150_fin,11150		;a76d   11150
	defb 04dh,024h,0efh,022h,030h,0a2h,098h,09fh,08fh,080h,020h,09ah,0f8h,08ch,020h,0eeh,0fdh,0e4h,0e6h,020h,097h,0f8h,096h,0deh	;a771   M$="0「くそっ♠ こりゃ ほんとに きりか゛ないっ♠」":
	defb 0e5h,092h,08fh,080h,0a3h,022h,03ah	;a789
	defb 08dh,00eh,0c8h,000h,03ah	;a790   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a795   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a79a   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,015h,03ah	;a79f   F(16)=4:
	defb 089h,00eh,016h,02bh	;a7a7   GOTO11030
	defb 000h
l11150_fin:
;     "Mierda! De verdad que no se acaban!"
; "Que no se acaban!" De ahi en adelante, siempre esta
l11160:	defw l11160_fin,11160		;a7ac   11160
	defb 04dh,024h,0efh,022h,030h,0a2h,091h,091h,091h,080h,020h,097h,0f8h,096h,0deh,0e8h,0b0h,09fh,0deh,08bh,080h,0a3h,022h,03ah	;a7b0   M$="0「あああ♠ きりか゛ねーそ゛ぉ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a7c8   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a7cd   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a7d2   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,015h,03ah	;a7d7   F(16)=4:
	defb 089h,00eh,016h,02bh	;a7df   GOTO11030
	defb 000h
l11160_fin:
;     "Aaah! Que no se acabaaan!"
; No los puede dejar ahi
l11170:	defw l11170_fin,11170		;a7e4   11170
	defb 08bh,046h,028h,00fh,010h,029h,0eeh,011h,0dah	;a7e8   IFF(16)>0THEN
	defb 04dh,024h,0efh,022h,030h,09ah,092h,0e2h,0f7h,086h,020h,0eeh,08fh,0e4h,098h,0fch,099h,0e6h,0eah,092h,096h,0e5h,092h,080h	;a7f1   M$="0こいつらを ほっとくわけにはいかない♠":
	defb 022h,03ah	;a809
	defb 08dh,00eh,0c8h,000h,03ah	;a80b   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a810   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a815   GOSUB500:
	defb 089h,00eh,016h,02bh	;a81a   GOTO11030
	defb 000h
l11170_fin:
;     A estos no los puedo dejar aqui!
; Sin demonios, a otro sitio
l11180:	defw l11180_fin,11180		;a81f   11180
	defb 089h,00eh,010h,027h	;a823   GOTO10000
	defb 000h
l11180_fin:
; Enciende el gas: arden. F(1) a 1
l11190:	defw l11190_fin,11190		;a828   11190
	defb 04dh,024h,0efh,022h,030h,0a2h,0b6h,0deh,0bdh,0bah,0ddh,0dbh,086h,020h,0e2h,099h,0e3h,0f4h,0f9h,080h,0a3h,022h,03ah	;a82c   M$="0「カ゛スコンロを つけてやる♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a843   GOSUB200:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,031h,000h,029h,03ah	;a848   _SOUT(&H31):
	defb 082h,049h,0efh,011h,0d9h,018h,03ah	;a853   FORI=0TO7:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,011h,02ch,011h,029h,03ah	;a85a   COLOR=(1,I,0,0):
	defb 057h,0efh,00fh,014h,03ah	;a866   W=20:
	defb 08dh,00eh,012h,002h,03ah	;a86b   GOSUB530:
	defb 083h,03ah	;a870   NEXT:
	defb 05fh,04bh,049h,04eh,047h,028h,012h,02ch,011h,029h,03ah	;a872   _KING(1,0):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;a87d   _FO(-1,10):
	defb 09fh,03ah	;a888   CLS:
	defb 0bdh,0efh,028h,012h,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;a88a   COLOR=(1,0,0,0):
	defb 08dh,00eh,0f6h,02ch,03ah	;a896   GOSUB11510:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;a89b   _FI(-1,10):
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;a8a6   F(16)=0:
	defb 046h,028h,012h,029h,0efh,012h,03ah	;a8ae   F(1)=1:
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;a8b5   F(15)=0:
	defb 089h,00eh,016h,02bh	;a8bd   GOTO11030
	defb 000h
l11190_fin:
;     "Voy a encender el gas!"

cocina_dibuja:
; La cocina
l11510:	defw l11510_fin,11510		;a8c2   11510
	defb 0d6h,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,050h,02ch,00fh,020h	;a8c6   COPY(0,128)-(79,191),1TO(80,32),3:
	defb 029h,02ch,014h,03ah	;a8de
	defb 08eh	;a8e2   RETURN
	defb 000h
l11510_fin:

cocina_espadazo:
; El tajo en cuatro dibujos
l11520:	defw l11520_fin,11520		;a8e4   11520
	defb 05fh,04bh,049h,04eh,047h,028h,012h,02ch,011h,029h,03ah	;a8e8   _KING(1,0):
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;a8f3   FORI=0TO3:
	defb 0d6h,028h,00fh,050h,0f1h,00fh,028h,0f3h,049h,02ch,011h,029h,0f2h,028h,00fh,077h,0f1h,00fh,028h,0f3h,049h,02ch,00fh,02fh	;a8fa   COPY(80+40*I,0)-(119+40*I,47),2TO(152,40),3:
	defb 029h,02ch,013h,0d9h,028h,00fh,098h,02ch,00fh,028h,029h,02ch,014h,03ah	;a912
	defb 057h,0efh,00fh,032h,03ah	;a920   W=50:
	defb 08dh,00eh,012h,002h,03ah	;a925   GOSUB530:
	defb 083h	;a92a   NEXT
	defb 000h
l11520_fin:
; El ultimo, con un fogonazo
l11530:	defw l11530_fin,11530		;a92c   11530
	defb 0d6h,028h,00fh,050h,02ch,00fh,030h,029h,0f2h,028h,00fh,077h,02ch,00fh,05fh,029h,02ch,013h,0d9h,028h,00fh,098h,02ch,00fh	;a930   COPY(80,48)-(119,95),2TO(152,40),3:
	defb 028h,029h,02ch,014h,03ah	;a948
	defb 0bdh,0efh,028h,012h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;a94d   COLOR=(1,7,7,7):
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h,03ah	;a959   _SOUT(&H26):
	defb 0bdh,0efh,028h,012h,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;a964   COLOR=(1,0,0,0):
	defb 08eh	;a970   RETURN
	defb 000h
l11530_fin:


; ===== 7. LA SALA =====

sala:
; F(15), si ha abierto el primer armario
l12000:	defw l12000_fin,12000		;a972   12000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;a976   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;a97e   F(16)=0:
	defb 03ah,08fh,0e6h,023h,032h	;a986   '#2
	defb 000h
l12000_fin:
; La sala, con sangre en las cortinas
l12010:	defw l12010_fin,12010		;a98c   12010
	defb 08dh,00eh,03eh,008h,03ah	;a990   GOSUB2110:
	defb 08dh,00eh,0deh,008h,03ah	;a995   GOSUB2270:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;a99a   SETPAGE3,3:
	defb 09fh,03ah	;a9a3   CLS:
	defb 08dh,00eh,0deh,030h,03ah	;a9a5   GOSUB12510:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;a9aa   _FO(-1,1)
	defb 000h
l12010_fin:
; La enciende
l12020:	defw l12020_fin,12020		;a9b4   12020
	defb 08dh,00eh,034h,008h,03ah	;a9b8   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00fh,029h	;a9bd   _FI(-1,15)
	defb 000h
l12020_fin:

sala_menu:
; Cuatro ordenes
l12030:	defw l12030_fin,12030		;a9c8   12030
	defb 020h,08dh,00eh,002h,008h,03ah	;a9cc    GOSUB2050:
	defb 043h,04dh,0efh,015h	;a9d2   CM=4
	defb 000h
l12030_fin:
; Lee los nombres
l12035:	defw l12035_fin,12035		;a9d7   12035
	defb 020h,08ch,00eh,008h,02fh,03ah	;a9db    RESTORE12040:
	defb 08dh,00eh,0dch,005h,03ah	;a9e1   GOSUB1500:
	defb 089h,00eh,012h,02fh	;a9e6   GOTO12050
	defb 000h
l12035_fin:
; Mirar, hablar, registrar, moverse
l12040:	defw l12040_fin,12040		;a9eb   12040
	defb 084h,020h,0f0h,0f9h,02ch,0eah,0e5h,09dh,02ch,09ch,0f7h,0edh,0deh,0f9h,02ch,092h,0e4h,0deh,093h,09dh,0f9h	;a9ef   DATA みる,はなす,しらへ゛る,いと゛うする
	defb 000h
l12040_fin:
;     Hablar
;     Registrar
;     Moverse
; Despues de lo del armario, solo se puede ir a la escalera
l12050:	defw l12050_fin,12050		;aa05   12050
	defb 08bh,046h,028h,013h,029h,0efh,012h,0f6h,053h,043h,0f0h,0eeh,015h,0dah	;aa09   IFF(2)=1ANDSC<>4THEN
	defb 00eh,04eh,02fh	;aa17   12110
	defb 03ah,0a1h,095h,053h,043h,089h,00eh,01ch,02fh,02ch,00eh,026h,02fh,02ch,00eh,030h,02fh,02ch,00eh,058h,02fh	;aa1a   ELSEONSCGOTO12060,12070,12080,12120
	defb 000h
l12050_fin:
; Tambien aqui hay sangre
l12060:	defw l12060_fin,12060		;aa30   12060
	defb 04dh,024h,0efh,022h,030h,09ah,09ah,0f3h,020h,066h,0e3h,0deh,020h,09fh,0efh,08fh,0e3h,092h,0f9h,0a1h,022h,03ah	;aa34   M$="0ここも fて゛ そまっている。":
	defb 08dh,00eh,0c8h,000h,03ah	;aa4a   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;aa4f   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;aa54   GOSUB500:
	defb 089h,00eh,0feh,02eh	;aa59   GOTO12030
	defb 000h
l12060_fin:
;     Aqui tambien esta todo teniido de sangre.
; "Salid, demonios!"
l12070:	defw l12070_fin,12070		;aa5e   12070
	defb 04dh,024h,0efh,022h,030h,0a2h,056h,0e3h,09ah,092h,080h,04ah,04bh,0f2h,08fh,080h,0a3h,022h,03ah	;aa62   M$="0「Vてこい♠JKめっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;aa75   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;aa7a   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;aa7f   GOSUB500:
	defb 089h,00eh,0feh,02eh	;aa84   GOTO12030
	defb 000h
l12070_fin:
;     "Sal de ahi, demonio!"
; El armario de las mantas; la segunda vez, el de la ropa
l12080:	defw l12080_fin,12080		;aa89   12080
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,011h,0dah	;aa8d   IFF(15)=0THEN
	defb 04dh,024h,0efh,022h,030h,095h,09ch,092h,0fah,086h,020h,09ch,0f7h,0edh,0deh,0e3h,0f0h,0f9h,0a1h,022h,03ah	;aa96   M$="0おしいれを しらへ゛てみる。":
	defb 08dh,00eh,0c8h,000h,03ah	;aaab   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;aab0   W=200:
	defb 08dh,00eh,0f4h,001h	;aab5   GOSUB500
	defb 03ah,0a1h,04dh,024h,0efh,022h,030h,06eh,06fh,0c0h,0deh,0ddh,0bdh,086h,020h,09ch,0f7h,0edh,0deh,0e3h,0f0h,0f9h,0a1h,022h	;aab9   ELSEM$="0noタ゛ンスを しらへ゛てみる。":
	defb 03ah	;aad1
	defb 08dh,00eh,0c8h,000h,03ah	;aad2   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;aad7   W=200:
	defb 08dh,00eh,0f4h,001h	;aadc   GOSUB500
	defb 000h
l12080_fin:
;     Miro en el armario de las mantas.
;     Miro en el ropero.
; En el primero, nada
l12085:	defw l12085_fin,12085		;aae1   12085
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,011h,0dah	;aae5   IFF(15)=0THEN
	defb 08dh,00eh,0e8h,030h,03ah	;aaee   GOSUB12520:
	defb 04dh,024h,0efh,022h,030h,096h,0fch,08fh,0e0h,0e4h,09ah,0fbh,0eah,020h,0e5h,092h,0f6h,093h,0e0h,0deh,0a1h,022h,03ah	;aaf3   M$="0かわったところは ないようた゛。":
	defb 08dh,00eh,0c8h,000h,03ah	;ab0a   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ab0f   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ab14   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;ab19   F(15)=1:
	defb 089h,00eh,0feh,02eh	;ab21   GOTO12030
	defb 000h
l12085_fin:
;     No parece que haya nada raro.
; En el segundo, su madre
l12090:	defw l12090_fin,12090		;ab26   12090
	defb 08dh,00eh,0f2h,030h,03ah	;ab2a   GOSUB12530:
	defb 04dh,024h,0efh,022h,030h,0a2h,0fch,091h,091h,091h,091h,091h,091h,08fh,08fh,080h,080h,0a3h,022h,03ah	;ab2f   M$="0「わああああああっっ♠♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;ab43   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ab48   W=200:
	defb 08dh,00eh,0f4h,001h	;ab4d   GOSUB500
	defb 000h
l12090_fin:
;     "Aaaaaaaah!!"
; F(2) a 1
l12100:	defw l12100_fin,12100		;ab52   12100
	defb 04dh,024h,0efh,022h,030h,0a2h,096h,0a4h,032h,078h,09bh,0fdh,080h,0a3h,022h,03ah	;ab56   M$="0「か、2xさん♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;ab66   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ab6b   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ab70   GOSUB500:
	defb 046h,028h,013h,029h,0efh,012h,03ah	;ab75   F(2)=1:
	defb 089h,00eh,0feh,02eh	;ab7c   GOTO12030
	defb 000h
l12100_fin:
;     "M-mama!"
; Oye la voz de su padre en la escalera
l12110:	defw l12110_fin,12110		;ab81   12110
	defb 04dh,024h,0efh,022h,030h,070h,071h,0e9h,052h,096h,0f7h,020h,077h,0e9h,09ah,094h,096h,0deh,020h,072h,09ah,094h,0e0h,080h	;ab85   M$="0pqのRから wのこえか゛ rこえた♠":
	defb 022h,03ah	;ab9d
	defb 08dh,00eh,0c8h,000h,03ah	;ab9f   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;aba4   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;aba9   GOSUB500:
	defb 089h,00eh,0feh,02eh	;abae   GOTO12030
	defb 000h
l12110_fin:
;     Oi la voz de mi padre en la escalera!
; Corre a la escalera; sin haberla encontrado, a donde se quiera
l12120:	defw l12120_fin,12120		;abb3   12120
	defb 08bh,046h,028h,013h,029h,0efh,012h,0dah	;abb7   IFF(2)=1THEN
	defb 04dh,024h,0efh,022h,0eeh,0deh,098h,0eah,020h,070h,071h,0e6h,020h,0f1h,096h,08fh,0e0h,0a1h,022h,03ah	;abbf   M$="ほ゛くは pqに むかった。":
	defb 08dh,00eh,0c8h,000h,03ah	;abd3   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;abd8   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;abdd   GOSUB500:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;abe2   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;abed   GOSUB2110:
	defb 0bdh,0efh,08ch,03ah	;abf2   COLOR=RESTORE:
	defb 089h,00eh,0c8h,032h	;abf6   GOTO13000
	defb 03ah,0a1h,00eh,010h,027h	;abfa   ELSE10000
	defb 000h
l12120_fin:
;     Fui a la escalera.

sala_dibuja:
; La sala
l12510:	defw l12510_fin,12510		;ac00   12510
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,04fh,02ch,00fh,07fh,029h,02ch,012h,0d9h,028h,00fh,050h,02ch,00fh,028h	;ac04   COPY(0,64)-(79,127),1TO(80,40),3:
	defb 029h,02ch,014h,03ah	;ac1c
	defb 08eh	;ac20   RETURN
	defb 000h
l12510_fin:

sala_mantas:
; El armario de las mantas, con el ruido de la puerta
l12520:	defw l12520_fin,12520		;ac22   12520
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;ac26   _KING(0,0):
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,04fh,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,010h,02ch,00fh,010h,029h	;ac31   COPY(0,0)-(79,63),1TO(16,16),3:
	defb 02ch,014h,03ah	;ac49
	defb 08eh	;ac4c   RETURN
	defb 000h
l12520_fin:

sala_madre:
; El otro armario
l12530:	defw l12530_fin,12530		;ac4e   12530
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;ac52   _KING(0,0):
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,050h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,09fh,029h,02ch,012h,0d9h,028h,00fh,0a0h,02ch,00fh	;ac5d   COPY(160,80)-(223,159),1TO(160,48),3:
	defb 030h,029h,02ch,014h,03ah	;ac75
	defb 08eh	;ac7a   RETURN
	defb 000h
l12530_fin:


; ===== 8. LA ESCALERA =====

escalera:
; F(15), si se ha concentrado
l13000:	defw l13000_fin,13000		;ac7c   13000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;ac80   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;ac88   F(16)=0:
	defb 03ah,08fh,0e6h,023h,033h	;ac90   '#3
	defb 000h
l13000_fin:
; La escalera
l13010:	defw l13010_fin,13010		;ac96   13010
	defb 08dh,00eh,03eh,008h,03ah	;ac9a   GOSUB2110:
	defb 08dh,00eh,0deh,008h,03ah	;ac9f   GOSUB2270:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;aca4   SETPAGE3,3:
	defb 09fh,03ah	;acad   CLS:
	defb 08dh,00eh,0c6h,034h,03ah	;acaf   GOSUB13510:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;acb4   _FO(-1,1)
	defb 000h
l13010_fin:
; La enciende
l13020:	defw l13020_fin,13020		;acbe   13020
	defb 08dh,00eh,034h,008h,03ah	;acc2   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00fh,029h	;acc7   _FI(-1,15)
	defb 000h
l13020_fin:

escalera_menu:
; Tres ordenes
l13030:	defw l13030_fin,13030		;acd2   13030
	defb 020h,08dh,00eh,002h,008h,03ah	;acd6    GOSUB2050:
	defb 043h,04dh,0efh,014h	;acdc   CM=3
	defb 000h
l13030_fin:
; Lee los nombres
l13035:	defw l13035_fin,13035		;ace1   13035
	defb 020h,08ch,00eh,0f0h,032h,03ah	;ace5    RESTORE13040:
	defb 08dh,00eh,0dch,005h,03ah	;aceb   GOSUB1500:
	defb 089h,00eh,0fah,032h	;acf0   GOTO13050
	defb 000h
l13035_fin:
; Mirar, moverse, concentrarse
l13040:	defw l13040_fin,13040		;acf5   13040
	defb 084h,020h,0f0h,0f9h,02ch,092h,0e4h,0deh,093h,09dh,0f9h,02ch,097h,086h,09ch,08dh,093h,0e1h,08dh,093h,09dh,0f9h	;acf9   DATA みる,いと゛うする,きをしゅうちゅうする
	defb 000h
l13040_fin:
;     Moverse
;     Concentrarse
; A donde llevan
l13050:	defw l13050_fin,13050		;ad10   13050
	defb 095h,053h,043h,089h,00eh,004h,033h,02ch,00eh,09ah,033h,02ch,00eh,090h,033h	;ad14   ONSCGOTO13060,13210,13200
	defb 000h
l13050_fin:
; Nota el rencor de alguien. Hace falta haber visto a su madre y concentrarse
l13060:	defw l13060_fin,13060		;ad24   13060
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,011h,0f7h,046h,028h,013h,029h,0efh,011h,0dah	;ad28   IFF(15)=0ORF(2)=0THEN
	defb 04dh,024h,0efh,022h,030h,050h,051h,096h,0e9h,020h,04eh,04fh,086h,020h,096h,0fdh,09ch,0deh,0f9h,0a1h,022h,03ah	;ad38   M$="0PQかの NOを かんし゛る。":
	defb 08dh,00eh,0c8h,000h,03ah	;ad4e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ad53   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ad58   GOSUB500:
	defb 089h,00eh,0e6h,032h	;ad5d   GOTO13030
	defb 000h
l13060_fin:
;     Noto el rencor de alguien.
; Algo cae rodando por la escalera
l13070:	defw l13070_fin,13070		;ad62   13070
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,012h,0dah	;ad66   IFF(15)=1THEN
	defb 08dh,00eh,0f8h,034h,03ah	;ad6f   GOSUB13560:
	defb 04dh,024h,0efh,022h,030h,0a2h,0e5h,0fdh,0e0h,0deh,082h,0a3h,022h,03ah	;ad74   M$="0「なんた゛♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;ad82   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ad87   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ad8c   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,013h,03ah	;ad91   F(15)=2:
	defb 089h,00eh,0e6h,032h	;ad99   GOTO13030
	defb 000h
l13070_fin:
;     "Que es eso?"
; La vista baja
l13080:	defw l13080_fin,13080		;ad9e   13080
	defb 08dh,00eh,0d0h,034h,03ah	;ada2   GOSUB13520:
	defb 04dh,024h,0efh,022h,030h,0a2h,093h,0fch,091h,091h,091h,091h,087h,08fh,080h,0a3h,022h,03ah	;ada7   M$="0「うわああああぁっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;adb9   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;adbe   W=200:
	defb 08dh,00eh,0f4h,001h	;adc3   GOSUB500
	defb 000h
l13080_fin:
;     "Uaaaaaah!"
; Es su padre
l13090:	defw l13090_fin,13090		;adc8   13090
	defb 04dh,024h,0efh,022h,030h,0a2h,0e4h,0a4h,032h,077h,09bh,0fdh,08fh,080h,0a3h,022h,03ah	;adcc   M$="0「と、2wさんっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;addd   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ade2   W=200:
	defb 08dh,00eh,0f4h,001h	;ade7   GOSUB500
	defb 000h
l13090_fin:
;     "P-papa!"
; La vista sube, hasta el demonio de arriba
l13100:	defw l13100_fin,13100		;adec   13100
	defb 08dh,00eh,0dah,034h,03ah	;adf0   GOSUB13530:
	defb 04dh,024h,0efh,022h,030h,0a2h,098h,09fh,08bh,080h,04ah,04bh,0f2h,080h,0f5h,0f9h,09bh,0e8h,08ah,08fh,080h,0a3h,022h,03ah	;adf5   M$="0「くそぉ♠JKめ♠ゆるさねぇっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;ae0d   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ae12   W=200:
	defb 08dh,00eh,0f4h,001h	;ae17   GOSUB500
	defb 000h
l13100_fin:
;     "Maldita sea! Demonios! No os lo perdono!"
; "Espera, Yoshitaka. Tal como estas no puedes ganar"
l13110:	defw l13110_fin,13110		;ae1c   13110
	defb 04dh,024h,0efh,022h,030h,083h,0efh,0e3h,0a4h,06ah,07bh,0a4h,032h,058h,0e9h,095h,0efh,094h,0e3h,0deh,0eah,020h,096h,0e1h	;ae20   M$="0♦まて、j{、2Xのおまえて゛は かちめはない・・・○":
	defb 0f2h,0eah,0e5h,092h,0a5h,0a5h,0a5h,084h,022h,03ah	;ae38
	defb 08dh,00eh,0c8h,000h,03ah	;ae42   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ae47   W=200:
	defb 08dh,00eh,0f4h,001h	;ae4c   GOSUB500
	defb 000h
l13110_fin:
;     "Espera, Yoshitaka. Tal como estas ahora no puedes ganar..."
; "Y que hago?"
l13120:	defw l13120_fin,13120		;ae51   13120
	defb 04dh,024h,0efh,022h,030h,0a2h,09fh,0e9h,09ah,094h,0eah,020h,0bbh,0d1h,0d7h,0b2h,0a5h,0a5h,0a5h,0a1h,031h,032h,09ch,0deh	;ae55   M$="0「そのこえは サムライ・・・。12し゛ゃあ と゛うすれは゛ いいんた゛♠」":
	defb 08ch,091h,020h,0e4h,0deh,093h,09dh,0fah,0eah,0deh,020h,092h,092h,0fdh,0e0h,0deh,080h,0a3h,022h,03ah	;ae6d
	defb 08dh,00eh,0c8h,000h,03ah	;ae81   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ae86   W=200:
	defb 08dh,00eh,0f4h,001h	;ae8b   GOSUB500
	defb 000h
l13120_fin:
;     "Esa voz es la del samurai... / Y entonces, que hago?"
; "Unete a mi"
l13130:	defw l13130_fin,13130		;ae90   13130
	defb 04dh,024h,0efh,022h,030h,083h,09eh,08fh,09ch,08ch,0e4h,020h,061h,062h,09ch,0e3h,0a4h,04ah,04bh,086h,04dh,09dh,0e9h,0e0h	;ae94   M$="0♦せっしゃと abして、JKをMすのた゛♠1RSは それしかない♠○":
	defb 0deh,080h,031h,052h,053h,0eah,020h,09fh,0fah,09ch,096h,0e5h,092h,080h,084h,022h,03ah	;aeac
	defb 08dh,00eh,0c8h,000h,03ah	;aebd   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;aec2   W=200:
	defb 08dh,00eh,0f4h,001h	;aec7   GOSUB500
	defb 000h
l13130_fin:
;     "Unete a mi y acabemos con los demonios! / No hay otra manera!"
; "Por que tenemos que unirnos?"
l13140:	defw l13140_fin,13140		;aecc   13140
	defb 04dh,024h,0efh,022h,030h,0a2h,0e5h,0fdh,0e3h,0deh,0a4h,061h,062h,09ch,0e5h,097h,08ch,0e5h,0fdh,0e5h,092h,0fdh,0e0h,0deh	;aed0   M$="0「なんて゛、abしなきゃなんないんた゛よっ♠」":
	defb 0f6h,08fh,080h,0a3h,022h,03ah	;aee8
	defb 08dh,00eh,0c8h,000h,03ah	;aeee   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;aef3   W=200:
	defb 08dh,00eh,0f4h,001h	;aef8   GOSUB500
	defb 000h
l13140_fin:
;     "Y por que tenemos que unirnos?"
; "No hay tiempo. Yo no puedo salir a tu mundo"
l13150:	defw l13150_fin,13150		;aefd   13150
	defb 04dh,024h,0efh,022h,030h,083h,098h,0deh,09dh,0deh,098h,0deh,09dh,0deh,09ch,0e3h,0f9h,073h,074h,0e3h,0deh,0eah,0e5h,092h	;af01   M$="0♦く゛す゛く゛す゛してるstて゛はない♠1せっしゃには、おぬしのいるTUにVるWか゛ない♠○":
	defb 080h,031h,09eh,08fh,09ch,08ch,0e6h,0eah,0a4h,095h,0e7h,09ch,0e9h,092h,0f9h,054h,055h,0e6h,056h,0f9h,057h,096h,0deh,0e5h	;af19
	defb 092h,080h,084h,022h,03ah	;af31
	defb 08dh,00eh,0c8h,000h,03ah	;af36   GOSUB200:
	defb 057h,0efh,00fh,0fah,03ah	;af3b   W=250:
	defb 08dh,00eh,0f4h,001h	;af40   GOSUB500
	defb 000h
l13150_fin:
;     "No hay tiempo que perder! / No tengo fuerza para salir al espacio y al tiempo en que tu estas!"
; "Con tu fuerza, quiza"
l13160:	defw l13160_fin,13160		;af45   13160
	defb 04dh,024h,0efh,022h,030h,083h,0e0h,0deh,096h,0deh,0a4h,032h,058h,0e9h,0a4h,095h,0e7h,09ch,0e9h,057h,086h,059h,0f8h,0fah	;af49   M$="0♦た゛か゛、2Xの、おぬしのWをYりれは゛、て゛きるかもしれぬ♠21おぬしのuvを すくうためた゛。 abし゛ゃ♠○":
	defb 0eah,0deh,0a4h,0e3h,0deh,097h,0f9h,096h,0f3h,09ch,0fah,0e7h,080h,032h,031h,095h,0e7h,09ch,0e9h,075h,076h,086h,020h,09dh	;af61
	defb 098h,093h,0e0h,0f2h,0e0h,0deh,0a1h,020h,061h,062h,09ch,0deh,08ch,080h,084h,022h,03ah	;af79
	defb 08dh,00eh,0c8h,000h,03ah	;af8a   GOSUB200:
	defb 057h,0efh,01ch,02ch,001h,03ah	;af8f   W=300:
	defb 08dh,00eh,0f4h,001h	;af95   GOSUB500
	defb 000h
l13160_fin:
;     "Pero si me prestas la tuya, quiza pueda! / Es para salvar tu mundo. Unamonos!"
; "Vale! Une lo que quieras!"
l13170:	defw l13170_fin,13170		;af9a   13170
	defb 04dh,024h,0efh,022h,030h,0a2h,0fch,096h,08fh,0e0h,0f6h,080h,020h,061h,062h,0e3h,0deh,0f3h,0a4h,0e5h,0fdh,0e3h,0deh,0f3h	;af9e   M$="0「わかったよ♠ abて゛も、なんて゛もしろよ♠」":
	defb 09ch,0fbh,0f6h,080h,0a3h,022h,03ah	;afb6
	defb 08dh,00eh,0c8h,000h,03ah	;afbd   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;afc2   W=200:
	defb 08dh,00eh,0f4h,001h	;afc7   GOSUB500
	defb 000h
l13170_fin:
;     "Vale! Unete o haz lo que quieras!"
; Cambia de motor y al acto 4
l13180:	defw l13180_fin,13180		;afcc   13180
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,01eh,029h,03ah	;afd0   _MGSND(4,&H80,30):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;afe1   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;afec   GOSUB2110:
	defb 09fh,03ah	;aff1   CLS:
	defb 0bdh,0efh,08ch,03ah	;aff3   COLOR=RESTORE:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;aff7   _CLRSD:
	defb 08ah,022h,073h,074h,075h,070h,034h,02eh,062h,061h,073h,022h	;affe   RUN"stup4.bas"
	defb 000h
l13180_fin:
; Concentrarse: un fogonazo. F(15) a 1
l13200:	defw l13200_fin,13200		;b00b   13200
	defb 04dh,024h,0efh,022h,030h,0a2h,0eah,087h,08fh,080h,0a3h,022h,03ah	;b00f   M$="0「はぁっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;b01c   GOSUB200:
	defb 0bdh,0efh,028h,012h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;b021   COLOR=(1,7,7,7):
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h,03ah	;b02d   _SOUT(&H22):
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;b038   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;b042   COLOR=(1,I,I,I):
	defb 083h,03ah	;b04e   NEXT:
	defb 057h,0efh,00fh,0c8h,03ah	;b050   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b055   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;b05a   F(15)=1:
	defb 089h,00eh,0e6h,032h	;b062   GOTO13030
	defb 000h
l13200_fin:
;     "Haaa!"
; Moverse: "A donde?", si ya ha visto a su madre
l13210:	defw l13210_fin,13210		;b067   13210
	defb 08bh,046h,028h,013h,029h,0efh,012h,0dah	;b06b   IFF(2)=1THEN
	defb 04dh,024h,0efh,022h,030h,0e4h,0deh,09ah,0edh,082h,080h,022h,03ah	;b073   M$="0と゛こへ♣♠":
	defb 08dh,00eh,0c8h,000h,03ah	;b080   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b085   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b08a   GOSUB500:
	defb 089h,00eh,0e6h,032h	;b08f   GOTO13030
	defb 03ah,0a1h,00eh,010h,027h	;b093   ELSE10000
	defb 000h
l13210_fin:
;     Adonde?
; Los dibujos de la escalera
l13500:	defw l13500_fin,13500		;b099   13500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;b09d   '#a
	defb 000h
l13500_fin:

escalera_dibuja:
; La escalera
l13510:	defw l13510_fin,13510		;b0a3   13510
	defb 0d6h,028h,00fh,050h,02ch,00fh,058h,029h,0f2h,028h,00fh,08fh,02ch,00fh,09fh,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh	;b0a7   COPY(80,88)-(143,159),1TO(96,32),3:
	defb 020h,029h,02ch,014h,03ah	;b0bf
	defb 08eh	;b0c4   RETURN
	defb 000h
l13510_fin:

escalera_baja:
; Baja punto a punto
l13520:	defw l13520_fin,13520		;b0c6   13520
	defb 082h,049h,0efh,00fh,058h,0d9h,00fh,078h,03ah	;b0ca   FORI=88TO120:
	defb 0d6h,028h,00fh,050h,02ch,049h,029h,0f2h,028h,00fh,08fh,02ch,00fh,047h,0f1h,049h,029h,02ch,012h,0d9h,028h,00fh,060h,02ch	;b0d3   COPY(80,I)-(143,71+I),1TO(96,32),3:
	defb 00fh,020h,029h,02ch,014h,03ah	;b0eb
	defb 083h,03ah	;b0f1   NEXT:
	defb 08eh	;b0f3   RETURN
	defb 000h
l13520_fin:

escalera_sube:
; Y sube
l13530:	defw l13530_fin,13530		;b0f5   13530
	defb 082h,049h,0efh,00fh,078h,0d9h,00fh,040h,0dch,0f2h,012h,03ah	;b0f9   FORI=120TO64STEP-1:
	defb 0d6h,028h,00fh,050h,02ch,049h,029h,0f2h,028h,00fh,08fh,02ch,00fh,047h,0f1h,049h,029h,02ch,012h,0d9h,028h,00fh,060h,02ch	;b105   COPY(80,I)-(143,71+I),1TO(96,32),3:
	defb 00fh,020h,029h,02ch,014h,03ah	;b11d
	defb 083h,03ah	;b123   NEXT:
	defb 08eh	;b125   RETURN
	defb 000h
l13530_fin:

escalera_fondo:
; El fondo, a la pagina 0
l13540:	defw l13540_fin,13540		;b127   13540
	defb 0d6h,028h,00fh,050h,02ch,00fh,058h,029h,0f2h,028h,00fh,08fh,02ch,00fh,09fh,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h	;b12b   COPY(80,88)-(143,159),1TO(0,120),0:
	defb 029h,02ch,011h,03ah	;b143
	defb 08eh	;b147   RETURN
	defb 000h
l13540_fin:

escalera_copia:
; Lo montado, a la pantalla
l13550:	defw l13550_fin,13550		;b149   13550
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,03fh,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,060h,02ch,00fh,020h	;b14d   COPY(0,120)-(63,191),0TO(96,32),3:
	defb 029h,02ch,014h,03ah	;b165
	defb 08eh	;b169   RETURN
	defb 000h
l13550_fin:

escalera_rueda:
; La cabeza cae en tres dibujos, cada vez mas grande. El primero
l13560:	defw l13560_fin,13560		;b16b   13560
	defb 08dh,00eh,0e4h,034h,03ah	;b16f   GOSUB13540:
	defb 0d6h,028h,00fh,090h,02ch,00fh,048h,029h,0f2h,028h,00fh,09fh,02ch,00fh,057h,029h,02ch,012h,0d9h,028h,00fh,018h,02ch,00fh	;b174   COPY(144,72)-(159,87),1TO(24,120),0,TPSET:
	defb 078h,029h,02ch,011h,02ch,054h,0c2h,03ah	;b18c
	defb 08dh,00eh,0eeh,034h	;b194   GOSUB13550
	defb 000h
l13560_fin:
; El segundo
l13570:	defw l13570_fin,13570		;b199   13570
	defb 08dh,00eh,0e4h,034h,03ah	;b19d   GOSUB13540:
	defb 0d6h,028h,00fh,090h,02ch,00fh,058h,029h,0f2h,028h,00fh,09fh,02ch,00fh,067h,029h,02ch,012h,0d9h,028h,00fh,018h,02ch,00fh	;b1a2   COPY(144,88)-(159,103),1TO(24,136),0,TPSET:
	defb 088h,029h,02ch,011h,02ch,054h,0c2h,03ah	;b1ba
	defb 08dh,00eh,0eeh,034h	;b1c2   GOSUB13550
	defb 000h
l13570_fin:
; El tercero
l13580:	defw l13580_fin,13580		;b1c7   13580
	defb 08dh,00eh,0e4h,034h,03ah	;b1cb   GOSUB13540:
	defb 0d6h,028h,00fh,090h,02ch,00fh,068h,029h,0f2h,028h,00fh,09fh,02ch,00fh,07fh,029h,02ch,012h,0d9h,028h,00fh,018h,02ch,00fh	;b1d0   COPY(144,104)-(159,127),1TO(24,152),0,TPSET:
	defb 098h,029h,02ch,011h,02ch,054h,0c2h,03ah	;b1e8
	defb 08dh,00eh,0eeh,034h	;b1f0   GOSUB13550
	defb 000h
l13580_fin:
; Y desaparece
l13590:	defw l13590_fin,13590		;b1f5   13590
	defb 08dh,00eh,0e4h,034h,03ah	;b1f9   GOSUB13540:
	defb 08dh,00eh,0eeh,034h,03ah	;b1fe   GOSUB13550:
	defb 08eh	;b203   RETURN
	defb 000h
l13590_fin:

; No hay mas lineas
	defw 00000h		;b205
