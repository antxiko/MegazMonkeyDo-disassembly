; MEGAZ MONKEY DO - MSX2 (MONKEYDO, COMPILE, 1989) - ACT5.BAS: el epilogo y los creditos, 240 lineas
; El mismo programa, solo en texto: src/act5.bas. Generado por tools/programa.py con las notas de src/act5.notes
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
;   M$    el mensaje que se va a escribir
;   M1$   la letra que toca
;   MC    su numero en el juego de letras
;   MM    cuantas letras faltan
;   MX    columna en la que se escribe, de 1 a 23
;   MY    renglon, de 1 a 3
;   N     el nombre o el oficio que toca, por su numero en los dibujos
;   S0    hacia donde apunta la palanca o los cursores
;   SC    la opcion elegida
;   SI    la entrada gradual de la musica; siempre 0
;   SN    la musica que se pide; 0, silencio
;   W     cuanto se espera; en la ventana, hacia donde va en vertical
;   W1    cuenta de la espera; en la ventana, hacia donde va en horizontal
;   X2    el punto de la pantalla donde cae la letra
;   Y2    su fila, en puntos

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; ===== PREPARAR LA PANTALLA =====
; SCREEN 5 con la pagina 3 a la vista; 300 bytes para cadenas y la memoria de arriba reservada para los colores
l10:	defw l10_fin,10		;8001   10
	defb 0c5h,016h,02ch,02ch,011h,03ah	;8005   SCREEN5,,0:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;800b   SETPAGE3,3:
	defb 09fh,03ah	;8014   CLS:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;8016   COLOR15,1,1:
	defb 092h,01ch,02ch,001h,02ch,00ch,0ffh,0d3h	;801e   CLEAR300,&HD3FF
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
l900:	defw l900_fin,900		;85f4   900   (nadie salta aqui)
	defb 03ah,08fh,0e6h,057h,049h,04eh,044h,04fh,057h	;85f8   'WINDOW
	defb 000h
l900_fin:
; La pinta entera en su sitio
l910:	defw l910_fin,910		;8602   910   (nadie salta aqui)
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,05fh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h,028h	;8606   COPY(0,112)-(95,CM*8+127),0TO(CX*8,CY*8),3,TPSET
	defb 043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,02ch,054h,0c2h	;861e
	defb 000h
l910_fin:
; Teclado y mando
l920:	defw l920_fin,920		;862e   920   (nadie salta aqui)
	defb 057h,0efh,011h,03ah	;8632   W=0:
	defb 057h,031h,0efh,011h,03ah	;8636   W1=0:
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;863b   FORI=0TO1:
	defb 053h,030h,0efh,0ffh,0a2h,028h,049h,029h	;8642   S0=STICK(I)
	defb 000h
l920_fin:
; Al quitar las mayusculas, vuelve al menu
l925:	defw l925_fin,925		;864b   925   (nadie salta aqui)
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,011h,0dah	;864f   IFPEEK(&HFCAB)=0THEN
	defb 00eh,018h,006h	;865a   1560
	defb 000h
l925_fin:
; Arriba, tambien en diagonal
l930:	defw l930_fin,930		;865e   930   (nadie salta aqui)
	defb 08bh,053h,030h,0efh,012h,0f7h,053h,030h,0efh,013h,0f7h,053h,030h,0efh,019h,0dah	;8662   IFS0=1ORS0=2ORS0=8THEN
	defb 057h,0efh,0f2h,012h	;8672   W=-1
	defb 000h
l930_fin:
; A la derecha
l940:	defw l940_fin,940		;8677   940   (nadie salta aqui)
	defb 08bh,053h,030h,0efh,013h,0f7h,053h,030h,0efh,014h,0f7h,053h,030h,0efh,015h,0dah	;867b   IFS0=2ORS0=3ORS0=4THEN
	defb 057h,031h,0efh,012h	;868b   W1=1
	defb 000h
l940_fin:
; Abajo
l950:	defw l950_fin,950		;8690   950   (nadie salta aqui)
	defb 08bh,053h,030h,0efh,015h,0f7h,053h,030h,0efh,016h,0f7h,053h,030h,0efh,017h,0dah	;8694   IFS0=4ORS0=5ORS0=6THEN
	defb 057h,0efh,012h	;86a4   W=1
	defb 000h
l950_fin:
; A la izquierda
l960:	defw l960_fin,960		;86a8   960   (nadie salta aqui)
	defb 08bh,053h,030h,0efh,017h,0f7h,053h,030h,0efh,018h,0f7h,053h,030h,0efh,019h,0dah	;86ac   IFS0=6ORS0=7ORS0=8THEN
	defb 057h,031h,0efh,0f2h,012h	;86bc   W1=-1
	defb 000h
l960_fin:
; El otro
l963:	defw l963_fin,963		;86c2   963   (nadie salta aqui)
	defb 083h	;86c6   NEXT
	defb 000h
l963_fin:
; Nadie la mueve
l965:	defw l965_fin,965		;86c8   965   (nadie salta aqui)
	defb 08bh,057h,0efh,011h,0f6h,057h,031h,0efh,011h,0dah	;86cc   IFW=0ANDW1=0THEN
	defb 00eh,08eh,003h	;86d6   910
	defb 000h
l965_fin:
; Devuelve el trozo de dibujo que tapaba, guardado en la pagina 0
l970:	defw l970_fin,970		;86da   970   (nadie salta aqui)
	defb 0d6h,028h,00fh,060h,02ch,00fh,070h,029h,0f2h,028h,00fh,0bfh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h	;86de   COPY(96,112)-(191,CM*8+127),0TO(CX*8,CY*8),3
	defb 028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h	;86f6
	defb 000h
l970_fin:
; El sitio nuevo
l975:	defw l975_fin,975		;8704   975   (nadie salta aqui)
	defb 043h,059h,0efh,043h,059h,0f1h,057h,03ah	;8708   CY=CY+W:
	defb 043h,058h,0efh,043h,058h,0f1h,057h,031h	;8710   CX=CX+W1
	defb 000h
l975_fin:
; Sin salirse por la izquierda
l980:	defw l980_fin,980		;8719   980   (nadie salta aqui)
	defb 08bh,043h,058h,0f0h,011h,0dah	;871d   IFCX<0THEN
	defb 043h,058h,0efh,011h	;8723   CX=0
	defb 000h
l980_fin:
; Ni por la derecha: la ventana mide 12 casillas de las 32
l982:	defw l982_fin,982		;8728   982   (nadie salta aqui)
	defb 08bh,043h,058h,0eeh,00fh,014h,0dah	;872c   IFCX>20THEN
	defb 043h,058h,0efh,00fh,014h	;8733   CX=20
	defb 000h
l982_fin:
; Ni por abajo
l984:	defw l984_fin,984		;8739   984   (nadie salta aqui)
	defb 08bh,043h,059h,0eeh,00fh,00eh,0dah	;873d   IFCY>14THEN
	defb 043h,059h,0efh,00fh,00eh	;8744   CY=14
	defb 000h
l984_fin:
; Ni por arriba
l986:	defw l986_fin,986		;874a   986   (nadie salta aqui)
	defb 08bh,043h,059h,0f0h,011h,0dah	;874e   IFCY<0THEN
	defb 043h,059h,0efh,011h	;8754   CY=0
	defb 000h
l986_fin:
; Guarda el dibujo que va a tapar ahora
l988:	defw l988_fin,988		;8759   988   (nadie salta aqui)
	defb 0d6h,028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h,019h,0f1h,00fh,05fh,02ch,043h,059h	;875d   COPY(CX*8,CY*8)-(CX*8+95,CY*8+CM*8+15),3TO(96,112),0
	defb 0f3h,019h,0f1h,043h,04dh,0f3h,019h,0f1h,00fh,00fh,029h,02ch,014h,0d9h,028h,00fh,060h,02ch,00fh,070h,029h,02ch,011h	;8775
	defb 000h
l988_fin:
; Y mientras sigan puestas, a mirar otra vez
l990:	defw l990_fin,990		;878d   990   (nadie salta aqui)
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
; Los 16 juegos de colores de A1.PL; pone el tercero
l1052:	defw l1052_fin,1052		;8825   1052
	defb 020h,0cfh,022h,041h,031h,02eh,050h,04ch,022h,03ah	;8829    BLOAD"A1.PL":
	defb 08dh,00eh,0b6h,008h	;8833   GOSUB2230
	defb 000h
l1052_fin:
; Unos kanji que no llegan a usarse: la 4020 pone otros encima
l1054:	defw l1054_fin,1054		;8838   1054
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;883c   SETPAGE,3:
	defb 0cfh,022h,067h,074h,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;8844   BLOAD"gt-f.dat",S:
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
l1500:	defw l1500_fin,1500		;8932   1500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,020h,043h,04fh,04dh,020h,0c3h,0b2h,0b7h,0deh	;8936   ' COM テイキ゛
	defb 000h
l1500_fin:
;     Definir las ordenes
; Lee los nombres
l1510:	defw l1510_fin,1510		;8943   1510   (nadie salta aqui)
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;8947   FORI=1TOCM:
	defb 087h,049h,024h,03ah	;894f   READI$:
	defb 043h,04dh,024h,028h,049h,029h,0efh,049h,024h,03ah	;8953   CM$(I)=I$:
	defb 083h	;895d   NEXT
	defb 000h
