# How to Run Your First Verilog Simulation

Every project in this folder follows the same 3-step pattern. Learn it once, use it forever.

## The 3 Steps

```
1. Write design  (.v)      →  what the circuit does
2. Write testbench (tb_*.v) →  how you test it (no ports, generates inputs)
3. Compile + run + view     →  iverilog → vvp → gtkwave
```

## Step-by-step

```bash
cd 02-verilog-basics/01-half-adder

# 1. Compile design + testbench together
iverilog -o sim.out half_adder.v tb_half_adder.v

# 2. Run the simulation
vvp sim.out

# 3. View waveform (optional but do it — this is how you debug)
gtkwave dump.vcd
```

You should see this in the terminal:

```
 time=0  a=0 b=0 | sum=0 carry=0
 time=10 a=0 b=1 | sum=1 carry=0
 time=20 a=1 b=0 | sum=1 carry=0
 time=30 a=1 b=1 | sum=0 carry=1
```

## Understanding the output

| Piece | Meaning |
|-------|---------|
| `time=0` | Simulation time in ns |
| `a=0 b=0` | Inputs you drove from the testbench |
| `sum=0 carry=0` | Outputs your design produced |

If the outputs match the truth table → **your design is correct.**

## The truth table you're checking

| a | b | carry | sum |
|---|---|-------|-----|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 0 |

## Golden rules for the whole year

1. **Never write a `.v` without a `tb_*.v`.** Code without proof is worthless.
2. **Always dump the waveform** (`$dumpfile` / `$dumpvars`). Verify visually, not by hope.
3. **Always test all input combinations** — 4 rows for 2 inputs, 8 for 3, and so on.
4. **Commit after each working module.** Small commits = visible progress graph.
5. **Put the terminal output in the README of each project.** It's your proof of work.

## Makefile shortcut (optional)

```bash
make        # compile + run
make wave   # open gtkwave
make clean  # remove sim.out and dump.vcd
```
