#!/usr/bin/env python3
"""Los once programas en BASIC. Lo que hace cada linea sale de src/*.notes, y los textos traducidos, de tools/traducciones.tsv.

    programa.py extrae       saca del disco los trozos que tienen listado, a work/partes
    programa.py genera       escribe src/*.bas (solo el texto) y src/*.asm (cada linea con sus bytes, orden a orden, y lo que hace)
    programa.py comprueba    que el texto vuelve a dar los bytes del disco, que no hay linea, rutina ni variable sin explicar y que cada salto cae
                             en una linea que existe
"""
import os
import re
import sys
import unicodedata

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import basic as B  # noqa: E402
import disco as D  # noqa: E402
import flujo as F  # noqa: E402
import textos as T  # noqa: E402

FICHERO = {"autoexec": "AUTOEXEC.BAS", "act1": "ACT1.BAS", "stup2": "STUP2.BAS", "act2": "ACT2.BAS", "kz": "KZ.BAS", "stup3": "STUP3.BAS", "act3": "ACT3.BAS",
           "stup4": "STUP4.BAS", "act4": "ACT4.BAS", "stup5": "STUP5.BAS", "act5": "ACT5.BAS"}
QUE = {"autoexec": "los rotulos", "act1": "la clase, el samurai y el hospital", "stup2": "las musicas del acto 2", "act2": "la casa, la escuela, el parque y las tiendas",
       "kz": "la biblioteca", "stup3": "las musicas del acto 3", "act3": "los edificios y la casa", "stup4": "las musicas del acto 4", "act4": "la pelea",
       "stup5": "las musicas del epilogo", "act5": "el epilogo y los creditos"}
ACTOS = ("act1", "act2", "kz", "act3", "act4", "act5")                 # los que llevan el mismo programa de la linea 10 a la 2300
SRC = os.path.join(RAIZ, "src")


def lineas(k):
    """[(direccion, numero, bytes)]"""
    return B.lineas(B.leido(FICHERO[k]))[0]


def fichero_notas(k):
    """(bloques, rutinas, comentarios, variables) de un solo fichero"""
    b, r, c, v = {}, {}, {}, {}
    with open(os.path.join(SRC, k + ".notes"), encoding="utf-8") as f:
        for x in f.read().split("\n"):
            if not x or x[0] == "#":
                continue
            q, a, t = x.split(" ", 2)
            d, k = {"B": (b, 0), "R": (r, 0), "C": (c, 0), "V": (v, 1)}[q]
            a = a if k else int(a)
            assert a not in d, "dos veces: " + x
            d[a] = t
    return b, r, c, v


def notas(k):
    """Las del programa y, en los actos, las de comun.notes para lo que no cambia."""
    r = fichero_notas(k)
    if k in ACTOS:
        hay, vs = {n for _, n, _ in lineas(k)}, set(variables(k))
        for i, (mia, comun) in enumerate(zip(r, fichero_notas("comun"))):
            mia.update({n: t for n, t in comun.items() if n not in mia and n in (vs if i == 3 else hay)})
    return r


def de_comun(k):
    """Las lineas de un acto que llevan la nota de comun.notes."""
    return sorted(set(notas(k)[2]) - set(fichero_notas(k)[2]))


def variables(k):
    e, x = F.variables(FICHERO[k])
    return sorted(set(e) | set(x))


def llano(s):
    for a, b in (("ñ", "ni"), ("«", '"'), ("»", '"'), ("¡", ""), ("¿", "")):
        s = s.replace(a, b)
    o = ""
    for c in s:                                                        # los acentos fuera; el japones se queda como esta
        o += c if ord(c) > 0x2E7F else "".join(x for x in unicodedata.normalize("NFD", c) if not unicodedata.combining(x))
    return o


def extrae():
    d = D.abre()
    os.makedirs(os.path.join(RAIZ, "work", "partes"), exist_ok=True)
    m = [d.lee("BASAM%d.OBJ" % i) for i in range(1, 6)]
    assert len({x[7:0x107] for x in m}) == 1                           # el instalador es el mismo en los cinco
    for n, b in [(k, d.lee(f)) for k, f in FICHERO.items()] + [("arranque", d.b[:512]), ("instala", m[0][7:0x107])] + [("musica%d" % (i + 1), x[0x107:]) for i, x in enumerate(m)]:
        with open(os.path.join(RAIZ, "work", "partes", n + ".bin"), "wb") as f:
            f.write(b)


