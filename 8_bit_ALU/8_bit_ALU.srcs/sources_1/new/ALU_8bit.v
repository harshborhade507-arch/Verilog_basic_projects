`timescale 1ns / 1ps

module ALU_8bit(
    input [7:0] A,B,
    input [3:0] sel;
    output [7:0] ALU_out
    );
    
    reg [7:0] ALU_out;
    
    always @(*) begin
    case(sel)
    4'b0000: ALU_out = A+B;
    4'b0000
    4'b0000
    4'b0000
    4'b0000  
    
endmodule
