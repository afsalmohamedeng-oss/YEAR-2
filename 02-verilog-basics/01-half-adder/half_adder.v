// ============================================================
//  half_adder.v  —  Half Adder
//  Author: Afsal Mohamed
//  Sem 4 | Verilog Basics | Project 01
//
//  A half adder adds two 1-bit inputs.
//    sum   = a XOR b   -> same as a ^ b
//    carry = a AND b   -> same as a & b
//
//  Truth table:
//    a b | carry sum
//    ----|----------
//    0 0 |   0     0
//    0 1 |   0     1
//    1 0 |   0     1
//    1 1 |   1     0
// ============================================================

// Declare modules without ports for this simple version.
module half_adder (
    input  wire a,     // first input bit
    input  wire b,     // second input bit
    output wire sum,   // XOR sum
    output wire carry  // AND carry
);

    // Continuous assignment (dataflow modeling)
    assign sum   = a ^ b;
    assign carry = a & b;

endmodule
