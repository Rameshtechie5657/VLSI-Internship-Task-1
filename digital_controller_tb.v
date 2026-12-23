`timescale 1ns/1ps
module digital_controller_tb;
  reg reset, enable, input_a, input_b;
  wire out;
  integer i, errors;
  reg expected;
  digital_controller dut(reset, enable, input_a, input_b, out);
  initial begin
    errors = 0;
    for (i = 0; i < 16; i = i + 1) begin
      {reset, enable, input_a, input_b} = i;
      #1;
      expected = ~reset & enable & input_a & input_b;
      if (out !== expected) begin
        $display("FAIL case=%0d expected=%b observed=%b",i,expected,out);
        errors = errors + 1;
      end else $display("PASS case=%0d output=%b",i,out);
    end
    if (errors == 0) $display("PASS: all 16 combinations");
    else $display("FAIL: %0d mismatches",errors);
    $finish;
  end
endmodule
