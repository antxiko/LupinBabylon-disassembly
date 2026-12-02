#!/usr/bin/env python3
"""EL CONTENIDO de la web de este cartucho: lo unico que es de este juego.

jekyll.py y make_web.py son la maquinaria y no llevan dentro el nombre de ningun juego: lo leen de aqui.

Las cifras estan medidas sobre este cartucho: CODIGO y DATOS son los bloques del trazado (work/pNN.trace.json,
que suman los 131.072 bytes; tools/presupuesto.py comprueba que cada byte de datos esta explicado), RUTINAS las
etiquetas de codigo de los 16 listados (sin las DATA_), INSTRUCCIONES y COMENTARIOS los de los cuatro bancos de
codigo (0-3). tests/test_web.py las vuelve a medir.
"""

NOMBRE = "Lupin III - Babylon no Ougon Densetsu"
EMPRESA = "Toho"
ANIO = 1988
REPOSITORIO = "https://github.com/antxiko/LupinBabylon-disassembly"

CODIGO = 15176
DATOS = 115896
RUTINAS = 732
INSTRUCCIONES = 6760
COMENTARIOS = 3725


def densidad(idioma):
    """El porcentaje comentado, con la coma o el punto de cada idioma."""
    d = "%.1f" % (100.0 * COMENTARIOS / INSTRUCCIONES)
    return d.replace(".", ",") if idioma == "es" else d


PIE_LEGAL = {
    "es": "<em>Lupin III - Babylon no Ougon Densetsu</em> (ルパン三世 バビロンの黄金伝説, &laquo;La leyenda del oro "
          "de Babilonia&raquo;) lo public&oacute; Toho para MSX2 en 1988: un MegaROM de 128 KB. Lupin III es de Monkey "
          "Punch; la pel&iacute;cula, de TMS y Toho. Todos los derechos sobre el juego siguen siendo de sus titulares. "
          "Este trabajo es de preservaci&oacute;n, estudio y documentaci&oacute;n, y la imagen del cartucho no se "
          "distribuye.",
    "en": "<em>Lupin III - Babylon no Ougon Densetsu</em> (ルパン三世 バビロンの黄金伝説, &ldquo;The Legend of the "
          "Gold of Babylon&rdquo;) was published by Toho for the MSX2 in 1988: a 128 KB MegaROM. Lupin III belongs to "
          "Monkey Punch; the film, to TMS and Toho. All rights in the game remain with their holders. This is "
          "preservation, study and documentation work, and the cartridge image is not distributed.",
}

PORTADA = {
    "es": dict(
        titulo="Lupin III - Babylon no Ougon Densetsu - desensamblado comentado",
        claim="Una mujer venida de Babilonia con el cometa Halley le pide a Lupin las siete Rosetas: siete fases por "
              "la ciudad, el desierto, las cuevas, las ruinas de Babilonia y de vuelta a Nueva York, con la familia "
              "mafiosa Maruchiano detr&aacute;s. Las fases dibujadas "
              "habitaci&oacute;n a habitaci&oacute;n desde la ROM, los enemigos jugados en GIF con nuestro emulador, "
              "las 14 m&uacute;sicas id&eacute;nticas a openMSX cuadro a cuadro, todos los textos traducidos y los "
              "secretos: la clave <b>SETDMODE</b> de la pausa (vidas sin fin), la fase que se elige con el teclado "
              "al continuar, la ruleta y los dos juegos de premio, y lo que se qued&oacute; dentro sin usar.",
        ficha=["Toho Cinefile-Soft Library - <b>(c) Monkey Punch, TMS, Toho</b>",
               "MegaROM de <b>128 KB</b> (mapper ASCII de 8 KB)", "<b>MSX2</b>", "Volcado <b>c4a919f3...</b> [FERPECT]"],
        aviso="<b>Aqu&iacute; no hay capturas del juego.</b> Las im&aacute;genes y los GIF son el cartucho "
              "<b>ejecutado por un emulador propio</b> (<code>tools/lupin.py</code>) o dibujado desde la ROM con los "
              "formatos descifrados (<code>tools/formatos.py</code>); la habitaci&oacute;n de salida y Lupin son "
              "byte a byte la VRAM del juego y la m&uacute;sica es la de su motor, cotejada con openMSX (ver Por "
              "dentro).",
    ),
    "en": dict(
        titulo="Lupin III - Babylon no Ougon Densetsu - commented disassembly",
        claim="A woman from Babylon who came with Halley's comet asks Lupin for the seven Rosetta stones: seven stages "
              "through the city, the desert, the caves, the ruins of Babylon and back to New York, with the Maruchiano "
              "mafia family on his heels. The stages drawn room by "
              "room from the ROM, the enemies played in GIF with our own emulator, the 14 songs identical to openMSX "
              "frame by frame, every text translated and the secrets: the <b>SETDMODE</b> pause code (endless "
              "lives), the stage you pick on the keyboard when continuing, the roulette and the two bonus games, and "
              "what was left inside unused.",
        ficha=["Toho Cinefile-Soft Library - <b>(c) Monkey Punch, TMS, Toho</b>",
               "<b>128 KB</b> MegaROM (8 KB ASCII mapper)", "<b>MSX2</b>", "Dump <b>c4a919f3...</b> [FERPECT]"],
        aviso="<b>There are no screenshots of the game here.</b> The pictures and GIFs are the cartridge <b>run by "
              "our own emulator</b> (<code>tools/lupin.py</code>) or drawn from the ROM with the decoded formats "
              "(<code>tools/formatos.py</code>); the first room and Lupin are byte for byte the game's VRAM and the "
              "music is its engine's, checked against openMSX (see Under the hood).",
    ),
}

