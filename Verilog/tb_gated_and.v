// tb_gated_and.v - self-checking testbench.
// Cases 1-16 mirror data/practice-data.csv (T01..T16, same order).
`timescale 1ns/1ps
module tb_gated_and;
    reg reset, enable, input_a, input_b;
    wire y;
    integer i, errors;
    reg [3:0] vec;
    reg expected_y;

    gated_and dut (.reset(reset), .enable(enable), .input_a(input_a),
                   .input_b(input_b), .y(y));

    initial begin
        $dumpfile("gated_and.vcd");
        $dumpvars(0, tb_gated_and);
        errors = 0;

        // 1) All 16 practice cases
        for (i = 0; i < 16; i = i + 1) begin
            vec = i;
            {reset, enable, input_a, input_b} = vec;
            expected_y = (~vec[3]) & vec[2] & vec[1] & vec[0];
            #5;
            if (y !== expected_y) begin
                errors = errors + 1;
                $display("FAIL T%02d reset=%b enable=%b a=%b b=%b expected=%b observed=%b",
                         i+1, reset, enable, input_a, input_b, expected_y, y);
            end else
                $display("PASS T%02d reset=%b enable=%b a=%b b=%b expected=%b observed=%b",
                         i+1, reset, enable, input_a, input_b, expected_y, y);
        end

        // 2) Missing input: input_b undriven (Z) -> y must be X
        reset = 0; enable = 1; input_a = 1; input_b = 1'bz; #5;
        if (y === 1'bx) $display("PASS MISSING reset=0 enable=1 a=1 b=z expected=x observed=%b", y);
        else begin errors = errors + 1;
                   $display("FAIL MISSING reset=0 enable=1 a=1 b=z expected=x observed=%b", y); end

        // 3) Constraint violation: reset=1 with enable=a=b=1 -> y must be 0
        reset = 1; enable = 1; input_a = 1; input_b = 1; #5;
        if (y === 1'b0) $display("PASS CONSTRAINT reset=1 enable=1 a=1 b=1 expected=0 observed=%b", y);
        else begin errors = errors + 1;
                   $display("FAIL CONSTRAINT reset=1 enable=1 a=1 b=1 expected=0 observed=%b", y); end

        $display("DONE: %0d error(s)", errors);
        $finish;
    end
endmodule