l1510_fin:
; Se monta en la pagina 0, que no se ve; marcada, la primera
l1520:	defw l1520_fin,1520		;895f   1520   (nadie salta aqui)
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;8963   SETPAGE,0:
	defb 043h,031h,0efh,012h,03ah	;896b   C1=1:
	defb 043h,030h,0efh,012h	;8970   C0=1
	defb 000h
l1520_fin:
; Un renglon vacio de ventana por cada orden
l1530:	defw l1530_fin,1530		;8975   1530   (nadie salta aqui)
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;8979   FORI=1TOCM:
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,0d9h,028h,011h,02ch,049h,0f3h,019h	;8981   COPY(0,96)-(95,103),0TO(0,I*8+112),0:
	defb 0f1h,00fh,070h,029h,02ch,011h,03ah	;8999
	defb 083h	;89a0   NEXT
	defb 000h
l1530_fin:
; Y el borde de abajo
l1535:	defw l1535_fin,1535		;89a2   1535   (nadie salta aqui)
	defb 0d6h,028h,011h,02ch,00fh,068h,029h,0f2h,028h,00fh,05fh,02ch,00fh,06fh,029h,02ch,011h,0d9h,028h,011h,02ch,043h,04dh,0f3h	;89a6   COPY(0,104)-(95,111),0TO(0,CM*8+120),0
	defb 019h,0f1h,00fh,078h,029h,02ch,011h	;89be
	defb 000h
l1535_fin:
; Los nombres, con las letras del propio ordenador
l1540:	defw l1540_fin,1540		;89c6   1540   (nadie salta aqui)
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;89ca   FORI=1TOCM:
	defb 0c2h,028h,019h,02ch,049h,0f3h,019h,0f1h,00fh,070h,029h,03ah	;89d2   PSET(8,I*8+112):
	defb 091h,023h,012h,02ch,043h,04dh,024h,028h,049h,029h,03ah	;89de   PRINT#1,CM$(I):
	defb 083h,03ah	;89e9   NEXT:
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;89eb   SETPAGE,3
	defb 000h
l1540_fin:
; Guarda lo que la ventana va a tapar
l1550:	defw l1550_fin,1550		;89f3   1550   (nadie salta aqui)
	defb 0d6h,028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h,019h,0f1h,00fh,05fh,02ch,043h,059h	;89f7   COPY(CX*8,CY*8)-(CX*8+95,CY*8+CM*8+15),3TO(96,112),0
	defb 0f3h,019h,0f1h,043h,04dh,0f3h,019h,0f1h,00fh,00fh,029h,02ch,014h,0d9h,028h,00fh,060h,02ch,00fh,070h,029h,02ch,011h	;8a0f
	defb 000h
l1550_fin:
; Y la pone encima
l1560:	defw l1560_fin,1560		;8a27   1560   (nadie salta aqui)
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,05fh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h,028h	;8a2b   COPY(0,112)-(95,CM*8+127),0TO(CX*8,CY*8),3,TPSET
	defb 043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,02ch,054h,0c2h	;8a43
	defb 000h
l1560_fin:
; Marca la orden cambiando sus colores con XOR
l1570:	defw l1570_fin,1570		;8a53   1570   (nadie salta aqui)
	defb 0afh,028h,043h,058h,0f3h,019h,0f1h,019h,02ch,043h,059h,0f3h,019h,0f1h,043h,031h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h	;8a57   LINE(CX*8+8,CY*8+C1*8)-(CX*8+87,CY*8+C1*8+7),5,BF,XOR
	defb 019h,0f1h,00fh,057h,02ch,043h,059h,0f3h,019h,0f1h,043h,031h,0f3h,019h,0f1h,018h,029h,02ch,016h,02ch,042h,046h,02ch,0f8h	;8a6f
	defb 000h
l1570_fin:
; Con las mayusculas puestas, a mover la ventana
l1575:	defw l1575_fin,1575		;8a88   1575   (nadie salta aqui)
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,012h,0dah	;8a8c   IFPEEK(&HFCAB)=1THEN
	defb 00eh,084h,003h	;8a97   900
	defb 000h
l1575_fin:
; Primero el teclado
l1580:	defw l1580_fin,1580		;8a9b   1580   (nadie salta aqui)
	defb 043h,030h,0efh,043h,031h,03ah	;8a9f   C0=C1:
	defb 049h,0efh,011h	;8aa5   I=0
	defb 000h
l1580_fin:
; Cursores o palanca
l1582:	defw l1582_fin,1582		;8aa9   1582   (nadie salta aqui)
	defb 053h,030h,0efh,0ffh,0a2h,028h,049h,029h	;8aad   S0=STICK(I)
	defb 000h
l1582_fin:
; Las mayusculas, otra vez
l1585:	defw l1585_fin,1585		;8ab6   1585   (nadie salta aqui)
	defb 08bh,020h,0ffh,097h,028h,00ch,0abh,0fch,029h,0f0h,0eeh,011h,0dah	;8aba   IF PEEK(&HFCAB)<>0THEN
	defb 00eh,084h,003h	;8ac7   900
	defb 000h
l1585_fin:
; Arriba
l1590:	defw l1590_fin,1590		;8acb   1590   (nadie salta aqui)
	defb 08bh,053h,030h,0efh,012h,0dah	;8acf   IFS0=1THEN
	defb 043h,031h,0efh,043h,031h,0f2h,012h,03ah	;8ad5   C1=C1-1:
	defb 089h,00eh,05eh,006h	;8add   GOTO1630
	defb 000h
l1590_fin:
; Abajo
l1600:	defw l1600_fin,1600		;8ae2   1600   (nadie salta aqui)
	defb 08bh,053h,030h,0efh,016h,0dah	;8ae6   IFS0=5THEN
	defb 043h,031h,0efh,043h,031h,0f1h,012h,03ah	;8aec   C1=C1+1:
	defb 089h,00eh,05eh,006h	;8af4   GOTO1630
	defb 000h
l1600_fin:
; La barra o el boton eligen
l1610:	defw l1610_fin,1610		;8af9   1610   (nadie salta aqui)
	defb 08bh,0ffh,0a3h,028h,049h,029h,0dah	;8afd   IFSTRIG(I)THEN
	defb 053h,043h,0efh,043h,031h,03ah	;8b04   SC=C1:
	defb 089h,00eh,086h,006h	;8b0a   GOTO1670
	defb 000h
l1610_fin:
; Y luego el mando
l1615:	defw l1615_fin,1615		;8b0f   1615   (nadie salta aqui)
	defb 049h,0efh,049h,0f1h,012h,03ah	;8b13   I=I+1:
	defb 08bh,049h,0eeh,012h,0dah	;8b19   IFI>1THEN
	defb 00eh,02ch,006h	;8b1e   1580
	defb 000h
l1615_fin:
; Sigue mirando
l1620:	defw l1620_fin,1620		;8b22   1620   (nadie salta aqui)
	defb 089h,00eh,02eh,006h	;8b26   GOTO1582
	defb 000h
l1620_fin:
; De la primera hacia arriba se pasa a la ultima
l1630:	defw l1630_fin,1630		;8b2b   1630   (nadie salta aqui)
	defb 08bh,043h,031h,0f0h,012h,0dah	;8b2f   IFC1<1THEN
	defb 043h,031h,0efh,043h,04dh	;8b35   C1=CM
	defb 000h
l1630_fin:
; Y al reves
l1640:	defw l1640_fin,1640		;8b3b   1640   (nadie salta aqui)
	defb 08bh,043h,031h,0eeh,043h,04dh,0dah	;8b3f   IFC1>CMTHEN
	defb 043h,031h,0efh,012h	;8b46   C1=1
	defb 000h
l1640_fin:
; Desmarca la de antes: el mismo XOR la deja como estaba
l1650:	defw l1650_fin,1650		;8b4b   1650   (nadie salta aqui)
	defb 0afh,028h,043h,058h,0f3h,019h,0f1h,019h,02ch,043h,059h,0f3h,019h,0f1h,043h,030h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h	;8b4f   LINE(CX*8+8,CY*8+C0*8)-(CX*8+87,CY*8+C0*8+7),5,BF,XOR
	defb 019h,0f1h,00fh,057h,02ch,043h,059h,0f3h,019h,0f1h,043h,030h,0f3h,019h,0f1h,018h,029h,02ch,016h,02ch,042h,046h,02ch,0f8h	;8b67
	defb 000h
l1650_fin:
; Y marca la nueva
l1660:	defw l1660_fin,1660		;8b80   1660   (nadie salta aqui)
	defb 089h,00eh,022h,006h	;8b84   GOTO1570
	defb 000h
l1660_fin:
; Elegida: devuelve el dibujo de debajo
l1670:	defw l1670_fin,1670		;8b89   1670   (nadie salta aqui)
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
l2040:	defw l2040_fin,2040		;8bfa   2040   (nadie salta aqui)
	defb 0afh,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,00fh,07fh,029h,02ch,011h,02ch,042h,046h,03ah	;8bfe   LINE(16,16)-(239,127),0,BF:
	defb 08eh	;8c14   RETURN
	defb 000h
l2040_fin:

