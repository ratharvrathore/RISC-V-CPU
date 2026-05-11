//This will conect to mux3 
module handle_words_halves (
    input [31:0] ReadData,
    input [1:0] ResultSrc,
    input [2:0] func3,
    output reg [31:0] d1
);
    always @(*) begin
        if (ResultSrc[0]) begin
            case (func3)
                3'b000: d1 = {{24{ReadData[7]}},ReadData[7:0]};
                3'b001: d1 = {{16{ReadData[15]}},ReadData[15:0]};
                3'b010: d1 = ReadData;
                3'b100: d1 = {{24{1'b0}},ReadData[7:0]};
                3'b101: d1 = {{16{1'b0}},ReadData[15:0]};
                default: d1 = ReadData;
            endcase
        end else begin
            d1 = ReadData;
        end
    end
endmodule