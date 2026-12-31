#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Megaz Monkey Do'
EDITOR = 'Monkeydo'
ANIO = 1989
REPOSITORIO = 'https://github.com/antxiko/MegazMonkeyDo-disassembly'
SHA1 = 'f0a720a0fb0219f0d40ae9cb663ee62f9e08aa8e'
TAM = 70864
CODIGO = 29908
DATOS = 40956
RUTINAS = 2089
INSTRUCCIONES = 15665
COMENTARIOS = 6426


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Megaz Monkey Do</em> es un juego de Monkeydo (1989) para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Megaz Monkey Do</em> is a 1989 Monkeydo game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Megaz Monkey Do - desensamblado comentado',
        'claim': 'Un chico ve un samur&aacute;i en mitad de clase, y nadie m&aacute;s lo ve. As&iacute; empieza una aventura de '
                 'terror de 1989 con barrios, dioses malignos y una hermana que no habla. Aqu&iacute; est&aacute; <b>la '
                 'soluci&oacute;n entera</b>, comprobada con las teclas, <b>todos los textos traducidos</b>, quince '
                 'm&uacute;sicas y las voces grabadas. Y una sorpresa: <b>casi todas las copias que circulan est&aacute;n '
                 'rotas</b> y se paran en el acto 4. Esta llega al final.',
        'ficha': ['firma <b>Monkeydo</b>',
                  'con el r&oacute;tulo de <b>Compile</b>',
                  'equipo <b>Bayoen-kun</b>',
                  '<b>1989</b>',
                  '<b>1 disquete</b>, en BASIC',
                  '<b>MSX2</b>',
                  'Volcado <b>f0a720a0...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>los datos del disquete</b> o de '
                 '<b>jugarlo con las teclas</b> en un emulador nuestro, sin tocar la memoria.'},
 'en': {'titulo': 'Megaz Monkey Do - commented disassembly',
        'claim': 'A boy sees a samurai in the middle of class, and nobody else can. So begins a 1989 horror adventure with a '
                 'quiet neighbourhood, evil gods and a sister who will not speak. Here is <b>the whole solution</b>, checked '
                 'with the keys, <b>every text translated</b>, fifteen tunes and the recorded voices. And a surprise: <b>almost '
                 'every copy in circulation is broken</b> and stops in act 4. This one reaches the end.',
        'ficha': ['signed by <b>Monkeydo</b>',
                  'with the <b>Compile</b> logo',
                  'the <b>Bayoen-kun</b> team',
                  '<b>1989</b>',
                  '<b>1 disk</b>, in BASIC',
                  '<b>MSX2</b>',
                  'Dump <b>f0a720a0...</b>'],
        'aviso': "<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>the disk's own "
                 'data</b> or from <b>playing it with the keys</b> on an emulator of ours, without touching the memory.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'what it is, the commands and the keys',
   'qu&eacute; es, las &oacute;rdenes y las teclas'),
  ('THE-WALKTHROUGH.html',
   'LA-GUIA.html',
   'The walkthrough',
   'La gu&iacute;a',
   'the four acts, command by command',
   'los cuatro actos, orden a orden'),
  ('THE-CHARACTERS.html',
   'LOS-PERSONAJES.html',
   'The characters',
   'Los personajes',
   'Yoshitaka, the samurai, Yoshimi and the others',
   'Yoshitaka, el samur&aacute;i, Yoshimi y los dem&aacute;s'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'fifteen tunes, on both chips, the voices and the noises',
   'quince m&uacute;sicas, por los dos chips, las voces y los ruidos'),
  ('THE-TEXTS.html',
   'LOS-TEXTOS.html',
   'The texts',
   'Los textos',
   'acts 1 and 2, in Japanese and translated',
   'los actos 1 y 2, en japon&eacute;s y traducidos'),
  ('MORE-TEXTS.html',
   'MAS-TEXTOS.html',
   'More texts',
   'M&aacute;s textos',
   'the library, acts 3 and 4 and the epilogue',
   'la biblioteca, los actos 3 y 4 y el ep&iacute;logo')],
 [('SECRETS-AND-BUGS.html',
   'SECRETOS-Y-FALLOS.html',
   'Secrets and bugs',
   'Secretos y fallos',
   'the hidden face, the shortcut, the wrong kanji and what was left over',
   'la cara escondida, el atajo, los kanji equivocados y lo que sobr&oacute;')],
 [('THE-DISK.html',
   'EL-DISQUETE.html',
   'The disk',
   'El disquete',
   'who made it, and why most copies are broken',
   'qui&eacute;n lo hizo, y por qu&eacute; casi todas las copias est&aacute;n rotas'),
  ('THE-PROGRAM.html',
   'EL-PROGRAMA.html',
   'The BASIC program',
   'El programa en BASIC',
   'eleven programs, block by block',
   'once programas, bloque a bloque'),
  ('UNDER-THE-HOOD.html',
   'POR-DENTRO.html',
   'Under the hood',
   'Por dentro',
   'the borrowed letters, the voices, the fades and the figures',
   'las letras prestadas, las voces, los fundidos y las cifras')]]

VIEJAS = {}

LOGOTIPO = 'logotipo.png'
