#!/usr/bin/env python3
"""Los listados, los textos y el disco, sin ejecutar el juego: solo hacen falta python3 y megaz.dsk."""
import hashlib
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import densidad  # noqa: E402
import disco as D  # noqa: E402
import flujo  # noqa: E402
import formatos as F  # noqa: E402
import plano  # noqa: E402
import programa as P  # noqa: E402
import textos as T  # noqa: E402

TEXTO = {k: {n: B.texto(b) for _, n, b in P.lineas(k)} for k in P.FICHERO}


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


class Disco(unittest.TestCase):
    def test_es_el_disco(self):
        self.assertEqual(hashlib.sha256(D.abre().b).hexdigest(), plano.SHA256)

    def test_73_ficheros_y_cuatro_partidos(self):
        f = D.abre().fichas
        self.assertEqual(len(f), 73)
        self.assertEqual([n for n, _, c, _ in f if c != list(range(c[0], c[0] + len(c)))], ["LOGO.COM", "ACT2.BAS", "HOME.PCM", "A3-5.COM"])
        self.assertEqual(max(x[3] for x in f), "1989-06-19 15:02")

    def test_ningun_fichero_estropeado(self):
        """Todos los que se cargan con BLOAD llevan su cabecera, y todos los dibujos se descomprimen hasta el final."""
        for n, largo, _, _ in D.abre().fichas:
            if not n.endswith(".BAS"):
                self.assertEqual(D.lee(n)[0], 0xFE, n)
            if n.endswith(".COM"):
                self.assertEqual(len(F.dibujo(n)) % 256, 0, n)
                self.assertLess(F.sobra(n), 100, n)

    def test_ni_un_byte_sin_explicar(self):
        d, fin = D.abre(), 0
        for a, t, tipo, que in plano.lee():
            self.assertEqual(a, fin)
            self.assertTrue(plano.vale(d, a, t, tipo, que), que)
            fin = a + t
        self.assertEqual(fin, len(d.b))


class Listado(unittest.TestCase):
    def test_el_texto_da_los_bytes(self):
        """src/*.bas, convertidos como lo haria el MSX al teclearlos, son los bytes del disco."""
        for k, f in P.FICHERO.items():
            self.assertEqual(B.programa(lee("src", k + ".bas")), B.leido(f), k)

    def test_2213_lineas(self):
        self.assertEqual([len(TEXTO[k]) for k in P.FICHERO], [43, 393, 10, 552, 257, 10, 338, 10, 350, 10, 240])

    def test_todas_las_lineas_explicadas(self):
        for k, v in TEXTO.items():
            co = P.notas(k)[2]
            self.assertEqual(set(co), set(v))
            self.assertEqual([n for n, t in co.items() if len(t) < 4 or t in ("Vuelve", "Nada", "Sigue", "Otro", "Uno")], [])

    def test_cuantas_llevan_el_comentario_de_otro_acto(self):
        n = [len(P.de_comun(k)) for k in P.ACTOS]
        self.assertEqual(sum(n) - len(P.fichero_notas("comun")[2]), 642)

    def test_el_asm_esta_al_dia(self):
        for k in TEXTO:
            asm = lee("src", k + ".asm")
            _, ru, co, _ = P.notas(k)
            for n, t in co.items():
                self.assertIn("; %s\nl%d:" % (P.llano(t), n), asm)
            for t in ru.values():
                self.assertIn("\n%s:\n" % t, asm)

    def test_ninguna_rutina_floja(self):
        for v in (*P.FICHERO, "arranque", "instala", *("musica%d" % i for i in range(1, 6))):
            bs, _ = densidad.bloques(os.path.join(RAIZ, "src", v + ".asm"))
            self.assertGreater(sum(x[3] for x in bs), 0.4 * sum(x[2] for x in bs), v)
            self.assertFalse([x for x in bs if x[2] >= 6 and x[3] * 100 // x[2] < 10], v)

    def test_los_fallos_del_programa(self):
        self.assertIn("GOTO88080", TEXTO["act1"][860])
        self.assertTrue(all("GOTO880" == TEXTO[k][860][-7:] for k in P.ACTOS[1:]))
        for n in (13305, 13390, 13498):
            self.assertRegex(TEXTO["act2"][n], r"GOSUB13(25|33)0$")
        self.assertIn("F(0)=6", TEXTO["act2"][13000])
        self.assertIn("IFF(0)=SCTHENGOTO14000", TEXTO["act2"][7180])

    def test_lo_que_no_se_pide(self):
        """La primera voz del acto 4, y tres ruidos."""
        t = "".join(x for v in TEXTO.values() for x in v.values())
        self.assertEqual(re.findall(r"_KING\([^)]*\)", "".join(TEXTO["act4"].values())), ["_KING(2)", "_KING(1,0,10)"])
        self.assertEqual(len(F.voces("LAST.PCM")), 2)
        pedidos = {int(x, 16) for x in re.findall(r"_SOUT\(&H([23][0-9A-F])", t)}
        self.assertEqual(sorted(set(range(0x21, 0x35)) - pedidos), [0x21, 0x28, 0x2A, 0x2C])      # el 2C es el mismo que el 2D

    def test_lo_que_no_se_alcanza(self):
        self.assertIn(6170, flujo.alcanza("ACT3.BAS")[1])
        self.assertIn(11105, flujo.alcanza("ACT4.BAS")[1])


class Textos(unittest.TestCase):
    def test_todos_traducidos(self):
        ts, tr = {x[3] for x in T.textos()}, T.traducciones()
        self.assertEqual(len(ts), 451)
        self.assertEqual(ts, set(tr))
        for es, en in tr.values():
            self.assertTrue(es and en)

    def test_los_kanji_repetidos_tienen_el_mismo_dibujo(self):
        """El mismo kanji en dos escenas se dibuja igual (dos puntos de diferencia, como mucho), y dos distintos, nunca."""
        g = {}
        for e, k in T.kanji().items():
            for c, v in k.items():
                g.setdefault(v, []).append(b"".join(F.letra(e + ".DAT", c)))
        self.assertGreater(sum(len(v) > 1 for v in g.values()), 60)
        for v, ds in g.items():
            for d in ds:
                self.assertLessEqual(sum(a != b for a, b in zip(d, ds[0])), 2, v)
        todos = [(d, v) for v, ds in g.items() for d in set(ds)]
        self.assertEqual(len({d for d, _ in todos}), len(todos))


class LaWeb(unittest.TestCase):
    def test_cada_linea_citada_existe(self):
        vistas = 0
        hay = {n for v in TEXTO.values() for n in v}
        for d in ("docs", os.path.join("docs", "es")):
            for f in os.listdir(os.path.join(RAIZ, d)):
                if f.endswith(".md"):
                    for g in re.findall(r"\((\d{4,5}(?:(?:, | y | and )\d{4,5})*)\)", lee(d, f)):
                        for n in re.findall(r"\d+", g):
                            vistas += 1
                            self.assertIn(int(n), hay, (f, n))
        self.assertGreater(vistas, 12)


if __name__ == "__main__":
    unittest.main()
