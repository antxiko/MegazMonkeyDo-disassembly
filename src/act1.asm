; MEGAZ MONKEY DO - MSX2 (MONKEYDO, COMPILE, 1989) - ACT1.BAS: la clase, el samurai y el hospital, 393 lineas
; El mismo programa, solo en texto: src/act1.bas. Generado por tools/programa.py con las notas de src/act1.notes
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
;   GX    columna de la letra; en las animaciones, por donde va lo que se mueve
;   GY    fila de la letra; en las animaciones, el otro borde
;   HP    cuantas veces se puede huir del samurai: cinco
;   I     cuentas; en los menus, 0 el teclado y 1 el mando
;   I$    el nombre de una opcion, segun se lee
;   I2    cuentas, por fuera de las que ya usan I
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
;   X2    el punto de la pantalla donde cae la letra
;   Y2    su fila, en puntos

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; ===== PREPARAR LA PANTALLA =====
; SCREEN 5 con la pagina 3 a la vista; la memoria desde D400, para los colores de A1.PL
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
	defb 020h,0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f6h,00ch,0bfh,000h	;803a    VDP(1)=VDP(1)AND&HBF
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
	defb 020h,05fh,050h,053h,047h,049h,04eh,054h,028h,012h,029h,03ah	;8063    _PSGINT(1):
	defb 05fh,043h,04ch,052h,053h,044h	;806f   _CLRSD
	defb 000h
l50_fin:
; A cargar letras y colores
l90:	defw l90_fin,90		;8076   90
	defb 089h,00eh,0e8h,003h	;807a   GOTO1000
	defb 000h
l90_fin:
; A la primera escena
l100:	defw l100_fin,100		;807f   100
	defb 020h,089h,020h,00eh,088h,013h	;8083    GOTO 5000
	defb 000h
l100_fin:


; ===== ESCRIBIR UN MENSAJE =====

mensaje:
; Escribe M$ letra a letra en tres renglones de 23. Dentro van ordenes: 0 borra, 1 cambia de renglon y 2 hace una pausa
l200:	defw l200_fin,200		;808a   200
	defb 03ah,08fh,0e6h,020h,0d2h,0afh,0beh,0b0h,0bch,0deh	;808e   ' メッセーシ゛
	defb 000h
l200_fin:
;     Mensajes
; Empieza arriba a la izquierda
l210:	defw l210_fin,210		;8099   210
	defb 04dh,058h,0efh,012h,03ah	;809d   MX=1:
	defb 04dh,059h,0efh,012h	;80a2   MY=1
	defb 000h
l210_fin:

mensaje_letra:
; Las que quedan
l220:	defw l220_fin,220		;80a7   220
	defb 04dh,04dh,0efh,0ffh,092h,028h,04dh,024h,029h	;80ab   MM=LEN(M$)
	defb 000h
l220_fin:
; No queda ninguna
l230:	defw l230_fin,230		;80b5   230
	defb 08bh,04dh,04dh,0efh,011h,0dah	;80b9   IFMM=0THEN
	defb 08eh	;80bf   RETURN
	defb 000h
l230_fin:
; La primera
l240:	defw l240_fin,240		;80c1   240
	defb 04dh,031h,024h,0efh,0ffh,081h,028h,04dh,024h,02ch,012h,029h	;80c5   M1$=LEFT$(M$,1)
	defb 000h
l240_fin:
; Las seis que no se dibujan como las demas: las tres ordenes, el espacio, la coma y el punto
l245:	defw l245_fin,245		;80d2   245
	defb 047h,058h,0efh,0e5h,028h,022h,030h,031h,032h,020h,0a4h,0a1h,022h,02ch,04dh,031h,024h,029h,03ah	;80d6   GX=INSTR("012 、。",M1$):
	defb 095h,047h,058h,089h,00eh,0fah,000h,02ch,00eh,004h,001h,02ch,00eh,00eh,001h,02ch,00eh,018h,001h,02ch,00eh,022h,001h,02ch	;80e9   ONGXGOTO250,260,270,280,290,290
	defb 00eh,022h,001h	;8101
	defb 000h
l245_fin:
; Una letra normal
l248:	defw l248_fin,248		;8105   248
	defb 089h,00eh,02ch,001h	;8109   GOTO300
	defb 000h
l248_fin:
; Un 0: borra los tres renglones
l250:	defw l250_fin,250		;810e   250
	defb 0afh,028h,00fh,018h,02ch,00fh,088h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;8112   LINE(24,136)-(231,191),0,BF:
	defb 089h,00eh,054h,001h	;8128   GOTO340
	defb 000h
l250_fin:
; Un 1: al renglon de abajo; desde el tercero, hay que subir el texto
l260:	defw l260_fin,260		;812d   260
	defb 04dh,058h,0efh,012h,03ah	;8131   MX=1:
	defb 04dh,059h,0efh,04dh,059h,0f1h,012h,03ah	;8136   MY=MY+1:
	defb 08bh,04dh,059h,0eeh,014h,0dah	;813e   IFMY>3THEN
	defb 04dh,024h,0efh,0ffh,082h,028h,04dh,024h,02ch,04dh,04dh,0f2h,012h,029h,03ah	;8144   M$=RIGHT$(M$,MM-1):
	defb 089h,00eh,0d6h,001h	;8153   GOTO470
	defb 03ah,0a1h,089h,00eh,054h,001h	;8157   ELSEGOTO340
	defb 000h
l260_fin:
; Un 2: una pausa, que se salta con la barra o el boton
l270:	defw l270_fin,270		;815e   270
	defb 057h,0efh,00fh,03ch,03ah	;8162   W=60:
	defb 08dh,00eh,0f4h,001h,03ah	;8167   GOSUB500:
	defb 089h,00eh,054h,001h	;816c   GOTO340
	defb 000h
l270_fin:
; Un espacio: al principio de un renglon no cuenta
l280:	defw l280_fin,280		;8171   280
	defb 08bh,04dh,058h,0efh,012h,0dah	;8175   IFMX=1THEN
	defb 089h,00eh,054h,001h	;817b   GOTO340
	defb 03ah,0a1h,089h,00eh,04ah,001h	;817f   ELSEGOTO330
	defb 000h
l280_fin:
; Una coma o un punto nunca abren renglon: vuelven al final del anterior
l290:	defw l290_fin,290		;8186   290
	defb 08bh,04dh,058h,0efh,012h,0dah	;818a   IFMX=1THEN
	defb 04dh,058h,0efh,00fh,018h,03ah	;8190   MX=24:
	defb 04dh,059h,0efh,04dh,059h,0f2h,012h	;8196   MY=MY-1
	defb 000h
l290_fin:
; Los dibujos de las letras empiezan en el caracter 64: 32 por fila, de 8 x 16
l300:	defw l300_fin,300		;819e   300
	defb 04dh,043h,0efh,0ffh,095h,028h,04dh,031h,024h,029h,0f2h,00fh,01fh	;81a2   MC=ASC(M1$)-31
	defb 000h
l300_fin:
; Columna y fila del dibujo. Las dos primeras filas son los kanji de la escena, puestos en el sitio de las letras latinas
l310:	defw l310_fin,310		;81b0   310
	defb 047h,058h,0efh,04dh,043h,0fbh,00fh,020h,0f2h,012h,03ah	;81b4   GX=MCMOD32-1:
	defb 047h,059h,0efh,04dh,043h,0fch,00fh,020h,0f2h,012h	;81bf   GY=MC\32-1
	defb 000h
l310_fin:
; El resto 0 es la ultima columna de la fila de antes
l315:	defw l315_fin,315		;81ca   315
	defb 08bh,047h,058h,0f0h,011h,0dah	;81ce   IFGX<0THEN
	defb 047h,058h,0efh,00fh,01fh,03ah	;81d4   GX=31:
	defb 047h,059h,0efh,047h,059h,0f2h,012h	;81da   GY=GY-1
	defb 000h
l315_fin:
; En puntos; en la pantalla hay un punto de aire entre letras y dos entre renglones
l318:	defw l318_fin,318		;81e2   318
	defb 047h,058h,0efh,047h,058h,0f3h,019h,03ah	;81e6   GX=GX*8:
	defb 047h,059h,0efh,047h,059h,0f3h,00fh,010h,03ah	;81ee   GY=GY*16:
	defb 058h,032h,0efh,04dh,058h,0f3h,019h,0f1h,04dh,058h,0f1h,00fh,00fh,03ah	;81f7   X2=MX*8+MX+15:
	defb 059h,032h,0efh,04dh,059h,0f3h,00fh,010h,0f1h,00fh,078h,0f1h,028h,04dh,059h,0f2h,012h,029h,0f3h,013h	;8205   Y2=MY*16+120+(MY-1)*2
	defb 000h
l318_fin:
; Copia la letra desde la pagina 0, sin su fondo
l320:	defw l320_fin,320		;821a   320
	defb 0d6h,028h,047h,058h,02ch,047h,059h,029h,0f2h,028h,047h,058h,0f1h,018h,02ch,047h,059h,0f1h,00fh,00fh,029h,02ch,011h,0d9h	;821e   COPY(GX,GY)-(GX+7,GY+15),0TO(X2,Y2),3,TPSET
	defb 028h,058h,032h,02ch,059h,032h,029h,02ch,014h,02ch,054h,0c2h	;8236
	defb 000h
l320_fin:
; A la columna siguiente, y tras la 23, al otro renglon
l330:	defw l330_fin,330		;8243   330
	defb 04dh,058h,0efh,04dh,058h,0f1h,012h,03ah	;8247   MX=MX+1:
	defb 08bh,04dh,058h,0eeh,00fh,017h,0dah	;824f   IFMX>23THEN
	defb 04dh,059h,0efh,04dh,059h,0f1h,012h,03ah	;8256   MY=MY+1:
	defb 04dh,058h,0efh,012h	;825e   MX=1
	defb 000h
l330_fin:
; Tras el tercero, a subir el texto
l335:	defw l335_fin,335		;8263   335
	defb 08bh,04dh,059h,0eeh,014h,0dah	;8267   IFMY>3THEN
	defb 020h,00eh,0d6h,001h	;826d    470
	defb 000h
l335_fin:
; Quita la letra escrita
l340:	defw l340_fin,340		;8272   340
	defb 04dh,024h,0efh,0ffh,082h,028h,04dh,024h,02ch,04dh,04dh,0f2h,012h,029h	;8276   M$=RIGHT$(M$,MM-1)
	defb 000h
l340_fin:
; Mira la que viene
l350:	defw l350_fin,350		;8285   350
	defb 04dh,031h,024h,0efh,0ffh,081h,028h,04dh,024h,02ch,012h,029h	;8289   M1$=LEFT$(M$,1)
	defb 000h
l350_fin:
; El dakuten y el handakuten van encima de la que se acaba de poner
l360:	defw l360_fin,360		;8296   360
	defb 08bh,04dh,031h,024h,0efh,022h,0deh,022h,0f7h,04dh,031h,024h,0efh,022h,0dfh,022h,0dah	;829a   IFM1$="゛"ORM1$="゜"THEN
	defb 089h,00eh,090h,001h	;82ab   GOTO400
	defb 000h
l360_fin:
; Apagada: con ella, la barra cortaria el mensaje
l380:	defw l380_fin,380		;82b0   380
	defb 03ah,08fh,0e6h,049h,046h,053h,054h,052h,049h,047h,028h,04eh,029h,054h,048h,045h,04eh,052h,045h,054h,055h,052h,04eh	;82b4   'IFSTRIG(N)THENRETURN
	defb 000h
l380_fin:
; Otra letra
l390:	defw l390_fin,390		;82cc   390
	defb 089h,020h,00eh,0dch,000h	;82d0   GOTO 220
	defb 000h
l390_fin:
; El signo: su dibujo esta en el juego como una letra mas
l400:	defw l400_fin,400		;82d6   400
	defb 04dh,043h,0efh,0ffh,095h,028h,04dh,031h,024h,029h,0f2h,00fh,01fh	;82da   MC=ASC(M1$)-31
	defb 000h
l400_fin:
; Vuelve a la columna de la letra anterior
l410:	defw l410_fin,410		;82e8   410
	defb 047h,058h,0efh,04dh,043h,0fbh,00fh,020h,0f2h,012h,03ah	;82ec   GX=MCMOD32-1:
	defb 047h,059h,0efh,04dh,043h,0fch,00fh,020h,0f2h,012h,03ah	;82f7   GY=MC\32-1:
	defb 04dh,058h,0efh,04dh,058h,0f2h,012h,03ah	;8302   MX=MX-1:
	defb 08bh,04dh,058h,0f0h,012h,0dah	;830a   IFMX<1THEN
	defb 04dh,059h,0efh,04dh,059h,0f2h,012h,03ah	;8310   MY=MY-1:
	defb 04dh,058h,0efh,00fh,017h	;8318   MX=23
	defb 000h
l410_fin:
; La misma cuenta de la ultima columna
l415:	defw l415_fin,415		;831e   415
	defb 08bh,047h,058h,0f0h,011h,0dah	;8322   IFGX<0THEN
	defb 047h,058h,0efh,00fh,01fh,03ah	;8328   GX=31:
	defb 047h,059h,0efh,047h,059h,0f2h,012h	;832e   GY=GY-1
	defb 000h
l415_fin:
; El mismo sitio en puntos
l418:	defw l418_fin,418		;8336   418
	defb 047h,058h,0efh,047h,058h,0f3h,019h,03ah	;833a   GX=GX*8:
	defb 047h,059h,0efh,047h,059h,0f3h,00fh,010h,03ah	;8342   GY=GY*16:
	defb 058h,032h,0efh,04dh,058h,0f3h,019h,0f1h,04dh,058h,0f1h,00fh,00fh,03ah	;834b   X2=MX*8+MX+15:
	defb 059h,032h,0efh,04dh,059h,0f3h,00fh,010h,0f1h,00fh,078h,0f1h,028h,04dh,059h,0f2h,012h,029h,0f3h,013h	;8359   Y2=MY*16+120+(MY-1)*2
	defb 000h
l418_fin:
; Lo mezcla con OR, para no borrar la letra que hay debajo
l420:	defw l420_fin,420		;836e   420
	defb 0d6h,028h,047h,058h,02ch,047h,059h,029h,0f2h,028h,047h,058h,0f1h,018h,02ch,047h,059h,0f1h,00fh,00fh,029h,02ch,011h,0d9h	;8372   COPY(GX,GY)-(GX+7,GY+15),0TO(X2,Y2),3,TOR
	defb 028h,058h,032h,02ch,059h,032h,029h,02ch,014h,02ch,0d9h,052h	;838a
	defb 000h
l420_fin:
; Y sigue donde iba
l430:	defw l430_fin,430		;8397   430
	defb 04dh,058h,0efh,04dh,058h,0f1h,012h,03ah	;839b   MX=MX+1:
	defb 08bh,04dh,058h,0eeh,00fh,017h,0dah	;83a3   IFMX>23THEN
	defb 04dh,059h,0efh,04dh,059h,0f1h,012h,03ah	;83aa   MY=MY+1:
	defb 04dh,058h,0efh,012h	;83b2   MX=1
	defb 000h
l430_fin:
; Quita dos: la letra y su signo
l440:	defw l440_fin,440		;83b7   440
	defb 04dh,024h,0efh,0ffh,082h,028h,04dh,024h,02ch,04dh,04dh,0f2h,013h,029h	;83bb   M$=RIGHT$(M$,MM-2)
	defb 000h
l440_fin:
; Tras el tercer renglon, a subir
l450:	defw l450_fin,450		;83ca   450
	defb 08bh,04dh,059h,0eeh,014h,0dah	;83ce   IFMY>3THEN
	defb 020h,00eh,0d6h,001h	;83d4    470
	defb 000h
l450_fin:
; Otra letra
l460:	defw l460_fin,460		;83d9   460
	defb 089h,020h,00eh,0dch,000h	;83dd   GOTO 220
	defb 000h
l460_fin:
; Sube el texto dos puntos, nueve veces: un renglon entero
l470:	defw l470_fin,470		;83e3   470
	defb 082h,049h,0efh,011h,0d9h,019h,03ah	;83e7   FORI=0TO8:
	defb 0d6h,028h,00fh,018h,02ch,00fh,08ah,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,014h,0d9h,028h,00fh,018h,02ch,00fh	;83ee   COPY(24,138)-(231,191),3TO(24,136),3
	defb 088h,029h,02ch,014h	;8406
	defb 000h
l470_fin:
; Limpia el ultimo renglon y sigue escribiendo en el
l480:	defw l480_fin,480		;840b   480
	defb 0afh,028h,00fh,018h,02ch,00fh,0bbh,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;840f   LINE(24,187)-(231,191),0,BF:
	defb 083h,03ah	;8425   NEXT:
	defb 04dh,058h,0efh,012h,03ah	;8427   MX=1:
	defb 04dh,059h,0efh,014h,03ah	;842c   MY=3:
	defb 089h,00eh,0dch,000h	;8431   GOTO220
	defb 000h
l480_fin:


; ===== ESPERAR =====

espera_o_boton:
; Espera W vueltas; la barra o el boton la cortan
l500:	defw l500_fin,500		;8436   500
	defb 03ah,08fh,0e6h,020h,057h,041h,049h,054h	;843a   ' WAIT
	defb 000h
l500_fin:
; Mira los dos mandos en cada vuelta
l510:	defw l510_fin,510		;8443   510
	defb 082h,057h,031h,0efh,011h,0d9h,057h,03ah	;8447   FORW1=0TOW:
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;844f   FORI=0TO1:
	defb 08bh,0ffh,0a3h,028h,049h,029h,0f0h,0eeh,011h,0dah	;8456   IFSTRIG(I)<>0THEN
	defb 057h,031h,0efh,057h	;8460   W1=W
	defb 000h
l510_fin:
; W1 llega a W antes de tiempo si se ha pulsado
l520:	defw l520_fin,520		;8465   520
	defb 083h,03ah	;8469   NEXT:
	defb 083h,03ah	;846b   NEXT:
	defb 08eh	;846d   RETURN
	defb 000h
l520_fin:

espera:
; La misma espera, sin poder cortarla
l530:	defw l530_fin,530		;846f   530
	defb 082h,057h,031h,0efh,011h,0d9h,057h,03ah	;8473   FORW1=0TOW:
	defb 083h,03ah	;847b   NEXT:
	defb 08eh	;847d   RETURN
	defb 000h
l530_fin:

nada:
; Aqui viene Control-Stop: se queda como estaba
l590:	defw l590_fin,590		;847f   590
	defb 08eh	;8483   RETURN
	defb 000h
l590_fin:


; ===== LA MUSICA =====

musica:
; Cambia de musica: SN dice cual
l600:	defw l600_fin,600		;8485   600
	defb 03ah,08fh,0e6h,020h,053h,04fh,055h,04eh,044h,020h,043h,041h,04ch,04ch	;8489   ' SOUND CALL
	defb 000h
l600_fin:
; Apaga la que suena, espera a que se calle y corta
l610:	defw l610_fin,610		;8498   610
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,028h,029h,03ah	;849c   _MGSND(4,&H80,40):
	defb 057h,0efh,01ch,0e8h,003h,03ah	;84ad   W=1000:
	defb 08dh,00eh,012h,002h,03ah	;84b3   GOSUB530:
	defb 05fh,043h,04ch,052h,053h,044h	;84b8   _CLRSD
	defb 000h
l610_fin:
; Con 0, silencio
l615:	defw l615_fin,615		;84bf   615
	defb 08bh,053h,04eh,0efh,011h,0dah	;84c3   IFSN=0THEN
	defb 08eh	;84c9   RETURN
	defb 000h
l615_fin:
; SI vale siempre 0: la musica entra de golpe
l620:	defw l620_fin,620		;84cb   620
	defb 08bh,053h,049h,0efh,011h,0dah	;84cf   IFSI=0THEN
	defb 05fh,053h,04fh,055h,054h,028h,053h,04eh,02ch,011h,029h,03ah	;84d5   _SOUT(SN,0):
	defb 08eh	;84e1   RETURN
	defb 000h
l620_fin:
; Con SI, entraria poco a poco. No pasa nunca
l630:	defw l630_fin,630		;84e3   630
	defb 05fh,053h,04fh,055h,054h,028h,053h,04eh,02ch,011h,029h,03ah	;84e7   _SOUT(SN,0):
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,00fh,000h,02ch,053h,049h,029h,03ah	;84f3   _MGSND(4,&HF,SI):
	defb 08eh	;8504   RETURN
	defb 000h
l630_fin:
; Para los ruidos
l700:	defw l700_fin,700		;8506   700   (nadie salta aqui)
	defb 03ah,08fh,0e6h,020h,053h,045h,020h,043h,041h,04ch,04ch	;850a   ' SE CALL
	defb 000h
l700_fin:
; Los programas ponen el _SOUT directamente: aqui no se llega
l720:	defw l720_fin,720		;8516   720   (nadie salta aqui)
	defb 05fh,053h,04fh,055h,054h,028h,053h,04eh,029h,03ah	;851a   _SOUT(SN):
	defb 08eh	;8524   RETURN
	defb 000h
l720_fin:


; ===== SI FALLA EL DISCO =====

error_de_disco:
; Cualquier error del BASIC acaba aqui
l800:	defw l800_fin,800		;8526   800
	defb 03ah,08fh,0e6h,020h,045h,052h,052h,04fh,052h	;852a   ' ERROR
	defb 000h
l800_fin:
; Enciende la pantalla, por si estaba apagada
l805:	defw l805_fin,805		;8534   805
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f7h,00ch,040h,000h	;8538   VDP(1)=VDP(1)OR&H40
	defb 000h
l805_fin:
; 70: no hay disco en la unidad
l810:	defw l810_fin,810		;8546   810
	defb 08bh,0e2h,0efh,00fh,046h,0dah	;854a   IFERR=70THEN
	defb 00eh,052h,003h	;8550   850
	defb 000h
l810_fin:
; 53: el fichero no esta
l820:	defw l820_fin,820		;8554   820
	defb 08bh,0e2h,0efh,00fh,035h,0dah	;8558   IFERR=53THEN
	defb 00eh,05ch,003h	;855e   860
	defb 000h
l820_fin:
; 69: no se puede leer
l830:	defw l830_fin,830		;8562   830
	defb 08bh,0e2h,0efh,00fh,045h,0dah	;8566   IFERR=69THEN
	defb 00eh,066h,003h	;856c   870
	defb 000h
l830_fin:
; Con los demas no hay arreglo: que el BASIC lo ensenie y pare
l840:	defw l840_fin,840		;8570   840
	defb 095h,0a6h,089h,00eh,000h,000h	;8574   ONERRORGOTO0
	defb 000h
l840_fin:
; Pide que se meta el disco
l850:	defw l850_fin,850		;857b   850
	defb 04dh,024h,0efh,022h,030h,0c3h,0deh,0a8h,0bdh,0b8h,096h,0deh,020h,0eah,092h,08fh,0e3h,092h,0efh,09eh,0fdh,0a1h,031h,032h	;857f   M$="0テ゛ィスクか゛ はいっていません。12テ゛ィスクをいれて、キーをおしてくた゛さい。":
	defb 0c3h,0deh,0a8h,0bdh,0b8h,086h,092h,0fah,0e3h,0a4h,0b7h,0b0h,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h,03ah	;8597
	defb 08dh,00eh,0c8h,000h,03ah	;85af   GOSUB200:
	defb 089h,00eh,070h,003h	;85b4   GOTO880
	defb 000h
l850_fin:
;     No hay disco. / Mete el disco y pulsa una tecla.
; El disco no es: lo dice y va a la 88080, que no existe (el BASIC guarda una 8808 y una 0): se para con un error. Los otros actos dicen 880
l860:	defw l860_fin,860		;85b9   860
	defb 04dh,024h,0efh,022h,030h,0c3h,0deh,0a8h,0bdh,0b8h,096h,0deh,0e1h,096h,0deh,092h,0efh,09dh,0a1h,032h,031h,0c3h,0deh,0a8h	;85bd   M$="0テ゛ィスクか゛ちか゛います。21テ゛ィスクをいれて、キーをおしてくた゛さい。":
	defb 0bdh,0b8h,086h,092h,0fah,0e3h,0a4h,0b7h,0b0h,086h,095h,09ch,0e3h,098h,0e0h,0deh,09bh,092h,0a1h,022h,03ah	;85d5
	defb 08dh,00eh,0c8h,000h,03ah	;85ea   GOSUB200:
	defb 089h,00eh,068h,022h,00eh,000h,000h	;85ef   GOTO88080
	defb 000h
l860_fin:
;     Este disco no es. / Mete el disco y pulsa una tecla.
; "El disco esta roto. No hay nada que hacer", y lo repite para siempre
l870:	defw l870_fin,870		;85f7   870
	defb 04dh,024h,0efh,022h,030h,0c3h,0deh,0a8h,0bdh,0b8h,096h,0deh,09ah,0fch,0fah,0e3h,092h,0efh,09dh,021h,021h,031h,0c0h,0deh	;85fb   M$="0テ゛ィスクか゛こわれています!!1タ゛メタ゛、コリャ。":
	defb 0d2h,0c0h,0deh,0a4h,0bah,0d8h,0ach,0a1h,022h,03ah	;8613
	defb 08dh,00eh,0c8h,000h,03ah	;861d   GOSUB200:
	defb 089h,00eh,066h,003h	;8622   GOTO870
	defb 000h
l870_fin:
;     El disco esta roto!! / Nada, no hay manera.
; Con la barra, repite la orden que fallo
l880:	defw l880_fin,880		;8627   880
	defb 08bh,0ffh,0a3h,028h,04eh,029h,0dah	;862b   IFSTRIG(N)THEN
	defb 0a7h	;8632   RESUME
	defb 000h
l880_fin:
; Mientras no se pulse, aqui
l890:	defw l890_fin,890		;8634   890
	defb 089h,00eh,070h,003h	;8638   GOTO880
	defb 000h
l890_fin:


; ===== MOVER LA VENTANA =====
; Con el bloqueo de mayusculas puesto, los cursores mueven la ventana de ordenes
l900:	defw l900_fin,900		;863d   900
	defb 03ah,08fh,0e6h,057h,049h,04eh,044h,04fh,057h	;8641   'WINDOW
	defb 000h
l900_fin:
; La pinta entera en su sitio
l910:	defw l910_fin,910		;864b   910
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,05fh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h,028h	;864f   COPY(0,112)-(95,CM*8+127),0TO(CX*8,CY*8),3,TPSET
	defb 043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,02ch,054h,0c2h	;8667
	defb 000h
l910_fin:
; Teclado y mando
l920:	defw l920_fin,920		;8677   920
	defb 057h,0efh,011h,03ah	;867b   W=0:
	defb 057h,031h,0efh,011h,03ah	;867f   W1=0:
	defb 082h,049h,0efh,011h,0d9h,012h,03ah	;8684   FORI=0TO1:
	defb 053h,030h,0efh,0ffh,0a2h,028h,049h,029h	;868b   S0=STICK(I)
	defb 000h
l920_fin:
; Al quitar las mayusculas, vuelve al menu
l925:	defw l925_fin,925		;8694   925
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,011h,0dah	;8698   IFPEEK(&HFCAB)=0THEN
	defb 00eh,018h,006h	;86a3   1560
	defb 000h
l925_fin:
; Arriba, tambien en diagonal
l930:	defw l930_fin,930		;86a7   930
	defb 08bh,053h,030h,0efh,012h,0f7h,053h,030h,0efh,013h,0f7h,053h,030h,0efh,019h,0dah	;86ab   IFS0=1ORS0=2ORS0=8THEN
	defb 057h,0efh,0f2h,012h	;86bb   W=-1
	defb 000h
l930_fin:
; A la derecha
l940:	defw l940_fin,940		;86c0   940
	defb 08bh,053h,030h,0efh,013h,0f7h,053h,030h,0efh,014h,0f7h,053h,030h,0efh,015h,0dah	;86c4   IFS0=2ORS0=3ORS0=4THEN
	defb 057h,031h,0efh,012h	;86d4   W1=1
	defb 000h
l940_fin:
; Abajo
l950:	defw l950_fin,950		;86d9   950
	defb 08bh,053h,030h,0efh,015h,0f7h,053h,030h,0efh,016h,0f7h,053h,030h,0efh,017h,0dah	;86dd   IFS0=4ORS0=5ORS0=6THEN
	defb 057h,0efh,012h	;86ed   W=1
	defb 000h
l950_fin:
; A la izquierda
l960:	defw l960_fin,960		;86f1   960
	defb 08bh,053h,030h,0efh,017h,0f7h,053h,030h,0efh,018h,0f7h,053h,030h,0efh,019h,0dah	;86f5   IFS0=6ORS0=7ORS0=8THEN
	defb 057h,031h,0efh,0f2h,012h	;8705   W1=-1
	defb 000h
l960_fin:
; El otro
l963:	defw l963_fin,963		;870b   963
	defb 083h	;870f   NEXT
	defb 000h
l963_fin:
; Nadie la mueve
l965:	defw l965_fin,965		;8711   965
	defb 08bh,057h,0efh,011h,0f6h,057h,031h,0efh,011h,0dah	;8715   IFW=0ANDW1=0THEN
	defb 00eh,08eh,003h	;871f   910
	defb 000h
l965_fin:
; Devuelve el trozo de dibujo que tapaba, guardado en la pagina 0
l970:	defw l970_fin,970		;8723   970
	defb 0d6h,028h,00fh,060h,02ch,00fh,070h,029h,0f2h,028h,00fh,0bfh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h	;8727   COPY(96,112)-(191,CM*8+127),0TO(CX*8,CY*8),3
	defb 028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h	;873f
	defb 000h
