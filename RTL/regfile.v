`timescale 1ns / 1ps
module regfile (
 input wire clk, reset, we3,
 input wire [4:0] a1, a2, a3,
 input wire [31:0] wd3,
 output wire [31:0] rd1, rd2
);
 reg [31:0] rf [31:0];
 integer i;
 // Synchronous write with asynchronous reset.
 always @(posedge clk or posedge reset) begin
  if (reset) begin
   for (i = 0; i < 32; i = i + 1)
    rf[i] <= 32'b0;
  end else if (we3 && (a3 != 5'b0)) begin
   rf[a3] <= wd3;
  end
 end
 // Combinational reads; x0 is hardwired to zero.
 assign rd1 = (a1 != 5'b0) ? rf[a1] : 32'b0;
 assign rd2 = (a2 != 5'b0) ? rf[a2] : 32'b0;
endmodule
