module branching_mux (
    input zero, less, lessU,
    input [2:0] func3,
    output reg flag
);
// zero: flag to see if result is zero
// less: flag to see if result is less in signed format
// lessU: flag to see if result is less in unsigned format

    always @(*) begin
	/*
	Purpose:
	---
	We can differnetiate flags and what type to use on basis of func3
	*/
        case (func3)
            3'b000: flag = zero;
            3'b001: flag = ~zero;
            3'b100: flag = less;
            3'b101: flag = ~less;
            3'b110: flag = lessU;
            3'b111: flag = ~lessU;
            default: flag = zero;
        endcase
    end
endmodule