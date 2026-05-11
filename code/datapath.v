
// datapath.v
module datapath (
    input         clk, reset,
    input [1:0]   ResultSrc,
    input         PCSrc, ALUSrc,
    input         RegWrite, Jump,
    input [2:0]   ImmSrc,
    input [3:0]   ALUControl,
    output        Zero, less, lessU,
    output [31:0] PC,
    input  [31:0] Instr,
    output [31:0] Mem_WrAddr, Mem_WrData,
    input  [31:0] ReadData,
    output [31:0] Result
);

wire [31:0] PCNext, PCPlus4, sum, PCTarget, auipcWire;
wire [31:0] ImmExt, SrcA, SrcB, WriteData, ALUResult;
wire [31:0] d1;

// next PC logic
reset_ff #(32) pcreg(clk, reset, PCNext, PC);
adder          pcadd4(PC, 32'd4, PCPlus4);
adder          pcaddbranch(PC, ImmExt, sum);

// Note that to differentiate a jalr statement from the rest, we can use (ImmSrc[1]&Jump), which is used in pcmux
mux3 #(32)     pcmux(sum, ImmExt, PCPlus4, {~PCSrc, ((~ImmSrc[1])&Jump)}, PCNext);

// register file logic
reg_file       rf (clk, RegWrite, Instr[19:15], Instr[24:20], Instr[11:7], Result, SrcA, WriteData);
imm_extend     ext (Instr[31:7], ImmSrc, ImmExt);

// ALU logic
mux2 #(32)     srcbmux(WriteData, ImmExt, ALUSrc, SrcB);
alu            alu (SrcA, SrcB, ALUControl, ALUResult, Zero, less, lessU);
handle_words_halves hwh (ReadData, ResultSrc, Instr[14:12], d1);
mux3 #(32)     resultmux(ALUResult, d1, PCPlus4, ResultSrc, auipcWire);

// Note that to differentiate a jalr statement from the rest, we can use (ImmSrc[0] & (~Instr[5])), which is used in auipcmux
mux2 #(32)		auipcmux(auipcWire, sum, (ImmSrc[0] & (~Instr[5])), Result);
assign Mem_WrData = WriteData;
assign Mem_WrAddr = ALUResult;

endmodule

