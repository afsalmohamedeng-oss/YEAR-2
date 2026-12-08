// ============================================================
//  HDLBits — "NOR" (exams/m2014 q4e)
//  https://hdlbits.01xz.net/wiki/Exams/m2014_q4e
//
//  Task: Implement a NOR gate.
//
//  What I learned:
//    - NOR = NOT OR = ~(in1 | in2)
//    - Operator precedence: ~ binds tighter than |, so writing
//          assign out = ~in1 | in2;
//      gives you (NOT in1) OR in2 — WRONG circuit.
//      The parentheses around (in1 | in2) are mandatory.
//    - Built-in gate primitives also exist:
//          nor (out, in1, in2);
//      Both work. assign is preferred for readability.
//    - Truth table check:
//          in1 in2 | out
//           0   0  |  1
//           0   1  |  0
//           1   0  |  0
//           1   1  |  0
// ============================================================

module top_module (
    input  in1,
    input  in2,
    output out
);

    assign out = ~(in1 | in2);

endmodule
