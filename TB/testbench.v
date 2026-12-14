`timescale 1ns / 1ps
module testbench();
    reg clk;
    reg reset;
    wire [31:0] WriteData, DataAdr;
    wire MemWrite;

    // Instantiate device to be tested
    top dut (
        .clk(clk),
        .reset(reset),
        .WriteData(WriteData),
        .DataAdr(DataAdr),
        .MemWrite(MemWrite)
    );

    // Initialize test
    initial begin
        reset <= 1;
        #22;
        reset <= 0;
    end

    // Generate clock to sequence tests (10 ns period)
    always begin
        clk <= 1; #5;
        clk <= 0; #5;
    end

    // Check results
    always @(negedge clk) begin
        if (MemWrite) begin
            if (DataAdr === 100 && WriteData === 25) begin
                $display("Simulation succeeded: Wrote %0d to address %0d", WriteData, DataAdr);
                $finish;
            end else if (DataAdr !== 96) begin
                $display("Simulation failed: Wrote %0d to address %0d", WriteData, DataAdr);
                $finish;
            end
        end
    end
endmodule
