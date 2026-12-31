; MEGAZ MONKEY DO - MSX2 (MONKEYDO, COMPILE, 1989) - STUP3.BAS: las musicas del acto 3, 10 lineas
; El mismo programa, solo en texto: src/stup3.bas. Generado por tools/programa.py con las notas de src/stup3.notes
;
; Cada linea: lo que hace; donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.
; Los nombres de sitios y rutinas son nuestros: el BASIC solo conoce los numeros de linea.
;
; LAS VARIABLES (el BASIC solo mira las dos primeras letras)

	org 08000h
	defb 0ffh		;8000   la marca de programa guardado; en la memoria no se queda


; ===== CAMBIAR DE MUSICAS =====
; Pantalla limpia y la memoria desde 9700 libre: ahi se carga el fichero antes de instalarse
l10:	defw l10_fin,10		;8001   10
	defb 0c5h,016h,02ch,02ch,011h,03ah	;8005   SCREEN5,,0:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;800b   SETPAGE3,3:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;8014   COLOR15,1,1:
	defb 09fh,03ah	;801c   CLS:
	defb 0ach,041h,0f2h,05ah,03ah	;801e   DEFINTA-Z:
	defb 092h,00fh,064h,02ch,00ch,0ffh,096h	;8023   CLEAR100,&H96FF
	defb 000h
l10_fin:
; Si el disco falla, a la 1000
l20:	defw l20_fin,20		;802b   20
	defb 020h,095h,020h,0a6h,089h,00eh,0e8h,003h	;802f    ON ERRORGOTO1000
	defb 000h
l20_fin:
; Control-Stop no hace nada
l30:	defw l30_fin,30		;8038   30
	defb 020h,095h,090h,08dh,00eh,010h,027h,03ah	;803c    ONSTOPGOSUB10000:
	defb 090h,095h	;8044   STOPON
	defb 000h
l30_fin:
; El canal 1, para poder escribir el aviso
l100:	defw l100_fin,100		;8047   100
	defb 0b0h,022h,047h,052h,050h,03ah,022h,082h,09ch,0b3h,041h,053h,023h,012h	;804b   OPEN"GRP:"FOROUTPUTAS#1
	defb 000h
l100_fin:
; Motor y musicas en un solo fichero, el del tercero: los numeros de los ficheros no van con los actos
l102:	defw l102_fin,102		;805a   102
	defb 0cfh,022h,042h,041h,053h,041h,04dh,035h,02eh,04fh,042h,04ah,022h,02ch,052h	;805e   BLOAD"BASAM5.OBJ",R
	defb 000h
l102_fin:
; Busca el FM, calla todo y al acto
l110:	defw l110_fin,110		;806e   110
	defb 05fh,050h,053h,047h,049h,04eh,054h,03ah	;8072   _PSGINT:
	defb 05fh,043h,04ch,052h,053h,044h,03ah	;807a   _CLRSD:
	defb 089h,00eh,030h,075h	;8081   GOTO30000
	defb 000h
l110_fin:
; "Pulse RESET", una y otra vez. Aqui no se puede reintentar
l1000:	defw l1000_fin,1000		;8086   1000
	defb 09fh,03ah	;808a   CLS:
	defb 0c2h,028h,00fh,048h,02ch,00fh,064h,029h,03ah	;808c   PSET(72,100):
	defb 091h,023h,012h,02ch,022h,050h,04ch,045h,041h,053h,045h,020h,052h,045h,053h,045h,054h,020h,021h,021h,022h,03ah	;8095   PRINT#1,"PLEASE RESET !!":
	defb 089h,00eh,0e8h,003h	;80ab   GOTO1000
	defb 000h
l1000_fin:
; Lo que hace Control-Stop: nada
l10000:	defw l10000_fin,10000		;80b0   10000
	defb 08eh	;80b4   RETURN
	defb 000h
l10000_fin:
; Vuelve a limpiar y deja libre de D400 en adelante
l30000:	defw l30000_fin,30000		;80b6   30000
	defb 0c5h,016h,02ch,02ch,011h,03ah	;80ba   SCREEN5,,0:
	defb 0d2h,050h,041h,047h,045h,033h,02ch,014h,03ah	;80c0   SETPAGE3,3:
	defb 0bdh,00fh,00fh,02ch,012h,02ch,012h,03ah	;80c9   COLOR15,1,1:
	defb 09fh,03ah	;80d1   CLS:
	defb 092h,01ch,02ch,001h,02ch,00ch,0ffh,0d3h	;80d3   CLEAR300,&HD3FF
	defb 000h
l30000_fin:
; El acto 3
l30010:	defw l30010_fin,30010		;80dc   30010
	defb 020h,08ah,022h,061h,063h,074h,033h,02eh,062h,061h,073h,022h	;80e0    RUN"act3.bas"
	defb 000h
l30010_fin:

; No hay mas lineas
	defw 00000h		;80ed