l970_fin:
; El sitio nuevo
l975:	defw l975_fin,975		;874d   975
	defb 043h,059h,0efh,043h,059h,0f1h,057h,03ah	;8751   CY=CY+W:
	defb 043h,058h,0efh,043h,058h,0f1h,057h,031h	;8759   CX=CX+W1
	defb 000h
l975_fin:
; Sin salirse por la izquierda
l980:	defw l980_fin,980		;8762   980
	defb 08bh,043h,058h,0f0h,011h,0dah	;8766   IFCX<0THEN
	defb 043h,058h,0efh,011h	;876c   CX=0
	defb 000h
l980_fin:
; Ni por la derecha: la ventana mide 12 casillas de las 32
l982:	defw l982_fin,982		;8771   982
	defb 08bh,043h,058h,0eeh,00fh,014h,0dah	;8775   IFCX>20THEN
	defb 043h,058h,0efh,00fh,014h	;877c   CX=20
	defb 000h
l982_fin:
; Ni por abajo
l984:	defw l984_fin,984		;8782   984
	defb 08bh,043h,059h,0eeh,00fh,00eh,0dah	;8786   IFCY>14THEN
	defb 043h,059h,0efh,00fh,00eh	;878d   CY=14
	defb 000h
l984_fin:
; Ni por arriba
l986:	defw l986_fin,986		;8793   986
	defb 08bh,043h,059h,0f0h,011h,0dah	;8797   IFCY<0THEN
	defb 043h,059h,0efh,011h	;879d   CY=0
	defb 000h
l986_fin:
; Guarda el dibujo que va a tapar ahora
l988:	defw l988_fin,988		;87a2   988
	defb 0d6h,028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h,019h,0f1h,00fh,05fh,02ch,043h,059h	;87a6   COPY(CX*8,CY*8)-(CX*8+95,CY*8+CM*8+15),3TO(96,112),0
	defb 0f3h,019h,0f1h,043h,04dh,0f3h,019h,0f1h,00fh,00fh,029h,02ch,014h,0d9h,028h,00fh,060h,02ch,00fh,070h,029h,02ch,011h	;87be
	defb 000h
l988_fin:
; Y mientras sigan puestas, a mirar otra vez
l990:	defw l990_fin,990		;87d6   990
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,011h,0dah	;87da   IFPEEK(&HFCAB)=0THEN
	defb 00eh,018h,006h	;87e5   1560
	defb 03ah,0a1h,089h,00eh,08eh,003h	;87e8   ELSEGOTO910
	defb 000h
l990_fin:


; ===== CARGAR LO COMUN =====

prepara:
; Su comentario dice "ajustes iniciales"
l1000:	defw l1000_fin,1000		;87ef   1000
	defb 03ah,08fh,0e6h,020h,0bch,0aeh,0b7h,0beh,0afh,0c3h,0b2h	;87f3   ' ショキセッテイ
	defb 000h
l1000_fin:
;     Ajustes iniciales
; El canal 1, para escribir con PRINT sobre la pantalla grafica
l1010:	defw l1010_fin,1010		;87ff   1010
	defb 0b0h,022h,047h,052h,050h,03ah,022h,082h,09ch,0b3h,041h,053h,023h,012h	;8803   OPEN"GRP:"FOROUTPUTAS#1
	defb 000h
l1010_fin:
; Apagada: ahora los colores se cargan en la 1052
l1020:	defw l1020_fin,1020		;8812   1020
	defb 03ah,08fh,0e6h,042h,04ch,04fh,041h,044h,022h,041h,031h,02eh,050h,04ch,022h	;8816   'BLOAD"A1.PL"
	defb 000h
l1020_fin:
; Tambien; al quitarla se llevaron la F de FOR
l1030:	defw l1030_fin,1030		;8826   1030
	defb 03ah,08fh,0e6h,04fh,052h,049h,03dh,030h,054h,04fh,033h,031h,03ah,056h,050h,04fh,04bh,045h,026h,048h,037h,036h,038h,030h	;882a   'ORI=0TO31:VPOKE&H7680+I,PEEK(&HD400+I):NEXT:COLOR=RESTORE
	defb 02bh,049h,02ch,050h,045h,045h,04bh,028h,026h,048h,044h,034h,030h,030h,02bh,049h,029h,03ah,04eh,045h,058h,054h,03ah,043h	;8842
	defb 04fh,04ch,04fh,052h,03dh,052h,045h,053h,054h,04fh,052h,045h	;885a
	defb 000h
l1030_fin:
; Las letras y el marco de la ventana, descomprimidos en la pagina 0
l1040:	defw l1040_fin,1040		;8867   1040
	defb 020h,0d2h,050h,041h,047h,045h,02ch,014h,03ah	;886b    SETPAGE,3:
	defb 09fh,03ah	;8874   CLS:
	defb 0cfh,022h,041h,053h,043h,043h,02eh,043h,04fh,04dh,022h,02ch,053h,03ah	;8876   BLOAD"ASCC.COM",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,011h,02ch,011h,029h	;8884   _BIRON(3,0,0,0)
	defb 000h
l1040_fin:
; Repite un trozo de fondo liso cinco veces en la pagina 0: con el se borran las escenas
l1045:	defw l1045_fin,1045		;8894   1045
	defb 082h,049h,0efh,011h,0d9h,015h,03ah	;8898   FORI=0TO4:
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,077h,029h,02ch,011h,0d9h,028h,00fh,0c0h,02ch,049h	;889f   COPY(192,96)-(255,119),0TO(192,I*24+120),0:
	defb 0f3h,00fh,018h,0f1h,00fh,078h,029h,02ch,011h,03ah	;88b7
	defb 083h	;88c1   NEXT
	defb 000h
l1045_fin:
; Los kanji de este acto, a la pagina 0
l1050:	defw l1050_fin,1050		;88c3   1050
	defb 020h,0d2h,050h,041h,047h,045h,02ch,014h,03ah	;88c7    SETPAGE,3:
	defb 09fh,03ah	;88d0   CLS:
	defb 0cfh,022h,041h,043h,054h,031h,02eh,044h,041h,054h,022h,02ch,053h,03ah	;88d2   BLOAD"ACT1.DAT",S:
	defb 05fh,04bh,04fh,052h,04fh,04eh	;88e0   _KORON
	defb 000h
l1050_fin:
; Los 16 juegos de colores; pone el primero
l1052:	defw l1052_fin,1052		;88e7   1052
	defb 020h,0cfh,022h,041h,031h,02eh,050h,04ch,022h,03ah	;88eb    BLOAD"A1.PL":
	defb 08dh,00eh,0a2h,008h	;88f5   GOSUB2210
	defb 000h
l1052_fin:
; Pagina 3 otra vez
l1055:	defw l1055_fin,1055		;88fa   1055
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h	;88fe   SETPAGE3,3
	defb 000h
l1055_fin:
; Diez opciones y 21 avisos
l1110:	defw l1110_fin,1110		;8907   1110
	defb 086h,043h,04dh,024h,028h,00fh,00ah,029h,02ch,046h,028h,00fh,014h,029h	;890b   DIMCM$(10),F(20)
	defb 000h
l1110_fin:
; Todos los avisos a cero
l1115:	defw l1115_fin,1115		;891a   1115
	defb 082h,049h,0efh,011h,0d9h,00fh,014h,03ah	;891e   FORI=0TO20:
	defb 046h,028h,049h,029h,0efh,011h,03ah	;8926   F(I)=0:
	defb 083h	;892d   NEXT
	defb 000h
l1115_fin:
; Todas las variables nombradas de antemano: el BASIC las encuentra antes
l1120:	defw l1120_fin,1120		;892f   1120
	defb 043h,04dh,0efh,011h,03ah	;8933   CM=0:
	defb 043h,058h,0efh,012h,03ah	;8938   CX=1:
	defb 043h,059h,0efh,012h,03ah	;893d   CY=1:
	defb 053h,043h,0efh,011h,03ah	;8942   SC=0:
	defb 043h,030h,0efh,012h,03ah	;8947   C0=1:
	defb 043h,031h,0efh,012h,03ah	;894c   C1=1:
	defb 046h,028h,011h,029h,0efh,016h,03ah	;8951   F(0)=5:
	defb 057h,0efh,011h,03ah	;8958   W=0:
	defb 057h,031h,0efh,011h,03ah	;895c   W1=0:
	defb 053h,04eh,0efh,011h,03ah	;8961   SN=0:
	defb 053h,049h,0efh,011h,03ah	;8966   SI=0:
	defb 04dh,04dh,0efh,011h,03ah	;896b   MM=0:
	defb 04dh,043h,0efh,011h	;8970   MC=0
	defb 000h
l1120_fin:
; Las del texto, igual
l1125:	defw l1125_fin,1125		;8975   1125
	defb 04dh,058h,0efh,011h,03ah	;8979   MX=0:
	defb 04dh,059h,0efh,011h,03ah	;897e   MY=0:
	defb 047h,058h,0efh,011h,03ah	;8983   GX=0:
	defb 047h,059h,0efh,011h,03ah	;8988   GY=0:
	defb 058h,032h,0efh,011h,03ah	;898d   X2=0:
	defb 059h,032h,0efh,011h,03ah	;8992   Y2=0:
	defb 048h,050h,0efh,016h	;8997   HP=5
	defb 000h
l1125_fin:
; R#8 sin el bit 5: el color 0 vuelve a ser transparente. En los listados VDP(9) es el registro 8
l1130:	defw l1130_fin,1130		;899c   1130
	defb 0c8h,028h,01ah,029h,0efh,0c8h,028h,01ah,029h,0f6h,00ch,0dfh,000h	;89a0   VDP(9)=VDP(9)AND&HDF
	defb 000h
l1130_fin:
; Y con el bit 1: sin sprites, que aqui no se usan; el VDP copia mas deprisa
l1140:	defw l1140_fin,1140		;89ae   1140
	defb 0c8h,028h,01ah,029h,0efh,0c8h,028h,01ah,029h,0f7h,00ch,002h,000h	;89b2   VDP(9)=VDP(9)OR&H2
	defb 000h
l1140_fin:
; Listo
l1490:	defw l1490_fin,1490		;89c0   1490
	defb 089h,00eh,064h,000h	;89c4   GOTO100
	defb 000h
l1490_fin:


; ===== EL MENU DE ORDENES =====

menu:
; Ensenia CM ordenes, leidas de los DATA que se hayan elegido con RESTORE, y devuelve en SC la escogida
l1500:	defw l1500_fin,1500		;89c9   1500
	defb 03ah,08fh,0e6h,020h,043h,04fh,04dh,020h,0c3h,0b2h,0b7h,0deh	;89cd   ' COM テイキ゛
	defb 000h
l1500_fin:
;     Definir las ordenes
; Lee los nombres
l1510:	defw l1510_fin,1510		;89da   1510
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;89de   FORI=1TOCM:
	defb 087h,049h,024h,03ah	;89e6   READI$:
	defb 043h,04dh,024h,028h,049h,029h,0efh,049h,024h,03ah	;89ea   CM$(I)=I$:
	defb 083h	;89f4   NEXT
	defb 000h
l1510_fin:
; Se monta en la pagina 0, que no se ve; marcada, la primera
l1520:	defw l1520_fin,1520		;89f6   1520
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;89fa   SETPAGE,0:
	defb 043h,031h,0efh,012h,03ah	;8a02   C1=1:
	defb 043h,030h,0efh,012h	;8a07   C0=1
	defb 000h
l1520_fin:
; Un renglon vacio de ventana por cada orden
l1530:	defw l1530_fin,1530		;8a0c   1530
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;8a10   FORI=1TOCM:
	defb 0d6h,028h,011h,02ch,00fh,060h,029h,0f2h,028h,00fh,05fh,02ch,00fh,067h,029h,02ch,011h,0d9h,028h,011h,02ch,049h,0f3h,019h	;8a18   COPY(0,96)-(95,103),0TO(0,I*8+112),0:
	defb 0f1h,00fh,070h,029h,02ch,011h,03ah	;8a30
	defb 083h	;8a37   NEXT
	defb 000h
l1530_fin:
; Y el borde de abajo
l1535:	defw l1535_fin,1535		;8a39   1535
	defb 0d6h,028h,011h,02ch,00fh,068h,029h,0f2h,028h,00fh,05fh,02ch,00fh,06fh,029h,02ch,011h,0d9h,028h,011h,02ch,043h,04dh,0f3h	;8a3d   COPY(0,104)-(95,111),0TO(0,CM*8+120),0
	defb 019h,0f1h,00fh,078h,029h,02ch,011h	;8a55
	defb 000h
l1535_fin:
; Los nombres, con las letras del propio ordenador
l1540:	defw l1540_fin,1540		;8a5d   1540
	defb 082h,049h,0efh,012h,0d9h,043h,04dh,03ah	;8a61   FORI=1TOCM:
	defb 0c2h,028h,019h,02ch,049h,0f3h,019h,0f1h,00fh,070h,029h,03ah	;8a69   PSET(8,I*8+112):
	defb 091h,023h,012h,02ch,043h,04dh,024h,028h,049h,029h,03ah	;8a75   PRINT#1,CM$(I):
	defb 083h,03ah	;8a80   NEXT:
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;8a82   SETPAGE,3
	defb 000h
l1540_fin:
; Guarda lo que la ventana va a tapar
l1550:	defw l1550_fin,1550		;8a8a   1550
	defb 0d6h,028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h,019h,0f1h,00fh,05fh,02ch,043h,059h	;8a8e   COPY(CX*8,CY*8)-(CX*8+95,CY*8+CM*8+15),3TO(96,112),0
	defb 0f3h,019h,0f1h,043h,04dh,0f3h,019h,0f1h,00fh,00fh,029h,02ch,014h,0d9h,028h,00fh,060h,02ch,00fh,070h,029h,02ch,011h	;8aa6
	defb 000h
l1550_fin:
; Y la pone encima
l1560:	defw l1560_fin,1560		;8abe   1560
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,05fh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h,028h	;8ac2   COPY(0,112)-(95,CM*8+127),0TO(CX*8,CY*8),3,TPSET
	defb 043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,02ch,054h,0c2h	;8ada
	defb 000h
l1560_fin:
; Marca la orden cambiando sus colores con XOR
l1570:	defw l1570_fin,1570		;8aea   1570
	defb 0afh,028h,043h,058h,0f3h,019h,0f1h,019h,02ch,043h,059h,0f3h,019h,0f1h,043h,031h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h	;8aee   LINE(CX*8+8,CY*8+C1*8)-(CX*8+87,CY*8+C1*8+7),5,BF,XOR
	defb 019h,0f1h,00fh,057h,02ch,043h,059h,0f3h,019h,0f1h,043h,031h,0f3h,019h,0f1h,018h,029h,02ch,016h,02ch,042h,046h,02ch,0f8h	;8b06
	defb 000h
l1570_fin:
; Con las mayusculas puestas, a mover la ventana
l1575:	defw l1575_fin,1575		;8b1f   1575
	defb 08bh,0ffh,097h,028h,00ch,0abh,0fch,029h,0efh,012h,0dah	;8b23   IFPEEK(&HFCAB)=1THEN
	defb 00eh,084h,003h	;8b2e   900
	defb 000h
l1575_fin:
; Primero el teclado
l1580:	defw l1580_fin,1580		;8b32   1580
	defb 043h,030h,0efh,043h,031h,03ah	;8b36   C0=C1:
	defb 049h,0efh,011h	;8b3c   I=0
	defb 000h
l1580_fin:
; Cursores o palanca
l1582:	defw l1582_fin,1582		;8b40   1582
	defb 053h,030h,0efh,0ffh,0a2h,028h,049h,029h	;8b44   S0=STICK(I)
	defb 000h
l1582_fin:
; Las mayusculas, otra vez
l1585:	defw l1585_fin,1585		;8b4d   1585
	defb 08bh,020h,0ffh,097h,028h,00ch,0abh,0fch,029h,0f0h,0eeh,011h,0dah	;8b51   IF PEEK(&HFCAB)<>0THEN
	defb 00eh,084h,003h	;8b5e   900
	defb 000h
l1585_fin:
; Arriba
l1590:	defw l1590_fin,1590		;8b62   1590
	defb 08bh,053h,030h,0efh,012h,0dah	;8b66   IFS0=1THEN
	defb 043h,031h,0efh,043h,031h,0f2h,012h,03ah	;8b6c   C1=C1-1:
	defb 089h,00eh,05eh,006h	;8b74   GOTO1630
	defb 000h
l1590_fin:
; Abajo
l1600:	defw l1600_fin,1600		;8b79   1600
	defb 08bh,053h,030h,0efh,016h,0dah	;8b7d   IFS0=5THEN
	defb 043h,031h,0efh,043h,031h,0f1h,012h,03ah	;8b83   C1=C1+1:
	defb 089h,00eh,05eh,006h	;8b8b   GOTO1630
	defb 000h
l1600_fin:
; La barra o el boton eligen
l1610:	defw l1610_fin,1610		;8b90   1610
	defb 08bh,0ffh,0a3h,028h,049h,029h,0dah	;8b94   IFSTRIG(I)THEN
	defb 053h,043h,0efh,043h,031h,03ah	;8b9b   SC=C1:
	defb 089h,00eh,086h,006h	;8ba1   GOTO1670
	defb 000h
l1610_fin:
; Y luego el mando
l1615:	defw l1615_fin,1615		;8ba6   1615
	defb 049h,0efh,049h,0f1h,012h,03ah	;8baa   I=I+1:
	defb 08bh,049h,0eeh,012h,0dah	;8bb0   IFI>1THEN
	defb 00eh,02ch,006h	;8bb5   1580
	defb 000h
l1615_fin:
; Sigue mirando
l1620:	defw l1620_fin,1620		;8bb9   1620
	defb 089h,00eh,02eh,006h	;8bbd   GOTO1582
	defb 000h
l1620_fin:
; De la primera hacia arriba se pasa a la ultima
l1630:	defw l1630_fin,1630		;8bc2   1630
	defb 08bh,043h,031h,0f0h,012h,0dah	;8bc6   IFC1<1THEN
	defb 043h,031h,0efh,043h,04dh	;8bcc   C1=CM
	defb 000h
l1630_fin:
; Y al reves
l1640:	defw l1640_fin,1640		;8bd2   1640
	defb 08bh,043h,031h,0eeh,043h,04dh,0dah	;8bd6   IFC1>CMTHEN
	defb 043h,031h,0efh,012h	;8bdd   C1=1
	defb 000h
l1640_fin:
; Desmarca la de antes: el mismo XOR la deja como estaba
l1650:	defw l1650_fin,1650		;8be2   1650
	defb 0afh,028h,043h,058h,0f3h,019h,0f1h,019h,02ch,043h,059h,0f3h,019h,0f1h,043h,030h,0f3h,019h,029h,0f2h,028h,043h,058h,0f3h	;8be6   LINE(CX*8+8,CY*8+C0*8)-(CX*8+87,CY*8+C0*8+7),5,BF,XOR
	defb 019h,0f1h,00fh,057h,02ch,043h,059h,0f3h,019h,0f1h,043h,030h,0f3h,019h,0f1h,018h,029h,02ch,016h,02ch,042h,046h,02ch,0f8h	;8bfe
	defb 000h
l1650_fin:
; Y marca la nueva
l1660:	defw l1660_fin,1660		;8c17   1660
	defb 089h,00eh,022h,006h	;8c1b   GOTO1570
	defb 000h
l1660_fin:
; Elegida: devuelve el dibujo de debajo
l1670:	defw l1670_fin,1670		;8c20   1670
	defb 0d6h,028h,00fh,060h,02ch,00fh,070h,029h,0f2h,028h,00fh,0bfh,02ch,043h,04dh,0f3h,019h,0f1h,00fh,07fh,029h,02ch,011h,0d9h	;8c24   COPY(96,112)-(191,CM*8+127),0TO(CX*8,CY*8),3:
	defb 028h,043h,058h,0f3h,019h,02ch,043h,059h,0f3h,019h,029h,02ch,014h,03ah	;8c3c
	defb 08eh	;8c4a   RETURN
	defb 000h
l1670_fin:


; ===== BORRAR Y APAGAR =====

borra_escena:
; Quita la escena de izquierda a derecha, con un barrido
l2000:	defw l2000_fin,2000		;8c4c   2000
	defb 03ah,08fh,0e6h,020h,043h,04ch,053h	;8c50   ' CLS
	defb 000h
l2000_fin:
; De 8 en 8 puntos
l2010:	defw l2010_fin,2010		;8c58   2010
	defb 082h,049h,0efh,011h,0d9h,00fh,01eh	;8c5c   FORI=0TO30
	defb 000h
l2010_fin:
; Un bloque de fondo liso cada vez
l2020:	defw l2020_fin,2020		;8c64   2020
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,060h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0cfh,029h,02ch,011h,0d9h,028h,049h,0f3h,019h,02ch	;8c68   COPY(192,96)-(255,207),0TO(I*8,16),3,TPSET
	defb 00fh,010h,029h,02ch,014h,02ch,054h,0c2h	;8c80
	defb 000h
l2020_fin:
; Hasta el borde
l2030:	defw l2030_fin,2030		;8c89   2030
	defb 083h,03ah	;8c8d   NEXT:
	defb 08eh	;8c8f   RETURN
	defb 000h
l2030_fin:

borra_escena_ya:
; Quita la escena de golpe
l2040:	defw l2040_fin,2040		;8c91   2040
	defb 0afh,028h,00fh,010h,02ch,00fh,010h,029h,0f2h,028h,00fh,0efh,02ch,00fh,07fh,029h,02ch,011h,02ch,042h,046h,03ah	;8c95   LINE(16,16)-(239,127),0,BF:
	defb 08eh	;8cab   RETURN
	defb 000h
l2040_fin:

borra_texto:
; Limpia los tres renglones
l2050:	defw l2050_fin,2050		;8cad   2050
	defb 0afh,028h,00fh,018h,02ch,00fh,088h,029h,0f2h,028h,00fh,0e7h,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;8cb1   LINE(24,136)-(231,191),0,BF:
	defb 08eh	;8cc7   RETURN
	defb 000h
l2050_fin:

enciende_pantalla:
; Un ratito y enciende la pantalla
l2100:	defw l2100_fin,2100		;8cc9   2100
	defb 057h,0efh,00fh,0c8h,03ah	;8ccd   W=200:
	defb 08dh,00eh,012h,002h,03ah	;8cd2   GOSUB530:
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f7h,00ch,040h,000h,03ah	;8cd7   VDP(1)=VDP(1)OR&H40:
	defb 08eh	;8ce5   RETURN
	defb 000h
l2100_fin:

apaga_pantalla:
; La apaga: asi no se ve como se dibuja la siguiente
l2110:	defw l2110_fin,2110		;8ce7   2110
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f6h,00ch,0bfh,000h,03ah	;8ceb   VDP(1)=VDP(1)AND&HBF:
	defb 08eh	;8cf9   RETURN
	defb 000h
l2110_fin:


; ===== LOS COLORES =====
; Los juegos de colores, 32 bytes cada uno, que se leyeron del disco
l2200:	defw l2200_fin,2200		;8cfb   2200   (nadie salta aqui)
	defb 03ah,08fh,0e6h,050h,04ch,045h,054h	;8cff   'PLET
	defb 000h
l2200_fin:

colores_1:
; Pone el primero donde los busca el BASIC, en 0x7680 de la VRAM, y COLOR=RESTORE los manda al VDP
l2210:	defw l2210_fin,2210		;8d07   2210
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d0b   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,000h,0d4h,0f1h,049h,029h,03ah	;8d13   VPOKE&H7680+I,PEEK(&HD400+I):
	defb 083h,03ah	;8d24   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d26   COLOR=RESTORE:
	defb 08eh	;8d2a   RETURN
	defb 000h
l2210_fin:

colores_2:
; El segundo: casi toda la aventura
l2220:	defw l2220_fin,2220		;8d2c   2220
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d30   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,020h,0d4h,0f1h,049h,029h,03ah	;8d38   VPOKE&H7680+I,PEEK(&HD420+I):
	defb 083h,03ah	;8d49   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d4b   COLOR=RESTORE:
	defb 08eh	;8d4f   RETURN
	defb 000h
l2220_fin:

colores_3:
; El tercero
l2230:	defw l2230_fin,2230		;8d51   2230   (nadie salta aqui)
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d55   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,040h,0d4h,0f1h,049h,029h,03ah	;8d5d   VPOKE&H7680+I,PEEK(&HD440+I):
	defb 083h,03ah	;8d6e   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d70   COLOR=RESTORE:
	defb 08eh	;8d74   RETURN
	defb 000h
l2230_fin:

colores_4:
; El cuarto
l2240:	defw l2240_fin,2240		;8d76   2240
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d7a   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,060h,0d4h,0f1h,049h,029h,03ah	;8d82   VPOKE&H7680+I,PEEK(&HD460+I):
	defb 083h,03ah	;8d93   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8d95   COLOR=RESTORE:
	defb 08eh	;8d99   RETURN
	defb 000h
l2240_fin:

colores_5:
; El quinto
l2250:	defw l2250_fin,2250		;8d9b   2250
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8d9f   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,080h,0d4h,0f1h,049h,029h,03ah	;8da7   VPOKE&H7680+I,PEEK(&HD480+I):
	defb 083h,03ah	;8db8   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8dba   COLOR=RESTORE:
	defb 08eh	;8dbe   RETURN
	defb 000h
l2250_fin:

colores_6:
; El sexto
l2260:	defw l2260_fin,2260		;8dc0   2260
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;8dc4   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,0a0h,0d4h,0f1h,049h,029h,03ah	;8dcc   VPOKE&H7680+I,PEEK(&HD4A0+I):
	defb 083h,03ah	;8ddd   NEXT:
	defb 0bdh,0efh,08ch,03ah	;8ddf   COLOR=RESTORE:
	defb 08eh	;8de3   RETURN
	defb 000h
l2260_fin:


; ===== 1. LA CLASE =====

clase:
; F(1), cuanto se ha visto; F(2), si se ha hablado con el companiero
l5000:	defw l5000_fin,5000		;8de5   5000
	defb 046h,028h,012h,029h,0efh,011h,03ah	;8de9   F(1)=0:
	defb 046h,028h,013h,029h,0efh,011h,03ah,08fh,0e6h,023h,031h	;8df0   F(2)=0'#1
	defb 000h
l5000_fin:
; La clase y el samurai en tres trozos
l5010:	defw l5010_fin,5010		;8dfc   5010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8e00   SETPAGE,3:
	defb 09fh,03ah	;8e08   CLS:
	defb 0cfh,022h,061h,02dh,031h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;8e0a   BLOAD"a-1.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;8e17   _BIRON(3,0,1,0)
	defb 000h
l5010_fin:
; El protagonista en su mesa
l5020:	defw l5020_fin,5020		;8e27   5020
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;8e2b   SETPAGE,3:
	defb 09fh,03ah	;8e33   CLS:
	defb 0cfh,022h,061h,02dh,032h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;8e35   BLOAD"a-2.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;8e42   _BIRON(3,0,2,0)
	defb 000h
l5020_fin:
; Dibuja la clase con la pantalla ya negra
l5030:	defw l5030_fin,5030		;8e52   5030
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;8e56   SETPAGE3,3:
	defb 09fh,03ah	;8e5f   CLS:
	defb 08dh,00eh,0c2h,015h,03ah	;8e61   GOSUB5570:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,014h,029h	;8e66   _FO(-1,20)
	defb 000h
l5030_fin:
; Y la enciende despacio
l5040:	defw l5040_fin,5040		;8e71   5040
	defb 08dh,00eh,034h,008h,03ah	;8e75   GOSUB2100:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,014h,029h	;8e7a   _FI(-1,20)
	defb 000h
l5040_fin:

clase_menu:
; Mirar, dormir, hablar, golpear
l5100:	defw l5100_fin,5100		;8e85   5100
	defb 020h,08dh,00eh,002h,008h,03ah	;8e89    GOSUB2050:
	defb 043h,04dh,0efh,015h,03ah	;8e8f   CM=4:
	defb 08ch,00eh,0f6h,013h,03ah	;8e94   RESTORE5110:
	defb 08dh,00eh,0dch,005h,03ah	;8e99   GOSUB1500:
	defb 089h,00eh,000h,014h	;8e9e   GOTO5120
	defb 000h
l5100_fin:
; Sus nombres
l5110:	defw l5110_fin,5110		;8ea3   5110
	defb 084h,020h,0f0h,0f9h,02ch,0e8h,0f9h,02ch,0eah,0e5h,09dh,02ch,0e0h,0e0h,098h	;8ea7   DATA みる,ねる,はなす,たたく
	defb 000h
l5110_fin:
;     Hablar
;     Golpear
; Cada una a su sitio
l5120:	defw l5120_fin,5120		;8eb7   5120
	defb 095h,053h,043h,089h,00eh,00ah,014h,02ch,00eh,096h,014h,02ch,00eh,0b4h,014h,02ch,00eh,004h,015h	;8ebb   ONSCGOTO5130,5270,5300,5380
	defb 000h
l5120_fin:
; Mirar: delante, al lado o alrededor
l5130:	defw l5130_fin,5130		;8ecf   5130
	defb 043h,04dh,0efh,014h,03ah	;8ed3   CM=3:
	defb 08ch,00eh,014h,014h,03ah	;8ed8   RESTORE5140:
	defb 08dh,00eh,0dch,005h,03ah	;8edd   GOSUB1500:
	defb 089h,00eh,01eh,014h	;8ee2   GOTO5150
	defb 000h