borra_texto:
; Limpia los tres renglones
l2050:	defw l2050_fin,2050		;8c16   2050   (nadie salta aqui)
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
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,000h,0d4h,0f1h,049h,029h,03ah	;8c7c   VPOKE&H7680+I,PEEK(&HD400+I):
	defb 083h,03ah	;8c8d   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8c8f   COLOR=RESTORE:
	defb 08eh	;8c93   RETURN
	defb 000h
l2210_fin:

colores_2:
; El segundo: casi toda la aventura
l2220:	defw l2220_fin,2220		;8c95   2220   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8c99   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,020h,0d4h,0f1h,049h,029h,03ah	;8ca1   VPOKE&H7680+I,PEEK(&HD420+I):
	defb 083h,03ah	;8cb2   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8cb4   COLOR=RESTORE:
	defb 08eh	;8cb8   RETURN
	defb 000h
l2220_fin:

colores_3:
; El tercero
l2230:	defw l2230_fin,2230		;8cba   2230
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8cbe   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,040h,0d4h,0f1h,049h,029h,03ah	;8cc6   VPOKE&H7680+I,PEEK(&HD440+I):
	defb 083h,03ah	;8cd7   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8cd9   COLOR=RESTORE:
	defb 08eh	;8cdd   RETURN
	defb 000h
l2230_fin:

colores_4:
; El cuarto
l2240:	defw l2240_fin,2240		;8cdf   2240   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8ce3   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,060h,0d4h,0f1h,049h,029h,03ah	;8ceb   VPOKE&H7680+I,PEEK(&HD460+I):
	defb 083h,03ah	;8cfc   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8cfe   COLOR=RESTORE:
	defb 08eh	;8d02   RETURN
	defb 000h
l2240_fin:

colores_5:
; El quinto
l2250:	defw l2250_fin,2250		;8d04   2250   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d08   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,080h,0d4h,0f1h,049h,029h,03ah	;8d10   VPOKE&H7680+I,PEEK(&HD480+I):
	defb 083h,03ah	;8d21   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d23   COLOR=RESTORE:
	defb 08eh	;8d27   RETURN
	defb 000h
l2250_fin:

colores_6:
; El sexto
l2260:	defw l2260_fin,2260		;8d29   2260   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d2d   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0a0h,0d4h,0f1h,049h,029h,03ah	;8d35   VPOKE&H7680+I,PEEK(&HD4A0+I):
	defb 083h,03ah	;8d46   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d48   COLOR=RESTORE:
	defb 08eh	;8d4c   RETURN
	defb 000h
l2260_fin:

colores_7:
; El septimo
l2270:	defw l2270_fin,2270		;8d4e   2270   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d52   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0c0h,0d4h,0f1h,049h,029h,03ah	;8d5a   VPOKE&H7680+I,PEEK(&HD4C0+I):
	defb 083h,03ah	;8d6b   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d6d   COLOR=RESTORE:
	defb 08eh	;8d71   RETURN
	defb 000h
l2270_fin:

colores_8:
; El octavo
l2280:	defw l2280_fin,2280		;8d73   2280   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d77   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0e0h,0d4h,0f1h,049h,029h,03ah	;8d7f   VPOKE&H7680+I,PEEK(&HD4E0+I):
	defb 083h,03ah	;8d90   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d92   COLOR=RESTORE:
	defb 08eh	;8d96   RETURN
	defb 000h
l2280_fin:

colores_9:
; El noveno, el de los rotulos
l2290:	defw l2290_fin,2290		;8d98   2290
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d9c   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,000h,0d5h,0f1h,049h,029h,03ah	;8da4   VPOKE&H7680+I,PEEK(&HD500+I):
	defb 083h,03ah	;8db5   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8db7   COLOR=RESTORE:
	defb 08eh	;8dbb   RETURN
	defb 000h
l2290_fin:


; ===== EL EPILOGO =====
; El jardin del hospital
l4000:	defw l4000_fin,4000		;8dbd   4000
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8dc1   SETPAGE,3:
	defb 09fh,03ah	;8dc9   CLS:
	defb 0cfh,022h,061h,035h,02dh,031h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;8dcb   BLOAD"a5-1.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;8dd9   _BIRON(3,0,1,0)
	defb 000h
l4000_fin:
; Los kanji del epilogo. En los volcados estropeados, tampoco se puede leer
l4020:	defw l4020_fin,4020		;8de9   4020
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8ded   SETPAGE,3:
	defb 09fh,03ah	;8df5   CLS:
	defb 0cfh,022h,065h,06eh,064h,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;8df7   BLOAD"end-f.dat",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh	;8e06   _KORON
	defb 000h
l4020_fin:
; Todo seguido
l5000:	defw l5000_fin,5000		;8e0d   5000
	defb 03ah,08fh,0e6h	;8e11   '
	defb 000h
l5000_fin:
; Con su musica
l5010:	defw l5010_fin,5010		;8e15   5010
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;8e19   SETPAGE3,3:
	defb 09fh,03ah	;8e22   CLS:
	defb 08dh,00eh,0a2h,008h,03ah	;8e24   GOSUB2210:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,001h,000h,029h,03ah	;8e29   _SOUT(&H1):
	defb 08dh,00eh,034h,008h	;8e34   GOSUB2100
	defb 000h
l5010_fin:
; La vista baja por el camino: ella empuja su silla de ruedas
l5020:	defw l5020_fin,5020		;8e39   5020
	defb 082h,049h,0efh,011h,0d9h,00fh,038h,03ah	;8e3d   FORI=0TO56:
	defb 0d6h,028h,011h,02ch,011h,0f1h,049h,029h,0f2h,028h,00fh,047h,02ch,00fh,057h,0f1h,049h,029h,02ch,012h,0d9h,028h,00fh,020h	;8e45   COPY(0,0+I)-(71,87+I),1TO(32,24),3:
	defb 02ch,00fh,018h,029h,02ch,014h,03ah	;8e5d
	defb 057h,0efh,00fh,01eh,03ah	;8e64   W=30:
	defb 08dh,00eh,012h,002h,03ah	;8e69   GOSUB530:
	defb 083h	;8e6e   NEXT
	defb 000h
l5020_fin:
; Dos semanas despues. Dijeron que habia sido una explosion de gas
l5030:	defw l5030_fin,5030		;8e70   5030
	defb 04dh,024h,0efh,022h,030h,091h,0fah,096h,0f7h,0a4h,042h,04ah,04bh,04ch,0a5h,0a5h,0a5h,031h,032h,0eeh,0deh,098h,0e9h,04dh	;8e74   M$="0あれから、BJKL・・・12ほ゛くのMは カ゛スNOた゛とPQされ、RSも そうTUした。":
	defb 0eah,020h,0b6h,0deh,0bdh,04eh,04fh,0e0h,0deh,0e4h,050h,051h,09bh,0fah,0a4h,052h,053h,0f3h,020h,09fh,093h,054h,055h,09ch	;8e8c
	defb 0e0h,0a1h,022h,03ah	;8ea4
	defb 08dh,00eh,0c8h,000h,03ah	;8ea8   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8ead   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;8eb2   GOSUB500:
	defb 08dh,00eh,0d0h,007h	;8eb7   GOSUB2000
	defb 000h
l5030_fin:
;     Dos semanas despues... / Las noticias dijeron que mi casa habia explotado por el gas, y la policia lo dio por bueno.
; El, con el periquito
l5050:	defw l5050_fin,5050		;8ebc   5050
	defb 0d6h,028h,00fh,048h,02ch,00fh,058h,029h,0f2h,028h,00fh,097h,02ch,00fh,0afh,029h,02ch,012h,0d9h,028h,00fh,090h,02ch,00fh	;8ec0   COPY(72,88)-(151,175),1TO(144,32),3
	defb 020h,029h,02ch,014h	;8ed8
	defb 000h
l5050_fin:
; El medico no entiende que se cure tan deprisa
l5060:	defw l5060_fin,5060		;8edd   5060
	defb 04dh,024h,0efh,022h,030h,056h,057h,0eah,020h,0eeh,0deh,098h,0e9h,058h,059h,0e9h,05ah,09bh,0e6h,095h,0e4h,0deh,0fbh,097h	;8ee1   M$="0VWは ほ゛くのXYのZさにおと゛ろき、2わけか゛わからないと[\も]った。":
	defb 0a4h,032h,0fch,099h,096h,0deh,0fch,096h,0f7h,0e5h,092h,0e4h,05bh,05ch,0f3h,05dh,08fh,0e0h,0a1h,022h,03ah	;8ef9
	defb 08dh,00eh,0c8h,000h,03ah	;8f0e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8f13   W=200:
	defb 08dh,00eh,0f4h,001h	;8f18   GOSUB500
	defb 000h
l5060_fin:
;     El medico, asombrado de lo deprisa que me curaba, dijo mil veces que no lo entendia.
; "Pero yo si"
l5070:	defw l5070_fin,5070		;8f1d   5070
	defb 04dh,024h,0efh,022h,030h,0e3h,0deh,0f3h,0a4h,032h,0eeh,0deh,098h,0e6h,0eah,020h,0fch,096h,08fh,0e3h,092h,0f9h,0a1h,022h	;8f21   M$="0て゛も、2ほ゛くには わかっている。":
	defb 03ah	;8f39
	defb 08dh,00eh,0c8h,000h,03ah	;8f3a   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8f3f   W=200:
	defb 08dh,00eh,0f4h,001h	;8f44   GOSUB500
	defb 000h
