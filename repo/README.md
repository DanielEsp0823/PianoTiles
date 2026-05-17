# Piano Tiles — FPGA Implementation (CECS 361 Final Project)

A hardware implementation of *Piano Tiles* for the Digilent **Nexys A7-100T** FPGA
board, written in Verilog. Tiles scroll down a VGA display; the player hits the
matching button as each tile crosses a target line. Score is tracked on the
seven-segment display, and an RGB LED gives per-button feedback.

The system has two states selected at the top level: a **menu** for choosing
game speed, and the **game** itself. A single `start_game` signal multiplexes the
VGA output between the two.

## Hardware

| Item        | Detail                                |
|-------------|---------------------------------------|
| Board       | Digilent Nexys A7-100T (Artix-7)      |
| Clock       | 100 MHz onboard oscillator            |
| Display     | VGA, 640×480 @ 60 Hz                  |
| Inputs      | 7 push buttons (4 game lanes + up/down/select) |
| Outputs     | VGA, 8-digit seven-segment, RGB LED   |

## Repository Layout

```
src/           Synthesizable RTL
tb/            Testbenches (simulation only)
constraints/   Vivado XDC pin/timing constraints
docs/          Project report and presentation slides
```

## Module Overview

| Module           | Role                                                       |
|------------------|------------------------------------------------------------|
| `top`            | Top level — wires menu, game, display mux, RGB LED logic   |
| `menu`           | Speed-select menu state machine + its VGA rendering        |
| `piano_tiles`    | Core game logic, tile motion, collision/score, VGA render  |
| `vga_sync`       | 640×480 VGA timing generator (sync pulses, pixel counters) |
| `text_renderer`  | Maps an ASCII char + pixel coords to an RGB pixel          |
| `font_rom`       | 128-character, 16×16 bitmap font ROM                       |
| `button_handler` | Wraps `debounce` for all 7 buttons + reset stabilization   |
| `debounce`       | Single-button debounce counter                             |
| `multiplexer`    | Time-multiplexes the four BCD digits onto the 7-seg display|
| `split_score`    | Splits a 12-bit score into four BCD digits                 |
| `BCD7seg`        | BCD digit → seven-segment encoding                         |

## Build (Vivado)

1. Create a new RTL project targeting part **`xc7a100tcsg324-1`**.
2. Add all files in `src/` as design sources.
3. Add `constraints/MENU.xdc` as a constraint file.
4. Set `top` as the top module.
5. Generate bitstream and program the board.

To simulate a module, add the matching file from `tb/` as a simulation source
and set it as the simulation top.

> Vivado-generated files (`.runs/`, `.cache/`, `.jou`, `.log`, bitstreams, etc.)
> are intentionally excluded via `.gitignore` — they are large, machine-specific,
> and fully regenerable from the sources here.

## Controls

- **Up / Down** — move the menu selection
- **Select** — start the game at the chosen speed
- **Four lane buttons** — hit the tile in the corresponding lane as it crosses
  the target line

## Documentation

See [`docs/`](docs/) for the full project report and presentation slides.
