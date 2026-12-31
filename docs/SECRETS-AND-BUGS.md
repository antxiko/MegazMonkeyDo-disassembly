# Secrets and bugs

## The caps lock face

![the joke](imagenes/broma.gif)

When the dog turns up we see Yoshitaka's frightened eyes. **With caps lock on at that moment, instead of the eyes there is a comic-strip face crying its heart out.** The program checks for it on purpose (13540). It has to be turned on while the messages are showing: with it on, the menu will not let you choose.

## Running five times

In the corridor, running ends in a fall and starting over, each time with a different cry: "Uwaaaah!", "Not again!", "Oww, that huuurts!", "I've had enough!". **At the fifth attempt the game jumps to the title, and the mirror scene is never seen** (7260). The story goes on just the same, and in the hospital nobody notices.

## The wrong kanji

![街売ビル](imagenes/kanji_mal.gif)

*Right after the dog, at the tower blocks. It should say 高層ビル, "high-rise buildings", and it says 街売ビル, which means nothing.*

Each place loads its own kanji, and the program notes which one it is in so as not to load them twice. The tower blocks are number 6. But the author gave the dog number 6 as well (13000). **If you go straight to the tower blocks after beating the dog, the program thinks it is already there and writes with the kanji from the shops.** Nothing else happens, and going anywhere else fixes it.

## The wrong disk

If another disk is put in during the first act, the game asks for the right one and then jumps to line 88080, which does not exist (860). BASIC does not take numbers that high, and it stops with an error. Someone meant to type 880 and their finger slipped. The other acts have it right.

## Calls that never return

In the fight with the dog, "there's no way to escape" goes back to the menu with a call instead of a jump (13305, 13390 and 13498). Each try leaves seven bytes of memory in use. We measured it, and it would take thousands to notice.

## The voice you never hear

The voice file for act 4 holds two, and the program only asks for the second. **The first one stayed on the disk:**

<audio controls src="audio/voz_sin_usar.mp3"></audio>

There are also three [noises](THE-SOUND.html) nobody asks for.

## Pictures that never appear

![the samurai in the corridor](imagenes/sobra_samurai.png) ![two arms](imagenes/sobra_manos.png) ![two impacts](imagenes/sobra_golpes.png)

*The samurai standing, among the corridor pictures: the text there says "the samurai is coming after me", but we never see him. Two arms of the armour. And two impacts, next to those of the slash.* We went through every copy command in those scenes and none touches them.

## Leftover kanji

Of those drawn for each scene, these appear in no message. They hint at what was changed:

| Scene | Drawn and never used |
|---|---|
| classroom and hospital | 久保田教師使投破片熱激痛追 |
| his room | 電気力君決 |
| the sister | 君 |
| the school | 雨降黒中一静義孝聞久保田 |
| the park | 誰話 |
| the shops and the dog | 通家怨悲鳴聞腹使牙 |
| the buildings | 南道路子供歩怨消何弾封魔 |
| the house | 家気破動壮剣闇帰心拒 |
| the merging | 邪悪姿正印意識体怨装甲器官時 |
| the fight | 気使死地獄 |
| the strangers | 爆発 |

In the classroom, 久保田 and 教師 are left over: *Kubota* and "teacher". Perhaps the teacher was going to have a name. Kubota is unused in the school too.

## On the classroom wall

Behind Yoshitaka there is some graffiti in English, an insult spelled out in full.

## The producer, twice

![the credits](imagenes/creditos.gif)

In the credits a producer appears, 仁井**田**, and another name covers him at once: 仁井**谷**. They are the same name with one kanji changed (6510 and 6520). It may be a joke, or a misprint corrected on the fly.