l5070_fin:
;     Pero yo si lo se.
; Ella
l5080:	defw l5080_fin,5080		;8f49   5080
	defb 0d6h,028h,00fh,098h,02ch,00fh,058h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0afh,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh	;8f4d   COPY(152,88)-(231,175),1TO(32,32),3
	defb 020h,029h,02ch,014h	;8f65
	defb 000h
l5080_fin:
; El puede unirse al samurai, y ella puede curar
l5090:	defw l5090_fin,5090		;8f6a   5090
	defb 04dh,024h,0efh,022h,030h,0eeh,0deh,098h,0e6h,020h,0bbh,0d1h,0d7h,0b2h,0e4h,05eh,05fh,09dh,0f9h,060h,061h,096h,0deh,091h	;8f6e   M$="0ほ゛くに サムライと^_する`aか゛あるように、 bcには de`aか゛あるのた゛。":
	defb 0f9h,0f6h,093h,0e6h,0a4h,020h,062h,063h,0e6h,0eah,020h,064h,065h,060h,061h,096h,0deh,091h,0f9h,0e9h,0e0h,0deh,0a1h,022h	;8f86
	defb 03ah	;8f9e
	defb 08dh,00eh,0c8h,000h,03ah	;8f9f   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8fa4   W=200:
	defb 08dh,00eh,0f4h,001h	;8fa9   GOSUB500
	defb 000h
l5090_fin:
;     Igual que yo puedo unirme al samurai, Yoshimi puede curar.
; "Me salvo Yoshimi"
l5100:	defw l5100_fin,5100		;8fae   5100
	defb 04dh,024h,0efh,022h,030h,062h,063h,096h,0deh,020h,0eeh,0deh,098h,086h,066h,08fh,0e3h,098h,0fah,0e0h,0fdh,0e0h,0deh,0a1h	;8fb2   M$="0bcか゛ ほ゛くをfってくれたんた゛。":
	defb 022h,03ah	;8fca
	defb 08dh,00eh,0c8h,000h,03ah	;8fcc   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8fd1   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;8fd6   GOSUB500:
	defb 08dh,00eh,0d0h,007h	;8fdb   GOSUB2000
	defb 000h
l5100_fin:
;     Me salvo Yoshimi.
; El jardin
l5110:	defw l5110_fin,5110		;8fe0   5110
	defb 0d6h,028h,00fh,098h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,057h,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,020h	;8fe4   COPY(152,0)-(255,87),1TO(96,32),3
	defb 029h,02ch,014h	;8ffc
	defb 000h
l5110_fin:
; El samurai no ha vuelto
l5120:	defw l5120_fin,5120		;9000   5120
	defb 04dh,024h,0efh,022h,030h,091h,0e9h,067h,068h,069h,0a4h,0bbh,0d1h,0d7h,0b2h,0eah,020h,06ah,0fah,0e5h,092h,0a1h,022h,03ah	;9004   M$="0あのghi、サムライは jれない。":
	defb 08dh,00eh,0c8h,000h,03ah	;901c   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;9021   W=100:
	defb 08dh,00eh,0f4h,001h	;9026   GOSUB500
	defb 000h
l5120_fin:
;     Desde aquel dia, el samurai no ha vuelto.
; A veces piensa que fue una pesadilla, y que de verdad fue el gas
l5130:	defw l5130_fin,5130		;902b   5130
	defb 04dh,024h,0efh,022h,030h,0e4h,097h,0e4h,0deh,097h,020h,091h,0fah,0eah,06bh,06ch,0e0h,0deh,08fh,0e0h,0e9h,096h,0f3h,09ch	;902f   M$="0ときと゛き あれはklた゛ったのかもしれないと mう。12あれは noに カ゛スNOた゛ったのた゛と・・・。":
	defb 0fah,0e5h,092h,0e4h,020h,06dh,093h,0a1h,031h,032h,091h,0fah,0eah,020h,06eh,06fh,0e6h,020h,0b6h,0deh,0bdh,04eh,04fh,0e0h	;9047
	defb 0deh,08fh,0e0h,0e9h,0e0h,0deh,0e4h,0a5h,0a5h,0a5h,0a1h,022h,03ah	;905f
	defb 08dh,00eh,0c8h,000h,03ah	;906c   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9071   W=200:
	defb 08dh,00eh,0f4h,001h	;9076   GOSUB500
	defb 000h
l5130_fin:
;     A veces pienso que fue una pesadilla. / Que de verdad fue una explosion de gas...
; Y a veces, lo contrario
l5140:	defw l5140_fin,5140		;907b   5140
	defb 04dh,024h,0efh,022h,030h,09ch,096h,09ch,0a4h,070h,0e9h,06dh,092h,0e6h,096h,0f7h,0fah,0f9h,09ah,0e4h,0f3h,091h,0f9h,0a1h	;907f   M$="0しかし、pのmいにかられることもある。":
	defb 022h,03ah	;9097
	defb 08dh,00eh,0c8h,000h,03ah	;9099   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;909e   W=100:
	defb 08dh,00eh,0f4h,001h	;90a3   GOSUB500
	defb 000h
l5140_fin:
;     Pero otras veces pienso lo contrario.
; Que todo fue verdad, y que esos dioses siguen atacando y siempre se dice que ha sido un accidente
l5145:	defw l5145_fin,5145		;90a8   5145
	defb 04dh,024h,0efh,022h,030h,091h,0fah,096h,0deh,071h,072h,0e3h,0deh,0a4h,073h,074h,0eah,05bh,05ch,0f3h,075h,076h,086h,095h	;90ac   M$="0あれか゛qrて゛、stは[\もuvをおそっているのた゛か゛、すへ゛てwxのようにTUされているのて゛はないか♣":
	defb 09fh,08fh,0e3h,092h,0f9h,0e9h,0e0h,0deh,096h,0deh,0a4h,09dh,0edh,0deh,0e3h,077h,078h,0e9h,0f6h,093h,0e6h,054h,055h,09bh	;90c4
	defb 0fah,0e3h,092h,0f9h,0e9h,0e3h,0deh,0eah,0e5h,092h,096h,082h,022h,03ah	;90dc
	defb 08dh,00eh,0c8h,000h,03ah	;90ea   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;90ef   W=200:
	defb 08dh,00eh,0f4h,001h	;90f4   GOSUB500
	defb 000h
l5145_fin:
;     Y si aquello es la verdad, y los dioses malignos han atacado muchas veces a la gente, y siempre se da por un accidente?
; Y que quien lo ha visto aparta la mirada y vuelve a su vida
l5150:	defw l5150_fin,5150		;90f9   5150
	defb 04dh,024h,0efh,022h,030h,073h,074h,0e9h,079h,086h,020h,096h,092h,0efh,0f0h,0e0h,057h,0f3h,0a4h,071h,072h,096h,0f7h,07ah	;90fd   M$="0stのyを かいまみたWも、qrからzをそらし、{|に }っていったのて゛はないか、と・・・":
	defb 086h,09fh,0f7h,09ch,0a4h,07bh,07ch,0e6h,020h,07dh,08fh,0e3h,092h,08fh,0e0h,0e9h,0e3h,0deh,0eah,0e5h,092h,096h,0a4h,0e4h	;9115
	defb 0a5h,0a5h,0a5h,022h,03ah	;912d
	defb 08dh,00eh,0c8h,000h,03ah	;9132   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9137   W=200:
	defb 08dh,00eh,0f4h,001h	;913c   GOSUB500
	defb 000h
l5150_fin:
;     Y si los que han visto su mundo apartaron la vista de la verdad y volvieron a su vida de siempre...?
; Un chico rubio entra por la derecha; parece el de la biblioteca
l5160:	defw l5160_fin,5160		;9141   5160
	defb 082h,049h,0efh,012h,0d9h,00fh,020h,03ah	;9145   FORI=1TO32:
	defb 0d6h,028h,00fh,097h,0f2h,049h,02ch,011h,029h,0f2h,028h,00fh,097h,02ch,00fh,057h,029h,02ch,012h,0d9h,028h,00fh,060h,0f2h	;914d   COPY(151-I,0)-(151,87),1TO(96-I,32),3:
	defb 049h,02ch,00fh,020h,029h,02ch,014h,03ah	;9165
	defb 057h,0efh,00fh,01eh,03ah	;916d   W=30:
	defb 08dh,00eh,012h,002h,03ah	;9172   GOSUB530:
	defb 083h	;9177   NEXT
	defb 000h
l5160_fin:
; Se vuelve. La musica se va
l5170:	defw l5170_fin,5170		;9179   5170
	defb 0d6h,028h,00fh,048h,02ch,011h,029h,0f2h,028h,00fh,077h,02ch,00fh,057h,029h,02ch,012h,0d9h,028h,00fh,03fh,02ch,00fh,020h	;917d   COPY(72,0)-(119,87),1TO(63,32),3:
	defb 029h,02ch,014h,03ah	;9195
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,00ah,029h,03ah	;9199   _MGSND(4,&H80,10):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,014h,029h,03ah	;91aa   _FO(-1,20):
	defb 057h,0efh,01ch,0e8h,003h,03ah	;91b5   W=1000:
	defb 08dh,00eh,012h,002h,03ah	;91bb   GOSUB530:
	defb 05fh,043h,04ch,052h,053h,044h	;91c0   _CLRSD
	defb 000h
