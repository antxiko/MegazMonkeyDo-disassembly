; MEGAZ MONKEY DO - MSX2 (MONKEYDO, COMPILE, 1989) - AUTOEXEC.BAS: los rotulos, 43 lineas
; El mismo programa, solo en texto: src/autoexec.bas. Generado por tools/programa.py con las notas de src/autoexec.notes
;
; Cada linea: lo que hace; donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
; Los nombres de sitios y rutinas son nuestros: el BASIC solo conoce los numeros de linea.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)
;   A$    la tecla pulsada
;   I     cuentas
;   J     cuentas: dos copias seguidas en el mismo sitio, para frenar
;   W     cuanto se lleva mirando el teclado sin elegir; de 256 en adelante, a jugar
;   X     ajuste horizontal de la imagen, de -7 a 7
;   XV    el mismo ajuste, como lo guarda el VDP
;   Y     ajuste vertical
;   YV    el vertical, como lo guarda el VDP

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; ===== PREPARAR =====
; SCREEN 5 en la pagina 1; variables enteras y la memoria desde 9700 para el motor de sonido
l10:	defw l10_fin,10		;8001   10
	defb 0c5h,016h,02ch,02ch,011h,03ah	;8005   SCREEN5,,0:
	defb 0d2h,050h,041h,047h,045h,031h,02ch,012h,03ah	;800b   SETPAGE1,1:
	defb 0bdh,00fh,00fh,02ch,011h,02ch,011h,03ah	;8014   COLOR15,0,0:
	defb 09fh,03ah	;801c   CLS:
	defb 0ach,041h,0f2h,05ah,03ah	;801e   DEFINTA-Z:
	defb 092h,00fh,064h,02ch,00ch,0ffh,096h	;8023   CLEAR100,&H96FF
	defb 000h
l10_fin:
; Pantalla apagada
l15:	defw l15_fin,15		;802b   15
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f6h,00ch,0bfh,000h	;802f   VDP(1)=VDP(1)AND&HBF
	defb 000h
l15_fin:
; Si algo falla, vuelve a empezar la preparacion desde la 1000
l20:	defw l20_fin,20		;803d   20
	defb 020h,095h,020h,0a6h,089h,00eh,0e8h,003h	;8041    ON ERRORGOTO1000
	defb 000h
l20_fin:
; Control-Stop no hace nada
l30:	defw l30_fin,30		;804a   30
	defb 020h,095h,090h,08dh,00eh,010h,027h,03ah	;804e    ONSTOPGOSUB10000:
	defb 090h,095h	;8056   STOPON
	defb 000h
l30_fin:
; Primero, cargar
l40:	defw l40_fin,40		;8059   40
	defb 089h,00eh,0e8h,003h	;805d   GOTO1000
	defb 000h
l40_fin:


; ===== EL ROTULO DE MONKEYDO Y COMPILE =====
; La primera musica, con los dos letreros
l100:	defw l100_fin,100		;8062   100
	defb 05fh,053h,04fh,055h,054h,028h,00ch,010h,000h,02ch,011h,029h	;8066   _SOUT(&H10,0)
	defb 000h
l100_fin:
; A negro sin que se note, y dibuja el mono de MONKEYDO arriba
l110:	defw l110_fin,110		;8073   110
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,012h,029h,03ah	;8077   _FO(-1,1):
	defb 0d6h,028h,00fh,038h,02ch,011h,029h,0f2h,028h,00fh,077h,02ch,00fh,01fh,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,010h	;8081   COPY(56,0)-(119,31),1TO(96,16),3
	defb 029h,02ch,014h	;8099
	defb 000h
l110_fin:
; COMPILE, abajo
l120:	defw l120_fin,120		;809d   120
	defb 0d6h,028h,00fh,038h,02ch,00fh,020h,029h,0f2h,028h,00fh,087h,02ch,00fh,027h,029h,02ch,012h,0d9h,028h,00fh,058h,02ch,00fh	;80a1   COPY(56,32)-(135,39),1TO(88,168),3
	defb 0a8h,029h,02ch,014h	;80b9
	defb 000h
