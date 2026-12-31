# Megaz Monkey Do - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Megaz Monkey Do** (Monkeydo, 1989, con el rótulo de Compile) for the MSX, an MSX2 disk with 2,213 lines of BASIC and 70,864 bytes of sound driver and music.

- **100 %** of the binary explained: 29,908 bytes of code and 40,956 of named data; not one byte unassigned.
- **41.0 %** of the instructions commented, 2,089 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- All **2,213 lines of BASIC** in the eleven programs, explained one by one in `src/` (in Spanish).
- The whole adventure, command by command and played: [THE WALKTHROUGH](docs/THE-WALKTHROUGH.md).
- Almost every copy in circulation is broken and stops in act 4: [THE DISK](docs/THE-DISK.md).
- Fifteen tunes on the PSG and on MSX-MUSIC, eleven recorded voices and the noises: [THE SOUND](docs/THE-SOUND.md).
- The 451 texts, from Japanese into Spanish and English: [THE TEXTS](docs/THE-TEXTS.md) and [MORE TEXTS](docs/MORE-TEXTS.md).
- The hidden face, the voice nobody asks for and the wrong kanji: [SECRETS AND BUGS](docs/SECRETS-AND-BUGS.md).

The site: <https://antxiko.github.io/MegazMonkeyDo-disassembly/>
(in Spanish: <https://antxiko.github.io/MegazMonkeyDo-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `megaz.dsk` (sha1 `f0a720a0...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