l5170_fin:
; Fin del epilogo
l5180:	defw l5180_fin,5180		;91c7   5180
	defb 08dh,00eh,03eh,008h,03ah	;91cb   GOSUB2110:
	defb 09fh	;91d0   CLS
	defb 000h
l5180_fin:


; ===== LOS CREDITOS =====
; Los oficios y el rotulo final, en el mismo fichero que los del arranque
l6000:	defw l6000_fin,6000		;91d2   6000
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;91d6   SETPAGE,3:
	defb 09fh,03ah	;91de   CLS:
	defb 0cfh,022h,06ch,06fh,067h,06fh,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;91e0   BLOAD"logo.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;91ee   _BIRON(3,0,1,0)
	defb 000h
l6000_fin:
; Los nombres
l6010:	defw l6010_fin,6010		;91fe   6010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9202   SETPAGE,3:
	defb 09fh,03ah	;920a   CLS:
	defb 0cfh,022h,06eh,061h,06dh,065h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;920c   BLOAD"name.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;921a   _BIRON(3,0,2,0)
	defb 000h
l6010_fin:
; Los colores de los rotulos
l6020:	defw l6020_fin,6020		;922a   6020
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;922e   SETPAGE,0:
	defb 09fh,03ah	;9236   CLS:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;9238   SETPAGE3,3:
	defb 09fh,03ah	;9241   CLS:
	defb 08dh,00eh,0f2h,008h,03ah	;9243   GOSUB2290:
	defb 08dh,00eh,034h,008h	;9248   GOSUB2100
	defb 000h
l6020_fin:
; Con la ultima musica
l6030:	defw l6030_fin,6030		;924d   6030
	defb 0bdh,0efh,028h,013h,02ch,011h,02ch,011h,02ch,011h,029h,03ah	;9251   COLOR=(2,0,0,0):
	defb 0bdh,0efh,028h,014h,02ch,011h,02ch,014h,02ch,018h,029h,03ah	;925d   COLOR=(3,0,3,7):
	defb 05fh,053h,04fh,055h,054h,028h,00ch,002h,000h,029h,03ah	;9269   _SOUT(&H2):
	defb 057h,0efh,01ch,0e8h,003h,03ah	;9274   W=1000:
	defb 08dh,00eh,012h,002h	;927a   GOSUB530
	defb 000h
l6030_fin:
; Idea y guion
l6100:	defw l6100_fin,6100		;927f   6100
	defb 04eh,0efh,011h,03ah	;9283   N=0:
	defb 08dh,00eh,0a4h,01fh,03ah	;9287   GOSUB8100:
	defb 08dh,00eh,04ah,01fh,03ah	;928c   GOSUB8010:
	defb 057h,0efh,01ch,02ch,001h,03ah	;9291   W=300:
	defb 08dh,00eh,012h,002h	;9297   GOSUB530
	defb 000h
l6100_fin:
; Un nombre, y se quita todo
l6110:	defw l6110_fin,6110		;929c   6110
	defb 04eh,0efh,014h,03ah	;92a0   N=3:
	defb 08dh,00eh,05eh,01fh,03ah	;92a4   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;92a9   W=1500:
	defb 08dh,00eh,012h,002h,03ah	;92af   GOSUB530:
	defb 04eh,0efh,011h,03ah	;92b4   N=0:
	defb 08dh,00eh,05eh,01fh,03ah	;92b8   GOSUB8030:
	defb 04eh,0efh,011h,03ah	;92bd   N=0:
	defb 08dh,00eh,054h,01fh	;92c1   GOSUB8020
	defb 000h
l6110_fin:
; Una pausa
l6120:	defw l6120_fin,6120		;92c6   6120
	defb 057h,0efh,01ch,0f4h,001h,03ah	;92ca   W=500:
	defb 08dh,00eh,012h,002h	;92d0   GOSUB530
	defb 000h
l6120_fin:
; En el listado, "designer"
l6125:	defw l6125_fin,6125		;92d5   6125
	defb 020h,03ah,08fh,0e6h,064h,065h,073h,069h,067h,06eh,065h,072h	;92d9    'designer
	defb 000h
l6125_fin:
; Dibujos
l6130:	defw l6130_fin,6130		;92e6   6130
	defb 04eh,0efh,012h,03ah	;92ea   N=1:
	defb 08dh,00eh,0a4h,01fh,03ah	;92ee   GOSUB8100:
	defb 08dh,00eh,04ah,01fh,03ah	;92f3   GOSUB8010:
	defb 057h,0efh,01ch,02ch,001h,03ah	;92f8   W=300:
	defb 08dh,00eh,012h,002h	;92fe   GOSUB530
	defb 000h
l6130_fin:
; El primero de seis
l6140:	defw l6140_fin,6140		;9303   6140
	defb 04eh,0efh,015h,03ah	;9307   N=4:
	defb 08dh,00eh,05eh,01fh,03ah	;930b   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9310   W=1500:
	defb 08dh,00eh,012h,002h	;9316   GOSUB530
	defb 000h
l6140_fin:
; El segundo
l6150:	defw l6150_fin,6150		;931b   6150
	defb 04eh,0efh,016h,03ah	;931f   N=5:
	defb 08dh,00eh,05eh,01fh,03ah	;9323   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9328   W=1500:
	defb 08dh,00eh,012h,002h	;932e   GOSUB530
	defb 000h
l6150_fin:
; El tercero
l6160:	defw l6160_fin,6160		;9333   6160
	defb 04eh,0efh,017h,03ah	;9337   N=6:
	defb 08dh,00eh,05eh,01fh,03ah	;933b   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9340   W=1500:
	defb 08dh,00eh,012h,002h	;9346   GOSUB530
	defb 000h
l6160_fin:
; El cuarto
l6170:	defw l6170_fin,6170		;934b   6170
	defb 04eh,0efh,018h,03ah	;934f   N=7:
	defb 08dh,00eh,05eh,01fh,03ah	;9353   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9358   W=1500:
	defb 08dh,00eh,012h,002h	;935e   GOSUB530
	defb 000h
l6170_fin:
; El quinto
l6180:	defw l6180_fin,6180		;9363   6180
	defb 04eh,0efh,019h,03ah	;9367   N=8:
	defb 08dh,00eh,05eh,01fh,03ah	;936b   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9370   W=1500:
	defb 08dh,00eh,012h,002h	;9376   GOSUB530
	defb 000h
l6180_fin:
; El sexto
l6190:	defw l6190_fin,6190		;937b   6190
	defb 04eh,0efh,01ah,03ah	;937f   N=9:
	defb 08dh,00eh,05eh,01fh,03ah	;9383   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9388   W=1500:
	defb 08dh,00eh,012h,002h,03ah	;938e   GOSUB530:
	defb 04eh,0efh,011h,03ah	;9393   N=0:
	defb 08dh,00eh,05eh,01fh,03ah	;9397   GOSUB8030:
	defb 04eh,0efh,011h,03ah	;939c   N=0:
	defb 08dh,00eh,054h,01fh	;93a0   GOSUB8020
	defb 000h
l6190_fin:
; Una pausa
l6200:	defw l6200_fin,6200		;93a5   6200
	defb 057h,0efh,01ch,0f4h,001h,03ah	;93a9   W=500:
	defb 08dh,00eh,012h,002h	;93af   GOSUB530
	defb 000h
l6200_fin:
; "music"
l6205:	defw l6205_fin,6205		;93b4   6205
	defb 020h,03ah,08fh,0e6h,06dh,075h,073h,069h,063h	;93b8    'music
	defb 000h
l6205_fin:
; Musica
l6210:	defw l6210_fin,6210		;93c2   6210
	defb 04eh,0efh,013h,03ah	;93c6   N=2:
	defb 08dh,00eh,0a4h,01fh,03ah	;93ca   GOSUB8100:
	defb 08dh,00eh,04ah,01fh,03ah	;93cf   GOSUB8010:
	defb 057h,0efh,01ch,02ch,001h,03ah	;93d4   W=300:
	defb 08dh,00eh,012h,002h	;93da   GOSUB530
	defb 000h
l6210_fin:
; El primero de tres
l6220:	defw l6220_fin,6220		;93df   6220
	defb 04eh,0efh,00fh,013h,03ah	;93e3   N=19:
	defb 08dh,00eh,05eh,01fh,03ah	;93e8   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;93ed   W=1500:
	defb 08dh,00eh,012h,002h	;93f3   GOSUB530
	defb 000h
l6220_fin:
; El segundo
l6230:	defw l6230_fin,6230		;93f8   6230
	defb 04eh,0efh,00fh,014h,03ah	;93fc   N=20:
	defb 08dh,00eh,05eh,01fh,03ah	;9401   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9406   W=1500:
	defb 08dh,00eh,012h,002h	;940c   GOSUB530
	defb 000h
l6230_fin:
; El tercero
l6240:	defw l6240_fin,6240		;9411   6240
	defb 04eh,0efh,00fh,015h,03ah	;9415   N=21:
	defb 08dh,00eh,05eh,01fh,03ah	;941a   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;941f   W=1500:
	defb 08dh,00eh,012h,002h,03ah	;9425   GOSUB530:
	defb 04eh,0efh,011h,03ah	;942a   N=0:
	defb 08dh,00eh,05eh,01fh,03ah	;942e   GOSUB8030:
	defb 04eh,0efh,011h,03ah	;9433   N=0:
	defb 08dh,00eh,054h,01fh	;9437   GOSUB8020
	defb 000h
