#!/usr/bin/env python3
"""El programa BASIC del cartucho, de bytes a texto y de texto a bytes.

En la memoria empieza en 0x8013. Cada linea: donde empieza la siguiente (dos bytes), su numero (dos bytes), lo que dice y un 0. Las
palabras del BASIC van en uno o dos bytes; los numeros, ya convertidos; y lo que hay entre comillas, detras de DATA o detras de
un comentario, letra a letra en el juego de caracteres japones del MSX, con el dakuten y el handakuten sueltos.

    basic.py                 lo imprime como lo ensenaria LIST
    basic.py bas FICHERO     lo escribe en UTF-8
"""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))

INICIO = 0x8013
T = dict(enumerate(('END FOR NEXT DATA INPUT DIM READ LET GOTO RUN IF RESTORE GOSUB RETURN REM STOP PRINT CLEAR LIST NEW ON WAIT DEF POKE CONT CSAVE '
     'CLOAD OUT LPRINT LLIST CLS WIDTH ELSE TRON TROFF SWAP ERASE ERROR RESUME DELETE AUTO RENUM DEFSTR DEFINT DEFSNG DEFDBL LINE OPEN '
     'FIELD GET PUT CLOSE LOAD MERGE FILES LSET RSET SAVE LFILES CIRCLE COLOR DRAW PAINT BEEP PLAY PSET PRESET SOUND SCREEN VPOKE SPRITE '
     'VDP BASE CALL TIME KEY MAX MOTOR BLOAD BSAVE DSKO$ SET NAME KILL IPL COPY CMD LOCATE TO THEN TAB( STEP USR FN SPC( NOT ERL ERR '
     "STRING$ USING INSTR ' VARPTR CSRLIN ATTR$ DSKI$ OFF INKEY$ POINT > = < + - * / ^ AND OR XOR EQV IMP MOD \\ ").split(), 0x81))
F2 = dict(enumerate(('LEFT$ RIGHT$ MID$ SGN INT ABS SQR RND SIN LOG EXP COS TAN ATN FRE INP POS LEN STR$ VAL ASC CHR$ PEEK VPEEK SPACE$ OCT$ HEX$ LPOS '
     'BIN$ CINT CSNG CDBL FIX STICK STRIG PDL PAD DSKF FPOS CVI CVS CVD EOF LOC LOF MKI$ MKS$ MKD$ ').split(), 0x81))
PALABRAS = sorted([(p, bytes([b])) for b, p in T.items()] + [(p, bytes([0xFF, b])) for b, p in F2.items()], key=lambda q: -len(q[0]))
CON_LINEA = {"RESUME", "GOTO", "GOSUB", "THEN", "ELSE", "RESTORE", "RETURN", "RUN"}

# el juego de caracteres japones del MSX, de 0x80 en adelante
KANA = ("♠♥♣♦○●をぁぃぅぇぉゃゅょっ" "\0あいうえおかきくけこさしすせそ" "\0。「」、・ヲァィゥェォャュョッ" "ーアイウエオカキクケコサシスセソ"
        "タチツテトナニヌネノハヒフヘホマ" "ミムメモヤユヨラリルレロワン゛゜" "たちつてとなにぬねのはひふへほま" "みむめもやゆよらりるれろわん\0\0")
GRAFICOS = dict(enumerate("月火水木金土日年円時分秒百千万π┴┬┤├┼│─┌┐└┘╳大中小", 0x41))           # los que van con un 1 delante
A_LETRA = {0x80 + i: c for i, c in enumerate(KANA) if c != "\0"}
A_BYTE = {c: b for b, c in A_LETRA.items()}


def letras(b):
    """Bytes del juego japones a texto."""
    o, i = "", 0
    while i < len(b):
        if b[i] == 1:
            o += GRAFICOS[b[i + 1]]
            i += 2
            continue
        o += chr(b[i]) if 0x20 <= b[i] < 0x7F else A_LETRA.get(b[i]) or chr(0xE000 + b[i])
        i += 1
    return o


def bytes_de(t):
    g = {c: bytes([1, b]) for b, c in GRAFICOS.items()}
    return b"".join(g[c] if c in g else bytes([ord(c)]) if ord(c) < 0x7F else bytes([ord(c) - 0xE000]) if 0xE000 <= ord(c) < 0xE100 else bytes([A_BYTE[c]]) for c in t)


SONORA = dict(zip("かきくけこさしすせそたちつてとはひふへほカキクケコサシスセソタチツテトハヒフヘホウ", "がぎぐげござじずぜぞだぢづでどばびぶべぼガギグゲゴザジズゼゾダヂヅデドバビブベボヴ"))
SEMI = dict(zip("はひふへほハヒフヘホ", "ぱぴぷぺぽパピプペポ"))


