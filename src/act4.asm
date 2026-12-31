; MEGAZ MONKEY DO - MSX2 (MONKEYDO, COMPILE, 1989) - ACT4.BAS: la pelea, 350 lineas
; El mismo programa, solo en texto: src/act4.bas. Generado por tools/programa.py con las notas de src/act4.notes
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
;   X     un numero al azar; en la aparicion final, cual de los tres dibujos toca
;   X2    el punto de la pantalla donde cae la letra
;   Y     otro numero al azar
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
	defb 089h,020h,00eh,0a0h,00fh	;8083   GOTO 4000
	defb 000h
l100_fin:


; ===== ESCRIBIR UN MENSAJE =====

mensaje:
; Escribe M$ letra a letra en tres renglones de 23. Dentro van ordenes: 0 borra, 1 cambia de renglon y 2 hace una pausa
l200:	defw l200_fin,200		;8089   200
	defb 03ah,08fh,0e6h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh	;808d   ' メッセーシ゛
	defb 000h
l200_fin:
;     Mensajes
; Empieza arriba a la izquierda
l210:	defw l210_fin,210		;8098   210
	defb 04dh,058h,0efh,012h,03ah	;809c   MX=1:
	defb 04dh,059h,0efh,012h	;80a1   MY=1
	defb 000h
l210_fin:

mensaje_letra:
; Las que quedan
l220:	defw l220_fin,220		;80a6   220
	defb 04dh,04dh,0efh,0ffh,092h,028h,04dh,024h,029h	;80aa   MM=LEN(M$)
	defb 000h
l220_fin:
; No queda ninguna
l230:	defw l230_fin,230		;80b4   230
	defb 08bh,04dh,04dh,0efh,011h,0dah	;80b8   IFMM=0THEN
	defb 08eh	;80be   RETURN
	defb 000h
l230_fin:
; La primera
l240:	defw l240_fin,240		;80c0   240
	defb 04dh,031h,024h,0efh,0ffh,081h,028h,04dh,024h,02ch,012h,029h	;80c4   M1$=LEFT$(M$,1)
	defb 000h
l240_fin:
; Las seis que no se dibujan como las demas: las tres ordenes, el espacio, la coma y el punto
l245:	defw l245_fin,245		;80d1   245
	defb 047h,058h,0efh,0e5h,028h,022h,030h,031h,032h,020h,0a4h,0a1h,022h,02ch,04dh,031h,024h,029h,03ah	;80d5   GX=INSTR("012 、。",M1$):
	defb 095h,047h,058h,089h,00eh,0fah,000h,02ch,00eh,004h,001h,02ch,00eh,00eh,001h,02ch,00eh,018h,001h,02ch,00eh,022h,001h,02ch	;80e8   ONGXGOTO250,260,270,280,290,290
	defb 00eh,022h,001h	;8100
	defb 000h
l245_fin:
; Una letra normal
l248:	defw l248_fin,248		;8104   248
	defb 089h,00eh,02ch,001h	;8108   GOTO300
	defb 000h
l248_fin:
; Un 0: borra los tres renglones
l250:	defw l250_fin,250		;810d   250
	defb 0afh,028h,00fh,018h,02ch,00fh,088h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;8111   LINE(24,136)-(231,191),0,BF:
	defb 089h,00eh,054h,001h	;8127   GOTO340
	defb 000h
l250_fin:
; Un 1: al renglon de abajo; desde el tercero, hay que subir el texto
l260:	defw l260_fin,260		;812c   260
	defb 04dh,058h,0efh,012h,03ah	;8130   MX=1:
	defb 04dh,059h,0efh,04dh,059h,0f1h,012h,03ah	;8135   MY=MY+1:
	defb 08bh,04dh,059h,0eeh,014h,0dah	;813d   IFMY>3THEN
	defb 04dh,024h,0efh,0ffh,082h,028h,04dh,024h,02ch,04dh,04dh,0f2h,012h,029h,03ah	;8143   M$=RIGHT$(M$,MM-1):
	defb 089h,00eh,0d6h,001h	;8152   GOTO470
	defb 03ah,0a1h,089h,00eh,054h,001h	;8156   ELSEGOTO340
	defb 000h
l260_fin:
; Un 2: una pausa, que se salta con la barra o el boton
l270:	defw l270_fin,270		;815d   270
	defb 057h,0efh,00fh,03ch,03ah	;8161   W=60:
	defb 08dh,00eh,0f4h,001h,03ah	;8166   GOSUB500:
	defb 089h,00eh,054h,001h	;816b   GOTO340
	defb 000h
l270_fin:
; Un espacio: al principio de un renglon no cuenta
l280:	defw l280_fin,280		;8170   280
	defb 08bh,04dh,058h,0efh,012h,0dah	;8174   IFMX=1THEN
	defb 089h,00eh,054h,001h	;817a   GOTO340
	defb 03ah,0a1h,089h,00eh,04ah,001h	;817e   ELSEGOTO330
	defb 000h
l280_fin:
; Una coma o un punto nunca abren renglon: vuelven al final del anterior
l290:	defw l290_fin,290		;8185   290
	defb 08bh,04dh,058h,0efh,012h,0dah	;8189   IFMX=1THEN
	defb 04dh,058h,0efh,00fh,018h,03ah	;818f   MX=24:
	defb 04dh,059h,0efh,04dh,059h,0f2h,012h	;8195   MY=MY-1
	defb 000h
l290_fin:
; Los dibujos de las letras empiezan en el caracter 64: 32 por fila, de 8 x 16
l300:	defw l300_fin,300		;819d   300
	defb 04dh,043h,0efh,0ffh,095h,028h,04dh,031h,024h,029h,0f2h,00fh,01fh	;81a1   MC=ASC(M1$)-31
	defb 000h
l300_fin:
; Columna y fila del dibujo. Las dos primeras filas son los kanji de la escena, puestos en el sitio de las letras latinas
l310:	defw l310_fin,310		;81af   310
	defb 047h,058h,0efh,04dh,043h,0fbh,00fh,020h,0f2h,012h,03ah	;81b3   GX=MCMOD32-1:
	defb 047h,059h,0efh,04dh,043h,0fch,00fh,020h,0f2h,012h	;81be   GY=MC\32-1
	defb 000h
l310_fin:
; El resto 0 es la ultima columna de la fila de antes
l315:	defw l315_fin,315		;81c9   315
	defb 08bh,047h,058h,0f0h,011h,0dah	;81cd   IFGX<0THEN
	defb 047h,058h,0efh,00fh,01fh,03ah	;81d3   GX=31:
	defb 047h,059h,0efh,047h,059h,0f2h,012h	;81d9   GY=GY-1
	defb 000h
l315_fin:
; En puntos; en la pantalla hay un punto de aire entre letras y dos entre renglones
l318:	defw l318_fin,318		;81e1   318
	defb 047h,058h,0efh,047h,058h,0f3h,019h,03ah	;81e5   GX=GX*8:
	defb 047h,059h,0efh,047h,059h,0f3h,00fh,010h,03ah	;81ed   GY=GY*16:
	defb 058h,032h,0efh,04dh,058h,0f3h,019h,0f1h,04dh,058h,0f1h,00fh,00fh,03ah	;81f6   X2=MX*8+MX+15:
	defb 059h,032h,0efh,04dh,059h,0f3h,00fh,010h,0f1h,00fh,078h,0f1h,028h,04dh,059h,0f2h,012h,029h,0f3h,013h	;8204   Y2=MY*16+120+(MY-1)*2
	defb 000h
l318_fin:
; Copia la letra desde la pagina 0, sin su fondo
l320:	defw l320_fin,320		;8219   320
	defb 0d6h,028h,047h,058h,02ch,047h,059h,029h,0f2h,028h,047h,058h,0f1h,018h,02ch,047h,059h,0f1h,00fh,00fh,029h,02ch,011h,0d9h	;821d   COPY(GX,GY)-(GX+7,GY+15),0TO(X2,Y2),3,TPSET
	defb 028h,058h,032h,02ch,059h,032h,029h,02ch,014h,02ch,054h,0c2h	;8235
	defb 000h
l320_fin:
; A la columna siguiente, y tras la 23, al otro renglon
l330:	defw l330_fin,330		;8242   330
	defb 04dh,058h,0efh,04dh,058h,0f1h,012h,03ah	;8246   MX=MX+1:
	defb 08bh,04dh,058h,0eeh,00fh,017h,0dah	;824e   IFMX>23THEN
	defb 04dh,059h,0efh,04dh,059h,0f1h,012h,03ah	;8255   MY=MY+1:
	defb 04dh,058h,0efh,012h	;825d   MX=1
	defb 000h
l330_fin:
; Tras el tercero, a subir el texto
l335:	defw l335_fin,335		;8262   335
	defb 08bh,04dh,059h,0eeh,014h,0dah	;8266   IFMY>3THEN
	defb 020h,00eh,0d6h,001h	;826c    470
	defb 000h
l335_fin:
; Quita la letra escrita
l340:	defw l340_fin,340		;8271   340
	defb 04dh,024h,0efh,0ffh,082h,028h,04dh,024h,02ch,04dh,04dh,0f2h,012h,029h	;8275   M$=RIGHT$(M$,MM-1)
	defb 000h
l340_fin:
; Mira la que viene
l350:	defw l350_fin,350		;8284   350
	defb 04dh,031h,024h,0efh,0ffh,081h,028h,04dh,024h,02ch,012h,029h	;8288   M1$=LEFT$(M$,1)
	defb 000h
l350_fin:
; El dakuten y el handakuten van encima de la que se acaba de poner
l360:	defw l360_fin,360		;8295   360
	defb 08bh,04dh,031h,024h,0efh,022h,0deh,022h,0f7h,04dh,031h,024h,0efh,022h,0dfh,022h,0dah	;8299   IFM1$="゛"ORM1$="゜"THEN
	defb 089h,00eh,090h,001h	;82aa   GOTO400
	defb 000h
l360_fin:
; Apagada: con ella, la barra cortaria el mensaje
l380:	defw l380_fin,380		;82af   380
	defb 03ah,08fh,0e6h,049h,046h,053h,054h,052h,049h,047h,028h,04eh,029h,054h,048h,045h,04eh,052h,045h,054h,055h,052h,04eh	;82b3   'IFSTRIG(N)THENRETURN
	defb 000h
l380_fin:
; Otra letra
l390:	defw l390_fin,390		;82cb   390
	defb 089h,020h,00eh,0dch,000h	;82cf   GOTO 220
	defb 000h
l390_fin:
; El signo: su dibujo esta en el juego como una letra mas
l400:	defw l400_fin,400		;82d5   400
	defb 04dh,043h,0efh,0ffh,095h,028h,04dh,031h,024h,029h,0f2h,00fh,01fh	;82d9   MC=ASC(M1$)-31
	defb 000h
l400_fin:
; Vuelve a la columna de la letra anterior
l410:	defw l410_fin,410		;82e7   410
	defb 047h,058h,0efh,04dh,043h,0fbh,00fh,020h,0f2h,012h,03ah	;82eb   GX=MCMOD32-1:
	defb 047h,059h,0efh,04dh,043h,0fch,00fh,020h,0f2h,012h,03ah	;82f6   GY=MC\32-1:
	defb 04dh,058h,0efh,04dh,058h,0f2h,012h,03ah	;8301   MX=MX-1:
	defb 08bh,04dh,058h,0f0h,012h,0dah	;8309   IFMX<1THEN
	defb 04dh,059h,0efh,04dh,059h,0f2h,012h,03ah	;830f   MY=MY-1:
	defb 04dh,058h,0efh,00fh,017h	;8317   MX=23
	defb 000h
l410_fin:
; La misma cuenta de la ultima columna
l415:	defw l415_fin,415		;831d   415
	defb 08bh,047h,058h,0f0h,011h,0dah	;8321   IFGX<0THEN
	defb 047h,058h,0efh,00fh,01fh,03ah	;8327   GX=31:
	defb 047h,059h,0efh,047h,059h,0f2h,012h	;832d   GY=GY-1
	defb 000h
l415_fin:
; El mismo sitio en puntos
l418:	defw l418_fin,418		;8335   418
	defb 047h,058h,0efh,047h,058h,0f3h,019h,03ah	;8339   GX=GX*8:
	defb 047h,059h,0efh,047h,059h,0f3h,00fh,010h,03ah	;8341   GY=GY*16:
	defb 058h,032h,0efh,04dh,058h,0f3h,019h,0f1h,04dh,058h,0f1h,00fh,00fh,03ah	;834a   X2=MX*8+MX+15:
	defb 059h,032h,0efh,04dh,059h,0f3h,00fh,010h,0f1h,00fh,078h,0f1h,028h,04dh,059h,0f2h,012h,029h,0f3h,013h	;8358   Y2=MY*16+120+(MY-1)*2
	defb 000h
l418_fin:
; Lo mezcla con OR, para no borrar la letra que hay debajo
l420:	defw l420_fin,420		;836d   420
	defb 0d6h,028h,047h,058h,02ch,047h,059h,029h,0f2h,028h,047h,058h,0f1h,018h,02ch,047h,059h,0f1h,00fh,00fh,029h,02ch,011h,0d9h	;8371   COPY(GX,GY)-(GX+7,GY+15),0TO(X2,Y2),3,TOR
	defb 028h,058h,032h,02ch,059h,032h,029h,02ch,014h,02ch,0d9h,052h	;8389
	defb 000h
l420_fin:
; Y sigue donde iba
l430:	defw l430_fin,430		;8396   430
	defb 04dh,058h,0efh,04dh,058h,0f1h,012h,03ah	;839a   MX=MX+1:
	defb 08bh,04dh,058h,0eeh,00fh,017h,0dah	;83a2   IFMX>23THEN
	defb 04dh,059h,0efh,04dh,059h,0f1h,012h,03ah	;83a9   MY=MY+1:
	defb 04dh,058h,0efh,012h	;83b1   MX=1
	defb 000h
l430_fin:
; Quita dos: la letra y su signo
l440:	defw l440_fin,440		;83b6   440
	defb 04dh,024h,0efh,0ffh,082h,028h,04dh,024h,02ch,04dh,04dh,0f2h,013h,029h	;83ba   M$=RIGHT$(M$,MM-2)
	defb 000h
l440_fin:
; Tras el tercer renglon, a subir
l450:	defw l450_fin,450		;83c9   450
	defb 08bh,04dh,059h,0eeh,014h,0dah	;83cd   IFMY>3THEN
	defb 020h,00eh,0d6h,001h	;83d3    470
	defb 000h
l450_fin:
; Otra letra
l460:	defw l460_fin,460		;83d8   460
	defb 089h,020h,00eh,0dch,000h	;83dc   GOTO 220
	defb 000h
l460_fin:
; Sube el texto dos puntos, nueve veces: un renglon entero
l470:	defw l470_fin,470		;83e2   470
	defb 082h,049h,0efh,011h,0d9h,019h,03ah	;83e6   FORI=0TO8:
	defb 0d6h,028h,00fh,018h,02ch,00fh,08ah,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,014h,0d9h,028h,00fh,018h,02ch,00fh	;83ed   COPY(24,138)-(231,191),3TO(24,136),3
	defb 088h,029h,02ch,014h	;8405
	defb 000h
l470_fin:
; Limpia el ultimo renglon y sigue escribiendo en el
l480:	defw l480_fin,480		;840a   480
	defb 0afh,028h,00fh,018h,02ch,00fh,0bbh,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;840e   LINE(24,187)-(231,191),0,BF:
	defb 083h,03ah	;8424   NEXT:
	defb 04dh,058h,0efh,012h,03ah	;8426   MX=1:
	defb 04dh,059h,0efh,014h,03ah	;842b   MY=3:
	defb 089h,00eh,0dch,000h	;8430   GOTO220
	defb 000h
l480_fin:


; ===== ESPERAR =====

espera_o_boton:
; Espera W vueltas; la barra o el boton la cortan
l500:	defw l500_fin,500		;8435   500
	defb 03ah,08fh,0e6h,020h,057h,041h,049h,054h	;8439   ' WAIT
	defb 000h
l500_fin:
; Mira los dos mandos en cada vuelta
l510:	defw l510_fin,510		;8442   510
	defb 082h,057h,031h,0efh,011h,0d9h,057h,03ah	;8446   FORW1=0TOW:
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;844e   FORI=0TO1:
	defb 08bh,0ffh,0a3h,028h,049h,029h,0f0h,0eeh,011h,0dah	;8455   IFSTRIG(I)<>0THEN
	defb 057h,031h,0efh,057h	;845f   W1=W
	defb 000h
l510_fin:
; W1 llega a W antes de tiempo si se ha pulsado
l520:	defw l520_fin,520		;8464   520
	defb 083h,03ah	;8468   NEXT:
	defb 083h,03ah	;846a   NEXT:
	defb 08eh	;846c   RETURN
	defb 000h
l520_fin:

espera:
; La misma espera, sin poder cortarla
l530:	defw l530_fin,530		;846e   530
	defb 082h,057h,031h,0efh,011h,0d9h,057h,03ah	;8472   FORW1=0TOW:
	defb 083h,03ah	;847a   NEXT:
	defb 08eh	;847c   RETURN
	defb 000h
l530_fin:

nada:
; Aqui viene Control-Stop: se queda como estaba
l590:	defw l590_fin,590		;847e   590
	defb 08eh	;8482   RETURN
	defb 000h
l590_fin:


; ===== LA MUSICA =====

musica:
; Cambia de musica: SN dice cual
l600:	defw l600_fin,600		;8484   600   (nadie salta aqui)
	defb 03ah,08fh,0e6h,020h,053h,04fh,055h,04eh,044h,020h,043h,041h,04ch,04ch	;8488   ' SOUND CALL
	defb 000h
l600_fin:
; Apaga la que suena, espera a que se calle y corta
l610:	defw l610_fin,610		;8497   610   (nadie salta aqui)
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,028h,029h,03ah	;849b   _MGSND(4,&H80,40):
	defb 057h,0efh,01ch,0e8h,003h,03ah	;84ac   W=1000:
	defb 08dh,00eh,012h,002h,03ah	;84b2   GOSUB530:
	defb 05fh,043h,04ch,052h,053h,044h	;84b7   _CLRSD
	defb 000h
l610_fin:
; Con 0, silencio
l615:	defw l615_fin,615		;84be   615   (nadie salta aqui)
	defb 08bh,053h,04eh,0efh,011h,0dah	;84c2   IFSN=0THEN
	defb 08eh	;84c8   RETURN
	defb 000h
l615_fin:
; La nueva
l630:	defw l630_fin,630		;84ca   630   (nadie salta aqui)
	defb 05fh,053h,04fh,055h,054h,028h,053h,04eh,02ch,011h,029h,03ah	;84ce   _SOUT(SN,0):
	defb 08eh	;84da   RETURN
	defb 000h
l630_fin:


; ===== SI FALLA EL DISCO =====

error_de_disco:
; Cualquier error del BASIC acaba aqui
l800:	defw l800_fin,800		;84dc   800
	defb 03ah,08fh,0e6h,020h,045h,052h,052h,04fh,052h	;84e0   ' ERROR
	defb 000h
l800_fin:
; Enciende la pantalla con sus colores, por si estaba apagada
l805:	defw l805_fin,805		;84ea   805
	defb 0bdh,0efh,08ch,03ah	;84ee   COLOR=RESTORE:
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f7h,00ch,040h,000h	;84f2   VDP(1)=VDP(1)OR&H40
	defb 000h
l805_fin:
; 70: no hay disco en la unidad
l810:	defw l810_fin,810		;8500   810
	defb 08bh,0e2h,0efh,00fh,046h,0dah	;8504   IFERR=70THEN
	defb 00eh,052h,003h	;850a   850
	defb 000h
l810_fin:
; 53: el fichero no esta
l820:	defw l820_fin,820		;850e   820
	defb 08bh,0e2h,0efh,00fh,035h,0dah	;8512   IFERR=53THEN
	defb 00eh,05ch,003h	;8518   860
	defb 000h
l820_fin:
; 69: no se puede leer
l830:	defw l830_fin,830		;851c   830
	defb 08bh,0e2h,0efh,00fh,045h,0dah	;8520   IFERR=69THEN
	defb 00eh,066h,003h	;8526   870
	defb 000h
l830_fin:
; Con los demas no hay arreglo: que el BASIC lo ensenie y pare
l840:	defw l840_fin,840		;852a   840
	defb 095h,0a6h,089h,00eh,000h,000h	;852e   ONERRORGOTO0
	defb 000h
l840_fin:
; Pide que se meta el disco
l850:	defw l850_fin,850		;8535   850
	defb 04dh,024h,0efh,022h,030h,0c3h,0deh,0a8h,0bdh,0b8h,096h,0deh,020h,0eah,092h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,031h,032h	;8539   M$="0テ゛ィスクか゛ はいっていません。12テ゛ィスクをいれて、キーをおしてくた゛さい。":
	defb 0c3h,0deh,0a8h,0bdh,0b8h,086h,092h,0fah,0e3h,0a4h,0b7h,0b0h,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h,03ah	;8551
	defb 08dh,00eh,0c8h,000h,03ah	;8569   GOSUB200:
	defb 089h,00eh,070h,003h	;856e   GOTO880
	defb 000h
l850_fin:
;     No hay disco. / Mete el disco y pulsa una tecla.
; Dice que ese disco no es
l860:	defw l860_fin,860		;8573   860
	defb 04dh,024h,0efh,022h,030h,0c3h,0deh,0a8h,0bdh,0b8h,096h,0deh,0e1h,096h,0deh,092h,0efh,09dh,0a1h,032h,031h,0c3h,0deh,0a8h	;8577   M$="0テ゛ィスクか゛ちか゛います。21テ゛ィスクをいれて、キーをおしてくた゛さい。":
	defb 0bdh,0b8h,086h,092h,0fah,0e3h,0a4h,0b7h,0b0h,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h,03ah	;858f
	defb 08dh,00eh,0c8h,000h,03ah	;85a4   GOSUB200:
	defb 089h,00eh,070h,003h	;85a9   GOTO880
	defb 000h
l860_fin:
;     Este disco no es. / Mete el disco y pulsa una tecla.
; "El disco esta roto. No hay nada que hacer", y lo repite para siempre
l870:	defw l870_fin,870		;85ae   870
	defb 04dh,024h,0efh,022h,030h,0c3h,0deh,0a8h,0bdh,0b8h,096h,0deh,09ah,0fch,0fah,0e3h,092h,0efh,09dh,021h,021h,031h,0c0h,0deh	;85b2   M$="0テ゛ィスクか゛こわれています!!1タ゛メタ゛、コリャ。":
	defb 0d2h,0c0h,0deh,0a4h,0bah,0d8h,0ach,0a1h,022h,03ah	;85ca
	defb 08dh,00eh,0c8h,000h,03ah	;85d4   GOSUB200:
	defb 089h,00eh,066h,003h	;85d9   GOTO870
	defb 000h
l870_fin:
;     El disco esta roto!! / Nada, no hay manera.
; Con la barra, repite la orden que fallo
l880:	defw l880_fin,880		;85de   880
	defb 08bh,0ffh,0a3h,028h,04eh,029h,0dah	;85e2   IFSTRIG(N)THEN
	defb 0a7h	;85e9   RESUME
	defb 000h
l880_fin:
; Mientras no se pulse, aqui
l890:	defw l890_fin,890		;85eb   890
	defb 089h,00eh,070h,003h	;85ef   GOTO880
	defb 000h
l890_fin:


; ===== MOVER LA VENTANA =====
; Con el bloqueo de mayusculas puesto, los cursores mueven la ventana de ordenes
l900:	defw l900_fin,900		;85f4   900
	defb 03ah,08fh,0e6h,057h,049h,04eh,044h,04fh,057h	;85f8   'WINDOW
	defb 000h