l6240_fin:
; Una pausa
l6250:	defw l6250_fin,6250		;943c   6250
	defb 057h,0efh,01ch,0f4h,001h,03ah	;9440   W=500:
	defb 08dh,00eh,012h,002h	;9446   GOSUB530
	defb 000h
l6250_fin:
; "sound"
l6255:	defw l6255_fin,6255		;944b   6255
	defb 020h,03ah,08fh,0e6h,073h,06fh,075h,06eh,064h	;944f    'sound
	defb 000h
l6255_fin:
; Efectos de sonido
l6258:	defw l6258_fin,6258		;9459   6258
	defb 04eh,0efh,014h,03ah	;945d   N=3:
	defb 08dh,00eh,0a4h,01fh,03ah	;9461   GOSUB8100:
	defb 08dh,00eh,04ah,01fh,03ah	;9466   GOSUB8010:
	defb 057h,0efh,01ch,02ch,001h,03ah	;946b   W=300:
	defb 08dh,00eh,012h,002h	;9471   GOSUB530
	defb 000h
l6258_fin:
; Un nombre
l6260:	defw l6260_fin,6260		;9476   6260
	defb 04eh,0efh,00fh,015h,03ah	;947a   N=21:
	defb 08dh,00eh,05eh,01fh,03ah	;947f   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9484   W=1500:
	defb 08dh,00eh,012h,002h,03ah	;948a   GOSUB530:
	defb 04eh,0efh,011h,03ah	;948f   N=0:
	defb 08dh,00eh,05eh,01fh,03ah	;9493   GOSUB8030:
	defb 04eh,0efh,011h,03ah	;9498   N=0:
	defb 08dh,00eh,054h,01fh	;949c   GOSUB8020
	defb 000h
l6260_fin:
; Una pausa
l6262:	defw l6262_fin,6262		;94a1   6262
	defb 057h,0efh,01ch,0f4h,001h,03ah	;94a5   W=500:
	defb 08dh,00eh,012h,002h	;94ab   GOSUB530
	defb 000h
l6262_fin:
; "prog"
l6265:	defw l6265_fin,6265		;94b0   6265
	defb 020h,03ah,08fh,0e6h,070h,072h,06fh,067h	;94b4    'prog
	defb 000h
l6265_fin:
; Programa
l6270:	defw l6270_fin,6270		;94bd   6270
	defb 04eh,0efh,015h,03ah	;94c1   N=4:
	defb 08dh,00eh,0a4h,01fh,03ah	;94c5   GOSUB8100:
	defb 08dh,00eh,04ah,01fh,03ah	;94ca   GOSUB8010:
	defb 057h,0efh,01ch,02ch,001h,03ah	;94cf   W=300:
	defb 08dh,00eh,012h,002h	;94d5   GOSUB530
	defb 000h
l6270_fin:
; El primero de cuatro
l6280:	defw l6280_fin,6280		;94da   6280
	defb 04eh,0efh,00fh,00dh,03ah	;94de   N=13:
	defb 08dh,00eh,05eh,01fh,03ah	;94e3   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;94e8   W=1500:
	defb 08dh,00eh,012h,002h	;94ee   GOSUB530
	defb 000h
l6280_fin:
; El segundo
l6290:	defw l6290_fin,6290		;94f3   6290
	defb 04eh,0efh,00fh,011h,03ah	;94f7   N=17:
	defb 08dh,00eh,05eh,01fh,03ah	;94fc   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9501   W=1500:
	defb 08dh,00eh,012h,002h	;9507   GOSUB530
	defb 000h
l6290_fin:
; El tercero
l6300:	defw l6300_fin,6300		;950c   6300
	defb 04eh,0efh,00fh,00eh,03ah	;9510   N=14:
	defb 08dh,00eh,05eh,01fh,03ah	;9515   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;951a   W=1500:
	defb 08dh,00eh,012h,002h	;9520   GOSUB530
	defb 000h
l6300_fin:
; El cuarto
l6310:	defw l6310_fin,6310		;9525   6310
	defb 04eh,0efh,00fh,00fh,03ah	;9529   N=15:
	defb 08dh,00eh,05eh,01fh,03ah	;952e   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9533   W=1500:
	defb 08dh,00eh,012h,002h,03ah	;9539   GOSUB530:
	defb 04eh,0efh,011h,03ah	;953e   N=0:
	defb 08dh,00eh,05eh,01fh,03ah	;9542   GOSUB8030:
	defb 04eh,0efh,011h,03ah	;9547   N=0:
	defb 08dh,00eh,054h,01fh	;954b   GOSUB8020
	defb 000h
l6310_fin:
; Una pausa
l6311:	defw l6311_fin,6311		;9550   6311
	defb 057h,0efh,01ch,0f4h,001h,03ah	;9554   W=500:
	defb 08dh,00eh,012h,002h	;955a   GOSUB530
	defb 000h
l6311_fin:
; "m kan", por "ongaku kantoku"
l6312:	defw l6312_fin,6312		;955f   6312
	defb 020h,03ah,08fh,0e6h,06dh,020h,06bh,061h,06eh	;9563    'm kan
	defb 000h
l6312_fin:
; Direccion del sonido
l6313:	defw l6313_fin,6313		;956d   6313
	defb 04eh,0efh,00fh,00ch,03ah	;9571   N=12:
	defb 08dh,00eh,0a4h,01fh,03ah	;9576   GOSUB8100:
	defb 08dh,00eh,04ah,01fh,03ah	;957b   GOSUB8010:
	defb 057h,0efh,01ch,02ch,001h,03ah	;9580   W=300:
	defb 08dh,00eh,012h,002h	;9586   GOSUB530
	defb 000h
l6313_fin:
; Un nombre
l6314:	defw l6314_fin,6314		;958b   6314
	defb 04eh,0efh,00fh,012h,03ah	;958f   N=18:
	defb 08dh,00eh,05eh,01fh,03ah	;9594   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9599   W=1500:
	defb 08dh,00eh,012h,002h,03ah	;959f   GOSUB530:
	defb 04eh,0efh,011h,03ah	;95a4   N=0:
	defb 08dh,00eh,05eh,01fh,03ah	;95a8   GOSUB8030:
	defb 04eh,0efh,011h,03ah	;95ad   N=0:
	defb 08dh,00eh,054h,01fh	;95b1   GOSUB8020
	defb 000h
l6314_fin:
; Una pausa
l6315:	defw l6315_fin,6315		;95b6   6315
	defb 057h,0efh,01ch,0f4h,001h,03ah	;95ba   W=500:
	defb 08dh,00eh,012h,002h	;95c0   GOSUB530
	defb 000h
l6315_fin:
; "m prog"
l6316:	defw l6316_fin,6316		;95c5   6316
	defb 020h,03ah,08fh,0e6h,06dh,020h,070h,072h,06fh,067h	;95c9    'm prog
	defb 000h
l6316_fin:
; Programa de sonido
l6320:	defw l6320_fin,6320		;95d4   6320
	defb 04eh,0efh,016h,03ah	;95d8   N=5:
	defb 08dh,00eh,0a4h,01fh,03ah	;95dc   GOSUB8100:
	defb 08dh,00eh,04ah,01fh,03ah	;95e1   GOSUB8010:
	defb 057h,0efh,01ch,02ch,001h,03ah	;95e6   W=300:
	defb 08dh,00eh,012h,002h	;95ec   GOSUB530
	defb 000h
l6320_fin:
; Un nombre
l6330:	defw l6330_fin,6330		;95f1   6330
	defb 04eh,0efh,00fh,010h,03ah	;95f5   N=16:
	defb 08dh,00eh,05eh,01fh,03ah	;95fa   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;95ff   W=1500:
	defb 08dh,00eh,012h,002h,03ah	;9605   GOSUB530:
	defb 04eh,0efh,011h,03ah	;960a   N=0:
	defb 08dh,00eh,05eh,01fh,03ah	;960e   GOSUB8030:
	defb 04eh,0efh,011h,03ah	;9613   N=0:
	defb 08dh,00eh,054h,01fh	;9617   GOSUB8020
	defb 000h
l6330_fin:
; Una pausa
l6340:	defw l6340_fin,6340		;961c   6340
	defb 057h,0efh,01ch,0f4h,001h,03ah	;9620   W=500:
	defb 08dh,00eh,012h,002h	;9626   GOSUB530
	defb 000h
l6340_fin:
; "s prog"
l6345:	defw l6345_fin,6345		;962b   6345
	defb 020h,03ah,08fh,0e6h,073h,020h,070h,072h,06fh,067h	;962f    's prog
	defb 000h
l6345_fin:
; Programa de los efectos
l6350:	defw l6350_fin,6350		;963a   6350
	defb 04eh,0efh,017h,03ah	;963e   N=6:
	defb 08dh,00eh,0a4h,01fh,03ah	;9642   GOSUB8100:
	defb 08dh,00eh,04ah,01fh,03ah	;9647   GOSUB8010:
	defb 057h,0efh,01ch,02ch,001h,03ah	;964c   W=300:
	defb 08dh,00eh,012h,002h	;9652   GOSUB530
	defb 000h
