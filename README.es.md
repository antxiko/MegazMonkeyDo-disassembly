# Megaz Monkey Do - desensamblado comentado

*(Also [in English](README.md).)*

El desensamblado comentado de **Megaz Monkey Do** (Monkeydo, 1989, con el rótulo de Compile) para MSX, un disquete MSX2 con 2.213 líneas de BASIC y 70.864 bytes de motor de sonido y músicas.

- **100 %** del binario explicado: 29.908 bytes de código y 40.956 de datos con nombre; ni un byte sin asignar.
- **41,0 %** de las instrucciones comentadas, 2.089 rutinas y etiquetas.
- El listado reensambla en el volcado **byte a byte** (`make verify`).
- Las **2.213 líneas de BASIC** de los once programas, explicadas una a una en `src/`.
- La aventura entera, orden a orden y jugada: [LA GUÍA](docs/es/LA-GUIA.md).
- Casi todas las copias que circulan están rotas y se paran en el acto 4: [EL DISQUETE](docs/es/EL-DISQUETE.md).
- Quince músicas por el PSG y por el MSX-MUSIC, once voces grabadas y los ruidos: [EL SONIDO](docs/es/EL-SONIDO.md).
- Los 451 textos, del japonés al español y al inglés: [LOS TEXTOS](docs/es/LOS-TEXTOS.md) y [MÁS TEXTOS](docs/es/MAS-TEXTOS.md).
- La cara escondida, la voz que nadie pide y los kanji equivocados: [SECRETOS Y FALLOS](docs/es/SECRETOS-Y-FALLOS.md).

La web: <https://antxiko.github.io/MegazMonkeyDo-disassembly/es/>
(en inglés: <https://antxiko.github.io/MegazMonkeyDo-disassembly/>).

## Rehacerlo

La imagen del original no se distribuye. Pon la tuya en la raíz como `megaz.dsk` (sha1 `f0a720a0...`) y ejecuta `make`. Los detalles están en [POR DENTRO](docs/es/POR-DENTRO.md).

## Legal

El juego es de sus titulares. La licencia de `LICENSE` cubre solo las herramientas, los comentarios, el análisis y la documentación. Lee [AVISO-LEGAL.md](AVISO-LEGAL.md).