l120_fin:
; Los enciende poco a poco y los deja un rato
l130:	defw l130_fin,130		;80be   130
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;80c2   _FI(-1,10):
	defb 082h,049h,0efh,011h,0d9h,01ch,0b8h,00bh,03ah	;80cd   FORI=0TO3000:
	defb 083h	;80d6   NEXT
	defb 000h
l130_fin:
; Los dos se cruzan: MONKEYDO baja de cuatro en cuatro puntos, dibujandose con XOR
l140:	defw l140_fin,140		;80d8   140
	defb 082h,049h,0efh,011h,0d9h,00fh,012h,03ah	;80dc   FORI=0TO18:
	defb 0d6h,028h,00fh,038h,02ch,011h,029h,0f2h,028h,00fh,077h,02ch,00fh,01fh,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,010h	;80e4   COPY(56,0)-(119,31),1TO(96,16+I*4),3,TXOR:
	defb 0f1h,049h,0f3h,015h,029h,02ch,014h,02ch,054h,0f8h,03ah	;80fc
	defb 082h,04ah,0efh,011h,0d9h,00fh,00ah,03ah	;8107   FORJ=0TO10:
	defb 083h	;810f   NEXT
	defb 000h
l140_fin:
; Y COMPILE sube a la vez
l150:	defw l150_fin,150		;8111   150
	defb 0d6h,028h,00fh,038h,02ch,00fh,020h,029h,0f2h,028h,00fh,087h,02ch,00fh,027h,029h,02ch,012h,0d9h,028h,00fh,058h,02ch,00fh	;8115   COPY(56,32)-(135,39),1TO(88,168-I*4),3,TXOR:
	defb 0a8h,0f2h,049h,0f3h,015h,029h,02ch,014h,02ch,054h,0f8h,03ah	;812d
	defb 083h	;8139   NEXT
	defb 000h
l150_fin:
; Otra pasada igual con XOR borra el rastro
l160:	defw l160_fin,160		;813b   160
	defb 082h,049h,0efh,012h,0d9h,00fh,012h,03ah	;813f   FORI=1TO18:
	defb 0d6h,028h,00fh,038h,02ch,011h,029h,0f2h,028h,00fh,077h,02ch,00fh,01fh,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,010h	;8147   COPY(56,0)-(119,31),1TO(96,16+I*4),3,TXOR:
	defb 0f1h,049h,0f3h,015h,029h,02ch,014h,02ch,054h,0f8h,03ah	;815f
	defb 082h,04ah,0efh,011h,0d9h,00fh,00ah,03ah	;816a   FORJ=0TO10:
	defb 083h	;8172   NEXT
	defb 000h
l160_fin:
; El de COMPILE
l170:	defw l170_fin,170		;8174   170
	defb 0d6h,028h,00fh,038h,02ch,00fh,020h,029h,0f2h,028h,00fh,087h,02ch,00fh,027h,029h,02ch,012h,0d9h,028h,00fh,058h,02ch,00fh	;8178   COPY(56,32)-(135,39),1TO(88,168-I*4),3,TXOR:
	defb 0a8h,0f2h,049h,0f3h,015h,029h,02ch,014h,02ch,054h,0f8h,03ah	;8190
	defb 083h	;819c   NEXT
	defb 000h
l170_fin:
; Un golpe, fundido a negro y la musica se va
l180:	defw l180_fin,180		;819e   180
	defb 05fh,053h,04fh,055h,054h,028h,00ch,02dh,000h,029h,03ah	;81a2   _SOUT(&H2D):
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;81ad   _FO(-1,10):
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,028h,029h,03ah	;81b8   _MGSND(4,&H80,40):
	defb 082h,049h,0efh,011h,0d9h,01ch,0e8h,003h,03ah	;81c9   FORI=0TO1000:
	defb 083h	;81d2   NEXT
	defb 000h