def genera(k):
    bl, ru, co, va = notas(k)
    ls = lineas(k)
    with open(os.path.join(SRC, k + ".bas"), "w", encoding="utf-8", newline="\n") as f:
        f.write(B.listado(FICHERO[k]))
    tr, ts = T.traducciones(), {}
    for p, n, _, t in T.textos():
        if p == FICHERO[k]:
            ts.setdefault(n, []).append(t)
    no = F.alcanza(FICHERO[k])[1]
    o = ["; MEGAZ MONKEY DO - MSX2 (MONKEYDO, COMPILE, 1989) - %s: %s, %d lineas" % (FICHERO[k], QUE[k], len(ls)),
         "; El mismo programa, solo en texto: src/%s.bas. Generado por tools/programa.py con las notas de src/%s.notes" % (k, k), ";",
         "; Cada linea: lo que hace; donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0. Los textos, traducidos detras.",
         "; Los nombres de sitios y rutinas son nuestros: el BASIC solo conoce los numeros de linea.", ";",
         "; LAS VARIABLES (el BASIC solo mira las dos primeras letras)"]
    o += [";   %-5s %s" % (v, llano(va[v])) for v in variables(k)]
    o += ["", "\torg 0%04xh" % (B.INICIO - 1), "\tdefb 0ffh\t\t;8000   la marca de programa guardado; en la memoria no se queda"]
    for a, n, b in ls:
        if n in bl:
            o += ["", "", "; ===== %s =====" % llano(bl[n])]
        if n in ru:
            o += ["", "%s:" % ru[n]]
        o += ["; %s" % llano(co[n]), "l%d:\tdefw l%d_fin,%d\t\t;%04x   %d%s" % (n, n, n, a, n, "   (nadie salta aqui)" if n in no else "")]
        for i, z, t in B.ordenes(b):
            for j in range(i, z, 24):
                o.append("\tdefb %s\t;%04x%s" % (",".join("0%02xh" % x for x in b[j:min(z, j + 24)]), a + 4 + j, "   " + t if j == i else ""))
        o += ["\tdefb 000h", "l%d_fin:" % n]
        o += [";     %s" % llano(tr[t][0]) for t in ts.get(n, []) if len(t) > 2]
    o += ["", "; No hay mas lineas", "\tdefw 00000h\t\t;%04x" % (ls[-1][0] + 5 + len(ls[-1][2]))]
    with open(os.path.join(SRC, k + ".asm"), "w", encoding="utf-8", newline="\n") as f:
        f.write("\n".join(o) + "\n")
    print("  src/%s.bas: %d lineas; src/%s.asm: %d renglones" % (k, len(ls), k, len(o)))


def comprueba(k):
    bl, ru, co, va = notas(k)
    ls = lineas(k)
    hay, mal = {n for _, n, _ in ls}, []
    with open(os.path.join(SRC, k + ".bas"), encoding="utf-8") as f:
        if B.programa(f.read()) != B.leido(FICHERO[k]):
            mal.append("el .bas no da los bytes del disco")
    s = [(n, q, d) for _, n, b in ls for q, d in F.destinos(b)]
    llamadas = {d for _, q, d in s if q == "GOSUB"}
    mal += ["linea %d sin explicar" % n for n in sorted(hay - set(co))]
    mal += ["nota de una linea que no existe: %d" % n for n in sorted((set(co) | set(bl) | set(ru)) - hay)]
    mal += ["la %d salta a la %d, que no existe" % (n, d) for n, _, d in s if d not in hay and (k, n, d) != ("act1", 860, 8808)]      # ese fallo es del juego
    # las rutinas de verdad se llaman con un GOSUB suelto; los de ON ... GOSUB son las opciones de cada escena
    sueltas = {d for _, n, b in ls if "ON" not in [t for t, _ in F.piezas(b)] for q, d in F.destinos(b) if q == "GOSUB"}
    mal += ["rutina %d sin nombre" % n for n in sorted(sueltas - set(ru))]
    if k in ACTOS:                                                     # comun.notes solo vale donde la linea dice lo mismo
        llana = lambda b: re.sub(r" |&HD[3-6]", "", B.texto(b))        # noqa: E731
        de = {}
        for a in ACTOS:
            if a != k:
                suyas = set(de_comun(a))
                de.update({n: llana(b) for _, n, b in lineas(a) if n in suyas})
        mias = set(de_comun(k))
        mal += ["la %d no dice lo mismo que en los otros actos" % n for _, n, b in ls if n in mias and n in de and llana(b) != de[n]]
    vs = set(variables(k))
    mal += ["variable %s sin explicar" % v for v in sorted(vs - set(va))] + ["variable %s que no se usa" % v for v in sorted(set(va) - vs)]
    print("  %s: %d lineas, %d explicadas una a una; %d ordenes; %d saltos, todos a lineas que existen%s" % (FICHERO[k], len(hay), len(hay & set(co)), sum(len(B.ordenes(b)) for _, _, b in ls), len(s), " menos el de la 860" if k == "act1" else ""))
    print("     %d rutinas, %d sitios con nombre, %d variables, todas explicadas" % (len(sueltas), len(ru), len(vs)))
    for m in mal:
        print("  MAL: " + m)
    return 1 if mal else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    if sys.argv[1] == "extrae":
        extrae()
    else:
        sys.exit(max([{"genera": genera, "comprueba": comprueba}[sys.argv[1]](k) or 0 for k in FICHERO]))
