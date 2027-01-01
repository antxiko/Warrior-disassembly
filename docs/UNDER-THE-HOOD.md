# Under the hood

| | |
|---|---|
| Bytes explained | 16,384, 100% |
| Lines of BASIC | 106, all explained |
| Machine code | 1,138 bytes |
| The rest, BASIC program included | 15,246 bytes |
| Machine code instructions | 549 |
| Commented | 225, 41.0% |
| Routines and labels | 50 |
| sha1 of the dump | `9b4da7636809d5690d6bd5d782ffa3cf9f4c63ec` |

The game is **an MSX BASIC program**; the machine code only moves the map. The listing reassembles byte for byte, and the program as text, `src/warrior.bas`, gives the same bytes back. Of the machine code comments, 63 are written by hand; the rest say which variable or routine each thing is. The listing is in Spanish.

## One room, one byte

Half of the byte says what the wall is made of, out of sixteen kinds. The other half, **which of the sixteen ways of closing a room** (`pinta_los_muros`, 0xA225): each is another byte, with one bit per corner and one per side. That is how 2,352 rooms fit in 2.3 KB.

## Nine at a time

The warrior hardly moves: it is the map that runs. The game builds in memory **the room you are in and the eight around it** (`USR4_monta_nueve_habitaciones`, 0xA0E8), and shows a window of 16 by 16 tiles. It only builds them again when you change rooms, which is why there is a little hitch.

## The floor adds up to 846

To know whether you can walk, the BASIC looks at the warrior's four corners. The floor is four tiles that repeat, 210, 211, 212 and 213, and going three by three you always land on one of each. So it is enough to **add them up: if they do not make 846, there is a wall**.

## Fat letters

The letters are the MSX's own, **fattened at start-up**: every dot is painted together with its neighbour. And "Warrior" is made of altered characters, which the program types as if they were katakana.

## The final drawing

It is 461 triplets of bytes: an X, a Y and whether to lift the pencil. The BASIC joins them with lines and then fills the background.

## What was checked

- The map we draw is the same one the cartridge builds, tile by tile, in the rooms we compared.
- The fights and the dragon were done in the running game, by placing the warrior in the room and changing the numbers.
- The list of things comes from the program's data, and the limits from its formula.
- Saving and loading on tape: read, not tried.
- It has not been tried on a real MSX.