l5130_fin:
; Los tres nombres
l5140:	defw l5140_fin,5140		;8ee7   5140
	defb 084h,020h,0efh,094h,02ch,0f6h,09ah,02ch,091h,0e0h,0f8h	;8eeb   DATA まえ,よこ,あたり
	defb 000h
l5140_fin:
;     Alrededor
; Y a donde llevan
l5150:	defw l5150_fin,5150		;8ef7   5150
	defb 095h,053h,043h,089h,00eh,023h,014h,02ch,00eh,082h,014h,02ch,00eh,08ch,014h	;8efb   ONSCGOTO5155,5250,5260
	defb 000h
l5150_fin:
; Delante: con F(1) a 0, la primera vez; con 3, el final de la escena
l5155:	defw l5155_fin,5155		;8f0b   5155
	defb 095h,046h,028h,012h,029h,089h,00eh,046h,014h,02ch,00eh,046h,014h,02ch,00eh,050h,014h	;8f0f   ONF(1)GOTO5190,5190,5200
	defb 000h
l5155_fin:
; La primera: la clase es un aburrimiento
l5160:	defw l5160_fin,5160		;8f21   5160
	defb 04dh,024h,0efh,022h,030h,0beh,0ddh,0beh,0b0h,096h,0deh,020h,098h,0e0h,0deh,0f7h,0e5h,092h,04dh,04eh,086h,09ch,0e3h,092h	;8f25   M$="0センセーか゛ くた゛らないMNをしている。":
	defb 0f9h,0a1h,022h,03ah	;8f3d
	defb 08dh,00eh,0c8h,000h,03ah	;8f41   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;8f46   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;8f4b   GOSUB500:
	defb 08dh,00eh,002h,008h	;8f50   GOSUB2050
	defb 000h
l5160_fin:
;     El profe esta dando una clase aburridisima.
; Y el se cae de suenio
l5170:	defw l5170_fin,5170		;8f55   5170
	defb 04dh,024h,0efh,022h,030h,0e8h,0f1h,092h,0f6h,0a4h,032h,0ceh,0ddh,0c4h,0e6h,0a5h,0a5h,0a5h,0a1h,022h,03ah	;8f59   M$="0ねむいよ、2ホントに・・・。":
	defb 08dh,00eh,008h,016h	;8f6e   GOSUB5640
	defb 000h
l5170_fin:
;     Que suenio, de verdad...
; El samurai parpadea dos veces delante de la pizarra
l5180:	defw l5180_fin,5180		;8f73   5180
	defb 08dh,00eh,0c2h,015h,03ah	;8f77   GOSUB5570:
	defb 08dh,00eh,034h,008h,03ah	;8f7c   GOSUB2100:
	defb 057h,0efh,01ch,02ch,001h,03ah	;8f81   W=300:
	defb 08dh,00eh,0f4h,001h,03ah	;8f87   GOSUB500:
	defb 082h,049h,032h,0efh,011h,0d9h,012h,03ah	;8f8c   FORI2=0TO1:
	defb 08dh,00eh,0b8h,015h,03ah	;8f94   GOSUB5560:
	defb 083h,03ah	;8f99   NEXT:
	defb 057h,0efh,00fh,064h,03ah	;8f9b   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;8fa0   GOSUB500:
	defb 046h,028h,012h,029h,0efh,012h,03ah	;8fa5   F(1)=1:
	defb 089h,00eh,0ech,013h	;8fac   GOTO5100
	defb 000h
l5180_fin:
; La segunda: ve otra vez al samurai y se queda helado
l5190:	defw l5190_fin,5190		;8fb1   5190
	defb 04dh,024h,0efh,022h,030h,0e5h,0fdh,0e0h,0deh,082h,022h,03ah	;8fb5   M$="0なんた゛♣":
	defb 08dh,00eh,0c8h,000h,03ah	;8fc1   GOSUB200:
	defb 057h,0efh,01ch,02ch,001h,03ah	;8fc6   W=300:
	defb 08dh,00eh,0f4h,001h,03ah	;8fcc   GOSUB500:
	defb 082h,049h,032h,0efh,011h,0d9h,012h,03ah	;8fd1   FORI2=0TO1:
	defb 08dh,00eh,0b8h,015h,03ah	;8fd9   GOSUB5560:
	defb 083h,03ah	;8fde   NEXT:
	defb 04dh,024h,0efh,022h,030h,0e5h,0fdh,0e0h,0deh,0f6h,0a4h,032h,095h,092h,080h,082h,032h,032h,022h,03ah	;8fe0   M$="0なんた゛よ、2おい♠♣22":
	defb 08dh,00eh,0c8h,000h,03ah	;8ff4   GOSUB200:
	defb 046h,028h,012h,029h,0efh,013h,03ah	;8ff9   F(1)=2:
	defb 089h,00eh,0ech,013h	;9000   GOTO5100
	defb 000h
l5190_fin:
;     Que?
;     Pero que es eso!?
; Grita: ya se ha convencido de que esta ahi
l5200:	defw l5200_fin,5200		;9005   5200
	defb 08dh,00eh,0b8h,015h,03ah	;9009   GOSUB5560:
	defb 04dh,024h,0efh,022h,030h,0a2h,0fch,091h,091h,0a4h,032h,0e5h,0a4h,0e5h,0fdh,0e0h,0deh,0f6h,080h,032h,0e5h,0fdh,0e0h,0deh	;900e   M$="0「わああ、2な、なんた゛よ♠2なんた゛よ、てめえは♣」":
	defb 0f6h,0a4h,0e3h,0f2h,094h,0eah,082h,0a3h,022h,03ah	;9026
	defb 08dh,00eh,0c8h,000h,03ah	;9030   GOSUB200:
	defb 057h,0efh,01ch,02ch,001h,03ah	;9035   W=300:
	defb 08dh,00eh,0f4h,001h	;903b   GOSUB500
	defb 000h
l5200_fin:
;     "Aaah! Q-que es esto? Tu quien eres?"
; El profesor le rinie
l5210:	defw l5210_fin,5210		;9040   5210
	defb 08dh,00eh,0b8h,015h,03ah	;9044   GOSUB5560:
	defb 08dh,00eh,0e0h,015h,03ah	;9049   GOSUB5600:
	defb 04dh,024h,0efh,022h,030h,083h,04ah,080h,032h,020h,09bh,0fch,098h,0deh,0fdh,09ch,0deh,08ch,0e5h,092h,080h,032h,092h,0efh	;904e   M$="0♦J♠2 さわく゛んし゛ゃない♠2いまはMNOた゛そ゛♠○":
	defb 0eah,04dh,04eh,04fh,0e0h,0deh,09fh,0deh,080h,084h,022h,03ah	;9066
	defb 08dh,00eh,0c8h,000h,03ah	;9072   GOSUB200:
	defb 08dh,00eh,0b8h,015h,03ah	;9077   GOSUB5560:
	defb 057h,0efh,01ch,02ch,001h,03ah	;907c   W=300:
	defb 08dh,00eh,0f4h,001h	;9082   GOSUB500
	defb 000h
l5210_fin:
;     "Minami! No armes jaleo! Estamos en clase!"
; El insiste
l5220:	defw l5220_fin,5220		;9087   5220
	defb 04dh,024h,0efh,022h,030h,0a2h,09ch,0deh,08eh,093h,0e0h,0deh,0fdh,09ch,0deh,08ch,0e5h,092h,0f6h,080h,032h,0e5h,0fdh,0e0h	;908b   M$="0「し゛ょうた゛んし゛ゃないよ♠2なんた゛よ、こいつは♣」":
	defb 0deh,0f6h,0a4h,09ah,092h,0e2h,0eah,082h,0a3h,022h,03ah	;90a3
	defb 08dh,00eh,0c8h,000h,03ah	;90ae   GOSUB200:
	defb 057h,0efh,01ch,02ch,001h,03ah	;90b3   W=300:
	defb 08dh,00eh,0f4h,001h	;90b9   GOSUB500
	defb 000h
l5220_fin:
;     "No tiene gracia! Quien es este tio?"
; Y el profesor tambien
l5230:	defw l5230_fin,5230		;90be   5230
	defb 04dh,024h,0efh,022h,030h,083h,0e5h,0fdh,0e0h,0deh,0f6h,0a4h,0eah,0a4h,095h,0efh,094h,0e9h,0eeh,093h,0e0h,0deh,0a1h,031h	;90c2   M$="0♦なんた゛よ、は、おまえのほうた゛。12いまを、なんのPQた゛とRってるんた゛♣○":
	defb 032h,092h,0efh,086h,0a4h,0e5h,0fdh,0e9h,050h,051h,0e0h,0deh,0e4h,052h,08fh,0e3h,0f9h,0fdh,0e0h,0deh,082h,084h,022h,03ah	;90da
	defb 08dh,00eh,0c8h,000h,03ah	;90f2   GOSUB200:
	defb 057h,0efh,01ch,02ch,001h,03ah	;90f7   W=300:
	defb 08dh,00eh,0f4h,001h	;90fd   GOSUB500
	defb 000h
l5230_fin:
;     "Eso digo yo de ti. / Que te crees que estamos haciendo ahora?"
; Nadie mas lo ve. El samurai se queda, y a la escena siguiente
l5240:	defw l5240_fin,5240		;9102   5240
	defb 04dh,024h,0efh,022h,030h,0a2h,09ah,0a4h,032h,09ah,092h,0e2h,096h,0deh,0a4h,053h,094h,0e8h,0b0h,0e9h,096h,0f6h,082h,080h	;9106   M$="0「こ、2こいつか゛、Sえねーのかよ♣♠」":
	defb 0a3h,022h,03ah	;911e
	defb 08dh,00eh,0c8h,000h,03ah	;9121   GOSUB200:
	defb 08dh,00eh,01ch,016h,03ah	;9126   GOSUB5660:
	defb 057h,0efh,01ch,0f4h,001h,03ah	;912b   W=500:
	defb 08dh,00eh,0f4h,001h,03ah	;9131   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;9136   GOSUB2050:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;913b   _CLRSD:
	defb 089h,00eh,070h,017h	;9142   GOTO6000
	defb 000h
l5240_fin:
;     "E-es que no veis a este?"
; Al lado: Osawa, que quiere saber que pasa
l5250:	defw l5250_fin,5250		;9147   5250
	defb 08dh,00eh,03eh,008h,03ah	;914b   GOSUB2110:
	defb 08dh,00eh,0ach,008h,03ah	;9150   GOSUB2220:
	defb 08dh,00eh,0f8h,007h,03ah	;9155   GOSUB2040:
	defb 08dh,00eh,0eah,015h,03ah	;915a   GOSUB5610:
	defb 08dh,00eh,034h,008h,03ah	;915f   GOSUB2100:
	defb 057h,0efh,00fh,0c8h,03ah	;9164   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9169   GOSUB500:
	defb 08dh,00eh,0f4h,015h,03ah	;916e   GOSUB5620:
	defb 04dh,024h,0efh,022h,030h,083h,0e5h,0e6h,0a4h,032h,0e5h,0fdh,096h,0f6h,093h,096h,0f6h,082h,084h,022h,03ah	;9173   M$="0♦なに、2なんかようかよ♣○":
	defb 08dh,00eh,0c8h,000h,03ah	;9188   GOSUB200:
	defb 057h,0efh,01ch,090h,001h,03ah	;918d   W=400:
	defb 08dh,00eh,0f4h,001h,03ah	;9193   GOSUB500:
	defb 08dh,00eh,03eh,008h,03ah	;9198   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;919d   GOSUB2040:
	defb 08dh,00eh,002h,008h,03ah	;91a2   GOSUB2050:
	defb 08dh,00eh,0c2h,015h,03ah	;91a7   GOSUB5570:
	defb 08dh,00eh,0a2h,008h,03ah	;91ac   GOSUB2210:
	defb 08dh,00eh,034h,008h,03ah	;91b1   GOSUB2100:
	defb 089h,00eh,0ech,013h	;91b6   GOTO5100
	defb 000h
l5250_fin:
;     "Que? Quieres algo?"
; Alrededor: el profesor le ve mirando a todas partes
l5260:	defw l5260_fin,5260		;91bb   5260
	defb 057h,0efh,01ch,02ch,001h,03ah	;91bf   W=300:
	defb 08dh,00eh,012h,002h,03ah	;91c5   GOSUB530:
	defb 08dh,00eh,0e0h,015h,03ah	;91ca   GOSUB5600:
	defb 04dh,024h,0efh,022h,030h,083h,0bah,0d7h,080h,04ah,080h,032h,031h,0e5h,0e6h,086h,020h,0b7h,0aeh,0dbh,0b7h,0aeh,0dbh,09ch	;91cf   M$="0♦コラ♠J♠21なにを キョロキョロしている♠○":
	defb 0e3h,092h,0f9h,080h,084h,022h,03ah	;91e7
	defb 08dh,00eh,0c8h,000h,03ah	;91ee   GOSUB200:
	defb 057h,0efh,01ch,090h,001h,03ah	;91f3   W=400:
	defb 08dh,00eh,0f4h,001h,03ah	;91f9   GOSUB500:
	defb 08dh,00eh,0c2h,015h,03ah	;91fe   GOSUB5570:
	defb 089h,00eh,0ech,013h	;9203   GOTO5100
	defb 000h
l5260_fin:
;     "Eh! Minami! / Que andas mirando por ahi?"
; Dormir: solo se puede antes de ver nada
l5270:	defw l5270_fin,5270		;9208   5270
	defb 095h,046h,028h,012h,029h,089h,00eh,0aah,014h,02ch,00eh,0aah,014h,02ch,00eh,0aah,014h	;920c   ONF(1)GOTO5290,5290,5290
	defb 000h
l5270_fin:
; Tiene suenio
l5280:	defw l5280_fin,5280		;921e   5280
	defb 04dh,024h,0efh,022h,030h,0e8h,0f1h,0e0h,092h,0a1h,032h,091h,0b0h,087h,0a1h,022h,03ah	;9222   M$="0ねむたい。2あーぁ。":
	defb 08dh,00eh,008h,016h,03ah	;9233   GOSUB5640:
	defb 089h,00eh,0ech,013h	;9238   GOTO5100
	defb 000h
l5280_fin:
;     Tengo suenio. Aaah.
; Se le ha quitado del susto
l5290:	defw l5290_fin,5290		;923d   5290
	defb 08dh,00eh,03eh,008h,03ah	;9241   GOSUB2110:
	defb 08dh,00eh,086h,015h,03ah	;9246   GOSUB5510:
	defb 08dh,00eh,0feh,015h,03ah	;924b   GOSUB5630:
	defb 08dh,00eh,034h,008h,03ah	;9250   GOSUB2100:
	defb 057h,0efh,01ch,02ch,001h,03ah	;9255   W=300:
	defb 08dh,00eh,0f4h,001h,03ah	;925b   GOSUB500:
	defb 04dh,024h,0efh,022h,030h,0e5h,0a4h,0e5h,0fdh,0e0h,0deh,0f6h,0a4h,032h,031h,098h,09fh,0a4h,032h,0e8h,0f1h,099h,096h,0deh	;9260   M$="0な、なんた゛よ、21くそ、2ねむけか゛ ふっとんて゛しまった。":
	defb 020h,0ech,08fh,0e4h,0fdh,0e3h,0deh,09ch,0efh,08fh,0e0h,0a1h,022h,03ah	;9278
	defb 08dh,00eh,0c8h,000h,03ah	;9286   GOSUB200:
	defb 057h,0efh,01ch,090h,001h,03ah	;928b   W=400:
	defb 08dh,00eh,0f4h,001h,03ah	;9291   GOSUB500:
	defb 08dh,00eh,03eh,008h,03ah	;9296   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;929b   GOSUB2040:
	defb 08dh,00eh,0c2h,015h,03ah	;92a0   GOSUB5570:
	defb 08dh,00eh,002h,008h,03ah	;92a5   GOSUB2050:
	defb 08dh,00eh,034h,008h,03ah	;92aa   GOSUB2100:
	defb 089h,00eh,0ech,013h	;92af   GOTO5100
	defb 000h
l5290_fin:
;     Q-que ha sido eso? / Porras, se me ha quitado el suenio.
; Hablar antes de ver nada: se aburre en voz alta
l5300:	defw l5300_fin,5300		;92b4   5300
	defb 08bh,046h,028h,012h,029h,0efh,011h,0dah	;92b8   IFF(1)=0THEN
	defb 04dh,024h,0efh,022h,030h,0a2h,0e0h,092h,098h,0e2h,0e0h,0deh,0e5h,087h,0a5h,0a5h,0a5h,0a3h,022h,03ah	;92c0   M$="0「たいくつた゛なぁ・・・」":
	defb 08dh,00eh,008h,016h,03ah	;92d4   GOSUB5640:
	defb 089h,00eh,0ech,013h	;92d9   GOTO5100
	defb 000h
l5300_fin:
;     "Que aburrimiento..."
; Si ya hablo con Osawa y ha vuelto a mirar, la segunda charla
l5310:	defw l5310_fin,5310		;92de   5310
	defb 08bh,046h,028h,013h,029h,0eeh,011h,0f6h,046h,028h,012h,029h,0eeh,012h,0dah	;92e2   IFF(2)>0ANDF(1)>1THEN
	defb 00eh,0f0h,014h	;92f1   5360
	defb 000h
l5310_fin:
; Le pregunta a Osawa si ha visto algo raro
l5320:	defw l5320_fin,5320		;92f5   5320
	defb 08dh,00eh,03eh,008h,03ah	;92f9   GOSUB2110:
	defb 08dh,00eh,0ach,008h,03ah	;92fe   GOSUB2220:
	defb 08dh,00eh,0f8h,007h,03ah	;9303   GOSUB2040:
	defb 08dh,00eh,0eah,015h,03ah	;9308   GOSUB5610:
	defb 08dh,00eh,034h,008h,03ah	;930d   GOSUB2100:
	defb 057h,0efh,01ch,02ch,001h,03ah	;9312   W=300:
	defb 08dh,00eh,0f4h,001h,03ah	;9318   GOSUB500:
	defb 04dh,024h,0efh,022h,030h,0a2h,054h,055h,0a4h,032h,092h,0efh,0a4h,0e5h,0fdh,096h,0edh,0fdh,0e5h,0f3h,0e9h,053h,0e5h,096h	;931d   M$="0「TU、2いま、なんかへんなものSなかったか♣」":
	defb 08fh,0e0h,096h,082h,0a3h,022h,03ah	;9335
	defb 08dh,00eh,0c8h,000h,03ah	;933c   GOSUB200:
	defb 057h,0efh,01ch,02ch,001h,03ah	;9341   W=300:
	defb 08dh,00eh,0f4h,001h	;9347   GOSUB500
	defb 000h
l5320_fin:
;     "Osawa, no has visto ahora algo raro?"
; "El que?"
l5330:	defw l5330_fin,5330		;934c   5330
	defb 08dh,00eh,0f4h,015h,03ah	;9350   GOSUB5620:
	defb 04dh,024h,0efh,022h,030h,083h,0e5h,0e6h,086h,082h,084h,022h,03ah	;9355   M$="0♦なにを♣○":
	defb 08dh,00eh,0c8h,000h,03ah	;9362   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9367   W=200:
	defb 08dh,00eh,0f4h,001h	;936c   GOSUB500
	defb 000h
l5330_fin:
;     "El que?"
; "Un samurai, o algo asi..."
l5340:	defw l5340_fin,5340		;9371   5340
	defb 04dh,024h,0efh,022h,030h,0a2h,0bbh,0d1h,0d7h,0b2h,096h,0a4h,0e5h,0fdh,096h,0a5h,0a5h,0a5h,0a3h,022h,03ah	;9375   M$="0「サムライか、なんか・・・」":
	defb 08dh,00eh,0c8h,000h,03ah	;938a   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;938f   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9394   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;9399   GOSUB2050:
	defb 057h,0efh,00fh,0c8h,03ah	;939e   W=200:
	defb 08dh,00eh,0f4h,001h	;93a3   GOSUB500
	defb 000h
l5340_fin:
;     "Un samurai, o algo asi..."
; "Estas muy raro ultimamente." F(2) a 1
l5350:	defw l5350_fin,5350		;93a8   5350
	defb 04dh,024h,0efh,022h,030h,083h,09bh,092h,097h,0fdh,0e9h,020h,095h,0efh,094h,032h,020h,0e5h,0fdh,096h,0edh,0fdh,0e0h,0deh	;93ac   M$="0♦さいきんの おまえ2 なんかへんた゛せ゛。○":
	defb 09eh,0deh,0a1h,084h,022h,03ah	;93c4
	defb 08dh,00eh,0c8h,000h,03ah	;93ca   GOSUB200:
	defb 057h,0efh,01ch,0f4h,001h,03ah	;93cf   W=500:
	defb 08dh,00eh,0f4h,001h,03ah	;93d5   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;93da   GOSUB2050:
	defb 08dh,00eh,0d0h,007h,03ah	;93df   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;93e4   GOSUB2110:
	defb 08dh,00eh,0c2h,015h,03ah	;93e9   GOSUB5570:
	defb 08dh,00eh,0a2h,008h,03ah	;93ee   GOSUB2210:
	defb 08dh,00eh,034h,008h,03ah	;93f3   GOSUB2100:
	defb 046h,028h,013h,029h,0efh,012h,03ah	;93f8   F(2)=1:
	defb 089h,00eh,0ech,013h	;93ff   GOTO5100
	defb 000h
l5350_fin:
;     "Ultimamente estas un poco raro."
; Le vuelve a preguntar y no acaba la frase
l5360:	defw l5360_fin,5360		;9404   5360
	defb 08dh,00eh,03eh,008h,03ah	;9408   GOSUB2110:
	defb 08dh,00eh,0ach,008h,03ah	;940d   GOSUB2220:
	defb 08dh,00eh,0f8h,007h,03ah	;9412   GOSUB2040:
	defb 08dh,00eh,0eah,015h,03ah	;9417   GOSUB5610:
	defb 08dh,00eh,034h,008h,03ah	;941c   GOSUB2100:
	defb 057h,0efh,01ch,02ch,001h,03ah	;9421   W=300:
	defb 08dh,00eh,0f4h,001h,03ah	;9427   GOSUB500:
	defb 04dh,024h,0efh,022h,030h,0a2h,054h,055h,0a4h,032h,020h,0eeh,0f7h,0a4h,0e5h,0fdh,096h,0edh,0fdh,0e5h,022h,03ah	;942c   M$="0「TU、2 ほら、なんかへんな":
	defb 08dh,00eh,0c8h,000h	;9442   GOSUB200
	defb 000h
l5360_fin:
;     "Osawa, mira, algo raro...
; Osawa se harta. F(1) a 3: ya se puede acabar la escena mirando delante
l5370:	defw l5370_fin,5370		;9447   5370
	defb 08dh,00eh,0f4h,015h,03ah	;944b   GOSUB5620:
	defb 04dh,024h,0efh,022h,030h,083h,0e5h,0fdh,0e0h,0deh,0f6h,020h,032h,09ch,0e2h,09ah,092h,0e5h,0a1h,084h,022h,03ah	;9450   M$="0♦なんた゛よ 2しつこいな。○":
	defb 08dh,00eh,0c8h,000h,03ah	;9466   GOSUB200:
	defb 057h,0efh,01ch,090h,001h,03ah	;946b   W=400:
	defb 08dh,00eh,0f4h,001h,03ah	;9471   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;9476   GOSUB2050:
	defb 08dh,00eh,0d0h,007h,03ah	;947b   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;9480   GOSUB2110:
	defb 08dh,00eh,0c2h,015h,03ah	;9485   GOSUB5570:
	defb 08dh,00eh,0a2h,008h,03ah	;948a   GOSUB2210:
	defb 08dh,00eh,034h,008h,03ah	;948f   GOSUB2100:
	defb 046h,028h,012h,029h,0efh,014h,03ah	;9494   F(1)=3:
	defb 089h,00eh,0ech,013h	;949b   GOTO5100
	defb 000h
l5370_fin:
;     "Pero que pesado eres."
; Golpear: al de delante, que se queja. No sirve para nada
l5380:	defw l5380_fin,5380		;94a0   5380
	defb 05fh,053h,04fh,055h,054h,028h,00ch,023h,000h,029h,03ah	;94a4   _SOUT(&H23):
	defb 057h,0efh,01ch,0f4h,001h,03ah	;94af   W=500:
	defb 08dh,00eh,012h,002h,03ah	;94b5   GOSUB530:
	defb 08dh,00eh,012h,016h,03ah	;94ba   GOSUB5650:
	defb 04dh,024h,0efh,022h,030h,083h,092h,0e3h,0e3h,0a4h,032h,032h,092h,0e0h,092h,09ch,0deh,08ch,0e5h,092h,096h,080h,084h,022h	;94bf   M$="0♦いてて、22いたいし゛ゃないか♠○":
	defb 03ah	;94d7
	defb 08dh,00eh,0c8h,000h,03ah	;94d8   GOSUB200:
	defb 057h,0efh,01ch,02ch,001h,03ah	;94dd   W=300:
	defb 08dh,00eh,0f4h,001h,03ah	;94e3   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;94e8   GOSUB2050:
	defb 08dh,00eh,0c2h,015h,03ah	;94ed   GOSUB5570:
	defb 089h,00eh,0ech,013h	;94f2   GOTO5100
	defb 000h
l5380_fin:
;     "Ay, ay! Que me haces danio!"


; ===== 1. SUS DIBUJOS =====
; Las rutinas de la primera escena
l5500:	defw l5500_fin,5500		;94f7   5500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,031h,041h	;94fb   '#1A
	defb 000h
l5500_fin:

clase_mesa:
; El protagonista en la mesa
l5510:	defw l5510_fin,5510		;9502   5510
	defb 020h,0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,057h,029h,02ch,013h,0d9h,028h,00fh,010h,02ch,00fh,010h	;9506    COPY(0,0)-(223,87),2TO(16,16),3:
	defb 029h,02ch,014h,03ah	;951e
	defb 08eh	;9522   RETURN
	defb 000h
l5510_fin:

clase_lapiz:
; Hace girar el lapiz: cuatro dibujos de la mano. Este es el primero
l5520:	defw l5520_fin,5520		;9524   5520
	defb 020h,0d6h,028h,00fh,040h,02ch,00fh,020h,029h,0f2h,028h,00fh,05fh,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,050h,02ch	;9528    COPY(64,32)-(95,63),2TO(80,48),3:
	defb 00fh,030h,029h,02ch,014h,03ah	;9540
	defb 057h,0efh,00fh,05ah,03ah	;9546   W=90:
	defb 08dh,00eh,012h,002h	;954b   GOSUB530
	defb 000h
l5520_fin:
; El segundo
l5530:	defw l5530_fin,5530		;9550   5530
	defb 0d6h,028h,00fh,0e0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,01fh,029h,02ch,013h,0d9h,028h,00fh,050h,02ch,00fh,030h	;9554   COPY(224,0)-(255,31),2TO(80,48),3:
	defb 029h,02ch,014h,03ah	;956c
	defb 057h,0efh,00fh,046h,03ah	;9570   W=70:
	defb 08dh,00eh,012h,002h	;9575   GOSUB530
	defb 000h
l5530_fin:
; El tercero
l5540:	defw l5540_fin,5540		;957a   5540
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,020h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,050h,02ch,00fh	;957e   COPY(224,32)-(255,63),2TO(80,48),3:
	defb 030h,029h,02ch,014h,03ah	;9596
	defb 057h,0efh,00fh,050h,03ah	;959b   W=80:
	defb 08dh,00eh,012h,002h	;95a0   GOSUB530
	defb 000h
l5540_fin:
; Y de vuelta al primero
l5550:	defw l5550_fin,5550		;95a5   5550
	defb 0d6h,028h,00fh,040h,02ch,00fh,020h,029h,0f2h,028h,00fh,05fh,02ch,00fh,03fh,029h,02ch,013h,0d9h,028h,00fh,050h,02ch,00fh	;95a9   COPY(64,32)-(95,63),2TO(80,48),3:
	defb 030h,029h,02ch,014h,03ah	;95c1
	defb 057h,0efh,00fh,05ah,03ah	;95c6   W=90:
	defb 08dh,00eh,012h,002h,03ah	;95cb   GOSUB530:
	defb 08eh	;95d0   RETURN
	defb 000h
l5550_fin:

clase_parpadeo:
; El samurai aparece fila a fila con XOR: otra pasada igual lo borra
l5560:	defw l5560_fin,5560		;95d2   5560
	defb 020h,05fh,053h,04fh,055h,054h,028h,00ch,02bh,000h,029h,03ah	;95d6    _SOUT(&H2B):
	defb 082h,049h,0efh,00fh,098h,0d9h,00fh,0bfh,03ah	;95e2   FORI=152TO191:
	defb 0d6h,028h,011h,02ch,049h,029h,0f2h,028h,00fh,04fh,02ch,049h,029h,02ch,012h,0d9h,028h,00fh,058h,02ch,049h,0f2h,00fh,088h	;95eb   COPY(0,I)-(79,I),1TO(88,I-136),3,TXOR:
	defb 029h,02ch,014h,02ch,054h,0f8h,03ah	;9603
	defb 083h,03ah	;960a   NEXT:
	defb 089h,00eh,0cch,015h	;960c   GOTO5580
	defb 000h