def junta(t):
    """Con el dakuten y el handakuten en su letra, como se escribe hoy."""
    o = ""
    for c in t:
        if c == "゛" and o and o[-1] in SONORA:
            o = o[:-1] + SONORA[o[-1]]
        elif c == "゜" and o and o[-1] in SEMI:
            o = o[:-1] + SEMI[o[-1]]
        else:
            o += c
    return o


def real(d):
    """Un numero con decimales: signo y exponente, y dos cifras por byte."""
    v = d[1:].hex().rstrip("0")
    e = (d[0] & 0x7F) - 64
    return (v[:e] + "." + v[e:]).rstrip(".")


# los saltos que en el cartucho siguen llevando el numero de linea: el autor no paso por ellos antes de grabarlo (linea: cuales de sus saltos)
SIN_RESOLVER = {100: (0,), 650: (0,), 680: (0,), 690: (0,), 850: (1,), 1340: (0, 1), 1360: (0,), 1410: (0,), 1440: (0,), 1600: (0, 1), 1610: (0, 1, 2), 1680: (0, 1), 1710: (0,), 5000: (0, 1, 2), 5050: (0,), 6010: (0,), 6030: (0, 1), 6040: (0, 1), 6050: (0,), 6510: (0, 1), 6600: (0,), 7000: (0, 1), 9000: (0, 1)}
LINEA = {}                                                                # donde empieza cada linea -> su numero


def trozos(d):
    """(posicion, bytes, texto) de cada pieza de una linea."""
    i, cita, literal = 0, False, None
    while i < len(d):
        c, a = d[i], i
        if cita or literal:
            if c == 0x22:
                cita = not cita
            if literal == "DATA" and not cita and c == 0x3A:
                literal = None
                continue
            n = 2 if c == 1 else 1
            i += n
            yield a, d[a:i], letras(d[a:i])
            continue
        if c == 0x22:
            cita, i, t = True, i + 1, '"'
        elif c == 0x0D:                                                  # la direccion de una linea, ya buscada (el byte de antes)
            i, t = i + 3, str(LINEA[(d[i + 1] | d[i + 2] << 8) + 1])
        elif c in (0x0E, 0x1C):
            i, t = i + 3, str(d[i + 1] | d[i + 2] << 8)
        elif c == 0x0F:
            i, t = i + 2, str(d[i + 1])
        elif c == 0x0C:
            i, t = i + 3, "&H%X" % (d[i + 1] | d[i + 2] << 8)
        elif c == 0x0B:
            i, t = i + 3, "&O%o" % (d[i + 1] | d[i + 2] << 8)
        elif 0x11 <= c <= 0x1A:
            i, t = i + 1, str(c - 0x11)
        elif c == 0x1D:
            i, t = i + 5, real(d[i + 1:i + 5])
        elif c == 0xFF:
            i, t = i + 2, F2[d[i + 1]]
        elif d[i:i + 3] == b"\x3a\x8f\xe6":
            i, t, literal = i + 3, "'", "REM"
        elif d[i:i + 2] == b"\x3a\xa1":
            i, t = i + 2, "ELSE"
        elif c in T:
            i, t = i + 1, T[c]
            literal = t if t in ("REM", "DATA") else None
        elif 0x20 <= c < 0x7F:
            i, t = i + 1, chr(c)
        else:
            raise ValueError("%02X en %d" % (c, i))
        yield a, d[a:i], t


def lineas(d):
    """d, el programa desde INICIO. Devuelve (direccion, numero, bytes de lo que dice) y donde acaba."""
    r, a = [], INICIO
    while True:
        o = a - INICIO
        sig = d[o] | d[o + 1] << 8
        if not sig:
            return r, a
        assert d[sig - INICIO - 1] == 0
        LINEA[a] = d[o + 2] | d[o + 3] << 8
        r.append((a, d[o + 2] | d[o + 3] << 8, d[o + 4:sig - INICIO - 1]))
        a = sig


def texto(b):
    return "".join(t for _, _, t in trozos(b))


def ordenes(b):
    """Una linea partida en ordenes: (desde, hasta, texto). El THEN y el ELSE tambien abren una."""
    corte, p = [0], list(trozos(b))
    for k, (i, z, t) in enumerate(p):
        if t == ":" and z == b"\x3a" and not en_literal(p, k):
            corte.append(i + 1)
        elif t == "ELSE":
            corte.append(i)
        elif t == "THEN":
            corte.append(i + 1)
    corte.append(len(b))
    return [(a, c, "".join(t for i, _, t in p if a <= i < c)) for a, c in zip(corte, corte[1:]) if c > a]


