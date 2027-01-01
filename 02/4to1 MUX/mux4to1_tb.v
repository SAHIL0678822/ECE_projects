`timescale 1ns/1ps

module testbench;

reg I0, I1, I2, I3;
reg S1, S0;
wire Y;

mux4to1 uut (
    .I0(I0),
    .I1(I1),
    .I2(I2),
    .I3(I3),
    .S1(S1),
    .S0(S0),
    .Y(Y)
);

initial begin

    $dumpfile("mux4to1.vcd");
    $dumpvars(0, testbench);

    $monitor("I0=%b I1=%b I2=%b I3=%b S1=%b S0=%b Y=%b",
              I0, I1, I2, I3, S1, S0, Y);

    I0=1; I1=0; I2=0; I3=0; S1=0; S0=0;
    #10;

    I0=0; I1=1; I2=0; I3=0; S1=0; S0=1;
    #10;

    I0=0; I1=0; I2=1; I3=0; S1=1; S0=0;
    #10;

    I0=0; I1=0; I2=0; I3=1; S1=1; S0=1;
    #10;

    $finish;

end

endmodule