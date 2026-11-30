# 4-Bit ALU using Verilog HDL

A combinational 4-bit Arithmetic Logic Unit (ALU), based on the provided ALU design and CircuitVerse schematic. The design is simulated on EDA Playground using Icarus Verilog and EPWave.

## Operations

| `Op` | Function |
|---|---|
| `000` | Addition |
| `001` | Subtraction |
| `010` | AND |
| `011` | OR |
| `100` | XOR |
| `101` | NOT A |
| `110` | Logical left shift |
| `111` | Logical right shift |

## Interface

- Inputs: `A[3:0]`, `B[3:0]`, `Op[2:0]`
- Outputs: `Res[3:0]`, `Co`, `Overflow`, `Zero`

For subtraction, `Co=1` indicates no borrow. `Overflow` is the signed 4-bit arithmetic overflow flag. `Zero=1` when `Res` is zero.

## Files

- `ALU_4bit.v` — synthesizable combinational ALU
- `tb_ALU_4bit.v` — simulation testbench with 10 test vectors and self-checking output
- `ALU_schematic.png` — project schematic screenshot
- `ALU_waveform.png` — EPWave simulation screenshot

## Run on EDA Playground

1. Select **Verilog** and **Icarus Verilog**.
2. Paste `ALU_4bit.v` into the Design pane.
3. Paste `tb_ALU_4bit.v` into the Testbench pane.
4. Enable **Open EPWave after run** and click **Run**.
5. In EPWave, click **Get Signals**, select `tb_ALU_4bit`, then **Append All**.

The testbench writes `dump.vcd` and reports PASS/FAIL checks in the simulator console.

## Author

Poovitha Swaminathan
