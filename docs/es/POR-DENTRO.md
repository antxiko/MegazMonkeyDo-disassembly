# Por dentro

## Rehacer el disquete

El disquete no se distribuye. Con el tuyo en la raíz como `megaz.dsk` (737.280 bytes, sha1 `f0a720a0fb0219f0d40ae9cb663ee62f9e08aa8e`):

    make comprueba    # el sha256 del volcado
    make              # los listados, el disquete montado byte a byte y las comprobaciones
    make test         # las pruebas (las del juego necesitan gcc y las ROM de un MSX2 japonés)
    make web          # las páginas, con Jekyll

## Kanji escritos con letras latinas

En el listado, un mensaje es así:

    M$="0Mは Lのことを Nえると OPなQRが いやになってくる。"

y en la pantalla pone 僕は 妹のことを 考えると 無力な自分が いやになってくる. El juego dibuja sus propias letras, y como no usa las latinas, **ha puesto kanji en su sitio**. Caben 64, así que cada escena trae los suyos en un fichero: la M es 僕 en el cuarto de Yoshimi y 売 en las tiendas.

Los hemos leído uno a uno mirando el dibujo. Para comprobarlo, hemos buscado los que se repiten: el mismo kanji en dos escenas tiene siempre el mismo dibujo, y dos kanji distintos, nunca. Las excepciones se distinguen en uno o dos puntos.

Las cifras también son órdenes: 0 borra, 1 cambia de renglón y 2 hace una pausa.

## Órdenes nuevas para el BASIC

El motor de sonido es código máquina, y al instalarse le enseña al BASIC nueve órdenes:

| | |
|---|---|
| `_SOUT`, `_MGSND`, `_PSGINT`, `_CLRSD` | tocar, apagar poco a poco, elegir el chip y callar |
| `_BIRON` | descomprimir un dibujo dentro de la memoria de vídeo |
| `_KORON` | poner los kanji de una escena |
| `_KING` | tocar una voz grabada |
| `_FO`, `_FI` | fundir a negro y al revés |

## Las voces

El PSG no sabe tocar grabaciones: solo tonos. **El programa le pone los tonos a cero y mueve el volumen unas once mil veces por segundo.** Lo que se oye es ese vaivén.

Cada muestra tiene cuatro bits, 16 niveles. Con un solo canal los niveles van a saltos, así que usa dos a la vez con volúmenes distintos y la suma queda más fina. Mientras tanto, las interrupciones están cerradas: por eso se para todo.

El tercer número de `_KING` es una espera entre muestra y muestra. Con un 1 van a 11.700 por segundo; con un 10, a 7.900. **Así, con la misma grabación, el grito de la unión suena más grave.**

Las voces no caben en la memoria con el BASIC. Se guardan debajo del BIOS, donde hay 16 KB de memoria que nadie usa, y para tocarlas el programa quita el BIOS un momento.

## Los fundidos

Para apagar, siete veces resta uno al rojo, al verde y al azul de cada color. Para encender no se puede sumar uno, porque no se sabe dónde parar: **prepara los ocho pasos de más oscuro a menos, los guarda en la memoria de vídeo y los pone al revés.**

## El motor de sonido

2.608 de sus 3.184 instrucciones son las mismas que en otro disquete de Compile de 1989, y ya estaban explicadas. Lo nuevo de aquí son los fundidos, las voces y los kanji.

El disquete trae cinco copias, una por acto, y **la del acto 4 es más vieja**: no sabe usar el MSX-AUDIO, el chip del Music Module. En ese acto, quien solo tenga ese chip oirá el PSG.

## Las cifras

Del motor, sus cinco copias, y el arranque:

| | |
|---|---|
| bytes | 70.864 |
| de ellos, código | 29.908 |
| y datos, con nombre | 40.956 |
| bytes sin identificar | 0 |
| instrucciones | 15.665 |
| instrucciones comentadas | 6.426 (41,0 %) |
| rutinas y etiquetas | 2.089 |
| comentarios escritos a mano para este juego | 182 |
| traídos del mismo código, de otros juegos o de una copia a otra | 6.209 |
| automáticos: qué rutina del BIOS es | 35 |

Y del BASIC:

| | |
|---|---|
| líneas | 2.213, todas comentadas |
| con comentario escrito para ella | 1.571 |
| con el de la misma línea en otro acto | 642 |
| textos en japonés, todos traducidos | 451 |

## Lo que hemos comprobado

- El disquete sale igual, byte a byte, de los listados.
- **Los cuatro actos y el final, jugados con las teclas** en nuestro emulador, sin tocar la memoria. De ahí salen todas las escenas en movimiento.
- Con el volcado que se da por bueno, el juego se para en el acto 4.
- Las cinco huidas, los kanji equivocados y la cara de las mayúsculas, también jugando.
- Las músicas, los ruidos y las voces los toca el código del juego, pero se los pedimos nosotros uno a uno.
- No lo hemos probado en un MSX de verdad.