l900_fin:
; La pinta entera en su sitio
l910:	defw l910_fin,910		;8602   910
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,05fh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h,028h	;8606   COPY(0,112)-(95,CM*8+127),0TO(CX*8,CY*8),3,TPSET
	defb 043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,02ch,054h,0c2h	;861e
	defb 000h
l910_fin:
; Teclado y mando
l920:	defw l920_fin,920		;862e   920
	defb 057h,0efh,011h,03ah	;8632   W=0:
	defb 057h,031h,0efh,011h,03ah	;8636   W1=0:
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;863b   FORI=0TO1:
	defb 053h,030h,0efh,0ffh,0a2h,028h,049h,029h	;8642   S0=STICK(I)
	defb 000h
l920_fin:
; Al quitar las mayusculas, vuelve al menu
l925:	defw l925_fin,925		;864b   925
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,011h,0dah	;864f   IFPEEK(&HFCAB)=0THEN
	defb 00eh,018h,006h	;865a   1560
	defb 000h
l925_fin:
; Arriba, tambien en diagonal
l930:	defw l930_fin,930		;865e   930
	defb 08bh,053h,030h,0efh,012h,0f7h,053h,030h,0efh,013h,0f7h,053h,030h,0efh,019h,0dah	;8662   IFS0=1ORS0=2ORS0=8THEN
	defb 057h,0efh,0f2h,012h	;8672   W=-1
	defb 000h
l930_fin:
; A la derecha
l940:	defw l940_fin,940		;8677   940
	defb 08bh,053h,030h,0efh,013h,0f7h,053h,030h,0efh,014h,0f7h,053h,030h,0efh,015h,0dah	;867b   IFS0=2ORS0=3ORS0=4THEN
	defb 057h,031h,0efh,012h	;868b   W1=1
	defb 000h
l940_fin:
; Abajo
l950:	defw l950_fin,950		;8690   950
	defb 08bh,053h,030h,0efh,015h,0f7h,053h,030h,0efh,016h,0f7h,053h,030h,0efh,017h,0dah	;8694   IFS0=4ORS0=5ORS0=6THEN
	defb 057h,0efh,012h	;86a4   W=1
	defb 000h
l950_fin:
; A la izquierda
l960:	defw l960_fin,960		;86a8   960
	defb 08bh,053h,030h,0efh,017h,0f7h,053h,030h,0efh,018h,0f7h,053h,030h,0efh,019h,0dah	;86ac   IFS0=6ORS0=7ORS0=8THEN
	defb 057h,031h,0efh,0f2h,012h	;86bc   W1=-1
	defb 000h
l960_fin:
; El otro
l963:	defw l963_fin,963		;86c2   963
	defb 083h	;86c6   NEXT
	defb 000h
l963_fin:
; Nadie la mueve
l965:	defw l965_fin,965		;86c8   965
	defb 08bh,057h,0efh,011h,0f6h,057h,031h,0efh,011h,0dah	;86cc   IFW=0ANDW1=0THEN
	defb 00eh,08eh,003h	;86d6   910
	defb 000h
l965_fin:
; Devuelve el trozo de dibujo que tapaba, guardado en la pagina 0
l970:	defw l970_fin,970		;86da   970
	defb 0d6h,028h,00fh,060h,02ch,00fh,070h,029h,0f2h,028h,00fh,0bfh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h	;86de   COPY(96,112)-(191,CM*8+127),0TO(CX*8,CY*8),3
	defb 028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h	;86f6
	defb 000h
l970_fin:
; El sitio nuevo
l975:	defw l975_fin,975		;8704   975
	defb 043h,059h,0efh,043h,059h,0f1h,057h,03ah	;8708   CY=CY+W:
	defb 043h,058h,0efh,043h,058h,0f1h,057h,031h	;8710   CX=CX+W1
	defb 000h
l975_fin:
; Sin salirse por la izquierda
l980:	defw l980_fin,980		;8719   980
	defb 08bh,043h,058h,0f0h,011h,0dah	;871d   IFCX<0THEN
	defb 043h,058h,0efh,011h	;8723   CX=0
	defb 000h
l980_fin:
; Ni por la derecha: la ventana mide 12 casillas de las 32
l982:	defw l982_fin,982		;8728   982
	defb 08bh,043h,058h,0eeh,00fh,014h,0dah	;872c   IFCX>20THEN
	defb 043h,058h,0efh,00fh,014h	;8733   CX=20
	defb 000h
l982_fin:
; Ni por abajo
l984:	defw l984_fin,984		;8739   984
	defb 08bh,043h,059h,0eeh,00fh,00eh,0dah	;873d   IFCY>14THEN
	defb 043h,059h,0efh,00fh,00eh	;8744   CY=14
	defb 000h
l984_fin:
; Ni por arriba
l986:	defw l986_fin,986		;874a   986
	defb 08bh,043h,059h,0f0h,011h,0dah	;874e   IFCY<0THEN
	defb 043h,059h,0efh,011h	;8754   CY=0
	defb 000h
l986_fin:
; Guarda el dibujo que va a tapar ahora
l988:	defw l988_fin,988		;8759   988
	defb 0d6h,028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h,019h,0f1h,00fh,05fh,02ch,043h,059h	;875d   COPY(CX*8,CY*8)-(CX*8+95,CY*8+CM*8+15),3TO(96,112),0
	defb 0f3h,019h,0f1h,043h,04dh,0f3h,019h,0f1h,00fh,00fh,029h,02ch,014h,0d9h,028h,00fh,060h,02ch,00fh,070h,029h,02ch,011h	;8775
	defb 000h
l988_fin:
; Y mientras sigan puestas, a mirar otra vez
l990:	defw l990_fin,990		;878d   990
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,011h,0dah	;8791   IFPEEK(&HFCAB)=0THEN
	defb 00eh,018h,006h	;879c   1560
	defb 03ah,0a1h,089h,00eh,08eh,003h	;879f   ELSEGOTO910
	defb 000h
l990_fin:


; ===== CARGAR LO COMUN =====

prepara:
; Su comentario dice "ajustes iniciales"
l1000:	defw l1000_fin,1000		;87a6   1000
	defb 03ah,08fh,0e6h,020h,0bch,0aeh,0b7h,0beh,0afh,0c3h,0b2h	;87aa   ' ショキセッテイ
	defb 000h
l1000_fin:
;     Ajustes iniciales
; El canal 1, para escribir con PRINT sobre la pantalla grafica
l1010:	defw l1010_fin,1010		;87b6   1010
	defb 0b0h,022h,047h,052h,050h,03ah,022h,082h,09ch,0b3h,041h,053h,023h,012h	;87ba   OPEN"GRP:"FOROUTPUTAS#1
	defb 000h
l1010_fin:
; Las letras y el marco de la ventana, descomprimidos en la pagina 0
l1040:	defw l1040_fin,1040		;87c9   1040
	defb 020h,0d2h,050h,041h,047h,045h,02ch,014h,03ah	;87cd    SETPAGE,3:
	defb 09fh,03ah	;87d6   CLS:
	defb 0cfh,022h,041h,053h,043h,043h,02eh,043h,04fh,04dh,022h,02ch,053h,03ah	;87d8   BLOAD"ASCC.COM",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,011h,02ch,011h,029h	;87e6   _BIRON(3,0,0,0)
	defb 000h
l1040_fin:
; Repite un trozo de fondo liso cinco veces en la pagina 0: con el se borran las escenas
l1045:	defw l1045_fin,1045		;87f6   1045
	defb 082h,049h,0efh,011h,0d9h,015h,03ah	;87fa   FORI=0TO4:
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,077h,029h,02ch,011h,0d9h,028h,00fh,0c0h,02ch,049h	;8801   COPY(192,96)-(255,119),0TO(192,I*24+120),0:
	defb 0f3h,00fh,018h,0f1h,00fh,078h,029h,02ch,011h,03ah	;8819
	defb 083h	;8823   NEXT
	defb 000h
l1045_fin:
; Los nueve juegos de colores; pone el tercero
l1052:	defw l1052_fin,1052		;8825   1052
	defb 020h,0cfh,022h,041h,032h,02eh,050h,04ch,04ch,022h,03ah	;8829    BLOAD"A2.PLL":
	defb 08dh,00eh,0b6h,008h	;8834   GOSUB2230
	defb 000h
l1052_fin:
; Los kanji de la primera mitad
l1054:	defw l1054_fin,1054		;8839   1054
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;883d   SETPAGE,3:
	defb 0cfh,022h,067h,074h,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;8845   BLOAD"gt-f.dat",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh,03ah	;8853   _KORON:
	defb 09fh	;885a   CLS
	defb 000h
l1054_fin:
; Pagina 3 otra vez
l1055:	defw l1055_fin,1055		;885c   1055
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h	;8860   SETPAGE3,3
	defb 000h
l1055_fin:
; Diez opciones y 21 avisos
l1060:	defw l1060_fin,1060		;8869   1060
	defb 086h,043h,04dh,024h,028h,00fh,00ah,029h,02ch,046h,028h,00fh,014h,029h	;886d   DIMCM$(10),F(20)
	defb 000h
l1060_fin:
; Aqui hubo algo
l1070:	defw l1070_fin,1070		;887c   1070
	defb 03ah,08fh,0e6h	;8880   '
	defb 000h
l1070_fin:
; Los avisos, a cero, salvo los dos ultimos
l1115:	defw l1115_fin,1115		;8884   1115
	defb 082h,049h,0efh,011h,0d9h,00fh,012h,03ah	;8888   FORI=0TO18:
	defb 046h,028h,049h,029h,0efh,011h,03ah	;8890   F(I)=0:
	defb 083h	;8897   NEXT
	defb 000h
l1115_fin:
; Todas las variables nombradas de antemano: el BASIC las encuentra antes
l1120:	defw l1120_fin,1120		;8899   1120
	defb 043h,04dh,0efh,011h,03ah	;889d   CM=0:
	defb 043h,058h,0efh,012h,03ah	;88a2   CX=1:
	defb 043h,059h,0efh,012h,03ah	;88a7   CY=1:
	defb 053h,043h,0efh,011h,03ah	;88ac   SC=0:
	defb 043h,030h,0efh,012h,03ah	;88b1   C0=1:
	defb 043h,031h,0efh,012h,03ah	;88b6   C1=1:
	defb 046h,028h,011h,029h,0efh,016h,03ah	;88bb   F(0)=5:
	defb 057h,0efh,011h,03ah	;88c2   W=0:
	defb 057h,031h,0efh,011h,03ah	;88c6   W1=0:
	defb 053h,04eh,0efh,011h,03ah	;88cb   SN=0:
	defb 053h,049h,0efh,011h,03ah	;88d0   SI=0:
	defb 04dh,04dh,0efh,011h,03ah	;88d5   MM=0:
	defb 04dh,043h,0efh,011h	;88da   MC=0
	defb 000h
l1120_fin:
; Las del texto, igual
l1125:	defw l1125_fin,1125		;88df   1125
	defb 04dh,058h,0efh,011h,03ah	;88e3   MX=0:
	defb 04dh,059h,0efh,011h,03ah	;88e8   MY=0:
	defb 047h,058h,0efh,011h,03ah	;88ed   GX=0:
	defb 047h,059h,0efh,011h,03ah	;88f2   GY=0:
	defb 058h,032h,0efh,011h,03ah	;88f7   X2=0:
	defb 059h,032h,0efh,011h,03ah	;88fc   Y2=0:
	defb 048h,050h,0efh,016h	;8901   HP=5
	defb 000h
l1125_fin:
; R#8 sin el bit 5: el color 0 vuelve a ser transparente. En los listados VDP(9) es el registro 8
l1130:	defw l1130_fin,1130		;8906   1130
	defb 0c8h,028h,01ah,029h,0efh,0c8h,028h,01ah,029h,0f6h,00ch,0dfh,000h	;890a   VDP(9)=VDP(9)AND&HDF
	defb 000h
l1130_fin:
; Y con el bit 1: sin sprites, que aqui no se usan; el VDP copia mas deprisa
l1140:	defw l1140_fin,1140		;8918   1140
	defb 0c8h,028h,01ah,029h,0efh,0c8h,028h,01ah,029h,0f7h,00ch,002h,000h	;891c   VDP(9)=VDP(9)OR&H2
	defb 000h
l1140_fin:
; A la primera escena
l1150:	defw l1150_fin,1150		;892a   1150
	defb 089h,00eh,064h,000h	;892e   GOTO100
	defb 000h
l1150_fin:


; ===== EL MENU DE ORDENES =====

menu:
; Ensenia CM ordenes, leidas de los DATA que se hayan elegido con RESTORE, y devuelve en SC la escogida
l1500:	defw l1500_fin,1500		;8933   1500
	defb 03ah,08fh,0e6h,020h,043h,04fh,04dh,020h,0c3h,0b2h,0b7h,0deh	;8937   ' COM テイキ゛
	defb 000h
l1500_fin:
;     Definir las ordenes
; Lee los nombres
l1510:	defw l1510_fin,1510		;8944   1510
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;8948   FORI=1TOCM:
	defb 087h,049h,024h,03ah	;8950   READI$:
	defb 043h,04dh,024h,028h,049h,029h,0efh,049h,024h,03ah	;8954   CM$(I)=I$:
	defb 083h	;895e   NEXT
	defb 000h
l1510_fin:
; Se monta en la pagina 0, que no se ve; marcada, la primera
l1520:	defw l1520_fin,1520		;8960   1520
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;8964   SETPAGE,0:
	defb 043h,031h,0efh,012h,03ah	;896c   C1=1:
	defb 043h,030h,0efh,012h	;8971   C0=1
	defb 000h
l1520_fin:
; Un renglon vacio de ventana por cada orden
l1530:	defw l1530_fin,1530		;8976   1530
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;897a   FORI=1TOCM:
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,0d9h,028h,011h,02ch,049h,0f3h,019h	;8982   COPY(0,96)-(95,103),0TO(0,I*8+112),0:
	defb 0f1h,00fh,070h,029h,02ch,011h,03ah	;899a
	defb 083h	;89a1   NEXT
	defb 000h
l1530_fin:
; Y el borde de abajo
l1535:	defw l1535_fin,1535		;89a3   1535
	defb 0d6h,028h,011h,02ch,00fh,068h,029h,0f2h,028h,00fh,05fh,02ch,00fh,06fh,029h,02ch,011h,0d9h,028h,011h,02ch,043h,04dh,0f3h	;89a7   COPY(0,104)-(95,111),0TO(0,CM*8+120),0
	defb 019h,0f1h,00fh,078h,029h,02ch,011h	;89bf
	defb 000h
l1535_fin:
; Los nombres, con las letras del propio ordenador
l1540:	defw l1540_fin,1540		;89c7   1540
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;89cb   FORI=1TOCM:
	defb 0c2h,028h,019h,02ch,049h,0f3h,019h,0f1h,00fh,070h,029h,03ah	;89d3   PSET(8,I*8+112):
	defb 091h,023h,012h,02ch,043h,04dh,024h,028h,049h,029h,03ah	;89df   PRINT#1,CM$(I):
	defb 083h,03ah	;89ea   NEXT:
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;89ec   SETPAGE,3
	defb 000h
l1540_fin:
; Guarda lo que la ventana va a tapar
l1550:	defw l1550_fin,1550		;89f4   1550
	defb 0d6h,028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h,019h,0f1h,00fh,05fh,02ch,043h,059h	;89f8   COPY(CX*8,CY*8)-(CX*8+95,CY*8+CM*8+15),3TO(96,112),0
	defb 0f3h,019h,0f1h,043h,04dh,0f3h,019h,0f1h,00fh,00fh,029h,02ch,014h,0d9h,028h,00fh,060h,02ch,00fh,070h,029h,02ch,011h	;8a10
	defb 000h
l1550_fin:
; Y la pone encima
l1560:	defw l1560_fin,1560		;8a28   1560
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,05fh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h,028h	;8a2c   COPY(0,112)-(95,CM*8+127),0TO(CX*8,CY*8),3,TPSET
	defb 043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,02ch,054h,0c2h	;8a44
	defb 000h
l1560_fin:
; Marca la orden cambiando sus colores con XOR
l1570:	defw l1570_fin,1570		;8a54   1570
	defb 0afh,028h,043h,058h,0f3h,019h,0f1h,019h,02ch,043h,059h,0f3h,019h,0f1h,043h,031h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h	;8a58   LINE(CX*8+8,CY*8+C1*8)-(CX*8+87,CY*8+C1*8+7),5,BF,XOR
	defb 019h,0f1h,00fh,057h,02ch,043h,059h,0f3h,019h,0f1h,043h,031h,0f3h,019h,0f1h,018h,029h,02ch,016h,02ch,042h,046h,02ch,0f8h	;8a70
	defb 000h
l1570_fin:
; Con las mayusculas puestas, a mover la ventana
l1575:	defw l1575_fin,1575		;8a89   1575
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,012h,0dah	;8a8d   IFPEEK(&HFCAB)=1THEN
	defb 00eh,084h,003h	;8a98   900
	defb 000h
l1575_fin:
; Primero el teclado
l1580:	defw l1580_fin,1580		;8a9c   1580
	defb 043h,030h,0efh,043h,031h,03ah	;8aa0   C0=C1:
	defb 049h,0efh,011h	;8aa6   I=0
	defb 000h
l1580_fin:
; Cursores o palanca
l1582:	defw l1582_fin,1582		;8aaa   1582
	defb 053h,030h,0efh,0ffh,0a2h,028h,049h,029h	;8aae   S0=STICK(I)
	defb 000h
l1582_fin:
; Las mayusculas, otra vez
l1585:	defw l1585_fin,1585		;8ab7   1585
	defb 08bh,020h,0ffh,097h,028h,00ch,0abh,0fch,029h,0f0h,0eeh,011h,0dah	;8abb   IF PEEK(&HFCAB)<>0THEN
	defb 00eh,084h,003h	;8ac8   900
	defb 000h
l1585_fin:
; Arriba
l1590:	defw l1590_fin,1590		;8acc   1590
	defb 08bh,053h,030h,0efh,012h,0dah	;8ad0   IFS0=1THEN
	defb 043h,031h,0efh,043h,031h,0f2h,012h,03ah	;8ad6   C1=C1-1:
	defb 089h,00eh,05eh,006h	;8ade   GOTO1630
	defb 000h
l1590_fin:
; Abajo
l1600:	defw l1600_fin,1600		;8ae3   1600
	defb 08bh,053h,030h,0efh,016h,0dah	;8ae7   IFS0=5THEN
	defb 043h,031h,0efh,043h,031h,0f1h,012h,03ah	;8aed   C1=C1+1:
	defb 089h,00eh,05eh,006h	;8af5   GOTO1630
	defb 000h
l1600_fin:
; La barra o el boton eligen
l1610:	defw l1610_fin,1610		;8afa   1610
	defb 08bh,0ffh,0a3h,028h,049h,029h,0dah	;8afe   IFSTRIG(I)THEN
	defb 053h,043h,0efh,043h,031h,03ah	;8b05   SC=C1:
	defb 089h,00eh,086h,006h	;8b0b   GOTO1670
	defb 000h
l1610_fin:
; Y luego el mando
l1615:	defw l1615_fin,1615		;8b10   1615
	defb 049h,0efh,049h,0f1h,012h,03ah	;8b14   I=I+1:
	defb 08bh,049h,0eeh,012h,0dah	;8b1a   IFI>1THEN
	defb 00eh,02ch,006h	;8b1f   1580
	defb 000h
l1615_fin:
; Sigue mirando
l1620:	defw l1620_fin,1620		;8b23   1620
	defb 089h,00eh,02eh,006h	;8b27   GOTO1582
	defb 000h
l1620_fin:
; De la primera hacia arriba se pasa a la ultima
l1630:	defw l1630_fin,1630		;8b2c   1630
	defb 08bh,043h,031h,0f0h,012h,0dah	;8b30   IFC1<1THEN
	defb 043h,031h,0efh,043h,04dh	;8b36   C1=CM
	defb 000h
l1630_fin:
; Y al reves
l1640:	defw l1640_fin,1640		;8b3c   1640
	defb 08bh,043h,031h,0eeh,043h,04dh,0dah	;8b40   IFC1>CMTHEN
	defb 043h,031h,0efh,012h	;8b47   C1=1
	defb 000h
l1640_fin:
; Desmarca la de antes: el mismo XOR la deja como estaba
l1650:	defw l1650_fin,1650		;8b4c   1650
	defb 0afh,028h,043h,058h,0f3h,019h,0f1h,019h,02ch,043h,059h,0f3h,019h,0f1h,043h,030h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h	;8b50   LINE(CX*8+8,CY*8+C0*8)-(CX*8+87,CY*8+C0*8+7),5,BF,XOR
	defb 019h,0f1h,00fh,057h,02ch,043h,059h,0f3h,019h,0f1h,043h,030h,0f3h,019h,0f1h,018h,029h,02ch,016h,02ch,042h,046h,02ch,0f8h	;8b68
	defb 000h
l1650_fin:
; Y marca la nueva
l1660:	defw l1660_fin,1660		;8b81   1660
	defb 089h,00eh,022h,006h	;8b85   GOTO1570
	defb 000h
l1660_fin:
; Elegida: devuelve el dibujo de debajo
l1670:	defw l1670_fin,1670		;8b8a   1670
	defb 0d6h,028h,00fh,060h,02ch,00fh,070h,029h,0f2h,028h,00fh,0bfh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h	;8b8e   COPY(96,112)-(191,CM*8+127),0TO(CX*8,CY*8),3:
	defb 028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,03ah	;8ba6
	defb 08eh	;8bb4   RETURN
	defb 000h
l1670_fin:


; ===== BORRAR Y APAGAR =====

borra_escena:
; Quita la escena de izquierda a derecha, con un barrido
l2000:	defw l2000_fin,2000		;8bb6   2000
	defb 03ah,08fh,0e6h,020h,043h,04ch,053h	;8bba   ' CLS
	defb 000h
l2000_fin:
; De 8 en 8 puntos
l2010:	defw l2010_fin,2010		;8bc2   2010
	defb 082h,049h,0efh,011h,0d9h,00fh,01eh	;8bc6   FORI=0TO30
	defb 000h
l2010_fin:
; Un bloque de fondo liso cada vez
l2020:	defw l2020_fin,2020		;8bce   2020
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,011h,0d9h,028h,049h,0f3h,019h,02ch	;8bd2   COPY(192,96)-(255,207),0TO(I*8,16),3,TPSET
	defb 00fh,010h,029h,02ch,014h,02ch,054h,0c2h	;8bea
	defb 000h
l2020_fin:
; Hasta el borde
l2030:	defw l2030_fin,2030		;8bf3   2030
	defb 083h,03ah	;8bf7   NEXT:
	defb 08eh	;8bf9   RETURN
	defb 000h
l2030_fin:

borra_escena_ya:
; Quita la escena de golpe
l2040:	defw l2040_fin,2040		;8bfb   2040   (nadie salta aqui)
	defb 0afh,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,00fh,07fh,029h,02ch,011h,02ch,042h,046h,03ah	;8bff   LINE(16,16)-(239,127),0,BF:
	defb 08eh	;8c15   RETURN
	defb 000h
l2040_fin:

borra_texto:
; Limpia los tres renglones
l2050:	defw l2050_fin,2050		;8c17   2050
	defb 0afh,028h,00fh,018h,02ch,00fh,088h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;8c1b   LINE(24,136)-(231,191),0,BF:
	defb 08eh	;8c31   RETURN
	defb 000h
l2050_fin:

