# The BASIC program

The game is written in BASIC from top to bottom. It is **eleven programs that call one another**: one per act and, between acts, a very short one (`STUP2.BAS` to `STUP5.BAS`) that changes the tunes. The 2,213 lines are explained one by one in `src/*.asm` (in Spanish), and the bare text is in `src/*.bas`.

From line 10 to 2300 the acts are **the same program copied six times**: writing, waiting, the menu, the colours and the errors. The story starts at 5000.

## What a scene looks like

    7100 GOSUB2050:CM=4:RESTORE7110:GOSUB1500:GOTO7120
    7110 DATA みる,とる,つかう,にげる
    7120 ONSCGOTO7130,7160,7190,7220

Four commands, their names and where each one leads. What has been done is noted in `F(0)` to `F(20)`. In act 2 these are the ones that count:

| Flag | What it remembers |
|---|---|
| `F(1)` | Yoshimi has spoken |
| `F(2)` | the samurai has given him the sword |
| `F(3)` | he has been to the classroom |
| `F(4)` | the dog is beaten |
| `F(5)` | the library is done |
| `F(6)` | the child in the park |
| `F(7)`, `F(8)`, `F(9)` | the lighter, the firework and the air gun |

Act 3 needs `F(2)`, `F(5)` and `F(6)` (14005).

## Not enough memory

The library did not fit in act 2, so it is another program, `KZ.BAS`. Loading it wipes the variables, and so the flags **are kept in video memory**, in a spot that is not shown (15008). On the way back they are picked up again.

## AUTOEXEC.BAS

43 lines.

| From line | |
|---|---|
| 0 | Set up |
| 100 | The Monkeydo and Compile logos, crossing |
| 500 | Centring the picture with the cursor keys |
| 1000 | Loading the sound driver and the pictures |
| 3000 | On with the game |


## ACT1.BAS

393 lines.

| From line | |
|---|---|
| 200 | Writing the messages |
| 900 | Moving the command window |
| 1500 | The menu |
| 5000 | The classroom |
| 6000 | Facing the samurai |
| 7000 | The corridor |
| 8000 | The mirror |
| 9000 | The title |
| 10000 | The hospital |


## ACT2.BAS

552 lines.

| From line | |
|---|---|
| 5000 | His room |
| 7000 | Where to go |
| 8000 | Yoshimi's door |
| 9000 | Yoshimi |
| 10000 | The school |
| 11000 | The park |
| 12000 | The shops |
| 13000 | The dog |
| 14000 | The buildings |
| 15000 | The library |


## KZ.BAS

257 lines.

| From line | |
|---|---|
| 5000 | The library, with the blank book |
| 6000 | The two strangers |
| 7000 | The bond of blood |


## ACT3.BAS

338 lines.

| From line | |
|---|---|
| 5000 | The child and the monster |
| 7000 | The three pillars |
| 8000 | Outside the house |
| 9000 | The hall |
| 11000 | The kitchen |
| 12000 | The living room |
| 13000 | The stairs |


## ACT4.BAS

350 lines.

| From line | |
|---|---|
| 5000 | The merging |
| 7000 | The door |
| 8000 | The grey-haired woman |
| 9000 | The fight |
| 11000 | The sword stuck fast |
| 12000 | The three powers |
| 13000 | The rage |
| 14000 | The end of the fight |


## ACT5.BAS

240 lines.

| From line | |
|---|---|
| 4000 | The epilogue |
| 6000 | The credits |
| 8000 | How each name is uncovered |
