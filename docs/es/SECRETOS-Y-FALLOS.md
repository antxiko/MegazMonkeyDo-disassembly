# Secretos y fallos

## La cara de las mayúsculas

![la broma](../imagenes/broma.gif)

Cuando sale el perro se ven los ojos asustados de Yoshitaka. **Con las mayúsculas puestas en ese momento, en vez de los ojos sale una cara de tebeo llorando a mares.** El programa lo mira a propósito (13540). Hay que ponerlas mientras salen los mensajes: con ellas puestas, el menú no deja elegir.

## Huir cinco veces

En el pasillo, huir acaba en caída y vuelta a empezar, cada vez con un grito distinto: «¡Uaaaah!», «¿¡Otra vez!?», «¡Aaay, qué dañooo!», «¡Ya no puedo más!». **A la quinta huida el juego salta al título, y la escena del espejo no se ve** (7260). La historia sigue igual, y en el hospital nadie nota la diferencia.

## Los kanji equivocados

![街売ビル](../imagenes/kanji_mal.gif)

*Justo después del perro, en los edificios. Debería poner 高層ビル, «rascacielos», y pone 街売ビル, que no quiere decir nada.*

Cada sitio carga sus propios kanji y el programa apunta en cuál está, para no cargarlos dos veces. Los edificios son el 6. Pero el autor le puso al perro también el 6 (13000). **Si después de vencer al perro se va directo a los edificios, el programa cree que ya está allí y escribe con los kanji de las tiendas.** No pasa nada más, y al ir a otro sitio se arregla.

## El disquete equivocado

Si durante el primer acto se mete otro disquete, el juego pide el bueno y luego salta a la línea 88080, que no existe (860). El BASIC no admite números tan altos y se para con un error. Alguien quiso escribir 880 y se le fue el dedo. En los demás actos está bien.

## Llamadas que no vuelven

En la pelea con el perro, «no se puede huir» regresa al menú con una llamada en vez de con un salto (13305, 13390 y 13498). Cada intento deja siete bytes gastados en la memoria. Lo hemos medido, y hacen falta miles para notarlo.

## La voz que no se oye

El fichero de voces del acto 4 trae dos, y el programa solo pide la segunda. **La primera se quedó en el disquete:**

<audio controls src="../audio/voz_sin_usar.mp3"></audio>

Hay también tres [ruidos](EL-SONIDO.html) que nadie pide.

## Dibujos que no salen

![el samurái del pasillo](../imagenes/sobra_samurai.png) ![dos manos](../imagenes/sobra_manos.png) ![dos golpes](../imagenes/sobra_golpes.png)

*El samurái de pie, con los dibujos del pasillo: allí se dice «el samurái me sigue», pero no se le ve. Dos brazos de la armadura. Y dos golpes, junto a los del tajo.* Hemos repasado todas las órdenes de copiar de esas escenas y ninguna los toca.

## Kanji de sobra

De los dibujados para cada escena, estos no salen en ningún mensaje. Dan idea de lo que se cambió:

| Escena | Dibujados y sin usar |
|---|---|
| la clase y el hospital | 久保田教師使投破片熱激痛追 |
| su cuarto | 電気力君決 |
| la hermana | 君 |
| la escuela | 雨降黒中一静義孝聞久保田 |
| el parque | 誰話 |
| las tiendas y el perro | 通家怨悲鳴聞腹使牙 |
| los edificios | 南道路子供歩怨消何弾封魔 |
| la casa | 家気破動壮剣闇帰心拒 |
| la unión | 邪悪姿正印意識体怨装甲器官時 |
| la pelea | 気使死地獄 |
| los desconocidos | 爆発 |

En la clase sobran 久保田 y 教師: *Kubota* y «profesor». Quizá el profesor iba a tener nombre. También en la escuela está Kubota sin usar.

## En la pared de la clase

Detrás de Yoshitaka hay una pintada en inglés, un insulto con todas sus letras.

## El productor, dos veces

![los créditos](../imagenes/creditos.gif)

En los créditos sale un productor, 仁井**田**, y enseguida otro nombre lo tapa: 仁井**谷**. Son los dos nombres con un kanji distinto (6510 y 6520). Puede ser una broma o una errata corregida en marcha.
