#!/usr/bin/env python3
"""EL CONTENIDO de la web de este juego: lo unico que es de este juego. Las cifras las comprueba tests/test_web.py."""

NOMBRE = 'Warrior'
EDITOR = 'ASCII'
ANIO = 1984
REPOSITORIO = 'https://github.com/antxiko/Warrior-disassembly'
SHA1 = '9b4da7636809d5690d6bd5d782ffa3cf9f4c63ec'
TAM = 16384
CODIGO = 1138
DATOS = 15246
RUTINAS = 50
INSTRUCCIONES = 549
COMENTARIOS = 225


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {'es': '<em>Warrior</em> es un juego de ASCII de 1984 para MSX. Todos los derechos sobre el juego siguen siendo de sus '
       'titulares. Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del original no se '
       'distribuye.',
 'en': '<em>Warrior</em> is a 1984 ASCII game for the MSX. All rights in the game remain with their holders. This is '
       'preservation, study and documentation work, and the image of the original is not distributed.'}

PORTADA = {'es': {'titulo': 'Warrior - desensamblado comentado',
        'claim': 'Un guerrero, un laberinto y un drag&oacute;n al fondo. Aqu&iacute; est&aacute; <b>el mapa entero, con sus '
                 '2.352 habitaciones</b>, el camino m&aacute;s corto hasta el drag&oacute;n y qu&eacute; hay en cada uno de '
                 '<b>los 160 cofres</b>.',
        'ficha': ['<b>ASCII, 1984</b>',
                  'en la pantalla, <b>1983</b>',
                  '<b>16 KB</b>',
                  '<b>MSX</b>',
                  'Volcado <b>9b4da763...</b>'],
        'aviso': '<b>Aqu&iacute; no hay capturas de otro emulador.</b> Cada imagen sale de <b>leer la ROM</b> o de '
                 '<b>ejecutarla</b> en un emulador nuestro.'},
 'en': {'titulo': 'Warrior - commented disassembly',
        'claim': 'A warrior, a maze and a dragon at the far end. Here is <b>the whole map, all 2,352 rooms of it</b>, the '
                 'shortest way to the dragon and what is in each of <b>the 160 chests</b>.',
        'ficha': ['<b>ASCII, 1984</b>', 'on screen, <b>1983</b>', '<b>16 KB</b>', '<b>MSX</b>', 'Dump <b>9b4da763...</b>'],
        'aviso': '<b>There are no screenshots from another emulator here.</b> Every picture comes from <b>reading the ROM</b> or '
                 '<b>running it</b> on an emulator of ours.'}}

PAGINAS = [[('THE-GAME.html',
   'EL-JUEGO.html',
   'The game',
   'El juego',
   'six numbers, chests and fights',
   'seis n&uacute;meros, cofres y peleas'),
  ('THE-MAP.html',
   'EL-MAPA.html',
   'The map',
   'El mapa',
   '2,352 rooms, and the way to the dragon',
   '2.352 habitaciones, y el camino al drag&oacute;n'),
  ('THE-THINGS.html',
   'LAS-COSAS.html',
   'The things',
   'Las cosas',
   'what is in the chests, translated',
   'qu&eacute; hay en los cofres, traducido'),
  ('THE-MONSTERS.html',
   'LOS-MONSTRUOS.html',
   'The monsters',
   'Los monstruos',
   'nineteen kinds and a dragon',
   'diecinueve clases y un drag&oacute;n'),
  ('THE-SOUND.html',
   'EL-SONIDO.html',
   'The sound',
   'El sonido',
   'a tune and eight effects, in MP3',
   'una m&uacute;sica y ocho ruidos, en MP3')],
 [('SECRETS.html',
   'SECRETOS.html',
   'Secrets',
   'Secretos',
   'useless money and a lucky mistake',
   'un dinero que no sirve y un error con suerte')],
 [('UNDER-THE-HOOD.html', 'POR-DENTRO.html', 'Under the hood', 'Por dentro', 'a game in BASIC', 'un juego en BASIC')]]

VIEJAS = {}

LOGOTIPO = 'rotulo.png'
