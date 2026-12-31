#!/usr/bin/env python3
"""Los formatos del disco: dibujos comprimidos de SCREEN 5 (.COM, los de _BIRON), los kanji de cada escena (.DAT, los de _KORON), los colores (.PL y .PLL)
y las voces grabadas (.PCM, las de _KING)."""
import functools
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402

ANCHO = 256
VOLUMENES = ((0, 0), (4, 4), (7, 4), (7, 6), (8, 7), (9, 8), (10, 9), (11, 10), (12, 11), (12, 12), (13, 12), (13, 13), (14, 13), (14, 14), (15, 14), (15, 15))
CICLOS_KING = 336                                                      # lo mide sonidos.py; de una muestra a la siguiente


def descomprime(b):
    """n con el bit 7: el byte siguiente, n & 7F veces; sin el, n bytes tal cual; 0, el final."""
    o, i = bytearray(), 0
    while True:
        n = b[i]
        i += 1
        if not n:
            return bytes(o), i
        if n & 0x80:
            o += b[i:i + 1] * (n & 0x7F)
            i += 1
        else:
            o += b[i:i + n]
            i += n


@functools.lru_cache(None)
def dibujo(n):
    """Los puntos, 256 por fila."""
    d, _ = descomprime(D.lee(n)[7:])
    return bytes(x for q in d for x in (q >> 4, q & 15))


def sobra(n):
    b = D.lee(n)
    return len(b) - 7 - descomprime(b[7:])[1]


@functools.lru_cache(None)
def kanji(n):
    """El juego de una escena: 256 puntos por fila, 0 o 1. El largo de los dos primeros bytes cuenta bytes de pantalla: cuatro por cada uno de letra."""
    b = D.lee(n)[7:]
    return bytes(x >> k & 1 for x in b[2:2 + (b[0] | b[1] << 8) // 4] for k in range(7, -1, -1))


def letra(n, c):
    """El caracter c (de @ en adelante) de una escena, 8 x 16, en filas."""
    p, k = kanji(n), ord(c) - 0x40
    x, y = k % 32 * 8, k // 32 * 16
    return [p[(y + f) * ANCHO + x:(y + f) * ANCHO + x + 8].ljust(8, b"\0") for f in range(16)]


@functools.lru_cache(None)
def paleta(direccion, fichero="A2.PLL"):
    """Los 16 colores que hay en esa direccion, en RGB."""
    b = D.lee(fichero)
    a = 7 + direccion - (b[1] | b[2] << 8)
    return [tuple(v * 255 // 7 for v in (b[a + 2 * k] >> 4 & 7, b[a + 2 * k + 1] & 7, b[a + 2 * k] & 7)) for k in range(16)]


def trozo(n, x, y, an, al):
    p = dibujo(n)
    return [p[(y + f) * ANCHO + x:(y + f) * ANCHO + x + an].ljust(an, b"\0") for f in range(al)]


def voces(n):
    """[(primer byte, byte final, muestra donde empieza lo que se repite, donde acaba, muestras)] de un .PCM."""
    b = D.lee(n)[7:]
    w = lambda a: b[a] | b[a + 1] << 8  # noqa: E731
    return [(w(k), w(k + 2), w(w(k)), w(w(k) + 2), w(w(k) + 4)) for k in range(0, w(0) - 2, 2)]


def muestras(n, k):
    """Los valores de cuatro bits que toca _KING: desde la propia cabecera de la voz."""
    a, _, _, _, t = voces(n)[k]
    b = D.lee(n)[7:]
    q = [x for v in b[a:a + t // 2 + 1] for x in (v >> 4, v & 15)]
    return q[:t]