l180_fin:
; El munieco del "equipo Bayoen-kun", con su musica
l190:	defw l190_fin,190		;81d4   190
	defb 0d6h,028h,011h,02ch,011h,029h,0f2h,028h,00fh,037h,02ch,00fh,047h,029h,02ch,012h,0d9h,028h,00fh,060h,02ch,00fh,038h,029h	;81d8   COPY(0,0)-(55,71),1TO(96,56),3:
	defb 02ch,014h,03ah	;81f0
	defb 05fh,046h,049h,028h,0f2h,012h,02ch,00fh,00ah,029h,03ah	;81f3   _FI(-1,10):
	defb 05fh,053h,04fh,055h,054h,028h,00ch,00eh,000h,029h	;81fe   _SOUT(&HE)
	defb 000h
l190_fin:
; Y su firma, a mano
l200:	defw l200_fin,200		;8209   200
	defb 0d6h,028h,00fh,038h,02ch,00fh,028h,029h,0f2h,028h,00fh,0a7h,02ch,00fh,03fh,029h,02ch,012h,0d9h,028h,00fh,048h,02ch,00fh	;820d   COPY(56,40)-(167,63),1TO(72,128),3
	defb 080h,029h,02ch,014h	;8225
	defb 000h
l200_fin:


; ===== CENTRAR LA IMAGEN =====
; La cuenta de espera
l500:	defw l500_fin,500		;822a   500
	defb 057h,0efh,011h	;822e   W=0
	defb 000h
