# Traffic Light Controller on DE10-Lite FPGA

**A pedestrian-aware traffic light controller in Verilog, running on an Intel MAX 10 FPGA (Terasic DE10-Lite).**
It cycles Red → Amber → Green → Amber with a live countdown on the seven-segment displays, flashes Green for the final 3 seconds, and extends the next Red phase when a pedestrian presses the button.

![Language](https://img.shields.io/badge/HDL-Verilog-5C2D91?style=flat-square)
![Board](https://img.shields.io/badge/Board-DE10--Lite_(MAX_10)-0071C5?style=flat-square)
![Tools](https://img.shields.io/badge/Tools-Quartus_Prime_22.1_%7C_ModelSim-333333?style=flat-square)
![Testbenches](https://img.shields.io/badge/Testbenches-19-2EA44F?style=flat-square)

<!-- Demo: drag a short video or GIF of the board running into this spot when editing on GitHub -->

---

## Features

- **4-state finite state machine:** Red → Amber → Green → Amber
- **Timed phases:** Red 10 s, Amber 3 s, Green 10 s, and Red 15 s when a pedestrian has requested to cross
- **Pedestrian request latch:** a press of KEY1 is stored, shows **`P`** on HEX2, and extends the *next* Red phase. The request clears automatically once it has been served.
- **Flashing Green:** solid from 10 to 4, flashing at 3, 2 and 1 to warn that the phase is ending
- **Six seven-segment displays:** the phase name (`rEd` / `Abr` / `Grn`), the pedestrian indicator and a two-digit countdown
- **Mostly structural design:** the counter, comparator, multiplexers, adder/subtractor and registers are built from gate-level primitives (XNOR/AND/OR/NOT and D flip-flops), not behavioural shortcuts

## Display layout

| HEX5 | HEX4 | HEX3 | HEX2 | HEX1 | HEX0 |
|:---:|:---:|:---:|:---:|:---:|:---:|
| `r` | `E` | `d` | `P` | `1` | `5` |
| `A` | `b` | `r` |  | `0` | `3` |
| `G` | `r` | `n` |  | `1` | `0` |

*Example frames: Red with a pedestrian request at 15 s; Amber at 3 s; Green at 10 s. The displays are active-low (0 = segment on).*

## Architecture

![Top-level RTL](docs/top-level-rtl.png)

```mermaid
stateDiagram-v2
    direction LR
    [*] --> Red: rst_n
    Red --> AmberA: 10 s or 15 s
    AmberA --> Green: 3 s
    Green --> AmberB: 10 s
    AmberB --> Red: 3 s, apply pedestrian request
    note right of Red
      10 s normally
      15 s if a pedestrian request is active
    end note
```

| Module | Role |
|---|---|
| **`MainCode`** | Top-level entity that wires every module together and maps it to the board's I/O |
| **`ClockDivider`** | Divides the 50 MHz board clock into a 1 Hz phase clock and a 2 Hz blink clock |
| **`CoreLogic`** | FSM: 2-bit state register, phase-length selection (10 / 3 / 15 s), and outputs a 6-bit `ControlSignal` = `{State[1:0], Count[3:0]}` |
| **`CounterUnit`** | Phase counter: incrementer → `ComparatorGE4` → `Mux2to1_4bit` → `Register4`; wraps to 0 when `Count ≥ Setting` |
| **`PedestrianRequestLatch`** | Holds the button press in a D flip-flop until the extended Red phase ends |
| **`Decoder`** | Turns `ControlSignal` into the Red/Amber/Green LEDs; converts the up-count into a countdown using a two's-complement subtractor (`limit + ~count + 1`) |
| **`GreenBlinkControl`** | Uses `Count[3]` and `Count[2]` to detect the last 3 seconds, then a mux switches Green between solid and the 2 Hz blink clock |
| **`SevenSegDisplay`** | `binary_to_bcd` → `bcd_to_7seg` for the countdown, plus `LightTextDisplay` for the phase text and `P` |

**Building blocks:** `OneBitFullAdder`, `FourBitFullAdder`, `ComparatorGE4`, `Mux2to1_1bit`, `Mux2to1_4bit`, `DFF_1bit`, `Register4`, `StateDecode`

<details>
<summary><b>Gate-level views of key blocks</b></summary>

**ComparatorGE4:** XNOR gates check equality bit by bit; AND gates check greater-than; an OR combines the results

![ComparatorGE4](docs/comparator-ge4.jpg)

**GreenBlinkControl**

![GreenBlinkControl](docs/green-blink-control.jpg)

**SevenSegDisplay**

![SevenSegDisplay](docs/seven-seg-display.jpg)

</details>

## Verification

Every module has its own testbench (19 in total, in `TestBench Files/`), simulated in ModelSim before testing on the board.

| Testbench | What it checks |
|---|---|
| `CounterUnit_tb` | Counts 0 to 9 with `Setting = 9`; wraps early when `Setting = 3`; `rst_n = 0` forces the count to `0000` |
| `Decoder_tb` | `00_0000` → Red, 10 · `01_0000` → Amber, 3 · `10_0000` → Green, 10 · PedActive + Red → 15 |
| `CoreLogic_tb` / `MainCode_tb` | Full phase sequence, pedestrian extension, request clearing |
| Block-level testbenches | Adders, comparator, muxes, flip-flops, BCD conversion, seven-segment decoding, blink control |

**CounterUnit simulation**

![CounterUnit waveform](docs/counterunit-waveform.jpg)

**Decoder simulation**

![Decoder waveform](docs/decoder-waveform.jpg)

## Hardware and pin mapping

**Device:** Intel MAX 10 `10M50DAF484C6GES` on the Terasic DE10-Lite
**Resources used:** 128 logic elements (< 1%), 58 registers, 48 I/O pins

| Signal | Board I/O | Pin |
|---|---|---|
| `CLK_50MHz` | 50 MHz oscillator | P11 |
| `rst_n` | SW0 (active-low reset) | C10 |
| `PedButton` | KEY1 (active-low push button) | A7 |
| `Red` / `Amber` / `Green` | LEDR0 / LEDR1 / LEDR2 | A8 / A9 / A10 |
| `HexL` / `HexH` | HEX0 / HEX1: countdown | C14… / C18… |
| `HexT2` | HEX2: pedestrian `P` | B20… |
| `HexT3` / `HexT4` / `HexT5` | HEX3 to HEX5: phase text | F21… / F18… / J20… |

The full assignments are in `ELEC2665S2Project.qsf`.

## Running it

1. Open `ELEC2665S2Project.qpf` in **Quartus Prime Lite 22.1** (top-level entity: `MainCode`).
2. Compile, or use the prebuilt `output_files/ELEC2665S2Project.sof`.
3. Use **Tools → Programmer** to load the `.sof` onto the DE10-Lite over USB-Blaster.
4. Set **SW0 high** to start (low = reset). Press **KEY1** to request a pedestrian crossing.

To simulate, run any testbench in `TestBench Files/` with ModelSim/Questa, using the sources in `Verilog Files/`.

## Repository structure

```
├── Verilog Files/        # design modules (top level: MainCode.v)
├── TestBench Files/      # one testbench per module
├── output_files/         # compiled .sof / .pof and Quartus reports
├── docs/                 # diagrams and simulation screenshots
├── ELEC2665S2Project.qpf # Quartus project
└── ELEC2665S2Project.qsf # device and pin assignments
```

---

**Mortadha Rupani** · BEng Electronics and Computer Engineering, University of Leeds
ELEC2665 Microprocessors and Programmable Logic, semester 2 project (2025/26)
