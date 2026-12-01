# 4-Bit ALU Using Verilog HDL

A combinational 4-bit Arithmetic Logic Unit implemented in behavioral Verilog HDL. It supports six operations and includes a self-checking testbench.

## Features
- 4-bit operands `A` and `B`; 3-bit selector `S`
- 4-bit result `Y` and one-bit `Carry`
- Addition, subtraction, AND, OR, XOR and NOT A
- 17 self-checking test vectors
- VCD waveform output for GTKWave / EPWave

## Operation table
| `S` | Operation | Result | `Carry` |
|---|---|---|---|
| `000` | Addition | `A + B` | Carry-out |
| `001` | Subtraction | `A - B` | Borrow (`1` when `A < B`) |
| `010` | AND | `A & B` | 0 |
| `011` | OR | `A \| B` | 0 |
| `100` | XOR | `A ^ B` | 0 |
| `101` | NOT A | `~A` | 0 |
| `110`, `111` | Unused | `0000` | 0 |

**Important:** For subtraction, `Carry` is defined as a borrow indicator, rather than the no-borrow convention used in some processors.

## Repository structure
```text
4bit-alu-verilog/
├── src/alu_4bit.v
├── tb/alu_4bit_tb.v
├── sim/expected_output.txt
├── docs/project_report.md
├── docs/4bit_ALU_Project_Report.pdf
├── .gitignore
├── LICENSE
└── README.md
```

## Simulate locally
Install Icarus Verilog, then run from the repository root:
```bash
iverilog -g2005 -o alu_sim src/alu_4bit.v tb/alu_4bit_tb.v
vvp alu_sim
gtkwave alu_4bit.vcd
```
The first two commands run the testbench. The last command is optional and opens the waveform if GTKWave is installed. A successful run should report:
```text
Tests run: 17   Errors: 0
RESULT: ALL TESTS PASSED
```

## Simulate on EDA Playground
1. Open https://edaplayground.com/.
2. Paste `src/alu_4bit.v` in the design pane.
3. Paste `tb/alu_4bit_tb.v` in the testbench pane.
4. Select Icarus Verilog and run.
5. Review the console and open the waveform viewer if enabled.

## Example (A = 0101, B = 0011)
| Select | Operation | Result | Carry |
|---|---|---|---|
| `000` | ADD | `1000` | 0 |
| `001` | SUB | `0010` | 0 |
| `010` | AND | `0001` | 0 |
| `011` | OR | `0111` | 0 |
| `100` | XOR | `0110` | 0 |
| `101` | NOT A | `1010` | 0 |

## Verification
The 17 test vectors cover the six basic operations, addition carry cases, subtraction borrow/equal cases, logic examples and both unused selector values. The testbench compares outputs with `!==` to detect unknown values as well.

## Future scope
- Add zero, negative and signed-overflow flags.
- Add shift and rotate operations.
- Parameterize the data width.
- Synthesize and test on an FPGA board.

## Report
See [PDF report](docs/4bit_ALU_Project_Report.pdf) and [Markdown report](docs/project_report.md).

## License
MIT. See [LICENSE](LICENSE).
