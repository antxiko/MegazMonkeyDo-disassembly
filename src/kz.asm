; MEGAZ MONKEY DO - MSX2 (MONKEYDO, COMPILE, 1989) - KZ.BAS: la biblioteca, 257 lineas
; El mismo programa, solo en texto: src/kz.bas. Generado por tools/programa.py con las notas de src/kz.notes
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
;   N     nada: STRIG(N) la usa sin haberla puesto, y vale 0, la barra
;   S0    hacia donde apunta la palanca o los cursores
;   SC    la opcion elegida
;   SI    la entrada gradual de la musica; siempre 0
;   SN    la musica que se pide; 0, silencio
;   W     cuanto se espera; en la ventana, hacia donde va en vertical
;   W1    cuenta de la espera; en la ventana, hacia donde va en horizontal
;   X2    el punto de la pantalla donde cae la letra
;   Y     altura del primer dibujo que sube
;   Y1    altura del segundo, que va el doble de deprisa
;   Y2    la del tercero, cuatro veces mas deprisa

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; ===== PREPARAR LA PANTALLA =====
; SCREEN 5 con la pagina 3 a la vista; la memoria desde D600. Los colores siguen ahi desde el acto 2
l10:	defw l10_fin,10		;8001   10
	defb 020h,0c5h,016h,02ch,02ch,011h,03ah	;8005    SCREEN5,,0:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;800c   SETPAGE3,3:
	defb 09fh,03ah	;8015   CLS:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;8017   COLOR15,1,1:
	defb 092h,01ch,02ch,001h,02ch,00ch,0ffh,0d5h	;801f   CLEAR300,&HD5FF
	defb 000h
l10_fin:
; Pagina 3, borrada
l20:	defw l20_fin,20		;8028   20
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;802c   SETPAGE3,3:
	defb 09fh	;8035   CLS
	defb 000h