enciende_pantalla:
; Un ratito y enciende la pantalla
l2100:	defw l2100_fin,2100		;8c33   2100
	defb 057h,0efh,00fh,0c8h,03ah	;8c37   W=200:
	defb 08dh,00eh,012h,002h,03ah	;8c3c   GOSUB530:
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f7h,00ch,040h,000h,03ah	;8c41   VDP(1)=VDP(1)OR&H40:
	defb 08eh	;8c4f   RETURN
	defb 000h
l2100_fin:

apaga_pantalla:
; La apaga: asi no se ve como se dibuja la siguiente
l2110:	defw l2110_fin,2110		;8c51   2110
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f6h,00ch,0bfh,000h,03ah	;8c55   VDP(1)=VDP(1)AND&HBF:
	defb 08eh	;8c63   RETURN
	defb 000h
l2110_fin:


; ===== LOS COLORES =====
; Los juegos de colores, 32 bytes cada uno, que se leyeron del disco
l2200:	defw l2200_fin,2200		;8c65   2200   (nadie salta aqui)
	defb 03ah,08fh,0e6h,050h,04ch,045h,054h	;8c69   'PLET
	defb 000h
l2200_fin:

colores_1:
; Pone el primero donde los busca el BASIC, en 0x7680 de la VRAM, y COLOR=RESTORE los manda al VDP
l2210:	defw l2210_fin,2210		;8c71   2210
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8c75   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,000h,0d6h,0f1h,049h,029h,03ah	;8c7d   VPOKE&H7680+I,PEEK(&HD600+I):
	defb 083h,03ah	;8c8e   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8c90   COLOR=RESTORE:
	defb 08eh	;8c94   RETURN
	defb 000h
l2210_fin:

colores_2:
; El segundo: casi toda la aventura
l2220:	defw l2220_fin,2220		;8c96   2220
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8c9a   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,020h,0d6h,0f1h,049h,029h,03ah	;8ca2   VPOKE&H7680+I,PEEK(&HD620+I):
	defb 083h,03ah	;8cb3   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8cb5   COLOR=RESTORE:
	defb 08eh	;8cb9   RETURN
	defb 000h
l2220_fin:

colores_3:
; El tercero
l2230:	defw l2230_fin,2230		;8cbb   2230
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8cbf   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,040h,0d6h,0f1h,049h,029h,03ah	;8cc7   VPOKE&H7680+I,PEEK(&HD640+I):
	defb 083h,03ah	;8cd8   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8cda   COLOR=RESTORE:
	defb 08eh	;8cde   RETURN
	defb 000h
l2230_fin:

colores_4:
; El cuarto
l2240:	defw l2240_fin,2240		;8ce0   2240   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8ce4   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,060h,0d6h,0f1h,049h,029h,03ah	;8cec   VPOKE&H7680+I,PEEK(&HD660+I):
	defb 083h,03ah	;8cfd   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8cff   COLOR=RESTORE:
	defb 08eh	;8d03   RETURN
	defb 000h
l2240_fin:

colores_5:
; El quinto
l2250:	defw l2250_fin,2250		;8d05   2250   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d09   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,080h,0d6h,0f1h,049h,029h,03ah	;8d11   VPOKE&H7680+I,PEEK(&HD680+I):
	defb 083h,03ah	;8d22   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d24   COLOR=RESTORE:
	defb 08eh	;8d28   RETURN
	defb 000h
l2250_fin:

colores_6:
; El sexto
l2260:	defw l2260_fin,2260		;8d2a   2260   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d2e   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0a0h,0d6h,0f1h,049h,029h,03ah	;8d36   VPOKE&H7680+I,PEEK(&HD6A0+I):
	defb 083h,03ah	;8d47   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d49   COLOR=RESTORE:
	defb 08eh	;8d4d   RETURN
	defb 000h
l2260_fin:

colores_7:
; El septimo
l2270:	defw l2270_fin,2270		;8d4f   2270   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d53   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0c0h,0d6h,0f1h,049h,029h,03ah	;8d5b   VPOKE&H7680+I,PEEK(&HD6C0+I):
	defb 083h,03ah	;8d6c   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d6e   COLOR=RESTORE:
	defb 08eh	;8d72   RETURN
	defb 000h
l2270_fin:

colores_8:
; El octavo
l2280:	defw l2280_fin,2280		;8d74   2280   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d78   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0e0h,0d6h,0f1h,049h,029h,03ah	;8d80   VPOKE&H7680+I,PEEK(&HD6E0+I):
	defb 083h,03ah	;8d91   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d93   COLOR=RESTORE:
	defb 08eh	;8d97   RETURN
	defb 000h
l2280_fin:


; ===== LOS DIBUJOS Y LAS VOCES =====
; Las piezas de la armadura
l4000:	defw l4000_fin,4000		;8d99   4000
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8d9d   SETPAGE,3:
	defb 09fh,03ah	;8da5   CLS:
	defb 0cfh,022h,061h,034h,02dh,031h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;8da7   BLOAD"a4-1.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;8db5   _BIRON(3,0,1,0)
	defb 000h
l4000_fin:
; El con el pelo de punta
l4010:	defw l4010_fin,4010		;8dc5   4010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8dc9   SETPAGE,3:
	defb 09fh,03ah	;8dd1   CLS:
	defb 0cfh,022h,061h,034h,02dh,032h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;8dd3   BLOAD"a4-2.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;8de1   _BIRON(3,0,2,0)
	defb 000h
l4010_fin:
; Las dos voces del acto. En los volcados estropeados, el juego se para aqui
l4020:	defw l4020_fin,4020		;8df1   4020
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8df5   SETPAGE,3:
	defb 09fh,03ah	;8dfd   CLS:
	defb 0cfh,022h,06ch,061h,073h,074h,02eh,070h,063h,06dh,022h,02ch,053h,03ah	;8dff   BLOAD"last.pcm",S:
	defb 05fh,04bh,049h,04eh,047h,028h,013h,029h	;8e0d   _KING(2)
	defb 000h
l4020_fin:


; ===== 1. LA TRANSFORMACION =====
; No hay menu: todo seguido
l5000:	defw l5000_fin,5000		;8e16   5000
	defb 03ah,08fh,0e6h,023h	;8e1a   '#
	defb 000h
l5000_fin:
; Colores
l5030:	defw l5030_fin,5030		;8e1f   5030
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;8e23   SETPAGE3,3:
	defb 09fh,03ah	;8e2c   CLS:
	defb 08dh,00eh,0a2h,008h	;8e2e   GOSUB2210
	defb 000h
l5030_fin:
; Con su musica
l5040:	defw l5040_fin,5040		;8e33   5040
	defb 08dh,00eh,034h,008h,03ah	;8e37   GOSUB2100:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,005h,000h,029h	;8e3c   _SOUT(&H5)
	defb 000h
l5040_fin:
; "La ira dejo en blanco a Yoshitaka. El samurai entra en el!"
l5100:	defw l5100_fin,5100		;8e47   5100
	defb 04dh,024h,0efh,022h,030h,04dh,04eh,0e9h,04fh,0eah,020h,050h,0f8h,0e3h,0deh,020h,051h,052h,0e6h,0e5h,08fh,0e0h,080h,031h	;8e4b   M$="0MNのOは Pりて゛ QRになった♠12サムライは MNに STするっ♠♠":
	defb 032h,0bbh,0d1h,0d7h,0b2h,0eah,020h,04dh,04eh,0e6h,020h,053h,054h,09dh,0f9h,08fh,080h,080h,022h,03ah	;8e63
	defb 08dh,00eh,0c8h,000h,03ah	;8e77   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8e7c   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;8e81   GOSUB500:
	defb 09fh	;8e86   CLS
	defb 000h
l5100_fin:
;     La ira dejo en blanco la mente de Yoshitaka! / El samurai posee a Yoshitaka!!
; Tres dibujos que se turnan 21 veces: la luz le sube por el cuerpo
l5110:	defw l5110_fin,5110		;8e88   5110
	defb 082h,04ah,0efh,011h,0d9h,00fh,014h,03ah	;8e8c   FORJ=0TO20:
	defb 082h,049h,0efh,011h,0d9h,013h,03ah	;8e94   FORI=0TO2:
	defb 0d6h,028h,049h,0f3h,00fh,050h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,050h,0f1h,00fh,04fh,02ch,00fh,09fh,029h,02ch,013h	;8e9b   COPY(I*80,0)-(I*80+79,159),2TO(88,32),3:
	defb 0d9h,028h,00fh,058h,02ch,00fh,020h,029h,02ch,014h,03ah	;8eb3
	defb 083h,03ah	;8ebe   NEXT:
	defb 083h,03ah	;8ec0   NEXT:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,014h,029h,03ah	;8ec2   _FO(-1,3):
	defb 09fh	;8ecc   CLS
	defb 000h
l5110_fin:
; El brazo: primero las lineas en rojo y luego el dibujo
l5120:	defw l5120_fin,5120		;8ece   5120
	defb 08dh,00eh,03eh,008h,03ah	;8ed2   GOSUB2110:
	defb 0bdh,0efh,08ch,03ah	;8ed7   COLOR=RESTORE:
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,03fh,02ch,00fh,07fh,029h,02ch,012h,0d9h,028h,00fh,010h,02ch,00fh,028h	;8edb   COPY(0,96)-(63,127),1TO(16,40),3:
	defb 029h,02ch,014h,03ah	;8ef3
	defb 08dh,00eh,034h,008h,03ah	;8ef7   GOSUB2100:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h,03ah	;8efc   _SOUT(&H2D):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;8f07   _FO(-1,5):
	defb 0d6h,028h,011h,02ch,00fh,038h,029h,0f2h,028h,00fh,03fh,02ch,00fh,05fh,029h,02ch,012h,0d9h,028h,00fh,010h,02ch,00fh,020h	;8f11   COPY(0,56)-(63,95),1TO(16,32),3:
	defb 029h,02ch,014h,03ah	;8f29
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,014h,029h,03ah	;8f2d   _FI(-1,3):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;8f37   _FO(-1,5):
	defb 09fh	;8f41   CLS
	defb 000h
l5120_fin:
; El pecho, igual
l5130:	defw l5130_fin,5130		;8f43   5130
	defb 08dh,00eh,03eh,008h,03ah	;8f47   GOSUB2110:
	defb 0bdh,0efh,08ch,03ah	;8f4c   COLOR=RESTORE:
	defb 0d6h,028h,00fh,030h,02ch,011h,029h,0f2h,028h,00fh,05fh,02ch,00fh,037h,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,040h	;8f50   COPY(48,0)-(95,55),1TO(96,64),3:
	defb 029h,02ch,014h,03ah	;8f68
	defb 08dh,00eh,034h,008h,03ah	;8f6c   GOSUB2100:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;8f71   _FO(-1,5):
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,02fh,02ch,00fh,037h,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,040h,029h	;8f7b   COPY(0,0)-(47,55),1TO(96,64),3:
	defb 02ch,014h,03ah	;8f93
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,014h,029h,03ah	;8f96   _FI(-1,3):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;8fa0   _FO(-1,5):
	defb 09fh	;8faa   CLS
	defb 000h
l5130_fin:
; Las piernas: lineas, dibujo y armadura
l5140:	defw l5140_fin,5140		;8fac   5140
	defb 08dh,00eh,03eh,008h,03ah	;8fb0   GOSUB2110:
	defb 0bdh,0efh,08ch,03ah	;8fb5   COLOR=RESTORE:
	defb 0d6h,028h,00fh,070h,02ch,00fh,038h,029h,0f2h,028h,00fh,09fh,02ch,00fh,067h,029h,02ch,012h,0d9h,028h,00fh,0a0h,02ch,00fh	;8fb9   COPY(112,56)-(159,103),1TO(160,120),3:
	defb 078h,029h,02ch,014h,03ah	;8fd1
	defb 08dh,00eh,034h,008h,03ah	;8fd6   GOSUB2100:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;8fdb   _FO(-1,5):
	defb 0d6h,028h,00fh,040h,02ch,00fh,038h,029h,0f2h,028h,00fh,06fh,02ch,00fh,06fh,029h,02ch,012h,0d9h,028h,00fh,0a0h,02ch,00fh	;8fe5   COPY(64,56)-(111,111),1TO(160,120),3:
	defb 078h,029h,02ch,014h,03ah	;8ffd
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,014h,029h,03ah	;9002   _FI(-1,3):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;900c   _FO(-1,5):
	defb 0d6h,028h,00fh,060h,02ch,011h,029h,0f2h,028h,00fh,08fh,02ch,00fh,037h,029h,02ch,012h,0d9h,028h,00fh,0a0h,02ch,00fh,078h	;9016   COPY(96,0)-(143,55),1TO(160,120),3:
	defb 029h,02ch,014h,03ah	;902e
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,016h,029h,03ah	;9032   _FI(-1,5):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,019h,029h,03ah	;903c   _FO(-1,8):
	defb 09fh	;9046   CLS
	defb 000h
l5140_fin:
; Los ojos de la mascara
l5150:	defw l5150_fin,5150		;9048   5150
	defb 08dh,00eh,03eh,008h,03ah	;904c   GOSUB2110:
	defb 0bdh,0efh,08ch,03ah	;9051   COLOR=RESTORE:
	defb 0d6h,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,067h,02ch,00fh,09fh,029h,02ch,012h,0d9h,028h,00fh,048h,02ch,00fh,020h	;9055   COPY(0,128)-(103,159),1TO(72,32),3:
	defb 029h,02ch,014h,03ah	;906d
	defb 08dh,00eh,034h,008h,03ah	;9071   GOSUB2100:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;9076   _FO(-1,5):
	defb 0d6h,028h,011h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,067h,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,048h,02ch,00fh,020h	;9080   COPY(0,160)-(103,191),1TO(72,32),3:
	defb 029h,02ch,014h,03ah	;9098
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,019h,029h,03ah	;909c   _FI(-1,8):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;90a6   _FO(-1,10):
	defb 09fh,03ah	;90b1   CLS:
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,014h,029h	;90b3   _MGSND(4,&H80,20)
	defb 000h
l5150_fin:
; Entero, con un grito grabado: el 10 lo hace mucho mas lento y grave
l5160:	defw l5160_fin,5160		;90c4   5160
	defb 08dh,00eh,03eh,008h,03ah	;90c8   GOSUB2110:
	defb 0bdh,0efh,08ch,03ah	;90cd   COLOR=RESTORE:
	defb 0bdh,0efh,028h,012h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;90d1   COLOR=(1,7,7,7):
	defb 0afh,028h,00fh,010h,02ch,00fh,040h,029h,0f2h,028h,00fh,0efh,02ch,00fh,08fh,029h,02ch,013h,02ch,042h,046h,03ah	;90dd   LINE(16,64)-(239,143),2,BF:
	defb 0d6h,028h,00fh,0a0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,090h,02ch,019h,029h	;90f3   COPY(160,0)-(255,191),1TO(144,8),3,TPSET:
	defb 02ch,014h,02ch,054h,0c2h,03ah	;910b
	defb 08dh,00eh,034h,008h,03ah	;9111   GOSUB2100:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,032h,000h,029h,03ah	;9116   _SOUT(&H32):
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;9121   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;912b   COLOR=(1,I,I,I):
	defb 057h,0efh,00fh,064h,03ah	;9137   W=100:
	defb 08dh,00eh,012h,002h,03ah	;913c   GOSUB530:
	defb 083h,03ah	;9141   NEXT:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;9143   _CLRSD:
	defb 05fh,04bh,049h,04eh,047h,028h,012h,02ch,011h,02ch,00fh,00ah,029h,03ah	;914a   _KING(1,0,10):
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h,03ah	;9158   _SOUT(&H2D):
	defb 057h,0efh,01ch,02ch,001h,03ah	;9163   W=300:
	defb 08dh,00eh,0f4h,001h	;9169   GOSUB500
	defb 000h
l5160_fin:
; A negro
l5170:	defw l5170_fin,5170		;916e   5170
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;9172   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;917d   GOSUB2110:
	defb 0bdh,0efh,08ch,03ah	;9182   COLOR=RESTORE:
	defb 09fh,03ah	;9186   CLS:
	defb 089h,00eh,070h,017h	;9188   GOTO6000
	defb 000h
l5170_fin:


; ===== 2. ANTES DE SUBIR =====
; La puerta, la hermana y la mujer
l6000:	defw l6000_fin,6000		;918d   6000
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9191   SETPAGE,3:
	defb 09fh,03ah	;9199   CLS:
	defb 0cfh,022h,061h,034h,02dh,033h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;919b   BLOAD"a4-3.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;91a9   _BIRON(3,0,1,0)
	defb 000h
l6000_fin:
; Aqui hubo algo
l6010:	defw l6010_fin,6010		;91b9   6010
	defb 03ah,08fh,0e6h,023h	;91bd   '#
	defb 000h
l6010_fin:
; Con otra musica
l6020:	defw l6020_fin,6020		;91c2   6020
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;91c6   SETPAGE3,3:
	defb 09fh,03ah	;91cf   CLS:
	defb 08dh,00eh,0ach,008h,03ah	;91d1   GOSUB2220:
	defb 08dh,00eh,034h,008h,03ah	;91d6   GOSUB2100:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,009h,000h,029h	;91db   _SOUT(&H9)
	defb 000h
l6020_fin:
; El se mira las manos: suben por los dos lados
l6030:	defw l6030_fin,6030		;91e6   6030
	defb 082h,049h,0efh,011h,0d9h,00fh,018h,03ah	;91ea   FORI=0TO24:
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;91f2   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,05fh,02ch,00fh,0b7h,029h,02ch,013h,02ch,042h,046h,03ah	;91fa   LINE(0,120)-(95,183),2,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;920f   SETPAGE,3:
	defb 0d6h,028h,00fh,0a0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h,029h	;9217   COPY(160,0)-(255,63),1TO(0,120),0,TPSET:
	defb 02ch,011h,02ch,054h,0c2h,03ah	;922f
	defb 0d6h,028h,00fh,070h,02ch,011h,029h,0f2h,028h,00fh,087h,02ch,00fh,018h,0f1h,049h,029h,02ch,012h,0d9h,028h,019h,02ch,00fh	;9235   COPY(112,0)-(135,24+I),1TO(8,183-I),0,TPSET
	defb 0b7h,0f2h,049h,029h,02ch,011h,02ch,054h,0c2h	;924d
	defb 000h
l6030_fin:
; Montado en la pagina 0
l6040:	defw l6040_fin,6040		;9257   6040
	defb 0d6h,028h,00fh,088h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,018h,0f1h,049h,029h,02ch,012h,0d9h,028h,00fh,040h,02ch	;925b   COPY(136,0)-(159,24+I),1TO(64,183-I),0,TPSET:
	defb 00fh,0b7h,0f2h,049h,029h,02ch,011h,02ch,054h,0c2h,03ah	;9273
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,05fh,02ch,00fh,0b7h,029h,02ch,011h,0d9h,028h,00fh,050h,02ch,00fh,028h	;927e   COPY(0,120)-(95,183),0TO(80,40),3:
	defb 029h,02ch,014h,03ah	;9296
	defb 083h	;929a   NEXT
	defb 000h
l6040_fin:
; "Q-que es esto?"
l6050:	defw l6050_fin,6050		;929c   6050
	defb 04dh,024h,0efh,022h,030h,0a2h,09ah,0a4h,032h,09ah,0fah,0eah,0a5h,0a5h,0a5h,082h,0a3h,022h,03ah	;92a0   M$="0「こ、2これは・・・♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;92b3   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;92b8   W=200:
	defb 08dh,00eh,0f4h,001h	;92bd   GOSUB500
	defb 000h
l6050_fin:
;     "Q-que es esto...?"
; "Te he poseido"
l6060:	defw l6060_fin,6060		;92c2   6060
	defb 04dh,024h,0efh,022h,030h,083h,053h,054h,09ch,0e0h,0e9h,09ch,0deh,08ch,084h,022h,03ah	;92c6   M$="0♦STしたのし゛ゃ○":
	defb 08dh,00eh,0c8h,000h,03ah	;92d7   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;92dc   W=200:
	defb 08dh,00eh,0f4h,001h	;92e1   GOSUB500
	defb 000h
l6060_fin:
;     "Te he poseido."
; Aqui hubo algo
l6070:	defw l6070_fin,6070		;92e6   6070
	defb 03ah,08fh,0e6h	;92ea   '
	defb 000h
l6070_fin:
; Y aqui
l6075:	defw l6075_fin,6075		;92ee   6075
	defb 03ah,08fh,0e6h	;92f2   '
	defb 000h
l6075_fin:
; "No hay tiempo que perder"
l6080:	defw l6080_fin,6080		;92f6   6080
	defb 04dh,024h,0efh,022h,030h,083h,098h,0deh,09dh,0deh,098h,0deh,09dh,0deh,09ch,0e3h,092h,0f9h,0cbh,0cfh,0eah,020h,0e5h,092h	;92fa   M$="0♦く゛す゛く゛す゛しているヒマは ないそ゛、MN♠○":
	defb 09fh,0deh,0a4h,04dh,04eh,080h,084h,022h,03ah	;9312
	defb 08dh,00eh,0c8h,000h,03ah	;931b   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9320   W=200:
	defb 08dh,00eh,0f4h,001h	;9325   GOSUB500
	defb 000h
l6080_fin:
;     "No hay tiempo que perder, Yoshitaka!"
; "Es verdad! Yoshimi!"
l6090:	defw l6090_fin,6090		;932a   6090
	defb 04dh,024h,0efh,022h,030h,0a2h,04dh,05fh,0a4h,032h,09fh,093h,0e0h,0deh,080h,04dh,05fh,0eah,080h,080h,0a3h,022h,03ah	;932e   M$="0「M_、2そうた゛♠M_は♠♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;9345   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;934a   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;934f   GOSUB500:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;9354   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;935f   GOSUB2110:
	defb 089h,00eh,058h,01bh	;9364   GOTO7000
	defb 000h
l6090_fin:
;     "Es verdad! Yoshimi!!"


; ===== 3. LA PUERTA DE YOSHIMI =====

puerta:
; F(15), si ya ha intentado cortarla
l7000:	defw l7000_fin,7000		;9369   7000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;936d   F(15)=0:
	defb 03ah,08fh,0e6h,023h	;9375   '#
	defb 000h
l7000_fin:
; La puerta
l7010:	defw l7010_fin,7010		;937a   7010
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;937e   SETPAGE3,3:
	defb 09fh,03ah	;9387   CLS:
	defb 08dh,00eh,0ach,008h,03ah	;9389   GOSUB2220:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h,03ah	;938e   _FO(-1,1):
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,02fh,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh,020h,029h	;9398   COPY(0,0)-(47,63),1TO(32,32),3:
	defb 02ch,014h,03ah	;93b0
	defb 08dh,00eh,034h,008h,03ah	;93b3   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,016h,029h	;93b8   _FI(-1,5)
	defb 000h
l7010_fin:

puerta_menu:
; Cinco ordenes
l7020:	defw l7020_fin,7020		;93c2   7020
	defb 020h,08dh,00eh,002h,008h,03ah	;93c6    GOSUB2050:
	defb 08ch,00eh,076h,01bh,03ah	;93cc   RESTORE7030:
	defb 043h,04dh,0efh,016h,03ah	;93d1   CM=5:
	defb 08dh,00eh,0dch,005h,03ah	;93d6   GOSUB1500:
	defb 089h,00eh,080h,01bh	;93db   GOTO7040
	defb 000h
l7020_fin:
; Mirar, registrar, hablar, cortar, concentrarse
l7030:	defw l7030_fin,7030		;93e0   7030
	defb 084h,020h,0f0h,0f9h,02ch,09ch,0f7h,0edh,0deh,0f9h,02ch,0eah,0e5h,09dh,02ch,097h,0f9h,02ch,097h,086h,09ch,08dh,093h,0e1h	;93e4   DATA みる,しらへ゛る,はなす,きる,きをしゅうちゅうする
	defb 08dh,093h,09dh,0f9h	;93fc
	defb 000h
