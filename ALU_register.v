module alu_register #(
  parameter WIDTH = 8
)(
  input                  clk_i,
  input                  arstn_i,
  input  [WIDTH-1:0]     first_i,
  input  [WIDTH-1:0]     second_i,
  input  [2:0]           opcode_i,
  output [WIDTH-1:0]     result_o
);


  reg [WIDTH-1:0] alu_result;
  reg [WIDTH-1:0] result_reg;

  // =========================
  // ALU
  // =========================
  always @(*) begin
    case (opcode_i)

      3'b000: alu_result = ~(first_i | second_i);      // NOR
      3'b001: alu_result =  (first_i & second_i);      // AND

      3'b010: alu_result = $signed(first_i) + $signed(second_i); // signed add
      3'b011: alu_result = first_i + second_i;                   // unsigned add

      3'b100: alu_result = ~second_i;                // NOT second

      3'b101: alu_result = ~(first_i ^ second_i);    // XNOR

      3'b110: alu_result = (first_i == second_i);    // 0 или 1 !!!

      3'b111: alu_result = first_i >> second_i;      // логический сдвиг

      default: alu_result = {WIDTH{1'b0}};
    endcase
  end

  // =========================
  // D-триггер
  // =========================
  always @(posedge clk_i or negedge arstn_i) begin
    if (!arstn_i)
      result_reg <= {WIDTH{1'b0}};
    else
      result_reg <= alu_result;
  end


  assign result_o = result_reg;

endmodule