# Los tres bloques: el juego | curiosidades | por dentro.
PAGINAS = [
    [("THE-GAME.html", "EL-JUEGO.html", "The game", "El juego",
      "the story, the controls, the marker, the gum, the money, the roulette and the cell",
      "la historia, los mandos, el marcador, el chicle, el dinero, la ruleta y la celda"),
     ("THE-MAP.html", "EL-MAPA.html", "The map", "El mapa",
      "the 7 stages room by room, with their enemies and treasures, and the maze of stage 7",
      "las 7 fases habitaci&oacute;n a habitaci&oacute;n, con sus enemigos y tesoros, y el laberinto de la 7"),
     ("THE-ENEMIES.html", "LOS-ENEMIGOS.html", "Characters and enemies", "Personajes y enemigos",
      "the 24 kinds of enemy and what each one does, played in GIF",
      "los 24 tipos de enemigo y lo que hace cada uno, jugados en GIF"),
     ("THE-TEXTS.html", "LOS-TEXTOS.html", "The texts", "Los textos",
      "every text in the ROM: the woman from Babylon, stage by stage, translated",
      "todos los textos de la ROM: la mujer de Babilonia, fase a fase, traducidos"),
     ("THE-MUSIC.html", "LA-MUSICA.html", "The music", "La m&uacute;sica",
      "the 14 songs from its own engine, identical to openMSX",
      "las 14 m&uacute;sicas de su propio motor, id&eacute;nticas a openMSX"),
     ("THE-GRAPHICS.html", "LOS-GRAFICOS.html", "The graphics", "Los gr&aacute;ficos",
      "every graphic in the ROM: the pictures, the sprites, the tiles, the letters, and who draws them",
      "todos los gr&aacute;ficos de la ROM: las im&aacute;genes, los sprites, las losetas, las letras, y qui&eacute;n los pinta")],
    [("SECRETS.html", "SECRETOS.html", "Secrets", "Secretos",
      "the SETDMODE code, choosing the stage, a test mode nobody switches on, unused enemies and songs",
      "la clave SETDMODE, elegir la fase, un modo de pruebas que nadie enciende, enemigos y m&uacute;sicas sin usar"),
     ("CURIOSITIES.html", "CURIOSIDADES.html", "Curiosities", "Curiosidades",
      "the bugs (a typo, tables read from the BIOS, a leftover frame), leftovers of an older version",
      "los fallos (una errata, tablas le&iacute;das de la BIOS, un cuadro de m&aacute;s), restos de una versi&oacute;n anterior")],
    [("UNDER-THE-HOOD.html", "POR-DENTRO.html", "Under the hood", "Por dentro",
      "rebuilding the ROM, the mapper, the three turns, the formats, the tools",
      "rehacer la ROM, el mapper, los tres turnos, los formatos, las herramientas")],
]

VIEJAS = {}

LOGOTIPO = "logotipo.png"