l7030_fin:
;     Registrar
;     Hablar
;     Concentrarse
; A donde llevan
l7040:	defw l7040_fin,7040		;9401   7040
	defb 095h,053h,043h,089h,00eh,08ah,01bh,02ch,00eh,094h,01bh,02ch,00eh,09eh,01bh,02ch,00eh,0a3h,01bh,02ch,00eh,0e4h,01bh	;9405   ONSCGOTO7050,7060,7070,7075,7140
	defb 000h
l7040_fin:
; Parece cerrada
l7050:	defw l7050_fin,7050		;941d   7050
	defb 04dh,024h,0efh,022h,030h,0a2h,0b6h,0b7h,0deh,096h,0deh,020h,09ch,0efh,08fh,0e3h,0f9h,0f0h,0e0h,092h,0e0h,0deh,0a1h,0a3h	;9421   M$="0「カキ゛か゛ しまってるみたいた゛。」":
	defb 022h,03ah	;9439
	defb 08dh,00eh,0c8h,000h,03ah	;943b   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9440   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9445   GOSUB500:
	defb 089h,00eh,06ch,01bh	;944a   GOTO7020
	defb 000h
l7050_fin:
;     "Parece que esta cerrada con llave."
; Esta cerrada
l7060:	defw l7060_fin,7060		;944f   7060
	defb 04dh,024h,0efh,022h,030h,0a2h,0b6h,0b7h,0deh,096h,0deh,020h,09ch,0efh,08fh,0e3h,092h,0f9h,0a1h,0a3h,022h,03ah	;9453   M$="0「カキ゛か゛ しまっている。」":
	defb 08dh,00eh,0c8h,000h,03ah	;9469   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;946e   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9473   GOSUB500:
	defb 089h,00eh,06ch,01bh	;9478   GOTO7020
	defb 000h
l7060_fin:
;     "Esta cerrada con llave."
; "Yoshimi!"
l7070:	defw l7070_fin,7070		;947d   7070
	defb 04dh,024h,0efh,022h,030h,0a2h,04dh,05fh,08fh,080h,0a3h,022h,03ah	;9481   M$="0「M_っ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;948e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9493   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9498   GOSUB500:
	defb 089h,00eh,06ch,01bh	;949d   GOTO7020
	defb 000h
l7070_fin:
;     "Yoshimi!"
; La segunda vez, desde la barrera
l7075:	defw l7075_fin,7075		;94a2   7075
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,012h,0dah	;94a6   IFF(15)=1THEN
	defb 00eh,0d0h,01bh	;94af   7120
	defb 000h
l7075_fin:
; "Corta la puerta!"
l7080:	defw l7080_fin,7080		;94b3   7080
	defb 04dh,024h,0efh,022h,030h,083h,04dh,04eh,080h,032h,0c4h,0deh,0b1h,086h,020h,079h,0f8h,09bh,098h,0e9h,09ch,0deh,08ch,087h	;94b7   M$="0♦MN♠2ト゛アを yりさくのし゛ゃぁ♠♠○":
	defb 080h,080h,084h,022h,03ah	;94cf
	defb 08dh,00eh,0c8h,000h,03ah	;94d4   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;94d9   W=200:
	defb 08dh,00eh,0f4h,001h	;94de   GOSUB500
	defb 000h
l7080_fin:
;     "Yoshitaka! Corta la puerta!!"
; "Vale!"
l7090:	defw l7090_fin,7090		;94e3   7090
	defb 04dh,024h,0efh,022h,030h,0a2h,0b5h,0b0h,0b9h,0b0h,080h,0a3h,022h,03ah	;94e7   M$="0「オーケー♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;94f5   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;94fa   W=200:
	defb 08dh,00eh,0f4h,001h	;94ff   GOSUB500
	defb 000h
l7090_fin:
;     "Vale!"
; "Kihado, Sohaken!" y un fogonazo
l7100:	defw l7100_fin,7100		;9504   7100
	defb 04dh,024h,0efh,022h,030h,0a2h,062h,063h,064h,0a4h,032h,065h,063h,066h,08fh,080h,0a3h,022h,03ah	;9508   M$="0「bcd、2ecfっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;951b   GOSUB200:
	defb 08dh,00eh,04ch,01dh	;9520   GOSUB7500
	defb 000h
l7100_fin:
;     "Kihado, Sohaken!"
; "Hay una barrera?"
l7110:	defw l7110_fin,7110		;9525   7110
	defb 04dh,024h,0efh,022h,030h,083h,0e5h,0e6h,088h,082h,080h,032h,067h,068h,096h,0deh,020h,0eah,08fh,0e3h,091h,0f9h,0e9h,096h	;9529   M$="0♦なにぃ♣♠2ghか゛ はってあるのか♠♣○":
	defb 080h,082h,084h,022h,03ah	;9541
	defb 08dh,00eh,0c8h,000h,03ah	;9546   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;954b   W=200:
	defb 08dh,00eh,0f4h,001h	;9550   GOSUB500
	defb 000h
l7110_fin:
;     "Queee? Hay una barrera?"
; "Quien la ha puesto?"
l7120:	defw l7120_fin,7120		;9555   7120
	defb 04dh,024h,0efh,022h,030h,0a2h,067h,068h,082h,080h,032h,020h,0e0h,0deh,0fah,096h,0deh,080h,0a3h,022h,03ah	;9559   M$="0「gh♣♠2 た゛れか゛♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;956e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9573   W=200:
	defb 08dh,00eh,0f4h,001h	;9578   GOSUB500
	defb 000h
l7120_fin:
;     "Una barrera? De quien?"
; "No lo se." F(15) a 1
l7130:	defw l7130_fin,7130		;957d   7130
	defb 04dh,024h,0efh,022h,030h,083h,0fch,096h,0f7h,0e7h,0a5h,0a5h,0a5h,084h,022h,03ah	;9581   M$="0♦わからぬ・・・○":
	defb 08dh,00eh,0c8h,000h,03ah	;9591   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9596   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;959b   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;95a0   F(15)=1:
	defb 089h,00eh,06ch,01bh	;95a8   GOTO7020
	defb 000h
l7130_fin:
;     "No lo se..."
; Concentrarse: otro fogonazo
l7140:	defw l7140_fin,7140		;95ad   7140
	defb 04dh,024h,0efh,022h,0a2h,0eah,087h,08fh,080h,0a3h,022h,03ah	;95b1   M$="「はぁっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;95bd   GOSUB200:
	defb 08dh,00eh,04ch,01dh	;95c2   GOSUB7500
	defb 000h
l7140_fin:
;     "Haaa!"
; Si no ha intentado cortarla, no pasa nada
l7150:	defw l7150_fin,7150		;95c7   7150
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,011h,0dah	;95cb   IFF(15)=0THEN
	defb 089h,00eh,06ch,01bh	;95d4   GOTO7020
	defb 000h
l7150_fin:
; La puerta se rompe: nueve agujeros al azar
l7160:	defw l7160_fin,7160		;95d9   7160
	defb 082h,049h,0efh,011h,0d9h,019h,03ah	;95dd   FORI=0TO8:
	defb 058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,018h,029h,0f1h,019h,03ah	;95e4   X=INT(RND(1)*24)+8:
	defb 059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,028h,029h,0f1h,017h,03ah	;95f5   Y=INT(RND(1)*40)+6:
	defb 0d6h,028h,00fh,030h,02ch,00fh,030h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,058h,0f1h,00fh,020h	;9606   COPY(48,48)-(63,63),1TO(X+32,Y+32),3,TPSET:
	defb 02ch,059h,0f1h,00fh,020h,029h,02ch,014h,02ch,054h,0c2h,03ah	;961e
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h,03ah	;962a   _SOUT(&H24):
	defb 057h,0efh,00fh,00ah,03ah	;9635   W=10:
	defb 08dh,00eh,012h,002h,03ah	;963a   GOSUB530:
	defb 083h,03ah	;963f   NEXT:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00fh,029h,03ah	;9641   _FO(-1,15):
	defb 089h,00eh,040h,01fh	;964c   GOTO8000
	defb 000h
l7160_fin:

fogonazo:
; El fondo, blanco de golpe, y se apaga
l7500:	defw l7500_fin,7500		;9651   7500
	defb 0bdh,0efh,028h,012h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;9655   COLOR=(1,7,7,7):
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h,03ah	;9661   _SOUT(&H2D):
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;966c   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;9676   COLOR=(1,I,I,I):
	defb 083h,03ah	;9682   NEXT:
	defb 08eh	;9684   RETURN
	defb 000h
l7500_fin:


; ===== 4. LA MUJER =====

mujer:
; F(15), por donde va la conversacion
l8000:	defw l8000_fin,8000		;9686   8000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;968a   F(15)=0:
	defb 03ah,08fh,0e6h,023h	;9692   '#
	defb 000h
l8000_fin:
; El cuarto
l8010:	defw l8010_fin,8010		;9697   8010
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;969b   SETPAGE3,3:
	defb 09fh,03ah	;96a4   CLS:
	defb 08dh,00eh,034h,021h,03ah	;96a6   GOSUB8500:
	defb 08dh,00eh,034h,008h,03ah	;96ab   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;96b0   _FI(-1,10)
	defb 000h
l8010_fin:
; "Yoshimi! Estas bien?"
l8020:	defw l8020_fin,8020		;96bb   8020
	defb 04dh,024h,0efh,022h,030h,0a2h,04dh,05fh,08fh,080h,032h,0e0h,0deh,092h,09ch,0deh,08eh,093h,0ech,0deh,096h,082h,080h,0a3h	;96bf   M$="0「M_っ♠2た゛いし゛ょうふ゛か♣♠」":
	defb 022h,03ah	;96d7
	defb 08dh,00eh,0c8h,000h,03ah	;96d9   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;96de   W=200:
	defb 08dh,00eh,0f4h,001h	;96e3   GOSUB500
	defb 000h
l8020_fin:
;     "Yoshimi! Estas bien?"
; "Hermano...?"
l8030:	defw l8030_fin,8030		;96e8   8030
	defb 08dh,00eh,03eh,021h,03ah	;96ec   GOSUB8510:
	defb 04dh,024h,0efh,022h,030h,083h,095h,0a4h,032h,095h,0e6h,092h,0e1h,08ch,0fdh,0a5h,0a5h,0a5h,082h,084h,022h,03ah	;96f1   M$="0♦お、2おにいちゃん・・・♣○":
	defb 08dh,00eh,0c8h,000h,03ah	;9707   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;970c   W=200:
	defb 08dh,00eh,0f4h,001h	;9711   GOSUB500
	defb 000h
l8030_fin:
;     "H-hermano...?"
; Los dos, de cerca
l8040:	defw l8040_fin,8040		;9716   8040
	defb 08dh,00eh,048h,021h	;971a   GOSUB8520
	defb 000h
l8040_fin:

mujer_menu:
; Mirar y hablar
l8100:	defw l8100_fin,8100		;971f   8100
	defb 020h,08dh,00eh,002h,008h,03ah	;9723    GOSUB2050:
	defb 08ch,00eh,0aeh,01fh,03ah	;9729   RESTORE8110:
	defb 043h,04dh,0efh,013h,03ah	;972e   CM=2:
	defb 08dh,00eh,0dch,005h,03ah	;9733   GOSUB1500:
	defb 089h,00eh,0b8h,01fh	;9738   GOTO8120
	defb 000h
l8100_fin:
; Sus nombres
l8110:	defw l8110_fin,8110		;973d   8110
	defb 084h,020h,0f0h,0f9h,02ch,0eah,0e5h,09dh	;9741   DATA みる,はなす
	defb 000h
l8110_fin:
;     Hablar
; A donde llevan
l8120:	defw l8120_fin,8120		;974a   8120
	defb 095h,053h,043h,089h,00eh,0bdh,01fh,02ch,00eh,0cch,01fh	;974e   ONSCGOTO8125,8140
	defb 000h
l8120_fin:
; Con la mujer delante, mirar la mira a ella
l8125:	defw l8125_fin,8125		;975a   8125
	defb 08bh,046h,028h,00fh,00fh,029h,0eeh,012h,0dah	;975e   IFF(15)>1THEN
	defb 00eh,0eah,01fh	;9767   8170
	defb 000h
l8125_fin:
; "No te han atacado?"
l8130:	defw l8130_fin,8130		;976b   8130
	defb 04dh,024h,0efh,022h,030h,0a2h,069h,06ah,0eah,020h,095h,09fh,08fh,0e3h,09ah,0e5h,096h,08fh,0e0h,096h,082h,0a3h,022h,03ah	;976f   M$="0「ijは おそってこなかったか♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;9787   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;978c   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9791   GOSUB500:
	defb 08dh,00eh,052h,021h,03ah	;9796   GOSUB8530:
	defb 089h,00eh,0a4h,01fh	;979b   GOTO8100
	defb 000h
l8130_fin:
;     "No te han atacado los demonios?"
; Lo que toca decir
l8140:	defw l8140_fin,8140		;97a0   8140
	defb 095h,046h,028h,00fh,00fh,029h,089h,00eh,0e0h,01fh,02ch,00eh,0f4h,01fh,02ch,00eh,0feh,01fh	;97a4   ONF(15)GOTO8160,8180,8190
	defb 000h
l8140_fin:
; "No estas herida?" F(15) a 1
l8150:	defw l8150_fin,8150		;97b7   8150
	defb 04dh,024h,0efh,022h,030h,0a2h,04dh,05fh,0a4h,032h,0b9h,0b6h,0deh,0eah,020h,0e5h,092h,096h,082h,0a3h,022h,03ah	;97bb   M$="0「M_、2ケカ゛は ないか♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;97d1   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;97d6   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;97db   GOSUB500:
	defb 08dh,00eh,052h,021h,03ah	;97e0   GOSUB8530:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;97e5   F(15)=1:
	defb 089h,00eh,0a4h,01fh	;97ed   GOTO8100
	defb 000h
l8150_fin:
;     "Yoshimi, no estas herida?"
; La vista se va hacia la derecha: "Por fin se ha roto la barrera." F(15) a 2
l8160:	defw l8160_fin,8160		;97f2   8160
	defb 05fh,053h,04fh,055h,054h,028h,00ch,007h,000h,029h,03ah	;97f6   _SOUT(&H7):
	defb 08dh,00eh,066h,021h,03ah	;9801   GOSUB8550:
	defb 04dh,024h,0efh,022h,030h,083h,0f4h,08fh,0e4h,020h,09ah,09ah,0e9h,067h,068h,0f3h,020h,0e4h,099h,0e0h,0f6h,093h,0e8h,0a1h	;9806   M$="0♦やっと ここのghも とけたようね。○":
	defb 084h,022h,03ah	;981e
	defb 08dh,00eh,0c8h,000h,03ah	;9821   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;9826   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;982b   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,013h	;9830   F(15)=2
	defb 000h
l8160_fin:
;     "Por fin se ha deshecho tambien esta barrera."
; "Tu!"
l8170:	defw l8170_fin,8170		;9838   8170
	defb 08dh,00eh,070h,021h,03ah	;983c   GOSUB8560:
	defb 04dh,024h,0efh,022h,030h,0a2h,095h,0efh,094h,0eah,08fh,082h,080h,0a3h,022h,03ah	;9841   M$="0「おまえはっ♣♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;9851   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;9856   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;985b   GOSUB500:
	defb 089h,00eh,0a4h,01fh	;9860   GOTO8100
	defb 000h
l8170_fin:
;     "Tu!"
; "Cuidado, tiene mucha mas fuerza que los otros." F(15) a 3
l8180:	defw l8180_fin,8180		;9865   8180
	defb 04dh,024h,0efh,022h,030h,083h,062h,086h,0e2h,099h,0fbh,080h,04dh,04eh,080h,032h,031h,09ah,092h,0e2h,0eah,020h,092h,0efh	;9869   M$="0♦bをつけろ♠MN♠21こいつは いままて゛のijの klもの bを mっしている♠○":
	defb 0efh,0e3h,0deh,0e9h,069h,06ah,0e9h,020h,06bh,06ch,0f3h,0e9h,020h,062h,086h,020h,06dh,08fh,09ch,0e3h,092h,0f9h,080h,084h	;9881
	defb 022h,03ah	;9899
	defb 08dh,00eh,0c8h,000h,03ah	;989b   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;98a0   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;98a5   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,014h,03ah	;98aa   F(15)=3:
	defb 089h,00eh,0a4h,01fh	;98b2   GOTO8100
	defb 000h
l8180_fin:
;     "Ten cuidado, Yoshitaka! / Desprende muchisima mas energia que los demonios de antes!"
; "Yo no soy como Orgel: no te quiero de amigo"
l8190:	defw l8190_fin,8190		;98b7   8190
	defb 08dh,00eh,0d0h,007h,03ah	;98bb   GOSUB2000:
	defb 08dh,00eh,07ah,021h,03ah	;98c0   GOSUB8570:
	defb 04dh,024h,0efh,022h,030h,083h,077h,0eah,020h,0b5h,0d9h,0b9h,0deh,0d9h,0e4h,0eah,0e1h,096h,0deh,08fh,0e3h,0a4h,095h,0efh	;98c5   M$="0♦wは オルケ゛ルとはちか゛って、おまえをuaにすることなと゛ vえてないんた゛よ♠○":
	defb 094h,086h,075h,061h,0e6h,09dh,0f9h,09ah,0e4h,0e5h,0e4h,0deh,020h,076h,094h,0e3h,0e5h,092h,0fdh,0e0h,0deh,0f6h,080h,084h	;98dd
	defb 022h,03ah	;98f5
	defb 08dh,00eh,0c8h,000h,03ah	;98f7   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;98fc   W=200:
	defb 08dh,00eh,0f4h,001h	;9901   GOSUB500
	defb 000h
l8190_fin:
;     "Yo no soy como Orgel: ni se me ocurre hacerte de los nuestros!"
; "Mataste a mi querido Death Hopper"
l8200:	defw l8200_fin,8200		;9906   8200
	defb 04dh,024h,0efh,022h,030h,083h,077h,0e9h,078h,079h,0e5h,020h,0c3h,0deh,0bdh,0a5h,0ceh,0afh,0cah,0dfh,0b0h,086h,020h,070h	;990a   M$="0♦wのxyな テ゛ス・ホッハ゜ーを pした おまえを、ゆるすことなと゛ て゛きないのた゛からね♠○":
	defb 09ch,0e0h,020h,095h,0efh,094h,086h,0a4h,0f5h,0f9h,09dh,09ah,0e4h,0e5h,0e4h,0deh,020h,0e3h,0deh,097h,0e5h,092h,0e9h,0e0h	;9922
	defb 0deh,096h,0f7h,0e8h,080h,084h,022h,03ah	;993a
	defb 08dh,00eh,0c8h,000h,03ah	;9942   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9947   W=200:
	defb 08dh,00eh,0f4h,001h	;994c   GOSUB500
	defb 000h
l8200_fin:
;     "Mataste a mi querido Death Hopper, y eso no te lo puedo perdonar!"
; "Este es tu ultimo banquete. Muere!"
l8210:	defw l8210_fin,8210		;9951   8210
	defb 04dh,024h,0efh,022h,030h,083h,095h,0efh,094h,0e6h,0e4h,08fh,0e3h,020h,07ah,07bh,0e9h,07ch,086h,020h,077h,096h,0deh,020h	;9955   M$="0♦おまえにとって z{の|を wか゛ おこなってあけ゛よう♠2}ねええええっ♠○":
	defb 095h,09ah,0e5h,08fh,0e3h,091h,099h,0deh,0f6h,093h,080h,032h,07dh,0e8h,094h,094h,094h,094h,08fh,080h,084h,022h,03ah	;996d
	defb 08dh,00eh,0c8h,000h,03ah	;9984   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9989   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;998e   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;9993   GOSUB2050:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;9998   _FO(-1,5):
	defb 09fh,03ah	;99a2   CLS:
	defb 0bdh,0efh,08ch	;99a4   COLOR=RESTORE
	defb 000h
l8210_fin:
;     "Yo te dare tu ultimo banquete! Muereee!"
; "Matasteis a mis padres. No parare hasta acabar con todos"
l8220:	defw l8220_fin,8220		;99a8   8220
	defb 08dh,00eh,084h,021h,03ah	;99ac   GOSUB8580:
	defb 04dh,024h,0efh,022h,030h,0a2h,095h,0efh,094h,0f7h,0eah,020h,06eh,086h,070h,09ch,0e0h,080h,020h,06fh,086h,070h,09ch,0e0h	;99b1   M$="0「おまえらは nをpした♠ oをpした♠12qのrしみと sしみは おまえらを すへ゛てpすまて゛ tえないっ♠」":
	defb 080h,031h,032h,071h,0e9h,072h,09ch,0f0h,0e4h,020h,073h,09ch,0f0h,0eah,020h,095h,0efh,094h,0f7h,086h,020h,09dh,0edh,0deh	;99c9
	defb 0e3h,070h,09dh,0efh,0e3h,0deh,020h,074h,094h,0e5h,092h,08fh,080h,0a3h,022h,03ah	;99e1
	defb 08dh,00eh,0c8h,000h,03ah	;99f1   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;99f6   W=200:
	defb 08dh,00eh,0f4h,001h	;99fb   GOSUB500
	defb 000h
l8220_fin:
;     "Matasteis a mi padre! Matasteis a mi madre! / Mi odio y mi pena no se apagaran hasta mataros a todos!"
; "El ultimo banquete es el tuyo!"
l8230:	defw l8230_fin,8230		;9a00   8230
	defb 04dh,024h,0efh,022h,030h,0a2h,07ah,07bh,0e9h,07ch,0e4h,0e5h,0f9h,0e9h,0eah,020h,095h,0efh,094h,0e9h,0eeh,093h,0e0h,0deh	;9a04   M$="0「z{の|となるのは おまえのほうた゛っ♠♠」":
	defb 08fh,080h,080h,0a3h,022h,03ah	;9a1c
	defb 08dh,00eh,0c8h,000h,03ah	;9a22   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9a27   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9a2c   GOSUB500:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,020h,000h,029h,03ah	;9a31   _SOUT(&H20):
	defb 08dh,00eh,08eh,021h,03ah	;9a3c   GOSUB8590:
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,01eh,029h,03ah	;9a41   _MGSND(4,&H80,30):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;9a52   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;9a5d   GOSUB2110:
	defb 0bdh,0efh,08ch,03ah	;9a62   COLOR=RESTORE:
	defb 09fh,03ah	;9a66   CLS:
	defb 089h,00eh,028h,023h	;9a68   GOTO9000
	defb 000h
l8230_fin:
;     "El ultimo banquete va a ser el tuyo!!"

mujer_cama:
; Yoshimi, encogida en la cama
l8500:	defw l8500_fin,8500		;9a6d   8500
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,05fh,02ch,00fh,06fh,029h,02ch,012h,0d9h,028h,00fh,050h,02ch,00fh,030h	;9a71   COPY(0,64)-(95,111),1TO(80,48),3:
	defb 029h,02ch,014h,03ah	;9a89
	defb 08eh	;9a8d   RETURN
	defb 000h
l8500_fin:

mujer_boca:
; Mueve la boca
l8510:	defw l8510_fin,8510		;9a8f   8510
	defb 0d6h,028h,00fh,040h,02ch,00fh,030h,029h,0f2h,028h,00fh,057h,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,070h,02ch,00fh	;9a93   COPY(64,48)-(87,63),1TO(112,56),3:
	defb 038h,029h,02ch,014h,03ah	;9aab
	defb 08eh	;9ab0   RETURN
	defb 000h
