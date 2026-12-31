#!/usr/bin/env python3
"""Los GIF: el juego jugado con las teclas en tools/maquina.c, al ritmo del MSX, sin tocar la memoria. Lo que se ve lo pinta el juego. Lo unico que se
acorta son los ratos en que no se mueve nada.

    escenas.py CARPETA [nombre ...]
"""
import ctypes as ct
import os
import subprocess
import sys

import numpy as np
from PIL import Image

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import maquina as M  # noqa: E402
import partida as P  # noqa: E402

HZ = 3579545.0 / M.CUADRO
TOPE = 75                                                              # cuadros que se deja como mucho una imagen quieta
LIBRO = (0, 8, 256, 200)                                               # el dibujo y los tres renglones


S = P.SOLUCION


class Camara:
    def __init__(self, m, caja=LIBRO, tope=TOPE):
        self.m, self.caja, self.tope, self.f = m, caja, tope, []
        m._ciega.value = 0
        m.corre(2)
        m.cada = self.cuadro
        self.cuadro(m)

    def cuadro(self, m):
        a = np.ctypeslib.as_array(m.px).reshape(212, 512)[:, ::2].copy()
        h = m.vr[18] & 15                                              # el ajuste: la imagen entera, a un lado
        h = -h if h < 8 else 16 - h
        if h:
            b = np.zeros_like(a)
            b[:, max(h, 0):256 + min(h, 0)] = a[:, max(-h, 0):256 + min(-h, 0)]
            a = b
        if self.f and (self.f[-1][0] == a).all():
            self.f[-1][1] += 1
        else:
            self.f.append([a, 1])

    def corta(self):
        self.m.cada = None
        self.m._ciega.value = 1

    def guarda(self, ruta, escala=2, cola=60):
        self.corta()
        x0, y0, x1, y1 = self.caja
        ims, durs, hecho, acum = [], [], 0, 0.0
        r = []
        for a, n in self.f:                                            # recortado, y juntas las que ya son iguales
            a = a[y0:y1, x0:x1]
            if r and (r[-1][0] == a).all():
                r[-1][1] += n
            else:
                r.append([a, n])
        for i, (a, n) in enumerate(r):
            v, q = np.unique(a, return_inverse=True)
            im = Image.fromarray(q.reshape(a.shape).astype(np.uint8), "P")
            im.putpalette([int(x) for c in v for x in ((c >> 3 & 7) * 255 // 7, (c >> 6 & 7) * 255 // 7, (c & 7) * 255 // 7)])
            acum += (min(n, self.tope) + (cola if i == len(r) - 1 else 0)) * 100 / HZ
            d = round(acum) - hecho
            if d < 2:                                                  # el GIF no baja de dos centesimas
                continue
            hecho += d
            ims.append(im.resize((im.width * escala, im.height * escala), Image.NEAREST))
            durs.append(d * 10)
        ims[0].save(ruta, save_all=True, append_images=ims[1:], duration=durs, loop=0, disposal=1)
        return len(ims), hecho / 100, os.path.getsize(ruta)


def en(n):
    """La partida despues de elegir las n primeras ordenes de la solucion. Cada situacion se guarda en work/ la primera vez."""
    f = os.path.join(RAIZ, "work", "e_%03d.maq" % n)
    if not os.path.exists(f):
        p = P.Partida()
        for k in range(len(S)):
            q = os.path.join(RAIZ, "work", "e_%03d.maq" % k)
            if not os.path.exists(q):
                with open(q, "wb") as h:
                    h.write(bytes(p.m.guarda()[0]))
            if k < len(S) - 1:
                p.elige(S[k])
    p = P.Partida(hasta=None)
    p.m.corre(1)
    g = p.m.guarda()
    with open(f, "rb") as h:
        b = h.read()
    ct.memmove(g[0], b, len(b))
    p.m.repon(g)
    p.donde = P.MENU
    return p


def tras(n, ordenes=None, tope=TOPE, caja=LIBRO, mas=40, desde=None, hasta=None, antes=()):
    """Con las n primeras ordenes dadas, graba lo que hacen las siguientes: las de la solucion (un numero) o las que se digan. desde y hasta, (programa, linea)."""
    p = en(n)
    p.juega(antes)
    if ordenes is None or isinstance(ordenes, int):
        ordenes = S[n:n + (ordenes or 1)]
    if desde:
        for k in ordenes[:-1]:
            p.elige(k)
        p.aprieta(ordenes[-1])
        p.m.linea(*desde, tope=60000)
    c = Camara(p.m, caja=caja, tope=tope)
    if not desde:
        p.m.corre(30)
        for k in ordenes[:-1]:
            p.elige(k)
            p.m.corre(20)
        p.aprieta(ordenes[-1])
    if hasta:
        p.m.linea(*hasta, tope=60000)
    else:
        p.espera(P.MENU)
        p.m.corre(mas)
    return c


def rotulos():
    p = P.Partida(hasta=None)
    p.m.linea("AUTOEXEC.BAS", 130, tope=9000)
    c = Camara(p.m, caja=(0, 0, 256, 212))
    p.m.linea("AUTOEXEC.BAS", 545, tope=9000)
    p.m.corre(60)
    return c


def broma():
    """La cara que sale con las mayusculas puestas. Se aprietan cuando el perro ya ha salido, y se quitan antes del menu."""
    p = en(57)
    m = p.m
    p.aprieta(S[57])
    m.linea("ACT2.BAS", 13060, tope=60000)
    c = Camara(m)
    m.tecla("caps")
    m.corre(6)
    m.tecla()
    m.linea("ACT2.BAS", 13100, tope=60000)
    m.tecla("caps")
    m.corre(6)
    m.tecla()
    p.espera(P.MENU)
    m.corre(40)
    return c


def ventana():
    p = en(8)
    m = p.m
    c = Camara(m)
    m.corre(40)
    m.tecla("caps")
    m.corre(6)
    m.tecla()
    m.corre(20)
    m.tecla("derecha")
    m.corre(150)
    m.tecla("abajo")
    m.corre(100)
    m.tecla("caps")
    m.corre(6)
    m.tecla()
    m.corre(60)
    return c


def acto5(desde, hasta, caja=LIBRO, tope=TOPE, mas=0):
    p = en(125)
    p.aprieta(S[125])
    p.m.linea("ACT5.BAS", desde, tope=90000)
    c = Camara(p.m, caja=caja, tope=tope)
    p.m.linea("ACT5.BAS", hasta, tope=90000)
    p.m.corre(mas)
    return c


A1, A2, A3, A4 = "ACT1.BAS", "ACT2.BAS", "ACT3.BAS", "ACT4.BAS"
ESCENAS = {
    "rotulos": rotulos,
    "ventana": ventana,
    # acto 1
    "clase": lambda: tras(0, 2),
    "clase_samurai": lambda: tras(6, 2),
    "se_levanta": lambda: tras(8),
    "agarra": lambda: tras(9),
    "pasillo": lambda: tras(10, desde=(A1, 6320), mas=60),
    "extintor": lambda: tras(15, hasta=(A1, 8010)),
    "espejo": lambda: tras(16, hasta=(A1, 9010)),
    "titulo": lambda: tras(16, desde=(A1, 9130), hasta=(A1, 10010), caja=(0, 0, 256, 212)),
    "hospital": lambda: tras(19, 2, hasta=(A1, 10270)),
    # acto 2
    "cuarto_samurai": lambda: tras(38),
    "espada": lambda: tras(41),
    "hermana": lambda: tras(30),
    "hermana_habla": lambda: tras(33, desde=(A2, 9340)),
    "perro": lambda: tras(57, 2),
    "petardo": lambda: tras(64, 2, hasta=(A2, 13410)),
    "nino": lambda: tras(72, 5),
    "desconocidos": lambda: tras(84),
    "demonio": lambda: tras(87),
    "pacto": lambda: tras(90, 2, hasta=("KZ.BAS", 7285)),
    # acto 3
    "monstruo": lambda: tras(95),
    "barrera": lambda: tras(101, 2, hasta=(A3, 8000)),
    "demonios": lambda: tras(103),
    "tajo": lambda: tras(104, 2, hasta=(A3, 9000)),
    "cocina": lambda: tras(107, (3, 3, 3), antes=(2,)),
    # acto 4
    "union": lambda: tras(113, desde=(A4, 5100), hasta=(A4, 6090)),
    "puerta": lambda: tras(114, 2, hasta=(A4, 8000)),
    "mujer": lambda: tras(117, 3, hasta=(A4, 9000)),
    "fuera": lambda: tras(119, desde=(A4, 9040)),
    "corta": lambda: tras(120, (4, 1)),
    "clavada": lambda: tras(121, 2, hasta=(A4, 12000)),
    "furia": lambda: tras(125, desde=(A4, 12200), hasta=(A4, 14000)),
    "final": lambda: tras(125, desde=(A4, 14040), hasta=(None, 10)),
    "epilogo": lambda: acto5(5020, 6000),
    "creditos": lambda: acto5(6100, 6600, caja=(0, 56, 256, 156), mas=200),
    # lo raro
    "broma": broma,
    "kanji_mal": lambda: tras(66, (6, 1)),
}
CHICAS = ("creditos", "rotulos", "epilogo", "titulo", "union", "furia", "final", "mujer", "pacto", "clavada", "barrera", "espejo", "hospital", "tajo", "desconocidos", "fuera", "nino", "perro", "petardo")


if __name__ == "__main__":
    os.makedirs(sys.argv[1], exist_ok=True)
    q = sys.argv[2:] or list(ESCENAS)
    if len(q) > 1:
        for x in q:                                                    # una maquina por proceso
            subprocess.check_call([sys.executable, os.path.abspath(__file__), sys.argv[1], x])
    else:
        print("%-18s %4d imagenes %6.1f s %8d bytes" % ((q[0],) + ESCENAS[q[0]]().guarda(os.path.join(sys.argv[1], q[0] + ".gif"), escala=1 if q[0] in CHICAS else 2)), flush=True)
