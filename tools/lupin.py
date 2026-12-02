#!/usr/bin/env python3
"""El cartucho ejecutado de verdad: tools/ejecuta.py (Z80 + V9938 + la
interrupcion por cuadro) con el mapper de ESTE cartucho, el ASCII8.

ASCII8: escribir en 0x6000-0x67FF pone el banco de 0x4000, en 0x6800-0x6FFF
el de 0x6000, en 0x7000-0x77FF el de 0x8000 y en 0x7800-0x7FFF el de 0xA000.
Lo demas de 0x4000-0xBFFF es ROM y no se escribe. Al encender, los cuatro
registros valen 0 (el cartucho pone los suyos en INIT).

Uso como modulo:
    p = Lupin(rom); p.arranca_cartucho(0x4048); p.cuadros(300); p.foto().save(...)
Uso como programa:
    lupin.py <rom> <cuadros> <png>     arranca, corre y saca la foto
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
from ejecuta import Partida             # noqa: E402

INIT = 0x4011
RANURA = {0x6000: 0x4000, 0x6800: 0x6000, 0x7000: 0x8000, 0x7800: 0xA000}


class _Llegue(Exception):
    """El programa ha llegado al punto que se esperaba (Lupin.hasta)."""


class Lupin(Partida):
    def __init__(self, rom):
        super().__init__(rom, msx2=True)
        for ventana in (0x4000, 0x6000, 0x8000, 0xA000):
            self.pon_banco(ventana, 0)
        self.escrituras_mapper = []      # (pc, ranura, banco)

    def _escribir(self, d, v):
        d &= 0xFFFF
        v &= 0xFF
        if 0x4000 <= d < 0xC000:
            if 0x6000 <= d < 0x8000:
                r = RANURA[d & 0xF800]
                self.pon_banco(r, v)
                if self.apunta:
                    self.escrituras_mapper.append((self._op, r, v))
            return
        self.mem[d] = v


    def hasta(self, pc, tope=20000):
        """Corre cuadros hasta que el programa pasa por pc (un punto del
        listado, nunca un numero de cuadros) y se para ANTES de ejecutar esa
        instruccion, a media cuadro: lo que quede de el se corre en la
        siguiente llamada. Devuelve el cuadro."""
        orig = self.paso

        def paso():
            if self.pc == pc:
                raise _Llegue
            orig()
        self.paso = paso
        try:
            while True:
                if self.cuadro > tope:
                    raise RuntimeError("no pasa por %04X en %d cuadros" % (pc, tope))
                self.cuadros(1)
        except _Llegue:
            return self.cuadro
        finally:
            del self.paso


# Lo que pide el juego para empezar a jugar, leido en el listado:
#  - p00:4930 (el logo, sube y baja la paleta): espacio (C198 bit 0, de
#    p00:49E1: fila 8 bit 0) sale por p00:4993 al menu.
#  - p00:5E6D (el menu, DEDB = opcion 0/1): espacio con la opcion 0 pone
#    DAB1 = 1 y salta a p01:649B, la partida.
ESPACIO = (8, 0xFE)


def a_la_partida(p):
    """Del encendido a la partida con el guion de arriba."""
    p.hasta(0x493E)
    p.teclas[ESPACIO[0]] = ESPACIO[1]
    p.hasta(0x4993)
    p.teclas.clear()
    p.hasta(0x5E97)
    p.teclas[ESPACIO[0]] = ESPACIO[1]
    p.hasta(0x5EEA)
    p.teclas.clear()
    return p.hasta(0x649B)


def main(argv):
    rom = open(argv[1], "rb").read()
    p = Lupin(rom)
    p.arranca_cartucho(INIT)
    p.cuadros(int(argv[2]))
    p.foto().save(argv[3])
    print("cuadro %d pc %04X bancos %s" % (p.cuadro, p.pc, p.bancos))


if __name__ == "__main__":
    main(sys.argv)