l5560_fin:

clase_fondo:
; La clase entera
l5570:	defw l5570_fin,5570		;9611   5570
	defb 020h,0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,057h,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh,010h	;9615    COPY(0,0)-(191,87),1TO(32,16),3:
	defb 029h,02ch,014h,03ah	;962d
	defb 08eh	;9631   RETURN
	defb 000h
l5570_fin:
; El cuerpo, igual
l5580:	defw l5580_fin,5580		;9633   5580
	defb 020h,082h,049h,0efh,00fh,098h,0d9h,00fh,0bfh,03ah	;9637    FORI=152TO191:
	defb 0d6h,028h,00fh,050h,02ch,049h,029h,0f2h,028h,00fh,09fh,02ch,049h,029h,02ch,012h,0d9h,028h,00fh,058h,02ch,049h,0f2h,00fh	;9641   COPY(80,I)-(159,I),1TO(88,I-96),3,TXOR:
	defb 060h,029h,02ch,014h,02ch,054h,0f8h,03ah	;9659
	defb 083h	;9661   NEXT
	defb 000h
l5580_fin:
; Y los pies
l5590:	defw l5590_fin,5590		;9663   5590
	defb 020h,082h,049h,0efh,00fh,098h,0d9h,00fh,09fh,03ah	;9667    FORI=152TO159:
	defb 0d6h,028h,00fh,0a0h,02ch,049h,029h,0f2h,028h,00fh,0efh,02ch,049h,029h,02ch,012h,0d9h,028h,00fh,058h,02ch,049h,0f2h,00fh	;9671   COPY(160,I)-(239,I),1TO(88,I-56),3,TXOR:
	defb 038h,029h,02ch,014h,02ch,054h,0f8h,03ah	;9689
	defb 083h,03ah	;9691   NEXT:
	defb 08eh	;9693   RETURN
	defb 000h
l5590_fin:

clase_profesor:
; El profesor, de cara
l5600:	defw l5600_fin,5600		;9695   5600
	defb 020h,0d6h,028h,00fh,0c0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,012h,0d9h,028h,00fh,070h,02ch,00fh	;9699    COPY(192,0)-(255,71),1TO(112,32),3:
	defb 020h,029h,02ch,014h,03ah	;96b1
	defb 08eh	;96b6   RETURN
	defb 000h
l5600_fin:

clase_osawa:
; Las ventanas, con el protagonista de espaldas
l5610:	defw l5610_fin,5610		;96b8   5610
	defb 0d6h,028h,011h,02ch,00fh,058h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,097h,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh,020h	;96bc   COPY(0,88)-(191,151),1TO(32,32),3:
	defb 029h,02ch,014h,03ah	;96d4
	defb 0d6h,028h,00fh,090h,02ch,00fh,058h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,0afh,029h,02ch,013h,0d9h,028h,00fh,028h,02ch,00fh	;96d8   COPY(144,88)-(223,175),2TO(40,16),3,TPSET:
	defb 010h,029h,02ch,014h,02ch,054h,0c2h,03ah	;96f0
	defb 08eh	;96f8   RETURN
	defb 000h
l5610_fin:

clase_osawa_habla:
; Osawa se vuelve
l5620:	defw l5620_fin,5620		;96fa   5620
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0efh,02ch,00fh,077h,029h,02ch,012h,0d9h,028h,00fh,080h,02ch,00fh	;96fe   COPY(192,72)-(239,119),1TO(128,48),3:
	defb 030h,029h,02ch,014h,03ah	;9716
	defb 08eh	;971b   RETURN
	defb 000h
l5620_fin:

clase_susto:
; El protagonista con los ojos como platos
l5630:	defw l5630_fin,5630		;971d   5630
	defb 0d6h,028h,011h,02ch,00fh,058h,029h,0f2h,028h,00fh,037h,02ch,00fh,0a7h,029h,02ch,013h,0d9h,028h,00fh,070h,02ch,00fh,010h	;9721   COPY(0,88)-(55,167),2TO(112,16),3:
	defb 029h,02ch,014h,03ah	;9739
	defb 08eh	;973d   RETURN
	defb 000h
l5630_fin:

clase_dice:
; Una frase desde su mesa: gira el lapiz, la escribe y vuelve a la clase
l5640:	defw l5640_fin,5640		;973f   5640
	defb 08dh,00eh,03eh,008h,03ah	;9743   GOSUB2110:
	defb 08dh,00eh,086h,015h,03ah	;9748   GOSUB5510:
	defb 08dh,00eh,034h,008h,03ah	;974d   GOSUB2100:
	defb 08dh,00eh,090h,015h,03ah	;9752   GOSUB5520:
	defb 08dh,00eh,0c8h,000h,03ah	;9757   GOSUB200:
	defb 08dh,00eh,090h,015h,03ah	;975c   GOSUB5520:
	defb 057h,0efh,01ch,090h,001h,03ah	;9761   W=400:
	defb 08dh,00eh,0f4h,001h,03ah	;9767   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;976c   GOSUB2050:
	defb 08dh,00eh,0d0h,007h,03ah	;9771   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;9776   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;977b   GOSUB2040:
	defb 08dh,00eh,0c2h,015h,03ah	;9780   GOSUB5570:
	defb 08dh,00eh,034h,008h,03ah	;9785   GOSUB2100:
	defb 08eh	;978a   RETURN
	defb 000h
l5640_fin:

clase_golpe:
; El de delante, tocandose la cabeza
l5650:	defw l5650_fin,5650		;978c   5650
	defb 0d6h,028h,00fh,0c0h,02ch,00fh,078h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,097h,029h,02ch,012h,0d9h,028h,00fh,070h,02ch,00fh	;9790   COPY(192,120)-(223,151),1TO(112,72),3:
	defb 048h,029h,02ch,014h,03ah	;97a8
	defb 08eh	;97ad   RETURN
	defb 000h
l5650_fin:

clase_samurai:
; El samurai, entero y ya fijo: la cabeza
l5660:	defw l5660_fin,5660		;97af   5660
	defb 020h,05fh,053h,04fh,055h,054h,028h,00ch,02bh,000h,029h,03ah	;97b3    _SOUT(&H2B):
	defb 0d6h,028h,011h,02ch,00fh,098h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,058h,02ch,00fh,010h	;97bf   COPY(0,152)-(79,191),1TO(88,16),3,TPSET
	defb 029h,02ch,014h,02ch,054h,0c2h	;97d7
	defb 000h
l5660_fin:
; El cuerpo
l5670:	defw l5670_fin,5670		;97de   5670
	defb 020h,0d6h,028h,00fh,050h,02ch,00fh,098h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,058h,02ch	;97e2    COPY(80,152)-(159,191),1TO(88,56),3,TPSET
	defb 00fh,038h,029h,02ch,014h,02ch,054h,0c2h	;97fa
	defb 000h
l5670_fin:
; Y los pies
l5680:	defw l5680_fin,5680		;9803   5680
	defb 020h,0d6h,028h,00fh,0a0h,02ch,00fh,098h,029h,0f2h,028h,00fh,0efh,02ch,00fh,09fh,029h,02ch,012h,0d9h,028h,00fh,058h,02ch	;9807    COPY(160,152)-(239,159),1TO(88,96),3,TPSET:
	defb 00fh,060h,029h,02ch,014h,02ch,054h,0c2h,03ah	;981f
	defb 08eh	;9828   RETURN
	defb 000h
l5680_fin:


; ===== 2. DELANTE DEL SAMURAI =====

susto:
; F(2), como va: 1, ya esta de pie; 2, el samurai le ha cogido
l6000:	defw l6000_fin,6000		;982a   6000
	defb 046h,028h,012h,029h,0efh,011h,03ah	;982e   F(1)=0:
	defb 046h,028h,013h,029h,0efh,011h,03ah,08fh,0e6h,023h,032h	;9835   F(2)=0'#2
	defb 000h
l6000_fin:

susto_menu:
; Hablar, huir, levantarse, sentarse
l6100:	defw l6100_fin,6100		;9841   6100
	defb 020h,08dh,00eh,002h,008h,03ah	;9845    GOSUB2050:
	defb 043h,04dh,0efh,015h,03ah	;984b   CM=4:
	defb 08ch,00eh,0deh,017h,03ah	;9850   RESTORE6110:
	defb 08dh,00eh,0dch,005h,03ah	;9855   GOSUB1500:
	defb 089h,00eh,0e8h,017h	;985a   GOTO6120
	defb 000h
l6100_fin:
; Sus nombres
l6110:	defw l6110_fin,6110		;985f   6110
	defb 084h,020h,0eah,0e5h,09dh,02ch,0e6h,099h,0deh,0f9h,02ch,0e0h,0e2h,02ch,09dh,0fch,0f9h	;9863   DATA はなす,にけ゛る,たつ,すわる
	defb 000h
l6110_fin:
;     Hablar
;     Huir
;     Sentarse
; A donde lleva cada una
l6120:	defw l6120_fin,6120		;9875   6120
	defb 095h,053h,043h,089h,00eh,0f2h,017h,02ch,00eh,024h,018h,02ch,00eh,038h,018h,02ch,00eh,074h,018h	;9879   ONSCGOTO6130,6180,6200,6260
	defb 000h
l6120_fin:
; Hablar: de pie, solo le sale un insulto
l6130:	defw l6130_fin,6130		;988d   6130
	defb 08bh,046h,028h,013h,029h,0eeh,011h,0dah	;9891   IFF(2)>0THEN
	defb 00eh,01ah,018h	;9899   6170
	defb 03ah,0a1h,095h,046h,028h,012h,029h,089h,00eh,010h,018h	;989c   ELSEONF(1)GOTO6160
	defb 000h
l6130_fin:
; Sentado: le pregunta a Osawa si lo ve, y Osawa cree que esta mal de la cabeza
l6140:	defw l6140_fin,6140		;98a8   6140
	defb 08dh,00eh,03eh,008h,03ah	;98ac   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;98b1   GOSUB2040:
	defb 08dh,00eh,0eah,015h,03ah	;98b6   GOSUB5610:
	defb 08dh,00eh,0ach,008h,03ah	;98bb   GOSUB2220:
	defb 08dh,00eh,034h,008h,03ah	;98c0   GOSUB2100:
	defb 057h,0efh,00fh,0c8h,03ah	;98c5   W=200:
	defb 08dh,00eh,012h,002h,03ah	;98ca   GOSUB530:
	defb 04dh,024h,0efh,022h,030h,0a2h,053h,094h,0e5h,092h,0e9h,096h,082h,032h,031h,020h,0e5h,0a4h,054h,055h,0a4h,032h,053h,094h	;98cf   M$="0「Sえないのか♣21 な、TU、2Sえるた゛ろ♣」":
	defb 0f9h,0e0h,0deh,0fbh,082h,0a3h,022h,03ah	;98e7
	defb 08dh,00eh,0c8h,000h,03ah	;98ef   GOSUB200:
	defb 08dh,00eh,0f4h,015h,03ah	;98f4   GOSUB5620:
	defb 04dh,024h,0efh,022h,030h,083h,095h,0efh,094h,020h,032h,091h,0e0h,0efh,020h,0e0h,0deh,092h,09ch,0deh,08eh,0b0h,0ech,0deh	;98f9   M$="0♦おまえ 2あたま た゛いし゛ょーふ゛か♣○":
	defb 096h,082h,084h,022h,03ah	;9911
	defb 08dh,00eh,0c8h,000h	;9916   GOSUB200
	defb 000h
l6140_fin:
;     "No lo ves? / O-Osawa, lo ves, no?"
;     "Tu estas bien de la cabeza?"
; Vuelve a la clase, con el samurai quitado hasta el proximo dibujo
l6150:	defw l6150_fin,6150		;991b   6150
	defb 057h,0efh,01ch,090h,001h,03ah	;991f   W=400:
	defb 08dh,00eh,0f4h,001h,03ah	;9925   GOSUB500:
	defb 08dh,00eh,0d0h,007h,03ah	;992a   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;992f   GOSUB2110:
	defb 08dh,00eh,0a2h,008h,03ah	;9934   GOSUB2210:
	defb 08dh,00eh,0f8h,007h,03ah	;9939   GOSUB2040:
	defb 08dh,00eh,002h,008h,03ah	;993e   GOSUB2050:
	defb 08dh,00eh,0c2h,015h,03ah	;9943   GOSUB5570:
	defb 08dh,00eh,034h,008h,03ah	;9948   GOSUB2100:
	defb 046h,028h,012h,029h,0efh,012h,03ah	;994d   F(1)=1:
	defb 089h,00eh,0d4h,017h	;9954   GOTO6100
	defb 000h
l6150_fin:
; La segunda vez, "monstruo!"
l6160:	defw l6160_fin,6160		;9959   6160
	defb 04dh,024h,0efh,022h,030h,0a2h,0eah,0deh,0a4h,032h,0eah,0deh,099h,0f3h,0e9h,0f2h,08fh,080h,0a3h,022h,03ah	;995d   M$="0「は゛、2は゛けものめっ♠」":
	defb 08dh,00eh,078h,019h,03ah	;9972   GOSUB6520:
	defb 089h,00eh,006h,018h	;9977   GOTO6150
	defb 000h
l6160_fin:
;     "M-monstruo!"
; Lo mismo, de pie
l6170:	defw l6170_fin,6170		;997c   6170
	defb 04dh,024h,0efh,022h,030h,0a2h,0eah,0deh,0a4h,032h,0eah,0deh,099h,0f3h,0e9h,0f2h,08fh,080h,0a3h,022h,03ah	;9980   M$="0「は゛、2は゛けものめっ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;9995   GOSUB200:
	defb 057h,0efh,01ch,090h,001h,03ah	;999a   W=400:
	defb 08dh,00eh,0f4h,001h,03ah	;99a0   GOSUB500:
	defb 089h,00eh,0d4h,017h	;99a5   GOTO6100
	defb 000h
l6170_fin:
;     "M-monstruo!"
; Huir: con F(2) a 1 o a 2, sale
l6180:	defw l6180_fin,6180		;99aa   6180
	defb 095h,046h,028h,013h,029h,089h,00eh,092h,018h,02ch,00eh,0b0h,018h	;99ae   ONF(2)GOTO6290,6320
	defb 000h
l6180_fin:
; Sentado no puede: el miedo no le deja, y arrastra la silla
l6190:	defw l6190_fin,6190		;99bc   6190
	defb 04dh,024h,0efh,022h,030h,05dh,09bh,0fah,0f9h,08fh,080h,032h,032h,032h,031h,09ch,096h,09ch,0a4h,032h,05eh,05fh,0e9h,0e0h	;99c0   M$="0]されるっ♠2221しかし、2^_のために ほ゛くはうこ゛けなかった。221イスに すわったまま ス゛ルス゛ルと さか゛った。":
	defb 0f2h,0e6h,020h,0eeh,0deh,098h,0eah,093h,09ah,0deh,099h,0e5h,096h,08fh,0e0h,0a1h,032h,032h,031h,0b2h,0bdh,0e6h,020h,09dh	;99d8
	defb 0fch,08fh,0e0h,0efh,0efh,020h,0bdh,0deh,0d9h,0bdh,0deh,0d9h,0e4h,020h,09bh,096h,0deh,08fh,0e0h,0a1h,022h,03ah	;99f0
	defb 08dh,00eh,078h,019h,03ah	;9a06   GOSUB6520:
	defb 089h,00eh,006h,018h	;9a0b   GOTO6150
	defb 000h
l6190_fin:
;     Me va a matar! / Pero del miedo no me podia mover. / Fui echandome hacia atras, arrastrando la silla.
; Levantarse: si ya lo esta, le rinie la 6250
l6200:	defw l6200_fin,6200		;9a10   6200
	defb 095h,046h,028h,013h,029h,089h,00eh,06ah,018h,02ch,00eh,06ah,018h	;9a14   ONF(2)GOTO6250,6250
	defb 000h
l6200_fin:
; Se levanta de un salto
l6210:	defw l6210_fin,6210		;9a22   6210
	defb 04dh,024h,0efh,022h,030h,0a2h,093h,0fch,087h,091h,080h,0a3h,022h,03ah	;9a26   M$="0「うわぁあ♠」":
	defb 08dh,00eh,078h,019h,03ah	;9a34   GOSUB6520:
	defb 057h,0efh,01ch,02ch,001h,03ah	;9a39   W=300:
	defb 08dh,00eh,0f4h,001h,03ah	;9a3f   GOSUB500:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,014h,029h,03ah	;9a44   _FO(-1,20):
	defb 08dh,00eh,03eh,008h,03ah	;9a4f   GOSUB2110:
	defb 09fh	;9a54   CLS
	defb 000h
l6210_fin:
;     "Uaah!"
; La clase vista desde atras
l6220:	defw l6220_fin,6220		;9a56   6220
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9a5a   SETPAGE,3:
	defb 0cfh,022h,041h,02dh,033h,02eh,043h,04fh,04dh,022h,02ch,053h,03ah	;9a62   BLOAD"A-3.COM",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;9a6f   _BIRON(3,0,1,0)
	defb 000h
l6220_fin:
; El samurai de cerca y el de perfil
l6230:	defw l6230_fin,6230		;9a7f   6230
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;9a83   SETPAGE,3:
	defb 0cfh,022h,041h,02dh,034h,02eh,043h,04fh,04dh,022h,02ch,053h,03ah	;9a8b   BLOAD"A-4.COM",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h,03ah	;9a98   _BIRON(3,0,2,0):
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;9aa8   SETPAGE3,3:
	defb 09fh,03ah	;9ab1   CLS:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,012h,029h	;9ab3   _FI(-1,1)
	defb 000h
l6230_fin:
; Todo se junta en una animacion, y el profesor le manda sentarse. F(2) a 1
l6240:	defw l6240_fin,6240		;9abd   6240
	defb 05fh,053h,04fh,055h,054h,028h,014h,029h,03ah	;9ac1   _SOUT(3):
	defb 08dh,00eh,034h,008h,03ah	;9aca   GOSUB2100:
	defb 08dh,00eh,08ch,019h,03ah	;9acf   GOSUB6540:
	defb 04dh,024h,0efh,022h,030h,083h,04ah,0a4h,032h,0e5h,0e6h,09ch,0e3h,0fdh,0e0h,0deh,080h,032h,031h,020h,020h,096h,08fh,0e3h	;9ad4   M$="0♦J、2なにしてんた゛♠21  かってに Yをたつんし゛ゃない♠○":
	defb 0e6h,020h,059h,086h,0e0h,0e2h,0fdh,09ch,0deh,08ch,0e5h,092h,080h,084h,022h,03ah	;9aec
	defb 08dh,00eh,0c8h,000h,03ah	;9afc   GOSUB200:
	defb 046h,028h,013h,029h,0efh,012h,03ah	;9b01   F(2)=1:
	defb 057h,0efh,01ch,090h,001h,03ah	;9b08   W=400:
	defb 08dh,00eh,0f4h,001h,03ah	;9b0e   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;9b13   GOSUB2050:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;9b18   _CLRSD:
	defb 089h,00eh,0d4h,017h	;9b1f   GOTO6100
	defb 000h
l6240_fin:
;     "Minami, que haces! / No te levantes sin permiso!"
; No esta para eso
l6250:	defw l6250_fin,6250		;9b24   6250
	defb 04dh,024h,0efh,022h,030h,09fh,0fdh,0e5h,09ah,0e4h,09ch,0e3h,0f9h,0cah,0deh,0b1h,0b2h,09ch,0deh,08ch,0e5h,092h,08fh,080h	;9b28   M$="0そんなことしてるハ゛アイし゛ゃないっ♠":
	defb 022h,03ah	;9b40
	defb 08dh,00eh,0c8h,000h,03ah	;9b42   GOSUB200:
	defb 057h,0efh,01ch,090h,001h,03ah	;9b47   W=400:
	defb 08dh,00eh,0f4h,001h,03ah	;9b4d   GOSUB500:
	defb 089h,00eh,0d4h,017h	;9b52   GOTO6100
	defb 000h
l6250_fin:
;     No es momento para eso!
; Sentarse: de pie, no quiere
l6260:	defw l6260_fin,6260		;9b57   6260
	defb 08bh,046h,028h,013h,029h,0eeh,011h,0dah	;9b5b   IFF(2)>0THEN
	defb 00eh,06ah,018h	;9b63   6250
	defb 000h
l6260_fin:
; Esta sentado y aun asi intenta sentarse, y se hace danio en la espalda
l6270:	defw l6270_fin,6270		;9b67   6270
	defb 08dh,00eh,03eh,008h,03ah	;9b6b   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;9b70   GOSUB2040:
	defb 08dh,00eh,086h,015h,03ah	;9b75   GOSUB5510:
	defb 08dh,00eh,0feh,015h,03ah	;9b7a   GOSUB5630:
	defb 08dh,00eh,034h,008h,03ah	;9b7f   GOSUB2100:
	defb 057h,0efh,00fh,0c8h,03ah	;9b84   W=200:
	defb 08dh,00eh,012h,002h,03ah	;9b89   GOSUB530:
	defb 04dh,024h,0efh,022h,030h,09dh,0fch,08fh,0e3h,0f9h,0fdh,0e0h,0deh,0a1h,032h,032h,032h,031h,0eeh,0deh,098h,0eah,020h,032h	;9b8e   M$="0すわってるんた゛。2221ほ゛くは 2すわってるのに すわろうとして、2こしのほねを く゛き゛こ゛き゛として、22あわててててるそ゛。222":
	defb 09dh,0fch,08fh,0e3h,0f9h,0e9h,0e6h,020h,09dh,0fch,0fbh,093h,0e4h,09ch,0e3h,0a4h,032h,09ah,09ch,0e9h,0eeh,0e8h,086h,020h	;9ba6
	defb 098h,0deh,097h,0deh,09ah,0deh,097h,0deh,0e4h,09ch,0e3h,0a4h,032h,032h,091h,0fch,0e3h,0e3h,0e3h,0e3h,0f9h,09fh,0deh,0a1h	;9bbe
	defb 032h,032h,032h,022h,03ah	;9bd6
	defb 08dh,00eh,0c8h,000h	;9bdb   GOSUB200
	defb 000h
l6270_fin:
;     Si ya estoy sentado. / Estoy sentado y aun asi intento sentarme, me cruje la espalda, y me aturrururullo.
; Vuelve a la clase
l6280:	defw l6280_fin,6280		;9be0   6280
	defb 057h,0efh,01ch,090h,001h,03ah	;9be4   W=400:
	defb 08dh,00eh,0f4h,001h,03ah	;9bea   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;9bef   GOSUB2050:
	defb 08dh,00eh,03eh,008h,03ah	;9bf4   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;9bf9   GOSUB2040:
	defb 08dh,00eh,0c2h,015h,03ah	;9bfe   GOSUB5570:
	defb 08dh,00eh,034h,008h,03ah	;9c03   GOSUB2100:
	defb 089h,00eh,0d4h,017h	;9c08   GOTO6100
	defb 000h
l6280_fin:
; El samurai se le echa encima
l6290:	defw l6290_fin,6290		;9c0d   6290
	defb 08dh,00eh,0d0h,007h,03ah	;9c11   GOSUB2000:
	defb 057h,0efh,00fh,064h,03ah	;9c16   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;9c1b   GOSUB500:
	defb 08dh,00eh,0aah,019h,03ah	;9c20   GOSUB6570:
	defb 04dh,024h,0efh,022h,030h,0a2h,093h,0fch,091h,091h,091h,080h,0a3h,022h,03ah	;9c25   M$="0「うわあああ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;9c34   GOSUB200:
	defb 08dh,00eh,0beh,019h	;9c39   GOSUB6590
	defb 000h
l6290_fin:
;     "Uaaaah!"
; Le habla, pero solo llegan trozos: "sigue...", "escucha a este...". Y le llama por su nombre
l6300:	defw l6300_fin,6300		;9c3e   6300
	defb 04dh,024h,0efh,022h,030h,083h,0a5h,0a5h,0e2h,092h,0e3h,0a4h,09eh,08fh,09ch,0a5h,0a5h,0eah,0e5h,09ch,086h,0a5h,0a5h,0e9h	;9c42   M$="0♦・・ついて、せっし・・はなしを・・のし゛ゃ○":
	defb 09ch,0deh,08ch,084h,022h,03ah	;9c5a
	defb 08dh,00eh,0c8h,000h,03ah	;9c60   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9c65   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9c6a   GOSUB500:
	defb 04dh,024h,0efh,022h,030h,0a2h,0eah,0deh,096h,0a4h,032h,0eah,0deh,096h,0f4h,0fbh,08bh,080h,0a3h,022h,03ah	;9c6f   M$="0「は゛か、2は゛かやろぉ♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;9c84   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;9c89   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9c8e   GOSUB500:
	defb 04dh,024h,0efh,022h,030h,083h,04bh,04ch,0a4h,032h,095h,0e1h,0a5h,0a5h,0e9h,09ch,0deh,08ch,0a1h,032h,09eh,08fh,09ch,08ch	;9c93   M$="0♦KL、2おち・・のし゛ゃ。2せっしゃは ・む・・く゛2 ・・・。2・の・・し゛ゃ○":
	defb 0eah,020h,0a5h,0f1h,0a5h,0a5h,098h,0deh,032h,020h,0a5h,0a5h,0a5h,0a1h,032h,0a5h,0e9h,0a5h,0a5h,09ch,0deh,08ch,084h,022h	;9cab
	defb 03ah	;9cc3
	defb 08dh,00eh,0c8h,000h,03ah	;9cc4   GOSUB200:
	defb 057h,0efh,01ch,090h,001h,03ah	;9cc9   W=400:
	defb 08dh,00eh,0f4h,001h,03ah	;9ccf   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;9cd4   GOSUB2050:
	defb 08dh,00eh,03eh,008h	;9cd9   GOSUB2110
	defb 000h
l6300_fin:
;     "... sigue... a este serv... que hablemos..."
;     "Imbecil, imbecil!"
;     "Yoshitaka, tranqui... Este servidor... ... ..."
; La clase, con el samurai en ella. F(2) a 2
l6310:	defw l6310_fin,6310		;9cde   6310
	defb 08dh,00eh,0f8h,007h,03ah	;9ce2   GOSUB2040:
	defb 08dh,00eh,0c8h,019h,03ah	;9ce7   GOSUB6600:
	defb 08dh,00eh,034h,008h,03ah	;9cec   GOSUB2100:
	defb 046h,028h,013h,029h,0efh,013h,03ah	;9cf1   F(2)=2:
	defb 089h,00eh,0d4h,017h	;9cf8   GOTO6100
	defb 000h
l6310_fin:
; La segunda huida: corre hacia la puerta
l6320:	defw l6320_fin,6320		;9cfd   6320
	defb 08dh,00eh,03eh,008h,03ah	;9d01   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;9d06   GOSUB2040:
	defb 08dh,00eh,0d2h,019h,03ah	;9d0b   GOSUB6610:
	defb 08dh,00eh,034h,008h,03ah	;9d10   GOSUB2100:
	defb 057h,0efh,00fh,0c8h,03ah	;9d15   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9d1a   GOSUB500:
	defb 08dh,00eh,0dch,019h	;9d1f   GOSUB6620
	defb 000h
l6320_fin:
; El profesor le pregunta a donde va
l6330:	defw l6330_fin,6330		;9d24   6330
	defb 057h,0efh,00fh,0c8h,03ah	;9d28   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;9d2d   GOSUB500:
	defb 08dh,00eh,02ch,01ah,03ah	;9d32   GOSUB6700:
	defb 04dh,024h,0efh,022h,030h,083h,0bah,0d7h,080h,04ah,0a4h,032h,0e4h,0deh,09ah,0edh,092h,098h,0fdh,0e0h,0deh,080h,084h,022h	;9d37   M$="0♦コラ♠J、2と゛こへいくんた゛♠○":
	defb 03ah	;9d4f
	defb 08dh,00eh,0c8h,000h,03ah	;9d50   GOSUB200:
	defb 057h,0efh,01ch,02ch,001h,03ah	;9d55   W=300:
	defb 08dh,00eh,0f4h,001h	;9d5b   GOSUB500
	defb 000h
l6330_fin:
;     "Eh! Minami! Adonde vas?"
; Al pasillo
l6340:	defw l6340_fin,6340		;9d60   6340
	defb 057h,0efh,01ch,090h,001h,03ah	;9d64   W=400:
	defb 08dh,00eh,0f4h,001h,03ah	;9d6a   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;9d6f   GOSUB2050:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,014h,029h,03ah	;9d74   _FO(-1,20):
	defb 08dh,00eh,03eh,008h,03ah	;9d7f   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;9d84   GOSUB2040:
	defb 089h,00eh,058h,01bh	;9d89   GOTO7000
	defb 000h
l6340_fin:


; ===== 2. SUS DIBUJOS =====
; Las rutinas de la segunda escena
l6500:	defw l6500_fin,6500		;9d8e   6500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,032h,041h	;9d92   '#2A
	defb 000h
l6500_fin:

susto_grita:
; El, gritando
l6510:	defw l6510_fin,6510		;9d99   6510
	defb 08dh,00eh,086h,015h,03ah	;9d9d   GOSUB5510:
	defb 0d6h,028h,00fh,038h,02ch,00fh,058h,029h,0f2h,028h,00fh,08fh,02ch,00fh,0a7h,029h,02ch,013h,0d9h,028h,00fh,050h,02ch,00fh	;9da2   COPY(56,88)-(143,167),2TO(80,16),3:
	defb 010h,029h,02ch,014h,03ah	;9dba
	defb 08eh	;9dbf   RETURN
	defb 000h