l8510_fin:

mujer_abraza:
; Los dos, de cerca
l8520:	defw l8520_fin,8520		;9ab2   8520
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,030h,02ch,00fh,020h	;9ab6   COPY(0,112)-(159,191),1TO(48,32),3:
	defb 029h,02ch,014h,03ah	;9ace
	defb 08eh	;9ad2   RETURN
	defb 000h
l8520_fin:

mujer_cabeza:
; Ella mueve la cabeza, dos veces
l8530:	defw l8530_fin,8530		;9ad4   8530
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;9ad8   FORI=0TO1:
	defb 0d6h,028h,00fh,078h,02ch,00fh,020h,029h,0f2h,028h,00fh,097h,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,040h,02ch,00fh	;9adf   COPY(120,32)-(151,63),1TO(64,80),3:
	defb 050h,029h,02ch,014h,03ah	;9af7
	defb 057h,0efh,00fh,050h,03ah	;9afc   W=80:
	defb 08dh,00eh,012h,002h	;9b01   GOSUB530
	defb 000h
l8530_fin:
; El otro dibujo
l8540:	defw l8540_fin,8540		;9b06   8540
	defb 0d6h,028h,00fh,010h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,02fh,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,040h,02ch,00fh	;9b0a   COPY(16,160)-(47,191),1TO(64,80),3:
	defb 050h,029h,02ch,014h,03ah	;9b22
	defb 057h,0efh,00fh,050h,03ah	;9b27   W=80:
	defb 08dh,00eh,012h,002h,03ah	;9b2c   GOSUB530:
	defb 083h,03ah	;9b31   NEXT:
	defb 08eh	;9b33   RETURN
	defb 000h
l8540_fin:

mujer_aparece:
; El plano se ensancha hacia la derecha, hasta la mujer
l8550:	defw l8550_fin,8550		;9b35   8550
	defb 082h,049h,0efh,011h,0d9h,00fh,030h,03ah	;9b39   FORI=0TO48:
	defb 0d6h,028h,049h,02ch,00fh,070h,029h,0f2h,028h,00fh,09fh,0f1h,013h,0f3h,049h,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh	;9b41   COPY(I,112)-(159+2*I,191),1TO(48-I/2,32),3:
	defb 030h,0f2h,049h,0f4h,013h,02ch,00fh,020h,029h,02ch,014h,03ah	;9b59
	defb 083h,03ah	;9b65   NEXT:
	defb 08eh	;9b67   RETURN
	defb 000h
l8550_fin:

mujer_el:
; El se vuelve
l8560:	defw l8560_fin,8560		;9b69   8560
	defb 0d6h,028h,00fh,060h,02ch,00fh,040h,029h,0f2h,028h,00fh,09fh,02ch,00fh,06fh,029h,02ch,012h,0d9h,028h,00fh,018h,02ch,00fh	;9b6d   COPY(96,64)-(159,111),1TO(24,32),3:
	defb 020h,029h,02ch,014h,03ah	;9b85
	defb 08eh	;9b8a   RETURN
	defb 000h
l8560_fin:

mujer_cara:
; Ella, de cerca, con Yoshimi delante
l8570:	defw l8570_fin,8570		;9b8c   8570
	defb 0d6h,028h,00fh,030h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,02fh,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh,020h	;9b90   COPY(48,0)-(111,47),1TO(32,32),3:
	defb 029h,02ch,014h,03ah	;9ba8
	defb 08eh	;9bac   RETURN
	defb 000h
l8570_fin:

mujer_enfrente:
; El, entero
l8580:	defw l8580_fin,8580		;9bae   8580
	defb 0d6h,028h,00fh,0a0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,078h,02ch,00fh,030h	;9bb2   COPY(160,0)-(255,63),1TO(120,48),3:
	defb 029h,02ch,014h,03ah	;9bca
	defb 08eh	;9bce   RETURN
	defb 000h
l8580_fin:

mujer_energia:
; Unos rayos azules se turnan a su alrededor, 21 veces
l8590:	defw l8590_fin,8590		;9bd0   8590
	defb 082h,04ah,0efh,011h,0d9h,00fh,014h,03ah	;9bd4   FORJ=0TO20:
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;9bdc   FORI=0TO1:
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,040h,0f1h,049h,0f3h,00fh,018h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,057h,0f1h,049h,0f3h,00fh	;9be3   COPY(160,64+I*24)-(255,87+I*24),1TO(0,120),0:
	defb 018h,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h,029h,02ch,011h,03ah	;9bfb
	defb 0d6h,028h,00fh,0a0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h,029h	;9c09   COPY(160,0)-(255,63),1TO(0,120),0,TPSET:
	defb 02ch,011h,02ch,054h,0c2h,03ah	;9c21
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,057h,02ch,00fh,0b7h,029h,02ch,011h,0d9h,028h,00fh,078h,02ch,00fh,030h	;9c27   COPY(0,120)-(87,183),0TO(120,48),3:
	defb 029h,02ch,014h,03ah	;9c3f
	defb 083h,03ah	;9c43   NEXT:
	defb 083h,03ah	;9c45   NEXT:
	defb 08eh	;9c47   RETURN
	defb 000h
l8590_fin:


; ===== 5. FUERA =====

fuera:
; El heroe de cerca y en trozos
l9000:	defw l9000_fin,9000		;9c49   9000
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9c4d   SETPAGE,3:
	defb 09fh,03ah	;9c55   CLS:
	defb 0cfh,022h,061h,034h,02dh,034h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;9c57   BLOAD"a4-4.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;9c65   _BIRON(3,0,1,0)
	defb 000h
l9000_fin:
; El enemigo y el tajo
l9010:	defw l9010_fin,9010		;9c75   9010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9c79   SETPAGE,3:
	defb 09fh,03ah	;9c81   CLS:
	defb 0cfh,022h,061h,034h,02dh,035h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;9c83   BLOAD"a4-5.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;9c91   _BIRON(3,0,2,0)
	defb 000h
l9010_fin:
; Los kanji de la pelea
l9020:	defw l9020_fin,9020		;9ca1   9020
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9ca5   SETPAGE,3:
	defb 09fh,03ah	;9cad   CLS:
	defb 0cfh,022h,062h,074h,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;9caf   BLOAD"bt-f.dat",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh	;9cbd   _KORON
	defb 000h
l9020_fin:
; Con la musica de la pelea
l9030:	defw l9030_fin,9030		;9cc4   9030
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;9cc8   SETPAGE3,3:
	defb 09fh,03ah	;9cd1   CLS:
	defb 08dh,00eh,0ach,008h,03ah	;9cd3   GOSUB2220:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,004h,000h,029h	;9cd8   _SOUT(&H4)
	defb 000h
l9030_fin:
; El entra desde la derecha
l9040:	defw l9040_fin,9040		;9ce3   9040
	defb 08dh,00eh,034h,008h,03ah	;9ce7   GOSUB2100:
	defb 08dh,00eh,01ch,025h,03ah	;9cec   GOSUB9500:
	defb 08dh,00eh,03eh,008h,03ah	;9cf1   GOSUB2110:
	defb 09fh,03ah	;9cf6   CLS:
	defb 08dh,00eh,034h,008h	;9cf8   GOSUB2100
	defb 000h
l9040_fin:
; "Criatura que te arrastras en la oscuridad..."
l9100:	defw l9100_fin,9100		;9cfd   9100
	defb 08dh,00eh,026h,025h,03ah	;9d01   GOSUB9510:
	defb 04dh,024h,0efh,022h,030h,0a2h,066h,0e6h,093h,09ah,0deh,0f2h,098h,0a4h,067h,068h,069h,0f6h,0a1h,0a3h,022h,03ah	;9d06   M$="0「fにうこ゛めく、ghiよ。」":
	defb 08dh,00eh,0c8h,000h,03ah	;9d1c   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;9d21   W=100:
	defb 08dh,00eh,0f4h,001h	;9d26   GOSUB500
	defb 000h
l9100_fin:
;     "Bestia que te retuerces en la oscuridad."
; "Mi deber es devolverte a ella"
l9110:	defw l9110_fin,9110		;9d2b   9110
	defb 08dh,00eh,030h,025h,03ah	;9d2f   GOSUB9520:
	defb 04dh,024h,0efh,022h,030h,0a2h,095h,0efh,094h,0e9h,06ah,092h,05bh,06bh,086h,020h,066h,0edh,0f3h,0e4h,0deh,09dh,096h,0deh	;9d34   M$="0「おまえのjい[kを fへもと゛すか゛ せっしゃのno♠」":
	defb 020h,09eh,08fh,09ch,08ch,0e9h,06eh,06fh,080h,0a3h,022h,03ah	;9d4c
	defb 08dh,00eh,0c8h,000h,03ah	;9d58   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9d5d   W=200:
	defb 08dh,00eh,0f4h,001h	;9d62   GOSUB500
	defb 000h
l9110_fin:
;     "Mi deber es devolver tu feo rencor a la oscuridad!"
; "Desaparece de este mundo!"
l9120:	defw l9120_fin,9120		;9d67   9120
	defb 08dh,00eh,03ah,025h,03ah	;9d6b   GOSUB9530:
	defb 08dh,00eh,04eh,025h,03ah	;9d70   GOSUB9550:
	defb 04dh,024h,0efh,022h,030h,0a2h,070h,094h,0e3h,0f3h,0f7h,095h,093h,096h,080h,031h,032h,09ah,0e9h,075h,073h,071h,072h,074h	;9d75   M$="0「pえてもらおうか♠12このusqrtから♠」":
	defb 096h,0f7h,080h,0a3h,022h,03ah	;9d8d
	defb 08dh,00eh,0c8h,000h,03ah	;9d93   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9d98   W=200:
	defb 08dh,00eh,0f4h,001h	;9d9d   GOSUB500
	defb 000h
l9120_fin:
;     "Vas a desaparecer / de este mundo!"
; "La criatura eres tu"
l9130:	defw l9130_fin,9130		;9da2   9130
	defb 08dh,00eh,002h,008h,03ah	;9da6   GOSUB2050:
	defb 08dh,00eh,0d0h,007h,03ah	;9dab   GOSUB2000:
	defb 08dh,00eh,058h,025h,03ah	;9db0   GOSUB9560:
	defb 04dh,024h,0efh,022h,030h,083h,06ah,092h,0e9h,0eah,020h,095h,0efh,094h,0e9h,0eeh,093h,0e0h,0deh,080h,084h,022h,03ah	;9db5   M$="0♦jいのは おまえのほうた゛♠○":
	defb 08dh,00eh,0c8h,000h,03ah	;9dcc   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9dd1   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9dd6   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;9ddb   GOSUB2050:
	defb 08dh,00eh,0d0h,007h,03ah	;9de0   GOSUB2000:
	defb 089h,00eh,010h,027h	;9de5   GOTO10000
	defb 000h
l9130_fin:
;     "El feo eres tu!"

fuera_entra:
; La figura entera se desliza hacia la izquierda
l9500:	defw l9500_fin,9500		;9dea   9500
	defb 0afh,028h,00fh,010h,02ch,00fh,028h,029h,0f2h,028h,00fh,0efh,02ch,00fh,067h,029h,02ch,013h,02ch,042h,046h,03ah	;9dee   LINE(16,40)-(239,103),2,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;9e04   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,060h,02ch,00fh,0b7h,029h,02ch,013h,02ch,042h,046h,03ah	;9e0c   LINE(0,120)-(96,183),2,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9e21   SETPAGE,3:
	defb 0d6h,028h,011h,02ch,00fh,048h,029h,0f2h,028h,00fh,05fh,02ch,00fh,087h,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h,029h	;9e29   COPY(0,72)-(95,135),1TO(0,120),0,TPSET:
	defb 02ch,011h,02ch,054h,0c2h,03ah	;9e41
	defb 082h,049h,0efh,011h,0d9h,00fh,030h,03ah	;9e47   FORI=0TO48:
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,060h,02ch,00fh,0b7h,029h,02ch,011h,0d9h,028h,00fh,090h,0f2h,049h,02ch	;9e4f   COPY(0,120)-(96,183),0TO(144-I,40),3:
	defb 00fh,028h,029h,02ch,014h,03ah	;9e67
	defb 083h,03ah	;9e6d   NEXT:
	defb 08eh	;9e6f   RETURN
	defb 000h
l9500_fin:

fuera_cara:
; El plano de cerca
l9510:	defw l9510_fin,9510		;9e71   9510
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;9e75   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,0a0h,02ch,00fh,0bfh,029h,02ch,013h,02ch,042h,046h,03ah	;9e7d   LINE(0,120)-(160,191),2,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9e92   SETPAGE,3:
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,047h,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h,029h,02ch	;9e9a   COPY(0,0)-(159,71),1TO(0,120),0,TPSET:
	defb 011h,02ch,054h,0c2h,03ah	;9eb2
	defb 082h,049h,0efh,011h,0d9h,00fh,020h,03ah	;9eb7   FORI=0TO32:
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,0a0h,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,050h,0f2h,049h,02ch	;9ebf   COPY(0,120)-(160,191),0TO(80-I,40),3:
	defb 00fh,028h,029h,02ch,014h,03ah	;9ed7
	defb 083h,03ah	;9edd   NEXT:
	defb 08eh	;9edf   RETURN
	defb 000h
l9510_fin:

fuera_mano:
; La mano, abierta
l9520:	defw l9520_fin,9520		;9ee1   9520
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;9ee5   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,02fh,02ch,00fh,0bfh,029h,02ch,013h,02ch,042h,046h,03ah	;9eed   LINE(0,120)-(47,191),2,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9f02   SETPAGE,3:
	defb 0d6h,028h,00fh,0d0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h,029h	;9f0a   COPY(208,0)-(255,71),1TO(0,120),0,TPSET:
	defb 02ch,011h,02ch,054h,0c2h,03ah	;9f22
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,02fh,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,098h,02ch,00fh,028h	;9f28   COPY(0,120)-(47,191),0TO(152,40),3:
	defb 029h,02ch,014h,03ah	;9f40
	defb 08eh	;9f44   RETURN
	defb 000h
l9520_fin:

fuera_mira:
; La cara
l9530:	defw l9530_fin,9530		;9f46   9530
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;9f4a   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,037h,02ch,00fh,0bfh,029h,02ch,013h,02ch,042h,046h,03ah	;9f52   LINE(0,120)-(55,191),2,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9f67   SETPAGE,3:
	defb 0d6h,028h,00fh,060h,02ch,00fh,048h,029h,0f2h,028h,00fh,09fh,02ch,00fh,077h,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h	;9f6f   COPY(96,72)-(159,119),1TO(0,120),0,TPSET:
	defb 029h,02ch,011h,02ch,054h,0c2h,03ah	;9f87
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,037h,02ch,00fh,0a7h,029h,02ch,011h,0d9h,028h,00fh,060h,02ch,00fh,028h	;9f8e   COPY(0,120)-(55,167),0TO(96,40),3
	defb 029h,02ch,014h	;9fa6
	defb 000h
l9530_fin:

fuera_puno:
; Y el punio
l9540:	defw l9540_fin,9540		;9faa   9540
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;9fae   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,037h,02ch,00fh,0bfh,029h,02ch,013h,02ch,042h,046h,03ah	;9fb6   LINE(0,120)-(55,191),2,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9fcb   SETPAGE,3:
	defb 0d6h,028h,00fh,0a0h,02ch,011h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,047h,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h,029h	;9fd3   COPY(160,0)-(207,71),1TO(0,120),0,TPSET:
	defb 02ch,011h,02ch,054h,0c2h,03ah	;9feb
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,02fh,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,098h,02ch,00fh,028h	;9ff1   COPY(0,120)-(47,191),0TO(152,40),3:
	defb 029h,02ch,014h,03ah	;a009
	defb 08eh	;a00d   RETURN
	defb 000h
l9540_fin:

fuera_brilla:
; Un fogonazo despacio
l9550:	defw l9550_fin,9550		;a00f   9550
	defb 0bdh,0efh,028h,012h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;a013   COLOR=(1,7,7,7):
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02bh,000h,029h,03ah	;a01f   _SOUT(&H2B):
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;a02a   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;a034   COLOR=(1,I,I,I):
	defb 057h,0efh,00fh,032h,03ah	;a040   W=50:
	defb 08dh,00eh,012h,002h,03ah	;a045   GOSUB530:
	defb 083h,03ah	;a04a   NEXT:
	defb 08eh	;a04c   RETURN
	defb 000h
l9550_fin:

fuera_enemigo:
; El enemigo sube desde abajo
l9560:	defw l9560_fin,9560		;a04e   9560
	defb 082h,049h,0efh,011h,0d9h,00fh,037h,03ah	;a052   FORI=0TO55:
	defb 0d6h,028h,00fh,060h,02ch,00fh,040h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,040h,0f1h,049h,029h,02ch,013h,0d9h,028h,00fh,050h	;a05a   COPY(96,64)-(191,64+I),2TO(80,95-I),3:
	defb 02ch,00fh,05fh,0f2h,049h,029h,02ch,014h,03ah	;a072
	defb 083h,03ah	;a07b   NEXT:
	defb 08eh	;a07d   RETURN
	defb 000h
l9560_fin:


; ===== 6. LA PELEA =====

pelea:
; F(15), nada: se queda a cero
l10000:	defw l10000_fin,10000		;a07f   10000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;a083   F(15)=0:
	defb 03ah,08fh,0e6h,023h	;a08b   '#
	defb 000h
l10000_fin:
; Pantalla limpia
l10005:	defw l10005_fin,10005		;a090   10005
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;a094   SETPAGE3,3:
	defb 09fh	;a09d   CLS
	defb 000h
l10005_fin:

pelea_vuelta:
; El, en guardia
l10010:	defw l10010_fin,10010		;a09f   10010
	defb 08dh,00eh,03eh,008h,03ah	;a0a3   GOSUB2110:
	defb 09fh,03ah	;a0a8   CLS:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h,03ah	;a0aa   _FO(-1,1):
	defb 08dh,00eh,004h,029h,03ah	;a0b4   GOSUB10500:
	defb 08dh,00eh,034h,008h,03ah	;a0b9   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,016h,029h	;a0be   _FI(-1,5)
	defb 000h
l10010_fin:
; Cuatro poderes, o tres si F(15) valiera 1, que aqui no pasa
l10100:	defw l10100_fin,10100		;a0c8   10100
	defb 020h,08dh,00eh,002h,008h,03ah	;a0cc    GOSUB2050:
	defb 08ch,00eh,07eh,027h,03ah	;a0d2   RESTORE10110:
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,012h,0dah	;a0d7   IFF(15)=1THEN
	defb 043h,04dh,0efh,014h	;a0e0   CM=3
	defb 03ah,0a1h,043h,04dh,0efh,015h	;a0e4   ELSECM=4
	defb 000h
l10100_fin:
; Saca el menu
l10105:	defw l10105_fin,10105		;a0eb   10105
	defb 020h,08dh,00eh,0dch,005h,03ah	;a0ef    GOSUB1500:
	defb 089h,00eh,088h,027h	;a0f5   GOTO10120
	defb 000h
l10105_fin:
; Onda de choque, rayo de tierra, llama purificadora, la espada Sohaken
l10110:	defw l10110_fin,10110		;a0fa   10110
	defb 084h,020h,0cah,0c4h,0deh,0b3h,0cah,02ch,0bch,0deh,0d7h,0b2h,0bah,0b3h,02ch,0bch,0deh,0aeh,0b3h,0b6h,0b4h,0ddh,02ch,0bfh	;a0fe   DATA ハト゛ウハ,シ゛ライコウ,シ゛ョウカエン,ソウハケン
	defb 0b3h,0cah,0b9h,0ddh	;a116
	defb 000h
l10110_fin:
;     Hadoha
;     Jiraiko
;     Jokaen
;     Sohaken
; A donde llevan
l10120:	defw l10120_fin,10120		;a11b   10120
	defb 095h,053h,043h,089h,00eh,092h,027h,02ch,00eh,0a6h,027h,02ch,00eh,09ch,027h,02ch,00eh,0d8h,027h	;a11f   ONSCGOTO10130,10150,10140,10200
	defb 000h
l10120_fin:
; La onda: fogonazo blanco
l10130:	defw l10130_fin,10130		;a133   10130
	defb 04dh,024h,0efh,022h,030h,0a2h,04bh,04eh,04fh,08fh,080h,0a3h,022h,03ah	;a137   M$="0「KNOっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a145   GOSUB200:
	defb 08dh,00eh,030h,025h,03ah	;a14a   GOSUB9520:
	defb 08dh,00eh,044h,025h,03ah	;a14f   GOSUB9540:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h,03ah	;a154   _SOUT(&H26):
	defb 08dh,00eh,068h,029h,03ah	;a15f   GOSUB10600:
	defb 089h,00eh,0b0h,027h	;a164   GOTO10160
	defb 000h
l10130_fin:
;     "Hadoha, onda de choque!"
; La llama: rojo
l10140:	defw l10140_fin,10140		;a169   10140
	defb 04dh,024h,0efh,022h,030h,0a2h,053h,054h,055h,08fh,080h,0a3h,022h,03ah	;a16d   M$="0「STUっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a17b   GOSUB200:
	defb 08dh,00eh,030h,025h,03ah	;a180   GOSUB9520:
	defb 08dh,00eh,044h,025h,03ah	;a185   GOSUB9540:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,031h,000h,029h,03ah	;a18a   _SOUT(&H31):
	defb 08dh,00eh,072h,029h,03ah	;a195   GOSUB10610:
	defb 089h,00eh,0b0h,027h	;a19a   GOTO10160
	defb 000h
l10140_fin:
;     "Jokaen, llama purificadora!"
; El rayo: azul
l10150:	defw l10150_fin,10150		;a19f   10150
	defb 04dh,024h,0efh,022h,030h,0a2h,050h,051h,052h,08fh,080h,0a3h,022h,03ah	;a1a3   M$="0「PQRっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a1b1   GOSUB200:
	defb 08dh,00eh,030h,025h,03ah	;a1b6   GOSUB9520:
	defb 08dh,00eh,044h,025h,03ah	;a1bb   GOSUB9540:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;a1c0   _SOUT(&H27):
	defb 08dh,00eh,07ch,029h	;a1cb   GOSUB10620
	defb 000h
l10150_fin:
;     "Jiraiko, rayo de tierra!"
; El enemigo no se inmuta
l10160:	defw l10160_fin,10160		;a1d0   10160
	defb 08dh,00eh,002h,008h,03ah	;a1d4   GOSUB2050:
	defb 08dh,00eh,0d0h,007h,03ah	;a1d9   GOSUB2000:
	defb 08dh,00eh,086h,029h	;a1de   GOSUB10630
	defb 000h
l10160_fin:
; "No me hace nada!"
l10170:	defw l10170_fin,10170		;a1e3   10170
	defb 04dh,024h,0efh,022h,030h,083h,097h,096h,0e7h,0fch,080h,032h,09fh,0fdh,0e5h,0f3h,0e9h,080h,084h,022h,03ah	;a1e7   M$="0♦きかぬわ♠2そんなもの♠○":
	defb 08dh,00eh,0c8h,000h,03ah	;a1fc   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;a201   W=100:
	defb 08dh,00eh,0f4h,001h	;a206   GOSUB500
	defb 000h
l10170_fin:
;     "Eso no me hace nada!"
; "Onda de la gran destruccion!"
l10180:	defw l10180_fin,10180		;a20b   10180
	defb 04dh,024h,0efh,022h,030h,083h,059h,05ah,04bh,05bh,04fh,04eh,08fh,080h,084h,022h,03ah	;a20f   M$="0♦YZK[ONっ♠○":
	defb 08dh,00eh,0c8h,000h,03ah	;a220   GOSUB200:
	defb 08dh,00eh,090h,029h,03ah	;a225   GOSUB10640:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;a22a   _FO(-1,10):
	defb 09fh,03ah	;a235   CLS:
	defb 0bdh,0efh,08ch	;a237   COLOR=RESTORE
	defb 000h