l6350_fin:
; Un nombre
l6360:	defw l6360_fin,6360		;9657   6360
	defb 04eh,0efh,00fh,011h,03ah	;965b   N=17:
	defb 08dh,00eh,05eh,01fh,03ah	;9660   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9665   W=1500:
	defb 08dh,00eh,012h,002h,03ah	;966b   GOSUB530:
	defb 04eh,0efh,011h,03ah	;9670   N=0:
	defb 08dh,00eh,05eh,01fh,03ah	;9674   GOSUB8030:
	defb 04eh,0efh,011h,03ah	;9679   N=0:
	defb 08dh,00eh,054h,01fh	;967d   GOSUB8020
	defb 000h
l6360_fin:
; Una pausa
l6370:	defw l6370_fin,6370		;9682   6370
	defb 057h,0efh,01ch,0f4h,001h,03ah	;9686   W=500:
	defb 08dh,00eh,012h,002h	;968c   GOSUB530
	defb 000h
l6370_fin:
; "title"
l6375:	defw l6375_fin,6375		;9691   6375
	defb 020h,03ah,08fh,0e6h,074h,069h,074h,06ch,065h	;9695    'title
	defb 000h
l6375_fin:
; Dibujo del titulo
l6380:	defw l6380_fin,6380		;969f   6380
	defb 04eh,0efh,018h,03ah	;96a3   N=7:
	defb 08dh,00eh,0a4h,01fh,03ah	;96a7   GOSUB8100:
	defb 08dh,00eh,04ah,01fh,03ah	;96ac   GOSUB8010:
	defb 057h,0efh,01ch,02ch,001h,03ah	;96b1   W=300:
	defb 08dh,00eh,012h,002h	;96b7   GOSUB530
	defb 000h
l6380_fin:
; Un nombre
l6390:	defw l6390_fin,6390		;96bc   6390
	defb 04eh,0efh,00fh,00ah,03ah	;96c0   N=10:
	defb 08dh,00eh,05eh,01fh,03ah	;96c5   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;96ca   W=1500:
	defb 08dh,00eh,012h,002h,03ah	;96d0   GOSUB530:
	defb 04eh,0efh,011h,03ah	;96d5   N=0:
	defb 08dh,00eh,05eh,01fh,03ah	;96d9   GOSUB8030:
	defb 04eh,0efh,011h,03ah	;96de   N=0:
	defb 08dh,00eh,054h,01fh	;96e2   GOSUB8020
	defb 000h
l6390_fin:
; Una pausa
l6400:	defw l6400_fin,6400		;96e7   6400
	defb 057h,0efh,01ch,0f4h,001h,03ah	;96eb   W=500:
	defb 08dh,00eh,012h,002h	;96f1   GOSUB530
	defb 000h
l6400_fin:
; "chara"
l6405:	defw l6405_fin,6405		;96f6   6405
	defb 020h,03ah,08fh,0e6h,063h,068h,061h,072h,061h	;96fa    'chara
	defb 000h
l6405_fin:
; Disenio de los personajes
l6410:	defw l6410_fin,6410		;9704   6410
	defb 04eh,0efh,019h,03ah	;9708   N=8:
	defb 08dh,00eh,0a4h,01fh,03ah	;970c   GOSUB8100:
	defb 08dh,00eh,04ah,01fh,03ah	;9711   GOSUB8010:
	defb 057h,0efh,01ch,02ch,001h,03ah	;9716   W=300:
	defb 08dh,00eh,012h,002h	;971c   GOSUB530
	defb 000h
l6410_fin:
; El primero de dos
l6420:	defw l6420_fin,6420		;9721   6420
	defb 04eh,0efh,00fh,00bh,03ah	;9725   N=11:
	defb 08dh,00eh,05eh,01fh,03ah	;972a   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;972f   W=1500:
	defb 08dh,00eh,012h,002h	;9735   GOSUB530
	defb 000h
l6420_fin:
; El segundo
l6430:	defw l6430_fin,6430		;973a   6430
	defb 04eh,0efh,018h,03ah	;973e   N=7:
	defb 08dh,00eh,05eh,01fh,03ah	;9742   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9747   W=1500:
	defb 08dh,00eh,012h,002h,03ah	;974d   GOSUB530:
	defb 04eh,0efh,011h,03ah	;9752   N=0:
	defb 08dh,00eh,05eh,01fh,03ah	;9756   GOSUB8030:
	defb 04eh,0efh,011h,03ah	;975b   N=0:
	defb 08dh,00eh,054h,01fh	;975f   GOSUB8020
	defb 000h
l6430_fin:
; Una pausa
l6440:	defw l6440_fin,6440		;9764   6440
	defb 057h,0efh,01ch,0f4h,001h,03ah	;9768   W=500:
	defb 08dh,00eh,012h,002h	;976e   GOSUB530
	defb 000h
l6440_fin:
; "conte"
l6445:	defw l6445_fin,6445		;9773   6445
	defb 020h,03ah,08fh,0e6h,063h,06fh,06eh,074h,065h	;9777    'conte
	defb 000h
l6445_fin:
; Guion dibujado
l6450:	defw l6450_fin,6450		;9781   6450
	defb 04eh,0efh,01ah,03ah	;9785   N=9:
	defb 08dh,00eh,0a4h,01fh,03ah	;9789   GOSUB8100:
	defb 08dh,00eh,04ah,01fh,03ah	;978e   GOSUB8010:
	defb 057h,0efh,01ch,02ch,001h,03ah	;9793   W=300:
	defb 08dh,00eh,012h,002h	;9799   GOSUB530
	defb 000h
l6450_fin:
; El primero de tres
l6460:	defw l6460_fin,6460		;979e   6460
	defb 04eh,0efh,018h,03ah	;97a2   N=7:
	defb 08dh,00eh,05eh,01fh,03ah	;97a6   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;97ab   W=1500:
	defb 08dh,00eh,012h,002h	;97b1   GOSUB530
	defb 000h
l6460_fin:
; El segundo
l6470:	defw l6470_fin,6470		;97b6   6470
	defb 04eh,0efh,014h,03ah	;97ba   N=3:
	defb 08dh,00eh,05eh,01fh,03ah	;97be   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;97c3   W=1500:
	defb 08dh,00eh,012h,002h	;97c9   GOSUB530
	defb 000h
l6470_fin:
; El tercero
l6480:	defw l6480_fin,6480		;97ce   6480
	defb 04eh,0efh,00fh,00ch,03ah	;97d2   N=12:
	defb 08dh,00eh,05eh,01fh,03ah	;97d7   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;97dc   W=1500:
	defb 08dh,00eh,012h,002h,03ah	;97e2   GOSUB530:
	defb 04eh,0efh,011h,03ah	;97e7   N=0:
	defb 08dh,00eh,05eh,01fh,03ah	;97eb   GOSUB8030:
	defb 04eh,0efh,011h,03ah	;97f0   N=0:
	defb 08dh,00eh,054h,01fh	;97f4   GOSUB8020
	defb 000h
l6480_fin:
; Una pausa mas larga
l6490:	defw l6490_fin,6490		;97f9   6490
	defb 057h,0efh,01ch,0e8h,003h,03ah	;97fd   W=1000:
	defb 08dh,00eh,012h,002h	;9803   GOSUB530
	defb 000h
l6490_fin:
; "produce"
l6495:	defw l6495_fin,6495		;9808   6495
	defb 020h,03ah,08fh,0e6h,070h,072h,06fh,064h,075h,063h,065h	;980c    'produce
	defb 000h
l6495_fin:
; Produccion
l6500:	defw l6500_fin,6500		;9818   6500
	defb 04eh,0efh,00fh,00ah,03ah	;981c   N=10:
	defb 08dh,00eh,0a4h,01fh,03ah	;9821   GOSUB8100:
	defb 08dh,00eh,04ah,01fh,03ah	;9826   GOSUB8010:
	defb 057h,0efh,01ch,02ch,001h,03ah	;982b   W=300:
	defb 08dh,00eh,012h,002h	;9831   GOSUB530
	defb 000h
l6500_fin:
; Sale con un kanji cambiado, 仁井田
l6510:	defw l6510_fin,6510		;9836   6510
	defb 04eh,0efh,012h,03ah	;983a   N=1:
	defb 08dh,00eh,05eh,01fh	;983e   GOSUB8030
	defb 000h
l6510_fin:
; Y enseguida, encima, el bueno: 仁井谷
l6520:	defw l6520_fin,6520		;9843   6520
	defb 04eh,0efh,013h,03ah	;9847   N=2:
	defb 08dh,00eh,05eh,01fh,03ah	;984b   GOSUB8030:
	defb 057h,0efh,01ch,0dch,005h,03ah	;9850   W=1500:
	defb 08dh,00eh,012h,002h,03ah	;9856   GOSUB530:
	defb 04eh,0efh,011h,03ah	;985b   N=0:
	defb 08dh,00eh,05eh,01fh,03ah	;985f   GOSUB8030:
	defb 04eh,0efh,011h,03ah	;9864   N=0:
	defb 08dh,00eh,054h,01fh	;9868   GOSUB8020
	defb 000h
l6520_fin:
; Una pausa
l6530:	defw l6530_fin,6530		;986d   6530
	defb 057h,0efh,01ch,0f4h,001h,03ah	;9871   W=500:
	defb 08dh,00eh,012h,002h	;9877   GOSUB530
	defb 000h