l6510_fin:

susto_dice:
; Una frase con ese dibujo
l6520:	defw l6520_fin,6520		;9dc1   6520
	defb 08dh,00eh,03eh,008h,03ah	;9dc5   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;9dca   GOSUB2040:
	defb 08dh,00eh,06eh,019h,03ah	;9dcf   GOSUB6510:
	defb 08dh,00eh,034h,008h,03ah	;9dd4   GOSUB2100:
	defb 057h,0efh,00fh,0c8h,03ah	;9dd9   W=200:
	defb 08dh,00eh,012h,002h,03ah	;9dde   GOSUB530:
	defb 08dh,00eh,0c8h,000h,03ah	;9de3   GOSUB200:
	defb 08eh	;9de8   RETURN
	defb 000h
l6520_fin:

susto_levanta:
; Se levanta: 64 pasos; el fondo se desliza hacia un lado
l6540:	defw l6540_fin,6540		;9dea   6540
	defb 082h,049h,0efh,012h,0d9h,00fh,040h,03ah	;9dee   FORI=1TO64:
	defb 047h,058h,0efh,00fh,040h,0f2h,049h,03ah	;9df6   GX=64-I:
	defb 047h,059h,0efh,00fh,0ffh,0f2h,049h,03ah	;9dfe   GY=255-I:
	defb 0d6h,028h,047h,058h,02ch,011h,029h,0f2h,028h,047h,059h,02ch,00fh,057h,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h,029h	;9e06   COPY(GX,0)-(GY,87),1TO(0,120),0
	defb 02ch,011h	;9e1e
	defb 000h
l6540_fin:
; El samurai y el se juntan por los dos lados
l6550:	defw l6550_fin,6550		;9e21   6550
	defb 047h,058h,0efh,00fh,020h,0f2h,049h,0f4h,013h,03ah	;9e25   GX=32-I/2:
	defb 047h,059h,0efh,00fh,04eh,0f1h,049h,0f4h,013h,03ah	;9e2f   GY=78+I/2:
	defb 0d6h,028h,011h,02ch,00fh,058h,029h,0f2h,028h,00fh,047h,02ch,00fh,0afh,029h,02ch,013h,0d9h,028h,047h,058h,02ch,00fh,078h	;9e39   COPY(0,88)-(71,175),2TO(GX,120),0,TPSET:
	defb 029h,02ch,011h,02ch,054h,0c2h,03ah	;9e51
	defb 0d6h,028h,00fh,088h,02ch,00fh,058h,029h,0f2h,028h,00fh,0c7h,02ch,00fh,09fh,029h,02ch,013h,0d9h,028h,047h,059h,02ch,00fh	;9e58   COPY(136,88)-(199,159),2TO(GY,120),0,TPSET:
	defb 078h,029h,02ch,011h,02ch,054h,0c2h,03ah	;9e70
	defb 0d6h,028h,011h,02ch,00fh,0b0h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,047h,059h,02ch,00fh,0c0h	;9e78   COPY(0,176)-(79,191),2TO(GY,192),0,TPSET
	defb 029h,02ch,011h,02ch,054h,0c2h	;9e90
	defb 000h
l6550_fin:
; Todo montado en la pagina 0 y copiado de una vez, para que no parpadee
l6560:	defw l6560_fin,6560		;9e97   6560
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,0cfh,029h,02ch,011h,0d9h,028h,00fh,020h,02ch,00fh,020h	;9e9b   COPY(0,120)-(191,207),0TO(32,32),3:
	defb 029h,02ch,014h,03ah	;9eb3
	defb 083h,03ah	;9eb7   NEXT:
	defb 08eh	;9eb9   RETURN
	defb 000h
l6560_fin:

susto_brazos:
; El samurai crece desde el centro: primero una raya
l6570:	defw l6570_fin,6570		;9ebb   6570
	defb 082h,049h,0efh,011h,0d9h,00fh,0dfh,0dch,00fh,010h,03ah	;9ebf   FORI=0TO223STEP16:
	defb 0d6h,028h,049h,02ch,00fh,080h,029h,0f2h,028h,049h,0f1h,00fh,00fh,02ch,00fh,087h,029h,02ch,012h,0d9h,028h,049h,0f1h,00fh	;9eca   COPY(I,128)-(I+15,135),1TO(I+16,56),3:
	defb 010h,02ch,00fh,038h,029h,02ch,014h,03ah	;9ee2
	defb 083h	;9eea   NEXT
	defb 000h
l6570_fin:
; Que se abre hacia arriba y hacia abajo
l6580:	defw l6580_fin,6580		;9eec   6580
	defb 057h,0efh,00fh,064h,03ah	;9ef0   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;9ef5   GOSUB500:
	defb 082h,049h,0efh,00fh,088h,0d9h,00fh,0afh,03ah	;9efa   FORI=136TO175:
	defb 0d6h,028h,011h,02ch,01ch,007h,001h,0f2h,049h,029h,0f2h,028h,00fh,0dfh,02ch,01ch,007h,001h,0f2h,049h,029h,02ch,012h,0d9h	;9f03   COPY(0,263-I)-(223,263-I),1TO(16,191-I),3:
	defb 028h,00fh,010h,02ch,00fh,0bfh,0f2h,049h,029h,02ch,014h,03ah	;9f1b
	defb 0d6h,028h,011h,02ch,049h,029h,0f2h,028h,00fh,0dfh,02ch,049h,029h,02ch,012h,0d9h,028h,00fh,010h,02ch,049h,0f2h,00fh,048h	;9f27   COPY(0,I)-(223,I),1TO(16,I-72),3:
	defb 029h,02ch,014h,03ah	;9f3f
	defb 083h,03ah	;9f43   NEXT:
	defb 08eh	;9f45   RETURN
	defb 000h
l6580_fin:

susto_mano:
; Su mano se acerca y le agarra
l6590:	defw l6590_fin,6590		;9f47   6590
	defb 082h,049h,0efh,011h,0d9h,00fh,038h,03ah	;9f4b   FORI=0TO56:
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,05fh,02ch,00fh,0afh,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,060h	;9f53   COPY(0,120)-(95,175),1TO(96,96),0:
	defb 029h,02ch,011h,03ah	;9f6b
	defb 0d6h,028h,00fh,048h,02ch,00fh,058h,029h,0f2h,028h,00fh,087h,02ch,00fh,08fh,029h,02ch,013h,0d9h,028h,00fh,060h,0f1h,049h	;9f6f   COPY(72,88)-(135,143),2TO(96+I/4,152-I),0,TPSET:
	defb 0f4h,015h,02ch,00fh,098h,0f2h,049h,029h,02ch,011h,02ch,054h,0c2h,03ah	;9f87
	defb 0d6h,028h,00fh,060h,02ch,00fh,060h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,097h,029h,02ch,011h,0d9h,028h,00fh,010h,02ch,00fh	;9f95   COPY(96,96)-(191,151),0TO(16,48),3:
	defb 030h,029h,02ch,014h,03ah	;9fad
	defb 083h,03ah	;9fb2   NEXT:
	defb 08eh	;9fb4   RETURN
	defb 000h
l6590_fin:

susto_clase:
; La clase con el y el samurai
l6600:	defw l6600_fin,6600		;9fb6   6600
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,057h,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh,020h,029h	;9fba   COPY(0,0)-(191,87),1TO(32,32),3:
	defb 02ch,014h,03ah	;9fd2
	defb 0d6h,028h,011h,02ch,00fh,058h,029h,0f2h,028h,00fh,047h,02ch,00fh,0afh,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh,020h	;9fd5   COPY(0,88)-(71,175),2TO(32,32),3,TPSET:
	defb 029h,02ch,014h,02ch,054h,0c2h,03ah	;9fed
	defb 0d6h,028h,00fh,088h,02ch,00fh,058h,029h,0f2h,028h,00fh,0c7h,02ch,00fh,09fh,029h,02ch,013h,0d9h,028h,00fh,088h,02ch,00fh	;9ff4   COPY(136,88)-(199,159),2TO(136,32),3,TPSET:
	defb 020h,029h,02ch,014h,02ch,054h,0c2h,03ah	;a00c
	defb 0d6h,028h,011h,02ch,00fh,0b0h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,080h,02ch,00fh,068h	;a014   COPY(0,176)-(79,191),2TO(128,104),3,TPSET:
	defb 029h,02ch,014h,02ch,054h,0c2h,03ah	;a02c
	defb 08eh	;a033   RETURN
	defb 000h
l6600_fin:

susto_puerta:
; Las puertas del fondo
l6610:	defw l6610_fin,6610		;a035   6610
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,057h,029h,02ch,013h,0d9h,028h,00fh,018h,02ch,00fh,020h,029h	;a039   COPY(0,0)-(207,87),2TO(24,32),3:
	defb 02ch,014h,03ah	;a051
	defb 08eh	;a054   RETURN
	defb 000h
l6610_fin:

susto_huye:
; Abre la puerta en cuatro pasos, con ruido
l6620:	defw l6620_fin,6620		;a056   6620
	defb 0d6h,028h,00fh,050h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,080h,02ch,00fh	;a05a   COPY(80,160)-(127,191),2TO(128,128),2:
	defb 080h,029h,02ch,013h,03ah	;a072
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;a077   FORI=0TO3:
	defb 0d6h,028h,00fh,088h,02ch,00fh,080h,029h,0f2h,028h,00fh,0abh,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,03ah,0f1h,049h	;a07e   COPY(136,128)-(171,191),2TO(58+I*8,56),3:
	defb 0f3h,019h,02ch,00fh,038h,029h,02ch,014h,03ah	;a096
	defb 057h,0efh,00fh,014h,03ah	;a09f   W=20:
	defb 08dh,00eh,012h,002h,03ah	;a0a4   GOSUB530:
	defb 083h,03ah	;a0a9   NEXT:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,024h,000h,029h,03ah	;a0ab   _SOUT(&H24):
	defb 0d6h,028h,00fh,080h,02ch,00fh,080h,029h,0f2h,028h,00fh,0afh,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,040h,02ch,00fh	;a0b6   COPY(128,128)-(175,191),2TO(64,56),3
	defb 038h,029h,02ch,014h	;a0ce
	defb 000h
l6620_fin:
; Guarda el fondo para dibujar encima
l6630:	defw l6630_fin,6630		;a0d3   6630
	defb 057h,0efh,01ch,02ch,001h,03ah	;a0d7   W=300:
	defb 08dh,00eh,012h,002h,03ah	;a0dd   GOSUB530:
	defb 0d6h,028h,00fh,018h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,081h,029h,02ch,014h,0d9h,028h,011h,02ch,00fh,058h	;a0e2   COPY(24,56)-(95,129),3TO(0,88),2
	defb 029h,02ch,013h	;a0fa
	defb 000h
l6630_fin:
; Corre: primer dibujo
l6640:	defw l6640_fin,6640		;a0fe   6640
	defb 08dh,00eh,018h,01ah,03ah	;a102   GOSUB6680:
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,058h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,087h,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh	;a107   COPY(224,88)-(255,135),1TO(32,40),2,TPSET:
	defb 028h,029h,02ch,013h,02ch,054h,0c2h,03ah	;a11f
	defb 08dh,00eh,022h,01ah	;a127   GOSUB6690
	defb 000h
l6640_fin:
; El segundo
l6650:	defw l6650_fin,6650		;a12c   6650
	defb 08dh,00eh,018h,01ah,03ah	;a130   GOSUB6680:
	defb 0d6h,028h,00fh,0e0h,02ch,00fh,088h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0b7h,029h,02ch,012h,0d9h,028h,00fh,018h,02ch,00fh	;a135   COPY(224,136)-(255,183),1TO(24,40),2,TPSET:
	defb 028h,029h,02ch,013h,02ch,054h,0c2h,03ah	;a14d
	defb 08dh,00eh,022h,01ah	;a155   GOSUB6690
	defb 000h
l6650_fin:
; El tercero
l6660:	defw l6660_fin,6660		;a15a   6660
	defb 08dh,00eh,018h,01ah,03ah	;a15e   GOSUB6680:
	defb 0d6h,028h,00fh,0d8h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,02fh,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,028h,029h	;a163   COPY(216,0)-(255,47),2TO(0,40),2,TPSET:
	defb 02ch,013h,02ch,054h,0c2h,03ah	;a17b
	defb 08dh,00eh,022h,01ah	;a181   GOSUB6690
	defb 000h
l6660_fin:
; El cuarto
l6665:	defw l6665_fin,6665		;a186   6665
	defb 08dh,00eh,018h,01ah,03ah	;a18a   GOSUB6680:
	defb 0d6h,028h,00fh,0e8h,02ch,00fh,088h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0b7h,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,028h	;a18f   COPY(232,136)-(255,183),1TO(0,40),2,TPSET:
	defb 029h,02ch,013h,02ch,054h,0c2h,03ah	;a1a7
	defb 08dh,00eh,022h,01ah	;a1ae   GOSUB6690
	defb 000h
l6665_fin:
; Ya ha salido
l6670:	defw l6670_fin,6670		;a1b3   6670
	defb 08dh,00eh,018h,01ah,03ah	;a1b7   GOSUB6680:
	defb 08dh,00eh,022h,01ah	;a1bc   GOSUB6690
	defb 000h
l6670_fin:

susto_repone:
; Devuelve el fondo a la copia
l6680:	defw l6680_fin,6680		;a1c1   6680
	defb 0d6h,028h,011h,02ch,00fh,058h,029h,0f2h,028h,00fh,047h,02ch,00fh,097h,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,018h,029h	;a1c5   COPY(0,88)-(71,151),2TO(0,24),2:
	defb 02ch,013h,03ah	;a1dd
	defb 08eh	;a1e0   RETURN
	defb 000h
l6680_fin:

susto_copia:
; Y lleva la copia a la pantalla
l6690:	defw l6690_fin,6690		;a1e2   6690
	defb 0d6h,028h,011h,02ch,00fh,018h,029h,0f2h,028h,00fh,047h,02ch,00fh,057h,029h,02ch,013h,0d9h,028h,00fh,018h,02ch,00fh,038h	;a1e6   COPY(0,24)-(71,87),2TO(24,56),3:
	defb 029h,02ch,014h,03ah	;a1fe
	defb 057h,0efh,00fh,01eh,03ah	;a202   W=30:
	defb 08dh,00eh,012h,002h,03ah	;a207   GOSUB530:
	defb 08eh	;a20c   RETURN
	defb 000h
l6690_fin:

susto_profesor:
; El profesor sale detras
l6700:	defw l6700_fin,6700		;a20e   6700
	defb 08dh,00eh,018h,01ah,03ah	;a212   GOSUB6680:
	defb 0d6h,028h,00fh,0d8h,02ch,00fh,030h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,067h,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh	;a217   COPY(216,48)-(255,103),2TO(32,32),2,TPSET:
	defb 020h,029h,02ch,013h,02ch,054h,0c2h,03ah	;a22f
	defb 08dh,00eh,022h,01ah	;a237   GOSUB6690
	defb 000h
l6700_fin:
; Y seniala
l6710:	defw l6710_fin,6710		;a23c   6710
	defb 08dh,00eh,018h,01ah,03ah	;a240   GOSUB6680:
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,068h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,09fh,029h,02ch,013h,0d9h,028h,019h,02ch,00fh,020h	;a245   COPY(208,104)-(255,159),2TO(8,32),2,TPSET:
	defb 029h,02ch,013h,02ch,054h,0c2h,03ah	;a25d
	defb 08dh,00eh,022h,01ah,03ah	;a264   GOSUB6690:
	defb 08eh	;a269   RETURN
	defb 000h
l6710_fin:


; ===== 3. EL PASILLO =====

pasillo:
; F(1), lo que ha visto; F(2), el extintor: 2, en la mano; 3, sin el seguro
l7000:	defw l7000_fin,7000		;a26b   7000
	defb 046h,028h,012h,029h,0efh,011h,03ah	;a26f   F(1)=0:
	defb 046h,028h,013h,029h,0efh,011h,03ah,08fh,0e6h,023h,033h	;a276   F(2)=0'#3
	defb 000h
l7000_fin:
; El pasillo y el corriendo
l7010:	defw l7010_fin,7010		;a282   7010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a286   SETPAGE,3:
	defb 09fh,03ah	;a28e   CLS:
	defb 0cfh,022h,061h,02dh,035h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;a290   BLOAD"a-5.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;a29d   _BIRON(3,0,1,0)
	defb 000h
l7010_fin:
; El extintor y el samurai
l7020:	defw l7020_fin,7020		;a2ad   7020
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;a2b1   SETPAGE,3:
	defb 09fh,03ah	;a2b9   CLS:
	defb 0cfh,022h,061h,02dh,036h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;a2bb   BLOAD"a-6.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;a2c8   _BIRON(3,0,2,0)
	defb 000h
l7020_fin:
; Los colores de la carrera: el sexto juego
l7025:	defw l7025_fin,7025		;a2d8   7025
	defb 08dh,00eh,0d4h,008h	;a2dc   GOSUB2260
	defb 000h
l7025_fin:
; La musica de la persecucion
l7030:	defw l7030_fin,7030		;a2e1   7030
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;a2e5   SETPAGE3,3:
	defb 09fh,03ah	;a2ee   CLS:
	defb 053h,04eh,0efh,00ch,00fh,000h,03ah	;a2f0   SN=&HF:
	defb 08dh,00eh,058h,002h	;a2f7   GOSUB600
	defb 000h
l7030_fin:
; Entra corriendo
l7040:	defw l7040_fin,7040		;a2fc   7040
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,012h,029h,03ah	;a300   _FI(-1,1):
	defb 08dh,00eh,056h,01dh,03ah	;a30a   GOSUB7510:
	defb 08dh,00eh,034h,008h,03ah	;a30f   GOSUB2100:
	defb 08dh,00eh,060h,01dh	;a314   GOSUB7520
	defb 000h
l7040_fin:

pasillo_extintor:
; Llega al extintor y se para, jadeando
l7050:	defw l7050_fin,7050		;a319   7050
	defb 08dh,00eh,03eh,008h,03ah	;a31d   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;a322   GOSUB2040:
	defb 08dh,00eh,0ach,008h,03ah	;a327   GOSUB2220:
	defb 08dh,00eh,088h,01dh,03ah	;a32c   GOSUB7560:
	defb 08dh,00eh,034h,008h,03ah	;a331   GOSUB2100:
	defb 08dh,00eh,092h,01dh	;a336   GOSUB7570
	defb 000h
l7050_fin:

pasillo_menu:
; Mirar, coger, usar, huir
l7100:	defw l7100_fin,7100		;a33b   7100
	defb 020h,08dh,00eh,002h,008h,03ah	;a33f    GOSUB2050:
	defb 043h,04dh,0efh,015h,03ah	;a345   CM=4:
	defb 08ch,00eh,0c6h,01bh,03ah	;a34a   RESTORE7110:
	defb 08dh,00eh,0dch,005h,03ah	;a34f   GOSUB1500:
	defb 089h,00eh,0d0h,01bh	;a354   GOTO7120
	defb 000h
l7100_fin:
; Sus nombres
l7110:	defw l7110_fin,7110		;a359   7110
	defb 084h,020h,0f0h,0f9h,02ch,0e4h,0f9h,02ch,0e2h,096h,093h,02ch,0e6h,099h,0deh,0f9h	;a35d   DATA みる,とる,つかう,にけ゛る
	defb 000h
l7110_fin:
;     Usar
;     Huir
; A donde lleva cada una
l7120:	defw l7120_fin,7120		;a36e   7120
	defb 095h,053h,043h,089h,00eh,0dah,01bh,02ch,00eh,0f8h,01bh,02ch,00eh,016h,01ch,02ch,00eh,034h,01ch	;a372   ONSCGOTO7130,7160,7190,7220
	defb 000h
l7120_fin:
; Mirar: el samurai le sigue
l7130:	defw l7130_fin,7130		;a386   7130
	defb 08bh,046h,028h,012h,029h,0efh,011h,0dah	;a38a   IFF(1)=0THEN
	defb 04dh,024h,0efh,022h,030h,0bbh,0d1h,0d7h,0b2h,096h,0deh,0a4h,095h,08fh,0e3h,098h,0f9h,0a1h,022h,03ah	;a392   M$="0サムライか゛、おってくる。":
	defb 08dh,00eh,0c8h,000h,03ah	;a3a6   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a3ab   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a3b0   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;a3b5   GOSUB2050:
	defb 046h,028h,012h,029h,0efh,012h,03ah	;a3ba   F(1)=1:
	defb 089h,00eh,0bch,01bh	;a3c1   GOTO7100
	defb 000h
l7130_fin:
;     El samurai me sigue.
; Mirar otra vez: hay un extintor. Solo entonces se puede coger
l7140:	defw l7140_fin,7140		;a3c6   7140
	defb 08bh,046h,028h,013h,029h,0efh,011h,0dah	;a3ca   IFF(2)=0THEN
	defb 04dh,024h,0efh,022h,030h,063h,064h,065h,096h,0deh,020h,091h,0f9h,09fh,0deh,0a1h,022h,03ah	;a3d2   M$="0cdeか゛ あるそ゛。":
	defb 08dh,00eh,0c8h,000h,03ah	;a3e4   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a3e9   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a3ee   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;a3f3   GOSUB2050:
	defb 046h,028h,012h,029h,0efh,013h,03ah	;a3f8   F(1)=2:
	defb 089h,00eh,0bch,01bh	;a3ff   GOTO7100
	defb 000h
l7140_fin:
;     Hay un extintor.
; Con el en la mano, solo ve al samurai
l7145:	defw l7145_fin,7145		;a404   7145
	defb 04dh,024h,0efh,022h,030h,0bbh,0d1h,0d7h,0b2h,096h,0deh,0a4h,095h,08fh,0e3h,098h,0f9h,0a1h,022h,03ah	;a408   M$="0サムライか゛、おってくる。":
	defb 08dh,00eh,0c8h,000h,03ah	;a41c   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a421   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a426   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;a42b   GOSUB2050:
	defb 089h,00eh,0bch,01bh	;a430   GOTO7100
	defb 000h
l7145_fin:
;     El samurai me sigue.
; "El que?": no hay nada que coger o que usar
l7150:	defw l7150_fin,7150		;a435   7150
	defb 04dh,024h,0efh,022h,030h,0e5h,0e6h,086h,082h,022h,03ah	;a439   M$="0なにを♣":
	defb 08dh,00eh,0c8h,000h,03ah	;a444   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a449   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a44e   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;a453   GOSUB2050:
	defb 089h,00eh,0bch,01bh	;a458   GOTO7100
	defb 000h
l7150_fin:
;     El que?
; Coger: la primera vez, el extintor
l7160:	defw l7160_fin,7160		;a45d   7160
	defb 08bh,046h,028h,012h,029h,0f0h,0eeh,013h,0dah	;a461   IFF(1)<>2THEN
	defb 00eh,0eeh,01bh	;a46a   7150
	defb 03ah,0a1h,095h,046h,028h,013h,029h,089h,00eh,0eeh,01bh,02ch,00eh,00ch,01ch,02ch,00eh,0eeh,01bh	;a46d   ELSEONF(2)GOTO7150,7180,7150
	defb 000h
l7160_fin:
; Ya lo tiene
l7170:	defw l7170_fin,7170		;a481   7170
	defb 04dh,024h,0efh,022h,030h,063h,064h,065h,086h,020h,0e4h,08fh,0e0h,0a1h,022h,03ah	;a485   M$="0cdeを とった。":
	defb 08dh,00eh,0c8h,000h,03ah	;a495   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a49a   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a49f   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;a4a4   GOSUB2050:
	defb 046h,028h,013h,029h,0efh,013h,03ah	;a4a9   F(2)=2:
	defb 089h,00eh,0bch,01bh	;a4b0   GOTO7100
	defb 000h
l7170_fin:
;     He cogido el extintor.
; Coger otra vez: le quita el seguro
l7180:	defw l7180_fin,7180		;a4b5   7180
	defb 04dh,024h,0efh,022h,030h,063h,064h,065h,0e9h,020h,060h,061h,0cbh,0dfh,0ddh,086h,0e4h,08fh,0e0h,0a1h,022h,03ah	;a4b9   M$="0cdeの `aヒ゜ンをとった。":
	defb 08dh,00eh,0c8h,000h,03ah	;a4cf   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a4d4   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a4d9   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;a4de   GOSUB2050:
	defb 046h,028h,013h,029h,0efh,014h,03ah	;a4e3   F(2)=3:
	defb 089h,00eh,0bch,01bh	;a4ea   GOTO7100
	defb 000h
l7180_fin:
;     Le he quitado el seguro al extintor.
; Usar: hace falta tenerlo
l7190:	defw l7190_fin,7190		;a4ef   7190
	defb 08bh,046h,028h,013h,029h,0efh,011h,0dah	;a4f3   IFF(2)=0THEN
	defb 00eh,0eeh,01bh	;a4fb   7150
	defb 03ah,0a1h,095h,046h,028h,013h,029h,089h,00eh,020h,01ch,02ch,00eh,020h,01ch,02ch,00eh,02ah,01ch	;a4fe   ELSEONF(2)GOTO7200,7200,7210
	defb 000h
l7190_fin:
; Con el seguro puesto no dispara: "No puedo apretar la palanca!"
l7200:	defw l7200_fin,7200		;a512   7200
	defb 08dh,00eh,03eh,008h,03ah	;a516   GOSUB2110:
	defb 08dh,00eh,0bah,01dh,03ah	;a51b   GOSUB7610:
	defb 08dh,00eh,034h,008h,03ah	;a520   GOSUB2100:
	defb 04dh,024h,0efh,022h,030h,063h,064h,065h,086h,020h,0bbh,0d1h,0d7h,0b2h,0e6h,020h,0f1h,099h,0f9h,080h,022h,03ah	;a525   M$="0cdeを サムライに むける♠":
	defb 08dh,00eh,0c8h,000h,03ah	;a53b   GOSUB200:
	defb 08dh,00eh,0c4h,01dh,03ah	;a540   GOSUB7620:
	defb 04dh,024h,0efh,022h,030h,0a2h,09ah,0fah,0e3h,0deh,0f3h,020h,098h,0f7h,094h,08ah,0b0h,080h,080h,0a3h,022h,03ah	;a545   M$="0「これて゛も くらえぇー♠♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a55b   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a560   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a565   GOSUB500:
	defb 04dh,024h,0efh,022h,030h,0a2h,098h,09fh,08bh,080h,020h,0e5h,0fdh,0e0h,0deh,0f6h,020h,09ah,0e9h,063h,064h,065h,0eah,080h	;a56a   M$="0「くそぉ♠ なんた゛よ このcdeは♠1ひけねーそ゛、レハ゛ーか゛♠」":
	defb 031h,0ebh,099h,0e8h,0b0h,09fh,0deh,0a4h,0dah,0cah,0deh,0b0h,096h,0deh,080h,0a3h,022h,03ah	;a582
	defb 08dh,00eh,0c8h,000h,03ah	;a594   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a599   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a59e   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;a5a3   GOSUB2050:
	defb 046h,028h,013h,029h,0efh,013h,03ah	;a5a8   F(2)=2:
	defb 089h,00eh,0bch,01bh	;a5af   GOTO7100
	defb 000h
l7200_fin:
;     Apunto al samurai con el extintor!
;     "Toma esto!!"
;     "Mierda! Que le pasa a este extintor? / No se puede apretar la palanca!"
; Sin el seguro, dispara: a la escena siguiente
l7210:	defw l7210_fin,7210		;a5b4   7210
	defb 08dh,00eh,03eh,008h,03ah	;a5b8   GOSUB2110:
	defb 08dh,00eh,0bah,01dh,03ah	;a5bd   GOSUB7610:
	defb 08dh,00eh,034h,008h,03ah	;a5c2   GOSUB2100:
	defb 04dh,024h,0efh,022h,030h,063h,064h,065h,086h,020h,0bbh,0d1h,0d7h,0b2h,0e6h,020h,0f1h,099h,0f9h,080h,022h,03ah	;a5c7   M$="0cdeを サムライに むける♠":
	defb 08dh,00eh,0c8h,000h,03ah	;a5dd   GOSUB200:
	defb 08dh,00eh,0c4h,01dh,03ah	;a5e2   GOSUB7620:
	defb 04dh,024h,0efh,022h,030h,0a2h,09ah,0fah,0e3h,0deh,0f3h,020h,098h,0f7h,094h,08ah,0b0h,080h,080h,0a3h,022h,03ah	;a5e7   M$="0「これて゛も くらえぇー♠♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a5fd   GOSUB200:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,031h,000h,029h,03ah	;a602   _SOUT(&H31):
	defb 08dh,00eh,0ceh,01dh,03ah	;a60d   GOSUB7630:
	defb 08dh,00eh,002h,008h,03ah	;a612   GOSUB2050:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;a617   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;a622   GOSUB2110:
	defb 089h,00eh,040h,01fh	;a627   GOTO8000
	defb 000h