l20_fin:
; Apaga la pantalla (R#1, bit 6): lo que se prepare no se vera
l30:	defw l30_fin,30		;8037   30
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f6h,00ch,0bfh,000h	;803b   VDP(1)=VDP(1)AND&HBF
	defb 000h
l30_fin:
; Los errores, a la 800; Control-Stop no hace nada: va a un RETURN
l40:	defw l40_fin,40		;8049   40
	defb 020h,095h,0a6h,089h,00eh,020h,003h,03ah	;804d    ONERRORGOTO800:
	defb 095h,090h,08dh,00eh,04eh,002h,03ah	;8055   ONSTOPGOSUB590:
	defb 090h,095h	;805c   STOPON
	defb 000h
l40_fin:
; Busca el chip de FM y calla lo que sonara
l50:	defw l50_fin,50		;805f   50
	defb 020h,05fh,050h,053h,047h,049h,04eh,054h,03ah	;8063    _PSGINT:
	defb 05fh,043h,04ch,052h,053h,044h	;806c   _CLRSD
	defb 000h
l50_fin:
; A cargar letras y colores
l90:	defw l90_fin,90		;8073   90
	defb 020h,089h,00eh,0e8h,003h	;8077    GOTO1000
	defb 000h
l90_fin:
; A la primera escena
l100:	defw l100_fin,100		;807d   100
	defb 089h,00eh,088h,013h	;8081   GOTO5000
	defb 000h
l100_fin:


; ===== ESCRIBIR UN MENSAJE =====

mensaje:
; Escribe M$ letra a letra en tres renglones de 23. Dentro van ordenes: 0 borra, 1 cambia de renglon y 2 hace una pausa
l200:	defw l200_fin,200		;8086   200
	defb 03ah,08fh,0e6h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh	;808a   ' メッセーシ゛
	defb 000h
l200_fin:
;     Mensajes
; Empieza arriba a la izquierda
l210:	defw l210_fin,210		;8095   210
	defb 04dh,058h,0efh,012h,03ah	;8099   MX=1:
	defb 04dh,059h,0efh,012h	;809e   MY=1
	defb 000h
l210_fin:

mensaje_letra:
; Las que quedan
l220:	defw l220_fin,220		;80a3   220
	defb 04dh,04dh,0efh,0ffh,092h,028h,04dh,024h,029h	;80a7   MM=LEN(M$)
	defb 000h
l220_fin:
; No queda ninguna
l230:	defw l230_fin,230		;80b1   230
	defb 08bh,04dh,04dh,0efh,011h,0dah	;80b5   IFMM=0THEN
	defb 08eh	;80bb   RETURN
	defb 000h
l230_fin:
; La primera
l240:	defw l240_fin,240		;80bd   240
	defb 04dh,031h,024h,0efh,0ffh,081h,028h,04dh,024h,02ch,012h,029h	;80c1   M1$=LEFT$(M$,1)
	defb 000h
l240_fin:
; Las seis que no se dibujan como las demas: las tres ordenes, el espacio, la coma y el punto
l245:	defw l245_fin,245		;80ce   245
	defb 047h,058h,0efh,0e5h,028h,022h,030h,031h,032h,020h,0a4h,0a1h,022h,02ch,04dh,031h,024h,029h,03ah	;80d2   GX=INSTR("012 、。",M1$):
	defb 095h,047h,058h,089h,00eh,0fah,000h,02ch,00eh,004h,001h,02ch,00eh,00eh,001h,02ch,00eh,018h,001h,02ch,00eh,022h,001h,02ch	;80e5   ONGXGOTO250,260,270,280,290,290
	defb 00eh,022h,001h	;80fd
	defb 000h
l245_fin:
; Una letra normal
l248:	defw l248_fin,248		;8101   248
	defb 089h,00eh,02ch,001h	;8105   GOTO300
	defb 000h
l248_fin:
; Un 0: borra los tres renglones
l250:	defw l250_fin,250		;810a   250
	defb 0afh,028h,00fh,018h,02ch,00fh,088h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;810e   LINE(24,136)-(231,191),0,BF:
	defb 089h,00eh,054h,001h	;8124   GOTO340
	defb 000h
l250_fin:
; Un 1: al renglon de abajo; desde el tercero, hay que subir el texto
l260:	defw l260_fin,260		;8129   260
	defb 04dh,058h,0efh,012h,03ah	;812d   MX=1:
	defb 04dh,059h,0efh,04dh,059h,0f1h,012h,03ah	;8132   MY=MY+1:
	defb 08bh,04dh,059h,0eeh,014h,0dah	;813a   IFMY>3THEN
	defb 04dh,024h,0efh,0ffh,082h,028h,04dh,024h,02ch,04dh,04dh,0f2h,012h,029h,03ah	;8140   M$=RIGHT$(M$,MM-1):
	defb 089h,00eh,0d6h,001h	;814f   GOTO470
	defb 03ah,0a1h,089h,00eh,054h,001h	;8153   ELSEGOTO340
	defb 000h
l260_fin:
; Un 2: una pausa, que se salta con la barra o el boton
l270:	defw l270_fin,270		;815a   270
	defb 057h,0efh,00fh,03ch,03ah	;815e   W=60:
	defb 08dh,00eh,0f4h,001h,03ah	;8163   GOSUB500:
	defb 089h,00eh,054h,001h	;8168   GOTO340
	defb 000h
l270_fin:
; Un espacio: al principio de un renglon no cuenta
l280:	defw l280_fin,280		;816d   280
	defb 08bh,04dh,058h,0efh,012h,0dah	;8171   IFMX=1THEN
	defb 089h,00eh,054h,001h	;8177   GOTO340
	defb 03ah,0a1h,089h,00eh,04ah,001h	;817b   ELSEGOTO330
	defb 000h
l280_fin:
; Una coma o un punto nunca abren renglon: vuelven al final del anterior
l290:	defw l290_fin,290		;8182   290
	defb 08bh,04dh,058h,0efh,012h,0dah	;8186   IFMX=1THEN
	defb 04dh,058h,0efh,00fh,018h,03ah	;818c   MX=24:
	defb 04dh,059h,0efh,04dh,059h,0f2h,012h	;8192   MY=MY-1
	defb 000h
l290_fin:
; Los dibujos de las letras empiezan en el caracter 64: 32 por fila, de 8 x 16
l300:	defw l300_fin,300		;819a   300
	defb 04dh,043h,0efh,0ffh,095h,028h,04dh,031h,024h,029h,0f2h,00fh,01fh	;819e   MC=ASC(M1$)-31
	defb 000h
l300_fin:
; Columna y fila del dibujo. Las dos primeras filas son los kanji de la escena, puestos en el sitio de las letras latinas
l310:	defw l310_fin,310		;81ac   310
	defb 047h,058h,0efh,04dh,043h,0fbh,00fh,020h,0f2h,012h,03ah	;81b0   GX=MCMOD32-1:
	defb 047h,059h,0efh,04dh,043h,0fch,00fh,020h,0f2h,012h	;81bb   GY=MC\32-1
	defb 000h
l310_fin:
; El resto 0 es la ultima columna de la fila de antes
l315:	defw l315_fin,315		;81c6   315
	defb 08bh,047h,058h,0f0h,011h,0dah	;81ca   IFGX<0THEN
	defb 047h,058h,0efh,00fh,01fh,03ah	;81d0   GX=31:
	defb 047h,059h,0efh,047h,059h,0f2h,012h	;81d6   GY=GY-1
	defb 000h
l315_fin:
; En puntos; en la pantalla hay un punto de aire entre letras y dos entre renglones
l318:	defw l318_fin,318		;81de   318
	defb 047h,058h,0efh,047h,058h,0f3h,019h,03ah	;81e2   GX=GX*8:
	defb 047h,059h,0efh,047h,059h,0f3h,00fh,010h,03ah	;81ea   GY=GY*16:
	defb 058h,032h,0efh,04dh,058h,0f3h,019h,0f1h,04dh,058h,0f1h,00fh,00fh,03ah	;81f3   X2=MX*8+MX+15:
	defb 059h,032h,0efh,04dh,059h,0f3h,00fh,010h,0f1h,00fh,078h,0f1h,028h,04dh,059h,0f2h,012h,029h,0f3h,013h	;8201   Y2=MY*16+120+(MY-1)*2
	defb 000h
l318_fin:
; Copia la letra desde la pagina 0, sin su fondo
l320:	defw l320_fin,320		;8216   320
	defb 0d6h,028h,047h,058h,02ch,047h,059h,029h,0f2h,028h,047h,058h,0f1h,018h,02ch,047h,059h,0f1h,00fh,00fh,029h,02ch,011h,0d9h	;821a   COPY(GX,GY)-(GX+7,GY+15),0TO(X2,Y2),3,TPSET
	defb 028h,058h,032h,02ch,059h,032h,029h,02ch,014h,02ch,054h,0c2h	;8232
	defb 000h
l320_fin:
; A la columna siguiente, y tras la 23, al otro renglon
l330:	defw l330_fin,330		;823f   330
	defb 04dh,058h,0efh,04dh,058h,0f1h,012h,03ah	;8243   MX=MX+1:
	defb 08bh,04dh,058h,0eeh,00fh,017h,0dah	;824b   IFMX>23THEN
	defb 04dh,059h,0efh,04dh,059h,0f1h,012h,03ah	;8252   MY=MY+1:
	defb 04dh,058h,0efh,012h	;825a   MX=1
	defb 000h
l330_fin:
; Tras el tercero, a subir el texto
l335:	defw l335_fin,335		;825f   335
	defb 08bh,04dh,059h,0eeh,014h,0dah	;8263   IFMY>3THEN
	defb 020h,00eh,0d6h,001h	;8269    470
	defb 000h
l335_fin:
; Quita la letra escrita
l340:	defw l340_fin,340		;826e   340
	defb 04dh,024h,0efh,0ffh,082h,028h,04dh,024h,02ch,04dh,04dh,0f2h,012h,029h	;8272   M$=RIGHT$(M$,MM-1)
	defb 000h
l340_fin:
; Mira la que viene
l350:	defw l350_fin,350		;8281   350
	defb 04dh,031h,024h,0efh,0ffh,081h,028h,04dh,024h,02ch,012h,029h	;8285   M1$=LEFT$(M$,1)
	defb 000h
l350_fin:
; El dakuten y el handakuten van encima de la que se acaba de poner
l360:	defw l360_fin,360		;8292   360
	defb 08bh,04dh,031h,024h,0efh,022h,0deh,022h,0f7h,04dh,031h,024h,0efh,022h,0dfh,022h,0dah	;8296   IFM1$="゛"ORM1$="゜"THEN
	defb 089h,00eh,090h,001h	;82a7   GOTO400
	defb 000h
l360_fin:
; Apagada: con ella, la barra cortaria el mensaje
l380:	defw l380_fin,380		;82ac   380
	defb 03ah,08fh,0e6h,049h,046h,053h,054h,052h,049h,047h,028h,04eh,029h,054h,048h,045h,04eh,052h,045h,054h,055h,052h,04eh	;82b0   'IFSTRIG(N)THENRETURN
	defb 000h
l380_fin:
; Otra letra
l390:	defw l390_fin,390		;82c8   390
	defb 089h,020h,00eh,0dch,000h	;82cc   GOTO 220
	defb 000h
l390_fin:
; El signo: su dibujo esta en el juego como una letra mas
l400:	defw l400_fin,400		;82d2   400
	defb 04dh,043h,0efh,0ffh,095h,028h,04dh,031h,024h,029h,0f2h,00fh,01fh	;82d6   MC=ASC(M1$)-31
	defb 000h
l400_fin:
; Vuelve a la columna de la letra anterior
l410:	defw l410_fin,410		;82e4   410
	defb 047h,058h,0efh,04dh,043h,0fbh,00fh,020h,0f2h,012h,03ah	;82e8   GX=MCMOD32-1:
	defb 047h,059h,0efh,04dh,043h,0fch,00fh,020h,0f2h,012h,03ah	;82f3   GY=MC\32-1:
	defb 04dh,058h,0efh,04dh,058h,0f2h,012h,03ah	;82fe   MX=MX-1:
	defb 08bh,04dh,058h,0f0h,012h,0dah	;8306   IFMX<1THEN
	defb 04dh,059h,0efh,04dh,059h,0f2h,012h,03ah	;830c   MY=MY-1:
	defb 04dh,058h,0efh,00fh,017h	;8314   MX=23
	defb 000h
l410_fin:
; La misma cuenta de la ultima columna
l415:	defw l415_fin,415		;831a   415
	defb 08bh,047h,058h,0f0h,011h,0dah	;831e   IFGX<0THEN
	defb 047h,058h,0efh,00fh,01fh,03ah	;8324   GX=31:
	defb 047h,059h,0efh,047h,059h,0f2h,012h	;832a   GY=GY-1
	defb 000h
l415_fin:
; El mismo sitio en puntos
l418:	defw l418_fin,418		;8332   418
	defb 047h,058h,0efh,047h,058h,0f3h,019h,03ah	;8336   GX=GX*8:
	defb 047h,059h,0efh,047h,059h,0f3h,00fh,010h,03ah	;833e   GY=GY*16:
	defb 058h,032h,0efh,04dh,058h,0f3h,019h,0f1h,04dh,058h,0f1h,00fh,00fh,03ah	;8347   X2=MX*8+MX+15:
	defb 059h,032h,0efh,04dh,059h,0f3h,00fh,010h,0f1h,00fh,078h,0f1h,028h,04dh,059h,0f2h,012h,029h,0f3h,013h	;8355   Y2=MY*16+120+(MY-1)*2
	defb 000h
l418_fin:
; Lo mezcla con OR, para no borrar la letra que hay debajo
l420:	defw l420_fin,420		;836a   420
	defb 0d6h,028h,047h,058h,02ch,047h,059h,029h,0f2h,028h,047h,058h,0f1h,018h,02ch,047h,059h,0f1h,00fh,00fh,029h,02ch,011h,0d9h	;836e   COPY(GX,GY)-(GX+7,GY+15),0TO(X2,Y2),3,TOR
	defb 028h,058h,032h,02ch,059h,032h,029h,02ch,014h,02ch,0d9h,052h	;8386
	defb 000h
l420_fin:
; Y sigue donde iba
l430:	defw l430_fin,430		;8393   430
	defb 04dh,058h,0efh,04dh,058h,0f1h,012h,03ah	;8397   MX=MX+1:
	defb 08bh,04dh,058h,0eeh,00fh,017h,0dah	;839f   IFMX>23THEN
	defb 04dh,059h,0efh,04dh,059h,0f1h,012h,03ah	;83a6   MY=MY+1:
	defb 04dh,058h,0efh,012h	;83ae   MX=1
	defb 000h
l430_fin:
; Quita dos: la letra y su signo
l440:	defw l440_fin,440		;83b3   440
	defb 04dh,024h,0efh,0ffh,082h,028h,04dh,024h,02ch,04dh,04dh,0f2h,013h,029h	;83b7   M$=RIGHT$(M$,MM-2)
	defb 000h
l440_fin:
; Tras el tercer renglon, a subir
l450:	defw l450_fin,450		;83c6   450
	defb 08bh,04dh,059h,0eeh,014h,0dah	;83ca   IFMY>3THEN
	defb 020h,00eh,0d6h,001h	;83d0    470
	defb 000h
l450_fin:
; Otra letra
l460:	defw l460_fin,460		;83d5   460
	defb 089h,020h,00eh,0dch,000h	;83d9   GOTO 220
	defb 000h
l460_fin:
; Sube el texto dos puntos, nueve veces: un renglon entero
l470:	defw l470_fin,470		;83df   470
	defb 082h,049h,0efh,011h,0d9h,019h,03ah	;83e3   FORI=0TO8:
	defb 0d6h,028h,00fh,018h,02ch,00fh,08ah,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,014h,0d9h,028h,00fh,018h,02ch,00fh	;83ea   COPY(24,138)-(231,191),3TO(24,136),3
	defb 088h,029h,02ch,014h	;8402
	defb 000h
l470_fin:
; Limpia el ultimo renglon y sigue escribiendo en el
l480:	defw l480_fin,480		;8407   480
	defb 0afh,028h,00fh,018h,02ch,00fh,0bbh,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;840b   LINE(24,187)-(231,191),0,BF:
	defb 083h,03ah	;8421   NEXT:
	defb 04dh,058h,0efh,012h,03ah	;8423   MX=1:
	defb 04dh,059h,0efh,014h,03ah	;8428   MY=3:
	defb 089h,00eh,0dch,000h	;842d   GOTO220
	defb 000h
l480_fin:


; ===== ESPERAR =====

espera_o_boton:
; Espera W vueltas; la barra o el boton la cortan
l500:	defw l500_fin,500		;8432   500
	defb 03ah,08fh,0e6h,020h,057h,041h,049h,054h	;8436   ' WAIT
	defb 000h
l500_fin:
; Mira los dos mandos en cada vuelta
l510:	defw l510_fin,510		;843f   510
	defb 082h,057h,031h,0efh,011h,0d9h,057h,03ah	;8443   FORW1=0TOW:
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;844b   FORI=0TO1:
	defb 08bh,0ffh,0a3h,028h,049h,029h,0f0h,0eeh,011h,0dah	;8452   IFSTRIG(I)<>0THEN
	defb 057h,031h,0efh,057h	;845c   W1=W
	defb 000h
l510_fin:
; W1 llega a W antes de tiempo si se ha pulsado
l520:	defw l520_fin,520		;8461   520
	defb 083h,03ah	;8465   NEXT:
	defb 083h,03ah	;8467   NEXT:
	defb 08eh	;8469   RETURN
	defb 000h
l520_fin:

espera:
; La misma espera, sin poder cortarla
l530:	defw l530_fin,530		;846b   530
	defb 082h,057h,031h,0efh,011h,0d9h,057h,03ah	;846f   FORW1=0TOW:
	defb 083h,03ah	;8477   NEXT:
	defb 08eh	;8479   RETURN
	defb 000h
l530_fin:

nada:
; Aqui viene Control-Stop: se queda como estaba
l590:	defw l590_fin,590		;847b   590
	defb 08eh	;847f   RETURN
	defb 000h
l590_fin:


; ===== LA MUSICA =====

musica:
; Cambia de musica: SN dice cual
l600:	defw l600_fin,600		;8481   600   (nadie salta aqui)
	defb 03ah,08fh,0e6h,020h,053h,04fh,055h,04eh,044h,020h,043h,041h,04ch,04ch	;8485   ' SOUND CALL
	defb 000h
l600_fin:
; Apaga la que suena, espera a que se calle y corta
l610:	defw l610_fin,610		;8494   610   (nadie salta aqui)
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,028h,029h,03ah	;8498   _MGSND(4,&H80,40):
	defb 057h,0efh,01ch,0e8h,003h,03ah	;84a9   W=1000:
	defb 08dh,00eh,012h,002h,03ah	;84af   GOSUB530:
	defb 05fh,043h,04ch,052h,053h,044h	;84b4   _CLRSD
	defb 000h
l610_fin:
; Con 0, silencio
l615:	defw l615_fin,615		;84bb   615   (nadie salta aqui)
	defb 08bh,053h,04eh,0efh,011h,0dah	;84bf   IFSN=0THEN
	defb 08eh	;84c5   RETURN
	defb 000h
l615_fin:
; La nueva
l630:	defw l630_fin,630		;84c7   630   (nadie salta aqui)
	defb 05fh,053h,04fh,055h,054h,028h,053h,04eh,02ch,011h,029h,03ah	;84cb   _SOUT(SN,0):
	defb 08eh	;84d7   RETURN
	defb 000h
l630_fin:


; ===== SI FALLA EL DISCO =====

error_de_disco:
; Cualquier error del BASIC acaba aqui
l800:	defw l800_fin,800		;84d9   800
	defb 03ah,08fh,0e6h,020h,045h,052h,052h,04fh,052h	;84dd   ' ERROR
	defb 000h
l800_fin:
; Enciende la pantalla con sus colores, por si estaba apagada
l805:	defw l805_fin,805		;84e7   805
	defb 0bdh,0efh,08ch,03ah	;84eb   COLOR=RESTORE:
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f7h,00ch,040h,000h	;84ef   VDP(1)=VDP(1)OR&H40
	defb 000h
l805_fin:
; 70: no hay disco en la unidad
l810:	defw l810_fin,810		;84fd   810
	defb 08bh,0e2h,0efh,00fh,046h,0dah	;8501   IFERR=70THEN
	defb 00eh,052h,003h	;8507   850
	defb 000h
l810_fin:
; 53: el fichero no esta
l820:	defw l820_fin,820		;850b   820
	defb 08bh,0e2h,0efh,00fh,035h,0dah	;850f   IFERR=53THEN
	defb 00eh,05ch,003h	;8515   860
	defb 000h
l820_fin:
; 69: no se puede leer
l830:	defw l830_fin,830		;8519   830
	defb 08bh,0e2h,0efh,00fh,045h,0dah	;851d   IFERR=69THEN
	defb 00eh,066h,003h	;8523   870
	defb 000h
l830_fin:
; Con los demas no hay arreglo: que el BASIC lo ensenie y pare
l840:	defw l840_fin,840		;8527   840
	defb 095h,0a6h,089h,00eh,000h,000h	;852b   ONERRORGOTO0
	defb 000h
l840_fin:
; Pide que se meta el disco
l850:	defw l850_fin,850		;8532   850
	defb 04dh,024h,0efh,022h,030h,0c3h,0deh,0a8h,0bdh,0b8h,096h,0deh,020h,0eah,092h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,031h,032h	;8536   M$="0テ゛ィスクか゛ はいっていません。12テ゛ィスクをいれて、キーをおしてくた゛さい。":
	defb 0c3h,0deh,0a8h,0bdh,0b8h,086h,092h,0fah,0e3h,0a4h,0b7h,0b0h,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h,03ah	;854e
	defb 08dh,00eh,0c8h,000h,03ah	;8566   GOSUB200:
	defb 089h,00eh,070h,003h	;856b   GOTO880
	defb 000h
l850_fin:
;     No hay disco. / Mete el disco y pulsa una tecla.
; Dice que ese disco no es
l860:	defw l860_fin,860		;8570   860
	defb 04dh,024h,0efh,022h,030h,0c3h,0deh,0a8h,0bdh,0b8h,096h,0deh,0e1h,096h,0deh,092h,0efh,09dh,0a1h,032h,031h,0c3h,0deh,0a8h	;8574   M$="0テ゛ィスクか゛ちか゛います。21テ゛ィスクをいれて、キーをおしてくた゛さい。":
	defb 0bdh,0b8h,086h,092h,0fah,0e3h,0a4h,0b7h,0b0h,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h,03ah	;858c
	defb 08dh,00eh,0c8h,000h,03ah	;85a1   GOSUB200:
	defb 089h,00eh,070h,003h	;85a6   GOTO880
	defb 000h
l860_fin:
;     Este disco no es. / Mete el disco y pulsa una tecla.
; "El disco esta roto. No hay nada que hacer", y lo repite para siempre
l870:	defw l870_fin,870		;85ab   870
	defb 04dh,024h,0efh,022h,030h,0c3h,0deh,0a8h,0bdh,0b8h,096h,0deh,09ah,0fch,0fah,0e3h,092h,0efh,09dh,021h,021h,031h,0c0h,0deh	;85af   M$="0テ゛ィスクか゛こわれています!!1タ゛メタ゛、コリャ。":
	defb 0d2h,0c0h,0deh,0a4h,0bah,0d8h,0ach,0a1h,022h,03ah	;85c7
	defb 08dh,00eh,0c8h,000h,03ah	;85d1   GOSUB200:
	defb 089h,00eh,066h,003h	;85d6   GOTO870
	defb 000h
l870_fin:
;     El disco esta roto!! / Nada, no hay manera.
; Con la barra, repite la orden que fallo
l880:	defw l880_fin,880		;85db   880
	defb 08bh,0ffh,0a3h,028h,04eh,029h,0dah	;85df   IFSTRIG(N)THEN
	defb 0a7h	;85e6   RESUME
	defb 000h
l880_fin:
; Mientras no se pulse, aqui
l890:	defw l890_fin,890		;85e8   890
	defb 089h,00eh,070h,003h	;85ec   GOTO880
	defb 000h
l890_fin:


; ===== MOVER LA VENTANA =====
; Con el bloqueo de mayusculas puesto, los cursores mueven la ventana de ordenes
l900:	defw l900_fin,900		;85f1   900
	defb 03ah,08fh,0e6h,057h,049h,04eh,044h,04fh,057h	;85f5   'WINDOW
	defb 000h
l900_fin:
; La pinta entera en su sitio
l910:	defw l910_fin,910		;85ff   910
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,05fh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h,028h	;8603   COPY(0,112)-(95,CM*8+127),0TO(CX*8,CY*8),3,TPSET
	defb 043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,02ch,054h,0c2h	;861b
	defb 000h
l910_fin:
; Teclado y mando
l920:	defw l920_fin,920		;862b   920
	defb 057h,0efh,011h,03ah	;862f   W=0:
	defb 057h,031h,0efh,011h,03ah	;8633   W1=0:
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;8638   FORI=0TO1:
	defb 053h,030h,0efh,0ffh,0a2h,028h,049h,029h	;863f   S0=STICK(I)
	defb 000h
l920_fin:
; Al quitar las mayusculas, vuelve al menu
l925:	defw l925_fin,925		;8648   925
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,011h,0dah	;864c   IFPEEK(&HFCAB)=0THEN
	defb 00eh,018h,006h	;8657   1560
	defb 000h
l925_fin:
; Arriba, tambien en diagonal
l930:	defw l930_fin,930		;865b   930
	defb 08bh,053h,030h,0efh,012h,0f7h,053h,030h,0efh,013h,0f7h,053h,030h,0efh,019h,0dah	;865f   IFS0=1ORS0=2ORS0=8THEN
	defb 057h,0efh,0f2h,012h	;866f   W=-1
	defb 000h
l930_fin:
; A la derecha
l940:	defw l940_fin,940		;8674   940
	defb 08bh,053h,030h,0efh,013h,0f7h,053h,030h,0efh,014h,0f7h,053h,030h,0efh,015h,0dah	;8678   IFS0=2ORS0=3ORS0=4THEN
	defb 057h,031h,0efh,012h	;8688   W1=1
	defb 000h
l940_fin:
; Abajo
l950:	defw l950_fin,950		;868d   950
	defb 08bh,053h,030h,0efh,015h,0f7h,053h,030h,0efh,016h,0f7h,053h,030h,0efh,017h,0dah	;8691   IFS0=4ORS0=5ORS0=6THEN
	defb 057h,0efh,012h	;86a1   W=1
	defb 000h
l950_fin:
; A la izquierda
l960:	defw l960_fin,960		;86a5   960
	defb 08bh,053h,030h,0efh,017h,0f7h,053h,030h,0efh,018h,0f7h,053h,030h,0efh,019h,0dah	;86a9   IFS0=6ORS0=7ORS0=8THEN
	defb 057h,031h,0efh,0f2h,012h	;86b9   W1=-1
	defb 000h
l960_fin:
; El otro
l963:	defw l963_fin,963		;86bf   963
	defb 083h	;86c3   NEXT
	defb 000h
l963_fin:
; Nadie la mueve
l965:	defw l965_fin,965		;86c5   965
	defb 08bh,057h,0efh,011h,0f6h,057h,031h,0efh,011h,0dah	;86c9   IFW=0ANDW1=0THEN
	defb 00eh,08eh,003h	;86d3   910
	defb 000h
l965_fin:
; Devuelve el trozo de dibujo que tapaba, guardado en la pagina 0
l970:	defw l970_fin,970		;86d7   970
	defb 0d6h,028h,00fh,060h,02ch,00fh,070h,029h,0f2h,028h,00fh,0bfh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h	;86db   COPY(96,112)-(191,CM*8+127),0TO(CX*8,CY*8),3
	defb 028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h	;86f3
	defb 000h
l970_fin:
; El sitio nuevo
l975:	defw l975_fin,975		;8701   975
	defb 043h,059h,0efh,043h,059h,0f1h,057h,03ah	;8705   CY=CY+W:
	defb 043h,058h,0efh,043h,058h,0f1h,057h,031h	;870d   CX=CX+W1
	defb 000h
l975_fin:
; Sin salirse por la izquierda
l980:	defw l980_fin,980		;8716   980
	defb 08bh,043h,058h,0f0h,011h,0dah	;871a   IFCX<0THEN
	defb 043h,058h,0efh,011h	;8720   CX=0
	defb 000h
l980_fin:
; Ni por la derecha: la ventana mide 12 casillas de las 32
l982:	defw l982_fin,982		;8725   982
	defb 08bh,043h,058h,0eeh,00fh,014h,0dah	;8729   IFCX>20THEN
	defb 043h,058h,0efh,00fh,014h	;8730   CX=20
	defb 000h
l982_fin:
; Ni por abajo
l984:	defw l984_fin,984		;8736   984
	defb 08bh,043h,059h,0eeh,00fh,00eh,0dah	;873a   IFCY>14THEN
	defb 043h,059h,0efh,00fh,00eh	;8741   CY=14
	defb 000h
l984_fin:
; Ni por arriba
l986:	defw l986_fin,986		;8747   986
	defb 08bh,043h,059h,0f0h,011h,0dah	;874b   IFCY<0THEN
	defb 043h,059h,0efh,011h	;8751   CY=0
	defb 000h
l986_fin:
; Guarda el dibujo que va a tapar ahora
l988:	defw l988_fin,988		;8756   988
	defb 0d6h,028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h,019h,0f1h,00fh,05fh,02ch,043h,059h	;875a   COPY(CX*8,CY*8)-(CX*8+95,CY*8+CM*8+15),3TO(96,112),0
	defb 0f3h,019h,0f1h,043h,04dh,0f3h,019h,0f1h,00fh,00fh,029h,02ch,014h,0d9h,028h,00fh,060h,02ch,00fh,070h,029h,02ch,011h	;8772
	defb 000h
l988_fin:
; Y mientras sigan puestas, a mirar otra vez
l990:	defw l990_fin,990		;878a   990
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,011h,0dah	;878e   IFPEEK(&HFCAB)=0THEN
	defb 00eh,018h,006h	;8799   1560
	defb 03ah,0a1h,089h,00eh,08eh,003h	;879c   ELSEGOTO910
	defb 000h
l990_fin:


; ===== CARGAR LO COMUN =====

prepara:
; Su comentario dice "ajustes iniciales"
l1000:	defw l1000_fin,1000		;87a3   1000
	defb 03ah,08fh,0e6h,020h,0bch,0aeh,0b7h,0beh,0afh,0c3h,0b2h	;87a7   ' ショキセッテイ
	defb 000h
l1000_fin:
;     Ajustes iniciales
; El canal 1, para escribir con PRINT sobre la pantalla grafica
l1010:	defw l1010_fin,1010		;87b3   1010
	defb 020h,0b0h,022h,047h,052h,050h,03ah,022h,082h,09ch,0b3h,041h,053h,023h,012h	;87b7    OPEN"GRP:"FOROUTPUTAS#1
	defb 000h
l1010_fin:
; Las letras y el marco de la ventana, descomprimidos en la pagina 0
l1040:	defw l1040_fin,1040		;87c7   1040
	defb 020h,0d2h,050h,041h,047h,045h,02ch,014h,03ah	;87cb    SETPAGE,3:
	defb 09fh,03ah	;87d4   CLS:
	defb 0cfh,022h,041h,053h,043h,043h,02eh,043h,04fh,04dh,022h,02ch,053h,03ah	;87d6   BLOAD"ASCC.COM",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,011h,02ch,011h,029h	;87e4   _BIRON(3,0,0,0)
	defb 000h
l1040_fin:
; Repite un trozo de fondo liso cinco veces en la pagina 0: con el se borran las escenas
l1045:	defw l1045_fin,1045		;87f4   1045
	defb 020h,082h,049h,0efh,011h,0d9h,015h,03ah	;87f8    FORI=0TO4:
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,077h,029h,02ch,011h,0d9h,028h,00fh,0c0h,02ch,049h	;8800   COPY(192,96)-(255,119),0TO(192,I*24+120),0:
	defb 0f3h,00fh,018h,0f1h,00fh,078h,029h,02ch,011h,03ah	;8818
	defb 083h	;8822   NEXT
	defb 000h
l1045_fin:
; Los kanji de la escuela
l1054:	defw l1054_fin,1054		;8824   1054
	defb 020h,0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8828    SETPAGE,3:
	defb 0cfh,022h,073h,06bh,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;8831   BLOAD"sk-f.dat",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh,03ah	;883f   _KORON:
	defb 09fh	;8846   CLS
	defb 000h
l1054_fin:
; Pagina 3 otra vez
l1055:	defw l1055_fin,1055		;8848   1055
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h	;884c   SETPAGE3,3
	defb 000h
l1055_fin:
; Diez opciones y 21 avisos
l1060:	defw l1060_fin,1060		;8855   1060
	defb 086h,043h,04dh,024h,028h,00fh,00ah,029h,02ch,046h,028h,00fh,014h,029h	;8859   DIMCM$(10),F(20)
	defb 000h
l1060_fin:
; Aqui hubo algo
l1070:	defw l1070_fin,1070		;8868   1070
	defb 03ah,08fh,0e6h	;886c   '
	defb 000h
l1070_fin:
; Recoge los avisos que ha dejado ACT2.BAS en la VRAM
l1080:	defw l1080_fin,1080		;8870   1080
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;8874   SETPAGE,0:
	defb 082h,049h,0efh,011h,0d9h,01ah,03ah	;887c   FORI=0TO9:
	defb 046h,028h,049h,029h,0efh,0ffh,098h,028h,00ch,000h,070h,0f1h,049h,029h,03ah	;8883   F(I)=VPEEK(&H7000+I):
	defb 083h,03ah	;8892   NEXT:
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;8894   SETPAGE,3
	defb 000h
l1080_fin:
; Todas las variables nombradas de antemano: el BASIC las encuentra antes
l1120:	defw l1120_fin,1120		;889c   1120
	defb 043h,04dh,0efh,011h,03ah	;88a0   CM=0:
	defb 043h,058h,0efh,012h,03ah	;88a5   CX=1:
	defb 043h,059h,0efh,012h,03ah	;88aa   CY=1:
	defb 053h,043h,0efh,011h,03ah	;88af   SC=0:
	defb 043h,030h,0efh,012h,03ah	;88b4   C0=1:
	defb 043h,031h,0efh,012h,03ah	;88b9   C1=1:
	defb 046h,028h,011h,029h,0efh,016h,03ah	;88be   F(0)=5:
	defb 057h,0efh,011h,03ah	;88c5   W=0:
	defb 057h,031h,0efh,011h,03ah	;88c9   W1=0:
	defb 053h,04eh,0efh,011h,03ah	;88ce   SN=0:
	defb 053h,049h,0efh,011h,03ah	;88d3   SI=0:
	defb 04dh,04dh,0efh,011h,03ah	;88d8   MM=0:
	defb 04dh,043h,0efh,011h	;88dd   MC=0
	defb 000h
l1120_fin:
; Las del texto, igual
l1125:	defw l1125_fin,1125		;88e2   1125
	defb 04dh,058h,0efh,011h,03ah	;88e6   MX=0:
	defb 04dh,059h,0efh,011h,03ah	;88eb   MY=0:
	defb 047h,058h,0efh,011h,03ah	;88f0   GX=0:
	defb 047h,059h,0efh,011h,03ah	;88f5   GY=0:
	defb 058h,032h,0efh,011h,03ah	;88fa   X2=0:
	defb 059h,032h,0efh,011h,03ah	;88ff   Y2=0:
	defb 048h,050h,0efh,016h	;8904   HP=5
	defb 000h
l1125_fin:
; R#8 sin el bit 5: el color 0 vuelve a ser transparente. En los listados VDP(9) es el registro 8
l1130:	defw l1130_fin,1130		;8909   1130
	defb 0c8h,028h,01ah,029h,0efh,0c8h,028h,01ah,029h,0f6h,00ch,0dfh,000h	;890d   VDP(9)=VDP(9)AND&HDF
	defb 000h
l1130_fin:
; Y con el bit 1: sin sprites, que aqui no se usan; el VDP copia mas deprisa
l1140:	defw l1140_fin,1140		;891b   1140
	defb 0c8h,028h,01ah,029h,0efh,0c8h,028h,01ah,029h,0f7h,00ch,002h,000h	;891f   VDP(9)=VDP(9)OR&H2
	defb 000h
l1140_fin:
; A la primera escena
l1150:	defw l1150_fin,1150		;892d   1150
	defb 089h,00eh,064h,000h	;8931   GOTO100
	defb 000h
l1150_fin:


; ===== EL MENU DE ORDENES =====

menu:
; Ensenia CM ordenes, leidas de los DATA que se hayan elegido con RESTORE, y devuelve en SC la escogida
l1500:	defw l1500_fin,1500		;8936   1500
	defb 03ah,08fh,0e6h,020h,043h,04fh,04dh,020h,0c3h,0b2h,0b7h,0deh	;893a   ' COM テイキ゛
	defb 000h
l1500_fin:
;     Definir las ordenes
; Lee los nombres
l1510:	defw l1510_fin,1510		;8947   1510
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;894b   FORI=1TOCM:
	defb 087h,049h,024h,03ah	;8953   READI$:
	defb 043h,04dh,024h,028h,049h,029h,0efh,049h,024h,03ah	;8957   CM$(I)=I$:
	defb 083h	;8961   NEXT
	defb 000h
l1510_fin:
; Se monta en la pagina 0, que no se ve; marcada, la primera
l1520:	defw l1520_fin,1520		;8963   1520
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;8967   SETPAGE,0:
	defb 043h,031h,0efh,012h,03ah	;896f   C1=1:
	defb 043h,030h,0efh,012h	;8974   C0=1
	defb 000h
l1520_fin:
; Un renglon vacio de ventana por cada orden
l1530:	defw l1530_fin,1530		;8979   1530
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;897d   FORI=1TOCM:
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,0d9h,028h,011h,02ch,049h,0f3h,019h	;8985   COPY(0,96)-(95,103),0TO(0,I*8+112),0:
	defb 0f1h,00fh,070h,029h,02ch,011h,03ah	;899d
	defb 083h	;89a4   NEXT
	defb 000h
l1530_fin:
; Y el borde de abajo
l1535:	defw l1535_fin,1535		;89a6   1535
	defb 0d6h,028h,011h,02ch,00fh,068h,029h,0f2h,028h,00fh,05fh,02ch,00fh,06fh,029h,02ch,011h,0d9h,028h,011h,02ch,043h,04dh,0f3h	;89aa   COPY(0,104)-(95,111),0TO(0,CM*8+120),0
	defb 019h,0f1h,00fh,078h,029h,02ch,011h	;89c2
	defb 000h
l1535_fin:
; Los nombres, con las letras del propio ordenador
l1540:	defw l1540_fin,1540		;89ca   1540
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;89ce   FORI=1TOCM:
	defb 0c2h,028h,019h,02ch,049h,0f3h,019h,0f1h,00fh,070h,029h,03ah	;89d6   PSET(8,I*8+112):
	defb 091h,023h,012h,02ch,043h,04dh,024h,028h,049h,029h,03ah	;89e2   PRINT#1,CM$(I):
	defb 083h,03ah	;89ed   NEXT:
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;89ef   SETPAGE,3
	defb 000h
l1540_fin:
; Guarda lo que la ventana va a tapar
l1550:	defw l1550_fin,1550		;89f7   1550
	defb 0d6h,028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h,019h,0f1h,00fh,05fh,02ch,043h,059h	;89fb   COPY(CX*8,CY*8)-(CX*8+95,CY*8+CM*8+15),3TO(96,112),0
	defb 0f3h,019h,0f1h,043h,04dh,0f3h,019h,0f1h,00fh,00fh,029h,02ch,014h,0d9h,028h,00fh,060h,02ch,00fh,070h,029h,02ch,011h	;8a13
	defb 000h
l1550_fin:
; Y la pone encima
l1560:	defw l1560_fin,1560		;8a2b   1560
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,05fh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h,028h	;8a2f   COPY(0,112)-(95,CM*8+127),0TO(CX*8,CY*8),3,TPSET
	defb 043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,02ch,054h,0c2h	;8a47
	defb 000h
l1560_fin:
; Marca la orden cambiando sus colores con XOR
l1570:	defw l1570_fin,1570		;8a57   1570
	defb 0afh,028h,043h,058h,0f3h,019h,0f1h,019h,02ch,043h,059h,0f3h,019h,0f1h,043h,031h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h	;8a5b   LINE(CX*8+8,CY*8+C1*8)-(CX*8+87,CY*8+C1*8+7),5,BF,XOR
	defb 019h,0f1h,00fh,057h,02ch,043h,059h,0f3h,019h,0f1h,043h,031h,0f3h,019h,0f1h,018h,029h,02ch,016h,02ch,042h,046h,02ch,0f8h	;8a73
	defb 000h
l1570_fin:
; Con las mayusculas puestas, a mover la ventana
l1575:	defw l1575_fin,1575		;8a8c   1575
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,012h,0dah	;8a90   IFPEEK(&HFCAB)=1THEN
	defb 00eh,084h,003h	;8a9b   900
	defb 000h
l1575_fin:
; Primero el teclado
l1580:	defw l1580_fin,1580		;8a9f   1580
	defb 043h,030h,0efh,043h,031h,03ah	;8aa3   C0=C1:
	defb 049h,0efh,011h	;8aa9   I=0
	defb 000h
l1580_fin:
; Cursores o palanca
l1582:	defw l1582_fin,1582		;8aad   1582
	defb 053h,030h,0efh,0ffh,0a2h,028h,049h,029h	;8ab1   S0=STICK(I)
	defb 000h
l1582_fin:
; Las mayusculas, otra vez
l1585:	defw l1585_fin,1585		;8aba   1585
	defb 08bh,020h,0ffh,097h,028h,00ch,0abh,0fch,029h,0f0h,0eeh,011h,0dah	;8abe   IF PEEK(&HFCAB)<>0THEN
	defb 00eh,084h,003h	;8acb   900
	defb 000h
l1585_fin:
; Arriba
l1590:	defw l1590_fin,1590		;8acf   1590
	defb 08bh,053h,030h,0efh,012h,0dah	;8ad3   IFS0=1THEN
	defb 043h,031h,0efh,043h,031h,0f2h,012h,03ah	;8ad9   C1=C1-1:
	defb 089h,00eh,05eh,006h	;8ae1   GOTO1630
	defb 000h
l1590_fin:
; Abajo
l1600:	defw l1600_fin,1600		;8ae6   1600
	defb 08bh,053h,030h,0efh,016h,0dah	;8aea   IFS0=5THEN
	defb 043h,031h,0efh,043h,031h,0f1h,012h,03ah	;8af0   C1=C1+1:
	defb 089h,00eh,05eh,006h	;8af8   GOTO1630
	defb 000h
l1600_fin:
; La barra o el boton eligen
l1610:	defw l1610_fin,1610		;8afd   1610
	defb 08bh,0ffh,0a3h,028h,049h,029h,0dah	;8b01   IFSTRIG(I)THEN
	defb 053h,043h,0efh,043h,031h,03ah	;8b08   SC=C1:
	defb 089h,00eh,086h,006h	;8b0e   GOTO1670
	defb 000h
l1610_fin:
; Y luego el mando
l1615:	defw l1615_fin,1615		;8b13   1615
	defb 049h,0efh,049h,0f1h,012h,03ah	;8b17   I=I+1:
	defb 08bh,049h,0eeh,012h,0dah	;8b1d   IFI>1THEN
	defb 00eh,02ch,006h	;8b22   1580
	defb 000h
l1615_fin:
; Sigue mirando
l1620:	defw l1620_fin,1620		;8b26   1620
	defb 089h,00eh,02eh,006h	;8b2a   GOTO1582
	defb 000h
l1620_fin:
; De la primera hacia arriba se pasa a la ultima
l1630:	defw l1630_fin,1630		;8b2f   1630
	defb 08bh,043h,031h,0f0h,012h,0dah	;8b33   IFC1<1THEN
	defb 043h,031h,0efh,043h,04dh	;8b39   C1=CM
	defb 000h
l1630_fin:
; Y al reves
l1640:	defw l1640_fin,1640		;8b3f   1640
	defb 08bh,043h,031h,0eeh,043h,04dh,0dah	;8b43   IFC1>CMTHEN
	defb 043h,031h,0efh,012h	;8b4a   C1=1
	defb 000h
l1640_fin:
; Desmarca la de antes: el mismo XOR la deja como estaba
l1650:	defw l1650_fin,1650		;8b4f   1650
	defb 0afh,028h,043h,058h,0f3h,019h,0f1h,019h,02ch,043h,059h,0f3h,019h,0f1h,043h,030h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h	;8b53   LINE(CX*8+8,CY*8+C0*8)-(CX*8+87,CY*8+C0*8+7),5,BF,XOR
	defb 019h,0f1h,00fh,057h,02ch,043h,059h,0f3h,019h,0f1h,043h,030h,0f3h,019h,0f1h,018h,029h,02ch,016h,02ch,042h,046h,02ch,0f8h	;8b6b
	defb 000h
l1650_fin:
; Y marca la nueva
l1660:	defw l1660_fin,1660		;8b84   1660
	defb 089h,00eh,022h,006h	;8b88   GOTO1570
	defb 000h
l1660_fin:
; Elegida: devuelve el dibujo de debajo
l1670:	defw l1670_fin,1670		;8b8d   1670
	defb 0d6h,028h,00fh,060h,02ch,00fh,070h,029h,0f2h,028h,00fh,0bfh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h	;8b91   COPY(96,112)-(191,CM*8+127),0TO(CX*8,CY*8),3:
	defb 028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,03ah	;8ba9
	defb 08eh	;8bb7   RETURN
	defb 000h
l1670_fin:


; ===== BORRAR Y APAGAR =====

borra_escena:
; Quita la escena de izquierda a derecha, con un barrido
l2000:	defw l2000_fin,2000		;8bb9   2000
	defb 03ah,08fh,0e6h,020h,043h,04ch,053h	;8bbd   ' CLS
	defb 000h
l2000_fin:
; De 8 en 8 puntos
l2010:	defw l2010_fin,2010		;8bc5   2010
	defb 082h,049h,0efh,011h,0d9h,00fh,01eh	;8bc9   FORI=0TO30
	defb 000h
l2010_fin:
; Un bloque de fondo liso cada vez
l2020:	defw l2020_fin,2020		;8bd1   2020
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,011h,0d9h,028h,049h,0f3h,019h,02ch	;8bd5   COPY(192,96)-(255,207),0TO(I*8,16),3,TPSET
	defb 00fh,010h,029h,02ch,014h,02ch,054h,0c2h	;8bed
	defb 000h
l2020_fin:
; Hasta el borde
l2030:	defw l2030_fin,2030		;8bf6   2030
	defb 083h,03ah	;8bfa   NEXT:
	defb 08eh	;8bfc   RETURN
	defb 000h
l2030_fin:

borra_escena_ya:
; Quita la escena de golpe
l2040:	defw l2040_fin,2040		;8bfe   2040
	defb 0afh,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,00fh,07fh,029h,02ch,011h,02ch,042h,046h,03ah	;8c02   LINE(16,16)-(239,127),0,BF:
	defb 08eh	;8c18   RETURN
	defb 000h
l2040_fin:

borra_texto:
; Limpia los tres renglones
l2050:	defw l2050_fin,2050		;8c1a   2050
	defb 0afh,028h,00fh,018h,02ch,00fh,088h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;8c1e   LINE(24,136)-(231,191),0,BF:
	defb 08eh	;8c34   RETURN
	defb 000h
l2050_fin:

enciende_pantalla:
; Un ratito y enciende la pantalla
l2100:	defw l2100_fin,2100		;8c36   2100
	defb 057h,0efh,00fh,0c8h,03ah	;8c3a   W=200:
	defb 08dh,00eh,012h,002h,03ah	;8c3f   GOSUB530:
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f7h,00ch,040h,000h,03ah	;8c44   VDP(1)=VDP(1)OR&H40:
	defb 08eh	;8c52   RETURN
	defb 000h
l2100_fin:

apaga_pantalla:
; La apaga: asi no se ve como se dibuja la siguiente
l2110:	defw l2110_fin,2110		;8c54   2110
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f6h,00ch,0bfh,000h,03ah	;8c58   VDP(1)=VDP(1)AND&HBF:
	defb 08eh	;8c66   RETURN
	defb 000h
l2110_fin:


; ===== LOS COLORES =====
; Los juegos de colores, 32 bytes cada uno, que se leyeron del disco
l2200:	defw l2200_fin,2200		;8c68   2200   (nadie salta aqui)
	defb 03ah,08fh,0e6h,050h,04ch,045h,054h	;8c6c   'PLET
	defb 000h
l2200_fin:

colores_1:
; Pone el primero donde los busca el BASIC, en 0x7680 de la VRAM, y COLOR=RESTORE los manda al VDP
l2210:	defw l2210_fin,2210		;8c74   2210
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8c78   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,000h,0d6h,0f1h,049h,029h,03ah	;8c80   VPOKE&H7680+I,PEEK(&HD600+I):
	defb 083h,03ah	;8c91   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8c93   COLOR=RESTORE:
	defb 08eh	;8c97   RETURN
	defb 000h
l2210_fin:

colores_2:
; El segundo: casi toda la aventura
l2220:	defw l2220_fin,2220		;8c99   2220
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8c9d   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,020h,0d6h,0f1h,049h,029h,03ah	;8ca5   VPOKE&H7680+I,PEEK(&HD620+I):
	defb 083h,03ah	;8cb6   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8cb8   COLOR=RESTORE:
	defb 08eh	;8cbc   RETURN
	defb 000h
l2220_fin:

colores_3:
; El tercero
l2230:	defw l2230_fin,2230		;8cbe   2230   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8cc2   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,040h,0d6h,0f1h,049h,029h,03ah	;8cca   VPOKE&H7680+I,PEEK(&HD640+I):
	defb 083h,03ah	;8cdb   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8cdd   COLOR=RESTORE:
	defb 08eh	;8ce1   RETURN
	defb 000h
l2230_fin:

colores_4:
; El cuarto
l2240:	defw l2240_fin,2240		;8ce3   2240   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8ce7   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,060h,0d6h,0f1h,049h,029h,03ah	;8cef   VPOKE&H7680+I,PEEK(&HD660+I):
	defb 083h,03ah	;8d00   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d02   COLOR=RESTORE:
	defb 08eh	;8d06   RETURN
	defb 000h
l2240_fin:

colores_5:
; El quinto
l2250:	defw l2250_fin,2250		;8d08   2250   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d0c   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,080h,0d6h,0f1h,049h,029h,03ah	;8d14   VPOKE&H7680+I,PEEK(&HD680+I):
	defb 083h,03ah	;8d25   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d27   COLOR=RESTORE:
	defb 08eh	;8d2b   RETURN
	defb 000h
l2250_fin:

colores_6:
; El sexto
l2260:	defw l2260_fin,2260		;8d2d   2260   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d31   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0a0h,0d6h,0f1h,049h,029h,03ah	;8d39   VPOKE&H7680+I,PEEK(&HD6A0+I):
	defb 083h,03ah	;8d4a   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d4c   COLOR=RESTORE:
	defb 08eh	;8d50   RETURN
	defb 000h
l2260_fin:

colores_7:
; El septimo
l2270:	defw l2270_fin,2270		;8d52   2270   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d56   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0c0h,0d6h,0f1h,049h,029h,03ah	;8d5e   VPOKE&H7680+I,PEEK(&HD6C0+I):
	defb 083h,03ah	;8d6f   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d71   COLOR=RESTORE:
	defb 08eh	;8d75   RETURN
	defb 000h
l2270_fin:

colores_8:
; El octavo
l2280:	defw l2280_fin,2280		;8d77   2280   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d7b   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0e0h,0d6h,0f1h,049h,029h,03ah	;8d83   VPOKE&H7680+I,PEEK(&HD6E0+I):
	defb 083h,03ah	;8d94   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d96   COLOR=RESTORE:
	defb 08eh	;8d9a   RETURN
	defb 000h
l2280_fin:


; ===== LA BIBLIOTECA, ANTES =====

sala:
; F(15), si ha visto el libro; F(16), si lo ha cogido
l5000:	defw l5000_fin,5000		;8d9c   5000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;8da0   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;8da8   F(16)=0:
	defb 046h,028h,00fh,011h,029h,0efh,011h,03ah	;8db0   F(17)=0:
	defb 046h,028h,011h,029h,0efh,014h,03ah	;8db8   F(0)=3:
	defb 03ah,08fh,0e6h,023h,064h,06fh,067h	;8dbf   '#dog
	defb 000h
l5000_fin:
; Los dibujos de la biblioteca
l5010:	defw l5010_fin,5010		;8dc7   5010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8dcb   SETPAGE,3:
	defb 09fh,03ah	;8dd3   CLS:
	defb 0cfh,022h,061h,032h,02dh,036h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;8dd5   BLOAD"a2-6.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;8de3   _BIRON(3,0,2,0):
	defb 09fh	;8df3   CLS
	defb 000h
l5010_fin:
; La sala
l5040:	defw l5040_fin,5040		;8df5   5040
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;8df9   SETPAGE3,3:
	defb 09fh,03ah	;8e02   CLS:
	defb 08dh,00eh,082h,014h,03ah	;8e04   GOSUB5250:
	defb 08dh,00eh,0ach,008h,03ah	;8e09   GOSUB2220:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;8e0e   _FO(-1,1)
	defb 000h
l5040_fin:
; La enciende
l5050:	defw l5050_fin,5050		;8e18   5050
	defb 08dh,00eh,034h,008h,03ah	;8e1c   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;8e21   _FI(-1,10)
	defb 000h
l5050_fin:

sala_menu:
; Tres ordenes
l5060:	defw l5060_fin,5060		;8e2c   5060
	defb 020h,08dh,00eh,002h,008h,03ah	;8e30    GOSUB2050:
	defb 043h,04dh,0efh,014h	;8e36   CM=3
	defb 000h
l5060_fin:
; Lee los nombres
l5070:	defw l5070_fin,5070		;8e3b   5070
	defb 020h,08ch,00eh,0d8h,013h,03ah	;8e3f    RESTORE5080:
	defb 08dh,00eh,0dch,005h,03ah	;8e45   GOSUB1500:
	defb 089h,00eh,0e2h,013h	;8e4a   GOTO5090
	defb 000h
l5070_fin:
; Mirar, coger, salir
l5080:	defw l5080_fin,5080		;8e4f   5080
	defb 084h,020h,0f0h,0f9h,02ch,0e4h,0f9h,02ch,0e3h,0deh,0f9h	;8e53   DATA みる,とる,て゛る
	defb 000h
l5080_fin:
; A donde llevan
l5090:	defw l5090_fin,5090		;8e5f   5090
	defb 095h,053h,043h,089h,00eh,0ech,013h,02ch,00eh,050h,014h,02ch,00eh,064h,014h	;8e63   ONSCGOTO5100,5200,5220
	defb 000h
l5090_fin:
; Mirar
l5100:	defw l5100_fin,5100		;8e73   5100
	defb 03ah,08fh,0e6h	;8e77   '
	defb 000h
l5100_fin:
; El libro se ofrece si se ha cogido
l5110:	defw l5110_fin,5110		;8e7b   5110
	defb 020h,08bh,046h,028h,00fh,010h,029h,0efh,012h,0dah	;8e7f    IFF(16)=1THEN
	defb 043h,04dh,0efh,014h	;8e89   CM=3
	defb 03ah,0a1h,043h,04dh,0efh,013h	;8e8d   ELSECM=2
	defb 000h
l5110_fin:
; Lee los nombres
l5120:	defw l5120_fin,5120		;8e94   5120
	defb 020h,08ch,00eh,00ah,014h,03ah	;8e98    RESTORE5130:
	defb 08dh,00eh,0dch,005h,03ah	;8e9e   GOSUB1500:
	defb 089h,00eh,014h,014h	;8ea3   GOTO5140
	defb 000h
l5120_fin:
; Alrededor, la estanteria, el libro
l5130:	defw l5130_fin,5130		;8ea8   5130
	defb 084h,020h,091h,0e0h,0f8h,02ch,0eeh,0fdh,0e0h,0deh,0e5h,02ch,0eeh,0fdh	;8eac   DATA あたり,ほんた゛な,ほん
	defb 000h
l5130_fin:
;     Alrededor
;     La estanteria
; A donde llevan
l5140:	defw l5140_fin,5140		;8ebb   5140
	defb 095h,053h,043h,089h,00eh,01eh,014h,02ch,00eh,028h,014h,02ch,00eh,046h,014h	;8ebf   ONSCGOTO5150,5160,5190
	defb 000h
l5140_fin:
; Muchos libros, para ser un colegio
l5150:	defw l5150_fin,5150		;8ecf   5150
	defb 04dh,024h,0efh,022h,030h,0e0h,098h,09bh,0fdh,0e9h,055h,096h,0deh,091h,0f9h,0a1h,031h,032h,04eh,04fh,050h,0e9h,020h,056h	;8ed3   M$="0たくさんのUか゛ある。12NOPの VWXとしては そ゛うWか゛ YZしている。":
	defb 057h,058h,0e4h,09ch,0e3h,0eah,020h,09fh,0deh,093h,057h,096h,0deh,020h,059h,05ah,09ch,0e3h,092h,0f9h,0a1h,022h,03ah	;8eeb
	defb 08dh,00eh,0c8h,000h,03ah	;8f02   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8f07   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;8f0c   GOSUB500:
	defb 089h,00eh,0c4h,013h	;8f11   GOTO5060
	defb 000h
l5150_fin:
;     Hay muchos libros. / Para ser la biblioteca de un colegio, esta muy bien surtida.
; La estanteria
l5160:	defw l5160_fin,5160		;8f16   5160
	defb 04dh,024h,0efh,022h,030h,055h,05bh,086h,020h,05ch,0e0h,0a1h,022h,03ah	;8f1a   M$="0U[を \た。":
	defb 08dh,00eh,0c8h,000h,03ah	;8f28   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8f2d   W=200:
	defb 08dh,00eh,0f4h,001h	;8f32   GOSUB500
	defb 000h
l5160_fin:
;     Mire la estanteria.
; "La leyenda del samurai" llama la atencion. F(15) a 1
l5180:	defw l5180_fin,5180		;8f37   5180
	defb 08dh,00eh,08ch,014h,03ah	;8f3b   GOSUB5260:
	defb 04dh,024h,0efh,022h,030h,083h,05dh,05eh,05fh,084h,020h,0e4h,092h,093h,055h,096h,0deh,020h,060h,0e6h,0e2h,098h,0a1h,022h	;8f40   M$="0♦]^_○ というUか゛ `につく。":
	defb 03ah	;8f58
	defb 08dh,00eh,0c8h,000h,03ah	;8f59   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8f5e   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;8f63   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;8f68   F(15)=1:
	defb 089h,00eh,0c4h,013h	;8f70   GOTO5060
	defb 000h
l5180_fin:
;     Me llama la atencion un libro: "La leyenda del samurai".
; Lo abre, y esta todo en blanco. Llegan ellos
l5190:	defw l5190_fin,5190		;8f75   5190
	defb 04dh,024h,0efh,022h,030h,055h,086h,020h,0cah,0dfh,0d7h,0cah,0dfh,0d7h,0e4h,020h,0f2h,098h,08fh,0e3h,05ch,0e0h,0a1h,032h	;8f79   M$="0Uを ハ゜ラハ゜ラと めくって\た。21「なんた゛♣2せ゛んふ゛ まっeし゛ゃないか♠」":
	defb 031h,0a2h,0e5h,0fdh,0e0h,0deh,082h,032h,09eh,0deh,0fdh,0ech,0deh,020h,0efh,08fh,065h,09ch,0deh,08ch,0e5h,092h,096h,080h	;8f91
	defb 0a3h,022h,03ah	;8fa9
	defb 08dh,00eh,0c8h,000h,03ah	;8fac   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8fb1   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;8fb6   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;8fbb   GOSUB2050:
	defb 08dh,00eh,0d0h,007h,03ah	;8fc0   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;8fc5   GOSUB2110:
	defb 089h,00eh,070h,017h	;8fca   GOTO6000
	defb 000h
l5190_fin:
;     Hojee el libro. / "Y esto? Si esta todo en blanco!"
; Lo coge. F(16) a 1
l5200:	defw l5200_fin,5200		;8fcf   5200
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,012h,0dah	;8fd3   IFF(15)=1THEN
	defb 04dh,024h,0efh,022h,030h,083h,05dh,05eh,05fh,084h,086h,020h,0e4h,08fh,0e0h,0a1h,022h,03ah	;8fdc   M$="0♦]^_○を とった。":
	defb 08dh,00eh,0c8h,000h,03ah	;8fee   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8ff3   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;8ff8   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,012h,03ah	;8ffd   F(16)=1:
	defb 089h,00eh,0c4h,013h	;9005   GOTO5060
	defb 000h
l5200_fin:
;     Cogi "La leyenda del samurai".
; Aun no ha visto ninguno
l5210:	defw l5210_fin,5210		;900a   5210
	defb 04dh,024h,0efh,022h,030h,0e4h,0deh,0e9h,055h,086h,020h,05ch,0f6h,093h,096h,082h,022h,03ah	;900e   M$="0と゛のUを \ようか♣":
	defb 08dh,00eh,0c8h,000h,03ah	;9020   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9025   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;902a   GOSUB500:
	defb 089h,00eh,0c4h,013h	;902f   GOTO5060
	defb 000h
l5210_fin:
;     Que libro miro?
; No le deja salir sin mirar el libro
l5220:	defw l5220_fin,5220		;9034   5220
	defb 04dh,024h,0efh,022h,030h,092h,0f4h,0a4h,032h,0f3h,093h,09dh,09ah,09ch,0a4h,09ch,0f7h,0edh,0deh,0e3h,0f0h,0f6h,093h,0a5h	;9038   M$="0いや、2もうすこし、しらへ゛てみよう・・・":
	defb 0a5h,0a5h,022h,03ah	;9050
	defb 08dh,00eh,0c8h,000h,03ah	;9054   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9059   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;905e   GOSUB500:
	defb 089h,00eh,0c4h,013h	;9063   GOTO5060
	defb 000h
l5220_fin:
;     No, voy a buscar un poco mas...
; Sus dibujos
l5240:	defw l5240_fin,5240		;9068   5240   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;906c   '#a
	defb 000h
l5240_fin:

sala_dibuja:
; La sala
l5250:	defw l5250_fin,5250		;9072   5250
	defb 0d6h,028h,00fh,040h,02ch,011h,029h,0f2h,028h,00fh,087h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh,020h	;9076   COPY(64,0)-(135,63),2TO(32,32),3:
	defb 029h,02ch,014h,03ah	;908e
	defb 08eh	;9092   RETURN
	defb 000h
l5250_fin:

sala_libro:
; El lomo del libro
l5260:	defw l5260_fin,5260		;9094   5260
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,01fh,02ch,00fh,067h,029h,02ch,013h,0d9h,028h,00fh,080h,02ch,00fh,030h	;9098   COPY(0,64)-(31,103),2TO(128,48),3:
	defb 029h,02ch,014h,03ah	;90b0
	defb 08eh	;90b4   RETURN
	defb 000h
l5260_fin:


; ===== LOS DOS DE LA BIBLIOTECA =====

dos:
; F(15), cuanto se ha hablado; F(16), si ya les ha visto lo que llevan dentro
l6000:	defw l6000_fin,6000		;90b6   6000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;90ba   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;90c2   F(16)=0:
	defb 046h,028h,00fh,011h,029h,0efh,011h,03ah	;90ca   F(17)=0:
	defb 03ah,08fh,0e6h,023h	;90d2   '#
	defb 000h
l6000_fin:
; Los kanji de esta escena
l6010:	defw l6010_fin,6010		;90d7   6010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;90db   SETPAGE,3:
	defb 09fh,03ah	;90e3   CLS:
	defb 0cfh,022h,06bh,07ah,02dh,066h,02eh,064h,061h,074h,022h,02ch,053h,03ah	;90e5   BLOAD"kz-f.dat",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh,03ah	;90f3   _KORON:
	defb 09fh	;90fa   CLS
	defb 000h
l6010_fin:
; El con el libro
l6040:	defw l6040_fin,6040		;90fc   6040
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;9100   SETPAGE3,3:
	defb 09fh,03ah	;9109   CLS:
	defb 08dh,00eh,0ach,008h,03ah	;910b   GOSUB2220:
	defb 08dh,00eh,06eh,019h,03ah	;9110   GOSUB6510:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;9115   _FO(-1,1)
	defb 000h
l6040_fin:
; Una sombra a cada lado: aparecen
l6050:	defw l6050_fin,6050		;911f   6050
	defb 08dh,00eh,034h,008h,03ah	;9123   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;9128   _FI(-1,10):
	defb 057h,0efh,00fh,064h,03ah	;9133   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;9138   GOSUB500:
	defb 08dh,00eh,078h,019h,03ah	;913d   GOSUB6520:
	defb 08dh,00eh,0d0h,007h,03ah	;9142   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;9147   GOSUB2110:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;914c   _FO(-1,1)
	defb 000h
l6050_fin:
; Los dos en grande, con su musica
l6055:	defw l6055_fin,6055		;9156   6055
	defb 08dh,00eh,0a0h,019h,03ah	;915a   GOSUB6560:
	defb 08dh,00eh,0aah,019h,03ah	;915f   GOSUB6570:
	defb 08dh,00eh,034h,008h,03ah	;9164   GOSUB2100:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,006h,000h,029h,03ah	;9169   _SOUT(&H6):
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h	;9174   _FI(-1,10)
	defb 000h
l6055_fin:

dos_menu:
; Concentrarse se ofrece despues de hablar
l6060:	defw l6060_fin,6060		;917f   6060
	defb 020h,08dh,00eh,002h,008h,03ah	;9183    GOSUB2050:
	defb 08bh,046h,028h,00fh,00fh,029h,0eeh,011h,0dah	;9189   IFF(15)>0THEN
	defb 043h,04dh,0efh,014h	;9192   CM=3
	defb 03ah,0a1h,043h,04dh,0efh,013h	;9196   ELSECM=2
	defb 000h
l6060_fin:
; Lee los nombres
l6070:	defw l6070_fin,6070		;919d   6070
	defb 020h,08ch,00eh,0c0h,017h,03ah	;91a1    RESTORE6080:
	defb 08dh,00eh,0dch,005h,03ah	;91a7   GOSUB1500:
	defb 089h,00eh,0cah,017h	;91ac   GOTO6090
	defb 000h
l6070_fin:
; Hablar, moverse, concentrarse
l6080:	defw l6080_fin,6080		;91b1   6080
	defb 084h,020h,0eah,0e5h,09dh,02ch,092h,0e4h,0deh,093h,02ch,097h,086h,09ch,08dh,093h,0e1h,08dh,093h	;91b5   DATA はなす,いと゛う,きをしゅうちゅう
	defb 000h
l6080_fin:
;     Hablar
;     Irse
;     Concentrarse
; A donde llevan
l6090:	defw l6090_fin,6090		;91c9   6090
	defb 095h,053h,043h,089h,00eh,0d4h,017h,02ch,00eh,0fch,017h,02ch,00eh,006h,018h	;91cd   ONSCGOTO6100,6140,6150
	defb 000h
l6090_fin:
; Hablar: cambia si ya se les ha visto de verdad
l6100:	defw l6100_fin,6100		;91dd   6100
	defb 08bh,046h,028h,00fh,010h,029h,0efh,012h,0dah	;91e1   IFF(16)=1THEN
	defb 00eh,024h,018h	;91ea   6180
	defb 000h
l6100_fin:
; La segunda vez, el pregunta
l6110:	defw l6110_fin,6110		;91ee   6110
	defb 095h,046h,028h,00fh,00fh,029h,089h,00eh,0f2h,017h	;91f2   ONF(15)GOTO6130
	defb 000h
l6110_fin:
; "Dicen que gritaste que habias visto un samurai"
l6120:	defw l6120_fin,6120		;91fd   6120
	defb 04dh,024h,0efh,022h,030h,083h,0bbh,0d1h,0d7h,0b2h,086h,020h,04ah,0e0h,0e4h,096h,092h,08fh,0e3h,0a4h,0fch,0f2h,092h,0e0h	;9201   M$="0♦サムライを Jたとかいって、わめいたんた゛ってな○":
	defb 0fdh,0e0h,0deh,08fh,0e3h,0e5h,084h,022h,03ah	;9219
	defb 08dh,00eh,0c8h,000h,03ah	;9222   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9227   W=200:
	defb 08dh,00eh,0f4h,001h	;922c   GOSUB500
	defb 000h
l6120_fin:
;     "Dicen que gritaste que habias visto un samurai."
; "Y mataste a mi amigo, Death Hopper." Habla ella: se le mueve la boca. F(15) a 1
l6125:	defw l6125_fin,6125		;9231   6125
	defb 08dh,00eh,0b4h,019h,03ah	;9235   GOSUB6580:
	defb 04dh,024h,0efh,022h,030h,083h,09fh,09ch,0e3h,0a4h,0fch,0e0h,09ch,0e9h,04eh,04fh,0a4h,0c3h,0deh,0bdh,0a5h,0ceh,0afh,0cah	;923a   M$="0♦そして、わたしのNO、テ゛ス・ホッハ゜ーを ころしてくれた・・・○":
	defb 0dfh,0b0h,086h,020h,09ah,0fbh,09ch,0e3h,098h,0fah,0e0h,0a5h,0a5h,0a5h,084h,022h,03ah	;9252
	defb 08dh,00eh,0c8h,000h,03ah	;9263   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9268   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;926d   GOSUB500:
	defb 08dh,00eh,0aah,019h,03ah	;9272   GOSUB6570:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;9277   F(15)=1:
	defb 089h,00eh,0ach,017h	;927f   GOTO6060
	defb 000h
l6125_fin:
;     "Y mataste a mi amigo, Death Hopper..."
; "Quienes sois?"
l6130:	defw l6130_fin,6130		;9284   6130
	defb 04dh,024h,0efh,022h,030h,0a2h,0e0h,0deh,0fah,0e0h,0deh,0f6h,0a4h,032h,095h,0efh,094h,0f7h,0eah,082h,0a3h,022h,03ah	;9288   M$="0「た゛れた゛よ、2おまえらは♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;929f   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;92a4   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;92a9   GOSUB500:
	defb 089h,00eh,0ach,017h	;92ae   GOTO6060
	defb 000h
l6130_fin:
;     "Quienes sois vosotros?"
; Moverse: no le dejan irse
l6140:	defw l6140_fin,6140		;92b3   6140
	defb 04dh,024h,0efh,022h,030h,083h,0cch,0afh,0a4h,032h,0e6h,099h,0deh,0f9h,0e9h,096h,082h,032h,09fh,093h,0eah,09bh,09eh,0e7h	;92b7   M$="0♦フッ、2にけ゛るのか♣2そうはさせぬわ♠○":
	defb 0fch,080h,084h,022h,03ah	;92cf
	defb 08dh,00eh,0c8h,000h,03ah	;92d4   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;92d9   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;92de   GOSUB500:
	defb 089h,00eh,0ach,017h	;92e3   GOTO6060
	defb 000h
l6140_fin:
;     "Ja, huyes? De eso nada!"
; Concentrarse otra vez: "Quienes son estos?"
l6150:	defw l6150_fin,6150		;92e8   6150
	defb 08bh,046h,028h,00fh,010h,029h,0efh,012h,0dah	;92ec   IFF(16)=1THEN
	defb 04dh,024h,0efh,022h,030h,0bah,0b2h,0c2h,0f7h,0eah,020h,092h,08fh,0e0h,092h,0a5h,0a5h,0a5h,082h,022h,03ah	;92f5   M$="0コイツらは いったい・・・♣":
	defb 08dh,00eh,0c8h,000h,03ah	;930a   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;930f   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9314   GOSUB500:
	defb 089h,00eh,0ach,017h	;9319   GOTO6060
	defb 000h
l6150_fin:
;     Quienes son estos...?
; Concentrarse: ve lo que llevan detras
l6160:	defw l6160_fin,6160		;931e   6160
	defb 05fh,053h,04fh,055h,054h,028h,00ch,030h,000h,029h,03ah	;9322   _SOUT(&H30):
	defb 08dh,00eh,0beh,019h,03ah	;932d   GOSUB6590:
	defb 04dh,024h,0efh,022h,030h,0a2h,093h,0fch,091h,091h,091h,0a4h,095h,0a4h,032h,095h,0efh,094h,0eah,082h,0a3h,022h,03ah	;9332   M$="0「うわあああ、お、2おまえは♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;9349   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;934e   W=200:
	defb 08dh,00eh,0f4h,001h	;9353   GOSUB500
	defb 000h
l6160_fin:
;     "Uaaah! Y-y tu?"
; "Tu poder es fuerte, si puedes ver a quien me posee." F(16) a 1
l6170:	defw l6170_fin,6170		;9358   6170
	defb 04dh,024h,0efh,022h,030h,083h,098h,08fh,0a4h,032h,095h,0efh,094h,0e9h,020h,05ch,052h,0e9h,05dh,09bh,0e6h,0eah,020h,0efh	;935c   M$="0♦くっ、2おまえの \Rの]さには まいるよ。12^に_いてる[の`か゛ Jえるとはな・・・○":
	defb 092h,0f9h,0f6h,0a1h,031h,032h,05eh,0e6h,05fh,092h,0e3h,0f9h,05bh,0e9h,060h,096h,0deh,020h,04ah,094h,0f9h,0e4h,0eah,0e5h	;9374
	defb 0a5h,0a5h,0a5h,084h,022h,03ah	;938c
	defb 08dh,00eh,0c8h,000h,03ah	;9392   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9397   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;939c   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,012h,03ah	;93a1   F(16)=1:
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;93a9   F(15)=0:
	defb 089h,00eh,0ach,017h	;93b1   GOTO6060
	defb 000h
l6170_fin:
;     "Vaya, que fuerza espiritual tienes. / Has podido ver al que me posee..."
; Lo que toca decir
l6180:	defw l6180_fin,6180		;93b6   6180
	defb 095h,046h,028h,00fh,00fh,029h,089h,00eh,042h,018h,02ch,00eh,074h,018h	;93ba   ONF(15)GOTO6210,6260
	defb 000h
l6180_fin:
; "Vosotros...?"
l6190:	defw l6190_fin,6190		;93c9   6190
	defb 04dh,024h,0efh,022h,030h,0a2h,095h,0a4h,032h,095h,0efh,094h,0f7h,0eah,0a5h,0a5h,0a5h,082h,0a3h,022h,03ah	;93cd   M$="0「お、2おまえらは・・・♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;93e2   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;93e7   W=200:
	defb 08dh,00eh,0f4h,001h	;93ec   GOSUB500
	defb 000h
l6190_fin:
;     "V-vosotros...?"
; Unos dibujos suben desde el suelo. F(15) a 1
l6200:	defw l6200_fin,6200		;93f1   6200
	defb 08dh,00eh,0e6h,019h,03ah	;93f5   GOSUB6630:
	defb 04dh,024h,0efh,022h,030h,0a2h,0e5h,0fdh,0e0h,0deh,082h,032h,0e5h,0fdh,0e5h,0fdh,0e0h,0deh,0f6h,0a4h,095h,0efh,094h,0f7h	;93fa   M$="0「なんた゛♣2なんなんた゛よ、おまえらは♣」":
	defb 0eah,082h,0a3h,022h,03ah	;9412
	defb 08dh,00eh,0c8h,000h,03ah	;9417   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;941c   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9421   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;9426   F(15)=1:
	defb 089h,00eh,0ach,017h	;942e   GOTO6060
	defb 000h
l6200_fin:
;     "Que? Quienes sois?"
; "Nuestra fuerza y la tuya resuenan. Te unes a nosotros?"
l6210:	defw l6210_fin,6210		;9433   6210
	defb 04dh,024h,0efh,022h,030h,083h,0fch,0e0h,09ch,0e0h,0e1h,0e4h,020h,095h,0efh,094h,0e9h,020h,052h,096h,0deh,020h,053h,054h	;9437   M$="0♦わたしたちと おまえの Rか゛ STしているのた゛。12わたしたちのUVに ならないか♣○":
	defb 09ch,0e3h,092h,0f9h,0e9h,0e0h,0deh,0a1h,031h,032h,0fch,0e0h,09ch,0e0h,0e1h,0e9h,055h,056h,0e6h,020h,0e5h,0f7h,0e5h,092h	;944f
	defb 096h,082h,084h,022h,03ah	;9467
	defb 08dh,00eh,0c8h,000h,03ah	;946c   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9471   W=200:
	defb 08dh,00eh,0f4h,001h	;9476   GOSUB500
	defb 000h
l6210_fin:
;     "Nuestra fuerza y la tuya resuenan. / No quieres unirte a nosotros?"
; "Juntos no habra nada que no podamos hacer"
l6215:	defw l6215_fin,6215		;947b   6215
	defb 04dh,024h,0efh,022h,030h,083h,052h,086h,020h,091h,0fch,09eh,0fah,0eah,0deh,0a4h,0e3h,0deh,097h,0e5h,092h,09ah,0e4h,0e5h	;947f   M$="0♦Rを あわせれは゛、て゛きないことなと゛ このqから きえてしまう。○":
	defb 0e4h,0deh,020h,09ah,0e9h,071h,096h,0f7h,020h,097h,094h,0e3h,09ch,0efh,093h,0a1h,084h,022h,03ah	;9497
	defb 08dh,00eh,0c8h,000h,03ah	;94aa   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;94af   W=200:
	defb 08dh,00eh,0f4h,001h	;94b4   GOSUB500
	defb 000h
l6215_fin:
;     "Si juntamos fuerzas, no habra nada en el mundo que no podamos hacer."
; Ella no quiere: "A este lo destrozo yo aqui mismo"
l6220:	defw l6220_fin,6220		;94b9   6220
	defb 08dh,00eh,0b4h,019h,03ah	;94bd   GOSUB6580:
	defb 04dh,024h,0efh,022h,030h,083h,09fh,0e9h,057h,058h,0eah,020h,0e5h,092h,0fch,080h,032h,031h,09ah,0fdh,0e5h,0d4h,0c2h,0a4h	;94c2   M$="0♦そのWXは ないわ♠21こんなヤツ、2わたしか゛ここて゛ YきZいてやる♠○":
	defb 032h,0fch,0e0h,09ch,096h,0deh,09ah,09ah,0e3h,0deh,020h,059h,097h,05ah,092h,0e3h,0f4h,0f9h,080h,084h,022h,03ah	;94da
	defb 08dh,00eh,0c8h,000h,03ah	;94f0   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;94f5   W=200:
	defb 08dh,00eh,0f4h,001h	;94fa   GOSUB500
	defb 000h
l6220_fin:
;     "No hace falta! / A este lo hago yo pedazos aqui mismo!"
; El la calma
l6230:	defw l6230_fin,6230		;94ff   6230
	defb 08dh,00eh,086h,01ah,03ah	;9503   GOSUB6790:
	defb 08dh,00eh,0aah,019h,03ah	;9508   GOSUB6570:
	defb 04dh,024h,0efh,022h,030h,083h,0efh,091h,0a4h,0efh,0e3h,0a1h,032h,09fh,093h,020h,091h,0fch,0e3h,0f9h,0e5h,0a1h,084h,022h	;950d   M$="0♦まあ、まて。2そう あわてるな。○":
	defb 03ah	;9525
	defb 08dh,00eh,0c8h,000h,03ah	;9526   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;952b   W=200:
	defb 08dh,00eh,0f4h,001h	;9530   GOSUB500
	defb 000h
l6230_fin:
;     "Vamos, espera. No tengas tanta prisa."
; "Pues me voy!"
l6240:	defw l6240_fin,6240		;9535   6240
	defb 08dh,00eh,0aah,019h,03ah	;9539   GOSUB6570:
	defb 04dh,024h,0efh,022h,030h,083h,0cch,0ddh,080h,032h,0e2h,097h,091h,08fh,0e3h,0f7h,0fah,0e5h,092h,0fch,080h,084h,022h,03ah	;953e   M$="0♦フン♠2つきあってられないわ♠○":
	defb 08dh,00eh,0c8h,000h,03ah	;9556   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;955b   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9560   GOSUB500:
	defb 08dh,00eh,002h,008h	;9565   GOSUB2050
	defb 000h
l6240_fin:
;     "Bah! No pienso perder mas el tiempo!"
; Se va, y queda solo el. F(15) a 2
l6250:	defw l6250_fin,6250		;956a   6250
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h,03ah	;956e   _SOUT(&H2D):
	defb 0afh,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,077h,02ch,00fh,077h,029h,02ch,011h,02ch,042h,046h,03ah	;9579   LINE(16,16)-(119,119),0,BF:
	defb 046h,028h,00fh,00fh,029h,0efh,013h	;958f   F(15)=2
	defb 000h
l6250_fin:
; "Que sois?"
l6260:	defw l6260_fin,6260		;9597   6260
	defb 04dh,024h,0efh,022h,030h,0a2h,04dh,05bh,0e5h,0fdh,0e0h,0deh,0f6h,0a4h,095h,0efh,094h,0f7h,0eah,082h,0a3h,022h,03ah	;959b   M$="0「M[なんた゛よ、おまえらは♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;95b2   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;95b7   W=200:
	defb 08dh,00eh,0f4h,001h	;95bc   GOSUB500
	defb 000h
l6260_fin:
;     "Que sois vosotros?"
; "Soy el dios maligno Orgel. Este mundo sera nuestro." Y a la parte final
l6270:	defw l6270_fin,6270		;95c1   6270
	defb 04dh,024h,0efh,022h,030h,083h,0fch,0e0h,09ch,0eah,020h,073h,074h,0b5h,0d9h,0b9h,0deh,0d9h,0a1h,031h,032h,09dh,098h,0deh	;95c5   M$="0♦わたしは stオルケ゛ル。12すく゛に このqrは わたしたちのものになる。○":
	defb 0e6h,020h,09ah,0e9h,071h,072h,0eah,020h,0fch,0e0h,09ch,0e0h,0e1h,0e9h,0f3h,0e9h,0e6h,0e5h,0f9h,0a1h,084h,022h,03ah	;95dd
	defb 08dh,00eh,0c8h,000h,03ah	;95f4   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;95f9   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;95fe   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;9603   GOSUB2050:
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,028h,029h,03ah	;9608   _MGSND(4,&H80,40):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;9619   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;9624   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;9629   GOSUB2040:
	defb 089h,00eh,058h,01bh	;962e   GOTO7000
	defb 000h
l6270_fin:
;     "Soy Orgel, el dios maligno. / Pronto este mundo sera nuestro."


; ===== LOS DOS DE LA BIBLIOTECA: SUS DIBUJOS =====
; Las rutinas de esta escena
l6500:	defw l6500_fin,6500		;9633   6500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;9637   '#a
	defb 000h
l6500_fin:

dos_libro:
; El, mirando el libro
l6510:	defw l6510_fin,6510		;963d   6510
	defb 0d6h,028h,00fh,020h,02ch,00fh,040h,029h,0f2h,028h,00fh,05fh,02ch,00fh,077h,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh	;9641   COPY(32,64)-(95,119),2TO(96,40),3:
	defb 028h,029h,02ch,014h,03ah	;9659
	defb 08eh	;965e   RETURN
	defb 000h
l6510_fin:

dos_llegan:
; "Tu eres Yoshitaka." Levanta la cabeza
l6520:	defw l6520_fin,6520		;9660   6520
	defb 04dh,024h,0efh,022h,083h,095h,0efh,094h,096h,0deh,0a4h,04bh,04ch,0e0h,0deh,0e5h,0a1h,084h,022h,03ah	;9664   M$="♦おまえか゛、KLた゛な。○":
	defb 08dh,00eh,0c8h,000h,03ah	;9678   GOSUB200:
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh,020h,029h	;967d   COPY(0,0)-(63,63),2TO(96,32),3:
	defb 02ch,014h,03ah	;9695
	defb 057h,0efh,01ch,020h,003h,03ah	;9698   W=800:
	defb 08dh,00eh,012h,002h	;969e   GOSUB530
	defb 000h
l6520_fin:
;     "Tu eres Yoshitaka, verdad?"
; Monta las tres figuras en la pagina 0
l6530:	defw l6530_fin,6530		;96a3   6530
	defb 08dh,00eh,002h,008h,03ah	;96a7   GOSUB2050:
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;96ac   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;96b4   LINE(0,120)-(127,191),0,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;96c9   SETPAGE,3:
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,03fh,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh,080h,029h	;96d1   COPY(0,0)-(63,63),2TO(32,128),0:
	defb 02ch,011h,03ah	;96e9
	defb 0d6h,028h,00fh,088h,02ch,00fh,010h,029h,0f2h,028h,00fh,09fh,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,068h,02ch,00fh	;96ec   COPY(136,16)-(159,63),2TO(104,152),0:
	defb 098h,029h,02ch,011h,03ah	;9704
	defb 0d6h,028h,00fh,0a0h,02ch,00fh,010h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,098h	;9709   COPY(160,16)-(183,63),2TO(0,152),0
	defb 029h,02ch,011h	;9721
	defb 000h
l6530_fin:
; Mira a la derecha: la vista se desplaza hasta el primero
l6540:	defw l6540_fin,6540		;9725   6540
	defb 082h,049h,0efh,00fh,020h,0d9h,00fh,040h,0dch,013h,03ah	;9729   FORI=32TO64STEP2:
	defb 0d6h,028h,00fh,040h,02ch,00fh,078h,029h,0f2h,028h,00fh,05fh,02ch,00fh,07fh,029h,02ch,013h,0d9h,028h,00fh,030h,02ch,00fh	;9734   COPY(64,120)-(95,127),2TO(48,160),0:
	defb 0a0h,029h,02ch,011h,03ah	;974c
	defb 0d6h,028h,049h,02ch,00fh,080h,029h,0f2h,028h,049h,0f1h,00fh,03fh,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,060h,02ch	;9751   COPY(I,128)-(I+63,191),0TO(96,32):
	defb 00fh,020h,029h,03ah	;9769
	defb 083h,03ah	;976d   NEXT:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02bh,000h,029h,03ah	;976f   _SOUT(&H2B):
	defb 057h,0efh,01ch,058h,002h,03ah	;977a   W=600:
	defb 08dh,00eh,012h,002h	;9780   GOSUB530
	defb 000h
l6540_fin:
; Y a la izquierda, hasta la otra
l6550:	defw l6550_fin,6550		;9785   6550
	defb 082h,049h,0efh,00fh,040h,0d9h,011h,0dch,0f2h,015h,03ah	;9789   FORI=64TO0STEP-4:
	defb 0d6h,028h,00fh,020h,02ch,00fh,078h,029h,0f2h,028h,00fh,03fh,02ch,00fh,07fh,029h,02ch,013h,0d9h,028h,00fh,030h,02ch,00fh	;9794   COPY(32,120)-(63,127),2TO(48,160),0:
	defb 0a0h,029h,02ch,011h,03ah	;97ac
	defb 0d6h,028h,049h,02ch,00fh,080h,029h,0f2h,028h,049h,0f1h,00fh,03fh,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,060h,02ch	;97b1   COPY(I,128)-(I+63,191),0TO(96,32):
	defb 00fh,020h,029h,03ah	;97c9
	defb 083h,03ah	;97cd   NEXT:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02bh,000h,029h,03ah	;97cf   _SOUT(&H2B):
	defb 057h,0efh,01ch,020h,003h,03ah	;97da   W=800:
	defb 08dh,00eh,012h,002h,03ah	;97e0   GOSUB530:
	defb 08eh	;97e5   RETURN
	defb 000h
l6550_fin:

dos_dibuja:
; Los dos sobre un fondo gris
l6560:	defw l6560_fin,6560		;97e7   6560
	defb 0afh,028h,00fh,010h,02ch,00fh,028h,029h,0f2h,028h,00fh,0efh,02ch,00fh,067h,029h,02ch,00fh,00dh,02ch,042h,046h,03ah	;97eb   LINE(16,40)-(239,103),13,BF:
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,020h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,030h,02ch,00fh	;9802   COPY(184,32)-(255,63),2TO(48,16),3,TPSET:
	defb 010h,029h,02ch,014h,02ch,054h,0c2h,03ah	;981a
	defb 0d6h,028h,00fh,098h,02ch,00fh,040h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,07fh,029h,02ch,013h,0d9h,028h,00fh,010h,02ch,00fh	;9822   COPY(152,64)-(255,127),2TO(16,48),3,TPSET:
	defb 030h,029h,02ch,014h,02ch,054h,0c2h,03ah	;983a
	defb 0d6h,028h,00fh,070h,02ch,00fh,040h,029h,0f2h,028h,00fh,097h,02ch,00fh,07fh,029h,02ch,013h,0d9h,028h,00fh,098h,02ch,00fh	;9842   COPY(112,64)-(151,127),2TO(152,40),3,TPSET:
	defb 028h,029h,02ch,014h,02ch,054h,0c2h,03ah	;985a
	defb 08eh	;9862   RETURN
	defb 000h
l6560_fin:

dos_boca_ella:
; La boca de ella, cerrada
l6570:	defw l6570_fin,6570		;9864   6570
	defb 0d6h,028h,00fh,060h,02ch,00fh,050h,029h,0f2h,028h,00fh,06fh,02ch,00fh,05fh,029h,02ch,013h,0d9h,028h,00fh,054h,02ch,00fh	;9868   COPY(96,80)-(111,95),2TO(84,64),3:
	defb 040h,029h,02ch,014h,03ah	;9880
	defb 08eh	;9885   RETURN
	defb 000h
l6570_fin:

dos_boca_abre:
; Y abierta
l6580:	defw l6580_fin,6580		;9887   6580
	defb 0d6h,028h,00fh,0dch,02ch,00fh,050h,029h,0f2h,028h,00fh,0ech,02ch,00fh,05fh,029h,02ch,013h,0d9h,028h,00fh,054h,02ch,00fh	;988b   COPY(220,80)-(236,95),2TO(84,64),3:
	defb 040h,029h,02ch,014h,03ah	;98a3
	defb 08eh	;98a8   RETURN
	defb 000h
l6580_fin:

dos_sombra:
; El demonio azul sale por detras de el: 64 pasos, medio dibujo
l6590:	defw l6590_fin,6590		;98aa   6590
	defb 082h,049h,0efh,011h,0d9h,00fh,03fh,03ah	;98ae   FORI=0TO63:
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;98b6   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0bfh,029h,02ch,00fh,00dh,02ch,042h,046h,03ah	;98be   LINE(0,120)-(127,191),13,BF:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h	;98d4   SETPAGE3,3
	defb 000h
l6590_fin:
; Todo se monta en la pagina 0 y se copia
l6600:	defw l6600_fin,6600		;98dd   6600
	defb 0d6h,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,07fh,02ch,00fh,080h,0f1h,049h,029h,02ch,013h,0d9h,028h,011h,02ch,00fh	;98e1   COPY(0,128)-(127,128+I),2TO(0,191-I),0,TPSET:
	defb 0bfh,0f2h,049h,029h,02ch,011h,02ch,054h,0c2h,03ah	;98f9
	defb 0d6h,028h,00fh,070h,02ch,00fh,040h,029h,0f2h,028h,00fh,097h,02ch,00fh,07fh,029h,02ch,013h,0d9h,028h,00fh,028h,02ch,00fh	;9903   COPY(112,64)-(151,127),2TO(40,128),0,TPSET:
	defb 080h,029h,02ch,011h,02ch,054h,0c2h,03ah	;991b
	defb 0d6h,028h,00fh,0f8h,02ch,00fh,038h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,077h,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,080h	;9923   COPY(248,56)-(255,119),2TO(0,128),0,TPSET:
	defb 029h,02ch,011h,02ch,054h,0c2h,03ah	;993b
	defb 0d6h,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,070h,02ch,00fh,028h	;9942   COPY(0,128)-(127,191),0TO(112,40),3:
	defb 029h,02ch,014h,03ah	;995a
	defb 083h	;995e   NEXT
	defb 000h
l6600_fin:
; Y la otra mitad
l6610:	defw l6610_fin,6610		;9960   6610
	defb 082h,049h,0efh,011h,0d9h,00fh,03fh,03ah	;9964   FORI=0TO63:
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;996c   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0bfh,029h,02ch,00fh,00dh,02ch,042h,046h,03ah	;9974   LINE(0,120)-(127,191),13,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;998a   SETPAGE,3
	defb 000h
l6610_fin:
; El mismo montaje, con las dos piezas
l6620:	defw l6620_fin,6620		;9992   6620
	defb 0d6h,028h,011h,02ch,00fh,080h,0f1h,049h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,011h,02ch,00fh	;9996   COPY(0,128+I)-(127,191),2TO(0,128),0,TPSET:
	defb 080h,029h,02ch,011h,02ch,054h,0c2h,03ah	;99ae
	defb 0d6h,028h,00fh,080h,02ch,00fh,080h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,080h,0f1h,049h,029h,02ch,013h,0d9h,028h,011h,02ch	;99b6   COPY(128,128)-(255,128+I),2TO(0,192-I),0,TPSET:
	defb 00fh,0c0h,0f2h,049h,029h,02ch,011h,02ch,054h,0c2h,03ah	;99ce
	defb 0d6h,028h,00fh,070h,02ch,00fh,040h,029h,0f2h,028h,00fh,097h,02ch,00fh,07fh,029h,02ch,013h,0d9h,028h,00fh,028h,02ch,00fh	;99d9   COPY(112,64)-(151,127),2TO(40,128),0,TPSET:
	defb 080h,029h,02ch,011h,02ch,054h,0c2h,03ah	;99f1
	defb 0d6h,028h,00fh,0f8h,02ch,00fh,038h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,077h,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,080h	;99f9   COPY(248,56)-(255,119),2TO(0,128),0,TPSET:
	defb 029h,02ch,011h,02ch,054h,0c2h,03ah	;9a11
	defb 0d6h,028h,011h,02ch,00fh,080h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,070h,02ch,00fh,028h	;9a18   COPY(0,128)-(127,191),0TO(112,40),3:
	defb 029h,02ch,014h,03ah	;9a30
	defb 083h,03ah	;9a34   NEXT:
	defb 08eh	;9a36   RETURN
	defb 000h
l6620_fin:

dos_suben:
; Tres dibujos suben a distinta velocidad. Guarda el fondo
l6630:	defw l6630_fin,6630		;9a38   6630
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;9a3c   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,0d3h,029h,02ch,011h,02ch,042h,046h,03ah	;9a44   LINE(0,120)-(191,211),0,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9a59   SETPAGE,3:
	defb 0d6h,028h,00fh,090h,02ch,00fh,028h,029h,0f2h,028h,00fh,0efh,02ch,00fh,067h,029h,02ch,014h,0d9h,028h,00fh,060h,02ch,00fh	;9a61   COPY(144,40)-(239,103),3TO(96,120),0
	defb 078h,029h,02ch,011h	;9a79
	defb 000h
l6630_fin:
; Tres alturas de salida, y 51 vueltas
l6640:	defw l6640_fin,6640		;9a7e   6640
	defb 059h,0efh,00fh,0b8h,03ah	;9a82   Y=184:
	defb 059h,031h,0efh,01ch,00eh,001h,03ah	;9a87   Y1=270:
	defb 059h,032h,0efh,01ch,02ch,001h,03ah	;9a8e   Y2=300:
	defb 082h,049h,0efh,011h,0d9h,00fh,032h,03ah	;9a95   FORI=0TO50:
	defb 08bh,059h,0eeh,00fh,0b7h,0dah	;9a9d   IFY>183THEN
	defb 00eh,004h,01ah	;9aa3   6660
	defb 03ah,0a1h,08bh,059h,0f0h,00fh,060h,0dah	;9aa6   ELSEIFY<96THEN
	defb 00eh,004h,01ah	;9aae   6660
	defb 000h
l6640_fin:
; Guarda lo que tapara el primero, si esta a la vista
l6650:	defw l6650_fin,6650		;9ab2   6650
	defb 0d6h,028h,00fh,068h,02ch,059h,029h,0f2h,028h,00fh,07fh,02ch,059h,0f1h,00fh,017h,029h,02ch,011h,0d9h,028h,011h,02ch,00fh	;9ab6   COPY(104,Y)-(127,Y+23),0TO(0,120),0
	defb 078h,029h,02ch,011h	;9ace
	defb 000h
l6650_fin:
; El segundo
l6660:	defw l6660_fin,6660		;9ad3   6660
	defb 08bh,059h,031h,0eeh,00fh,0b7h,0dah	;9ad7   IFY1>183THEN
	defb 00eh,018h,01ah	;9ade   6680
	defb 03ah,0a1h,08bh,059h,031h,0f0h,00fh,060h,0dah	;9ae1   ELSEIFY1<96THEN
	defb 00eh,018h,01ah	;9aea   6680
	defb 000h
l6660_fin:
; Lo mismo
l6670:	defw l6670_fin,6670		;9aee   6670
	defb 0d6h,028h,00fh,088h,02ch,059h,031h,029h,0f2h,028h,00fh,09fh,02ch,059h,031h,0f1h,00fh,017h,029h,02ch,011h,0d9h,028h,00fh	;9af2   COPY(136,Y1)-(159,Y1+23),0TO(24,120),0
	defb 018h,02ch,00fh,078h,029h,02ch,011h	;9b0a
	defb 000h
l6670_fin:
; El tercero
l6680:	defw l6680_fin,6680		;9b12   6680
	defb 08bh,059h,032h,0eeh,00fh,0b7h,0dah	;9b16   IFY2>183THEN
	defb 00eh,02ch,01ah	;9b1d   6700
	defb 03ah,0a1h,08bh,059h,032h,0f0h,00fh,060h,0dah	;9b20   ELSEIFY2<96THEN
	defb 00eh,02ch,01ah	;9b29   6700
	defb 000h
l6680_fin:
; Lo mismo
l6690:	defw l6690_fin,6690		;9b2d   6690
	defb 0d6h,028h,00fh,0a8h,02ch,059h,032h,029h,0f2h,028h,00fh,0b7h,02ch,059h,032h,0f1h,00fh,017h,029h,02ch,011h,0d9h,028h,00fh	;9b31   COPY(168,Y2)-(183,Y2+23),0TO(48,120),0
	defb 030h,02ch,00fh,078h,029h,02ch,011h	;9b49
	defb 000h
l6690_fin:
; Pinta el primero
l6700:	defw l6700_fin,6700		;9b51   6700
	defb 08bh,059h,0eeh,00fh,05fh,0f6h,059h,0f0h,00fh,0b8h,0dah	;9b55   IFY>95ANDY<184THEN
	defb 0d6h,028h,00fh,0d0h,02ch,011h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,017h,029h,02ch,013h,0d9h,028h,00fh,068h,02ch,059h,029h	;9b60   COPY(208,0)-(231,23),2TO(104,Y),0,TPSET
	defb 02ch,011h,02ch,054h,0c2h	;9b78
	defb 000h
l6700_fin:
; El segundo
l6710:	defw l6710_fin,6710		;9b7e   6710
	defb 08bh,059h,031h,0eeh,00fh,05fh,0f6h,059h,031h,0f0h,00fh,0b8h,0dah	;9b82   IFY1>95ANDY1<184THEN
	defb 0d6h,028h,00fh,0e8h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,017h,029h,02ch,013h,0d9h,028h,00fh,088h,02ch,059h,031h	;9b8f   COPY(232,0)-(255,23),2TO(136,Y1),0,TPSET
	defb 029h,02ch,011h,02ch,054h,0c2h	;9ba7
	defb 000h
l6710_fin:
; El tercero
l6720:	defw l6720_fin,6720		;9bae   6720
	defb 08bh,059h,032h,0eeh,00fh,05fh,0f6h,059h,032h,0f0h,00fh,0b8h,0dah	;9bb2   IFY2>95ANDY2<184THEN
	defb 0d6h,028h,00fh,010h,02ch,00fh,068h,029h,0f2h,028h,00fh,01fh,02ch,00fh,07fh,029h,02ch,013h,0d9h,028h,00fh,0a8h,02ch,059h	;9bbf   COPY(16,104)-(31,127),2TO(168,Y2),0,TPSET
	defb 032h,029h,02ch,011h,02ch,054h,0c2h	;9bd7
	defb 000h
l6720_fin:
; A la pantalla
l6730:	defw l6730_fin,6730		;9bdf   6730
	defb 0d6h,028h,00fh,060h,02ch,00fh,078h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,0b7h,029h,02ch,011h,0d9h,028h,00fh,090h,02ch,00fh	;9be3   COPY(96,120)-(191,183),0TO(144,40),3
	defb 028h,029h,02ch,014h	;9bfb
	defb 000h
l6730_fin:
; Repone el fondo, en orden contrario
l6740:	defw l6740_fin,6740		;9c00   6740
	defb 08bh,059h,032h,0eeh,00fh,05fh,0f6h,059h,032h,0f0h,00fh,0b8h,0dah	;9c04   IFY2>95ANDY2<184THEN
	defb 0d6h,028h,00fh,030h,02ch,00fh,078h,029h,0f2h,028h,00fh,03fh,02ch,00fh,08fh,029h,02ch,011h,0d9h,028h,00fh,0a8h,02ch,059h	;9c11   COPY(48,120)-(63,143),0TO(168,Y2),0
	defb 032h,029h,02ch,011h	;9c29
	defb 000h
l6740_fin:
; El segundo
l6750:	defw l6750_fin,6750		;9c2e   6750
	defb 08bh,059h,031h,0eeh,00fh,05fh,0f6h,059h,031h,0f0h,00fh,0b8h,0dah	;9c32   IFY1>95ANDY1<184THEN
	defb 0d6h,028h,00fh,018h,02ch,00fh,078h,029h,0f2h,028h,00fh,02fh,02ch,00fh,08fh,029h,02ch,011h,0d9h,028h,00fh,088h,02ch,059h	;9c3f   COPY(24,120)-(47,143),0TO(136,Y1),0
	defb 031h,029h,02ch,011h	;9c57
	defb 000h
l6750_fin:
; Y el primero
l6760:	defw l6760_fin,6760		;9c5c   6760
	defb 08bh,059h,0eeh,00fh,05fh,0f6h,059h,0f0h,00fh,0b8h,0dah	;9c60   IFY>95ANDY<184THEN
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,017h,02ch,00fh,08fh,029h,02ch,011h,0d9h,028h,00fh,068h,02ch,059h,029h	;9c6b   COPY(0,120)-(23,143),0TO(104,Y),0
	defb 02ch,011h	;9c83
	defb 000h
l6760_fin:
; Sube cada uno a su paso: 2, 4 y 8 puntos
l6770:	defw l6770_fin,6770		;9c86   6770
	defb 059h,0efh,059h,0f2h,013h,03ah	;9c8a   Y=Y-2:
	defb 059h,031h,0efh,059h,031h,0f2h,015h,03ah	;9c90   Y1=Y1-4:
	defb 059h,032h,0efh,059h,032h,0f2h,019h,03ah	;9c98   Y2=Y2-8:
	defb 083h,03ah	;9ca0   NEXT:
	defb 08eh	;9ca2   RETURN
	defb 000h
l6770_fin:

dos_boca_el:
; La boca de el
l6790:	defw l6790_fin,6790		;9ca4   6790
	defb 0d6h,028h,00fh,060h,02ch,00fh,040h,029h,0f2h,028h,00fh,06fh,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,0a0h,02ch,00fh	;9ca8   COPY(96,64)-(111,79),2TO(160,56),3:
	defb 038h,029h,02ch,014h,03ah	;9cc0
	defb 08eh	;9cc5   RETURN
	defb 000h
l6790_fin:


; ===== EL PACTO DE SANGRE =====

pacto:
; F(15), si ya se ha cortado el; F(16), si se ha cogido el cuchillo
l7000:	defw l7000_fin,7000		;9cc7   7000
	defb 046h,028h,00fh,00fh,029h,0efh,011h,03ah	;9ccb   F(15)=0:
	defb 046h,028h,00fh,010h,029h,0efh,011h,03ah	;9cd3   F(16)=0:
	defb 046h,028h,00fh,011h,029h,0efh,011h,03ah	;9cdb   F(17)=0:
	defb 03ah,08fh,0e6h,023h	;9ce3   '#
	defb 000h
l7000_fin:
; El cuchillo y la luz
l7010:	defw l7010_fin,7010		;9ce8   7010
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;9cec   _CLRSD:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9cf3   SETPAGE,3:
	defb 09fh,03ah	;9cfb   CLS:
	defb 0cfh,022h,061h,032h,02dh,037h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;9cfd   BLOAD"a2-7.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;9d0b   _BIRON(3,0,2,0)
	defb 000h
l7010_fin:
; El rubio, de cerca
l7040:	defw l7040_fin,7040		;9d1b   7040
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;9d1f   SETPAGE3,3:
	defb 09fh,03ah	;9d28   CLS:
	defb 08dh,00eh,0a2h,008h,03ah	;9d2a   GOSUB2210:
	defb 08dh,00eh,056h,01dh,03ah	;9d2f   GOSUB7510:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;9d34   _FO(-1,1)
	defb 000h
l7040_fin:
; La misma musica
l7050:	defw l7050_fin,7050		;9d3e   7050
	defb 05fh,053h,04fh,055h,054h,028h,00ch,006h,000h,029h,03ah	;9d42   _SOUT(&H6):
	defb 08dh,00eh,034h,008h,03ah	;9d4d   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;9d52   _FI(-1,10):
	defb 08dh,00eh,060h,01dh	;9d5d   GOSUB7520
	defb 000h
l7050_fin:

pacto_menu:
; De dos a cinco ordenes, segun lo que se haya hecho
l7060:	defw l7060_fin,7060		;9d62   7060
	defb 020h,08dh,00eh,002h,008h,03ah	;9d66    GOSUB2050:
	defb 08bh,046h,028h,00fh,00fh,029h,0eeh,011h,0dah	;9d6c   IFF(15)>0THEN
	defb 08bh,046h,028h,00fh,010h,029h,0efh,012h,0dah	;9d75   IFF(16)=1THEN
	defb 043h,04dh,0efh,016h	;9d7e   CM=5
	defb 03ah,0a1h,043h,04dh,0efh,015h	;9d82   ELSECM=4
	defb 03ah,0a1h,043h,04dh,0efh,013h	;9d88   ELSECM=2
	defb 000h
l7060_fin:
; Lee los nombres
l7070:	defw l7070_fin,7070		;9d8f   7070
	defb 020h,08ch,00eh,0a8h,01bh,03ah	;9d93    RESTORE7080:
	defb 08dh,00eh,0dch,005h,03ah	;9d99   GOSUB1500:
	defb 089h,00eh,0b2h,01bh	;9d9e   GOTO7090
	defb 000h
l7070_fin:
; Hablar, mirar, negarse, coger el cuchillo, cortarse el dedo
l7080:	defw l7080_fin,7080		;9da3   7080
	defb 084h,020h,0eah,0e5h,09dh,02ch,0f0h,0f9h,02ch,09ah,0e4h,0fch,0f9h,02ch,0c5h,0b2h,0cch,086h,020h,0e4h,0f9h,02ch,0f5h,0ebh	;9da7   DATA はなす,みる,ことわる,ナイフを とる,ゆひ゛を きる
	defb 0deh,086h,020h,097h,0f9h	;9dbf
	defb 000h
l7080_fin:
;     Hablar
;     Negarse
;     Coger el cuchillo
;     Cortarse el dedo
; Las dos primeras hacen lo mismo
l7090:	defw l7090_fin,7090		;9dc5   7090
	defb 095h,053h,043h,089h,00eh,0bch,01bh,02ch,00eh,0bch,01bh,02ch,00eh,002h,01ch,02ch,00eh,020h,01ch,02ch,00eh,02ah,01ch	;9dc9   ONSCGOTO7100,7100,7170,7200,7210
	defb 000h
l7090_fin:
; Hablar o mirar
l7100:	defw l7100_fin,7100		;9de1   7100
	defb 08bh,046h,028h,00fh,00fh,029h,0efh,012h,0dah	;9de5   IFF(15)=1THEN
	defb 00eh,0eeh,01bh	;9dee   7150
	defb 000h
l7100_fin:
; "Hagamos un pacto de sangre"; saca el cuchillo
l7110:	defw l7110_fin,7110		;9df2   7110
	defb 04dh,024h,0efh,022h,030h,083h,061h,0e9h,097h,09dh,0deh,0e5h,086h,020h,096h,0fch,09fh,093h,0a1h,084h,022h,03ah	;9df6   M$="0♦aのきす゛なを かわそう。○":
	defb 08dh,00eh,0c8h,000h,03ah	;9e0c   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9e11   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9e16   GOSUB500:
	defb 08dh,00eh,06ah,01dh	;9e1b   GOSUB7530
	defb 000h
l7110_fin:
;     "Hagamos un pacto de sangre."
; El corte, en un fogonazo
l7120:	defw l7120_fin,7120		;9e20   7120
	defb 08dh,00eh,002h,008h,03ah	;9e24   GOSUB2050:
	defb 08dh,00eh,03eh,008h,03ah	;9e29   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;9e2e   GOSUB2040:
	defb 08dh,00eh,034h,008h,03ah	;9e33   GOSUB2100:
	defb 08dh,00eh,088h,01dh,03ah	;9e38   GOSUB7560:
	defb 057h,0efh,01ch,090h,001h,03ah	;9e3d   W=400:
	defb 08dh,00eh,0f4h,001h	;9e43   GOSUB500
	defb 000h
l7120_fin:
; Y otra vez el, con el dedo herido
l7130:	defw l7130_fin,7130		;9e48   7130
	defb 08dh,00eh,0d0h,007h,03ah	;9e4c   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;9e51   GOSUB2110:
	defb 08dh,00eh,056h,01dh,03ah	;9e56   GOSUB7510:
	defb 08dh,00eh,0bah,01dh,03ah	;9e5b   GOSUB7610:
	defb 08dh,00eh,034h,008h	;9e60   GOSUB2100
	defb 000h
l7130_fin:
; "Vamos, cortate. Juntemos la sangre." F(15) a 1
l7140:	defw l7140_fin,7140		;9e65   7140
	defb 08dh,00eh,0c4h,01dh,03ah	;9e69   GOSUB7620:
	defb 04dh,024h,0efh,022h,030h,083h,09bh,091h,0a4h,062h,086h,063h,0fah,080h,032h,020h,061h,086h,064h,09ch,0a4h,061h,086h,020h	;9e6e   M$="0♦さあ、bをcれ♠2 aをdし、aを あわせるのた゛。○":
	defb 091h,0fch,09eh,0f9h,0e9h,0e0h,0deh,0a1h,084h,022h,03ah	;9e86
	defb 08dh,00eh,0c8h,000h,03ah	;9e91   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9e96   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9e9b   GOSUB500:
	defb 046h,028h,00fh,00fh,029h,0efh,012h,03ah	;9ea0   F(15)=1:
	defb 089h,00eh,094h,01bh	;9ea8   GOTO7060
	defb 000h
l7140_fin:
;     "Vamos, cortate el dedo! Derrama tu sangre y juntala con la mia."
; "Que dices?"
l7150:	defw l7150_fin,7150		;9ead   7150
	defb 04dh,024h,0efh,022h,030h,0a2h,0e5h,0fdh,0e0h,0deh,0f6h,080h,032h,020h,095h,0efh,094h,0eah,08fh,080h,0a3h,022h,03ah	;9eb1   M$="0「なんた゛よ♠2 おまえはっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;9ec8   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9ecd   W=200:
	defb 08dh,00eh,0f4h,001h	;9ed2   GOSUB500
	defb 000h
l7150_fin:
;     "Que dices? Tu quien eres?"
; "Vamos!"
l7160:	defw l7160_fin,7160		;9ed7   7160
	defb 04dh,024h,0efh,022h,030h,083h,09bh,091h,0a4h,032h,061h,086h,020h,091h,0fch,09dh,0e9h,0e0h,0deh,08fh,080h,084h,022h,03ah	;9edb   M$="0♦さあ、2aを あわすのた゛っ♠○":
	defb 08dh,00eh,0c8h,000h,03ah	;9ef3   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9ef8   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9efd   GOSUB500:
	defb 089h,00eh,094h,01bh	;9f02   GOTO7060
	defb 000h
l7160_fin:
;     "Vamos, juntemos la sangre!"
; Negarse: "Y si digo que no?"
l7170:	defw l7170_fin,7170		;9f07   7170
	defb 020h,04dh,024h,0efh,022h,030h,0a2h,09ah,0e4h,0fch,0f9h,08fh,080h,032h,020h,0e4h,092h,08fh,0e0h,0f7h,082h,0a3h,022h,03ah	;9f0b    M$="0「ことわるっ♠2 といったら♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;9f23   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9f28   W=200:
	defb 08dh,00eh,0f4h,001h	;9f2d   GOSUB500
	defb 000h
l7170_fin:
;     "Y si te digo que no?"
; "Que tonto eres"
l7180:	defw l7180_fin,7180		;9f32   7180
	defb 04dh,024h,0efh,022h,030h,083h,095h,0fbh,096h,0e5h,0f4h,0e2h,0f6h,080h,080h,084h,022h,03ah	;9f36   M$="0♦おろかなやつよ♠♠○":
	defb 08dh,00eh,0c8h,000h,03ah	;9f48   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9f4d   W=200:
	defb 08dh,00eh,0f4h,001h	;9f52   GOSUB500
	defb 000h
l7180_fin:
;     "Que necio eres!!"
; Su cuerpo se mueve solo: se llega al mismo sitio
l7190:	defw l7190_fin,7190		;9f57   7190
	defb 04dh,024h,0efh,022h,030h,0a2h,096h,0a4h,096h,0f7h,0e0h,0deh,096h,0deh,020h,096h,08fh,0e3h,0e6h,020h,093h,09ah,0deh,098h	;9f5b   M$="0「か、からた゛か゛ かってに うこ゛くっ♠」":
	defb 08fh,080h,0a3h,022h,03ah	;9f73
	defb 08dh,00eh,0c8h,000h,03ah	;9f78   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9f7d   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9f82   GOSUB500:
	defb 089h,00eh,02ah,01ch	;9f87   GOTO7210
	defb 000h
l7190_fin:
;     "M-mi cuerpo se mueve solo!"
; Coger el cuchillo. F(16) a 1
l7200:	defw l7200_fin,7200		;9f8c   7200
	defb 04dh,024h,0efh,022h,030h,0c5h,0b2h,0cch,086h,020h,0e7h,097h,0e4h,08fh,0e0h,0a1h,022h,03ah	;9f90   M$="0ナイフを ぬきとった。":
	defb 08dh,00eh,0c8h,000h,03ah	;9fa2   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9fa7   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9fac   GOSUB500:
	defb 046h,028h,00fh,010h,029h,0efh,012h,03ah	;9fb1   F(16)=1:
	defb 089h,00eh,094h,01bh	;9fb9   GOTO7060
	defb 000h
l7200_fin:
;     Saque el cuchillo.
; El corte
l7210:	defw l7210_fin,7210		;9fbe   7210
	defb 04dh,024h,0efh,022h,030h,0a2h,098h,089h,08fh,080h,0a3h,022h,03ah	;9fc2   M$="0「くぅっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;9fcf   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9fd4   W=200:
	defb 08dh,00eh,0f4h,001h	;9fd9   GOSUB500
	defb 000h
l7210_fin:
;     "Ugh!"
; La sangre cae
l7220:	defw l7220_fin,7220		;9fde   7220
	defb 04dh,024h,0efh,022h,030h,062h,0e9h,063h,0f8h,098h,0e1h,096h,0f7h,020h,061h,096h,0deh,064h,0fah,095h,0e1h,0f9h,0a1h,022h	;9fe2   M$="0bのcりくちから aか゛dれおちる。":
	defb 03ah	;9ffa
	defb 08dh,00eh,0c8h,000h,03ah	;9ffb   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a000   W=200:
	defb 08dh,00eh,0f4h,001h	;a005   GOSUB500
	defb 000h
l7220_fin:
;     La sangre me gotea del corte del dedo.
; "Con esto ya somos hermanos"
l7230:	defw l7230_fin,7230		;a00a   7230
	defb 04dh,024h,0efh,022h,030h,083h,09bh,091h,0a4h,09ah,0fah,0e3h,0deh,020h,0fch,0e0h,09ch,0e0h,0e1h,0eah,020h,06bh,06ch,0e4h	;a00e   M$="0♦さあ、これて゛ わたしたちは klとなるのた゛っ♠○":
	defb 0e5h,0f9h,0e9h,0e0h,0deh,08fh,080h,084h,022h,03ah	;a026
	defb 08dh,00eh,0c8h,000h,03ah	;a030   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a035   W=200:
	defb 08dh,00eh,0f4h,001h	;a03a   GOSUB500
	defb 000h
l7230_fin:
;     "Con esto ya somos hermanos!"
; Algo brilla: la espada Sohaken
l7240:	defw l7240_fin,7240		;a03f   7240
	defb 04dh,024h,0efh,022h,030h,09fh,0e9h,069h,0a4h,0e5h,0e6h,096h,096h,0deh,020h,096h,096h,0deh,0f4h,092h,0e0h,080h,022h,03ah	;a043   M$="0そのi、なにかか゛ かか゛やいた♠":
	defb 08dh,00eh,0c8h,000h,03ah	;a05b   GOSUB200:
	defb 0bdh,0efh,028h,012h,02ch,018h,02ch,018h,02ch,018h,029h,03ah	;a060   COLOR=(1,7,7,7):
	defb 05fh,053h,04fh,055h,054h,028h,00ch,026h,000h,029h,03ah	;a06c   _SOUT(&H26):
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;a077   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;a081   COLOR=(1,I,I,I):
	defb 083h,03ah	;a08d   NEXT:
	defb 0bdh,0efh,08ch	;a08f   COLOR=RESTORE
	defb 000h
l7240_fin:
;     Entonces algo brillo!
; "Por que la tienes tu?"
l7250:	defw l7250_fin,7250		;a093   7250
	defb 08dh,00eh,0ceh,01dh,03ah	;a097   GOSUB7630:
	defb 04dh,024h,0efh,022h,030h,083h,0e5h,0a4h,032h,0e5h,0e6h,088h,082h,080h,020h,0e5h,09eh,0deh,0e0h,0deh,080h,031h,032h,0e5h	;a09c   M$="0♦な、2なにぃ♣♠ なせ゛た゛♠12なせ゛ おまえか゛ ソウハケンを・・・♣♠○":
	defb 09eh,0deh,020h,095h,0efh,094h,096h,0deh,020h,0bfh,0b3h,0cah,0b9h,0ddh,086h,0a5h,0a5h,0a5h,082h,080h,084h,022h,03ah	;a0b4
	defb 08dh,00eh,0c8h,000h,03ah	;a0cb   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a0d0   W=200:
	defb 08dh,00eh,0f4h,001h	;a0d5   GOSUB500
	defb 000h
l7250_fin:
;     "Q-queee? Por que! / Por que tienes tu la Sohaken?"
; "Has manchado la ceremonia. No te lo perdono"
l7260:	defw l7260_fin,7260		;a0da   7260
	defb 04dh,024h,0efh,022h,030h,083h,098h,08fh,080h,032h,020h,06dh,06eh,0e5h,06fh,070h,086h,020h,09fh,0e9h,0f6h,093h,0e5h,0f3h	;a0de   M$="0♦くっ♠2 mnなopを そのようなものて゛ けか゛しおって・・・。2 hさぬ♠○":
	defb 0e9h,0e3h,0deh,020h,099h,096h,0deh,09ch,095h,08fh,0e3h,0a5h,0a5h,0a5h,0a1h,032h,020h,068h,09bh,0e7h,080h,084h,022h,03ah	;a0f6
	defb 08dh,00eh,0c8h,000h,03ah	;a10e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a113   W=200:
	defb 08dh,00eh,0f4h,001h	;a118   GOSUB500
	defb 000h
l7260_fin:
;     "Maldito! Manchar asi una ceremonia sagrada... No te lo perdono!"
; "Cuando podamos cruzar el tiempo y el espacio, este mundo sera del rey de los dioses malignos"
l7270:	defw l7270_fin,7270		;a11d   7270
	defb 04dh,024h,0efh,022h,030h,083h,0fch,0e0h,09ch,0e0h,0e1h,096h,0deh,020h,066h,067h,0e6h,069h,06ah,086h,065h,094h,0f9h,052h	;a121   M$="0♦わたしたちか゛ fgにijをeえるRを みにつけたi、2このqrは stuのものになるのた゛♠○":
	defb 086h,020h,0f0h,0e6h,0e2h,099h,0e0h,069h,0a4h,032h,09ah,0e9h,071h,072h,0eah,020h,073h,074h,075h,0e9h,0f3h,0e9h,0e6h,0e5h	;a139
	defb 0f9h,0e9h,0e0h,0deh,080h,084h,022h,03ah	;a151
	defb 08dh,00eh,0c8h,000h,03ah	;a159   GOSUB200:
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,01eh,029h,03ah	;a15e   _MGSND(4,&H80,30):
	defb 057h,0efh,00fh,0c8h,03ah	;a16f   W=200:
	defb 08dh,00eh,0f4h,001h	;a174   GOSUB500
	defb 000h
l7270_fin:
;     "Cuando dominemos el poder de cruzar el tiempo y el espacio, este mundo sera del rey de los dioses malignos."
; A negro
l7280:	defw l7280_fin,7280		;a179   7280
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;a17d   _FO(-1,10):
	defb 08dh,00eh,03eh,008h	;a188   GOSUB2110
	defb 000h
l7280_fin:
; Pone F(5) a 1 en la VRAM: ACT2.BAS lo mira al empezar y sigue en la escuela
l7285:	defw l7285_fin,7285		;a18d   7285
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;a191   SETPAGE,0:
	defb 0c6h,020h,00ch,005h,070h,02ch,012h,03ah	;a199   VPOKE &H7005,1:
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a1a1   SETPAGE,3:
	defb 09fh,03ah	;a1a9   CLS:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;a1ab   _CLRSD:
	defb 08ah,022h,041h,043h,054h,032h,02eh,042h,041h,053h,022h	;a1b2   RUN"ACT2.BAS"
	defb 000h
l7285_fin:


; ===== EL PACTO: SUS DIBUJOS =====
; Las rutinas del pacto
l7500:	defw l7500_fin,7500		;a1be   7500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,061h	;a1c2   '#a
	defb 000h
l7500_fin:

pacto_el:
; El, de frente
l7510:	defw l7510_fin,7510		;a1c8   7510
	defb 0d6h,028h,00fh,068h,02ch,011h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh,020h	;a1cc   COPY(104,0)-(167,63),2TO(96,32),3:
	defb 029h,02ch,014h,03ah	;a1e4
	defb 08eh	;a1e8   RETURN
	defb 000h
l7510_fin:

pacto_cuchillo:
; El cuchillo sube desde abajo
l7520:	defw l7520_fin,7520		;a1ea   7520
	defb 082h,049h,0efh,00fh,030h,0d9h,00fh,04fh,03ah	;a1ee   FORI=48TO79:
	defb 0d6h,028h,00fh,068h,02ch,011h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,078h,029h	;a1f7   COPY(104,0)-(167,63),2TO(0,120),0:
	defb 02ch,011h,03ah	;a20f
	defb 0d6h,028h,00fh,048h,02ch,00fh,030h,029h,0f2h,028h,00fh,067h,02ch,049h,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh,0e7h	;a212   COPY(72,48)-(103,I),2TO(32,231-I),0,TPSET:
	defb 0f2h,049h,029h,02ch,011h,02ch,054h,0c2h,03ah	;a22a
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,03fh,02ch,00fh,0b7h,029h,02ch,011h,0d9h,028h,00fh,060h,02ch,00fh,020h	;a233   COPY(0,120)-(63,183),0TO(96,32),3:
	defb 029h,02ch,014h,03ah	;a24b
	defb 083h,03ah	;a24f   NEXT:
	defb 08eh	;a251   RETURN
	defb 000h
l7520_fin:

pacto_corta:
; Se lleva el cuchillo al dedo
l7530:	defw l7530_fin,7530		;a253   7530
	defb 020h,0d6h,028h,00fh,0a8h,02ch,011h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,01fh,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh	;a257    COPY(168,0)-(231,31),2TO(96,64),3:
	defb 040h,029h,02ch,014h,03ah	;a26f
	defb 057h,0efh,00fh,064h,03ah	;a274   W=100:
	defb 08dh,00eh,012h,002h	;a279   GOSUB530
	defb 000h
l7530_fin:
; Corta
l7540:	defw l7540_fin,7540		;a27e   7540
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,020h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh	;a282   COPY(168,32)-(231,63),2TO(96,64),3:
	defb 040h,029h,02ch,014h,03ah	;a29a
	defb 057h,0efh,00fh,028h,03ah	;a29f   W=40:
	defb 08dh,00eh,012h,002h,03ah	;a2a4   GOSUB530:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h	;a2a9   _SOUT(&H2D)
	defb 000h
l7540_fin:
; Y ensenia la sangre
l7550:	defw l7550_fin,7550		;a2b4   7550
	defb 0d6h,028h,00fh,068h,02ch,00fh,020h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh	;a2b8   COPY(104,32)-(167,63),2TO(96,64),3:
	defb 040h,029h,02ch,014h,03ah	;a2d0
	defb 057h,0efh,01ch,02ch,001h,03ah	;a2d5   W=300:
	defb 08dh,00eh,012h,002h,03ah	;a2db   GOSUB530:
	defb 08eh	;a2e0   RETURN
	defb 000h
l7550_fin:

pacto_rayo:
; Dos planos montados fuera de la vista: rayas blancas y la cara de el
l7560:	defw l7560_fin,7560		;a2e2   7560
	defb 020h,0d6h,028h,011h,02ch,00fh,058h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,097h,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,050h	;a2e6    COPY(0,88)-(223,151),2TO(0,80),2:
	defb 029h,02ch,013h,03ah	;a2fe
	defb 0d2h,050h,041h,047h,045h,02ch,013h,03ah	;a302   SETPAGE,2:
	defb 0afh,028h,011h,02ch,00fh,090h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,0cfh,029h,02ch,011h,02ch,042h,046h,03ah	;a30a   LINE(0,144)-(223,207),0,BF:
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;a31f   SETPAGE,3
	defb 000h
l7560_fin:
; La cara, sobre negro
l7570:	defw l7570_fin,7570		;a327   7570
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,047h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,050h,02ch,00fh,090h,029h	;a32b   COPY(0,0)-(71,63),2TO(80,144),2:
	defb 02ch,013h,03ah	;a343
	defb 0d6h,028h,00fh,0e8h,02ch,011h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,00fh,029h,02ch,013h,0d9h,028h,00fh,048h,02ch,00fh,0a8h	;a346   COPY(232,0)-(247,15),2TO(72,168),2
	defb 029h,02ch,013h	;a35e
	defb 000h
l7570_fin:
; Primero la cara
l7580:	defw l7580_fin,7580		;a362   7580
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,047h,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh,020h,029h	;a366   COPY(0,0)-(71,63),2TO(96,32),3:
	defb 02ch,014h,03ah	;a37e
	defb 057h,0efh,01ch,0bch,002h,03ah	;a381   W=700:
	defb 08dh,00eh,012h,002h,03ah	;a387   GOSUB530:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h	;a38c   _SOUT(&H23)
	defb 000h
l7580_fin:
; Luego el fogonazo
l7590:	defw l7590_fin,7590		;a397   7590
	defb 0d6h,028h,011h,02ch,00fh,050h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,08fh,029h,02ch,013h,0d9h,028h,00fh,010h,02ch,00fh,020h	;a39b   COPY(0,80)-(223,143),2TO(16,32),3:
	defb 029h,02ch,014h,03ah	;a3b3
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,067h,02ch,00fh,02fh,029h,02ch,013h,0d9h,028h,00fh,050h,02ch,00fh	;a3b7   COPY(72,16)-(103,47),2TO(80,48),3
	defb 030h,029h,02ch,014h	;a3cf
	defb 000h
l7590_fin:
; Y los ojos
l7600:	defw l7600_fin,7600		;a3d4   7600
	defb 0d6h,028h,00fh,048h,02ch,011h,029h,0f2h,028h,00fh,067h,02ch,00fh,00fh,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh,0a8h	;a3d8   COPY(72,0)-(103,15),2TO(96,168),2:
	defb 029h,02ch,013h,03ah	;a3f0
	defb 0d6h,028h,011h,02ch,00fh,090h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,0cfh,029h,02ch,013h,0d9h,028h,00fh,010h,02ch,00fh,020h	;a3f4   COPY(0,144)-(223,207),2TO(16,32),3:
	defb 029h,02ch,014h,03ah	;a40c
	defb 057h,0efh,01ch,02ch,001h,03ah	;a410   W=300:
	defb 08dh,00eh,012h,002h,03ah	;a416   GOSUB530:
	defb 0d6h,028h,00fh,010h,02ch,00fh,018h,029h,0f2h,028h,00fh,02fh,02ch,00fh,027h,029h,02ch,013h,0d9h,028h,00fh,070h,02ch,00fh	;a41b   COPY(16,24)-(47,39),2TO(112,56),3:
	defb 038h,029h,02ch,014h,03ah	;a433
	defb 08eh	;a438   RETURN
	defb 000h
l7600_fin:

pacto_dedo:
; El dedo con sangre
l7610:	defw l7610_fin,7610		;a43a   7610
	defb 0d6h,028h,00fh,0e8h,02ch,00fh,010h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,027h,029h,02ch,013h,0d9h,028h,00fh,090h,02ch,00fh	;a43e   COPY(232,16)-(247,39),2TO(144,72),3,TPSET:
	defb 048h,029h,02ch,014h,02ch,054h,0c2h,03ah	;a456
	defb 08eh	;a45e   RETURN
	defb 000h
l7610_fin:

pacto_boca:
; La boca, sonriendo
l7620:	defw l7620_fin,7620		;a460   7620
	defb 0d6h,028h,00fh,010h,02ch,00fh,040h,029h,0f2h,028h,00fh,01fh,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,078h,02ch,00fh	;a464   COPY(16,64)-(31,79),2TO(120,64),3:
	defb 040h,029h,02ch,014h,03ah	;a47c
	defb 08eh	;a481   RETURN
	defb 000h
l7620_fin:

pacto_boca_2:
; Y ya sin sonreir
l7630:	defw l7630_fin,7630		;a483   7630
	defb 0d6h,028h,011h,02ch,00fh,040h,029h,0f2h,028h,00fh,00fh,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,078h,02ch,00fh,040h	;a487   COPY(0,64)-(15,79),2TO(120,64),3:
	defb 029h,02ch,014h,03ah	;a49f
	defb 08eh	;a4a3   RETURN
	defb 000h
l7630_fin:

; No hay mas lineas
	defw 00000h		;a4a5
