"""Lo que el reensamblado no puede cazar. Sin numpy ni PIL ni BIOS: solo la ROM y el listado."""
import collections
import hashlib
import json
import os
import re
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import basic as B  # noqa: E402
import listado as L  # noqa: E402


def lee(*r):
    with open(os.path.join(RAIZ, *r), encoding="utf-8") as f:
        return f.read()


with open(os.path.join(RAIZ, "warrior.rom"), "rb") as _f:
    ROM = _f.read()
ASM, NOTAS = lee("src", "warrior.asm"), lee("src", "warrior.notes")
INS = [(int(m.group(2), 16), ";" in m.group(3)) for m in re.finditer(r"^\t(?!def[bwms])([^;\n]+?)\s*;([0-9a-f]{4})(.*)$", ASM, re.M)]
DATOS = [(int(a, 16), int(b, 16)) for a, b in re.findall(r"^D 0x([0-9A-F]{4}) 0x([0-9A-F]{4})", NOTAS, re.M)]
LS = B.lineas(B.leido())[0]
TEXTO = {n: B.texto(b) for _, n, b in LS}


class Listado(unittest.TestCase):
    def test_la_rom(self):
        self.assertEqual(hashlib.sha1(ROM).hexdigest(), "9b4da7636809d5690d6bd5d782ffa3cf9f4c63ec")
        self.assertEqual((ROM[0x10] | ROM[0x11] << 8, ROM[0x3EE0:0x3EE9]), (0xBEE0, b"ASCII-MSX"))

    def test_cuarenta_por_ciento_comentado(self):
        self.assertGreaterEqual(100 * sum(c for _, c in INS), 40 * len(INS))

    def test_las_llamadas_tienen_nombre(self):
        self.assertEqual(re.findall(r"call (?:n?[zc],|p[oe]?,|m,)?L_[0-9A-F]{4}", ASM), [])

    def test_notas_en_su_sitio(self):
        donde, hay = [int(x, 16) for x in re.findall(r"^C 0x([0-9A-F]{4})", NOTAS, re.M)], {a for a, _ in INS}
        self.assertEqual([hex(d) for d in donde if d not in hay], [])
        self.assertEqual([hex(d) for d, n in collections.Counter(donde).items() if n > 1], [])

    def test_ni_un_byte_sin_explicar(self):
        dueno = bytearray(0x4000)
        for k, a, b in json.loads(lee("work", "warrior.trace.json"))["blocks"]:
            if k == "c":
                dueno[a - 0x8000:b - 0x8000] = b"\x01" * (b - a)
        for a, b in DATOS:
            self.assertFalse(any(dueno[a - 0x8000:b - 0x8000]), hex(a))
            dueno[a - 0x8000:b - 0x8000] = b"\x02" * (b - a)
        self.assertEqual(dueno.count(0), 0)

    def test_el_basic_da_los_mismos_bytes(self):
        t = B.programa(lee("src", "warrior.bas"))
        self.assertEqual((len(t), t), (7148, B.leido()[:len(t)]))
        self.assertEqual([n for n in TEXTO if n not in L.notas()[2]], [])

    def test_el_dinero_no_lo_lee_nadie(self):
        """D(4) solo sale en la linea del marcador; las demas recorren los seis numeros."""
        self.assertEqual([n for n, t in TEXTO.items() if "D(4)" in t], [1000])

    def test_H_no_existe(self):
        self.assertIn("PRINTH:", TEXTO[1600])
        self.assertEqual([n for n, t in TEXTO.items() if re.search(r"(?<![A-Z$])H=", t)], [])

    def test_cofres_y_monstruos(self):
        c = [ROM[0x1D00 + 3 * k + 2] for k in range(160)]
        m = [ROM[0x1F00 + 3 * k + 2] for k in range(85)]
        self.assertEqual((min(c), max(c), sum(x in (18, 19, 20) for x in c)), (1, 34, 15))
        self.assertEqual((m.count(20), len([x for x in m if 1 <= x <= 19])), (1, 84))

    def test_el_fuente_que_quedo(self):
        self.assertIn(b"WRTPTN:PUSH AF", ROM[0x2F00:0x3000])


if __name__ == "__main__":
    unittest.main()
