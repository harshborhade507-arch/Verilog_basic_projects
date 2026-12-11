`timescale 1ns / 1ps

module ALU_8bit (
    input  [7:0] A,
    input  [7:0] B,
    input  [3:0] ALU_Sel,

    output reg [7:0] ALU_Out,
    output reg Carry,
    output Zero
);

    always @(*) begin

        // Default values
        ALU_Out = 8'b00000000;
        Carry = 1'b0;

        case (ALU_Sel)

            // Arithmetic Operations

            4'b0000: begin
                {Carry, ALU_Out} = A + B;
            end
            4'b0001: begin
                {Carry, ALU_Out} = A - B;
            end
            4'b0010: begin
                {Carry, ALU_Out} = A + 1; //increment
            end
            4'b0011: begin
                {Carry, ALU_Out} = A - 1;//decrement
            end

            //Logical Operations

            4'b0100: ALU_Out = A & B;
            4'b0101: ALU_Out = A | B;
            4'b0110: ALU_Out = A ^ B;
            4'b0111: ALU_Out = ~(A | B);

            //Shift Operations

            4'b1000: ALU_Out = A << 1;
            4'b1001: ALU_Out = A >> 1;

            //Comparison
            
            4'b1010: ALU_Out = (A == B) ? 8'd1 : 8'd0;
            4'b1011: ALU_Out = (A > B) ? 8'd1 : 8'd0;
            4'b1100: ALU_Out = (A < B) ? 8'd1 : 8'd0;
            
            //Other Operations
            
            4'b1101: ALU_Out = ~A;
            4'b1110: ALU_Out = A;
            4'b1111: ALU_Out = B;

            default: begin
                ALU_Out = 8'b00000000;
                Carry = 1'b0;
            end

        endcase
    end

    assign Zero = (ALU_Out == 8'b00000000);

endmodule
