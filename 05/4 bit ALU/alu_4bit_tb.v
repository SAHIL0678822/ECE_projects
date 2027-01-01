`timescale 1ns/1ps

module testbench;

reg [3:0] A, B;
reg S1, S0;
wire [3:0] Result;

alu_4bit uut (
    .A(A),
    .B(B),
    .S1(S1),
    .S0(S0),
    .Result(Result)
);

initial begin

    $dumpfile("alu_4bit.vcd");
    $dumpvars(0, testbench);

    $monitor("A=%b B=%b S1=%b S0=%b Result=%b",
              A, B, S1, S0, Result);

    // Addition: 5 + 3 = 8
    A=4'b0101; B=4'b0011; S1=0; S0=0;
    #10;

    // Subtraction: 5 - 3 = 2
    A=4'b0101; B=4'b0011; S1=0; S0=1;
    #10;

    // AND: 5 & 3 = 1
    A=4'b0101; B=4'b0011; S1=1; S0=0;
    #10;

    // OR: 5 | 3 = 7
    A=4'b0101; B=4'b0011; S1=1; S0=1;
    #10;

    $finish;

end

endmodule