l10180_fin:
;     "Onda de rencor de la gran destruccion!"
; Le dan, y vuelta a empezar. No hay vida que perder
l10190:	defw l10190_fin,10190		;a23b   10190
	defb 04dh,024h,0efh,022h,030h,0a2h,093h,0fch,08fh,080h,0a3h,022h,03ah	;a23f   M$="0「うわっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a24c   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;a251   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;a256   GOSUB500:
	defb 089h,00eh,01ah,027h	;a25b   GOTO10010
	defb 000h
l10190_fin:
;     "Uah!"
; La espada: como usarla
l10200:	defw l10200_fin,10200		;a260   10200
	defb 020h,08dh,00eh,002h,008h,03ah	;a264    GOSUB2050:
	defb 08ch,00eh,0e2h,027h,03ah	;a26a   RESTORE10210:
	defb 043h,04dh,0efh,013h,03ah	;a26f   CM=2:
	defb 08dh,00eh,0dch,005h,03ah	;a274   GOSUB1500:
	defb 089h,00eh,0ech,027h	;a279   GOTO10220
	defb 000h
l10200_fin:
; Cortar o clavar
l10210:	defw l10210_fin,10210		;a27e   10210
	defb 084h,020h,097h,0f9h,02ch,0e2h,098h	;a282   DATA きる,つく
	defb 000h
l10210_fin:
; A donde llevan
l10220:	defw l10220_fin,10220		;a28a   10220
	defb 095h,053h,043h,089h,00eh,0f6h,027h,02ch,00eh,00ah,028h	;a28e   ONSCGOTO10230,10250
	defb 000h
l10220_fin:
; Cortar: el tajo, en tres trazos
l10230:	defw l10230_fin,10230		;a29a   10230
	defb 08dh,00eh,0e0h,029h,03ah	;a29e   GOSUB10720:
	defb 04dh,024h,0efh,022h,030h,0a2h,04ah,04bh,04ch,08fh,080h,0a3h,022h,03ah	;a2a3   M$="0「JKLっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a2b1   GOSUB200:
	defb 09fh,03ah	;a2b6   CLS:
	defb 0bdh,0efh,028h,00fh,00ah,02ch,018h,02ch,017h,02ch,012h,029h,03ah	;a2b8   COLOR=(10,7,6,1):
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h,03ah	;a2c5   _SOUT(&H2D):
	defb 08dh,00eh,0c2h,029h,03ah	;a2d0   GOSUB10690:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,015h,029h,03ah	;a2d5   _FO(-1,4):
	defb 0d6h,028h,00fh,060h,02ch,00fh,078h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,030h,02ch,00fh	;a2df   COPY(96,120)-(255,191),2TO(48,40),3:
	defb 028h,029h,02ch,014h,03ah	;a2f7
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,019h,029h	;a2fc   _FI(-1,8)
	defb 000h
l10230_fin:
;     "Sohaken!"
; "Ni un rasgunio!"
l10240:	defw l10240_fin,10240		;a306   10240
	defb 04dh,024h,0efh,022h,030h,0a2h,0e1h,098h,09ch,08eh,093h,080h,0ebh,0deh,098h,0e4h,0f3h,09ch,0e5h,092h,080h,0a3h,022h,03ah	;a30a   M$="0「ちくしょう♠ひ゛くともしない♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a322   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a327   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a32c   GOSUB500:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;a331   _FO(-1,5):
	defb 089h,00eh,01ah,027h	;a33b   GOTO10010
	defb 000h
l10240_fin:
;     "Maldicion! Ni se inmuta!"
; Clavar: sigue la pelea
l10250:	defw l10250_fin,10250		;a340   10250
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,014h,029h,03ah	;a344   _MGSND(4,&H80,20):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;a355   _FO(-1,5):
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;a35f   _CLRSD:
	defb 08dh,00eh,03eh,008h,03ah	;a366   GOSUB2110:
	defb 09fh,03ah	;a36b   CLS:
	defb 089h,00eh,0f8h,02ah	;a36d   GOTO11000
	defb 000h
l10250_fin:

pelea_guardia:
; El, en guardia
l10500:	defw l10500_fin,10500		;a372   10500
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;a376   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,0a0h,02ch,00fh,0bfh,029h,02ch,013h,02ch,042h,046h,03ah	;a37e   LINE(0,120)-(160,191),2,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a393   SETPAGE,3:
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,047h,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h,029h,02ch	;a39b   COPY(0,0)-(159,71),1TO(0,120),0,TPSET:
	defb 011h,02ch,054h,0c2h,03ah	;a3b3
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,0a0h,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,030h,02ch,00fh,028h	;a3b8   COPY(0,120)-(160,191),0TO(48,40),3:
	defb 029h,02ch,014h,03ah	;a3d0
	defb 08eh	;a3d4   RETURN
	defb 000h
l10500_fin:

pelea_blanco:
; Blanco, que se apaga despacio
l10600:	defw l10600_fin,10600		;a3d6   10600
	defb 0bdh,0efh,028h,012h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;a3da   COLOR=(1,7,7,7):
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;a3e6   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;a3f0   COLOR=(1,I,I,I):
	defb 057h,0efh,00fh,032h,03ah	;a3fc   W=50:
	defb 08dh,00eh,012h,002h,03ah	;a401   GOSUB530:
	defb 083h,03ah	;a406   NEXT:
	defb 08eh	;a408   RETURN
	defb 000h
l10600_fin:

pelea_rojo:
; Rojo
l10610:	defw l10610_fin,10610		;a40a   10610
	defb 0bdh,0efh,028h,012h,02ch,018h,02ch,011h,02ch,011h,029h,03ah	;a40e   COLOR=(1,7,0,0):
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;a41a   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,011h,02ch,011h,029h,03ah	;a424   COLOR=(1,I,0,0):
	defb 057h,0efh,00fh,03ch,03ah	;a430   W=60:
	defb 08dh,00eh,012h,002h,03ah	;a435   GOSUB530:
	defb 083h,03ah	;a43a   NEXT:
	defb 08eh	;a43c   RETURN
	defb 000h
l10610_fin:

pelea_azul:
; Azul
l10620:	defw l10620_fin,10620		;a43e   10620
	defb 0bdh,0efh,028h,012h,02ch,011h,02ch,011h,02ch,018h,029h,03ah	;a442   COLOR=(1,0,0,7):
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;a44e   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,011h,02ch,011h,02ch,049h,029h,03ah	;a458   COLOR=(1,0,0,I):
	defb 057h,0efh,00fh,050h,03ah	;a464   W=80:
	defb 08dh,00eh,012h,002h,03ah	;a469   GOSUB530:
	defb 083h,03ah	;a46e   NEXT:
	defb 08eh	;a470   RETURN
	defb 000h
l10620_fin:

pelea_enemigo:
; El enemigo, de lejos
l10630:	defw l10630_fin,10630		;a472   10630
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,058h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,077h,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh	;a476   COPY(192,88)-(255,119),2TO(96,64),3:
	defb 040h,029h,02ch,014h,03ah	;a48e
	defb 08eh	;a493   RETURN
	defb 000h
l10630_fin:

pelea_llamas:
; El suelo revienta en tres pasos: el primero
l10640:	defw l10640_fin,10640		;a495   10640
	defb 0d6h,028h,00fh,080h,02ch,00fh,0b0h,029h,0f2h,028h,00fh,08fh,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh	;a499   COPY(128,176)-(143,191),1TO(96,80),3,TPSET:
	defb 050h,029h,02ch,014h,02ch,054h,0c2h,03ah	;a4b1
	defb 0d6h,028h,00fh,090h,02ch,00fh,0b0h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,090h,02ch,00fh	;a4b9   COPY(144,176)-(159,191),1TO(144,80),3,TPSET:
	defb 050h,029h,02ch,014h,02ch,054h,0c2h,03ah	;a4d1
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h	;a4d9   _SOUT(&H25)
	defb 000h
l10640_fin:
; Mas alto
l10650:	defw l10650_fin,10650		;a4e4   10650
	defb 0d6h,028h,00fh,050h,02ch,00fh,098h,029h,0f2h,028h,00fh,067h,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,050h,02ch,00fh	;a4e8   COPY(80,152)-(103,191),1TO(80,56),3,TPSET:
	defb 038h,029h,02ch,014h,02ch,054h,0c2h,03ah	;a500
	defb 0d6h,028h,00fh,068h,02ch,00fh,098h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,098h,02ch,00fh	;a508   COPY(104,152)-(127,191),1TO(152,56),3,TPSET:
	defb 038h,029h,02ch,014h,02ch,054h,0c2h,03ah	;a520
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h	;a528   _SOUT(&H25)
	defb 000h
l10650_fin:
; Y mas
l10660:	defw l10660_fin,10660		;a533   10660
	defb 0d6h,028h,011h,02ch,00fh,088h,029h,0f2h,028h,00fh,027h,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,030h,02ch,00fh,028h	;a537   COPY(0,136)-(39,191),1TO(48,40),3,TPSET:
	defb 029h,02ch,014h,02ch,054h,0c2h,03ah	;a54f
	defb 0d6h,028h,00fh,028h,02ch,00fh,088h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,0a8h,02ch,00fh	;a556   COPY(40,136)-(79,191),1TO(168,40),3,TPSET:
	defb 028h,029h,02ch,014h,02ch,054h,0c2h,03ah	;a56e
	defb 05fh,053h,04fh,055h,054h,028h,00ch,025h,000h,029h,03ah	;a576   _SOUT(&H25):
	defb 08eh	;a581   RETURN
	defb 000h
l10660_fin:

pelea_hueco:
; Un hueco negro
l10670:	defw l10670_fin,10670		;a583   10670
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;a587   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a58f   LINE(0,120)-(79,199),0,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a5a4   SETPAGE,3:
	defb 08eh	;a5ac   RETURN
	defb 000h
l10670_fin:

pelea_copia:
; A la pantalla
l10680:	defw l10680_fin,10680		;a5ae   10680
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0c7h,029h,02ch,011h,0d9h,028h,00fh,058h,02ch,00fh,020h	;a5b2   COPY(0,120)-(79,199),0TO(88,32),3:
	defb 029h,02ch,014h,03ah	;a5ca
	defb 08eh	;a5ce   RETURN
	defb 000h
l10680_fin:

pelea_tajo:
; El trazo de la espada
l10690:	defw l10690_fin,10690		;a5d0   10690
	defb 08dh,00eh,0aeh,029h,03ah	;a5d4   GOSUB10670:
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,02fh,02ch,00fh,027h,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,078h,029h,02ch	;a5d9   COPY(0,0)-(47,39),2TO(0,120),0:
	defb 011h,03ah	;a5f1
	defb 08dh,00eh,0b8h,029h	;a5f3   GOSUB10680
	defb 000h
l10690_fin:
; El segundo
l10700:	defw l10700_fin,10700		;a5f8   10700
	defb 08dh,00eh,0aeh,029h,03ah	;a5fc   GOSUB10670:
	defb 0d6h,028h,00fh,0b0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,078h,029h	;a601   COPY(176,0)-(255,79),2TO(0,120),0:
	defb 02ch,011h,03ah	;a619
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;a61c   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,0b8h,029h,0f2h,028h,00fh,00fh,02ch,00fh,0c7h,029h,02ch,011h,02ch,042h,046h,03ah	;a624   LINE(0,184)-(15,199),0,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a639   SETPAGE,3:
	defb 08dh,00eh,0b8h,029h	;a641   GOSUB10680
	defb 000h
l10700_fin:
; Y las chispas
l10710:	defw l10710_fin,10710		;a646   10710
	defb 08dh,00eh,0aeh,029h,03ah	;a64a   GOSUB10670:
	defb 0d6h,028h,00fh,060h,02ch,011h,029h,0f2h,028h,00fh,097h,02ch,00fh,02fh,029h,02ch,013h,0d9h,028h,00fh,010h,02ch,00fh,088h	;a64f   COPY(96,0)-(151,47),2TO(16,136),0:
	defb 029h,02ch,011h,03ah	;a667
	defb 08dh,00eh,0b8h,029h,03ah	;a66b   GOSUB10680:
	defb 08eh	;a670   RETURN
	defb 000h
l10710_fin:

pelea_alza:
; Alza la espada, y el plano sube con ella
l10720:	defw l10720_fin,10720		;a672   10720
	defb 0bdh,0efh,028h,00fh,00ah,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;a676   COLOR=(10,0,0,0):
	defb 082h,049h,0efh,011h,0d9h,00fh,050h,03ah	;a683   FORI=0TO80:
	defb 0d6h,028h,011h,02ch,00fh,050h,0f2h,049h,029h,0f2h,028h,00fh,05fh,02ch,00fh,0bfh,0f2h,049h,029h,02ch,013h,0d9h,028h,00fh	;a68b   COPY(0,80-I)-(95,191-I),2TO(80,16),3:
	defb 050h,02ch,00fh,010h,029h,02ch,014h,03ah	;a6a3
	defb 083h,03ah	;a6ab   NEXT:
	defb 08eh	;a6ad   RETURN
	defb 000h
l10720_fin:


; ===== 7. LA ESPADA CLAVADA =====

clavada:
; La estocada
l11000:	defw l11000_fin,11000		;a6af   11000
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a6b3   SETPAGE,3:
	defb 09fh,03ah	;a6bb   CLS:
	defb 0cfh,022h,061h,034h,02dh,038h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;a6bd   BLOAD"a4-8.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;a6cb   _BIRON(3,0,2,0)
	defb 000h
l11000_fin:
; F(15) a cero
l11005:	defw l11005_fin,11005		;a6db   11005
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;a6df   F(15)=0:
	defb 03ah,08fh,0e6h,023h	;a6e7   '#
	defb 000h
l11005_fin:
; La musica de la pelea
l11008:	defw l11008_fin,11008		;a6ec   11008
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;a6f0   SETPAGE3,3:
	defb 09fh,03ah	;a6f9   CLS:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,004h,000h,029h	;a6fb   _SOUT(&H4)
	defb 000h
l11008_fin:
; Se lanza y se la clava
l11010:	defw l11010_fin,11010		;a706   11010
	defb 08dh,00eh,03eh,008h,03ah	;a70a   GOSUB2110:
	defb 09fh,03ah	;a70f   CLS:
	defb 0bdh,0efh,08ch,03ah	;a711   COLOR=RESTORE:
	defb 08dh,00eh,034h,008h,03ah	;a715   GOSUB2100:
	defb 08dh,00eh,0ech,02ch	;a71a   GOSUB11500
	defb 000h
l11010_fin:
; "Crees que me vas a tumbar con esto?"
l11020:	defw l11020_fin,11020		;a71f   11020
	defb 04dh,024h,0efh,022h,030h,083h,098h,08fh,0a4h,032h,09ah,0e9h,0f6h,093h,0e5h,04ch,0e3h,0deh,020h,0fch,0e0h,09ch,086h,0e0h	;a723   M$="0♦くっ、2このようなLて゛ わたしをたおせると おもったか♠○":
	defb 095h,09eh,0f9h,0e4h,020h,095h,0f3h,08fh,0e0h,096h,080h,084h,022h,03ah	;a73b
	defb 08dh,00eh,0c8h,000h,03ah	;a749   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a74e   W=200:
	defb 08dh,00eh,0f4h,001h	;a753   GOSUB500
	defb 000h
l11020_fin:
;     "Ja! Creias que me ibas a tumbar con una espada asi?"
; "No puedo sacarla!"
l11030:	defw l11030_fin,11030		;a758   11030
	defb 04dh,024h,0efh,022h,030h,0a2h,09fh,0a4h,032h,04ah,04bh,04ch,096h,0deh,020h,0e7h,099h,0e5h,092h,08fh,080h,0a3h,022h,03ah	;a75c   M$="0「そ、2JKLか゛ ぬけないっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a774   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a779   W=200:
	defb 08dh,00eh,0f4h,001h	;a77e   GOSUB500
	defb 000h
l11030_fin:
;     "N-no puedo sacar la Sohaken!"

clavada_menu:
; Dos ordenes
l11100:	defw l11100_fin,11100		;a783   11100
	defb 020h,08dh,00eh,002h,008h,03ah	;a787    GOSUB2050:
	defb 08ch,00eh,066h,02bh,03ah	;a78d   RESTORE11110:
	defb 043h,04dh,0efh,013h,03ah	;a792   CM=2:
	defb 08dh,00eh,0dch,005h,03ah	;a797   GOSUB1500:
	defb 089h,00eh,070h,02bh	;a79c   GOTO11120
	defb 000h
l11100_fin:
; Sobra: la linea de antes ya salta a la misma
l11105:	defw l11105_fin,11105		;a7a1   11105   (nadie salta aqui)
	defb 020h,089h,00eh,070h,02bh	;a7a5    GOTO11120
	defb 000h
l11105_fin:
; Sacarla o concentrarse
l11110:	defw l11110_fin,11110		;a7ab   11110
	defb 084h,020h,0e7h,098h,02ch,097h,086h,09ch,08dh,093h,0e1h,08dh,093h	;a7af   DATA ぬく,きをしゅうちゅう
	defb 000h
l11110_fin:
;     Concentrarse
; A donde llevan
l11120:	defw l11120_fin,11120		;a7bd   11120
	defb 095h,053h,043h,089h,00eh,07ah,02bh,02ch,00eh,098h,02bh	;a7c1   ONSCGOTO11130,11160
	defb 000h
l11120_fin:
; Sacarla: no sale
l11130:	defw l11130_fin,11130		;a7cd   11130
	defb 04dh,024h,0efh,022h,030h,0a2h,098h,09fh,080h,032h,04ah,04bh,04ch,096h,0deh,020h,0e7h,099h,0e5h,092h,08fh,080h,0a3h,022h	;a7d1   M$="0「くそ♠2JKLか゛ ぬけないっ♠」":
	defb 03ah	;a7e9
	defb 08dh,00eh,0c8h,000h,03ah	;a7ea   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a7ef   W=200:
	defb 08dh,00eh,0f4h,001h	;a7f4   GOSUB500
	defb 000h
l11130_fin:
;     "Mierda! No puedo sacar la Sohaken!"
; "Que tonto"
l11140:	defw l11140_fin,11140		;a7f9   11140
	defb 04dh,024h,0efh,022h,030h,083h,095h,0fbh,096h,0e5h,08fh,080h,084h,022h,03ah	;a7fd   M$="0♦おろかなっ♠○":
	defb 08dh,00eh,0c8h,000h,03ah	;a80c   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a811   W=200:
	defb 08dh,00eh,0f4h,001h	;a816   GOSUB500
	defb 000h
l11140_fin:
;     "Necio!"
; "Se la esta tragando!" Y vuelta al menu
l11150:	defw l11150_fin,11150		;a81b   11150
	defb 04dh,024h,0efh,022h,030h,0a2h,09ah,0a4h,032h,09ah,092h,0e2h,0a4h,032h,031h,04ah,04bh,04ch,086h,020h,0e9h,0f0h,09ah,0fdh	;a81f   M$="0「こ、2こいつ、21JKLを のみこんて゛いくっ♠」":
	defb 0e3h,0deh,092h,098h,08fh,080h,0a3h,022h,03ah	;a837
	defb 08dh,00eh,0c8h,000h,03ah	;a840   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a845   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a84a   GOSUB500:
	defb 089h,00eh,05ch,02bh	;a84f   GOTO11100
	defb 000h
l11150_fin:
;     "E-este / se esta tragando la Sohaken!"
; Concentrarse: usa la espada como cable, para meterle el rayo dentro
l11160:	defw l11160_fin,11160		;a854   11160
	defb 08dh,00eh,01eh,02dh,03ah	;a858   GOSUB11550:
	defb 04dh,024h,0efh,022h,030h,0a2h,04ah,04bh,04ch,086h,020h,05eh,05fh,060h,0e6h,09ch,0e3h,0a4h,095h,0efh,094h,0e9h,060h,061h	;a85d   M$="0「JKLを ^_`にして、おまえの`aに PQRをふ゛ちこんて゛やる♠」":
	defb 0e6h,020h,050h,051h,052h,086h,0ech,0deh,0e1h,09ah,0fdh,0e3h,0deh,0f4h,0f9h,080h,0a3h,022h,03ah	;a875
	defb 08dh,00eh,0c8h,000h,03ah	;a888   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a88d   W=200:
	defb 08dh,00eh,0f4h,001h	;a892   GOSUB500
	defb 000h
l11160_fin:
;     "La Sohaken hara de cable y te metere el Jiraiko en el cuerpo!"
; "Vuelve a la oscuridad!"
l11170:	defw l11170_fin,11170		;a897   11170
	defb 04dh,024h,0efh,022h,030h,0a2h,066h,0e6h,020h,0f3h,0e4h,0deh,0f8h,0f4h,096h,0deh,0fah,094h,08ah,080h,080h,0a3h,022h,03ah	;a89b   M$="0「fに もと゛りやか゛れえぇ♠♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a8b3   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a8b8   W=200:
	defb 08dh,00eh,0f4h,001h	;a8bd   GOSUB500
	defb 000h
l11170_fin:
;     "Vuelve a la oscuridad!!"
; Azul, y a negro
l11180:	defw l11180_fin,11180		;a8c2   11180
	defb 05fh,053h,04fh,055h,054h,028h,00ch,032h,000h,029h,03ah	;a8c6   _SOUT(&H32):
	defb 08dh,00eh,07ch,029h,03ah	;a8d1   GOSUB10620:
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,01eh,029h,03ah	;a8d6   _MGSND(4,&H80,30):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;a8e7   _FO(-1,10):
	defb 09fh,03ah	;a8f2   CLS:
	defb 08dh,00eh,03eh,008h,03ah	;a8f4   GOSUB2110:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;a8f9   _CLRSD:
	defb 089h,00eh,0e0h,02eh	;a900   GOTO12000
	defb 000h
l11180_fin:

clavada_corre:
; Avanza temblando: tres copias por paso, cada una un poco corrida
l11500:	defw l11500_fin,11500		;a905   11500
	defb 082h,049h,0efh,011h,0d9h,00fh,020h,03ah	;a909   FORI=0TO32:
	defb 0d6h,028h,049h,02ch,011h,029h,0f2h,028h,00fh,06fh,0f1h,049h,02ch,00fh,047h,029h,02ch,013h,0d9h,028h,00fh,050h,02ch,00fh	;a911   COPY(I,0)-(111+I,71),2TO(80,32),3:
	defb 020h,029h,02ch,014h,03ah	;a929
	defb 057h,0efh,00fh,01eh,03ah	;a92e   W=30:
	defb 08dh,00eh,012h,002h	;a933   GOSUB530
	defb 000h
l11500_fin:
; La segunda
l11510:	defw l11510_fin,11510		;a938   11510
	defb 0d6h,028h,015h,0f1h,049h,02ch,019h,029h,0f2h,028h,00fh,073h,0f1h,049h,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,050h	;a93c   COPY(4+I,8)-(115+I,79),2TO(80,32),3:
	defb 02ch,00fh,020h,029h,02ch,014h,03ah	;a954
	defb 057h,0efh,00fh,01eh,03ah	;a95b   W=30:
	defb 08dh,00eh,012h,002h	;a960   GOSUB530
	defb 000h
