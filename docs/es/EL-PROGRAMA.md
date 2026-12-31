# El programa en BASIC

El juego está escrito en BASIC, de arriba abajo. Son **once programas que se llaman unos a otros**: uno por acto y, entre acto y acto, uno muy corto (`STUP2.BAS` a `STUP5.BAS`) que cambia las músicas. Las 2.213 líneas están explicadas una a una en `src/*.asm`, y el texto, tal cual, en `src/*.bas`.

De la línea 10 a la 2300, los actos son **el mismo programa copiado seis veces**: escribir, esperar, el menú, los colores y los errores. La historia empieza en la 5000.

## Cómo es una escena

    7100 GOSUB2050:CM=4:RESTORE7110:GOSUB1500:GOTO7120
    7110 DATA みる,とる,つかう,にげる
    7120 ONSCGOTO7130,7160,7190,7220

Cuatro órdenes, sus nombres y a dónde lleva cada una. Lo que ya se ha hecho se apunta en `F(0)` a `F(20)`. En el acto 2, los que cuentan son estos:

| Aviso | Qué recuerda |
|---|---|
| `F(1)` | Yoshimi ha hablado |
| `F(2)` | el samurái ha dado la espada |
| `F(3)` | se ha pasado por el aula |
| `F(4)` | el perro, vencido |
| `F(5)` | lo de la biblioteca |
| `F(6)` | el niño del parque |
| `F(7)`, `F(8)`, `F(9)` | el mechero, el petardo y la escopeta |

Para pasar al acto 3 hacen falta `F(2)`, `F(5)` y `F(6)` (14005).

## La memoria no llega

La biblioteca no cabía en el acto 2, así que es otro programa, `KZ.BAS`. Al cargarlo se borran las variables, y por eso los avisos **se guardan en la memoria de vídeo**, en un sitio que no se ve (15008). Al volver, se recogen.

## AUTOEXEC.BAS

43 líneas.

| Desde la línea | |
|---|---|
| 0 | Preparar |
| 100 | Los rótulos de Monkeydo y Compile, que se cruzan |
| 500 | Centrar la imagen con los cursores |
| 1000 | Cargar el motor de sonido y los dibujos |
| 3000 | A jugar |


## ACT1.BAS

393 líneas.

| Desde la línea | |
|---|---|
| 200 | Escribir los mensajes |
| 900 | Mover la ventana de órdenes |
| 1500 | El menú |
| 5000 | La clase |
| 6000 | Delante del samurái |
| 7000 | El pasillo |
| 8000 | El espejo |
| 9000 | El título |
| 10000 | El hospital |


## ACT2.BAS

552 líneas.

| Desde la línea | |
|---|---|
| 5000 | Su cuarto |
| 7000 | A dónde ir |
| 8000 | La puerta de Yoshimi |
| 9000 | Yoshimi |
| 10000 | La escuela |
| 11000 | El parque |
| 12000 | Las tiendas |
| 13000 | El perro |
| 14000 | Los edificios |
| 15000 | La biblioteca |


## KZ.BAS

257 líneas.

| Desde la línea | |
|---|---|
| 5000 | La biblioteca, con el libro en blanco |
| 6000 | Los dos desconocidos |
| 7000 | El pacto de sangre |


## ACT3.BAS

338 líneas.

| Desde la línea | |
|---|---|
| 5000 | El niño y el monstruo |
| 7000 | Los tres pilares |
| 8000 | Delante de la casa |
| 9000 | La entrada |
| 11000 | La cocina |
| 12000 | La sala |
| 13000 | La escalera |


## ACT4.BAS

350 líneas.

| Desde la línea | |
|---|---|
| 5000 | La unión |
| 7000 | La puerta |
| 8000 | La mujer del pelo gris |
| 9000 | La pelea |
| 11000 | La espada clavada |
| 12000 | Los tres poderes |
| 13000 | La furia |
| 14000 | El final de la pelea |


## ACT5.BAS

240 líneas.

| Desde la línea | |
|---|---|
| 4000 | El epílogo |
| 6000 | Los créditos |
| 8000 | Cómo se descubre cada nombre |
