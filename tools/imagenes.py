#!/usr/bin/env python3
"""Las imagenes quietas de la web, sacadas de los ficheros del disco: los sitios, las caras y el logotipo. Cada recorte es el que copia el programa.

    imagenes.py CARPETA"""
import os
import sys

from PIL import Image

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import formatos as F  # noqa: E402

A2 = "A2.PLL"
# nombre: (fichero, x, y, ancho, alto, direccion de los colores, su fichero) y la linea que lo copia
RECORTES = {
    # los sitios
    "sitio_escuela": ("A2-3.COM", 80, 88, 160, 72, 0xD6C0, A2),        # ACT2 10510
    "sitio_puerta": ("A2-3.COM", 168, 0, 64, 88, 0xD6C0, A2),          # 8510
    "sitio_parque": ("A2-3.COM", 0, 0, 88, 88, 0xD6C0, A2),            # 11510
    "sitio_tiendas": ("A2-3.COM", 88, 0, 80, 80, 0xD6C0, A2),          # 12510
    "sitio_edificios": ("A2-3.COM", 0, 88, 80, 88, 0xD6C0, A2),        # 14520
    "sitio_biblioteca": ("A2-6.COM", 64, 0, 72, 64, 0xD620, A2),       # 15510
    "sitio_casa": ("A3-4.COM", 0, 88, 80, 64, 0xD600, A2),             # ACT3 8510
    # lo que ninguna linea copia
    "sobra_samurai": ("A-6.COM", 64, 88, 80, 64, 0xD420, "A1.PL"),
    "sobra_manos": ("A4-4.COM", 160, 72, 96, 32, 0xD620, A2),
    "sobra_golpes": ("A3-1.COM", 72, 144, 108, 48, 0xD600, A2),
    # las caras
    "cara_yoshitaka": ("A2-6.COM", 0, 0, 64, 64, 0xD620, A2),          # KZ 6520
    "cara_samurai": ("A-7.COM", 72, 0, 112, 72, 0xD400, "A1.PL"),      # ACT1 8460
    "cara_osawa": ("A-1.COM", 192, 72, 48, 48, 0xD420, "A1.PL"),       # 5620
    "cara_madre": ("A-9.COM", 0, 16, 56, 88, 0xD460, "A1.PL"),         # 10530
    "cara_yoshimi": ("A2-4.COM", 64, 0, 48, 72, 0xD6E0, A2),           # ACT2 9520
    "cara_mujer": ("A2-9.COM", 176, 0, 80, 88, 0xD6C0, A2),            # 13510
    "cara_rubio": ("A2-7.COM", 104, 0, 64, 64, 0xD600, A2),            # KZ 7510
    "cara_nino": ("A3-2.COM", 64, 0, 32, 64, 0xD600, A2),              # ACT3 5550
    "cara_enemigo": ("A4-5.COM", 96, 64, 96, 56, 0xD620, A2),          # ACT4 12040
    "cara_heroe": ("A4-4.COM", 0, 0, 160, 72, 0xD620, A2),             # 9510
}


def recorte(n, x, y, an, al, col, fic, escala=2):
    pal = F.paleta(col, fic)
    im = Image.new("RGB", (an, al))
    im.putdata([pal[v] for f in F.trozo(n, x, y, an, al) for v in f])
    return im.resize((an * escala, al * escala), Image.NEAREST)


def cuarto(escala=2):
    """El cuarto a oscuras, con el delante: la linea 5510 de ACT2.BAS y los colores de la 5030."""
    im = recorte("A2-1.COM", 88, 0, 88, 80, 0xD640, A2, 1)
    fondo = Image.new("RGB", (128, 80))
    fondo.paste(im, (0, 0))
    pal = F.paleta(0xD640, A2)
    for j, f in enumerate(F.trozo("A2-1.COM", 0, 0, 88, 80)):
        for i, v in enumerate(f):
            if v:
                fondo.putpixel((40 + i, j), pal[v])
    return fondo.resize((128 * escala, 80 * escala), Image.NEAREST)


def logotipo():
    """El titulo, montado como lo hacen las lineas 9020 a 9150 de ACT1.BAS y con los colores de la 9015."""
    pal = list(F.paleta(0xD480, "A1.PL"))
    p = [[0] * 256 for _ in range(212)]
    for x, y, x2, y2, a, b in ((56, 0, 127, 47, 24, 88), (128, 0, 159, 63, 96, 88), (160, 0, 199, 95, 128, 56), (200, 0, 255, 103, 168, 48), (56, 48, 119, 55, 56, 72)):
        for j, f in enumerate(F.trozo("A-9.COM", x, y, x2 - x + 1, y2 - y + 1)):
            for i, v in enumerate(f):
                if v:
                    p[b + j][a + i] = v
    for j, f in enumerate(F.trozo("A-9.COM", 120, 48, 8, 16)):
        p[32 + j][196:204] = list(f)
    pal[0], pal[3] = (0, 0, 0), (255, 73, 0)
    im = Image.new("RGB", (256, 212))
    im.putdata([pal[v] for f in p for v in f])
    return im.crop((24, 28, 232, 156)).resize((624, 384), Image.NEAREST)


def main(c):
    os.makedirs(c, exist_ok=True)
    for n, q in RECORTES.items():
        recorte(*q).save(os.path.join(c, n + ".png"))
    cuarto().save(os.path.join(c, "sitio_cuarto.png"))
    logotipo().save(os.path.join(c, "logotipo.png"))
    print("  %d imagenes" % (len(RECORTES) + 2))


if __name__ == "__main__":
    main(sys.argv[1])
