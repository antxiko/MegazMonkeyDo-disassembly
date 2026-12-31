#!/usr/bin/env python3
"""El juego jugado con las teclas en tools/maquina.py, desde el arranque del disco. No se toca la memoria: solo los cursores y la barra.

    p = Partida()            pasa el rotulo con la barra y espera al primer menu
    p.elige(2)               baja a la segunda orden, aprieta la barra y espera al menu siguiente (o a lo que se le diga)
    p.juega(ACTO1)           varias seguidas
    p.f(5)                   F(5), uno de los avisos del programa
"""
import os
import sys

AQUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, AQUI)
import maquina as M  # noqa: E402

MENU, ELEGIDA = 1580, 1670
# la solucion: cada escena, que se elige y para que
CLASE = (1, 1, 1, 1, 3, 3, 1, 1)                                       # mirar delante dos veces, hablar dos, y mirar otra vez delante
SAMURAI = (3, 2, 2)                                                    # levantarse, y huir dos veces
PASILLO = (1, 1, 2, 2, 3)                                              # mirar dos veces, coger el extintor, quitarle el seguro y usarlo
AULA = (3,)                                                            # tirarselo
HOSPITAL = (1, 1, 1, 2)                                                # mirar tres veces y hablar
ACTO1 = CLASE + SAMURAI + PASILLO + AULA + HOSPITAL
CUARTO, HERMANA, ESCUELA, PARQUE, TIENDAS, EDIFICIOS = 1, 2, 3, 4, 5, 6
IR_CLASE = (4, ESCUELA, 2, 1, 3, 2, 3)                                 # al aula, salir de ella y a otro sitio
CON_HERMANA = (HERMANA, 2, 1, 1, 1, 1, 1, 5)                           # abrir, entrar, hablarle cuatro veces e irse
CON_SAMURAI = (CUARTO, 3, 3, 2, 2, 3, 2, 4)                            # quedarse quieto dos veces; hablar, hablar, concentrarse, hablar; irse
COMPRAS = (TIENDAS, 1, 1, 2, 3, 1, 2, 3, 3, 2, 2, 2, 3, 3)             # el mechero, la escopeta de aire y el petardo
PERRO = (1, 2, 2, 1, 2, 2, 1, 4)                                       # patada; encender el mechero y el petardo, abrirle la boca y meterselo
NINO = (PARQUE, 1, 1, 1, 2, 3, 3, 1, 4, 2, 3)                          # hablar con el, mirar arriba, hablar y huir
BIBLIOTECA = (ESCUELA, 2, 2)
KZ = (1, 2, 2, 1, 3) + (1, 1, 3, 1, 1) + (1, 3)                        # el libro; hablar, concentrarse y hablar; y negarse
ACTO2 = IR_CLASE + CON_HERMANA + CON_SAMURAI + COMPRAS + PERRO + NINO + BIBLIOTECA + KZ + (2, 3, EDIFICIOS)
CALLE = (1, 3, 3) + (1, 1, 1, 1, 2)                                    # mirar, huir dos veces; mirar cuatro y concentrarse
CASA = (2, 2, 1) + (3, 3) + (3, 3, 4) + (3, 1, 1)                      # concentrarse y cortar; a la sala, los dos armarios; arriba, concentrarse y mirar
ACTO3 = CALLE + CASA
ACTO4 = (4, 5) + (2, 2, 2, 2) + (4, 2) + (2,) + (1, 2, 3)              # cortar y concentrarse; hablar; clavar la espada; concentrarse; y los tres poderes
SOLUCION = ACTO1 + ACTO2 + ACTO3 + ACTO4


class Partida:
    def __init__(self, ciega=True, disco=None, hasta=MENU, fm=False):
        self.m = m = M.Maquina(disco, ciega=ciega, fm=fm)
        self.donde = None
        if hasta is None:
            return
        m.linea("AUTOEXEC.BAS", 545, tope=60000)
        m.tecla("espacio")
        m.linea("AUTOEXEC.BAS", 3000)
        m.tecla()
        self.espera(hasta)

    def espera(self, *lineas):
        self.donde = self.m.linea(None, *lineas, tope=90000)
        return self.donde

    def aprieta(self, k):
        """Elige la orden k del menu que hay delante, y para con ella elegida."""
        m = self.m
        assert self.donde == MENU, self.donde
        while m.valor("C1") != k:
            m.tecla("abajo")
            m.linea(None, 1650, tope=600)
            m.tecla()
            m.linea(None, MENU, tope=600)
        m.tecla("espacio")
        m.linea(None, ELEGIDA, tope=600)
        m.tecla()

    def elige(self, k, hasta=(MENU,)):
        self.aprieta(k)
        return self.espera(*hasta)

    def juega(self, ordenes):
        for k in ordenes:
            self.elige(k)
        return self

    def f(self, i):
        return self.m.valor("F", i)

    def menu(self):
        """Lo que se puede elegir."""
        import basic as B
        return [B.junta(B.letras(self.m.valor("CM$", i))) for i in range(1, self.m.valor("CM") + 1)]
