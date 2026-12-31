#!/usr/bin/env python3
"""Todos los textos en japones de los programas, como salen en la pantalla. En los mensajes, las letras latinas son kanji -cada escena carga los suyos,
tools/kanji.tsv- y las cifras 0, 1 y 2 son ordenes: borrar, cambiar de renglon y esperar un poco. El dakuten va suelto detras de su letra; aqui se junta.

    textos.py                 los imprime: programa, linea, escena de letras y texto
    textos.py comprueba       que cada uno tiene su traduccion en tools/traducciones.tsv y que ninguna sobra
"""
import functools
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402

KANA = re.compile("[ぁ-んァ-ヴ・]")
SIGNOS = str.maketrans({"♠": "！", "♥": "”", "♣": "？", "♦": "「", "○": "」", "●": "，", "「": "『", "」": "』"})      # los que estan dibujados de otra manera
# que letras hay cargadas en cada tramo de cada programa
ESCENAS = {"ACT1.BAS": [(0, "ACT1")], "ACT2.BAS": [(0, "MR-F"), (8000, "IR-F"), (10000, "SK-F"), (11000, "KO-F"), (12000, "SO-F"), (14000, "BL-F"), (15000, "SK-F")],
           "KZ.BAS": [(0, "SK-F"), (6000, "KZ-F")], "ACT3.BAS": [(0, "BL-F"), (8000, "IE-F")], "ACT4.BAS": [(0, "GT-F"), (9000, "BT-F")], "ACT5.BAS": [(0, "END-F")]}


@functools.lru_cache(None)
def kanji():
    r = {}
    with open(os.path.join(AQUI, "kanji.tsv"), encoding="utf-8") as f:
        for x in f:
            if x[0] != "#":
                n, k = x.rstrip("\n").split("\t")
                r[n[:-4]] = dict(zip((chr(0x40 + i) for i in range(64)), "0123456789" + k))
    return r


def escena(p, n):
    return [e for a, e in ESCENAS.get(p, [(0, None)]) if n >= a][-1]


def lee(t, e, mensaje=True):
    """Un mensaje, con sus kanji y sin sus ordenes."""
    if mensaje:
        t = "".join(kanji()[e].get(c, c) for c in t.replace("0", "").replace("1", "/").replace("2", ""))
        t = t.translate(SIGNOS)
    return re.sub(r"\s*(/ ?)+\s*", " / ", B.junta(t)).strip(" /")


def textos():
    """[(programa, linea, escena, texto)]"""
    r = []
    for p in B.PROGRAMAS:
        for _, n, b in B.lineas(B.leido(p))[0]:
            t = B.texto(b).strip()
            if t.startswith("DATA"):
                r += [(p, n, None, lee(x, None, False)) for x in t[4:].split(",") if KANA.search(x)]
                continue
            for x in re.findall(r'"([^"]*)(?:"|$)', t):
                if KANA.search(x) or "♠" in x:
                    e = escena(p, n)
                    r.append((p, n, e, lee(x, e)))
            i = t.rfind("'")
            if i >= 0 and '"' not in t[i:] and KANA.search(t[i:]):
                r.append((p, n, None, lee(t[i + 1:], None, False)))
    return [x for x in r if x[3] not in ("゛", "゜", "。", "、", "、。")]


def traducciones():
    """{texto: (castellano, ingles)}"""
    r = {}
    with open(os.path.join(AQUI, "traducciones.tsv"), encoding="utf-8") as f:
        for x in f.read().split("\n"):
            if x:
                j, es, en = x.split("\t")
                assert j not in r, x
                r[j] = (es, en)
    return r


def comprueba():
    ts, tr = textos(), traducciones()
    mal = ["SIN TRADUCIR: %s %d %s" % (p, n, x) for p, n, _, x in ts if x not in tr] + ["SOBRA: %s" % x for x in set(tr) - {x[3] for x in ts}]
    for x in mal:
        print("  " + x)
    print("  %d textos en japones, %d distintos, %d traducidos al castellano y al ingles" % (len(ts), len({x[3] for x in ts}), len(tr)))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    if sys.argv[1:] == ["comprueba"]:
        sys.exit(comprueba())
    for x in textos():
        print("%s\t%d\t%s\t%s" % x)