l500_fin:
; El ajuste que ya tenga el ordenador (R#18): horizontal
l510:	defw l510_fin,510		;8232   510
	defb 058h,056h,0efh,028h,0c8h,028h,00fh,013h,029h,0f6h,00ch,00fh,000h,029h	;8236   XV=(VDP(19)AND&HF)
	defb 000h
l510_fin:
; Y vertical
l520:	defw l520_fin,520		;8245   520
	defb 059h,056h,0efh,028h,0c8h,028h,00fh,013h,029h,0f6h,00ch,0f0h,000h,029h,0f4h,00fh,010h	;8249   YV=(VDP(19)AND&HF0)/16
	defb 000h
l520_fin:
; De la forma del VDP, 0 a 15, a la del BASIC, -7 a 8
l530:	defw l530_fin,530		;825b   530
	defb 058h,0efh,058h,056h,0f3h,028h,058h,056h,0f0h,0efh,018h,029h,0f2h,028h,058h,056h,0eeh,0efh,019h,029h,0f3h,028h,00fh,010h	;825f   X=XV*(XV<=7)-(XV>=8)*(16-XV)
	defb 0f2h,058h,056h,029h	;8277
	defb 000h
l530_fin:
; Lo mismo
l540:	defw l540_fin,540		;827c   540
	defb 059h,0efh,059h,056h,0f3h,028h,059h,056h,0f0h,0efh,018h,029h,0f2h,028h,059h,056h,0eeh,0efh,019h,029h,0f3h,028h,00fh,010h	;8280   Y=YV*(YV<=7)-(YV>=8)*(16-YV)
	defb 0f2h,059h,056h,029h	;8298
	defb 000h
l540_fin:
; La barra o el boton: a jugar ya
l545:	defw l545_fin,545		;829d   545
	defb 08bh,0ffh,0a3h,028h,011h,029h,0efh,0f2h,012h,0f7h,0ffh,0a3h,028h,012h,029h,0efh,0f2h,012h,0dah	;82a1   IFSTRIG(0)=-1ORSTRIG(1)=-1THEN
	defb 057h,0efh,00fh,0ffh	;82b4   W=255
	defb 000h
l545_fin:
; Sin tocar nada, 256 vueltas y a jugar
l550:	defw l550_fin,550		;82b9   550
	defb 041h,024h,0efh,0ech,03ah	;82bd   A$=INKEY$:
	defb 057h,0efh,057h,0f1h,012h,03ah	;82c2   W=W+1:
	defb 08bh,057h,0eeh,00fh,0ffh,0dah	;82c8   IFW>255THEN
	defb 00eh,0b8h,00bh	;82ce   3000
	defb 000h
l550_fin:
; Derecha o izquierda; pulsar no pone la cuenta a cero
l560:	defw l560_fin,560		;82d2   560
	defb 058h,0efh,058h,0f1h,028h,041h,024h,0efh,0ffh,096h,028h,00fh,01dh,029h,029h,0f2h,028h,041h,024h,0efh,0ffh,096h,028h,00fh	;82d6   X=X+(A$=CHR$(29))-(A$=CHR$(28))
	defb 01ch,029h,029h	;82ee
	defb 000h
l560_fin:
; Arriba o abajo
l570:	defw l570_fin,570		;82f2   570
	defb 059h,0efh,059h,0f1h,028h,041h,024h,0efh,0ffh,096h,028h,00fh,01eh,029h,029h,0f2h,028h,041h,024h,0efh,0ffh,096h,028h,00fh	;82f6   Y=Y+(A$=CHR$(30))-(A$=CHR$(31))
	defb 01fh,029h,029h	;830e
	defb 000h
l570_fin:
; Tope por un lado
l580:	defw l580_fin,580		;8312   580
	defb 08bh,058h,0f0h,0f2h,018h,0dah	;8316   IFX<-7THEN
	defb 058h,0efh,0f2h,018h	;831c   X=-7
	defb 000h
l580_fin:
; Y por el otro
l590:	defw l590_fin,590		;8321   590
	defb 08bh,058h,0eeh,018h,0dah	;8325   IFX>7THEN
	defb 058h,0efh,018h	;832a   X=7
	defb 000h
l590_fin:
; Tope por arriba
l600:	defw l600_fin,600		;832e   600
	defb 08bh,059h,0f0h,0f2h,018h,0dah	;8332   IFY<-7THEN
	defb 059h,0efh,0f2h,018h	;8338   Y=-7
	defb 000h
l600_fin:
; Y por abajo
l610:	defw l610_fin,610		;833d   610
	defb 08bh,059h,0eeh,018h,0dah	;8341   IFY>7THEN
	defb 059h,0efh,018h	;8346   Y=7
	defb 000h
l610_fin:
; Mueve la imagen
l620:	defw l620_fin,620		;834a   620
	defb 0d2h,041h,044h,04ah,055h,053h,054h,028h,058h,02ch,059h,029h	;834e   SETADJUST(X,Y)
	defb 000h
l620_fin:
; Otra vuelta
l640:	defw l640_fin,640		;835b   640
	defb 089h,020h,00eh,021h,002h	;835f   GOTO 545
	defb 000h
l640_fin:


; ===== CARGAR =====

carga:
; Tambien es donde caen los errores
l1000:	defw l1000_fin,1000		;8365   1000
	defb 020h,03ah,08fh,0e6h,023h,073h,065h,074h	;8369    '#set
	defb 000h
l1000_fin:
; El canal 1 para escribir en la pantalla
l1010:	defw l1010_fin,1010		;8372   1010
	defb 020h,0b0h,022h,047h,052h,050h,03ah,022h,082h,09ch,0b3h,041h,053h,023h,012h	;8376    OPEN"GRP:"FOROUTPUTAS#1
	defb 000h
l1010_fin:
; El motor de sonido, con sus musicas: BLOAD lo ejecuta y el se instala
l1020:	defw l1020_fin,1020		;8386   1020
	defb 0cfh,022h,042h,041h,053h,041h,04dh,031h,02eh,04fh,042h,04ah,022h,02ch,052h	;838a   BLOAD"BASAM1.OBJ",R
	defb 000h
l1020_fin:
; Los rotulos, descomprimidos de la pagina 3 a la 1
l1030:	defw l1030_fin,1030		;839a   1030
	defb 0d2h,050h,041h,047h,045h,02ch,014h,03ah	;839e   SETPAGE,3:
	defb 09fh,03ah	;83a6   CLS:
	defb 0cfh,022h,06ch,06fh,067h,06fh,02eh,063h,06fh,06dh,022h,02ch,053h,03ah	;83a8   BLOAD"logo.com",S:
	defb 05fh,042h,049h,052h,04fh,04eh,028h,014h,02ch,011h,02ch,012h,02ch,011h,029h,03ah	;83b6   _BIRON(3,0,1,0):
	defb 09fh	;83c6   CLS
	defb 000h
l1030_fin:
; Busca el FM y calla todo
l1040:	defw l1040_fin,1040		;83c8   1040
	defb 05fh,050h,053h,047h,049h,04eh,054h,028h,012h,029h,03ah	;83cc   _PSGINT(1):
	defb 05fh,043h,04ch,052h,053h,044h	;83d7   _CLRSD
	defb 000h
l1040_fin:
; Los colores: el noveno juego
l1050:	defw l1050_fin,1050		;83de   1050
	defb 0cfh,022h,061h,031h,02eh,050h,04ch,022h,03ah	;83e2   BLOAD"a1.PL":
	defb 082h,049h,0efh,011h,0d9h,00fh,01fh,03ah	;83eb   FORI=0TO31:
	defb 0c6h,00ch,080h,076h,0f1h,049h,02ch,0ffh,097h,028h,00ch,000h,0d5h,0f1h,049h,029h,03ah	;83f3   VPOKE&H7680+I,PEEK(&HD500+I):
	defb 083h,03ah	;8404   NEXT:
	defb 0bdh,0efh,08ch	;8406   COLOR=RESTORE
	defb 000h
l1050_fin:
; Enciende la pantalla y empieza
l1060:	defw l1060_fin,1060		;840a   1060
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;840e   SETPAGE3,3:
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f7h,00ch,040h,000h,03ah	;8417   VDP(1)=VDP(1)OR&H40:
	defb 089h,00eh,064h,000h	;8425   GOTO100
	defb 000h
l1060_fin:


; ===== A JUGAR =====
; Fundido a negro
l3000:	defw l3000_fin,3000		;842a   3000
	defb 05fh,046h,04fh,028h,0f2h,012h,02ch,00fh,00fh,029h,03ah	;842e   _FO(-1,15):
	defb 0c8h,028h,012h,029h,0efh,0c8h,028h,012h,029h,0f6h,00ch,0bfh,000h	;8439   VDP(1)=VDP(1)AND&HBF
	defb 000h
l3000_fin:
; Mas sitio para cadenas; de D400 para arriba, los colores
l3010:	defw l3010_fin,3010		;8447   3010
	defb 020h,09fh,03ah	;844b    CLS:
	defb 092h,01ch,02ch,001h,02ch,00ch,0ffh,0d3h	;844e   CLEAR300,&HD3FF
	defb 000h
l3010_fin:
; Apaga la musica y espera
l3020:	defw l3020_fin,3020		;8457   3020
	defb 05fh,04dh,047h,053h,04eh,044h,028h,015h,02ch,00ch,080h,000h,02ch,00fh,00ch,029h,03ah	;845b   _MGSND(4,&H80,12):
	defb 082h,049h,0efh,011h,0d9h,01ch,0e8h,003h,03ah	;846c   FORI=0TO1000:
	defb 083h	;8475   NEXT
	defb 000h
l3020_fin:
; El primer acto
l3030:	defw l3030_fin,3030		;8477   3030
	defb 08ah,022h,061h,063h,074h,031h,02eh,062h,061h,073h,022h	;847b   RUN"act1.bas"
	defb 000h
l3030_fin:
; Lo que hace Control-Stop: nada
l10000:	defw l10000_fin,10000		;8487   10000
	defb 08eh	;848b   RETURN
	defb 000h
l10000_fin:

; No hay mas lineas
	defw 00000h		;848d
