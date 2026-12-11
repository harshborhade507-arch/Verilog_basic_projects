
module ALU_8bit (
    input  [7:0] A,
    input  [7:0] B,
    input  [2:0] ALU_Sel,

    output reg [7:0] ALU_Out,
    output reg Carry,
    output Zero
);

    always @(*) begin

        ALU_Out = 8'b00000000;
        Carry = 1'b0;

        case (ALU_Sel)

            3'b000: begin
                {Carry, ALU_Out} = A + B; // addition
            end
            3'b001: begin
                ALU_Out = A - B;//subtraction
            end
            3'b010: begin
                ALU_Out = A & B;
            end
            3'b011: begin
                ALU_Out = A | B; 
            end
            3'b100: begin
                ALU_Out = A ^ B; 
            end
            3'b101: begin
                ALU_Out = ~(A | B);
            end
            3'b110: begin
                ALU_Out = A << 1; // Left Shift
            end
            3'b111: begin
                ALU_Out = A >> 1; // Right Shift
            end
            default: begin
                ALU_Out = 8'b00000000; //set zero
                Carry = 1'b0;
            end

        endcase
    end

    assign Zero = (ALU_Out == 8'b00000000);

endmodule