l7210_fin:
;     Apunto al samurai con el extintor!
;     "Toma esto!!"
; Huir sin el: le tiemblan las piernas
l7220:	defw l7220_fin,7220		;a62c   7220
	defb 08bh,046h,028h,013h,029h,0efh,011h,0dah	;a630   IFF(2)=0THEN
	defb 04dh,024h,0efh,022h,030h,05eh,05fh,0e3h,0deh,020h,066h,096h,0deh,020h,0b6h,0deh,0b8h,0b6h,0deh,0b8h,0e4h,0ech,0f9h,094h	;a638   M$="0^_て゛ fか゛ カ゛クカ゛クとふるえる。12ほ゛くは ふるえるfて゛ gった。":
	defb 0f9h,0a1h,031h,032h,0eeh,0deh,098h,0eah,020h,0ech,0f9h,094h,0f9h,066h,0e3h,0deh,020h,067h,08fh,0e0h,0a1h,022h,03ah	;a650
	defb 08dh,00eh,0c8h,000h,03ah	;a667   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a66c   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a671   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;a676   GOSUB2050:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;a67b   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;a686   GOSUB2110:
	defb 089h,00eh,048h,01ch	;a68b   GOTO7240
	defb 000h
l7220_fin:
;     Del miedo me tiemblan las piernas. / Corri con las piernas temblando.
; Huir con el: lo tira
l7230:	defw l7230_fin,7230		;a690   7230
	defb 04dh,024h,0efh,022h,030h,0e6h,099h,0deh,0f9h,080h,031h,032h,063h,064h,065h,086h,020h,09dh,0e3h,0e3h,0a4h,067h,08fh,0e0h	;a694   M$="0にけ゛る♠12cdeを すてて、gった。":
	defb 0a1h,022h,03ah	;a6ac
	defb 08dh,00eh,0c8h,000h,03ah	;a6af   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a6b4   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a6b9   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;a6be   GOSUB2050:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;a6c3   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;a6ce   GOSUB2110:
	defb 089h,00eh,048h,01ch	;a6d3   GOTO7240
	defb 000h
l7230_fin:
;     A correr! / Tire el extintor y corri.
; Se tropieza
l7240:	defw l7240_fin,7240		;a6d8   7240
	defb 08dh,00eh,0f8h,007h,03ah	;a6dc   GOSUB2040:
	defb 08dh,00eh,0d8h,01dh,03ah	;a6e1   GOSUB7640:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,012h,029h,03ah	;a6e6   _FI(-1,1):
	defb 08dh,00eh,034h,008h,03ah	;a6f0   GOSUB2100:
	defb 08dh,00eh,0e2h,01dh	;a6f5   GOSUB7650
	defb 000h
l7240_fin:
; Una huida menos. Cada una, con un grito distinto
l7250:	defw l7250_fin,7250		;a6fa   7250
	defb 048h,050h,0efh,048h,050h,0f2h,012h,03ah	;a6fe   HP=HP-1:
	defb 095h,048h,050h,089h,00eh,084h,01ch,02ch,00eh,07ah,01ch,02ch,00eh,070h,01ch,02ch,00eh,066h,01ch	;a706   ONHPGOTO7300,7290,7280,7270
	defb 000h
l7250_fin:
; A la quinta le dan: salta directamente al titulo, sin pasar por el espejo
l7260:	defw l7260_fin,7260		;a71a   7260
	defb 04dh,024h,0efh,022h,030h,0a2h,098h,0deh,0ech,08fh,080h,080h,0a3h,022h,03ah	;a71e   M$="0「く゛ふっ♠♠」":
	defb 08dh,00eh,0c8h,000h,03ah	;a72d   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a732   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a737   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;a73c   GOSUB2050:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;a741   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;a74c   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;a751   GOSUB2040:
	defb 053h,04eh,0efh,011h,03ah	;a756   SN=0:
	defb 08dh,00eh,058h,002h,03ah	;a75b   GOSUB600:
	defb 089h,00eh,028h,023h	;a760   GOTO9000
	defb 000h
l7260_fin:
;     "Ugh!!"
; La primera
l7270:	defw l7270_fin,7270		;a765   7270
	defb 04dh,024h,0efh,022h,030h,0a2h,093h,0fch,091h,091h,091h,087h,080h,0a3h,022h,03ah	;a769   M$="0「うわあああぁ♠」":
	defb 089h,00eh,089h,01ch	;a779   GOTO7305
	defb 000h
l7270_fin:
;     "Uaaaah!"
; La segunda: "Otra vez?"
l7280:	defw l7280_fin,7280		;a77e   7280
	defb 04dh,024h,0efh,022h,030h,0a2h,0efh,0e0h,096h,0f6h,08fh,080h,0a3h,022h,03ah	;a782   M$="0「またかよっ♠」":
	defb 089h,00eh,089h,01ch	;a791   GOTO7305
	defb 000h
l7280_fin:
;     "Otra vez!?"
; La tercera
l7290:	defw l7290_fin,7290		;a796   7290
	defb 04dh,024h,0efh,022h,030h,0a2h,092h,08fh,0e3h,08ah,08ah,08ah,080h,0a3h,022h,03ah	;a79a   M$="0「いってぇぇぇ♠」":
	defb 089h,00eh,089h,01ch	;a7aa   GOTO7305
	defb 000h
l7290_fin:
;     "Aaay, que daniooo!"
; La cuarta: "Ya no puedo mas!"
l7300:	defw l7300_fin,7300		;a7af   7300
	defb 04dh,024h,0efh,022h,030h,0a2h,0f3h,0b0h,0a4h,092h,0f4h,08fh,080h,0a3h,022h,03ah	;a7b3   M$="0「もー、いやっ♠」":
	defb 089h,00eh,089h,01ch	;a7c3   GOTO7305
	defb 000h
l7300_fin:
;     "Ya no puedo mas!"
; Se cae, y el pasillo empieza de nuevo
l7305:	defw l7305_fin,7305		;a7c8   7305
	defb 08dh,00eh,0c8h,000h,03ah	;a7cc   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;a7d1   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;a7d6   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;a7db   GOSUB2050:
	defb 04dh,024h,0efh,022h,030h,0e6h,099h,0deh,0f6h,093h,0e4h,09ch,0e0h,096h,0deh,0a4h,066h,096h,0deh,020h,0efh,0e4h,0f3h,0e6h	;a7e0   M$="0にけ゛ようとしたか゛、fか゛ まともにうこ゛かない。2 ほ゛くは ころんて゛しまった。":
	defb 093h,09ah,0deh,096h,0e5h,092h,0a1h,032h,020h,0eeh,0deh,098h,0eah,020h,09ah,0fbh,0fdh,0e3h,0deh,09ch,0efh,08fh,0e0h,0a1h	;a7f8
	defb 022h,03ah	;a810
	defb 08dh,00eh,0c8h,000h,03ah	;a812   GOSUB200:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;a817   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;a822   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;a827   GOSUB2040:
	defb 08dh,00eh,002h,008h	;a82c   GOSUB2050
	defb 000h
l7305_fin:
;     Intente huir, pero las piernas no me respondian. Me cai al suelo.
; Si llevaba el extintor, sigue sabiendo donde esta
l7310:	defw l7310_fin,7310		;a831   7310
	defb 08bh,046h,028h,013h,029h,0f0h,0eeh,011h,0dah	;a835   IFF(2)<>0THEN
	defb 046h,028h,012h,029h,0efh,013h	;a83e   F(1)=2
	defb 03ah,0a1h,046h,028h,012h,029h,0efh,012h	;a844   ELSEF(1)=1
	defb 000h
l7310_fin:
; Pero lo ha perdido
l7320:	defw l7320_fin,7320		;a84d   7320
	defb 046h,028h,013h,029h,0efh,011h,03ah	;a851   F(2)=0:
	defb 089h,00eh,08ah,01bh	;a858   GOTO7050
	defb 000h
l7320_fin:


; ===== 3. SUS DIBUJOS =====
; Las rutinas del pasillo
l7500:	defw l7500_fin,7500		;a85d   7500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,033h	;a861   '#3
	defb 000h
l7500_fin:

pasillo_monta:
; Las rayas de fondo y su cara, de perfil
l7510:	defw l7510_fin,7510		;a867   7510
	defb 082h,049h,0efh,012h,0d9h,013h,03ah	;a86b   FORI=1TO2:
	defb 0d6h,028h,011h,02ch,00fh,098h,029h,0f2h,028h,00fh,06fh,02ch,00fh,0b7h,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh,020h	;a872   COPY(0,152)-(111,183),2TO(32,32*I),3:
	defb 0f3h,049h,029h,02ch,014h,03ah	;a88a
	defb 083h,03ah	;a890   NEXT:
	defb 0d6h,028h,011h,02ch,00fh,068h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0a7h,029h,02ch,012h,0d9h,028h,00fh,090h,02ch,00fh,020h	;a892   COPY(0,104)-(79,167),1TO(144,32),3:
	defb 029h,02ch,014h,03ah	;a8aa
	defb 08eh	;a8ae   RETURN
	defb 000h
l7510_fin:

pasillo_corre:
; Corre: la cara baja y sube 8 puntos, 51 veces
l7520:	defw l7520_fin,7520		;a8b0   7520
	defb 082h,049h,0efh,011h,0d9h,00fh,032h,03ah	;a8b4   FORI=0TO50:
	defb 0d6h,028h,011h,02ch,00fh,068h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0a7h,029h,02ch,012h,0d9h,028h,00fh,090h,02ch,00fh,020h	;a8bc   COPY(0,104)-(79,167),1TO(144,32),3
	defb 029h,02ch,014h	;a8d4
	defb 000h
l7520_fin:
; Mientras, los tres colores de las rayas se turnan: parece que pasan
l7525:	defw l7525_fin,7525		;a8d8   7525
	defb 0bdh,0efh,028h,00fh,00ah,02ch,011h,02ch,013h,02ch,015h,029h,03ah	;a8dc   COLOR=(10,0,2,4):
	defb 0bdh,0efh,028h,019h,02ch,013h,02ch,015h,02ch,017h,029h,03ah	;a8e9   COLOR=(8,2,4,6):
	defb 0bdh,0efh,028h,01ah,02ch,011h,02ch,013h,02ch,015h,029h,03ah	;a8f5   COLOR=(9,0,2,4):
	defb 0bdh,0efh,028h,00fh,00ah,02ch,011h,02ch,013h,02ch,015h,029h,03ah	;a901   COLOR=(10,0,2,4):
	defb 057h,0efh,011h,03ah	;a90e   W=0:
	defb 08dh,00eh,012h,002h	;a912   GOSUB530
	defb 000h
l7525_fin:
; La cara, 8 puntos mas abajo
l7530:	defw l7530_fin,7530		;a917   7530
	defb 0d6h,028h,011h,02ch,00fh,070h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0afh,029h,02ch,012h,0d9h,028h,00fh,090h,02ch,00fh,020h	;a91b   COPY(0,112)-(79,175),1TO(144,32),3
	defb 029h,02ch,014h	;a933
	defb 000h
l7530_fin:
; Otro turno de colores
l7535:	defw l7535_fin,7535		;a937   7535
	defb 0bdh,0efh,028h,019h,02ch,011h,02ch,013h,02ch,015h,029h,03ah	;a93b   COLOR=(8,0,2,4):
	defb 0bdh,0efh,028h,01ah,02ch,013h,02ch,015h,02ch,017h,029h,03ah	;a947   COLOR=(9,2,4,6):
	defb 0bdh,0efh,028h,00fh,00ah,02ch,011h,02ch,013h,02ch,015h,029h,03ah	;a953   COLOR=(10,0,2,4):
	defb 057h,0efh,011h,03ah	;a960   W=0:
	defb 08dh,00eh,012h,002h	;a964   GOSUB530
	defb 000h
l7535_fin:
; Y otros 8
l7540:	defw l7540_fin,7540		;a969   7540
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,04fh,02ch,00fh,0b7h,029h,02ch,012h,0d9h,028h,00fh,090h,02ch,00fh,020h	;a96d   COPY(0,120)-(79,183),1TO(144,32),3
	defb 029h,02ch,014h	;a985
	defb 000h
l7540_fin:
; El tercero
l7545:	defw l7545_fin,7545		;a989   7545
	defb 0bdh,0efh,028h,019h,02ch,011h,02ch,013h,02ch,015h,029h,03ah	;a98d   COLOR=(8,0,2,4):
	defb 0bdh,0efh,028h,01ah,02ch,011h,02ch,013h,02ch,015h,029h,03ah	;a999   COLOR=(9,0,2,4):
	defb 0bdh,0efh,028h,00fh,00ah,02ch,013h,02ch,015h,02ch,017h,029h,03ah	;a9a5   COLOR=(10,2,4,6):
	defb 057h,0efh,011h,03ah	;a9b2   W=0:
	defb 08dh,00eh,012h,002h	;a9b6   GOSUB530
	defb 000h
l7545_fin:
; Otra vuelta
l7550:	defw l7550_fin,7550		;a9bb   7550
	defb 083h,03ah	;a9bf   NEXT:
	defb 08eh	;a9c1   RETURN
	defb 000h
l7550_fin:

pasillo_pared:
; La pared con el extintor; guarda un trozo para dibujar encima
l7560:	defw l7560_fin,7560		;a9c3   7560
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0bfh,02ch,00fh,057h,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh,020h,029h	;a9c7   COPY(0,0)-(191,87),2TO(32,32),3:
	defb 02ch,014h,03ah	;a9df
	defb 0d6h,028h,00fh,020h,02ch,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,057h,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,078h	;a9e2   COPY(32,16)-(127,87),2TO(0,120),0:
	defb 029h,02ch,011h,03ah	;a9fa
	defb 08eh	;a9fe   RETURN
	defb 000h
l7560_fin:

pasillo_llega:
; Tres pasos: el primero
l7570:	defw l7570_fin,7570		;aa00   7570
	defb 0d6h,028h,00fh,090h,02ch,00fh,058h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,08fh,029h,02ch,013h,0d9h,028h,00fh,020h,02ch,00fh	;aa04   COPY(144,88)-(223,143),2TO(32,136),0,TPSET:
	defb 088h,029h,02ch,011h,02ch,054h,0c2h,03ah	;aa1c
	defb 08dh,00eh,0b0h,01dh	;aa24   GOSUB7600
	defb 000h
l7570_fin:
; El segundo
l7580:	defw l7580_fin,7580		;aa29   7580
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,048h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,087h,029h,02ch,012h,0d9h,028h,00fh,010h,02ch,00fh	;aa2d   COPY(208,72)-(255,135),1TO(16,128),0,TPSET:
	defb 080h,029h,02ch,011h,02ch,054h,0c2h,03ah	;aa45
	defb 08dh,00eh,0b0h,01dh	;aa4d   GOSUB7600
	defb 000h
l7580_fin:
; El tercero
l7590:	defw l7590_fin,7590		;aa52   7590
	defb 0d6h,028h,00fh,0d0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,047h,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h,029h	;aa56   COPY(208,0)-(255,71),1TO(0,120),0,TPSET:
	defb 02ch,011h,02ch,054h,0c2h,03ah	;aa6e
	defb 08dh,00eh,0b0h,01dh,03ah	;aa74   GOSUB7600:
	defb 08eh	;aa79   RETURN
	defb 000h
l7590_fin:

pasillo_copia:
; Lo lleva a la pantalla y repone el fondo
l7600:	defw l7600_fin,7600		;aa7b   7600
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,05fh,02ch,00fh,0bfh,029h,02ch,011h,0d9h,028h,00fh,040h,02ch,00fh,030h	;aa7f   COPY(0,120)-(95,191),0TO(64,48),3:
	defb 029h,02ch,014h,03ah	;aa97
	defb 0d6h,028h,00fh,020h,02ch,00fh,010h,029h,0f2h,028h,00fh,07fh,02ch,00fh,057h,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,078h	;aa9b   COPY(32,16)-(127,87),2TO(0,120),0:
	defb 029h,02ch,011h,03ah	;aab3
	defb 057h,0efh,00fh,014h,03ah	;aab7   W=20:
	defb 08dh,00eh,012h,002h,03ah	;aabc   GOSUB530:
	defb 08eh	;aac1   RETURN
	defb 000h
l7600_fin:

pasillo_apunta:
; El con el extintor, visto desde el samurai
l7610:	defw l7610_fin,7610		;aac3   7610
	defb 08dh,00eh,0f8h,007h,03ah	;aac7   GOSUB2040:
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,067h,029h,02ch,012h,0d9h,028h,00fh,018h,02ch,00fh,010h,029h	;aacc   COPY(0,0)-(207,103),1TO(24,16),3:
	defb 02ch,014h,03ah	;aae4
	defb 0d6h,028h,00fh,0c8h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,057h,029h,02ch,013h,0d9h,028h,00fh,070h,02ch,00fh,020h	;aae7   COPY(200,0)-(255,87),2TO(112,32),3,TPSET:
	defb 029h,02ch,014h,02ch,054h,0c2h,03ah	;aaff
	defb 08eh	;ab06   RETURN
	defb 000h
l7610_fin:

pasillo_brazo:
; Levanta la manguera
l7620:	defw l7620_fin,7620		;ab08   7620
	defb 0d6h,028h,00fh,048h,02ch,00fh,010h,029h,0f2h,028h,00fh,08fh,02ch,00fh,067h,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h	;ab0c   COPY(72,16)-(143,103),1TO(0,120),0:
	defb 029h,02ch,011h,03ah	;ab24
	defb 0d6h,028h,00fh,0c8h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,017h,029h,02ch,013h,0d9h,028h,00fh,00bh,02ch,00fh,078h	;ab28   COPY(200,0)-(255,23),2TO(11,120),0,TPSET:
	defb 029h,02ch,011h,02ch,054h,0c2h,03ah	;ab40
	defb 0d6h,028h,011h,02ch,00fh,058h,029h,0f2h,028h,00fh,03fh,02ch,00fh,097h,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,090h,029h	;ab47   COPY(0,88)-(63,151),2TO(0,144),0,TPSET:
	defb 02ch,011h,02ch,054h,0c2h,03ah	;ab5f
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,047h,02ch,00fh,0cfh,029h,02ch,011h,0d9h,028h,00fh,060h,02ch,00fh,020h	;ab65   COPY(0,120)-(71,207),0TO(96,32),3:
	defb 029h,02ch,014h,03ah	;ab7d
	defb 08eh	;ab81   RETURN
	defb 000h
l7620_fin:

pasillo_disparo:
; Todo se pone blanco y vuelve: solo cambia el color 1, el del fondo
l7630:	defw l7630_fin,7630		;ab83   7630
	defb 082h,049h,0efh,011h,0d9h,018h,03ah	;ab87   FORI=0TO7:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;ab8e   COLOR=(1,I,I,I):
	defb 057h,0efh,011h,03ah	;ab9a   W=0:
	defb 08dh,00eh,012h,002h,03ah	;ab9e   GOSUB530:
	defb 083h,03ah	;aba3   NEXT:
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;aba5   FORI=7TO0STEP-1:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;abaf   COLOR=(1,I,I,I):
	defb 057h,0efh,00fh,014h,03ah	;abbb   W=20:
	defb 08dh,00eh,012h,002h,03ah	;abc0   GOSUB530:
	defb 083h,03ah	;abc5   NEXT:
	defb 08eh	;abc7   RETURN
	defb 000h
l7630_fin:

pasillo_tropieza:
; El, por el suelo
l7640:	defw l7640_fin,7640		;abc9   7640
	defb 0d6h,028h,00fh,058h,02ch,00fh,068h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,0afh,029h,02ch,012h,0d9h,028h,00fh,050h,02ch,00fh	;abcd   COPY(88,104)-(183,175),1TO(80,32),3:
	defb 020h,029h,02ch,014h,03ah	;abe5
	defb 08eh	;abea   RETURN
	defb 000h
l7640_fin:

pasillo_tiembla:
; El dibujo tiembla al azar, 21 veces
l7650:	defw l7650_fin,7650		;abec   7650
	defb 082h,049h,0efh,011h,0d9h,00fh,014h,03ah	;abf0   FORI=0TO20:
	defb 047h,058h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,010h,029h,0f1h,012h,03ah	;abf8   GX=INT(RND(1)*16)+1:
	defb 047h,059h,0efh,0ffh,085h,028h,0ffh,088h,028h,012h,029h,0f3h,00fh,010h,029h,0f1h,012h,03ah	;ac0a   GY=INT(RND(1)*16)+1:
	defb 0d6h,028h,00fh,050h,0f1h,047h,058h,02ch,00fh,068h,0f1h,047h,059h,029h,0f2h,028h,00fh,0afh,0f1h,047h,058h,02ch,00fh,0afh	;ac1c   COPY(80+GX,104+GY)-(175+GX,175+GY),1TO(80,32),3:
	defb 0f1h,047h,059h,029h,02ch,012h,0d9h,028h,00fh,050h,02ch,00fh,020h,029h,02ch,014h,03ah	;ac34
	defb 083h,03ah	;ac45   NEXT:
	defb 08eh	;ac47   RETURN
	defb 000h
l7650_fin:


; ===== 4. EL SAMURAI Y EL ESPEJO =====

espejo:
; Calla la musica: la misma orden, dos veces
l8000:	defw l8000_fin,8000		;ac49   8000
	defb 046h,028h,012h,029h,0efh,011h,03ah	;ac4d   F(1)=0:
	defb 046h,028h,013h,029h,0efh,011h,03ah	;ac54   F(2)=0:
	defb 053h,04eh,0efh,011h,03ah	;ac5b   SN=0:
	defb 08dh,00eh,058h,002h,03ah	;ac60   GOSUB600:
	defb 053h,04eh,0efh,011h,03ah	;ac65   SN=0:
	defb 08dh,00eh,058h,002h,03ah	;ac6a   GOSUB600:
	defb 03ah,08fh,0e6h,023h,033h	;ac6f   '#3
	defb 000h
l8000_fin:
; Las caras de los dos
l8010:	defw l8010_fin,8010		;ac75   8010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;ac79   SETPAGE,3:
	defb 09fh,03ah	;ac81   CLS:
	defb 0cfh,022h,061h,02dh,037h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;ac83   BLOAD"a-7.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;ac90   _BIRON(3,0,1,0)
	defb 000h
l8010_fin:
; El espejo, en cinco dibujos
l8020:	defw l8020_fin,8020		;aca0   8020
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;aca4   SETPAGE,3:
	defb 09fh,03ah	;acac   CLS:
	defb 0cfh,022h,061h,02dh,038h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;acae   BLOAD"a-8.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,013h,02ch,011h,029h	;acbb   _BIRON(3,0,2,0)
	defb 000h
l8020_fin:
; Las dos voces de la escena, a la memoria
l8025:	defw l8025_fin,8025		;accb   8025
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;accf   SETPAGE,3:
	defb 09fh,03ah	;acd7   CLS:
	defb 0cfh,022h,06bh,079h,06fh,075h,073h,069h,074h,075h,02eh,070h,063h,06dh,022h,02ch,053h,03ah	;acd9   BLOAD"kyousitu.pcm",S:
	defb 05fh,04bh,049h,04eh,047h,028h,013h,029h	;aceb   _KING(2)
	defb 000h
l8025_fin:
; Otra vez la musica de la persecucion
l8030:	defw l8030_fin,8030		;acf4   8030
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;acf8   SETPAGE3,3:
	defb 09fh,03ah	;ad01   CLS:
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00fh,000h,029h	;ad03   _SOUT(&HF)
	defb 000h
l8030_fin:
; Enciende los colores
l8040:	defw l8040_fin,8040		;ad0e   8040
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,012h,029h	;ad12   _FI(-1,1)
	defb 000h
l8040_fin:

espejo_cara:
; Un fondo azul
l8050:	defw l8050_fin,8050		;ad1c   8050
	defb 020h,0afh,028h,00fh,010h,02ch,00fh,020h,029h,0f2h,028h,00fh,0efh,02ch,00fh,067h,029h,02ch,014h,02ch,042h,046h	;ad20    LINE(16,32)-(239,103),3,BF
	defb 000h
l8050_fin:
; Y el encima
l8060:	defw l8060_fin,8060		;ad37   8060
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,047h,02ch,00fh,047h,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,020h,029h	;ad3b   COPY(0,0)-(71,71),1TO(96,32),3,TPSET
	defb 02ch,014h,02ch,054h,0c2h	;ad53
	defb 000h
l8060_fin:
; Un titulo que se quedo en comentario
l8070:	defw l8070_fin,8070		;ad59   8070
	defb 03ah,08fh,0e6h,020h,023h,032h	;ad5d   ' #2
	defb 000h
l8070_fin:
; Enciende la pantalla
l8080:	defw l8080_fin,8080		;ad64   8080
	defb 08dh,00eh,034h,008h	;ad68   GOSUB2100
	defb 000h
l8080_fin:

espejo_menu:
; Huir, disculparse, lanzar
l8090:	defw l8090_fin,8090		;ad6d   8090
	defb 08dh,00eh,002h,008h,03ah	;ad71   GOSUB2050:
	defb 043h,04dh,0efh,014h,03ah	;ad76   CM=3:
	defb 08ch,00eh,0a4h,01fh,03ah	;ad7b   RESTORE8100:
	defb 08dh,00eh,0dch,005h,03ah	;ad80   GOSUB1500:
	defb 089h,00eh,0aeh,01fh	;ad85   GOTO8110
	defb 000h
l8090_fin:
; Sus nombres
l8100:	defw l8100_fin,8100		;ad8a   8100
	defb 084h,020h,0e6h,099h,0deh,0f9h,02ch,091h,0f4h,0efh,0f9h,02ch,0e5h,099h,0deh,0f9h	;ad8e   DATA にけ゛る,あやまる,なけ゛る
	defb 000h
l8100_fin:
;     Huir
;     Disculparse
;     Lanzar
; A donde lleva cada una
l8110:	defw l8110_fin,8110		;ad9f   8110
	defb 095h,053h,043h,089h,00eh,0b8h,01fh,02ch,00eh,0bdh,01fh,02ch,00eh,0c2h,01fh	;ada3   ONSCGOTO8120,8125,8130
	defb 000h
l8110_fin:
; Huir: las piernas no le responden
l8120:	defw l8120_fin,8120		;adb3   8120
	defb 04dh,024h,0efh,022h,030h,091h,0a4h,066h,096h,0deh,0a4h,032h,066h,096h,0deh,093h,09ah,0deh,096h,0e5h,092h,080h,022h,03ah	;adb7   M$="0あ、fか゛、2fか゛うこ゛かない♠":
	defb 08dh,00eh,0c8h,000h,03ah	;adcf   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;add4   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;add9   GOSUB500:
	defb 089h,00eh,09ah,01fh	;adde   GOTO8090
	defb 000h
l8120_fin:
;     Las p-piernas! No puedo mover las piernas!
; Disculparse: "Que tienes contra mi?"
l8125:	defw l8125_fin,8125		;ade3   8125
	defb 04dh,024h,0efh,022h,030h,0a2h,0f5h,0f9h,09ch,0e3h,098h,0fah,0f6h,0a4h,095h,092h,031h,068h,0e6h,020h,0e5h,0fdh,0e9h,020h	;ade7   M$="0「ゆるしてくれよ、おい1hに なんの うらみか゛あるんた゛よ。」":
	defb 093h,0f7h,0f0h,096h,0deh,091h,0f9h,0fdh,0e0h,0deh,0f6h,0a1h,0a3h,022h,03ah	;adff
	defb 08dh,00eh,0c8h,000h,03ah	;ae0e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ae13   W=200:
	defb 08dh,00eh,0f4h,001h	;ae18   GOSUB500
	defb 000h
l8125_fin:
;     "Perdoname, tio. / Que tienes contra mi?"
; El samurai contesta a trozos: "este... salvarte..."
l8128:	defw l8128_fin,8128		;ae1d   8128
	defb 08dh,00eh,03eh,008h,03ah	;ae21   GOSUB2110:
	defb 08dh,00eh,002h,008h,03ah	;ae26   GOSUB2050:
	defb 08dh,00eh,00ch,021h,03ah	;ae2b   GOSUB8460:
	defb 08dh,00eh,034h,008h,03ah	;ae30   GOSUB2100:
	defb 04dh,024h,0efh,022h,030h,083h,09eh,08fh,09ch,0a5h,0a5h,09bh,0a5h,0a5h,098h,0deh,0a5h,0a5h,09dh,095h,0a5h,0a5h,084h,022h	;ae35   M$="0♦せっし・・さ・・く゛・・すお・・○":
	defb 03ah	;ae4d
	defb 08dh,00eh,0c8h,000h,03ah	;ae4e   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ae53   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;ae58   GOSUB500:
	defb 08dh,00eh,002h,008h,03ah	;ae5d   GOSUB2050:
	defb 08dh,00eh,03eh,008h,03ah	;ae62   GOSUB2110:
	defb 089h,00eh,072h,01fh	;ae67   GOTO8050
	defb 000h
l8128_fin:
;     "Este ser... sal... var..."
; Lanzar: le tira el extintor gritando. El grito es una voz grabada; el 5 la hace mas lenta y grave
l8130:	defw l8130_fin,8130		;ae6c   8130
	defb 053h,04eh,0efh,011h,03ah	;ae70   SN=0:
	defb 08dh,00eh,058h,002h,03ah	;ae75   GOSUB600:
	defb 08dh,00eh,03eh,008h,03ah	;ae7a   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;ae7f   GOSUB2040:
	defb 08dh,00eh,0bch,020h,03ah	;ae84   GOSUB8380:
	defb 08dh,00eh,09eh,020h,03ah	;ae89   GOSUB8350:
	defb 08dh,00eh,0a8h,020h,03ah	;ae8e   GOSUB8360:
	defb 08dh,00eh,034h,008h,03ah	;ae93   GOSUB2100:
	defb 05fh,04bh,049h,04eh,047h,028h,012h,02ch,011h,02ch,016h,029h,03ah	;ae98   _KING(1,0,5):
	defb 04dh,024h,0efh,022h,030h,063h,094h,0fbh,0f6h,08bh,095h,095h,095h,080h,022h,03ah	;aea5   M$="0cえろよぉおおお♠":
	defb 08dh,00eh,0c8h,000h,03ah	;aeb5   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;aeba   W=100:
	defb 08dh,00eh,0f4h,001h	;aebf   GOSUB500
	defb 000h
