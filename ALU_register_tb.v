`timescale 1ns/1ps

module alu_register_tb;

  localparam WIDTH = 8;

  reg clk_i;
  reg arstn_i;
  reg [WIDTH-1:0] first_i;
  reg [WIDTH-1:0] second_i;
  reg [2:0] opcode_i;

  wire [WIDTH-1:0] result_o;

  alu_register #(
    .WIDTH(WIDTH)
  ) dut (
    .clk_i(clk_i),
    .arstn_i(arstn_i),
    .first_i(first_i),
    .second_i(second_i),
    .opcode_i(opcode_i),
    .result_o(result_o)
  );


  always #5 clk_i = ~clk_i;


  initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, alu_register_tb);
    $monitor("t=%0t clk=%b arstn=%b opcode=%b result=%h",
          $time, clk_i, arstn_i, opcode_i, result_o);
  end


  initial begin
    clk_i = 0;
    arstn_i = 0;


    first_i  = 8'h0F;
    second_i = 8'h03;
    opcode_i = 3'b000;

    #3;
    arstn_i = 1;

    opcode_i = 3'b000; #10;
    opcode_i = 3'b001; #10;
    opcode_i = 3'b010; #10;
    opcode_i = 3'b011; #10;
    opcode_i = 3'b100; #10;
    opcode_i = 3'b101; #10;
    opcode_i = 3'b110; #10;
    opcode_i = 3'b111; #10;

    #10;
    $finish;
  end

endmodule