timescale 1ns / 1ps
module testbench();
    reg clk;
    reg reset;
    wire [31:0] WriteData, DataAdr;
    wire MemWrite;

    // Device under test
    top dut (
        .clk(clk), .reset(reset),
        .WriteData(WriteData), .DataAdr(DataAdr),
        .MemWrite(MemWrite)
    );

    // Initialise test
    initial begin
        reset = 1;
        #22;
        reset = 0;
    end

    // Generate 10 ns clock
    always begin
        clk = 1; #5;
        clk = 0; #5;
    end

    // Check expected memory-write behaviour.
    always @(negedge clk) begin
        if (MemWrite) begin
            if (DataAdr === 32'd100 && WriteData === 32'd25) begin
                $display("Simulation succeeded: wrote %0d to address %0d", WriteData, DataAdr);
                $finish;
            end else if (DataAdr !== 32'd96) begin
                $display("Simulation failed: wrote %0d to address %0d", WriteData, DataAdr);
                $finish;
            end
        end
    end
endmodule
