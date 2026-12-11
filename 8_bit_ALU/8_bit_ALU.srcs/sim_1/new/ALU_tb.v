`timescale 1ns / 1ps

module ALU_8bit_tb;

    reg [7:0] A, B;
    reg [3:0] ALU_Sel;

    wire [7:0] ALU_Out;   
    wire Carry, Zero;

    ALU_8bit uut (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .ALU_Out(ALU_Out),
        .Carry(Carry),
        .Zero(Zero)
    );

    initial begin

        A = 8'd20;
        B = 8'd10;

        ALU_Sel = 4'b0000; // Addition
        #10;

        ALU_Sel = 4'b0001; // Subtraction
        #10;

        ALU_Sel = 4'b0100; // AND
        #10;

        ALU_Sel = 4'b0101; // OR
        #10;

        ALU_Sel = 4'b0110; // XOR
        #10;

        ALU_Sel = 4'b1010; // Equal
        #10;

        ALU_Sel = 4'b1011; // Greater than
        #10;

        $finish;

    end

    initial begin
        $monitor("Time=%0t A=%d B=%d Sel=%b Result=%d Carry=%b Zero=%b",
                  $time, A, B, ALU_Sel, ALU_Out, Carry, Zero);
    end

endmodule
