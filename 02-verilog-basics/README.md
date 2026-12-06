# 02 - Verilog Basics

**Purpose:** Learn Verilog HDL by coding + simulating. Every module must have a testbench.

## Learning Order
- [ ] Module, Ports, Instantiation
- [ ] Data Types: wire, reg, integer
- [ ] Operators, Always @(*), Always @(posedge clk)
- [ ] If-else, Case, For, While
- [ ] Combinational vs Sequential — Blocking vs Non-blocking (=)
- [ ] Testbench writing, $display, $finish, Clock generation
- [ ] Waveform analysis with GTKWave

## Projects in Order
1. Half Adder / Full Adder
2. MUX / Decoder
3. 4-bit Adder / ALU
4. D Flip-Flop / JK Flip-Flop
5. Counter / Shift Register
6. FSM — Sequence Detector
7. FIFO

## Folder Format (Per Topic)
```
02-verilog-basics/
└── 01-half-adder/
    ├── half_adder.v
    ├── tb_half_adder.v
    └── README.md  (what it does + waveform screenshot)
```

## Rule
No `.v` file without `tb_*.v`. No code without simulation result.
