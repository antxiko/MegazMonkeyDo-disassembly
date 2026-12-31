# Under the hood

## Rebuilding the disk

The disk is not distributed. With yours in the root as `megaz.dsk` (737,280 bytes, sha1 `f0a720a0fb0219f0d40ae9cb663ee62f9e08aa8e`):

    make comprueba    # the dump's sha256
    make              # the listings, the disk put together byte for byte and the checks
    make test         # the tests (those of the game need gcc and the ROMs of a Japanese MSX2)
    make web          # the pages, with Jekyll

## Kanji written with Latin letters

In the listing, a message looks like this:

    M$="0Mは Lのことを Nえると OPなQRが いやになってくる。"

and on screen it says 僕は 妹のことを 考えると 無力な自分が いやになってくる. The game draws its own lettering, and since it does not use the Latin letters, **it put kanji in their place**. There is room for 64, so each scene brings its own in a file: M is 僕 in Yoshimi's room and 売 in the shops.

We read them one by one by looking at the drawing. To check, we looked for the ones that repeat: the same kanji in two scenes always has the same drawing, and two different kanji never do. The exceptions differ by one or two dots.

The digits are commands too: 0 clears, 1 starts a new line and 2 makes a pause.

## New commands for BASIC

The sound driver is machine code, and when it installs itself it teaches BASIC nine commands:

| | |
|---|---|
| `_SOUT`, `_MGSND`, `_PSGINT`, `_CLRSD` | play, fade out, choose the chip and silence |
| `_BIRON` | unpack a picture inside video memory |
| `_KORON` | put a scene's kanji in place |
| `_KING` | play a recorded voice |
| `_FO`, `_FI` | fade to black and back |

## The voices

The PSG cannot play recordings, only tones. **The program sets the tones to zero and moves the volume some eleven thousand times a second.** That movement is what you hear.

Each sample has four bits, 16 levels. On a single channel the levels go in jumps, so it uses two at once at different volumes and the sum is finer. Meanwhile interrupts are off: that is why everything stops.

The third number in `_KING` is a wait between samples. With 1 there are 11,700 a second; with 10, 7,900. **That is how the scream at the merging sounds deeper.**

The voices do not fit in memory alongside BASIC. They are kept underneath the BIOS, where there are 16 KB of memory nobody uses, and to play them the program takes the BIOS away for a moment.

## The fades

To fade out, it takes one from the red, green and blue of each colour seven times. Fading in cannot just add one, because it would not know where to stop: **it prepares the eight steps, keeps them in video memory and shows them backwards.**

## The sound driver

2,608 of its 3,184 instructions are the same as on another 1989 Compile disk, already explained. What is new here is the fades, the voices and the kanji.

The disk carries five copies, one per act, and **the one in act 4 is older**: it cannot use MSX-AUDIO, the Music Module chip. In that act, anyone with only that chip will hear the PSG.

## The figures

For the driver, its five copies and the boot sector:

| | |
|---|---|
| bytes | 70,864 |
| of them, code | 29,908 |
| and data, with a name | 40,956 |
| unidentified bytes | 0 |
| instructions | 15,665 |
| commented instructions | 6,426 (41.0%) |
| routines and labels | 2,089 |
| comments written by hand for this game | 182 |
| brought from the same code in other games, or from one copy to another | 6,209 |
| automatic: which BIOS routine it is | 35 |

And for the BASIC:

| | |
|---|---|
| lines | 2,213, all commented |
| with a comment written for them | 1,571 |
| with that of the same line in another act | 642 |
| Japanese texts, all translated | 451 |

## What we checked

- The disk comes out the same, byte for byte, from the listings.
- **The four acts and the ending, played with the keys** on our emulator, without touching the memory. All the moving scenes come from there.
- With the dump taken as good, the game stops in act 4.
- The five escapes, the wrong kanji and the caps lock face, by playing too.
- The tunes, noises and voices are played by the game's own code, but we asked for them one by one.
- We have not tried it on a real MSX.