l8130_fin:
;     Desapareceeee!
; Dos dibujos del lanzamiento
l8140:	defw l8140_fin,8140		;aec4   8140
	defb 08dh,00eh,0d0h,020h,03ah	;aec8   GOSUB8400:
	defb 08dh,00eh,0dah,020h	;aecd   GOSUB8410
	defb 000h
l8140_fin:
; Sale volando hacia la izquierda, y se ve al samurai
l8150:	defw l8150_fin,8150		;aed2   8150
	defb 08dh,00eh,0f8h,020h,03ah	;aed6   GOSUB8440:
	defb 08dh,00eh,002h,008h,03ah	;aedb   GOSUB2050:
	defb 08dh,00eh,0d0h,007h,03ah	;aee0   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;aee5   GOSUB2110:
	defb 08dh,00eh,00ch,021h,03ah	;aeea   GOSUB8460:
	defb 08dh,00eh,034h,008h	;aeef   GOSUB2100
	defb 000h
l8150_fin:
; El extintor le atraviesa
l8170:	defw l8170_fin,8170		;aef4   8170
	defb 04dh,024h,0efh,022h,030h,063h,064h,065h,0eah,020h,0bbh,0d1h,0d7h,0b2h,0e9h,096h,0f7h,0e0h,0deh,086h,020h,09dh,0f8h,0e7h	;aef8   M$="0cdeは サムライのからた゛を すりぬけた。":
	defb 099h,0e0h,0a1h,022h,03ah	;af10
	defb 08dh,00eh,0c8h,000h,03ah	;af15   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;af1a   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;af1f   GOSUB500:
	defb 08dh,00eh,002h,008h	;af24   GOSUB2050
	defb 000h
l8170_fin:
;     El extintor atraveso el cuerpo del samurai.
; Negro
l8180:	defw l8180_fin,8180		;af29   8180
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;af2d   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;af38   GOSUB2110:
	defb 08dh,00eh,0f8h,007h,03ah	;af3d   GOSUB2040:
	defb 08dh,00eh,002h,008h,03ah	;af42   GOSUB2050:
	defb 0bdh,0efh,08ch	;af47   COLOR=RESTORE
	defb 000h
l8180_fin:
; Y aparece un espejo, con el extintor llegando
l8210:	defw l8210_fin,8210		;af4b   8210
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,02fh,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,068h,02ch,00fh,020h,029h	;af4f   COPY(0,0)-(47,79),2TO(104,32),3:
	defb 02ch,014h,03ah	;af67
	defb 08dh,00eh,034h,008h	;af6a   GOSUB2100
	defb 000h
l8210_fin:
; "Maldicion!" Detras del samurai habia un espejo, y se rompe
l8220:	defw l8220_fin,8220		;af6f   8220
	defb 04dh,024h,0efh,022h,030h,0a2h,09ch,0efh,08fh,0e0h,080h,0a3h,032h,031h,0bbh,0d1h,0d7h,0b2h,0e9h,0f1h,09ah,093h,0e6h,0eah	;af73   M$="0「しまった♠」21サムライのむこうには jか゛あった。":
	defb 020h,06ah,096h,0deh,091h,08fh,0e0h,0a1h,022h,03ah	;af8b
	defb 08dh,00eh,0c8h,000h,03ah	;af95   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;af9a   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;af9f   GOSUB500:
	defb 08dh,00eh,016h,021h	;afa4   GOSUB8470
	defb 000h
l8220_fin:
;     "Maldicion!" / Detras del samurai habia un espejo.
; Prepara un hueco en la pagina 1 para montar la figura
l8230:	defw l8230_fin,8230		;afa9   8230
	defb 08dh,00eh,03eh,008h,03ah	;afad   GOSUB2110:
	defb 08dh,00eh,002h,008h,03ah	;afb2   GOSUB2050:
	defb 08dh,00eh,0f8h,007h,03ah	;afb7   GOSUB2040:
	defb 0d2h,050h,041h,047h,045h,02ch,012h,03ah	;afbc   SETPAGE,1:
	defb 0afh,028h,00fh,0a8h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,011h,02ch,042h,046h,03ah	;afc4   LINE(168,0)-(255,191),0,BF:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;afd9   SETPAGE3,3:
	defb 0bdh,0efh,08ch	;afe2   COLOR=RESTORE
	defb 000h
l8230_fin:
; El, con la mano llena de sangre
l8240:	defw l8240_fin,8240		;afe6   8240
	defb 0d6h,028h,011h,02ch,00fh,050h,029h,0f2h,028h,00fh,057h,02ch,00fh,0afh,029h,02ch,013h,0d9h,028h,00fh,0a8h,02ch,00fh,060h	;afea   COPY(0,80)-(87,175),2TO(168,96),1:
	defb 029h,02ch,012h,03ah	;b002
	defb 0d6h,028h,00fh,0a8h,02ch,00fh,090h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,012h,0d9h,028h,00fh,050h,02ch,00fh	;b006   COPY(168,144)-(255,191),1TO(80,64),3:
	defb 040h,029h,02ch,014h,03ah	;b01e
	defb 08dh,00eh,034h,008h,03ah	;b023   GOSUB2100:
	defb 057h,0efh,00fh,064h,03ah	;b028   W=100:
	defb 08dh,00eh,0f4h,001h	;b02d   GOSUB500
	defb 000h
l8240_fin:
; La sangre baja por la mano: cuatro dibujos
l8250:	defw l8250_fin,8250		;b032   8250
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;b036   FORI=0TO3:
	defb 0d6h,028h,00fh,0a0h,0f1h,00fh,010h,0f3h,049h,02ch,00fh,050h,029h,0f2h,028h,00fh,0afh,0f1h,049h,0f3h,00fh,010h,02ch,00fh	;b03d   COPY(160+16*I,80)-(175+I*16,111),2TO(136,80),3:
	defb 06fh,029h,02ch,013h,0d9h,028h,00fh,088h,02ch,00fh,050h,029h,02ch,014h,03ah	;b055
	defb 057h,0efh,00fh,014h,03ah	;b064   W=20:
	defb 08dh,00eh,012h,002h,03ah	;b069   GOSUB530:
	defb 083h,03ah	;b06e   NEXT:
	defb 057h,0efh,00fh,064h,03ah	;b070   W=100:
	defb 08dh,00eh,0f4h,001h	;b075   GOSUB500
	defb 000h
l8250_fin:
; Deja puesto el ultimo
l8255:	defw l8255_fin,8255		;b07a   8255
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,050h,029h,0f2h,028h,00fh,0dfh,02ch,00fh,06fh,029h,02ch,013h,0d9h,028h,00fh,0e0h,02ch,00fh	;b07e   COPY(208,80)-(223,111),2TO(224,160),1
	defb 0a0h,029h,02ch,012h	;b096
	defb 000h
l8255_fin:
; La vista sube despacio, de una fila en una
l8260:	defw l8260_fin,8260		;b09b   8260
	defb 082h,049h,0efh,00fh,08fh,0d9h,00fh,060h,0dch,0f2h,012h,03ah	;b09f   FORI=143TO96STEP-1:
	defb 0d6h,028h,00fh,0a8h,02ch,049h,029h,0f2h,028h,00fh,0ffh,02ch,049h,029h,02ch,012h,0d9h,028h,00fh,050h,02ch,049h,0f2h,00fh	;b0ab   COPY(168,I)-(255,I),1TO(80,I-80),3:
	defb 050h,029h,02ch,014h,03ah	;b0c3
	defb 083h	;b0c8   NEXT
	defb 000h
l8260_fin:
; Y sigue
l8270:	defw l8270_fin,8270		;b0ca   8270
	defb 082h,049h,0efh,00fh,05fh,0d9h,00fh,04fh,0dch,0f2h,012h,03ah	;b0ce   FORI=95TO79STEP-1:
	defb 0d6h,028h,00fh,0a8h,02ch,049h,029h,0f2h,028h,00fh,0ffh,02ch,049h,0f1h,00fh,060h,029h,02ch,012h,0d9h,028h,00fh,050h,02ch	;b0da   COPY(168,I)-(255,I+96),1TO(80,16),3:
	defb 00fh,010h,029h,02ch,014h,03ah	;b0f2
	defb 083h	;b0f8   NEXT
	defb 000h
l8270_fin:
; Cambia un brazo a mitad de subida
l8275:	defw l8275_fin,8275		;b0fa   8275
	defb 0d6h,028h,00fh,058h,02ch,00fh,050h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0a7h,029h,02ch,013h,0d9h,028h,00fh,0c8h,02ch,00fh	;b0fe   COPY(88,80)-(127,167),2TO(200,64),1
	defb 040h,029h,02ch,012h	;b116
	defb 000h
l8275_fin:
; Mas arriba
l8280:	defw l8280_fin,8280		;b11b   8280
	defb 082h,049h,0efh,00fh,04eh,0d9h,00fh,03fh,0dch,0f2h,012h,03ah	;b11f   FORI=78TO63STEP-1:
	defb 0d6h,028h,00fh,0a8h,02ch,049h,029h,0f2h,028h,00fh,0ffh,02ch,049h,0f1h,00fh,060h,029h,02ch,012h,0d9h,028h,00fh,050h,02ch	;b12b   COPY(168,I)-(255,I+96),1TO(80,16),3:
	defb 00fh,010h,029h,02ch,014h,03ah	;b143
	defb 083h	;b149   NEXT
	defb 000h
l8280_fin:
; El otro
l8290:	defw l8290_fin,8290		;b14b   8290
	defb 0d6h,028h,00fh,080h,02ch,00fh,050h,029h,0f2h,028h,00fh,09fh,02ch,00fh,0a7h,029h,02ch,013h,0d9h,028h,00fh,0d0h,02ch,00fh	;b14f   COPY(128,80)-(159,167),2TO(208,64),1:
	defb 040h,029h,02ch,012h,03ah	;b167
	defb 0d2h,050h,041h,047h,045h,02ch,012h,03ah	;b16c   SETPAGE,1:
	defb 0afh,028h,00fh,0c8h,02ch,00fh,060h,029h,0f2h,028h,00fh,0cfh,02ch,00fh,087h,029h,02ch,011h,02ch,042h,046h,03ah	;b174   LINE(200,96)-(207,135),0,BF:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h	;b18a   SETPAGE3,3
	defb 000h
l8290_fin:
; Hasta la cabeza
l8300:	defw l8300_fin,8300		;b193   8300
	defb 082h,049h,0efh,00fh,03eh,0d9h,011h,0dch,0f2h,012h,03ah	;b197   FORI=62TO0STEP-1:
	defb 0d6h,028h,00fh,0a8h,02ch,049h,029h,0f2h,028h,00fh,0ffh,02ch,049h,0f1h,00fh,060h,029h,02ch,012h,0d9h,028h,00fh,050h,02ch	;b1a2   COPY(168,I)-(255,I+96),1TO(80,16),3:
	defb 00fh,010h,029h,02ch,014h,03ah	;b1ba
	defb 083h	;b1c0   NEXT
	defb 000h
l8300_fin:
; Negro
l8310:	defw l8310_fin,8310		;b1c2   8310
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;b1c6   _FO(-1,10):
	defb 08dh,00eh,03eh,008h,03ah	;b1d1   GOSUB2110:
	defb 08dh,00eh,002h,008h,03ah	;b1d6   GOSUB2050:
	defb 08dh,00eh,0f8h,007h,03ah	;b1db   GOSUB2040:
	defb 0bdh,0efh,08ch	;b1e0   COLOR=RESTORE
	defb 000h
l8310_fin:
; Al titulo
l8330:	defw l8330_fin,8330		;b1e4   8330
	defb 089h,00eh,028h,023h	;b1e8   GOTO9000
	defb 000h
l8330_fin:
; Las animaciones de esta escena
l8340:	defw l8340_fin,8340		;b1ed   8340   (nadie salta aqui)
	defb 03ah,08fh,0e6h,020h,023h,032h,020h,041h,04eh,049h,04dh,045h	;b1f1   ' #2 ANIME
	defb 000h
l8340_fin:

espejo_limpia:
; Un hueco azul en la pagina 0
l8350:	defw l8350_fin,8350		;b1fe   8350
	defb 0d2h,050h,041h,047h,045h,02ch,011h,03ah	;b202   SETPAGE,0:
	defb 0afh,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0b7h,029h,02ch,014h,02ch,042h,046h,03ah	;b20a   LINE(0,120)-(127,183),3,BF:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;b21f   SETPAGE3,3:
	defb 08eh	;b228   RETURN
	defb 000h
l8350_fin:

espejo_lanza_1:
; El, cogiendo impulso
l8360:	defw l8360_fin,8360		;b22a   8360
	defb 0d6h,028h,00fh,0b8h,02ch,011h,029h,0f2h,028h,00fh,0f7h,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,078h,029h	;b22e   COPY(184,0)-(247,63),1TO(0,120),0,TPSET:
	defb 02ch,011h,02ch,054h,0c2h,03ah	;b246
	defb 08dh,00eh,0c6h,020h,03ah	;b24c   GOSUB8390:
	defb 08eh	;b251   RETURN
	defb 000h
l8360_fin:

espejo_azul:
; El fondo azul
l8380:	defw l8380_fin,8380		;b253   8380
	defb 0afh,028h,00fh,010h,02ch,00fh,020h,029h,0f2h,028h,00fh,0efh,02ch,00fh,067h,029h,02ch,014h,02ch,042h,046h,03ah	;b257   LINE(16,32)-(239,103),3,BF:
	defb 08eh	;b26d   RETURN
	defb 000h
l8380_fin:

espejo_copia:
; El hueco, a la pantalla
l8390:	defw l8390_fin,8390		;b26f   8390
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0b7h,029h,02ch,011h,0d9h,028h,00fh,060h,02ch,00fh,028h	;b273   COPY(0,120)-(127,183),0TO(96,40),3:
	defb 029h,02ch,014h,03ah	;b28b
	defb 08eh	;b28f   RETURN
	defb 000h
l8390_fin:

espejo_lanza_2:
; Con el extintor en alto
l8400:	defw l8400_fin,8400		;b291   8400
	defb 020h,08dh,00eh,09eh,020h,03ah	;b295    GOSUB8350:
	defb 0d6h,028h,011h,02ch,00fh,048h,029h,0f2h,028h,00fh,03fh,02ch,00fh,087h,029h,02ch,012h,0d9h,028h,00fh,010h,02ch,00fh,078h	;b29b   COPY(0,72)-(63,135),1TO(16,120),0,TPSET:
	defb 029h,02ch,011h,02ch,054h,0c2h,03ah	;b2b3
	defb 08dh,00eh,0c6h,020h,03ah	;b2ba   GOSUB8390:
	defb 08eh	;b2bf   RETURN
	defb 000h
l8400_fin:

espejo_lanza_3:
; Y despues de soltarlo
l8410:	defw l8410_fin,8410		;b2c1   8410
	defb 020h,08dh,00eh,09eh,020h,03ah	;b2c5    GOSUB8350:
	defb 0d6h,028h,00fh,040h,02ch,00fh,048h,029h,0f2h,028h,00fh,09fh,02ch,00fh,087h,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh	;b2cb   COPY(64,72)-(159,135),1TO(32,120),0,TPSET:
	defb 078h,029h,02ch,011h,02ch,054h,0c2h,03ah	;b2e3
	defb 08dh,00eh,0c6h,020h,03ah	;b2eb   GOSUB8390:
	defb 08eh	;b2f0   RETURN
	defb 000h
l8410_fin:

espejo_sale:
; Se desliza hacia la izquierda
l8440:	defw l8440_fin,8440		;b2f2   8440
	defb 082h,049h,0efh,00fh,060h,0d9h,00fh,020h,0dch,0f2h,012h	;b2f6   FORI=96TO32STEP-1
	defb 000h
l8440_fin:
; Un punto cada vez
l8450:	defw l8450_fin,8450		;b302   8450
	defb 0d6h,028h,011h,02ch,00fh,078h,029h,0f2h,028h,00fh,07fh,02ch,00fh,0b7h,029h,02ch,011h,0d9h,028h,049h,02ch,00fh,028h,029h	;b306   COPY(0,120)-(127,183),0TO(I,40),3:
	defb 02ch,014h,03ah	;b31e
	defb 083h,03ah	;b321   NEXT:
	defb 08eh	;b323   RETURN
	defb 000h
l8450_fin:

espejo_samurai:
; El samurai, de frente
l8460:	defw l8460_fin,8460		;b325   8460
	defb 08dh,00eh,0f8h,007h,03ah	;b329   GOSUB2040:
	defb 0d6h,028h,00fh,048h,02ch,011h,029h,0f2h,028h,00fh,0b7h,02ch,00fh,047h,029h,02ch,012h,0d9h,028h,00fh,048h,02ch,00fh,020h	;b32e   COPY(72,0)-(183,71),1TO(72,32),3:
	defb 029h,02ch,014h,03ah	;b346
	defb 08eh	;b34a   RETURN
	defb 000h
l8460_fin:

espejo_rompe:
; El espejo se rompe en cinco dibujos, con el ruido de cristales grabado
l8470:	defw l8470_fin,8470		;b34c   8470
	defb 08dh,00eh,002h,008h,03ah	;b350   GOSUB2050:
	defb 082h,049h,0efh,011h,0d9h,014h,03ah	;b355   FORI=0TO3:
	defb 0d6h,028h,049h,0f3h,00fh,030h,02ch,011h,029h,0f2h,028h,049h,0f3h,00fh,030h,0f1h,00fh,02fh,02ch,00fh,04fh,029h,02ch,013h	;b35c   COPY(I*48,0)-(I*48+47,79),2TO(104,32),3:
	defb 0d9h,028h,00fh,068h,02ch,00fh,020h,029h,02ch,014h,03ah	;b374
	defb 057h,0efh,00fh,032h,03ah	;b37f   W=50:
	defb 08dh,00eh,012h,002h,03ah	;b384   GOSUB530:
	defb 083h,03ah	;b389   NEXT:
	defb 0d6h,028h,00fh,0c0h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,04fh,029h,02ch,013h,0d9h,028h,00fh,060h,02ch,00fh,020h	;b38b   COPY(192,0)-(255,79),2TO(96,32),3:
	defb 029h,02ch,014h,03ah	;b3a3
	defb 05fh,04bh,049h,04eh,047h,028h,011h,02ch,011h,029h,03ah	;b3a7   _KING(0,0):
	defb 08dh,00eh,002h,008h,03ah	;b3b2   GOSUB2050:
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00fh,029h,03ah	;b3b7   _FO(-1,15):
	defb 08eh	;b3c2   RETURN
	defb 000h
l8470_fin:


; ===== EL TITULO =====

titulo:
; Aqui llega tambien quien huye cinco veces
l9000:	defw l9000_fin,9000		;b3c4   9000
	defb 03ah,08fh,0e6h,023h,054h,049h,054h,04ch,045h	;b3c8   '#TITLE
	defb 000h
l9000_fin:
; El titulo y el hospital, en el mismo fichero
l9010:	defw l9010_fin,9010		;b3d2   9010
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;b3d6   SETPAGE,3:
	defb 09fh,03ah	;b3de   CLS:
	defb 0cfh,022h,061h,02dh,039h,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;b3e0   BLOAD"a-9.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h	;b3ed   _BIRON(3,0,1,0)
	defb 000h
l9010_fin:
; Pagina 2 limpia, para la escena siguiente
l9012:	defw l9012_fin,9012		;b3fd   9012
	defb 0d2h,050h,041h,047h,045h,02ch,013h,03ah	;b401   SETPAGE,2:
	defb 09fh,03ah	;b409   CLS:
	defb 0d2h,050h,041h,047h,045h,02ch,014h	;b40b   SETPAGE,3
	defb 000h
l9012_fin:
; Los colores del titulo
l9015:	defw l9015_fin,9015		;b413   9015
	defb 08dh,00eh,03eh,008h,03ah	;b417   GOSUB2110:
	defb 08dh,00eh,0cah,008h,03ah	;b41c   GOSUB2250:
	defb 0bdh,0efh,028h,014h,02ch,018h,02ch,013h,02ch,011h,029h	;b421   COLOR=(3,7,2,0)
	defb 000h
l9015_fin:
; Una raya ancha que cruza la pantalla
l9020:	defw l9020_fin,9020		;b42d   9020
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;b431   SETPAGE3,3:
	defb 09fh,03ah	;b43a   CLS:
	defb 0afh,028h,011h,02ch,00fh,068h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,077h,029h,02ch,016h,02ch,042h,046h	;b43c   LINE(0,104)-(255,119),5,BF
	defb 000h
l9020_fin:
; Las dos primeras letras de "Megazu"
l9100:	defw l9100_fin,9100		;b451   9100
	defb 0d6h,028h,00fh,038h,02ch,011h,029h,0f2h,028h,00fh,07fh,02ch,00fh,02fh,029h,02ch,012h,0d9h,028h,00fh,018h,02ch,00fh,058h	;b455   COPY(56,0)-(127,47),1TO(24,88),3,TPSET:
	defb 029h,02ch,014h,02ch,054h,0c2h,03ah	;b46d
	defb 0d6h,028h,00fh,080h,02ch,011h,029h,0f2h,028h,00fh,09fh,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,058h	;b474   COPY(128,0)-(159,63),1TO(96,88),3,TPSET
	defb 029h,02ch,014h,02ch,054h,0c2h	;b48c
	defb 000h
l9100_fin:
; Y las otras dos
l9110:	defw l9110_fin,9110		;b493   9110
	defb 0d6h,028h,00fh,0a0h,02ch,011h,029h,0f2h,028h,00fh,0c7h,02ch,00fh,05fh,029h,02ch,012h,0d9h,028h,00fh,080h,02ch,00fh,038h	;b497   COPY(160,0)-(199,95),1TO(128,56),3,TPSET:
	defb 029h,02ch,014h,02ch,054h,0c2h,03ah	;b4af
	defb 0d6h,028h,00fh,0c8h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,067h,029h,02ch,012h,0d9h,028h,00fh,0a8h,02ch,00fh,030h	;b4b6   COPY(200,0)-(255,103),1TO(168,48),3,TPSET
	defb 029h,02ch,014h,02ch,054h,0c2h	;b4ce
	defb 000h
l9110_fin:
; La punta que falta; todo a negro
l9120:	defw l9120_fin,9120		;b4d5   9120
	defb 0d6h,028h,00fh,078h,02ch,00fh,030h,029h,0f2h,028h,00fh,07fh,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,0c4h,02ch,00fh	;b4d9   COPY(120,48)-(127,63),1TO(196,32),3:
	defb 020h,029h,02ch,014h,03ah	;b4f1
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h	;b4f6   _FO(-1,1)
	defb 000h
l9120_fin:
; Con su musica, y a los tres segundos aparece
l9130:	defw l9130_fin,9130		;b500   9130
	defb 08dh,00eh,034h,008h,03ah	;b504   GOSUB2100:
	defb 05fh,053h,04fh,055h,054h,028h,016h,029h,03ah	;b509   _SOUT(5):
	defb 057h,0efh,01ch,0b8h,00bh,03ah	;b512   W=3000:
	defb 08dh,00eh,012h,002h,03ah	;b518   GOSUB530:
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,016h,029h,03ah	;b51d   _FI(-1,5):
	defb 057h,0efh,01ch,0e8h,003h,03ah	;b527   W=1000:
	defb 08dh,00eh,012h,002h	;b52d   GOSUB530
	defb 000h
l9130_fin:
; "Samurai King" llega desde la derecha, frenando
l9140:	defw l9140_fin,9140		;b532   9140
	defb 082h,04ah,0efh,011h,0d9h,012h,03ah	;b536   FORJ=0TO1:
	defb 082h,049h,0efh,011h,0d9h,00fh,00ch,03ah	;b53d   FORI=0TO12:
	defb 047h,058h,0efh,00fh,0c8h,0f2h,049h,0f3h,049h,03ah	;b545   GX=200-I*I:
	defb 0d6h,028h,00fh,038h,02ch,00fh,030h,029h,0f2h,028h,00fh,077h,02ch,00fh,037h,029h,02ch,012h,0d9h,028h,047h,058h,02ch,00fh	;b54f   COPY(56,48)-(119,55),1TO(GX,72),3,TXOR:
	defb 048h,029h,02ch,014h,02ch,054h,0f8h,03ah	;b567
	defb 083h,03ah	;b56f   NEXT:
	defb 083h	;b571   NEXT
	defb 000h
l9140_fin:
; Y se queda
l9150:	defw l9150_fin,9150		;b573   9150
	defb 0d6h,028h,00fh,038h,02ch,00fh,030h,029h,0f2h,028h,00fh,077h,02ch,00fh,037h,029h,02ch,012h,0d9h,028h,00fh,038h,02ch,00fh	;b577   COPY(56,48)-(119,55),1TO(56,72),3,TPSET
	defb 048h,029h,02ch,014h,02ch,054h,0c2h	;b58f
	defb 000h
l9150_fin:
; Una pausa
l9160:	defw l9160_fin,9160		;b597   9160
	defb 057h,0efh,01ch,0e8h,003h,03ah	;b59b   W=1000:
	defb 08dh,00eh,012h,002h	;b5a1   GOSUB530
	defb 000h
l9160_fin:
; Un brillo sube en diagonal por la cuchilla, en once casillas: guarda lo que hay debajo
l9200:	defw l9200_fin,9200		;b5a6   9200
	defb 082h,049h,0efh,011h,0d9h,00fh,00ah,0dch,013h,03ah	;b5aa   FORI=0TO10STEP2:
	defb 0d6h,028h,00fh,068h,0f1h,019h,0f3h,049h,02ch,00fh,090h,0f2h,049h,0f3h,019h,029h,0f2h,028h,00fh,06fh,0f1h,019h,0f3h,049h	;b5b4   COPY(104+8*I,144-I*8)-(111+8*I,151-8*I),3TO(64,160),1
	defb 02ch,00fh,097h,0f2h,019h,0f3h,049h,029h,02ch,014h,0d9h,028h,00fh,040h,02ch,00fh,0a0h,029h,02ch,012h	;b5cc
	defb 000h
l9200_fin:
; Lo pone
l9210:	defw l9210_fin,9210		;b5e1   9210
	defb 0d6h,028h,00fh,068h,02ch,00fh,038h,029h,0f2h,028h,00fh,06fh,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,068h,0f1h,019h	;b5e5   COPY(104,56)-(111,63),1TO(104+8*I,144-I*8),3,TPSET
	defb 0f3h,049h,02ch,00fh,090h,0f2h,049h,0f3h,019h,029h,02ch,014h,02ch,054h,0c2h	;b5fd
	defb 000h
l9210_fin:
; Y devuelve lo de antes
l9220:	defw l9220_fin,9220		;b60d   9220
	defb 0d6h,028h,00fh,040h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,047h,02ch,00fh,0a7h,029h,02ch,012h,0d9h,028h,00fh,068h,0f1h,019h	;b611   COPY(64,160)-(71,167),1TO(104+8*I,144-I*8),3
	defb 0f3h,049h,02ch,00fh,090h,0f2h,049h,0f3h,019h,029h,02ch,014h	;b629
	defb 000h
l9220_fin:
; El segundo trozo del brillo
l9230:	defw l9230_fin,9230		;b636   9230
	defb 0d6h,028h,00fh,070h,0f1h,019h,0f3h,049h,02ch,00fh,088h,0f2h,049h,0f3h,019h,029h,0f2h,028h,00fh,077h,0f1h,019h,0f3h,049h	;b63a   COPY(112+8*I,136-I*8)-(119+8*I,143-8*I),3TO(64,160),1
	defb 02ch,00fh,08fh,0f2h,019h,0f3h,049h,029h,02ch,014h,0d9h,028h,00fh,040h,02ch,00fh,0a0h,029h,02ch,012h	;b652
	defb 000h
l9230_fin:
; Igual
l9240:	defw l9240_fin,9240		;b667   9240
	defb 0d6h,028h,00fh,070h,02ch,00fh,038h,029h,0f2h,028h,00fh,077h,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,070h,0f1h,019h	;b66b   COPY(112,56)-(119,63),1TO(112+8*I,136-I*8),3,TPSET
	defb 0f3h,049h,02ch,00fh,088h,0f2h,049h,0f3h,019h,029h,02ch,014h,02ch,054h,0c2h	;b683
	defb 000h
l9240_fin:
; Igual
l9250:	defw l9250_fin,9250		;b693   9250
	defb 0d6h,028h,00fh,040h,02ch,00fh,0a0h,029h,0f2h,028h,00fh,047h,02ch,00fh,0a7h,029h,02ch,012h,0d9h,028h,00fh,070h,0f1h,019h	;b697   COPY(64,160)-(71,167),1TO(112+8*I,136-I*8),3:
	defb 0f3h,049h,02ch,00fh,088h,0f2h,049h,0f3h,019h,029h,02ch,014h,03ah	;b6af
	defb 083h	;b6bc   NEXT
	defb 000h
