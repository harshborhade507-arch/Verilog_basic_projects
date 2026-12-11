`timescale 1ns / 1ps

module ALU_8bit_tb;

    reg [7:0] A, B;
    reg [2:0] ALU_Sel;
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

        // Initial values
        A = 8'd20;
        B = 8'd10;
        
        ALU_Sel = 3'b000;// Addition
        #10;
        ALU_Sel = 3'b001;// Subtraction
        #10;
        ALU_Sel = 3'b010;// AND
        #10;
        ALU_Sel = 3'b011;// OR
        #10;
        ALU_Sel = 3'b100;// XOR
        #10;
        ALU_Sel = 3'b101;// NOR
        #10;
        ALU_Sel = 3'b110;// Left Shift
        #10;
        ALU_Sel = 3'b111;// Right Shift
        #10;

        $finish;
    end
    
    initial begin
        $monitor("Time=%0t | A=%d | B=%d | Sel=%b | Output=%d | Carry=%b | Zero=%b",
                  $time, A, B, ALU_Sel, ALU_Out, Carry, Zero);
    end

endmodule
