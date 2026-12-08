// ============================================================
//  tb_half_adder.v  —  Testbench for Half Adder
//  Author: Afsal Mohamed
//
//  A testbench has NO ports. It is a wrapper that:
//    1. Declares reg inputs and wire outputs
//    2. Instantiates the design under test (DUT)
//    3. Drives every input combination
//    4. Prints results and dumps a waveform
// ============================================================

`timescale 1ns / 1ps

module tb_half_adder;

    // --- 1. Testbench signals ---
    reg  a, b;       // inputs to DUT must be 'reg' so we can assign them
    wire sum, carry; // outputs from DUT are 'wire'

    // --- 2. Instantiate the DUT (Device Under Test) ---
    half_adder dut (
        .a     (a),
        .b     (b),
        .sum   (sum),
        .carry (carry)
    );

    // --- 3. Stimulus ---
    initial begin
        // Dump waveform for GTKWave
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_half_adder);

        $display(" time | a b | carry sum");
        $display("------|-----|-----------");

        // Exhaustive test: all 4 combinations of a 2-input circuit
        a = 0; b = 0; #10; $display(" %4t | %b %b |   %b     %b", $time, a, b, carry, sum);
        a = 0; b = 1; #10; $display(" %4t | %b %b |   %b     %b", $time, a, b, carry, sum);
        a = 1; b = 0; #10; $display(" %4t | %b %b |   %b     %b", $time, a, b, carry, sum);
        a = 1; b = 1; #10; $display(" %4t | %b %b |   %b     %b", $time, a, b, carry, sum);

        $display("------|-----|-----------");
        $display("Simulation complete.");
        $finish;
    end

endmodule
