// ============================================================
//  HDLBits — Truth Table → Logic  (the method, 5 problems)
//  Date: Dec 2026
//
//  The skill I practised today: given ONLY a truth table,
//  write the circuit. This is the single most useful skill in
//  digital design. Every problem is solvable with 3 steps.
//
//  ------------------------------------------------------------
//  THE 3-STEP METHOD (sum of products / minterms)
//  ------------------------------------------------------------
//  Step 1: Find every row where output f = 1.
//  Step 2: Write a product term (AND) for each of those rows.
//            a 0 in the input  ->  ~x
//            a 1 in the input  ->   x
//  Step 3: OR all the product terms together.
//
//  That gives you a correct circuit every single time.
//  It may not be minimal (K-map does that), but correctness first.
//
//  ------------------------------------------------------------
//  WORKED EXAMPLE 1 — 2-input, f = 1 only for 01 and 10
//  ------------------------------------------------------------
//    a b | f
//    0 0 | 0
//    0 1 | 1     -> ~a &  b
//    1 0 | 1     ->  a & ~b
//    1 1 | 0
//
//    f = (~a & b) | (a & ~b)     <- this is XOR, recognised after the fact
//
//  ------------------------------------------------------------
//  WORKED EXAMPLE 2 — 3-input, f = 1 for 010, 011, 110
//  ------------------------------------------------------------
//    x y z | f
//    0 0 0 | 0
//    0 0 1 | 0
//    0 1 0 | 1     -> ~x &  y & ~z
//    0 1 1 | 1     -> ~x &  y &  z
//    1 0 0 | 0
//    1 0 1 | 0
//    1 1 0 | 1     ->  x &  y & ~z
//    1 1 1 | 0
//
//    f = (~x & y & ~z) | (~x & y & z) | (x & y & ~z)
//
//  Note: the first two terms differ only in z, so they merge to
//  (~x & y). That IS the K-map step, done in your head. Good sign.
//  Final minimal form: f = (~x & y) | (x & y & ~z)
// ============================================================

module truth_table_example_2input (
    input  a,
    input  b,
    output f
);

    // Straight from the truth table — no cleverness required
    assign f = (~a & b) | (a & ~b);

endmodule


module truth_table_example_3input (
    input  x,
    input  y,
    input  z,
    output f
);

    // Long form: one product term per row where f = 1
    // assign f = (~x & y & ~z) | (~x & y & z) | (x & y & ~z);

    // Minimal form after merging the first two terms
    assign f = (~x & y) | (x & y & ~z);

endmodule
