#!/usr/bin/env python3
"""Cuanto esta comentado de cada listado. En el de codigo maquina, instruccion a instruccion; en el del BASIC, linea a linea: el comentario va en el
renglon de encima.

Uso: densidad.py <asm> [minimo de instrucciones o de lineas]
"""
import re
import sys


def bloques(ruta):
    """[(nombre, donde, cuantas, comentadas)]"""
    with open(ruta, encoding="utf-8") as f:
        ls = f.read().split("\n")
    basico = any(re.match(r"l\d+:\tdefw", x) for x in ls)
    r = [["(cabecera)", 0, 0, 0]]
    for i, x in enumerate(ls):
        m = re.match(r"^([A-Za-z_][A-Za-z_0-9]*):\s*(;.*)?$", x)
        if m and not re.match(r"l\d+_fin$", m[1]):
            r.append([m[1], 0, 0, 0])
        if basico:
            m = re.match(r"l(\d+):\tdefw", x)
            si = m and re.match(r"; \S", ls[i - 1])
        else:
            m = re.match(r"^\t(?!def|org).*;([0-9a-f]{4})(.*)$", x)
            si = m and ";" in m[2]
        if m:
            r[-1][1] = r[-1][1] or int(m[1], 10 if basico else 16)
            r[-1][2] += 1
            r[-1][3] += bool(si)
    return [b for b in r if b[2]], basico


def main():
    bs, basico = bloques(sys.argv[1])
    minimo = int(sys.argv[2]) if len(sys.argv) > 2 else 6
    n, c = sum(b[2] for b in bs), sum(b[3] for b in bs)
    flojos = [b for b in bs if b[2] >= minimo and b[3] * 100 // b[2] < 10]
    for b in flojos:
        print("  %-32s %s  %3d  %2d comentarios" % tuple(b))
    print("  ---- %d rutinas por debajo del 10 %%, de %d" % (len(flojos), len(bs)))
    print("  ---- en total: %d %s, %d comentarios, %.1f %%" % (n, "lineas de BASIC" if basico else "instrucciones", c, 100.0 * c / max(n, 1)))


if __name__ == "__main__":
    main()
