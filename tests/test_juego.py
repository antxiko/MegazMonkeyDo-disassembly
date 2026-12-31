#!/usr/bin/env python3
"""El juego ejecutado con las teclas y comparado con lo que dice el listado. Necesita PIL, numpy, gcc y las ROM de un MSX2 japones: si faltan, falla."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import formatos as F  # noqa: E402
import partida as P  # noqa: E402

ACT2 = len(P.ACTO1)
PASILLO, TRAS_PERRO = 11, 66


def setUpModule():
    """Una partida entera, guardando donde hace falta volver."""
    global p, g, avisos, fin
    p, g, avisos = P.Partida(), {}, {}
    for i, k in enumerate(P.SOLUCION):
        if i in (0, PASILLO, TRAS_PERRO, ACT2 + 2):
            g[i] = p.m.guarda()
        if p.m.programa() == "ACT2.BAS":
            avisos[i] = [p.f(x) for x in range(10)]
        if i == len(P.SOLUCION) - 1:
            break
        p.elige(k)
    g["ultima"] = p.m.guarda()
    p.aprieta(P.SOLUCION[-1])
    p.m.linea("ACT5.BAS", 6600, tope=90000)
    fin = p.m.programa(), p.m.puntos(112, 3 * 256 + 88, 32, 32)


def vuelve(i):
    p.m.repon(g[i])
    p.donde = P.MENU


class Partida(unittest.TestCase):
    def test_126_ordenes_hasta_fin(self):
        self.assertEqual(len(P.SOLUCION), 126)
        self.assertEqual(fin[0], "ACT5.BAS")
        self.assertEqual(fin[1], b"".join(F.trozo("LOGO.COM", 136, 0, 32, 32)))       # el kanji de «fin»

    def test_los_avisos_del_acto_2(self):
        """Acaba con los nueve puestos, tambien despues de pasar por el otro programa."""
        self.assertEqual(avisos[max(avisos)][1:], [1] * 9)

    def test_huir_cinco_veces_salta_el_espejo(self):
        vuelve(PASILLO)
        for n in (4, 3, 2, 1):
            p.elige(4)
            self.assertEqual(p.m.valor("HP"), n)
        p.aprieta(4)
        self.assertEqual(p.m.linea("ACT1.BAS", 8000, 9000, tope=60000), 9000)

    def test_los_kanji_equivocados(self):
        """Del perro a los edificios: se quedan los de las tiendas."""
        kanji = lambda n: F.kanji(n)[:256 * 16]                       # noqa: E731
        vuelve(TRAS_PERRO)
        p.elige(P.EDIFICIOS)
        self.assertEqual(p.m.linea(None, P.MENU), P.MENU)
        tiene = bytes(x and 1 for x in p.m.puntos(0, 0, 256, 16))
        self.assertEqual(tiene, kanji("SO-F.DAT"))
        self.assertNotEqual(tiene, kanji("BL-F.DAT"))

    def test_menus(self):
        vuelve(0)
        self.assertEqual(p.menu(), ["みる", "ねる", "はなす", "たたく"])


class Dibujos(unittest.TestCase):
    def test_los_dibujos_y_las_letras_son_como_los_sacamos(self):
        vuelve(0)
        for pag, f in ((1, "A-1.COM"), (2, "A-2.COM")):
            d = F.dibujo(f)
            self.assertEqual(p.m.puntos(0, 256 * pag, 256, len(d) // 256), d, f)
        k = F.kanji("ACT1.DAT")
        self.assertEqual(bytes(x and 1 for x in p.m.puntos(0, 0, 256, 16)), k[:256 * 16])

    def test_los_colores(self):
        vuelve(0)
        self.assertEqual(p.m.paleta(), F.paleta(0xD400, "A1.PL"))


if __name__ == "__main__":
    unittest.main()
