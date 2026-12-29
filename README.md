# Verilog practice

Small designs I wrote and simulated on EDA Playground while learning digital design.

| Folder | Design | Result in simulation |
|---|---|---|
| `alu-16bit` | 16-operation ALU | prints each operation's output |
| `serial-parity-detector` | FSM tracking odd/even number of 1s | waveform and monitor output |
| `traffic-light-fsm` | 3-state traffic light | cycles green, yellow, red |
| `repeated-addition-multiplier` | datapath and controller | 17 x 5 = 85 |
| `mips32-pipeline` | 5-stage, two-phase-clock MIPS32 subset | R1..R5 = 10, 20, 25, 30, 55 |

## Run (Icarus Verilog)
    cd <folder>
    iverilog -g2012 -o sim design.sv testbench.sv && vvp sim

The testbenches print values for inspection; they are not self-checking.

## Known limitations
- The multiplier's controller has no reset.
- The MIPS32 pipeline has no hazard detection; the test program inserts dummy instructions.
