
// controller.v - controller for RISC-V CPU

module controller (
    input [6:0]  op,
    input [2:0]  funct3,
    input        funct7b5,
    input        Zero, less, lessU,
    output       [1:0] ResultSrc,
    output       MemWrite,
    output       PCSrc, ALUSrc,
    output       RegWrite, Jump,
    output [2:0] ImmSrc,
    output [3:0] ALUControl
);

//Newly added variables:
// flag: result of branching_mux

//Newly added instantiations:
//branching_mux: takes care of signed, unsigned, or equality comparision

wire [1:0] ALUOp;
wire       Branch;
wire flag;

main_decoder    md (op, ResultSrc, MemWrite, Branch,
                    ALUSrc, RegWrite, Jump, ImmSrc, ALUOp);

alu_decoder     ad (op[5], funct3, funct7b5, ALUOp, ALUControl);
branching_mux bm(Zero,less,lessU,funct3,flag);

// for jump and branch
assign PCSrc = (Branch & flag) | Jump;

endmodule