def en_literal(p, k):
    """Si la pieza k va entre comillas o en un comentario."""
    cita = False
    for _, z, t in p[:k]:
        if z == b"\x22":
            cita = not cita
        elif not cita and t in ("REM", "'") and z[-1:] in b"\x8f\xe6":
            return True
    return cita


def tokeniza(t):
    """Lo contrario: una linea de texto, sin el numero, a bytes, como la guardaria el BASIC al teclearla."""
    o, i, linea = b"", 0, False
    while i < len(t):
        c = t[i]
        if c == '"':
            f = t.find('"', i + 1)
            f = len(t) if f < 0 else f + 1
            o += bytes_de(t[i:f])
            i, linea = f, False
        elif c == "'":
            return o + b"\x3a\x8f\xe6" + bytes_de(t[i + 1:])
        elif t.startswith("&H", i):
            f = i + 2
            while f < len(t) and t[f] in "0123456789ABCDEF":
                f += 1
            o += b"\x0c" + int(t[i + 2:f], 16).to_bytes(2, "little")
            i = f
        elif t.startswith("&B", i):                                    # el binario se guarda tal cual, en letras
            f = i + 2
            while f < len(t) and t[f] in "01":
                f += 1
            o += t[i:f].encode()
            i = f
        elif t.startswith("&O", i):
            f = i + 2
            while f < len(t) and t[f] in "01234567":
                f += 1
            o += b"\x0b" + int(t[i + 2:f], 8).to_bytes(2, "little")
            i = f
        elif c.isdigit() or c == "." and t[i + 1:i + 2].isdigit():
            if o[-1:].isalpha() and not linea:                         # la cifra de un nombre de variable
                o += c.encode()
                i += 1
                continue
            f = i
            while f < len(t) and (t[f].isdigit() or t[f] == "."):
                f += 1
            n = t[i:f]
            if "." in n:
                e, m = n.split(".")
                e = e.lstrip("0")
                o += b"\x1d" + bytes([0x40 + len(e)]) + bytes.fromhex((e + m).ljust(6, "0"))
            elif linea:
                o += b"\x0e" + int(n).to_bytes(2, "little")
            else:
                n = int(n)
                o += bytes([0x11 + n]) if n < 10 else bytes([0x0F, n]) if n < 256 else b"\x1c" + n.to_bytes(2, "little")
            i = f
        else:
            for p, b in PALABRAS:
                if t.startswith(p, i):
                    i += len(p)
                    o += b"\x3a\xa1" if p == "ELSE" else b
                    linea = p in CON_LINEA or p == "ERL" or p == "=" and t[:i - 1].endswith("ERL")
                    if p == "REM":
                        return o + bytes_de(t[i:])
                    if p == "DATA":                                        # los datos, tal cual, hasta los dos puntos que no van entre comillas
                        f, q = i, False
                        while f < len(t) and (q or t[f] != ":"):
                            q ^= t[f] == '"'
                            f += 1
                        o += bytes_de(t[i:f])
                        i = f
                    break
            else:
                o += c.encode()
                i += 1
                linea = linea and c in ", "
    return o


def programa(t):
    """El texto entero (como el de src/warrior.bas) a los bytes del cartucho. Los saltos llevan ya la direccion de la linea en vez del
    numero, como los deja el BASIC al ejecutarlos; menos los de ON ERROR y ON STRIG."""
    q, a = [], INICIO
    for l in t.split("\n"):
        if l:
            n, _, r = l.partition(" ")
            b = tokeniza(r)
            q.append((a, int(n), b, r))
            a += 5 + len(b)
    donde = {n: a for a, n, _, _ in q}
    o = b""
    for a, n, b, r in q:
        z, k = b"", 0
        for _, y, _ in trozos(b):
            if y[0] == 0x0E and len(y) == 3:
                if k not in SIN_RESOLVER.get(n, ()):
                    y = b"\x0d" + (donde[y[1] | y[2] << 8] - 1).to_bytes(2, "little")
                k += 1
            z += y
        o += (a + 5 + len(b)).to_bytes(2, "little") + n.to_bytes(2, "little") + z + b"\0"
    return o + b"\0\0"


def leido():
    """El programa, tal como esta en el cartucho."""
    with open(os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "warrior.rom"), "rb") as f:
        return f.read()[INICIO - 0x8000:]


def listado():
    return "".join("%d %s\n" % (n, texto(b)) for _, n, b in lineas(leido())[0])


if __name__ == "__main__":
    if sys.argv[1:2] == ["bas"]:
        with open(sys.argv[2], "w", encoding="utf-8", newline="\n") as g:
            g.write(listado())
    else:
        sys.stdout.reconfigure(encoding="utf-8")
        sys.stdout.write(listado())
