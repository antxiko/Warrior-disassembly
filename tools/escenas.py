#!/usr/bin/env python3
"""Todas las imagenes y los sonidos, de una pasada. El mapa se dibuja con las tablas de la ROM; lo demas lo hace
el juego, y lo que se fuerza se dice en cada sitio.
Uso: escenas.py <imagenes> <sonidos> [cuales]"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import numpy as np  # noqa: E402
import basic as B  # noqa: E402
import partida as J  # noqa: E402
import psg_sintesis as ps  # noqa: E402
import vdp  # noqa: E402
from maquina import ROM, imagen  # noqa: E402
from PIL import Image  # noqa: E402

CAR = sys.argv[1] if len(sys.argv) > 1 else "work/web/img"
SON = sys.argv[2] if len(sys.argv) > 2 else "work/web/audio"
CPU = 3579545.0


def gif(t, nombre, corte=None, escala=1, pausa=0):
    ims, cu = [], []
    for c, ix in t:
        im = imagen(ix)
        im = im.crop(corte) if corte else im
        im = im.resize((im.width * escala, im.height * escala), Image.NEAREST) if escala > 1 else im
        if ims and ims[-1].tobytes() == im.tobytes():
            continue
        ims.append(im)
        cu.append(c)
    cu.append(t[-1][0] + 2)
    ms = [10 * max(2, round(b * 100 / 60) - round(a * 100 / 60)) for a, b in zip(cu, cu[1:])]
    ms[-1] += pausa
    p = os.path.join(CAR, nombre + ".gif")
    ims[0].save(p, save_all=True, append_images=ims[1:], duration=ms, loop=0, optimize=False, disposal=1)
    print("%-16s %4d imagenes %5.1f s %5d KB" % (nombre, len(ims), sum(ms) / 1000, os.path.getsize(p) // 1024), flush=True)


def png(m, nombre, corte=None, escala=2):
    im = imagen(m.indices())
    im = im.crop(corte) if corte else im
    im.convert("RGB").resize((im.width * escala, im.height * escala), Image.NEAREST).save(os.path.join(CAR, nombre + ".png"))


def onda(ev, ini, fin):
    """Los registros del PSG, escritos cada uno en su momento, a sonido."""
    reg, cuadros, k = [0] * 16, [], 0
    reg[7] = 0xBF
    paso = CPU / 240
    for q in range(int((fin - ini) / paso) + 1):
        c = {}
        while k < len(ev) and ev[k][0] < ini + (q + 1) * paso:
            if ev[k][1] < 16:
                c[ev[k][1]] = ev[k][2]
            k += 1
        cuadros.append(sorted(c.items()))
    return ps.sintetiza(cuadros, 240, {7: 0xB8})


def graba(m, nombre, corre):
    m.sonidos()
    a, antes = m.reloj, [(m.reloj, r, m.psg[r]) for r in range(14) if r != 13]      # como estaban los registros
    corre()
    o = onda(antes + m.sonidos(), a, m.reloj)
    q = np.nonzero(np.abs(np.diff(o.astype(float))) > 300)[0]
    o = o[:q[-1] + ps.MUESTREO // 5]                                       # lo de detras es silencio
    ps.a_mp3(o, os.path.join(SON, nombre + ".mp3"))
    print("%-16s %5.1f s, suena de %.2f a %.2f" % (nombre, len(o) / ps.MUESTREO, q[0] / ps.MUESTREO, q[-1] / ps.MUESTREO), flush=True)


class Cinta:
    """Lo que se va viendo, de dos en dos cuadros, para un GIF."""
    def __init__(self, m=None, cada=3):
        self.m, self.t, self.cada = m, [], cada

    def __call__(self):
        if self.m and (not self.t or self.m.cuadro - self.t[-1][0] >= self.cada):
            self.t.append((self.m.cuadro, self.m.indices()))


def rgb(i):
    return tuple(vdp.PALETA[i])


DONDE = {n: a for a, n, _ in B.lineas(B.leido())[0]}


def salta(m, linea):
    """El BASIC sigue por esa linea: se le cambia por donde va leyendo."""
    m.hasta(0x4601, tope=600)
    a = DONDE[linea] - 1
    m.z.h, m.z.l = a >> 8, a & 255


def pon(m, nombre, v):
    m.pw(m.donde(nombre)[1], v)


def casilla(px, n, x, y, ancho=8):
    for r in range(8):
        p, c = ROM[0x2400 + 8 * (n - 0xA0) + r], ROM[0x2600 + 8 * (n - 0xA0) + r]
        for b in range(8):
            px[x + b, y + r] = c >> 4 if p >> (7 - b) & 1 else c & 15


def sprite(px, n, x, y, c, e=2):
    b = ROM[0x2800 + 32 * n:][:32]
    for j in range(16 * e):
        for i in range(16 * e):
            if (b[j // e] << 8 | b[16 + j // e]) >> (15 - i // e) & 1:
                px[x + i, y + j] = c


COLOR = (3, 5, 9, 6, 12, 8, 4, 13, 4, 1, 4, 1, 13, 7, 1, 9, 4, 4, 12)           # los de las lineas 400 y 470


def paleta(im):
    im.putpalette([v for c in vdp.PALETA for v in c] + [0] * (768 - 48))
    return im


def mapa():
    """Las 49 por 49 habitaciones, con los cofres y los monstruos en la suya; y el camino mas corto hasta el dragon."""
    L = 49 * 128
    im = paleta(Image.new("P", (L, L)))
    px = im.load()
    for y in range(49):
        for x in range(49):
            for r, f in enumerate(J.habitacion(x, y)):
                for k, n in enumerate(f):
                    casilla(px, n, 128 * x + 8 * k, 128 * y + 8 * r)
    for x, y, _ in J.cosas():
        casilla(px, 0xB0, 128 * (x + 1) + 56, 128 * (y + 1) + 64)
    for x, y, n in J.monstruos():
        if n < 20:
            sprite(px, 2 * n + 14, 128 * (x + 1) + 48, 128 * (y + 1) + 88, COLOR[n - 1])
        else:
            for k in (0, 1):
                sprite(px, 54 + k, 128 * (x + 1) + 48, 128 * (y + 1) + 32 + 32 * k, 12)
    im.save(os.path.join(CAR, "mapa.png"), optimize=True)
    g = im.convert("RGB")
    g.resize((L // 8, L // 8), Image.BOX).save(os.path.join(CAR, "mapa_peq.png"), optimize=True)
    d = J.camino()
    o = J.hasta_el_dragon(d)
    print("habitaciones a las que se llega", len({(x // 16, y // 16) for x, y in d}), "pasos hasta el dragon", len(o) - 1)
    r = g.resize((L // 4, L // 4), Image.BOX)
    r = Image.blend(r, Image.new("RGB", r.size, (255, 255, 255)), 0.45)
    q = r.load()
    for x, y in o:
        for i in range(-2, 3):
            for j in range(-2, 3):
                q[2 * x + 4 + i, 2 * y + 4 + j] = (200, 0, 0)
    for (x, y), c in ((o[0], (0, 0, 220)), (o[-1], (0, 0, 0))):
        for i in range(-9, 10):
            for j in range(-9, 10):
                q[2 * x + 4 + i, 2 * y + 4 + j] = c
    r.save(os.path.join(CAR, "camino.png"), optimize=True)
    r.resize((L // 8, L // 8), Image.LANCZOS).save(os.path.join(CAR, "camino_peq.png"), optimize=True)


def monstruos():
    """Cada uno, con sus dos dibujos."""
    def uno(ns, c, alto=36):
        h = paleta(Image.new("P", (36, alto), 14))
        for k, n in enumerate(ns):
            sprite(h.load(), n, 2, 2 + 32 * k, c)
        return h.convert("RGB").resize((72, 2 * alto), Image.NEAREST)
    for n in range(1, 20):
        a = [uno([2 * n + 14 + k], COLOR[n - 1]) for k in (0, 1)]
        a[0].save(os.path.join(CAR, "m-%02d.gif" % n), save_all=True, append_images=a[1:], duration=350, loop=0)
    uno([54, 55], 12, 68).save(os.path.join(CAR, "m-20.png"))
    f = []
    for q in ((4, 5), (6, 7), (12, 13), (14, 15), (8, 9), (10, 11), (0, 1), (2, 3)):
        h = paleta(Image.new("P", (36, 36), 14))
        sprite(h.load(), q[1], 2, 2, 6)
        sprite(h.load(), q[0], 2, 2, 9)
        f.append(h.convert("RGB").resize((72, 72), Image.NEAREST))
    f[0].save(os.path.join(CAR, "guerrero.gif"), save_all=True, append_images=f[1:], duration=300, loop=0)


def portada():
    p = J.Partida.__new__(J.Partida)
    m = p.m = J.Maquina()
    p.ve = None
    for _ in range(900):                                                     # el emblema, cuando ya ha puesto los dos sprites
        m.cuadros(1)
        if m.vram[0x1B00] == 0x50 and m.vram[0x1B04] == 0x50:
            break
    m.cuadros(40)
    png(m, "saludo", (96, 64, 160, 112), 4)
    m.enciende()
    p.linea(5040, 5050)
    p.cuadros(20)
    png(m, "portada")


def cofre():
    """Los primeros pasos: el cofre de la segunda habitacion, hacia arriba."""
    p = J.Partida()
    c = p.ve = Cinta(p.m, 5)
    p.m.pulsa("arriba")
    for _ in range(900):
        p.cuadros(1)
        if p.m.linea() in (770, 800):
            break
    p.m.pulsa()
    p.linea(630)
    gif(c.t, "cofre", pausa=1000)


def _va_a_por(n, **d):
    """En la habitacion mas despejada de las que tienen un monstruo de esa clase."""
    x, y, _ = max((q for q in J.monstruos() if q[2] == n), key=lambda q: sum(c >= 0xD2 for f in J.habitacion(q[0] + 1, q[1] + 1) for c in f))
    p = J.Partida()
    for k, v in d.items():
        p.numero(int(k[1:]), v)
    p.ponlo(x, y)
    return p


def _encuentra(p, tope=2500):
    """Un paso a cada lado, hasta que el mapa corre y aparece."""
    for t in ("abajo", "derecha", "arriba", "izquierda") * 4:
        p.m.pulsa(t)
        for _ in range(160):
            p.cuadros(1)
            if p.v("F%"):
                p.m.pulsa()
                return
    raise AssertionError("no aparece")


def pelea():
    p = _va_a_por(1, D0=30, D1=30, D2=10, D3=20, D5=60)
    c = p.ve = Cinta(p.m, 5)
    _encuentra(p)
    p.linea(1360)
    p.cuadros(60)
    print("experiencia", p.m.lista("D%", 5))
    gif(c.t, "pelea", pausa=1000)


def pierde():
    p = _va_a_por(5, D0=12, D1=40)
    _encuentra(p)
    c = p.ve = Cinta(p.m, 5)
    p.linea(1440)
    p.cuadros(30)
    print("golpes", p.m.lista("D%", 1))
    gif(c.t[-200:], "pierde", pausa=1500)


def dragon():
    """En la habitacion del dragon, con los numeros altos."""
    p = J.Partida()
    for k, v in enumerate((90, 90, 90, 90, 0, 90)):
        p.numero(k, v)
    p.salta(1340)                                                            # para que el marcador los ensene
    p.linea(720)
    p.ponlo(41, 41)
    p.m.pulsa("derecha")
    p.linea(1460, 1470)
    p.m.pulsa()
    c = p.ve = Cinta(p.m, 6)
    p.linea(1690, 1630)
    print("linea", p.m.linea())
    p.linea(1710)
    p.cuadros(60)
    gif(c.t[:140] + c.t[-90:], "dragon", pausa=1000)
    c = p.ve = Cinta(p.m, 10)
    c.t = []
    p.linea(8000)
    c.t = []
    p.linea(9000)
    p.cuadros(20)
    gif(c.t, "final", pausa=3000)


def letreros():
    p = J.Partida()
    p.m.pulsa("espacio")
    p.linea(6010)
    p.m.pulsa()
    p.cuadros(10)
    png(p.m, "cinta")
    p = J.Partida()
    p.salta(1640)
    p.linea(1680)
    p.cuadros(10)
    png(p.m, "gameover")


def sonidos():
    p = J.Partida.__new__(J.Partida)
    m = p.m = J.Maquina()
    p.ve = None
    m.enciende()
    p.linea(5010)
    graba(m, "portada", lambda: p.cuadros(60 * 42))
    p = J.Partida()
    graba(p.m, "pasos", lambda: (p.m.pulsa("arriba"), p.cuadros(75), p.m.pulsa()))

    def suelto(nombre, linea, n, **v):
        q = J.Partida()
        q.cuadros(30)
        for k, x in v.items():
            try:
                pon(q.m, k + "%", x)
            except KeyError:                                                 # aun no existe: vale 0, y suena igual
                pass
        salta(q.m, linea)
        graba(q.m, nombre, lambda: q.cuadros(n))
    suelto("cofre", 830, 420, I=3, J=0)
    suelto("aviso", 1020, 100, F=1)
    suelto("espadas", 1230, 150, F=1, I=0)
    suelto("gana", 1360, 300, F=1, HP=0)
    suelto("dragon", 1510, 520)
    suelto("lucha", 1530, 240, X=4, Y=6, S=3)
    q = J.Partida()
    q.cuadros(30)
    salta(q.m, 1330)
    pon(q.m, "A%", 0)
    graba(q.m, "pierde", lambda: q.cuadros(70))


if __name__ == "__main__":
    os.makedirs(CAR, exist_ok=True)
    os.makedirs(SON, exist_ok=True)
    for f in (sys.argv[3:] or ["mapa", "monstruos", "portada", "cofre", "pelea", "pierde", "dragon", "letreros", "sonidos"]):
        globals()[f]()