l9250_fin:
; Con un golpe, dos colores suben hasta el blanco
l9260:	defw l9260_fin,9260		;b6be   9260
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h,03ah	;b6c2   _SOUT(&H2D):
	defb 082h,049h,0efh,011h,0d9h,018h,03ah	;b6cd   FORI=0TO7:
	defb 0bdh,0efh,028h,013h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;b6d4   COLOR=(2,I,I,I):
	defb 0bdh,0efh,028h,014h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;b6e0   COLOR=(3,I,I,I):
	defb 083h	;b6ec   NEXT
	defb 000h
l9260_fin:
; Y los otros dos
l9270:	defw l9270_fin,9270		;b6ee   9270
	defb 082h,049h,0efh,011h,0d9h,018h,03ah	;b6f2   FORI=0TO7:
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;b6f9   COLOR=(1,I,I,I):
	defb 0bdh,0efh,028h,016h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;b705   COLOR=(5,I,I,I):
	defb 083h	;b711   NEXT
	defb 000h
l9270_fin:
; Bajan otra vez
l9280:	defw l9280_fin,9280		;b713   9280
	defb 082h,049h,0efh,018h,0d9h,011h,0dch,0f2h,012h,03ah	;b717   FORI=7TO0STEP-1:
	defb 08bh,049h,0f0h,013h,0dah	;b721   IFI<2THEN
	defb 049h,032h,0efh,013h	;b726   I2=2
	defb 03ah,0a1h,049h,032h,0efh,049h	;b72a   ELSEI2=I
	defb 000h
l9280_fin:
; El de la raya se queda en azul
l9290:	defw l9290_fin,9290		;b731   9290
	defb 0bdh,0efh,028h,012h,02ch,049h,02ch,049h,02ch,049h,029h,03ah	;b735   COLOR=(1,I,I,I):
	defb 0bdh,0efh,028h,016h,02ch,049h,02ch,049h,02ch,049h,032h,029h,03ah	;b741   COLOR=(5,I,I,I2):
	defb 0bdh,0efh,028h,013h,02ch,049h,02ch,049h,02ch,049h,029h	;b74e   COLOR=(2,I,I,I)
	defb 000h
l9290_fin:
; El titulo, en rojo; y un buen rato quieto
l9300:	defw l9300_fin,9300		;b75a   9300
	defb 0bdh,0efh,028h,014h,02ch,018h,02ch,013h,02ch,011h,029h,03ah	;b75e   COLOR=(3,7,2,0):
	defb 083h,03ah	;b76a   NEXT:
	defb 057h,0efh,01ch,064h,019h,03ah	;b76c   W=6500:
	defb 08dh,00eh,012h,002h	;b772   GOSUB530
	defb 000h
l9300_fin:
; La musica se apaga y a negro
l9310:	defw l9310_fin,9310		;b777   9310
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,014h,029h,03ah	;b77b   _MGSND(4,&H80,20):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00fh,029h,03ah	;b78c   _FO(-1,15):
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;b797   _CLRSD:
	defb 089h,00eh,010h,027h	;b79e   GOTO10000
	defb 000h
l9310_fin:


; ===== 5. EL HOSPITAL =====

hospital:
; Colores de hospital. F(1), lo que ha visto
l10000:	defw l10000_fin,10000		;b7a3   10000
	defb 09fh,03ah	;b7a7   CLS:
	defb 08dh,00eh,0c0h,008h,03ah	;b7a9   GOSUB2240:
	defb 08dh,00eh,034h,008h,03ah	;b7ae   GOSUB2100:
	defb 046h,028h,012h,029h,0efh,011h,03ah	;b7b3   F(1)=0:
	defb 03ah,08fh,0e6h,023h,034h	;b7ba   '#4
	defb 000h
l10000_fin:
; Se despierta: "Donde estoy?"
l10010:	defw l10010_fin,10010		;b7c0   10010
	defb 04dh,024h,0efh,022h,030h,09ah,09ah,0eah,082h,032h,020h,09ah,09ah,0eah,020h,0e4h,0deh,09ah,0e0h,0deh,082h,022h,03ah	;b7c4   M$="0ここは♣2 ここは と゛こた゛♣":
	defb 08dh,00eh,0c8h,000h,03ah	;b7db   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b7e0   W=200:
	defb 08dh,00eh,0f4h,001h	;b7e5   GOSUB500
	defb 000h
l10010_fin:
;     Y esto? Donde estoy?
; Se abre una rendija y se ve el gotero
l10020:	defw l10020_fin,10020		;b7ea   10020
	defb 08dh,00eh,00eh,029h,03ah	;b7ee   GOSUB10510:
	defb 08dh,00eh,018h,029h,03ah	;b7f3   GOSUB10520:
	defb 04dh,024h,0efh,022h,030h,06dh,06eh,082h,032h,020h,0bbh,0d1h,0d7h,0b2h,0eah,082h,022h,03ah	;b7f8   M$="0mn♣2 サムライは♣":
	defb 08dh,00eh,0c8h,000h,03ah	;b80a   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b80f   W=200:
	defb 08dh,00eh,0f4h,001h	;b814   GOSUB500
	defb 000h
l10020_fin:
;     Un hospital? Y el samurai?

hospital_menu:
; Mirar y hablar
l10030:	defw l10030_fin,10030		;b819   10030
	defb 08dh,00eh,002h,008h,03ah	;b81d   GOSUB2050:
	defb 043h,04dh,0efh,013h,03ah	;b822   CM=2:
	defb 08ch,00eh,074h,027h,03ah	;b827   RESTORE10100:
	defb 08dh,00eh,0dch,005h,03ah	;b82c   GOSUB1500:
	defb 089h,00eh,07eh,027h	;b831   GOTO10110
	defb 000h
l10030_fin:
; Sus nombres
l10100:	defw l10100_fin,10100		;b836   10100
	defb 084h,020h,0f0h,0f9h,02ch,0eah,0e5h,09dh	;b83a   DATA みる,はなす
	defb 000h
l10100_fin:
;     Hablar
; A donde lleva cada una
l10110:	defw l10110_fin,10110		;b843   10110
	defb 095h,053h,043h,089h,00eh,088h,027h,02ch,00eh,0c4h,027h	;b847   ONSCGOTO10120,10180
	defb 000h
l10110_fin:
; Mirar, segun las veces
l10120:	defw l10120_fin,10120		;b853   10120
	defb 095h,046h,028h,012h,029h,089h,00eh,09ch,027h,02ch,00eh,0a6h,027h,02ch,00eh,0bah,027h	;b857   ONF(1)GOTO10140,10150,10170
	defb 000h
l10120_fin:
; La primera: algo borroso
l10130:	defw l10130_fin,10130		;b869   10130
	defb 04dh,024h,0efh,022h,030h,0e5h,0e6h,096h,096h,0deh,020h,0eeh,0deh,0fdh,0f4h,0f8h,053h,094h,0f9h,0a1h,032h,032h,032h,022h	;b86d   M$="0なにかか゛ ほ゛んやりSえる。222":
	defb 03ah	;b885
	defb 08dh,00eh,0c8h,000h,03ah	;b886   GOSUB200:
	defb 046h,028h,012h,029h,0efh,012h,03ah	;b88b   F(1)=1:
	defb 057h,0efh,00fh,0c8h,03ah	;b892   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b897   GOSUB500:
	defb 089h,00eh,02eh,027h	;b89c   GOTO10030
	defb 000h
l10130_fin:
;     Se ve algo, borroso.
; La segunda: nota que hay alguien
l10140:	defw l10140_fin,10140		;b8a1   10140
	defb 04dh,024h,0efh,022h,030h,0e5h,0e6h,096h,0a4h,099h,0eah,092h,086h,072h,09ch,0deh,0f9h,0a1h,022h,03ah	;b8a5   M$="0なにか、けはいをrし゛る。":
	defb 08dh,00eh,0c8h,000h,03ah	;b8b9   GOSUB200:
	defb 046h,028h,012h,029h,0efh,013h,03ah	;b8be   F(1)=2:
	defb 057h,0efh,00fh,0c8h,03ah	;b8c5   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b8ca   GOSUB500:
	defb 089h,00eh,02eh,027h	;b8cf   GOTO10030
	defb 000h
l10140_fin:
;     Noto que hay alguien.
; La tercera: su madre, con musica
l10150:	defw l10150_fin,10150		;b8d4   10150
	defb 053h,04eh,0efh,012h,03ah	;b8d8   SN=1:
	defb 08dh,00eh,058h,002h,03ah	;b8dd   GOSUB600:
	defb 08dh,00eh,022h,029h,03ah	;b8e2   GOSUB10530:
	defb 08dh,00eh,02ch,029h,03ah	;b8e7   GOSUB10540:
	defb 04dh,024h,0efh,022h,030h,0a2h,096h,0a4h,032h,06fh,09bh,0fdh,0a5h,0a5h,0a5h,0a1h,0a3h,022h,03ah	;b8ec   M$="0「か、2oさん・・・。」":
	defb 08dh,00eh,0c8h,000h,03ah	;b8ff   GOSUB200:
	defb 057h,0efh,00fh,064h,03ah	;b904   W=100:
	defb 08dh,00eh,0f4h,001h,03ah	;b909   GOSUB500:
	defb 08dh,00eh,036h,029h	;b90e   GOSUB10550
	defb 000h
l10150_fin:
;     "M-mama..."
; "Por fin despiertas."
l10160:	defw l10160_fin,10160		;b913   10160
	defb 04dh,024h,0efh,022h,030h,083h,04bh,04ch,0a4h,032h,0f4h,08fh,0e4h,020h,097h,096h,0deh,0e2h,092h,0e0h,0f6h,093h,0e8h,0a1h	;b917   M$="0♦KL、2やっと きか゛ついたようね。○":
	defb 084h,022h,03ah	;b92f
	defb 08dh,00eh,0c8h,000h,03ah	;b932   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b937   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b93c   GOSUB500:
	defb 046h,028h,012h,029h,0efh,014h,03ah	;b941   F(1)=3:
	defb 08dh,00eh,040h,029h,03ah	;b948   GOSUB10560:
	defb 089h,00eh,02eh,027h	;b94d   GOTO10030
	defb 000h
l10160_fin:
;     "Yoshitaka, por fin te despiertas."
; De ahi en adelante, solo dice que esta
l10170:	defw l10170_fin,10170		;b952   10170
	defb 04dh,024h,0efh,022h,030h,06fh,09bh,0fdh,096h,0deh,092h,0f9h,0a1h,022h,03ah	;b956   M$="0oさんか゛いる。":
	defb 08dh,00eh,0c8h,000h,03ah	;b965   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b96a   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b96f   GOSUB500:
	defb 089h,00eh,02eh,027h	;b974   GOTO10030
	defb 000h
l10170_fin:
;     Esta mi madre.
; Hablar sin haberla visto: "Habra alguien?"
l10180:	defw l10180_fin,10180		;b979   10180
	defb 08bh,046h,028h,012h,029h,0f0h,0eeh,014h,0dah	;b97d   IFF(1)<>3THEN
	defb 04dh,024h,0efh,022h,030h,0e0h,0deh,0fah,096h,020h,092h,0f9h,0e9h,0e0h,0deh,0fbh,093h,096h,082h,022h,03ah	;b986   M$="0た゛れか いるのた゛ろうか♣":
	defb 08dh,00eh,0c8h,000h,03ah	;b99b   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b9a0   W=200:
	defb 08dh,00eh,0f4h,001h,03ah	;b9a5   GOSUB500:
	defb 089h,00eh,02eh,027h	;b9aa   GOTO10030
	defb 000h
l10180_fin:
;     Habra alguien?
; "Estas bien?"
l10200:	defw l10200_fin,10200		;b9af   10200
	defb 04dh,024h,0efh,022h,030h,083h,04bh,04ch,0a4h,032h,0e0h,0deh,092h,09ch,0deh,08eh,093h,0ech,0deh,082h,084h,022h,03ah	;b9b3   M$="0♦KL、2た゛いし゛ょうふ゛♣○":
	defb 08dh,00eh,0c8h,000h,03ah	;b9ca   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b9cf   W=200:
	defb 08dh,00eh,0f4h,001h	;b9d4   GOSUB500
	defb 000h
l10200_fin:
;     "Yoshitaka, estas bien?"
; "Y el samurai?"
l10210:	defw l10210_fin,10210		;b9d9   10210
	defb 04dh,024h,0efh,022h,030h,0a2h,0bbh,0a4h,032h,0bbh,0d1h,0d7h,0b2h,0eah,0a5h,0a5h,0a5h,082h,0a3h,022h,03ah	;b9dd   M$="0「サ、2サムライは・・・♣」":
	defb 08dh,00eh,0c8h,000h,03ah	;b9f2   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;b9f7   W=200:
	defb 08dh,00eh,0f4h,001h	;b9fc   GOSUB500
	defb 000h
l10210_fin:
;     "Y e-el samurai...?"
; "Eso no existe. Que te pasa?"
l10220:	defw l10220_fin,10220		;ba01   10220
	defb 08dh,00eh,04fh,029h,03ah	;ba05   GOSUB10575:
	defb 04dh,024h,0efh,022h,030h,083h,04bh,04ch,0a4h,032h,09fh,0fdh,0e5h,0f3h,0e9h,020h,092h,0e5h,092h,0fch,0a1h,032h,031h,020h	;ba0a   M$="0♦KL、2そんなもの いないわ。21 と゛うしたの♣2 ねえ、2KL♣○":
	defb 0e4h,0deh,093h,09ch,0e0h,0e9h,082h,032h,020h,0e8h,094h,0a4h,032h,04bh,04ch,082h,084h,022h,03ah	;ba22
	defb 08dh,00eh,0c8h,000h,03ah	;ba35   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;ba3a   W=200:
	defb 08dh,00eh,0f4h,001h	;ba3f   GOSUB500
	defb 000h
l10220_fin:
;     "Yoshitaka, aqui no hay nada de eso. / Que te pasa? Di, Yoshitaka."
; "Lo he visto..."
l10230:	defw l10230_fin,10230		;ba44   10230
	defb 04dh,024h,0efh,022h,030h,0a2h,0eeh,0deh,0a4h,032h,0eeh,0deh,098h,0eah,020h,053h,0e0h,0fdh,0e0h,0deh,0a5h,0a5h,0a5h,0a4h	;ba48   M$="0「ほ゛、2ほ゛くは Sたんた゛・・・、21 サ、2サムライか゛・・・」":
	defb 032h,031h,020h,0bbh,0a4h,032h,0bbh,0d1h,0d7h,0b2h,096h,0deh,0a5h,0a5h,0a5h,0a3h,022h,03ah	;ba60
	defb 08dh,00eh,0c8h,000h,03ah	;ba72   GOSUB200:
	defb 08dh,00eh,04ah,029h,03ah	;ba77   GOSUB10570:
	defb 057h,0efh,00fh,0c8h,03ah	;ba7c   W=200:
	defb 08dh,00eh,0f4h,001h	;ba81   GOSUB500
	defb 000h
l10230_fin:
;     "Y-yo lo he visto... / Un s-samurai..."
; "Si tu tambien empiezas con eso...": es la primera pista de la hermana
l10240:	defw l10240_fin,10240		;ba86   10240
	defb 08dh,00eh,054h,029h,03ah	;ba8a   GOSUB10580:
	defb 04dh,024h,0efh,022h,030h,083h,097h,086h,09ch,08fh,096h,0f8h,0f3h,08fh,0e3h,0a4h,032h,031h,020h,04bh,04ch,0efh,0e3h,0deh	;ba8f   M$="0♦きをしっかりもって、21 KLまて゛、そんなこと\ったら・・・○":
	defb 0a4h,09fh,0fdh,0e5h,09ah,0e4h,05ch,08fh,0e0h,0f7h,0a5h,0a5h,0a5h,084h,022h,03ah	;baa7
	defb 08dh,00eh,0c8h,000h,03ah	;bab7   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;babc   W=200:
	defb 08dh,00eh,0f4h,001h	;bac1   GOSUB500
	defb 000h
l10240_fin:
;     "Tienes que ser fuerte. / Si tu tambien empiezas a decir esas cosas..."
; Prepara el ultimo dibujo
l10250:	defw l10250_fin,10250		;bac6   10250
	defb 08dh,00eh,002h,008h,03ah	;baca   GOSUB2050:
	defb 08dh,00eh,0d0h,007h,03ah	;bacf   GOSUB2000:
	defb 08dh,00eh,03eh,008h,03ah	;bad4   GOSUB2110:
	defb 08dh,00eh,002h,008h,03ah	;bad9   GOSUB2050:
	defb 08dh,00eh,05eh,029h,03ah	;bade   GOSUB10590:
	defb 08dh,00eh,034h,008h	;bae3   GOSUB2100
	defb 000h
l10250_fin:
; Su madre se echa a llorar sobre la cama
l10260:	defw l10260_fin,10260		;bae8   10260
	defb 04dh,024h,0efh,022h,030h,06fh,0eah,0a4h,0eeh,0deh,098h,0e9h,0cdh,0deh,0afh,0c4h,0e6h,020h,096h,095h,086h,093h,09dh,0deh	;baec   M$="0oは、ほ゛くのヘ゛ットに かおをうす゛めて、こえをあけ゛て pきはし゛めた。":
	defb 0f2h,0e3h,0a4h,09ah,094h,086h,091h,099h,0deh,0e3h,020h,070h,097h,0eah,09ch,0deh,0f2h,0e0h,0a1h,022h,03ah	;bb04
	defb 08dh,00eh,0c8h,000h,03ah	;bb19   GOSUB200:
	defb 057h,0efh,00fh,0c8h,03ah	;bb1e   W=200:
	defb 08dh,00eh,0f4h,001h	;bb23   GOSUB500
	defb 000h
l10260_fin:
;     Mi madre hundio la cara en mi cama y se echo a llorar a gritos.
; La musica se va con la imagen
l10270:	defw l10270_fin,10270		;bb28   10270
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,014h,029h,03ah	;bb2c   _MGSND(4,&H80,20):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,014h,029h,03ah	;bb3d   _FO(-1,20):
	defb 08dh,00eh,03eh,008h,03ah	;bb48   GOSUB2110:
	defb 057h,0efh,01ch,0d0h,007h,03ah	;bb4d   W=2000:
	defb 08dh,00eh,012h,002h,03ah	;bb53   GOSUB530:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;bb58   _CLRSD:
	defb 09fh	;bb5f   CLS
	defb 000h
l10270_fin:
; Cambia de motor y al segundo acto
l10280:	defw l10280_fin,10280		;bb61   10280
	defb 08dh,00eh,03eh,008h,03ah	;bb65   GOSUB2110:
	defb 09fh,03ah	;bb6a   CLS:
	defb 08ah,022h,073h,074h,075h,070h,032h,02eh,062h,061h,073h,022h	;bb6c   RUN"stup2.bas"
	defb 000h
l10280_fin:


; ===== 5. SUS DIBUJOS =====
; Las rutinas del hospital
l10500:	defw l10500_fin,10500		;bb79   10500   (nadie salta aqui)
	defb 03ah,08fh,0e6h,023h,034h,061h	;bb7d   '#4a
	defb 000h
l10500_fin:

hospital_monta:
; La habitacion, montada en la pagina 2 sin la madre
l10510:	defw l10510_fin,10510		;bb84   10510
	defb 0d2h,050h,041h,047h,045h,02ch,013h,03ah	;bb88   SETPAGE,2:
	defb 0afh,028h,011h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,013h,02ch,042h,046h,03ah	;bb90   LINE(0,0)-(255,191),2,BF:
	defb 0afh,028h,00fh,0b8h,02ch,011h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0bfh,029h,02ch,00fh,00dh,02ch,042h,046h,03ah	;bba4   LINE(184,0)-(255,191),13,BF:
	defb 0d6h,028h,00fh,060h,02ch,00fh,040h,029h,0f2h,028h,00fh,09fh,02ch,00fh,067h,029h,02ch,012h,0d9h,028h,00fh,028h,02ch,011h	;bbba   COPY(96,64)-(159,103),1TO(40,0),2,TPSET:
	defb 029h,02ch,013h,02ch,054h,0c2h,03ah	;bbd2
	defb 0d6h,028h,00fh,040h,02ch,00fh,068h,029h,0f2h,028h,00fh,0c8h,02ch,00fh,09fh,029h,02ch,012h,0d9h,028h,011h,02ch,00fh,028h	;bbd9   COPY(64,104)-(200,159),1TO(0,40),2,TPSET:
	defb 029h,02ch,013h,02ch,054h,0c2h,03ah	;bbf1
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;bbf8   SETPAGE3,3:
	defb 08eh	;bc01   RETURN
	defb 000h
l10510_fin:

hospital_rendija:
; El gotero, abriendose desde el centro como un ojo
l10520:	defw l10520_fin,10520		;bc03   10520
	defb 082h,049h,0efh,011h,0d9h,00fh,01bh,03ah	;bc07   FORI=0TO27:
	defb 0d6h,028h,00fh,030h,02ch,00fh,023h,0f2h,049h,029h,0f2h,028h,00fh,047h,02ch,00fh,023h,0f1h,049h,029h,02ch,013h,0d9h,028h	;bc0f   COPY(48,35-I)-(71,35+I),2TO(168,59-I),3:
	defb 00fh,0a8h,02ch,00fh,03bh,0f2h,049h,029h,02ch,014h,03ah	;bc27
	defb 083h	;bc32   NEXT
	defb 000h
l10520_fin:

hospital_madre:
; Pone a la madre en la pagina 2
l10530:	defw l10530_fin,10530		;bc34   10530
	defb 0d6h,028h,011h,02ch,00fh,010h,029h,0f2h,028h,00fh,037h,02ch,00fh,067h,029h,02ch,012h,0d9h,028h,00fh,0b8h,02ch,011h,029h	;bc38   COPY(0,16)-(55,103),1TO(184,0),2,TPSET:
	defb 02ch,013h,02ch,054h,0c2h,03ah	;bc50
	defb 0d6h,028h,00fh,038h,02ch,00fh,040h,029h,0f2h,028h,00fh,047h,02ch,00fh,067h,029h,02ch,012h,0d9h,028h,00fh,0f0h,02ch,00fh	;bc56   COPY(56,64)-(71,103),1TO(240,48),2,TPSET:
	defb 030h,029h,02ch,013h,02ch,054h,0c2h,03ah	;bc6e
	defb 08eh	;bc76   RETURN
	defb 000h
l10530_fin:

hospital_ojo:
; Y otra rendija sobre ella
l10540:	defw l10540_fin,10540		;bc78   10540
	defb 082h,049h,0efh,012h,0d9h,00fh,02bh,03ah	;bc7c   FORI=1TO43:
	defb 0d6h,028h,00fh,0b8h,02ch,00fh,02bh,0f2h,049h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,02ch,0f1h,049h,029h,02ch,013h,0d9h,028h	;bc84   COPY(184,43-I)-(255,44+I),2TO(16,59-I),3:
	defb 00fh,010h,02ch,00fh,03bh,0f2h,049h,029h,02ch,014h,03ah	;bc9c
	defb 083h,03ah	;bca7   NEXT:
	defb 08eh	;bca9   RETURN
	defb 000h
l10540_fin:

hospital_habla:
; Mueve la boca: dos dibujos, siete veces
l10550:	defw l10550_fin,10550		;bcab   10550
	defb 0d6h,028h,00fh,058h,02ch,00fh,038h,029h,0f2h,028h,00fh,05fh,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,028h,02ch,00fh	;bcaf   COPY(88,56)-(95,63),1TO(40,56),3:
	defb 038h,029h,02ch,014h,03ah	;bcc7
	defb 082h,049h,0efh,011h,0d9h,017h,03ah	;bccc   FORI=0TO6:
	defb 082h,04ah,0efh,011h,0d9h,012h,03ah	;bcd3   FORJ=0TO1:
	defb 0d6h,028h,00fh,038h,0f1h,04ah,0f3h,00fh,010h,02ch,00fh,038h,029h,0f2h,028h,00fh,047h,0f1h,04ah,0f3h,00fh,010h,02ch,00fh	;bcda   COPY(56+J*16,56)-(71+J*16,63),1TO(32,40),3:
	defb 03fh,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh,028h,029h,02ch,014h,03ah	;bcf2
	defb 057h,0efh,00fh,01eh,03ah	;bd01   W=30:
	defb 08dh,00eh,012h,002h,03ah	;bd06   GOSUB530:
	defb 083h,03ah	;bd0b   NEXT:
	defb 083h,03ah	;bd0d   NEXT:
	defb 08eh	;bd0f   RETURN
	defb 000h
l10550_fin:

hospital_abre:
; El plano se abre: la habitacion entra por la derecha y el aparece en la cama
l10560:	defw l10560_fin,10560		;bd11   10560
	defb 082h,049h,0efh,011h,0d9h,00fh,010h,03ah	;bd15   FORI=0TO16:
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,087h,02ch,00fh,05fh,029h,02ch,013h,0d9h,028h,011h,02ch,00fh,060h,029h,02ch	;bd1d   COPY(0,0)-(135,95),2TO(0,96),2:
	defb 013h,03ah	;bd35
	defb 0d6h,028h,00fh,0d0h,02ch,00fh,068h,029h,0f2h,028h,00fh,0ffh,02ch,00fh,0afh,029h,02ch,012h,0d9h,028h,049h,0f3h,013h,02ch	;bd37   COPY(208,104)-(255,175),1TO(I*2,120),2,TPSET:
	defb 00fh,078h,029h,02ch,013h,02ch,054h,0c2h,03ah	;bd4f
	defb 0d6h,028h,049h,02ch,00fh,060h,029h,0f2h,028h,049h,0f1h,00fh,077h,02ch,00fh,0bfh,029h,02ch,013h,0d9h,028h,00fh,078h,02ch	;bd58   COPY(I,96)-(I+119,191),2TO(120,24),3:
	defb 00fh,018h,029h,02ch,014h,03ah	;bd70
	defb 083h,03ah	;bd76   NEXT:
	defb 08eh	;bd78   RETURN
	defb 000h
l10560_fin:

hospital_mira:
; La madre, con la cara seria
l10570:	defw l10570_fin,10570		;bd7a   10570
	defb 0d6h,028h,00fh,060h,02ch,00fh,038h,029h,0f2h,028h,00fh,067h,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,028h,02ch,00fh	;bd7e   COPY(96,56)-(103,63),1TO(40,56),3:
	defb 038h,029h,02ch,014h,03ah	;bd96
	defb 0d6h,028h,00fh,048h,02ch,00fh,040h,029h,0f2h,028h,00fh,05fh,02ch,00fh,04fh,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh	;bd9b   COPY(72,64)-(95,79),1TO(32,40),3:
	defb 028h,029h,02ch,014h,03ah	;bdb3
	defb 08eh	;bdb8   RETURN
	defb 000h
l10570_fin:

hospital_pena:
; Y con pena
l10575:	defw l10575_fin,10575		;bdba   10575
	defb 0d6h,028h,00fh,030h,02ch,011h,029h,0f2h,028h,00fh,037h,02ch,018h,029h,02ch,012h,0d9h,028h,00fh,028h,02ch,00fh,038h,029h	;bdbe   COPY(48,0)-(55,7),1TO(40,56),3:
	defb 02ch,014h,03ah	;bdd6
	defb 0d6h,028h,00fh,010h,02ch,00fh,028h,029h,0f2h,028h,00fh,01fh,02ch,00fh,02fh,029h,02ch,012h,0d9h,028h,00fh,020h,02ch,00fh	;bdd9   COPY(16,40)-(31,47),1TO(32,40),3:
	defb 028h,029h,02ch,014h,03ah	;bdf1
	defb 08eh	;bdf6   RETURN
	defb 000h
l10575_fin:

hospital_habla_2:
; La boca otra vez, ya con esa cara
l10580:	defw l10580_fin,10580		;bdf8   10580
	defb 0d6h,028h,00fh,030h,02ch,011h,029h,0f2h,028h,00fh,037h,02ch,018h,029h,02ch,012h,0d9h,028h,00fh,028h,02ch,00fh,038h,029h	;bdfc   COPY(48,0)-(55,7),1TO(40,56),3:
	defb 02ch,014h,03ah	;be14
	defb 082h,049h,0efh,011h,0d9h,017h,03ah	;be17   FORI=0TO6:
	defb 082h,04ah,0efh,011h,0d9h,012h,03ah	;be1e   FORJ=0TO1:
	defb 0d6h,028h,04ah,0f3h,00fh,018h,02ch,011h,029h,0f2h,028h,00fh,017h,0f1h,04ah,0f3h,00fh,018h,02ch,00fh,00fh,029h,02ch,012h	;be25   COPY(J*24,0)-(23+J*24,15),1TO(32,40),3:
	defb 0d9h,028h,00fh,020h,02ch,00fh,028h,029h,02ch,014h,03ah	;be3d
	defb 057h,0efh,00fh,01eh,03ah	;be48   W=30:
	defb 08dh,00eh,012h,002h,03ah	;be4d   GOSUB530:
	defb 083h,03ah	;be52   NEXT:
	defb 083h,03ah	;be54   NEXT:
	defb 08eh	;be56   RETURN
	defb 000h
l10580_fin:

hospital_llora:
; La madre, sobre la cama
l10590:	defw l10590_fin,10590		;be58   10590
	defb 0d6h,028h,011h,02ch,00fh,068h,029h,0f2h,028h,00fh,03fh,02ch,00fh,0afh,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,020h	;be5c   COPY(0,104)-(63,175),1TO(96,32),3:
	defb 029h,02ch,014h,03ah	;be74
	defb 08eh	;be78   RETURN
	defb 000h
l10590_fin:

; No hay mas lineas
	defw 00000h		;be7a