l6530_fin:
; Con la ayuda del departamento de ventas
l6540:	defw l6540_fin,6540		;987c   6540
	defb 04eh,0efh,00fh,00bh,03ah	;9880   N=11:
	defb 08dh,00eh,0a4h,01fh,03ah	;9885   GOSUB8100:
	defb 08dh,00eh,04ah,01fh,03ah	;988a   GOSUB8010:
	defb 057h,0efh,01ch,0dch,005h,03ah	;988f   W=1500:
	defb 08dh,00eh,012h,002h	;9895   GOSUB530
	defb 000h
l6540_fin:
; A negro
l6550:	defw l6550_fin,6550		;989a   6550
	defb 057h,0efh,01ch,0e8h,003h,03ah	;989e   W=1000:
	defb 08dh,00eh,012h,002h,03ah	;98a4   GOSUB530:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;98a9   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;98b4   GOSUB2110:
	defb 0bdh,0efh,028h,013h,02ch,018h,02ch,011h,02ch,014h,029h,03ah	;98b9   COLOR=(2,7,0,3):
	defb 09fh,03ah	;98c5   CLS:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;98c7   _FO(-1,1)
	defb 000h
l6550_fin:
; La firma del equipo
l6560:	defw l6560_fin,6560		;98d1   6560
	defb 0d6h,028h,00fh,038h,02ch,00fh,028h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,048h,02ch,00fh	;98d5   COPY(56,40)-(167,63),1TO(72,96),3
	defb 060h,029h,02ch,014h	;98ed
	defb 000h
l6560_fin:
; MONKEYDO y, debajo, COMPILE ©1989
l6570:	defw l6570_fin,6570		;98f2   6570
	defb 0d6h,028h,00fh,038h,02ch,011h,029h,0f2h,028h,00fh,087h,02ch,00fh,01fh,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,030h	;98f6   COPY(56,0)-(135,31),1TO(96,48),3:
	defb 029h,02ch,014h,03ah	;990e
	defb 0d6h,028h,00fh,038h,02ch,00fh,020h,029h,0f2h,028h,00fh,0afh,02ch,00fh,027h,029h,02ch,012h,0d9h,028h,00fh,044h,02ch,00fh	;9912   COPY(56,32)-(175,39),1TO(68,136),3
	defb 088h,029h,02ch,014h	;992a
	defb 000h
l6570_fin:
; Un buen rato, y a negro
l6580:	defw l6580_fin,6580		;992f   6580
	defb 08dh,00eh,034h,008h,03ah	;9933   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,019h,029h,03ah	;9938   _FI(-1,8):
	defb 057h,0efh,01ch,0a0h,00fh,03ah	;9942   W=4000:
	defb 08dh,00eh,012h,002h,03ah	;9948   GOSUB530:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;994d   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;9958   GOSUB2110:
	defb 09fh	;995d   CLS
	defb 000h
l6580_fin:
; "Fin"
l6590:	defw l6590_fin,6590		;995f   6590
	defb 0d6h,028h,00fh,088h,02ch,011h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,01fh,029h,02ch,012h,0d9h,028h,00fh,070h,02ch,00fh,058h	;9963   COPY(136,0)-(167,31),1TO(112,88),3:
	defb 029h,02ch,014h,03ah	;997b
	defb 08dh,00eh,034h,008h,03ah	;997f   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;9984   _FI(-1,10)
	defb 000h
l6590_fin:
; Y aqui se queda para siempre
l6600:	defw l6600_fin,6600		;998f   6600
	defb 089h,00eh,0c8h,019h	;9993   GOTO6600
	defb 000h
l6600_fin:
; "work", en el listado
l8000:	defw l8000_fin,8000		;9998   8000   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,077h,06fh,072h,06bh	;999c   '#work
	defb 000h
l8000_fin:

credito_enciende:
; Sube el color 2 de negro a blanco
l8010:	defw l8010_fin,8010		;99a5   8010
	defb 082h,049h,0efh,011h,0d9h,018h,03ah	;99a9   FORI=0TO7:
	defb 0bdh,0efh,028h,013h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;99b0   COLOR=(2,I,I,I):
	defb 057h,0efh,00fh,00ah,03ah	;99bc   W=10:
	defb 08dh,00eh,012h,002h,03ah	;99c1   GOSUB530:
	defb 083h,03ah	;99c6   NEXT:
	defb 08eh	;99c8   RETURN
	defb 000h
l8010_fin:

credito_apaga:
; Y lo baja
l8020:	defw l8020_fin,8020		;99ca   8020
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;99ce   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,013h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;99d8   COLOR=(2,I,I,I):
	defb 057h,0efh,00fh,00ah,03ah	;99e4   W=10:
	defb 08dh,00eh,012h,002h,03ah	;99e9   GOSUB530:
	defb 083h,03ah	;99ee   NEXT:
	defb 08eh	;99f0   RETURN
	defb 000h
l8020_fin:

credito_nombre:
; Trae el nombre N a un rincon de la pagina 0
l8030:	defw l8030_fin,8030		;99f2   8030
	defb 0d6h,028h,028h,04eh,020h,0fbh,020h,013h,029h,0f3h,00fh,080h,02ch,028h,04eh,020h,0fch,020h,013h,029h,0f3h,00fh,010h,0f1h	;99f6   COPY((N MOD 2)*128,(N \ 2)*16+16)-((N MOD 2)*128+127,(N \ 2)*16+31),2TO(0,0),0
	defb 00fh,010h,029h,0f2h,028h,028h,04eh,020h,0fbh,020h,013h,029h,0f3h,00fh,080h,0f1h,00fh,07fh,02ch,028h,04eh,020h,0fch,020h	;9a0e
	defb 013h,029h,0f3h,00fh,010h,0f1h,00fh,01fh,029h,02ch,013h,0d9h,028h,011h,02ch,011h,029h,02ch,011h	;9a26
	defb 000h
l8030_fin:
; Lo descubre de izquierda a derecha en 25 pasos
l8040:	defw l8040_fin,8040		;9a3a   8040
	defb 020h,020h,082h,049h,0efh,011h,0d9h,00fh,018h	;9a3e     FORI=0TO24
	defb 000h
l8040_fin:
; Lo pone entero
l8050:	defw l8050_fin,8050		;9a48   8050
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,00fh,029h,02ch,011h,0d9h,028h,00fh,040h,02ch,00fh,010h,029h	;9a4c   COPY(0,0)-(127,15),0TO(64,16),0
	defb 02ch,011h	;9a64
	defb 000h
l8050_fin:
; Encima, el trozo que aun no toca
l8060:	defw l8060_fin,8060		;9a67   8060
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0bfh,0f2h,049h,0f3h,015h,02ch,00fh,00fh,029h,02ch,013h,0d9h,028h,049h,0f3h	;9a6b   COPY(0,0)-(191-I*4,15),2TO(I*8,16),0,TPSET
	defb 019h,02ch,00fh,010h,029h,02ch,011h,02ch,054h,0c2h	;9a83
	defb 000h
l8060_fin:
; Y lo borra con XOR: el dibujo contra si mismo
l8070:	defw l8070_fin,8070		;9a8e   8070
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0bfh,0f2h,049h,0f3h,015h,02ch,00fh,00fh,029h,02ch,013h,0d9h,028h,049h,0f3h	;9a92   COPY(0,0)-(191-I*4,15),2TO(I*8,16),0,TXOR
	defb 019h,02ch,00fh,010h,029h,02ch,011h,02ch,054h,0f8h	;9aaa
	defb 000h
l8070_fin:
; A la pantalla
l8080:	defw l8080_fin,8080		;9ab5   8080
	defb 0d6h,028h,00fh,040h,02ch,00fh,010h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,01fh,029h,02ch,011h,0d9h,028h,00fh,040h,02ch,00fh	;9ab9   COPY(64,16)-(191,31),0TO(64,120),3,TPSET
	defb 078h,029h,02ch,014h,02ch,054h,0c2h	;9ad1
	defb 000h
l8080_fin:
; Otro paso
l8090:	defw l8090_fin,8090		;9ad9   8090
	defb 083h,03ah	;9add   NEXT:
	defb 08eh	;9adf   RETURN
	defb 000h
l8090_fin:

credito_oficio:
; El oficio N
l8100:	defw l8100_fin,8100		;9ae1   8100
	defb 0d6h,028h,028h,04eh,020h,0fbh,020h,013h,029h,0f3h,00fh,060h,02ch,028h,04eh,020h,0fch,020h,013h,029h,0f3h,00fh,010h,0f1h	;9ae5   COPY((N MOD 2)*96,(N \ 2)*16+72)-((N MOD 2)*96+95,(N \ 2)*16+87),1TO(80,72),3:
	defb 00fh,048h,029h,0f2h,028h,028h,04eh,020h,0fbh,020h,013h,029h,0f3h,00fh,060h,0f1h,00fh,05fh,02ch,028h,04eh,020h,0fch,020h	;9afd
	defb 013h,029h,0f3h,00fh,010h,0f1h,00fh,057h,029h,02ch,012h,0d9h,028h,00fh,050h,02ch,00fh,048h,029h,02ch,014h,03ah	;9b15
	defb 08eh	;9b2b   RETURN
	defb 000h
l8100_fin:

; No hay mas lineas
	defw 00000h		;9b2d
