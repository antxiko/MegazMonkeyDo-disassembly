#!/usr/bin/env python3
"""Comprueba src/datos.txt: que hay en cada tramo del disco, sin dejar un byte ni pisarse, y que cada tramo es lo que dice.

    plano.py            lo comprueba
    plano.py escribe    lo escribe, siguiendo la FAT
    plano.py monta DIR  mete en el disco lo reensamblado (DIR/*.bin) y mira que sale byte a byte"""
import hashlib
import os
import re
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402

SHA256 = "6961ba63b7ab930c697a07d8210664cd1431eae17dae1a3fdd58ffb467149a30"
S = 512
DATOS_TXT = os.path.join(RAIZ, "src", "datos.txt")
BASIC = ("AUTOEXEC", "ACT1", "STUP2", "ACT2", "KZ", "STUP3", "ACT3", "STUP4", "ACT4", "STUP5", "ACT5")
VOZ = {"KYOUSITU": "el grito y los cristales de la clase", "KNOCK": "llamar a la puerta", "DOG": "el ladrido", "BAKUHATU": "la explosion", "KIETYAE": "el grito del ninio",
       "MOSURA": "los demonios de la calle", "HOME": "los demonios y el armario de la casa", "LAST": "los gritos del acto 4"}


def descomprime(b):
    import formatos
    return formatos.descomprime(b)


def piezas(n, b):
    """[(cuantos, tipo, que)] de un fichero, de principio a fin."""
    k, e = n.split(".")
    if e == "BAS":
        return [(len(b), "programa", "%s: src/%s.asm" % (n, k.lower()))]
    if e == "OBJ":
        return [(7, "cabecera", "%s: de 9700 en adelante, y se ejecuta en 9700" % n), (256, "programa", "%s: el instalador, src/instala.asm" % n),
                (len(b) - 263, "programa", "%s: el motor y las musicas, src/musica%s.asm" % (n, k[-1]))]
    c = (7, "cabecera", "%s: la de BLOAD, a la direccion %02X%02X" % (n, b[2], b[1]))
    if e == "COM":
        t = descomprime(b[7:])[1]
        r = [c, (t, "dibujo", "%s, comprimido" % n)]
        return r + ([(len(b) - 7 - t, "sobra", "%s: detras del 0 que acaba el dibujo; no se mira" % n)] if len(b) > 7 + t else [])
    if e == "DAT":
        return [c, (2, "largo", "%s: cuantos bytes de pantalla ocupan sus letras" % n), (len(b) - 9, "letras", "%s: cifras y kanji de una escena" % n)]
    if e == "PCM":
        return [c, (len(b) - 7, "voz", "%s: %s" % (n, VOZ[k]))]
    return [c, (len(b) - 7, "colores", "%s: %d juegos de 16 colores" % (n, (len(b) - 7) // 32))]


def tramos(d):
    """[(sitio, cuantos, tipo, que)] del disco entero."""
    r = [(0, S, "programa", "el sector de arranque, src/arranque.asm"), (S, 3 * S, "fat", "la FAT"), (4 * S, 3 * S, "fat", "la segunda FAT, igual"), (7 * S, 7 * S, "lista", "los 73 ficheros, con sus fechas")]
    usados = {}
    for n, largo, cadena, _ in d.fichas:
        b, i = d.lee(n), 0
        for t, tipo, que in piezas(n, b) + ([(len(cadena) * D.TROZO - largo, "detras", "%s: del final del fichero al del trozo" % n)] if largo % D.TROZO else []):
            while t:
                c, o = cadena[i // D.TROZO], i % D.TROZO
                m = min(t, D.TROZO - o)
                usados.setdefault(D.DATOS + (c - 2) * D.TROZO + o, (m, tipo, que))
                t, i = t - m, i + m
    a = D.DATOS
    while a < len(d.b):
        if a in usados:
            t, tipo, que = usados[a]
        else:
            t, tipo, que = min([x for x in usados if x > a] + [len(d.b)]) - a, "libre", "sin usar"
        if r[-1][2:] == (tipo, que) and r[-1][0] + r[-1][1] == a:
            r[-1] = (r[-1][0], r[-1][1] + t, tipo, que)
        else:
            r.append((a, t, tipo, que))
        a += t
    return r


def lee():
    o = []
    with open(DATOS_TXT, encoding="utf-8") as f:
        for x in f:
            q = re.match(r"\s*(\d+)\+([0-9A-F]{3})\s+(\d+)\s+(\w+)\s+(.*)", x)
            if q:
                o.append((int(q[1]) * S + int(q[2], 16), int(q[3]), q[4], q[5]))
    return o


def vale(d, a, t, tipo, que):
    b = d.b[a:a + t]
    if tipo == "fat":
        return a == S or b == d.b[S:4 * S]
    if tipo == "lista":
        return len(d.fichas) == 73 and not d.borrados
    if tipo == "libre":
        return len(set(b)) == 1
    return True


def escribe():
    d = D.abre()
    with open(DATOS_TXT, "w", encoding="utf-8", newline="\n") as f:
        f.write("# Que hay en cada byte del disco: sector+desplazamiento, cuantos bytes, de que clase y que es. Lo escribe tools/plano.py siguiendo la FAT;\n"
                "# cuatro ficheros -LOGO.COM, ACT2.BAS, HOME.PCM y A3-5.COM- estan partidos en trozos que no van seguidos.\n")
        for a, t, tipo, que in tramos(d):
            f.write("%4d+%03X %7d  %-9s %s\n" % (a // S, a % S, t, tipo, que))


def main():
    d = D.abre()
    if hashlib.sha256(d.b).hexdigest() != SHA256:
        print("  no es el disco de este taller")
        return 1
    fin, mal, n, ls = 0, 0, {}, lee()
    for a, t, tipo, que in ls:
        mal += a != fin or not vale(d, a, t, tipo, que)
        fin = a + t
        n[tipo] = n.get(tipo, 0) + t
    mal += fin != len(d.b) or ls != tramos(d)
    for x in sorted(n.items(), key=lambda q: -q[1]):
        print("    %-10s %7d" % x)
    print("  el disco: %d bytes en %d tramos; %s" % (fin, len(ls), "ni un byte sin explicar" if not mal else "%d fallos" % mal))
    return 1 if mal else 0


def monta(c):
    d = D.abre()
    o, k = bytearray(d.b), 0

    def bin_(n):
        with open(os.path.join(c, n + ".bin"), "rb") as f:
            return f.read()
    o[:S] = bin_("arranque")
    for n, largo, cadena, _ in d.fichas:
        q, e = n.split(".")
        if e not in ("BAS", "OBJ"):
            continue
        b = bin_(q.lower()) if e == "BAS" else d.lee(n)[:7] + bin_("instala") + bin_("musica" + q[-1])
        assert len(b) == largo, n
        k += largo
        for i, x in enumerate(cadena):
            y = b[i * D.TROZO:(i + 1) * D.TROZO]
            p = D.DATOS + (x - 2) * D.TROZO
            o[p:p + len(y)] = bytes(len(y))
            o[p:p + len(y)] = y
    ig = bytes(o) == d.b and hashlib.sha256(o).hexdigest() == SHA256
    print("  megaz.dsk: %d bytes, de ellos %d reensamblados y el resto copiado; %s" % (len(o), k + S, "igual que el original" if ig else "DISTINTO"))
    return 0 if ig else 1


if __name__ == "__main__":
    if sys.argv[1:2] == ["monta"]:
        sys.exit(monta(sys.argv[2]))
    if sys.argv[1:2] == ["escribe"]:
        escribe()
    sys.exit(main())
