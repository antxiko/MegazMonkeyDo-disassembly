# Megaz Monkey Do (Monkeydo y Compile, 1989) para MSX2 - desensamblado
#
# Un disco de 720 KB con 73 ficheros de MSX-DOS. El juego son once programas en BASIC, cinco versiones de un motor de sonido en codigo maquina, cada
# una con sus musicas (BASAM1.OBJ a BASAM5.OBJ), 34 pantallas de dibujos, 12 juegos de kanji, 8 ficheros de voces grabadas y 2 de colores.
#
# El orden: sacar las piezas del disco -> escribir los listados -> ensamblarlos, volver a montar el disco y comprobar que sale byte a byte ->
# lo que el reensamblado NO cubre.
# El disco no se distribuye: hace falta en la raiz como megaz.dsk, y `make comprueba` verifica su sha256.

SHA    = 6961ba63b7ab930c697a07d8210664cd1431eae17dae1a3fdd58ffb467149a30
SRC    = src
WORK   = work
W      = $(WORK)
PARTES = $(W)/partes
BASIC  = autoexec act1 stup2 act2 kz stup3 act3 stup4 act4 stup5 act5
MOTOR  = musica1 musica2 musica3 musica4 musica5
export W WORK
export PYTHONUTF8 = 1

all: listado verify sanity

megaz.dsk:
	@echo "=================================================================="
	@echo " Falta $@, y este repositorio NO lo distribuye."
	@echo " Es el disco de Megaz Monkey Do (1989) para MSX2, de 737280 bytes."
	@echo "     sha256: $(SHA)"
	@echo "=================================================================="
	@false

comprueba: megaz.dsk
	@echo "$(SHA)  megaz.dsk" | sha256sum -c -

partes: comprueba
	@python3 tools/programa.py extrae

trace: partes
	@python3 tools/codigo.py traza

listado: trace
	@python3 tools/codigo.py genera
	@python3 tools/programa.py genera

# La prueba que decide si el desensamblado es fiable: cada listado da sus bytes, y con ellos sale el disco entero.
verify: partes
	@mkdir -p $(W)/monta
	@for k in arranque $(BASIC) instala $(MOTOR); do sh tools/verify_build.sh $(SRC)/$$k.asm $(PARTES)/$$k.bin $$k || exit 1; done
	@echo "== el disco, montado con lo reensamblado =="
	@python3 tools/plano.py monta $(W)/monta

# Lo que el reensamblado NO puede cazar: lineas, rutinas o variables sin explicar, datos leidos como codigo, saltos a lineas que no existen, textos
# sin traducir o un byte del disco sin duenio.
sanity: trace
	@python3 tools/codigo.py comprueba
	@python3 tools/programa.py comprueba
	@python3 tools/textos.py comprueba
	@python3 tools/plano.py

densidad:
	@for k in arranque $(BASIC) instala $(MOTOR); do echo $$k; python3 tools/densidad.py $(SRC)/$$k.asm; done

PYIMG ?= /c/Users/Antxiko/AppData/Local/Programs/Python/Python313/python.exe
test:
	@python3 -m unittest tests.test_listado tests.test_web
	@$(PYIMG) -m unittest tests.test_juego

.PHONY: all comprueba partes trace listado verify sanity densidad test

# ---------------------------------------------------------------------------
# Lo que sale de leer y ejecutar el disco: PIL, numpy y lameenc (el python de Programs), gcc y las ROM de un MSX2 japones (variable MSX2_ROMS)
# ---------------------------------------------------------------------------
imagenes:
	$(PYIMG) tools/imagenes.py $(W)/web/img

gif:
	$(PYIMG) tools/escenas.py $(W)/web/gif

sonidos:
	$(PYIMG) tools/sonidos.py $(W)/web/audio

.PHONY: imagenes gif sonidos

JEKYLL ?= C:/msys64/mingw64/bin/ruby C:/msys64/mingw64/bin/jekyll
web:
	python3 tools/jekyll.py docs
	python3 tools/make_web.py docs/imagenes docs/index.html en
	python3 tools/make_web.py docs/imagenes docs/es/index.html es
	$(JEKYLL) build -s docs -d $(W)/_site
	python3 tools/check_enlaces.py $(W)/_site

.PHONY: web
