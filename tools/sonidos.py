#!/usr/bin/env python3
"""Las musicas, los ruidos y las voces, tocados por el propio codigo del juego: el disco arranca hasta que el motor esta instalado y ha buscado los chips,
se le cambia por el de cada acto (work/partes/musicaN.bin) y se le pide cada sonido por su numero, como hace _SOUT(n,0). Las voces las toca _KING, con
su fichero en la memoria y la espera que pide el programa. Lo que se escribe en los chips lo convierte tools/fmsynth.c.

Uso: sonidos.py <carpeta> [psg|fm|voz] [nombre ...]
"""
import os
import struct
import subprocess
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
RAIZ = os.path.dirname(AQUI)
sys.path.insert(0, AQUI)
import disco as D  # noqa: E402
import maquina as M  # noqa: E402

SALIDA = 44100
EXE, FUENTE = os.path.join(RAIZ, "work", "fmsynth.exe"), os.path.join(AQUI, "fmsynth.c")
GANANCIA = {False: (0.90, 0.90), True: (0.50, 0.60)}                   # PSG solo; PSG y FM juntos
FICHAS, LARGO, VOCES, CHIP = 0x7D60, 0x28, 10, 0x7D5D
STUB = 0xF55E                                                          # el tampon de linea del BASIC, que aqui no se usa
# el fichero en que esta, su numero y como lo llamamos: los titulos son nuestros, por la escena en que suena. La 0x05 de BASAM3.OBJ es la del titulo
MUSICAS = ((1, 0x10, "rotulos"), (1, 0x06, "bayoen"), (1, 0x0F, "persecucion"), (1, 0x02, "samurai"), (1, 0x04, "titulo"), (1, 0x01, "hospital"), (2, 0x0B, "nino"),
           (2, 0x0C, "perro"), (2, 0x04, "biblioteca"), (5, 0x09, "demonios"), (5, 0x01, "casa"), (3, 0x08, "union"), (3, 0x06, "mujer"), (3, 0x01, "pelea"), (4, 0x02, "creditos"))
RUIDOS = tuple((1, n, "%02X" % n) for n in (0x20, *range(0x21, 0x2C), 0x2D, *range(0x2E, 0x35)))
VOCES_PCM = (("KYOUSITU", 1, 5, "grito_clase"), ("KYOUSITU", 0, 1, "cristales"), ("KNOCK", 0, 1, "puerta"), ("DOG", 0, 1, "perro"), ("KIETYAE", 0, 8, "grito_nino"), ("BAKUHATU", 0, 1, "explosion"),
             ("MOSURA", 0, 1, "demonios"), ("HOME", 0, 1, "armario"), ("HOME", 1, 1, "cocina"), ("LAST", 1, 10, "grito_final"), ("LAST", 0, 1, "sin_usar"))


def prepara(fm):
    m = M.Maquina(fm=fm)
    m.linea("AUTOEXEC.BAS", 1060, tope=8000)
    m._a8.value = 0xFC                                                 # la memoria del motor a la vista en 0x4000
    m._ff.value &= ~0x0C
    assert m.lee(0x4050, 4) == b"SOUT" or m.lee(0x404E, 4) == b"SOUT"
    assert (m.lee(CHIP) != 0) == fm, hex(m.lee(CHIP))
    return m


def pon_motor(m, i):
    with open(os.path.join(RAIZ, "work", "partes", "musica%d.bin" % i), "rb") as f:
        b = f.read()
    r, t = m.lee(0x4011), m.lee(0x4015, 5)
    m.pon(0x4000, *b)
    m.pon(0x4011, r)                                                   # la ranura, que la escribe el instalador
    m.pon(0x4015, *t)                                                  # y lo que habia antes en el gancho


def llama(m, *codigo):
    """Pone un trozo de codigo y luego se queda dando vueltas."""
    m.pon(STUB, 0xF3, *codigo, 0x18, 0xFE)
    m.z.pc, m.z.sp, m.z.iff, m.z.halt = STUB, 0xC000, 0, 0
    return STUB + 1 + len(codigo)


