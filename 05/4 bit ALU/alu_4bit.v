module alu_4bit (
    input [3:0] A,
    input [3:0] B,
    input S1,
    input S0,
    output reg [3:0] Result
);

wire SUB;
wire [3:0] B_modified;
wire [4:0] arithmetic_result;

assign SUB = (~S1) & S0;

assign B_modified = B ^ {4{SUB}};

assign arithmetic_result =
    {1'b0, A} + {1'b0, B_modified} + SUB;

always @(*) begin
    case ({S1, S0})

        2'b00: Result = arithmetic_result[3:0]; // Addition
        2'b01: Result = arithmetic_result[3:0]; // Subtraction
        2'b10: Result = A & B;                  // AND
        2'b11: Result = A | B;                  // OR

        default: Result = 4'b0000;

    endcase
end

endmodule