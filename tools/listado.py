#!/usr/bin/env python3
"""El listado comentado del programa BASIC, y las comprobaciones que el reensamblado no cubre.

    listado.py genera          escribe src/warrior.bas (el programa en texto) y lo mete en src/warrior.asm (cada linea con sus bytes, orden
                               a orden, y el comentario de src/programa.notes)
    listado.py comprueba       que el texto vuelve a dar los mismos bytes, que no hay linea, rutina ni variable sin explicar, que cada
                               salto cae en una linea que existe y que cada variable tiene su nota
"""
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import basic as B  # noqa: E402

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SRC = os.path.join(RAIZ, "src")
SALTOS = ("GOTO", "GOSUB", "THEN", "ELSE", "RESTORE")


def notas():
    b, r, c, v = {}, {}, {}, {}
    hay = {n for _, n, _ in B.lineas(B.leido())[0]}
    with open(os.path.join(SRC, "programa.notes"), encoding="utf-8") as f:
        for l in f.read().split("\n"):
            if not l or l[0] == "#":
                continue
            q, a, t = l.split(" ", 2)
            if q == "V":
                assert a not in v, a
                v[a] = t
                continue
            d, _, h = a.partition("-")
            for n in [x for x in range(int(d), int(h or d) + 1) if x in hay or not h]:
                que = {"B": b, "R": r, "C": c}[q]
                assert n not in que, "dos veces: " + l
                que[n] = t
    return b, r, c, v


def referencias(b):
    """[(palabra, linea)] de los saltos de una linea."""
    r, ult = [], None
    for _, z, t in B.trozos(b):
        if ult == "RESUME" and z == b"\x0e\x00\x00":                         # RESUME 0: la misma orden, otra vez
            continue
        if z[0] in (0x0D, 0x0E) and len(z) == 3:
            r.append((ult, int(t)))
        elif t in SALTOS or t == "RESUME":
            ult = t
    return r


def variables(b):
    """Los nombres de variable de una linea, como los ve el BASIC (dos letras y el signo)."""
    s = ""
    p = list(B.trozos(b))
    for k, (_, z, t) in enumerate(p):
        fuera = B.en_literal(p, k) or z == b"\x22" or p[0][1][:1] in (b"\x84", b"\x8f")
        s += " " if fuera or len(z) > 1 or z[0] >= 0x80 or z[0] < 0x20 else t
    s = re.sub(r" (?=\")", " ", s)
    return {n[:2] + g for n, g in re.findall(r"([A-Z][A-Z0-9]*)([$!#%]?)", s)}


def defb(z):
    return ",".join("0%02xh" % x for x in z)


def genera():
    """Escribe src/warrior.bas y mete el programa, linea a linea, en el sitio de src/warrior.asm donde mkasm lo deja como datos."""
    bl, ru, co, va = notas()
    ls, fin = B.lineas(B.leido())
    with open(os.path.join(SRC, "warrior.bas"), "w", encoding="utf-8", newline="\n") as f:
        f.write(B.listado())
    o = ["; ===== EL PROGRAMA EN BASIC: %d lineas. En texto, src/warrior.bas =====" % len(ls),
         "; Cada linea: donde empieza la siguiente, su numero, lo que dice (partido aqui en ordenes) y un 0", ";", "; LAS VARIABLES"]
    o += [";   %-4s %s" % q for q in sorted(va.items())]
    o += ["", "programa:"]
    for a, n, b in ls:
        if n in bl:
            o += ["", "; ===== %s =====" % bl[n]]
        if n in ru:
            o += ["", "%s:" % ru[n]]
        o += ["; %s" % co[n]] if n in co else []
        o += ["l%d:" % n, "\tdefw l%d_fin,%d\t\t;%04x   %d" % (n, n, a, n)]
        for i, f, t in B.ordenes(b):
            for k in range(i, f, 24):
                o.append("\tdefb %s\t;%04x%s" % (defb(b[k:min(f, k + 24)]), a + 4 + k, "   " + t if k == i else ""))
        o += ["\tdefb 000h\t;%04x" % (a + 4 + len(b)), "l%d_fin:" % n]
    o += ["", "; No hay mas lineas", "\tdefw 00000h\t\t;%04x" % fin, ""]
    p = os.path.join(SRC, "warrior.asm")
    with open(p, encoding="utf-8") as f:
        t = f.read()
    m = re.search(r"\n; -+\n(?:;.*\n)*?;   0x8013\.\..*\n(?:\w+:.*\n)?(?:\t.*\n)+", t)
    i, j = m.start() + 1, m.end()
    with open(p, "w", encoding="utf-8", newline="\n") as f:
        f.write(t[:i] + "\n".join(o) + t[j:])
    print("  src/warrior.bas: %d lineas, metidas en src/warrior.asm con %d renglones" % (len(ls), len(o)))


def comprueba():
    bl, ru, co, va = notas()
    d = B.leido()
    ls, fin = B.lineas(d)
    hay, mal = {n for _, n, _ in ls}, []
    with open(os.path.join(SRC, "warrior.bas"), encoding="utf-8") as f:
        t = B.programa(f.read())
    if t != d[:len(t)]:
        mal.append("el texto de warrior.bas no da los bytes del cartucho")
    print("  warrior.bas vuelto a convertir: %d bytes, %s" % (len(t), "iguales que los del cartucho" if not mal else "DISTINTOS"))
    sin = sorted(hay - set(co))
    sobran = sorted((set(co) | set(bl) | set(ru)) - hay)
    refs = [(n, p, r) for _, n, b in ls for p, r in referencias(b)]
    rotos = [q for q in refs if q[2] not in hay]
    rutinas = {r for _, p, r in refs if p == "GOSUB"}
    vs = set().union(*(variables(b) for _, _, b in ls))
    mal += ["linea %d sin explicar" % n for n in sin] + ["nota de una linea que no existe: %d" % n for n in sobran]
    mal += ["la linea %d salta a la %d, que no existe" % (n, r) for n, _, r in rotos]
    mal += ["rutina %d sin nombre" % r for r in sorted(rutinas - set(ru))]
    mal += ["variable %s sin explicar" % v for v in sorted(vs - set(va))] + ["variable %s que no se usa" % v for v in sorted(set(va) - vs)]
    print("  lineas: %d, explicadas %d (%.1f %%)" % (len(hay), len(hay & set(co)), 100.0 * len(hay & set(co)) / len(hay)))
    print("  ordenes: %d" % sum(len(B.ordenes(b)) for _, _, b in ls))
    print("  saltos: %d, todos a lineas que existen" % len(refs) if not rotos else "  HAY SALTOS ROTOS")
    print("  rutinas llamadas con GOSUB: %d, con nombre %d" % (len(rutinas), len(rutinas & set(ru))))
    print("  variables: %d, explicadas %d" % (len(vs), len(vs & set(va))))
    for m in mal:
        print("  MAL: " + m)
    print("  OK: todas las lineas, rutinas y variables del BASIC, explicadas" if not mal else "  %d fallos" % len(mal))
    return 1 if mal else 0


if __name__ == "__main__":
    sys.stdout.reconfigure(encoding="utf-8")
    sys.exit(comprueba() if sys.argv[1:] == ["comprueba"] else genera())
