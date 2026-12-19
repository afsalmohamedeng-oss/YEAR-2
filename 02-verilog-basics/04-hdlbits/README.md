# HDLBits Practice Log

**Platform:** https://hdlbits.01xz.net/
**Started:** December 2026
**Goal:** 150+ problems solved before the NPTEL Verilog lectures end

This folder is my daily practice log. Every problem I solve gets its solution saved here as a `.v` file, so I have proof of work and a personal reference library.

---

## Progress

| Date | Problems solved | Cumulative | Notes |
|------|-----------------|------------|-------|
| 2026-12-08 | 3 | **3** | Getting Started + Basics (Wire, GND, NOR) — all passed on first submit |
| 2026-12-09 | 5 | **8** | Truth-table-to-logic (5 problems) + designed a 2:1 MUX |

**Running total: 8 / 150**

---

## Log Format (I use this for every session)

```
### YYYY-MM-DD — <section name>
- <problem name> ✅ first try / ⚠️ took N attempts
  - what the problem taught me
  - the mistake I made (if any)
```

---

## Solutions

| Problem | File | Concept |
|---------|------|---------|
| Getting Started | `01-getting-started.v` | module + output port |
| Wire | `02-wire.v` | continuous assign, wire as a connection |
| GND | `03-gnd.v` | constant 0 assignment |
| NOR | `04-nor.v` | gate from ~ and \|, operator precedence |
| Truth table → logic (×5) | `05-truth-table-to-logic.v` | **sum-of-products method** |
| 2:1 MUX | `06-mux-2to1.v` | ternary, boolean, and if/else versions + 4:1 MUX |
| 7458 | `07-7458.v` | combine AND and OR gates; passed on HDLBits |

---

## The big skill I learned: Truth Table → Circuit

Three steps, works every time:

1. **Find every row where the output is 1**
2. **Write an AND term for each** — a `0` input becomes `~x`, a `1` input becomes `x`
3. **OR all the terms together**

That's sum-of-products. It always gives a correct (if not minimal) circuit.

Minimisation is the K-map step — merging terms that differ in only one variable.
I did that by hand in `05-truth-table-to-logic.v`: `(~x & y & ~z) | (~x & y & z)` → `(~x & y)`.

---

## Why the 2:1 MUX matters

- It's the building block of **every FPGA LUT**(lookup table)
- It's a real **standard cell** in every PDK — you will place MUX2X1 cells in Physical Design
- Every `if/else` in RTL synthesises into MUXes
- `out = sel ? b : a` is literally a hardware `if`

I wrote **three different versions** of the MUX in `06-mux-2to1.v` and a testbench (`tb_mux2.v`) that proves all three agree on all 8 input combinations. That was my first taste of equivalence checking.

---

## The rule I follow

> **Read the reference solution after passing — not before.**

If I look at the answer first, I learn nothing. Solve → submit → pass → *then* compare against the reference to see if there was a cleaner way.

---

## Next up

- Vectors and vector slicing (`[7:0]`, `[3:0] x [7:0] y`)
- Modules: Hierarchy (instantiation — Full Adder from two Half Adders)
- Procedures (always blocks)
- K-map minimisation practice: given a truth table, minimise *before* coding

## Mistakes I want to remember

- `out` must be declared **`reg`** (or `logic`) if it is assigned inside an `always` block.
  `output out; always @(*) out = ...;` will not compile.
- `~` binds tighter than `|` — always parenthesise: `~(a | b)`, never `~a | b`.
