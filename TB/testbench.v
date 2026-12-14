timescale 1ns / 1ps
module testbench;
 reg clk, reset;
 wire [31:0] WriteData, DataAdr;
 wire MemWrite;
 top dut (.clk(clk), .reset(reset), .WriteData(WriteData),
  .DataAdr(DataAdr), .MemWrite(MemWrite));
 initial begin
  reset = 1;
  #22;
  reset = 0;
 end
 // Generate clock with a 10 ns period.
 always begin
  clk = 1; #5;
  clk = 0; #5;
 end
 always @(negedge clk) begin
  if (MemWrite) begin
   if ((DataAdr == 32'd100) && (WriteData == 32'd25)) begin
    $display("Simulation succeeded: Wrote %0d to address %0d", WriteData, DataAdr);
    $finish;
   end else if (DataAdr == 32'd96) begin
    $display("Simulation failed: Wrote %0d to address %0d", WriteData, DataAdr);
    $finish;
   end
  end
 end
endmodule
