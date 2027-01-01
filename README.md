# Warrior - commented disassembly

*(También [en español](README.es.md).)*

The commented disassembly of **Warrior** (ASCII, 1984) for the MSX, a 16 KB cartridge.

- **100 %** of the binary explained: 1,138 bytes of code and 15,246 of named data; not one byte unassigned.
- **41.0 %** of the instructions commented, 50 routines and labels.
- The listing reassembles into the dump **byte for byte** (`make verify`).
- All 2,352 rooms and the way to the dragon: [THE MAP](docs/THE-MAP.md).
- The 160 chests, translated: [THE THINGS](docs/THE-THINGS.md).
- Every picture and sound comes from reading the ROM or running it on an MSX emulated by us.

The site: <https://antxiko.github.io/Warrior-disassembly/>
(in Spanish: <https://antxiko.github.io/Warrior-disassembly/es/>).

## Rebuilding it

The image of the original is not distributed. Put yours in the root as `warrior.rom` (sha1 `9b4da763...`) and run `make`. The details are in [UNDER THE HOOD](docs/UNDER-THE-HOOD.md).

## Legal

The game belongs to its rights holders. The licence in `LICENSE` covers only the tools, comments, analysis and documentation here. See [LEGAL-NOTICE.md](LEGAL-NOTICE.md).
