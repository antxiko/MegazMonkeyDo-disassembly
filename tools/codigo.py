#!/usr/bin/env python3
"""Lo que no es BASIC ni dibujo: el sector de arranque; de los cinco BASAMn.OBJ, el instalador y el motor de sonido
con sus musicas.

    codigo.py traza        separa codigo y datos (tools/z80trace.py)
    codigo.py genera       escribe src/*.asm con las notas de src/*.notes (tools/mkasm.py)
    codigo.py comprueba    que ningun dato sale como codigo, que ninguna entrada cae en datos, que cada nota esta en su sitio y que no hay un byte
                           sin explicar: o es codigo que el trazador alcanza, o esta en un rango de datos con nombre
"""
import json
import os
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
MODULOS = {"arranque": (0xC000, "el sector 0, el arranque de un disco formateado"),
           "instala": (0x9700, "BASAM1.OBJ: el instalador del sonido, igual en los cinco"),
           "musica1": (0x4000, "BASAM1.OBJ: las ordenes nuevas del BASIC, el motor de sonido y las musicas del titulo y del acto 1"),
           "musica2": (0x4000, "BASAM2.OBJ: lo mismo, con las musicas del acto 2"),
           "musica3": (0x4000, "BASAM3.OBJ: lo mismo, con las musicas del acto 4"),
           "musica4": (0x4000, "BASAM4.OBJ: lo mismo, con las musicas del acto 5"),
           "musica5": (0x4000, "BASAM5.OBJ: lo mismo, con las musicas del acto 3")}


def ruta(*r):
    return os.path.join(*r)


def lanza(guion, *a, calla=None):
    s = subprocess.run([sys.executable, os.path.join(AQUI, guion), *a], cwd=RAIZ, capture_output=True, text=True, encoding="utf-8")
    if s.returncode:
        print(s.stdout + s.stderr)
        sys.exit(1)
    return s.stdout


def traza():
    for m, (org, _) in MODULOS.items():
        s = lanza("z80trace.py", ruta("work", "partes", m + ".bin"), hex(org), ruta("src", m + ".entries"), ruta("work", m), ruta("src", m + ".nocode"))
        with open(os.path.join(RAIZ, "work", m + ".traza.txt"), "w", encoding="utf-8") as f:
            f.write(s)


def genera():
    for m, (org, que) in MODULOS.items():
        print("  " + lanza("mkasm.py", ruta("work", "partes", m + ".bin"), hex(org), ruta("work", m + ".trace.json"), ruta("src", m + ".notes"), ruta("tools", "msx.sym"),
                           ruta("src", m + ".asm"), "MEGAZ MONKEY DO - MSX2 (MONKEYDO, 1989) - " + que).strip())


def reparto(m):
    """(bytes, de codigo, de datos, los que no tienen explicacion)"""
    org = MODULOS[m][0]
    n = os.path.getsize(os.path.join(RAIZ, "work", "partes", m + ".bin"))
    q = bytearray(n)
    with open(os.path.join(RAIZ, "work", m + ".trace.json"), encoding="utf-8") as f:
        for k, a, z in json.load(f)["blocks"]:
            if k == "c":
                q[a - org:z - org] = b"\1" * (z - a)
    with open(os.path.join(RAIZ, "src", m + ".notes"), encoding="utf-8") as f:
        for x in f:
            if x.startswith("D "):
                _, a, z, r = x.split(None, 3)
                assert len(r.split()) > 1, x
                for i in range(int(a, 16) - org, int(z, 16) - org):
                    assert not q[i], "%s: 0x%04X es dos cosas" % (m, i + org)
                    q[i] = 2
    return n, q.count(1), q.count(2), [i + org for i in range(n) if not q[i]]


def comprueba():
    mal = 0
    for m in MODULOS:
        lanza("check_trace.py", ruta("work", m + ".trace.json"), ruta("src", m + ".nocode"))
        lanza("check_entradas.py", ruta("src", m + ".entries"), ruta("src", m + ".notes"), ruta("src", m + ".nocode"))
        lanza("check_notas.py", ruta("src", m + ".notes"), ruta("src", m + ".asm"))
        n, c, d, f = reparto(m)
        mal += len(f)
        print("  %-9s %6d bytes: %5d de codigo, %5d de datos, %d sin explicar %s" % (m, n, c, d, len(f), ["%04X" % x for x in f[:6]] or ""))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.exit({"traza": traza, "genera": genera, "comprueba": comprueba}[sys.argv[1]]() or 0)
