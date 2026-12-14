timescale 1ns / 1ps
module top (
    input wire clk,
    input wire reset,
    output wire [31:0] WriteData,
    output wire [31:0] DataAdr,
    output wire MemWrite
);
    wire [31:0] PC, Instr, ReadData;

    // Processor core and memory models
    riscvsingle rv (
        .clk(clk), .reset(reset), .PC(PC), .Instr(Instr),
        .MemWrite(MemWrite), .ALUResult(DataAdr),
        .WriteData(WriteData), .ReadData(ReadData)
    );

    imem im (.a(PC), .rd(Instr));

    dmem dm (
        .clk(clk), .we(MemWrite), .a(DataAdr),
        .wd(WriteData), .rd(ReadData)
    );
endmodule
