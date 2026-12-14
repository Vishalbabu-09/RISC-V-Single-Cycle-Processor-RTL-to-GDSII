timescale 1ns / 1ps
module alu (
    input wire [31:0] a, b,
    input wire [2:0] ALUControl,
    output reg [31:0] ALUResult,
    output wire Zero
);
    always @(*) begin
        case (ALUControl)
            3'b000: ALUResult = a + b; // add, lw, sw, addi
            3'b001: ALUResult = a - b; // sub, beq
            3'b010: ALUResult = a & b; // and, andi
            3'b011: ALUResult = a | b; // or, ori
            3'b101: ALUResult = ($signed(a) < $signed(b)) ? 32'd1 : 32'd0; // slt, slti
            default: ALUResult = 32'b0;
        endcase
    end
    assign Zero = (ALUResult == 32'b0);
endmodule
