module alu_decoder (
    input            opb5,
    input [2:0]      funct3,
    input            funct7b5,
    input [1:0]      ALUOp,
    output reg [3:0] ALUControl
);

// ALUControl was changed to 4 bits and new cases were added to handle unisgned, beq, blt, bltu

always @(*) begin
    case (ALUOp)
        2'b00: ALUControl = 4'b0000;             // addition (for load/store)
        2'b01: ALUControl = 4'b0001;             // subtraction (for branch)
        2'b10: begin                           // R-type or I-type ALU
            case (funct3)
                3'b000: begin
                    // ADD / SUB / ADDI
                    if (funct7b5 & opb5) 
                        ALUControl = 4'b0001;     // SUB
                    else 
                        ALUControl = 4'b0000;     // ADD or ADDI
                end

                3'b010:  ALUControl = 4'b0010;     // SLT / SLTI (set less than, signed)
                3'b011:  ALUControl = 4'b0011;     // SLTU / SLTIU (set less than, unsigned)
                3'b100:  ALUControl = 4'b0100;     // XOR / XORI
                3'b110:  ALUControl = 4'b0101;     // OR / ORI
                3'b111:  ALUControl = 4'b0110;     // AND / ANDI
                3'b001:  ALUControl = 4'b0111;     // SLL / SLLI
                3'b101: begin
                    if (funct7b5) 
                        ALUControl = 4'b1000;     // SRA / SRAI
                    else 
                        ALUControl = 4'b1001;     // SRL / SRLI
                end

                default: ALUControl = 4'b1111;     // undefined / invalid
            endcase
        end
    endcase
end


endmodule

