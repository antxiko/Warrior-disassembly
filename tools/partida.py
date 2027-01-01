#!/usr/bin/env python3
"""El mapa, montado como el cartucho, y lo justo para arrancar y poner al guerrero en la habitacion que se quiera."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basic as B  # noqa: E402
from maquina import ROM, Maquina  # noqa: E402

MAPA, COSAS, MONSTRUOS, MUROS = 0x3000, 0x1D00, 0x1F00, 0x2215
LADO = 48                                                                   # habitaciones por lado
TROZOS = ((3, 3, 0), (3, 10, 0x90), (3, 3, 0x270), (10, 3, 3), (10, 3, 0x273), (3, 3, 0x0D), (3, 10, 0x9D), (3, 3, 0x27D))   # A275h a A2C5h: ancho, alto y donde
DONDE = {n: a for a, n, _ in B.lineas(B.leido())[0]}


def cosas():
    return [tuple(ROM[COSAS + 3 * i:COSAS + 3 * i + 3]) for i in range(160)]


def monstruos():
    return [tuple(ROM[MONSTRUOS + 3 * i:MONSTRUOS + 3 * i + 3]) for i in range(85)]


def habitacion(x, y):
    """Dieciseis renglones de dieciseis casillas (A225h)."""
    b = ROM[MAPA + LADO * y + x]
    h = [[0xD2 + (c & 1) + 2 * (r & 1) for c in range(16)] for r in range(16)]
    n = 0xA0 + (b >> 4)
    m = ROM[MUROS + (b & 15)]
    if m == 0xFF:
        return [[n] * 16 for _ in range(16)]
    for k, (ancho, alto, donde) in enumerate(TROZOS):
        if m >> (7 - k) & 1:
            for r in range(alto):
                for c in range(ancho):
                    h[donde // 48 + r][donde % 48 + c] = n
    return h


class Partida:
    def __init__(self, x=None, y=None, **datos):
        m = self.m = Maquina()
        self.ve = None
        m.enciende()
        self.linea(5040, 5050)
        self.cuadros(20)
        m.pulsa("espacio")
        self.linea(210)
        m.pulsa()
        self.linea(650)
        if x is not None:
            self.ponlo(x, y)

    def cuadros(self, n):
        for _ in range(n):
            self.m.cuadros(1)
            if self.ve:
                self.ve()

    def linea(self, *ls, tope=20000):
        for _ in range(tope):
            if self.m.linea() in ls:
                return self.m.linea()
            self.cuadros(1)
        raise AssertionError("no llega a %s: esta en %d" % (ls, self.m.linea()))

    def v(self, n):
        try:
            return self.m.valor(n)
        except KeyError:                                                     # el BASIC aun no la ha creado
            return 0

    def salta(self, linea):
        """El BASIC sigue por esa linea: se le cambia por donde va leyendo."""
        self.m.hasta(0x4601, tope=600)
        a = DONDE[linea] - 1
        self.m.z.h, self.m.z.l = a >> 8, a & 255

    def numero(self, k, v):
        """Uno de los seis del guerrero: D(k)."""
        m = self.m
        a, z = m.w(0xF6C4), m.w(0xF6C6)
        while a < z:
            if m.mem[a] == 2 and bytes(m.mem[a + 1:a + 3]) == b"D\0":
                m.pw(a + 8 + 2 * k, v)
                return
            a += 5 + m.w(a + 3)
        raise KeyError("D")

    def ponlo(self, x, y, corrido=(0, 0)):
        """El guerrero, en esa habitacion: E9A3h y E9A4h, y las dos rutinas que la montan y la ensenan (A0E8h y A0A5h)."""
        m = self.m
        m.hasta(0x4601, tope=600)
        m.mem[0xE9A1], m.mem[0xE9A2] = corrido
        m.mem[0xE9A3], m.mem[0xE9A4] = x, y
        pila = bytes((0xF5, 0xC5, 0xD5, 0xE5, 0xDD, 0xE5, 0xFD, 0xE5, 0xCD, 0xE8, 0xA0, 0xCD, 0xA5, 0xA0, 0xFD, 0xE1, 0xDD, 0xE1, 0xE1, 0xD1, 0xC1, 0xF1, 0xC3, 0x01, 0x46))
        for k, b in enumerate(pila):
            m.mem[0xEA40 + k] = b
        m.z.pc = 0xEA40
        assert m.hasta(0x4601, tope=60) == 0x4601


def camino():
    """Casilla a casilla, lo mas corto desde la salida hasta cada sitio, con las reglas de las lineas 660 a 680: las cuatro esquinas, suelo."""
    from collections import deque
    n = 50 * 16
    g = [[False] * n for _ in range(n)]
    for y in range(50):
        for x in range(50):
            for r, f in enumerate(habitacion(x, y)):
                g[16 * y + r][16 * x:16 * x + 16] = [c >= 0xD2 for c in f]

    def cabe(x, y):
        return 20 <= x <= 791 and 20 <= y <= 791 and g[y][x] and g[y][x + 3] and g[y + 3][x] and g[y + 3][x + 3]
    s = (24 * 16 + 6, 16 * 16 + 6)
    d, q = {s: None}, deque([s])
    while q:
        x, y = q.popleft()
        for t in ((x + 1, y), (x - 1, y), (x, y + 1), (x, y - 1)):
            if t not in d and cabe(*t):
                d[t] = (x, y)
                q.append(t)
    return d


def hasta_el_dragon(d):
    """Los sitios por los que se pasa, hasta la primera de las dos habitaciones del dragon."""
    t = min((p for p in d if p[0] // 16 == 42 and p[1] // 16 in (42, 43)), key=lambda p: _largo(d, p))
    o = [t]
    while d[o[-1]]:
        o.append(d[o[-1]])
    return o[::-1]


def _largo(d, p):
    n = 0
    while d[p]:
        p, n = d[p], n + 1
    return n
