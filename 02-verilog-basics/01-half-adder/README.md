# 01 — Half Adder

**Concept:** Dataflow modeling with `assign` + basic bitwise operators (`^`, `&`).

## Design

Half adder = XOR (sum) + AND (carry)

| a | b | carry | sum |
|---|---|-------|-----|
| 0 | 0 | 0 | 0 |
| 0 | 1 | 0 | 1 |
| 1 | 0 | 0 | 1 |
| 1 | 1 | 1 | 0 |

## Files

| File | Purpose |
|------|---------|
| `half_adder.v` | The design |
| `tb_half_adder.v` | Testbench (drives all 4 input combinations) |

## Run

```bash
iverilog -o sim.out half_adder.v tb_half_adder.v
vvp sim.out
gtkwave dump.vcd      # optional
```

## Expected Output

```
 time | a b | carry sum
------|-----|-----------
    0 | 0 0 |   0     0
   10 | 0 1 |   0     1
   20 | 1 0 |   0     1
   30 | 1 1 |   1     0
------|-----|-----------
Simulation complete.
```

## What I Learned
- `assign` creates continuous (combinational) logic
- Testbench has no ports; inputs are `reg`, outputs are `wire`
- `#10` = wait 10 time units
- `$dumpfile` / `$dumpvars` needed to see waves in GTKWave
- Exhaustive testing: 2 inputs → 2² = 4 test cases

## Next
Full Adder (built from two half adders + an OR gate) → `02-full-adder/`
