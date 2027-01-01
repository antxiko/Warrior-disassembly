"""El cartucho ejecutado. Hace falta la BIOS de un MSX1 japones (variable MSX_BIOS)."""
import os
import sys
import unittest

RAIZ = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(RAIZ, "tools"))
import partida as J  # noqa: E402


class Juego(unittest.TestCase):
    def test_las_habitaciones_dibujadas_son_las_del_cartucho(self):
        """Las nueve que monta la rutina A0E8h en E000h, contra las nuestras, en cinco sitios; sin contar los cofres."""
        p = J.Partida()
        m = p.m.mem
        for x, y in ((23, 15), (0, 0), (41, 41), (10, 30), (46, 20)):
            p.ponlo(x, y)
            for f in range(3):
                for c in range(3):
                    h = J.habitacion(x + c, y + f)
                    for r in range(16):
                        b = 0xE000 + 0x300 * f + 16 * c + 48 * r
                        suyo = [0xD3 if v == 0xB0 and h[r][k] >= 0xD2 else v for k, v in enumerate(m[b:b + 16])]
                        self.assertEqual(suyo, h[r], (x, y, f, c, r))

    def test_se_llega_a_todo(self):
        d = J.camino()
        h = {(x // 16, y // 16) for x, y in d}
        self.assertEqual([q for q in J.cosas() + J.monstruos() if (q[0] + 1, q[1] + 1) not in h], [])
        self.assertEqual(len(J.hasta_el_dragon(d)) - 1, 3401)

    def test_el_primer_cofre_es_leche(self):
        p = J.Partida()
        antes = p.m.lista("D%", 0)
        p.m.pulsa("arriba")
        p.linea(770, 800, tope=900)
        p.m.pulsa()
        p.linea(630)
        self.assertIn(p.m.lista("D%", 0) - antes, (3, 4, 5))


if __name__ == "__main__":
    unittest.main()