l11510_fin:
; La tercera
l11520:	defw l11520_fin,11520		;a965   11520
	defb 0d6h,028h,013h,0f1h,049h,02ch,015h,029h,0f2h,028h,00fh,071h,0f1h,049h,02ch,00fh,04bh,029h,02ch,013h,0d9h,028h,00fh,050h	;a969   COPY(2+I,4)-(113+I,75),2TO(80,32),3:
	defb 02ch,00fh,020h,029h,02ch,014h,03ah	;a981
	defb 057h,0efh,00fh,01eh,03ah	;a988   W=30:
	defb 08dh,00eh,012h,002h,03ah	;a98d   GOSUB530:
	defb 083h,03ah	;a992   NEXT:
	defb 08dh,00eh,03eh,008h	;a994   GOSUB2110
	defb 000h
l11520_fin:
; El destello
l11530:	defw l11530_fin,11530		;a999   11530
	defb 09fh,03ah	;a99d   CLS:
	defb 08dh,00eh,034h,008h,03ah	;a99f   GOSUB2100:
	defb 0d6h,028h,011h,02ch,00fh,0a8h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,048h,02ch,00fh,040h	;a9a4   COPY(0,168)-(127,191),2TO(72,64),3:
	defb 029h,02ch,014h,03ah	;a9bc
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h,03ah	;a9c0   _SOUT(&H2D):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,014h,029h,03ah	;a9cb   _FO(-1,3):
	defb 09fh,03ah	;a9d5   CLS:
	defb 0bdh,0efh,08ch	;a9d7   COLOR=RESTORE
	defb 000h
l11530_fin:
; El enemigo con la espada dentro entra por la izquierda
l11540:	defw l11540_fin,11540		;a9db   11540
	defb 082h,049h,0efh,011h,0d9h,00fh,067h,03ah	;a9df   FORI=0TO103:
	defb 0d6h,028h,00fh,0ffh,0f2h,049h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,048h,02ch	;a9e7   COPY(255-I,0)-(255,79),2TO(72,32),3:
	defb 00fh,020h,029h,02ch,014h,03ah	;a9ff
	defb 083h,03ah	;aa05   NEXT:
	defb 08eh	;aa07   RETURN
	defb 000h
l11540_fin:

clavada_manos:
; Las manos en la espada
l11550:	defw l11550_fin,11550		;aa09   11550
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,050h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,087h,029h,02ch,013h,0d9h,028h,00fh,080h,02ch,00fh	;aa0d   COPY(184,80)-(231,135),2TO(128,56),3:
	defb 038h,029h,02ch,014h,03ah	;aa25
	defb 057h,0efh,01ch,020h,003h,03ah	;aa2a   W=800:
	defb 08dh,00eh,012h,002h	;aa30   GOSUB530
	defb 000h
l11550_fin:
; Y apretando
l11560:	defw l11560_fin,11560		;aa35   11560
	defb 05fh,053h,04fh,055h,054h,028h,00ch,022h,000h,029h,03ah	;aa39   _SOUT(&H22):
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,088h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0a7h,029h,02ch,013h,0d9h,028h,00fh,080h,02ch,00fh	;aa44   COPY(184,136)-(231,167),2TO(128,56),3:
	defb 038h,029h,02ch,014h,03ah	;aa5c
	defb 08eh	;aa61   RETURN
	defb 000h
l11560_fin:


; ===== 8. LOS TRES PODERES =====

poderes:
; El enemigo
l12000:	defw l12000_fin,12000		;aa63   12000
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;aa67   SETPAGE,3:
	defb 09fh,03ah	;aa6f   CLS:
	defb 0cfh,022h,061h,034h,02dh,035h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;aa71   BLOAD"a4-5.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;aa7f   _BIRON(3,0,1,0)
	defb 000h
l12000_fin:
; Yoshimi
l12010:	defw l12010_fin,12010		;aa8f   12010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;aa93   SETPAGE,3:
	defb 09fh,03ah	;aa9b   CLS:
	defb 0cfh,022h,061h,034h,02dh,036h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;aa9d   BLOAD"a4-6.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;aaab   _BIRON(3,0,2,0)
	defb 000h
l12010_fin:
; F(15), F(16) y F(17): cuales se han usado
l12020:	defw l12020_fin,12020		;aabb   12020
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;aabf   F(15)=0:
	defb 03ah,08fh,0e6h,023h	;aac7   '#
	defb 000h
l12020_fin:
; La misma musica
l12030:	defw l12030_fin,12030		;aacc   12030
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;aad0   SETPAGE3,3:
	defb 09fh,03ah	;aad9   CLS:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,004h,000h,029h,03ah	;aadb   _SOUT(&H4):
	defb 08dh,00eh,034h,008h	;aae6   GOSUB2100
	defb 000h
l12030_fin:
; El enemigo, en pie
l12040:	defw l12040_fin,12040		;aaeb   12040
	defb 020h,0d6h,028h,00fh,060h,02ch,00fh,040h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,077h,029h,02ch,012h,0d9h,028h,00fh,050h,02ch	;aaef    COPY(96,64)-(191,119),1TO(80,32),3:
	defb 00fh,020h,029h,02ch,014h,03ah	;ab07
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,016h,029h	;ab0d   _FI(-1,5)
	defb 000h
l12040_fin:
; "Eres duro"
l12050:	defw l12050_fin,12050		;ab17   12050
	defb 020h,04dh,024h,0efh,022h,030h,083h,098h,089h,08fh,080h,032h,09ch,0ech,0deh,0e4h,092h,0d4h,0c2h,0f2h,080h,084h,022h,03ah	;ab1b    M$="0♦くぅっ♠2しふ゛といヤツめ♠○":
	defb 08dh,00eh,0c8h,000h,03ah	;ab33   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ab38   W=200:
	defb 08dh,00eh,0f4h,001h	;ab3d   GOSUB500
	defb 000h
l12050_fin:
;     "Ugh! Que pesado eres!"

poderes_menu:
; Cuando se han usado los tres, sigue la historia
l12100:	defw l12100_fin,12100		;ab42   12100
	defb 020h,08dh,00eh,002h,008h,03ah	;ab46    GOSUB2050:
	defb 08ch,00eh,04eh,02fh,03ah	;ab4c   RESTORE12110:
	defb 043h,04dh,0efh,014h,03ah	;ab51   CM=3:
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,012h,0f6h,046h,028h,00fh,010h,029h,0efh,012h,0f6h,046h,028h,00fh,011h,029h,0efh,012h	;ab56   IFF(15)=1ANDF(16)=1ANDF(17)=1THEN
	defb 0dah	;ab6e
	defb 00eh,0a8h,02fh	;ab6f   12200
	defb 000h
l12100_fin:
; Saca el menu
l12105:	defw l12105_fin,12105		;ab73   12105
	defb 020h,08dh,00eh,0dch,005h,03ah	;ab77    GOSUB1500:
	defb 089h,00eh,058h,02fh	;ab7d   GOTO12120
	defb 000h
l12105_fin:
; La onda, el rayo y la llama. La espada, no: la tiene clavada
l12110:	defw l12110_fin,12110		;ab82   12110
	defb 084h,020h,0cah,0c4h,0deh,0b3h,0cah,02ch,0bch,0deh,0d7h,0b2h,0bah,0b3h,02ch,0bch,0deh,0aeh,0b3h,0b6h,0b4h,0ddh	;ab86   DATA ハト゛ウハ,シ゛ライコウ,シ゛ョウカエン
	defb 000h
l12110_fin:
;     Hadoha
;     Jiraiko
;     Jokaen
; A donde llevan
l12120:	defw l12120_fin,12120		;ab9d   12120
	defb 095h,053h,043h,089h,00eh,062h,02fh,02ch,00eh,076h,02fh,02ch,00eh,06ch,02fh	;aba1   ONSCGOTO12130,12150,12140
	defb 000h
l12120_fin:
; La onda
l12130:	defw l12130_fin,12130		;abb1   12130
	defb 04dh,024h,0efh,022h,030h,0a2h,04bh,04eh,04fh,08fh,080h,0a3h,022h,03ah	;abb5   M$="0「KNOっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;abc3   GOSUB200:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h,03ah	;abc8   _SOUT(&H26):
	defb 08dh,00eh,068h,029h	;abd3   GOSUB10600
	defb 000h
l12130_fin:
;     "Hadoha, onda de choque!"
; "Que fuerza tan pobre." F(15) a 1
l12135:	defw l12135_fin,12135		;abd8   12135
	defb 04dh,024h,0efh,022h,030h,083h,095h,0e7h,09ch,0eah,020h,096h,0e5h,09ch,098h,0e5h,0f9h,0eeh,0e4h,0deh,020h,063h,064h,0e5h	;abdc   M$="0♦おぬしは かなしくなるほと゛ cdなWよのお♠○":
	defb 057h,0f6h,0e9h,095h,080h,084h,022h,03ah	;abf4
	defb 08dh,00eh,0c8h,000h,03ah	;abfc   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ac01   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ac06   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;ac0b   F(15)=1:
	defb 089h,00eh,044h,02fh	;ac13   GOTO12100
	defb 000h
l12135_fin:
;     "Tu fuerza es tan pobre que da lastima!"
; La llama
l12140:	defw l12140_fin,12140		;ac18   12140
	defb 04dh,024h,0efh,022h,030h,0a2h,053h,054h,055h,08fh,080h,0a3h,022h,03ah	;ac1c   M$="0「STUっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;ac2a   GOSUB200:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,031h,000h,029h,03ah	;ac2f   _SOUT(&H31):
	defb 08dh,00eh,072h,029h	;ac3a   GOSUB10610
	defb 000h
l12140_fin:
;     "Jokaen, llama purificadora!"
; "Fuerza tonta, fuerza tonta." F(16) a 1. A esta frase y a la 12155 les falta cerrar las comillas
l12145:	defw l12145_fin,12145		;ac3f   12145
	defb 04dh,024h,0efh,022h,030h,083h,099h,08fh,0a1h,056h,057h,080h,056h,057h,080h,032h,020h,09fh,0e9h,0f6h,093h,0e5h,020h,063h	;ac43   M$="0♦けっ。VW♠VW♠2 そのような cdなWて゛は わたしは eくも かゆくもないっ♠":
	defb 064h,0e5h,057h,0e3h,0deh,0eah,020h,0fch,0e0h,09ch,0eah,020h,065h,098h,0f3h,020h,096h,0f5h,098h,0f3h,0e5h,092h,08fh,080h	;ac5b
	defb 022h,03ah	;ac73
	defb 08dh,00eh,0c8h,000h,03ah	;ac75   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ac7a   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ac7f   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,012h,03ah	;ac84   F(16)=1:
	defb 089h,00eh,044h,02fh	;ac8c   GOTO12100
	defb 000h
l12145_fin:
;     "Bah. Fuerza tonta! Fuerza tonta! Con esa miseria ni me duele ni me pica!
; El rayo
l12150:	defw l12150_fin,12150		;ac91   12150
	defb 04dh,024h,0efh,022h,030h,0a2h,050h,051h,052h,08fh,080h,0a3h,022h,03ah	;ac95   M$="0「PQRっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;aca3   GOSUB200:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,027h,000h,029h,03ah	;aca8   _SOUT(&H27):
	defb 08dh,00eh,07ch,029h	;acb3   GOSUB10620
	defb 000h
l12150_fin:
;     "Jiraiko, rayo de tierra!"
; "Que fuerza tan tonta." F(17) a 1
l12155:	defw l12155_fin,12155		;acb8   12155
	defb 04dh,024h,0efh,022h,030h,083h,095h,0fbh,096h,0e5h,057h,0f6h,0a1h,022h,03ah	;acbc   M$="0♦おろかなWよ。":
	defb 08dh,00eh,0c8h,000h,03ah	;accb   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;acd0   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;acd5   GOSUB500:
	defb 046h,028h,00fh,011h,029h,0efh,012h,03ah	;acda   F(17)=1:
	defb 089h,00eh,044h,02fh	;ace2   GOTO12100
	defb 000h
l12155_fin:
;     "Que fuerza tan necia.
; "La fuerza se usa asi. Tierra de la gran destruccion!"
l12200:	defw l12200_fin,12200		;ace7   12200
	defb 04dh,024h,0efh,022h,030h,083h,0cch,0afh,0a4h,032h,057h,0e4h,0eah,020h,09ah,093h,06eh,093h,0f3h,0e9h,080h,032h,031h,05ch	;aceb   M$="0♦フッ、2Wとは こうnうもの♠21\]よ Zひ゛よ♠2 YZK[PN♠♠○":
	defb 05dh,0f6h,020h,05ah,0ebh,0deh,0f6h,080h,032h,020h,059h,05ah,04bh,05bh,050h,04eh,080h,080h,084h,022h,03ah	;ad03
	defb 08dh,00eh,0c8h,000h,03ah	;ad18   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ad1d   W=200:
	defb 08dh,00eh,0f4h,001h	;ad22   GOSUB500
	defb 000h
l12200_fin:
;     "Ja, la fuerza se usa asi! / Muere, debil! Temblor de rencor de la gran destruccion!!"
; Yoshimi se pone delante
l12210:	defw l12210_fin,12210		;ad27   12210
	defb 08dh,00eh,0ach,008h,03ah	;ad2b   GOSUB2220:
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,037h,02ch,00fh,037h,029h,02ch,013h,0d9h,028h,00fh,090h,02ch,00fh,040h,029h	;ad30   COPY(0,0)-(55,55),2TO(144,64),3:
	defb 02ch,014h,03ah	;ad48
	defb 04dh,024h,0efh,022h,030h,083h,095h,0e6h,092h,0e1h,08ch,087h,087h,087h,0fdh,080h,084h,022h,03ah	;ad4b   M$="0♦おにいちゃぁぁぁん♠○":
	defb 08dh,00eh,0c8h,000h,03ah	;ad5e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ad63   W=200:
	defb 08dh,00eh,0f4h,001h	;ad68   GOSUB500
	defb 000h
l12210_fin:
;     "Hermanoooo!"
; Y recibe el golpe
l12220:	defw l12220_fin,12220		;ad6d   12220
	defb 0d6h,028h,00fh,038h,02ch,011h,029h,0f2h,028h,00fh,06fh,02ch,00fh,037h,029h,02ch,013h,0d9h,028h,00fh,090h,02ch,00fh,040h	;ad71   COPY(56,0)-(111,55),2TO(144,64),3:
	defb 029h,02ch,014h,03ah	;ad89
	defb 05fh,053h,04fh,055h,054h,028h,00ch,032h,000h,029h,03ah	;ad8d   _SOUT(&H32):
	defb 082h,049h,0efh,011h,0d9h,018h,03ah	;ad98   FORI=0TO7:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;ad9f   COLOR=(1,I,I,I):
	defb 083h,03ah	;adab   NEXT:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,014h,029h,03ah	;adad   _FO(-1,20):
	defb 08dh,00eh,03eh,008h,03ah	;adb8   GOSUB2110:
	defb 0bdh,0efh,028h,012h,02ch,011h,02ch,011h,02ch,011h,029h	;adbd   COLOR=(1,0,0,0)
	defb 000h
l12220_fin:
; Guarda dos dibujos suyos en la pagina 0, para no perderlos al cargar
l12230:	defw l12230_fin,12230		;adc9   12230
	defb 0d6h,028h,00fh,070h,02ch,011h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,078h,029h	;adcd   COPY(112,0)-(183,63),2TO(0,120),0:
	defb 02ch,011h,03ah	;ade5
	defb 0d6h,028h,00fh,058h,02ch,00fh,078h,029h,0f2h,028h,00fh,077h,02ch,00fh,087h,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,0b8h	;ade8   COPY(88,120)-(119,135),2TO(0,184),0:
	defb 029h,02ch,011h,03ah	;ae00
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;ae04   _CLRSD:
	defb 089h,00eh,0c8h,032h	;ae0b   GOTO13000
	defb 000h
l12230_fin:


; ===== 9. LA FURIA =====

furia:
; El heroe
l13000:	defw l13000_fin,13000		;ae10   13000
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;ae14   SETPAGE,3:
	defb 09fh,03ah	;ae1c   CLS:
	defb 0cfh,022h,061h,034h,02dh,034h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;ae1e   BLOAD"a4-4.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;ae2c   _BIRON(3,0,1,0)
	defb 000h
l13000_fin:
; El enemigo, ardiendo
l13010:	defw l13010_fin,13010		;ae3c   13010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;ae40   SETPAGE,3:
	defb 09fh,03ah	;ae48   CLS:
	defb 0cfh,022h,061h,034h,02dh,038h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;ae4a   BLOAD"a4-8.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;ae58   _BIRON(3,0,2,0)
	defb 000h
l13010_fin:
; Recupera los dos dibujos guardados
l13020:	defw l13020_fin,13020		;ae68   13020
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,047h,02ch,00fh,0b7h,029h,02ch,011h,0d9h,028h,011h,02ch,011h,029h,02ch	;ae6c   COPY(0,120)-(71,183),0TO(0,0),2:
	defb 013h,03ah	;ae84
	defb 0d6h,028h,011h,02ch,00fh,0b8h,029h,0f2h,028h,00fh,01fh,02ch,00fh,0c7h,029h,02ch,011h,0d9h,028h,011h,02ch,00fh,040h,029h	;ae86   COPY(0,184)-(31,199),0TO(0,64),2
	defb 02ch,013h	;ae9e
	defb 000h
l13020_fin:
; Enciende
l13030:	defw l13030_fin,13030		;aea1   13030
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;aea5   SETPAGE3,3:
	defb 09fh,03ah	;aeae   CLS:
	defb 0bdh,0efh,08ch,03ah	;aeb0   COLOR=RESTORE:
	defb 08dh,00eh,034h,008h	;aeb4   GOSUB2100
	defb 000h
l13030_fin:
; "Yoshimi!"
l13040:	defw l13040_fin,13040		;aeb9   13040
	defb 04dh,024h,0efh,022h,030h,0a2h,076h,077h,0b0h,08fh,080h,080h,0a3h,022h,03ah	;aebd   M$="0「vwーっ♠♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;aecc   GOSUB200:
	defb 08dh,00eh,0d0h,034h,03ah	;aed1   GOSUB13520:
	defb 08dh,00eh,002h,008h,03ah	;aed6   GOSUB2050:
	defb 08dh,00eh,0d0h,007h	;aedb   GOSUB2000
	defb 000h
l13040_fin:
;     "Yoshimiii!!"
; "Desgraciado!"
l13050:	defw l13050_fin,13050		;aee0   13050
	defb 0d6h,028h,00fh,060h,02ch,00fh,078h,029h,0f2h,028h,00fh,09fh,02ch,00fh,097h,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh	;aee4   COPY(96,120)-(159,151),1TO(96,48),3:
	defb 030h,029h,02ch,014h,03ah	;aefc
	defb 05fh,053h,04fh,055h,054h,028h,00ch,005h,000h,029h,03ah	;af01   _SOUT(&H5):
	defb 04dh,024h,0efh,022h,030h,0a2h,0e3h,0f2h,094h,08ah,08ah,08ah,08ah,08ah,080h,0a3h,022h,03ah	;af0c   M$="0「てめえぇぇぇぇぇ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;af1e   GOSUB200:
	defb 08dh,00eh,00ch,035h	;af23   GOSUB13580
	defb 000h
l13050_fin:
;     "Desgraciadooooo!"
; La mascara
l13060:	defw l13060_fin,13060		;af28   13060
	defb 0d6h,028h,00fh,060h,02ch,00fh,078h,029h,0f2h,028h,00fh,09fh,02ch,00fh,097h,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh	;af2c   COPY(96,120)-(159,151),1TO(96,48),3:
	defb 030h,029h,02ch,014h,03ah	;af44
	defb 057h,0efh,00fh,064h,03ah	;af49   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;af4e   GOSUB500:
	defb 08dh,00eh,0d0h,007h	;af53   GOSUB2000
	defb 000h
l13060_fin:
; "No te lo perdono!" El fondo se vuelve rojo
l13070:	defw l13070_fin,13070		;af58   13070
	defb 0d6h,028h,00fh,080h,02ch,00fh,050h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,087h,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh	;af5c   COPY(128,80)-(183,135),2TO(32,32),3:
	defb 020h,029h,02ch,014h,03ah	;af74
	defb 04dh,024h,0efh,022h,030h,0a2h,0f5h,0f9h,09eh,0e8h,08ah,08ah,08ah,08ah,08ah,080h,080h,0a3h,022h,03ah	;af79   M$="0「ゆるせねぇぇぇぇぇ♠♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;af8d   GOSUB200:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,031h,000h,029h,03ah	;af92   _SOUT(&H31):
	defb 082h,049h,0efh,011h,0d9h,018h,03ah	;af9d   FORI=0TO7:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,011h,02ch,011h,029h,03ah	;afa4   COLOR=(1,I,0,0):
	defb 057h,0efh,00fh,032h,03ah	;afb0   W=50:
	defb 08dh,00eh,012h,002h,03ah	;afb5   GOSUB530:
	defb 083h	;afba   NEXT
	defb 000h
l13070_fin:
;     "No te lo perdonooooo!!"
; Y se apaga
l13080:	defw l13080_fin,13080		;afbc   13080
	defb 0d6h,028h,00fh,080h,02ch,00fh,088h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh	;afc0   COPY(128,136)-(183,191),2TO(32,32),3:
	defb 020h,029h,02ch,014h,03ah	;afd8
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;afdd   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,011h,02ch,011h,029h,03ah	;afe7   COLOR=(1,I,0,0):
	defb 057h,0efh,00fh,014h,03ah	;aff3   W=20:
	defb 08dh,00eh,012h,002h,03ah	;aff8   GOSUB530:
	defb 083h	;affd   NEXT
	defb 000h
l13080_fin:
; El enemigo arde
l13090:	defw l13090_fin,13090		;afff   13090
	defb 0d6h,028h,011h,02ch,00fh,050h,029h,0f2h,028h,00fh,03fh,02ch,00fh,0a7h,029h,02ch,013h,0d9h,028h,00fh,078h,02ch,00fh,020h	;b003   COPY(0,80)-(63,167),2TO(120,32),3:
	defb 029h,02ch,014h,03ah	;b01b
	defb 04dh,024h,0efh,022h,030h,083h,093h,096h,0deh,091h,091h,091h,091h,087h,087h,087h,087h,080h,080h,084h,022h,03ah	;b01f   M$="0♦うか゛ああああぁぁぁぁ♠♠○":
	defb 08dh,00eh,0c8h,000h	;b035   GOSUB200
	defb 000h
l13090_fin:
;     "Aaaaaaaagh!!"
; 51 vueltas de fuego
l13100:	defw l13100_fin,13100		;b03a   13100
	defb 05fh,053h,04fh,055h,054h,028h,00ch,031h,000h,029h,03ah	;b03e   _SOUT(&H31):
	defb 082h,049h,0efh,011h,0d9h,00fh,032h	;b049   FORI=0TO50
	defb 000h
l13100_fin:
; Tres trozos de llamas, cada uno con dos dibujos al azar
l13110:	defw l13110_fin,13110		;b051   13110
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,050h,000h,000h,0dah	;b055   IFRND(1)>.5THEN
	defb 0d6h,028h,00fh,0c8h,02ch,00fh,0a8h,029h,0f2h,028h,00fh,0d7h,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,088h,02ch,00fh	;b062   COPY(200,168)-(215,191),2TO(136,40),3
	defb 028h,029h,02ch,014h	;b07a
	defb 03ah,0a1h,0d6h,028h,00fh,010h,02ch,00fh,058h,029h,0f2h,028h,00fh,01fh,02ch,00fh,05fh,029h,02ch,013h,0d9h,028h,00fh,088h	;b07e   ELSECOPY(16,88)-(31,95),2TO(136,40),3
	defb 02ch,00fh,028h,029h,02ch,014h	;b096
	defb 000h
