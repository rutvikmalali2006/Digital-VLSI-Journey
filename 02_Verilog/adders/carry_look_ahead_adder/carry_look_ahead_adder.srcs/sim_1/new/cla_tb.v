`timescale 1ns / 1ps

module cla_tb();
    reg [3:0] A, B;
    reg Cin;
    wire [3:0] Sum;
    wire Cout;

    cla_4bit uut (A, B, Cin, Sum, Cout);

    initial begin
        A = 4'd0;  B = 4'd0;  Cin = 0; #10;
        A = 4'd3;  B = 4'd5;  Cin = 0; #10;
        A = 4'd15; B = 4'd1;  Cin = 0; #10;
        A = 4'd12; B = 4'd4;  Cin = 1; #10;
        A = 4'd15; B = 4'd15; Cin = 1; #10;
        $finish;
    end
endmodule
