// ============================================================
//  tb_mux2.v — Testbench for the 2:1 MUX (all 3 versions)
//
//  This testbench checks that mux2_v1, mux2_v2 and mux2_v3 all
//  produce the SAME output for every input combination.
//  That is called "equivalence checking by simulation" — a
//  simplified version of what formal verification tools do.
//
//  Run:
//    iverilog -o sim.out 06-mux-2to1.v tb_mux2.v && vvp sim.out
// ============================================================

`timescale 1ns / 1ps

module tb_mux2;

    reg  a, b, sel;
    wire out_v1, out_v2, out_v3;

    // Instantiate all three implementations
    mux2_v1 dut1 (.a(a), .b(b), .sel(sel), .out(out_v1));
    mux2_v2 dut2 (.a(a), .b(b), .sel(sel), .out(out_v2));
    mux2_v3 dut3 (.a(a), .b(b), .sel(sel), .out(out_v3));

    integer errors = 0;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_mux2);

        $display(" a b sel | v1 v2 v3 | expected");
        $display("---------|----------|---------");

        // Exhaustive: 3 inputs -> 2^3 = 8 combinations
        for (integer i = 0; i < 8; i = i + 1) begin
            {a, b, sel} = i[2:0];
            #10;
            $display(" %b %b  %b  |  %b  %b  %b |    %b",
                     a, b, sel, out_v1, out_v2, out_v3,
                     sel ? b : a);

            // All three must agree with each other
            if (out_v1 !== out_v2 || out_v2 !== out_v3) begin
                $display("  -> MISMATCH between implementations!");
                errors = errors + 1;
            end
        end

        $display("---------|----------|---------");
        if (errors == 0)
            $display("PASS: all three implementations agree on all 8 cases.");
        else
            $display("FAIL: %0d mismatches.", errors);

        $finish;
    end

endmodule
