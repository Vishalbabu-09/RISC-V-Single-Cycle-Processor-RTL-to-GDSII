timescale 1ns / 1ps
module datapath (
    input wire clk,
    input wire reset,
    input wire ResultSrc,
    input wire PCSrc,
    input wire ALUSrc,
    input wire RegWrite,
    input wire [1:0] ImmSrc,
    input wire [2:0] ALUControl,
    input wire Zero,
    output wire [31:0] PC,
    input wire [31:0] Instr,
    output wire [31:0] ALUResult,
    output wire [31:0] WriteData,
    input wire [31:0] ReadData
);
    wire [31:0] PCNext, PCPlus4, PCTarget;
    wire [31:0] ImmExt;
    wire [31:0] SrcA, SrcB;
    wire [31:0] Result;

    // Next-PC logic
    flopr #(32) pcreg (.clk(clk), .reset(reset), .d(PCNext), .q(PC));
    adder pcadd4 (.a(PC), .b(32'd4), .y(PCPlus4));
    adder pcaddbranch (.a(PC), .b(ImmExt), .y(PCTarget));
    mux2 #(32) pcmux (.d0(PCPlus4), .d1(PCTarget), .s(PCSrc), .y(PCNext));

    // Register-file and immediate-generation logic
    regfile rf (
        .clk(clk), .reset(reset), .we3(RegWrite),
        .a1(Instr[19:15]), .a2(Instr[24:20]), .a3(Instr[11:7]),
        .wd3(Result), .rd1(SrcA), .rd2(WriteData)
    );
    extend ext (.instr(Instr[31:7]), .immsrc(ImmSrc), .immext(ImmExt));

    // ALU and write-back selection
    mux2 #(32) srcbmux (.d0(WriteData), .d1(ImmExt), .s(ALUSrc), .y(SrcB));
    alu mainalu (.a(SrcA), .b(SrcB), .ALUControl(ALUControl),
                 .ALUResult(ALUResult), .Zero(Zero));
    mux3 #(32) resultmux (.d0(ALUResult), .d1(ReadData), .d2(PCPlus4),
                          .s({1'b0, ResultSrc}), .y(Result));
endmodule