l13110_fin:
; El segundo
l13120:	defw l13120_fin,13120		;b09d   13120
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,050h,000h,000h,0dah	;b0a1   IFRND(1)>.5THEN
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,0a8h,029h,0f2h,028h,00fh,0c7h,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,088h,02ch,00fh	;b0ae   COPY(184,168)-(199,191),2TO(136,64),3
	defb 040h,029h,02ch,014h	;b0c6
	defb 03ah,0a1h,0d6h,028h,00fh,010h,02ch,00fh,070h,029h,0f2h,028h,00fh,01fh,02ch,00fh,087h,029h,02ch,013h,0d9h,028h,00fh,088h	;b0ca   ELSECOPY(16,112)-(31,135),2TO(136,64),3
	defb 02ch,00fh,040h,029h,02ch,014h	;b0e2
	defb 000h
l13120_fin:
; El tercero
l13130:	defw l13130_fin,13130		;b0e9   13130
	defb 08bh,0ffh,088h,028h,012h,029h,0eeh,01dh,040h,050h,000h,000h,0dah	;b0ed   IFRND(1)>.5THEN
	defb 0d6h,028h,00fh,0d8h,02ch,00fh,0a8h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,0a0h,02ch,00fh	;b0fa   COPY(216,168)-(231,191),2TO(160,80),3
	defb 050h,029h,02ch,014h	;b112
	defb 03ah,0a1h,0d6h,028h,00fh,028h,02ch,00fh,080h,029h,0f2h,028h,00fh,037h,02ch,00fh,097h,029h,02ch,013h,0d9h,028h,00fh,0a0h	;b116   ELSECOPY(40,128)-(55,151),2TO(160,80),3
	defb 02ch,00fh,050h,029h,02ch,014h	;b12e
	defb 000h
l13130_fin:
; La musica se va
l13140:	defw l13140_fin,13140		;b135   13140
	defb 083h,03ah	;b139   NEXT:
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,01eh,029h,03ah	;b13b   _MGSND(4,&H80,30):
	defb 057h,0efh,01ch,020h,003h,03ah	;b14c   W=800:
	defb 08dh,00eh,012h,002h,03ah	;b152   GOSUB530:
	defb 05fh,043h,04ch,052h,053h,044h	;b157   _CLRSD
	defb 000h
l13140_fin:
; Revienta
l13150:	defw l13150_fin,13150		;b15e   13150
	defb 05fh,053h,04fh,055h,054h,028h,00ch,032h,000h,029h,03ah	;b162   _SOUT(&H32):
	defb 0d6h,028h,00fh,040h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0a7h,029h,02ch,013h,0d9h,028h,00fh,078h,02ch,00fh	;b16d   COPY(64,80)-(127,167),2TO(120,32),3:
	defb 020h,029h,02ch,014h,03ah	;b185
	defb 0bdh,0efh,028h,012h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;b18a   COLOR=(1,7,7,7):
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;b196   FORI=7TO0STEP-1:
	defb 057h,0efh,00fh,03ch,03ah	;b1a0   W=60:
	defb 08dh,00eh,012h,002h,03ah	;b1a5   GOSUB530:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;b1aa   COLOR=(1,I,I,I):
	defb 083h,03ah	;b1b6   NEXT:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,014h,029h,03ah	;b1b8   _FO(-1,20):
	defb 08dh,00eh,03eh,008h,03ah	;b1c3   GOSUB2110:
	defb 0bdh,0efh,08ch,03ah	;b1c8   COLOR=RESTORE:
	defb 09fh,03ah	;b1cc   CLS:
	defb 089h,00eh,0b0h,036h	;b1ce   GOTO14000
	defb 000h
l13150_fin:

furia_hueco:
; Un hueco azul
l13500:	defw l13500_fin,13500		;b1d3   13500
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;b1d7   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0cfh,029h,02ch,013h,02ch,042h,046h,03ah	;b1df   LINE(0,120)-(159,207),2,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;b1f4   SETPAGE,3:
	defb 08eh	;b1fc   RETURN
	defb 000h
l13500_fin:

furia_copia:
; A la pantalla
l13510:	defw l13510_fin,13510		;b1fe   13510
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,030h,02ch,00fh,028h	;b202   COPY(0,120)-(159,191),0TO(48,40),3:
	defb 029h,02ch,014h,03ah	;b21a
	defb 08eh	;b21e   RETURN
	defb 000h
l13510_fin:

furia_corre:
; Monta a los dos en la pagina 2: el, con los brazos extendidos
l13520:	defw l13520_fin,13520		;b220   13520
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,047h,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,011h,029h,02ch	;b224   COPY(0,0)-(159,71),1TO(96,0),2:
	defb 013h,03ah	;b23c
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,080h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0b7h,029h,02ch,012h,0d9h,028h,00fh,070h,02ch,00fh	;b23e   COPY(208,128)-(255,183),1TO(112,16),2:
	defb 010h,029h,02ch,013h,03ah	;b256
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,068h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,07fh,029h,02ch,012h,0d9h,028h,00fh,0d8h,02ch,00fh	;b25b   COPY(184,104)-(207,127),1TO(216,48),2:
	defb 030h,029h,02ch,013h,03ah	;b273
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,080h,029h,0f2h,028h,00fh,0c8h,02ch,00fh,097h,029h,02ch,012h,0d9h,028h,00fh,0f0h,02ch,00fh	;b278   COPY(184,128)-(200,151),1TO(240,48),2
	defb 030h,029h,02ch,013h	;b290
	defb 000h
l13520_fin:
; Ella cae despacio, con la luz detras
l13530:	defw l13530_fin,13530		;b295   13530
	defb 082h,049h,0efh,011h,0d9h,00fh,010h,03ah	;b299   FORI=0TO16:
	defb 08dh,00eh,0bch,034h,03ah	;b2a1   GOSUB13500:
	defb 0d6h,028h,00fh,028h,02ch,011h,029h,0f2h,028h,00fh,047h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,028h,0f1h,049h,02ch	;b2a6   COPY(40,0)-(71,63),2TO(40+I,128),0,TPSET:
	defb 00fh,080h,029h,02ch,011h,02ch,054h,0c2h,03ah	;b2be
	defb 08dh,00eh,0c6h,034h	;b2c7   GOSUB13510
	defb 000h
l13530_fin:
; La luz se turna con ella
l13540:	defw l13540_fin,13540		;b2cc   13540
	defb 08dh,00eh,0bch,034h,03ah	;b2d0   GOSUB13500:
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,027h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,020h,0f1h,049h,02ch,00fh	;b2d5   COPY(0,0)-(39,63),2TO(32+I,128),0,TPSET:
	defb 080h,029h,02ch,011h,02ch,054h,0c2h,03ah	;b2ed
	defb 08dh,00eh,0c6h,034h,03ah	;b2f5   GOSUB13510:
	defb 083h	;b2fa   NEXT
	defb 000h
l13540_fin:
; Y el llega desde la derecha
l13550:	defw l13550_fin,13550		;b2fc   13550
	defb 082h,049h,0efh,011h,0d9h,00fh,028h,03ah	;b300   FORI=0TO40:
	defb 08dh,00eh,0bch,034h,03ah	;b308   GOSUB13500:
	defb 0d6h,028h,00fh,070h,02ch,011h,029h,0f2h,028h,00fh,070h,0f1h,015h,0f3h,049h,02ch,00fh,047h,029h,02ch,013h,0d9h,028h,00fh	;b30d   COPY(112,0)-(112+4*I,71),2TO(160-I*4,120),0,TPSET
	defb 0a0h,0f2h,049h,0f3h,015h,02ch,00fh,078h,029h,02ch,011h,02ch,054h,0c2h	;b325
	defb 000h
l13550_fin:
; Ella sigue cayendo
l13555:	defw l13555_fin,13555		;b334   13555
	defb 0d6h,028h,00fh,028h,02ch,011h,029h,0f2h,028h,00fh,047h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,038h,0f1h,049h,02ch	;b338   COPY(40,0)-(71,63),2TO(56+I,128),0,TPSET:
	defb 00fh,080h,029h,02ch,011h,02ch,054h,0c2h,03ah	;b350
	defb 08dh,00eh,0c6h,034h	;b359   GOSUB13510
	defb 000h
l13555_fin:
; El, otra vez
l13558:	defw l13558_fin,13558		;b35e   13558
	defb 08dh,00eh,0bch,034h,03ah	;b362   GOSUB13500:
	defb 0d6h,028h,00fh,070h,02ch,011h,029h,0f2h,028h,00fh,070h,0f1h,015h,0f3h,049h,02ch,00fh,047h,029h,02ch,013h,0d9h,028h,00fh	;b367   COPY(112,0)-(112+4*I,71),2TO(160-I*4,120),0,TPSET
	defb 0a0h,0f2h,049h,0f3h,015h,02ch,00fh,078h,029h,02ch,011h,02ch,054h,0c2h	;b37f
	defb 000h
l13558_fin:
; Y la luz
l13560:	defw l13560_fin,13560		;b38e   13560
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,027h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,030h,0f1h,049h,02ch,00fh	;b392   COPY(0,0)-(39,63),2TO(48+I,128),0,TPSET:
	defb 080h,029h,02ch,011h,02ch,054h,0c2h,03ah	;b3aa
	defb 08dh,00eh,0c6h,034h,03ah	;b3b2   GOSUB13510:
	defb 083h	;b3b7   NEXT
	defb 000h
l13560_fin:
; La cara
l13570:	defw l13570_fin,13570		;b3b9   13570
	defb 0d6h,028h,00fh,060h,02ch,00fh,048h,029h,0f2h,028h,00fh,09fh,02ch,00fh,077h,029h,02ch,012h,0d9h,028h,00fh,050h,02ch,00fh	;b3bd   COPY(96,72)-(159,119),1TO(80,40),3:
	defb 028h,029h,02ch,014h,03ah	;b3d5
	defb 057h,0efh,01ch,02ch,001h,03ah	;b3da   W=300:
	defb 08dh,00eh,012h,002h,03ah	;b3e0   GOSUB530:
	defb 08eh	;b3e5   RETURN
	defb 000h
l13570_fin:

furia_ojos:
; Le brillan los ojos: tres dibujos
l13580:	defw l13580_fin,13580		;b3e7   13580
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02bh,000h,029h,03ah	;b3eb   _SOUT(&H2B):
	defb 082h,049h,0efh,011h,0d9h,013h,03ah	;b3f6   FORI=0TO2:
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,068h,0f1h,049h,0f3h,00fh,010h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,077h,0f1h,049h,0f3h,00fh	;b3fd   COPY(160,104+I*16)-(183,119+I*16),1TO(120,56),3:
	defb 010h,029h,02ch,012h,0d9h,028h,00fh,078h,02ch,00fh,038h,029h,02ch,014h,03ah	;b415
	defb 057h,0efh,00fh,014h,03ah	;b424   W=20:
	defb 08dh,00eh,012h,002h,03ah	;b429   GOSUB530:
	defb 083h,03ah	;b42e   NEXT:
	defb 08eh	;b430   RETURN
	defb 000h
l13580_fin:


; ===== 10. EL FINAL DE LA PELEA =====

final:
; Los dos en el suelo
l14000:	defw l14000_fin,14000		;b432   14000
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;b436   SETPAGE,3:
	defb 09fh,03ah	;b43e   CLS:
	defb 0cfh,022h,061h,034h,02dh,036h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;b440   BLOAD"a4-6.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;b44e   _BIRON(3,0,1,0)
	defb 000h
l14000_fin:
; Las luces que se van
l14010:	defw l14010_fin,14010		;b45e   14010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;b462   SETPAGE,3:
	defb 09fh,03ah	;b46a   CLS:
	defb 0cfh,022h,061h,034h,02dh,037h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;b46c   BLOAD"a4-7.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;b47a   _BIRON(3,0,2,0)
	defb 000h
l14010_fin:
; Enciende
l14030:	defw l14030_fin,14030		;b48a   14030
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;b48e   SETPAGE3,3:
	defb 09fh,03ah	;b497   CLS:
	defb 08dh,00eh,0ach,008h,03ah	;b499   GOSUB2220:
	defb 08dh,00eh,034h,008h	;b49e   GOSUB2100
	defb 000h
l14030_fin:
; "He... ganado." El samurai se separa de el
l14040:	defw l14040_fin,14040		;b4a3   14040
	defb 04dh,024h,0efh,022h,030h,0a2h,096h,0a4h,032h,096h,08fh,0e0h,0a5h,0a5h,0a5h,0a3h,022h,03ah	;b4a7   M$="0「か、2かった・・・」":
	defb 08dh,00eh,0c8h,000h,03ah	;b4b9   GOSUB200:
	defb 08dh,00eh,0b8h,038h,03ah	;b4be   GOSUB14520:
	defb 08dh,00eh,002h,008h,03ah	;b4c3   GOSUB2050:
	defb 08dh,00eh,0d0h,007h,03ah	;b4c8   GOSUB2000:
	defb 0bdh,0efh,028h,013h,02ch,011h,02ch,011h,02ch,011h,029h	;b4cd   COLOR=(2,0,0,0)
	defb 000h
l14040_fin:
;     "He... he ganado..."
; Un hueco negro
l14045:	defw l14045_fin,14045		;b4d9   14045
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;b4dd   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,0cfh,029h,02ch,011h,02ch,042h,046h,03ah	;b4e5   LINE(0,120)-(191,207),0,BF:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h	;b4fa   SETPAGE3,3
	defb 000h
l14045_fin:
; Yoshitaka y Yoshimi, en el suelo
l14050:	defw l14050_fin,14050		;b503   14050
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h,03ah	;b507   _FO(-1,1):
	defb 0d6h,028h,00fh,050h,02ch,00fh,040h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,067h,029h,02ch,012h,0d9h,028h,00fh,028h,02ch,00fh	;b511   COPY(80,64)-(255,103),1TO(40,80),3:
	defb 050h,029h,02ch,014h,03ah	;b529
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;b52e   _FI(-1,10)
	defb 000h
l14050_fin:
; El levanta la cabeza
l14060:	defw l14060_fin,14060		;b539   14060
	defb 057h,0efh,00fh,064h,03ah	;b53d   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;b542   GOSUB500:
	defb 0d6h,028h,00fh,078h,02ch,00fh,068h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,08fh,029h,02ch,012h,0d9h,028h,00fh,030h,02ch,00fh	;b547   COPY(120,104)-(183,143),1TO(48,80),3:
	defb 050h,029h,02ch,014h,03ah	;b55f
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,040h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,067h,029h,02ch,012h,0d9h,028h,00fh,070h,02ch,00fh	;b564   COPY(160,64)-(167,103),1TO(112,80),3:
	defb 050h,029h,02ch,014h,03ah	;b57c
	defb 057h,0efh,00fh,064h,03ah	;b581   W=100:
	defb 08dh,00eh,0f4h,001h	;b586   GOSUB500
	defb 000h
l14060_fin:
; Abre los ojos
l14070:	defw l14070_fin,14070		;b58b   14070
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,068h,029h,0f2h,028h,00fh,0d7h,02ch,00fh,087h,029h,02ch,012h,0d9h,028h,00fh,048h,02ch,00fh	;b58f   COPY(184,104)-(215,135),1TO(72,80),3:
	defb 050h,029h,02ch,014h,03ah	;b5a7
	defb 057h,0efh,01ch,02ch,001h,03ah	;b5ac   W=300:
	defb 08dh,00eh,012h,002h	;b5b2   GOSUB530
	defb 000h
l14070_fin:
; La mira
l14080:	defw l14080_fin,14080		;b5b7   14080
	defb 0d6h,028h,00fh,0d8h,02ch,00fh,068h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,087h,029h,02ch,012h,0d9h,028h,00fh,048h,02ch,00fh	;b5bb   COPY(216,104)-(247,135),1TO(72,80),3:
	defb 050h,029h,02ch,014h,03ah	;b5d3
	defb 057h,0efh,01ch,0f4h,001h,03ah	;b5d8   W=500:
	defb 08dh,00eh,012h,002h,03ah	;b5de   GOSUB530:
	defb 08dh,00eh,0d0h,007h	;b5e3   GOSUB2000
	defb 000h
l14080_fin:
; La mano
l14090:	defw l14090_fin,14090		;b5e8   14090
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,088h,02ch,00fh	;b5ec   COPY(184,144)-(255,191),1TO(136,64),3:
	defb 040h,029h,02ch,014h,03ah	;b604
	defb 057h,0efh,00fh,064h,03ah	;b609   W=100:
	defb 08dh,00eh,0f4h,001h	;b60e   GOSUB500
	defb 000h
l14090_fin:
; "Yoshimi..."
l14100:	defw l14100_fin,14100		;b613   14100
	defb 0d6h,028h,00fh,0b8h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,02fh,029h,02ch,012h,0d9h,028h,00fh,030h,02ch,00fh,048h	;b617   COPY(184,0)-(255,47),1TO(48,72),3:
	defb 029h,02ch,014h,03ah	;b62f
	defb 04dh,024h,0efh,022h,030h,0a2h,076h,077h,0a5h,0a5h,0a5h,0a3h,022h,03ah	;b633   M$="0「vw・・・」":
	defb 08dh,00eh,0c8h,000h,03ah	;b641   GOSUB200:
	defb 057h,0efh,01ch,0f4h,001h,03ah	;b646   W=500:
	defb 08dh,00eh,012h,002h	;b64c   GOSUB530
	defb 000h
l14100_fin:
;     "Yoshimi..."
; Se arrastra hacia ella
l14110:	defw l14110_fin,14110		;b651   14110
	defb 0d6h,028h,00fh,050h,02ch,00fh,068h,029h,0f2h,028h,00fh,067h,02ch,00fh,077h,029h,02ch,012h,0d9h,028h,00fh,0a8h,02ch,00fh	;b655   COPY(80,104)-(103,119),1TO(168,88),3:
	defb 058h,029h,02ch,014h,03ah	;b66d
	defb 057h,0efh,01ch,020h,003h,03ah	;b672   W=800:
	defb 08dh,00eh,012h,002h,03ah	;b678   GOSUB530:
	defb 08dh,00eh,0d0h,007h	;b67d   GOSUB2000
	defb 000h
l14110_fin:
; Las dos manos se acercan en 29 pasos
l14130:	defw l14130_fin,14130		;b682   14130
	defb 082h,049h,0efh,011h,0d9h,00fh,01ch,03ah	;b686   FORI=0TO28:
	defb 0d6h,028h,00fh,0a0h,0f2h,049h,02ch,00fh,0a8h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,011h,02ch	;b68e   COPY(160-I,168)-(183,191),1TO(0,128),0
	defb 00fh,080h,029h,02ch,011h	;b6a6
	defb 000h
l14130_fin:
; Hasta que se tocan
l14140:	defw l14140_fin,14140		;b6ac   14140
	defb 0d6h,028h,00fh,08ch,02ch,00fh,090h,029h,0f2h,028h,00fh,097h,0f1h,049h,02ch,00fh,0a7h,029h,02ch,012h,0d9h,028h,00fh,048h	;b6b0   COPY(140,144)-(151+I,167),1TO(72-I,128),0:
	defb 0f2h,049h,02ch,00fh,080h,029h,02ch,011h,03ah	;b6c8
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,057h,02ch,00fh,09bh,029h,02ch,011h,0d9h,028h,00fh,050h,02ch,00fh,028h	;b6d1   COPY(0,120)-(87,155),0TO(80,40),3:
	defb 029h,02ch,014h,03ah	;b6e9
	defb 083h,03ah	;b6ed   NEXT:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,016h,029h,03ah	;b6ef   _FO(-1,5):
	defb 0d6h,028h,00fh,058h,02ch,00fh,090h,029h,0f2h,028h,00fh,087h,02ch,00fh,0a7h,029h,02ch,012h,0d9h,028h,00fh,062h,02ch,00fh	;b6f9   COPY(88,144)-(135,167),1TO(98,48),3:
	defb 030h,029h,02ch,014h,03ah	;b711
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,014h,029h	;b716   _FI(-1,20)
	defb 000h
l14140_fin:
; "Hermano..." Y al epilogo
l14150:	defw l14150_fin,14150		;b721   14150
	defb 04dh,024h,0efh,022h,030h,083h,095h,0e6h,092h,0e1h,08ch,0fdh,0a5h,0a5h,0a5h,0a3h,022h,03ah	;b725   M$="0♦おにいちゃん・・・」":
	defb 08dh,00eh,0c8h,000h,03ah	;b737   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b73c   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b741   GOSUB500:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;b746   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;b751   GOSUB2110:
	defb 09fh,03ah	;b756   CLS:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;b758   _CLRSD:
	defb 08ah,022h,073h,074h,075h,070h,035h,02eh,062h,061h,073h,022h	;b75f   RUN"stup5.bas"
	defb 000h
l14150_fin:
;     "Hermano..."

final_fondo:
; Limpia el hueco
l14500:	defw l14500_fin,14500		;b76c   14500
	defb 020h,0d2h,050h,041h,047h,045h,02ch,013h,03ah	;b770    SETPAGE,2:
	defb 0afh,028h,00fh,0b0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,013h,02ch,042h,046h,03ah	;b779   LINE(176,0)-(255,191),2,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;b78e   SETPAGE,3
	defb 000h
l14500_fin:
; El, caido
l14510:	defw l14510_fin,14510		;b796   14510
	defb 0d6h,028h,011h,02ch,00fh,038h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0a7h,029h,02ch,012h,0d9h,028h,00fh,0b0h,02ch,00fh,028h	;b79a   COPY(0,56)-(79,167),1TO(176,40),2,TPSET:
	defb 029h,02ch,013h,02ch,054h,0c2h,03ah	;b7b2
	defb 08eh	;b7b9   RETURN
	defb 000h
l14510_fin:

final_luz:
; La luz del samurai sube y sale de el: 89 pasos
l14520:	defw l14520_fin,14520		;b7bb   14520
	defb 058h,0efh,011h,03ah	;b7bf   X=0:
	defb 082h,049h,0efh,011h,0d9h,00fh,058h,03ah	;b7c3   FORI=0TO88:
	defb 08dh,00eh,0a4h,038h,03ah	;b7cb   GOSUB14500:
	defb 0d6h,028h,058h,0f3h,00fh,020h,02ch,011h,029h,0f2h,028h,00fh,01fh,0f1h,058h,0f3h,00fh,020h,02ch,00fh,05fh,029h,02ch,013h	;b7d0   COPY(X*32,0)-(31+X*32,95),2TO(208,32),2,TPSET
	defb 0d9h,028h,00fh,0d0h,02ch,00fh,020h,029h,02ch,013h,02ch,054h,0c2h	;b7e8
	defb 000h
l14520_fin:
; La vista la sigue
l14530:	defw l14530_fin,14530		;b7f6   14530
	defb 0d6h,028h,00fh,0b0h,02ch,00fh,058h,0f2h,049h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,097h,0f2h,049h,029h,02ch,013h,0d9h,028h	;b7fa   COPY(176,88-I)-(255,151-I),2TO(88,32),3
	defb 00fh,058h,02ch,00fh,020h,029h,02ch,014h	;b812
	defb 000h
l14530_fin:
; Tres dibujos que se turnan
l14540:	defw l14540_fin,14540		;b81b   14540
	defb 058h,0efh,058h,0f1h,012h,03ah	;b81f   X=X+1:
	defb 08bh,058h,0eeh,013h,0dah	;b825   IFX>2THEN
	defb 058h,0efh,011h	;b82a   X=0
	defb 000h
l14540_fin:
; Otro paso
l14550:	defw l14550_fin,14550		;b82e   14550
	defb 083h,03ah	;b832   NEXT:
	defb 08eh	;b834   RETURN
	defb 000h
l14550_fin:

; No hay mas lineas
	defw 00000h		;b836
