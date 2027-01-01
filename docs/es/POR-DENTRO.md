# Por dentro

| | |
|---|---|
| Bytes explicados | 16.384, el 100 % |
| Líneas de BASIC | 106, todas explicadas |
| Código máquina | 1.138 bytes |
| Lo demás, programa en BASIC incluido | 15.246 bytes |
| Instrucciones en código máquina | 549 |
| Comentadas | 225, el 41,0 % |
| Rutinas y etiquetas | 50 |
| sha1 del volcado | `9b4da7636809d5690d6bd5d782ffa3cf9f4c63ec` |

El juego es **un programa en MSX BASIC**; el código máquina solo corre el mapa. El listado reensambla byte a byte, y el programa en texto, `src/warrior.bas`, vuelve a dar los mismos bytes. De los comentarios del código máquina, 63 están escritos a mano; el resto dicen qué variable o qué rutina es cada cosa.

## Una habitación, un byte

La mitad del byte dice de qué es el muro, de dieciséis clases. La otra mitad, **cuál de las dieciséis maneras de cerrar la habitación** (`pinta_los_muros`, 0xA225): cada una es otro byte, con un bit por esquina y otro por lado. Las 2.352 habitaciones caben así en 2,3 KB.

## Nueve a la vez

El guerrero casi no se mueve: lo que corre es el mapa. El juego monta en la memoria **la habitación en la que está y las ocho de alrededor** (`USR4_monta_nueve_habitaciones`, 0xA0E8), y va enseñando un cuadro de 16 por 16 casillas. Solo vuelve a montarlas al cambiar de habitación; por eso da un tironcito.

## El suelo suma 846

Para saber si puede andar, el BASIC mira las cuatro esquinas del guerrero. El suelo son cuatro casillas que se repiten, 210, 211, 212 y 213, y al ir de tres en tres siempre cae una de cada. Así que basta con **sumarlas: si no dan 846, hay un muro**.

## Letras gordas

Las letras son las del MSX, **engordadas al arrancar**: cada punto se pinta con el de al lado. Y «Warrior» está hecho con caracteres cambiados, que en el programa se escriben como si fueran katakana.

## El dibujo del final

Son 461 ternas de bytes: una X, una Y y si se levanta el lápiz. El BASIC las une con rayas y luego rellena el fondo.

## Qué se ha comprobado

- El mapa que dibujamos es el mismo que monta el cartucho, casilla a casilla, en las habitaciones que hemos comparado.
- Las peleas y el dragón están hechos en el juego en marcha, poniendo al guerrero en la habitación y cambiándole los números.
- La lista de cosas sale de los datos del programa, y los límites de su fórmula.
- Guardar y cargar en cinta: leído, no probado.
- No está probado en un MSX de verdad.