def estado(m):
    """Por donde va la partitura de cada voz en marcha."""
    f = m.lee(FICHAS, LARGO * VOCES)
    return bytes(f[LARGO * i + k] if f[LARGO * i] else 0 for i in range(VOCES) for k in (0, 7, 8, 13, 14))


def vuelta_de(e):
    """(cuadro en que todas las voces han dado una vuelta entera, cuanto dura la de cada una, en segundos). Se mira por donde va la partitura."""
    largos, fin = set(), 0
    for v in range(VOCES):
        x = [(t, q[5 * v + 1:5 * v + 3]) for t, q in enumerate(e) if q[5 * v] and (t == 0 or e[t - 1][5 * v + 1:5 * v + 3] != q[5 * v + 1:5 * v + 3])]
        if not e[-1][5 * v]:
            continue
        d = [w for _, w in x]
        n = len(d)
        lejos = next((i for i, (t, _) in enumerate(x) if t > len(e) - 60 * 150), 0)     # se tiene que cumplir en los dos minutos y medio ultimos
        p = next((p for p in range(1, n // 2) if n - 2 * p >= 0 and d[min(lejos, n - 2 * p) + p:] == d[min(lejos, n - 2 * p):n - p]), None)
        if p is None:
            return None
        i = n - 1 - p
        while i >= 0 and d[i] == d[i + p]:
            i -= 1
        fin = max(fin, x[i + 1 + p][0])
        largos.add(round((x[i + 1 + p][0] - x[i + 1][0]) / 59.92))
    return fin, sorted(largos)


def toca(m, n, tope):
    """[(ciclo, registro, valor)], cuadros, y si da vueltas, cual."""
    calla, pide = m.w(0x40FC), m.w(0x4103)                             # las dos llamadas de _SOUT(n,0)
    m.sonidos()
    ini = m.reloj
    llama(m, 0xCD, calla & 255, calla >> 8, 0x3E, n, 0xCD, pide & 255, pide >> 8, 0xFB)
    m.corre(2)
    ev, e = m.sonidos(), []
    while len(e) < tope:
        m.corre(1)
        ev += m.sonidos()
        e.append(estado(m))
        if len(e) > 6 and not any(e[-1][5 * i] for i in range(VOCES)):
            break
    v = vuelta_de(e) if tope > 1000 and any(e[-1]) else None
    k = 2 + (v[0] if v else len(e))
    return [(c - ini, r, x) for c, r, x in ev if 0 <= c - ini <= k * M.CUADRO], k, v


def habla(m, fichero, n, espera):
    """La voz n de un .PCM: king_toca, con la memoria en la pagina 0."""
    m._a8.value, m._ff.value = 0xFF, 0
    m.pon(0x0100, *D.lee(fichero + ".PCM")[7:])
    m.pon(0x44EA, n), m.pon(0x44E1, 0), m.pon(0x44E3, espera)
    m.sonidos()
    ini = m.reloj
    fin = llama(m, 0xCD, 0x89, 0x45)
    ev = []
    while m.z.pc != fin:
        m.corre(1)
        ev += m.sonidos()
    ev = [(c - ini, r, x) for c, r, x in ev]
    return ev, (ev[-1][0] // M.CUADRO) + 1


def sintetiza(ev, cuadros, fm):
    import numpy as np
    if not os.path.exists(EXE) or os.path.getmtime(EXE) < os.path.getmtime(FUENTE):
        subprocess.check_call([M.GCC, "-O2", "-o", EXE, FUENTE, "-lm"], env=dict(os.environ, TMP=os.path.join(RAIZ, "work"), TEMP=os.path.join(RAIZ, "work"), PATH=os.path.dirname(M.GCC) + os.pathsep + os.environ["PATH"]))
    ent, sal = (os.path.join(RAIZ, "work", "fm_%s_%d.bin" % (q, os.getpid())) for q in ("ev", "sal"))
    with open(ent, "wb") as f:
        for c, r, v in ev:
            if r < 0x100 and r > 13:
                continue
            f.write(struct.pack("<IBBBB", c // 72, r >> 8, r & 0xFF, v, 0))
    gp, gf = GANANCIA[fm]
    subprocess.check_call([EXE, ent, sal, str(int(cuadros * M.CUADRO / 72))], env=dict(os.environ, FM_GPSG=str(gp), FM_GFM=str(gf)))
    x = np.fromfile(sal, dtype=np.int16).astype(float)
    os.remove(ent), os.remove(sal)
    return x


def mp3(x, ruta, kb=96):
    import lameenc
    import numpy as np
    pico = np.max(np.abs(x)) if len(x) else 0
    if pico > 32000:
        x = x * (32000 / pico)
    e = lameenc.Encoder()
    e.set_bit_rate(kb), e.set_in_sample_rate(SALIDA), e.set_channels(1), e.set_quality(2)
    with open(ruta, "wb") as f:
        f.write(e.encode(x.astype(np.int16).tobytes()) + e.flush())
    return os.path.getsize(ruta), pico


def main(carpeta, que, *solo):
    import numpy as np
    os.makedirs(carpeta, exist_ok=True)
    fm = que == "fm"
    m = prepara(fm)
    base = m.guarda()
    if que == "voz":
        for f, n, espera, nom in VOCES_PCM:
            m.repon(base)
            ev, k = habla(m, f, n, espera)
            x = sintetiza(ev, k + 2, False)
            x -= np.convolve(x, np.ones(1323) / 1323, "same")          # sin la continua del PSG
            b, pico = mp3(x, os.path.join(carpeta, "voz_%s.mp3" % nom))
            print("%-24s %5.2f s, %d muestras a %d Hz, pico %d, %d bytes" % (nom, ev[-1][0] / 3579545, sum(r == 8 for _, r, _ in ev), round(sum(r == 8 for _, r, _ in ev) / (ev[-1][0] / 3579545)), pico, b), flush=True)
        return
    for tipo, lista in (("musica", MUSICAS), ("ruido", RUIDOS)):
        for i, n, nom in lista:
            m.repon(base)
            pon_motor(m, i)
            if solo and nom not in solo:
                continue
            tope = 60 * int(os.environ.get("TOPE", 240)) if tipo == "musica" else 60 * 10
            ev, k, v = toca(m, n, tope)
            notas = sum(1 for _, r, x in ev if 0x120 <= r < 0x129 and x & 16), sum(1 for _, r, x in ev if r in (8, 9, 10) and x)
            if fm and not notas[0] and not any(r == 0x10E and x & 0x1F for _, r, x in ev):
                print("%s_%s no usa el FM" % (tipo, nom))
                continue
            x = sintetiza(ev, k + 30, fm)
            sigue = v is None and k >= tope
            if sigue or v:                                             # se corta con un fundido
                c = min(len(x), SALIDA * 2)
                x[-c:] *= np.linspace(1, 0, c)
            nf = "%s_%s_%s.mp3" % (tipo, nom, que)
            b, pico = mp3(x, os.path.join(carpeta, nf))
            print("%-30s %6.1f s, %s, notas FM y volumenes PSG %s, pico %d, %d bytes" % (nf, k / 59.92, "da vueltas de %s s" % v[1] if v else "NO SE REPITE" if sigue else "acaba", notas, pico, b), flush=True)


if __name__ == "__main__":
    if len(sys.argv) > 2:
        main(*sys.argv[1:])
    else:
        for q in ("psg", "fm", "voz"):                                 # una maquina por proceso
            subprocess.check_call([sys.executable, os.path.abspath(__file__), sys.argv[1], q])
