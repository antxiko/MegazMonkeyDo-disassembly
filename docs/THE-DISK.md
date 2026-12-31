# The disk

## Who made it

It is signed by **Monkeydo**: that is the first logo, and it comes back at the end of the credits. Below it says **COMPILE ©1989**. And between the two, ばよえん君チーム, "Bayoen-kun team", with a little figure.

Almost every name in the credits is a pen name: "Three-Thousand-Yen Mongrel" (雑種 三千円), "Tatsuki Fish Hell" (たつきお魚地獄), "Compression Nakamori" (中森 圧縮), "Gentleman Adrift" (漂流紳士 国広). One of them has "false name" added (仮名).

## Most copies are broken

We compared the four dumps we know of. All carry the same 73 game files, but **in three of them the last three files are damaged**:

| File | What it is | What is wrong |
|---|---|---|
| `A5-1.COM` | the epilogue pictures | half of it is rubbish |
| `END-F.DAT` | the epilogue kanji | rubbish from the start |
| `LAST.PCM` | the act 4 voices | rubbish from the start |

We played it to see what happens: **the game stops at the beginning of act 4**, with "Bad file mode in 4020" and the BASIC cursor. The ending cannot be seen.

| Dump (sha1) | Its state |
|---|---|
| `60e21103...` | damaged; it is the one taken as good |
| `35c48ad5...` | just as damaged, with six more broken files in acts 3 and 4. Its start-up was changed in 1990 |
| `3bb92e23...` | just as damaged; it goes round as the second disk of *Disc Station Special 3*. In 1992 a question in English was added to its start-up |
| **`f0a720a0...`** | **whole**. It is the one we use here |

The good one goes round **under another name**, as a variant of that second disk of *Disc Station Special 3*, but inside it is the game: the same files with the same dates, May and June 1989, and the original start-up.

There is another sign that it is the oldest: four of its files are split into pieces, as happens when files are deleted and written again while working. In the others they all run in one piece, which is what copying file by file leaves behind. The ending must have been damaged in that copy.

We have not seen any original of the second disk of *Disc Station Special 3*, so we do not know whether the game came out there.

## What is inside

| | |
|---|---|
| BASIC programs | 11, with 2,213 lines |
| Pictures | 34 compressed screens |
| Lettering | 12 sets of kanji, one per scene |
| Sound | 5 versions of the driver, with their tunes |
| Voices | 8 files |
| Colours | 2 files |

The last touch is from 19 June 1989, at three in the afternoon. Behind the files, in the space left over, there are bits of earlier versions of the directory: on 10 June the second act was a different size, the logo file was a third as big, and there were pictures with names that are gone, such as `A2-10.COM`.
