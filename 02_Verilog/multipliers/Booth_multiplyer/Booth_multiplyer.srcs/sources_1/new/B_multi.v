
`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 11.08.2026 17:24:06
// Design Name: 
// Module Name: B_multi
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////

module multiplier(
    input  signed [3:0] M,
    input  signed [3:0] Q,
    output signed [7:0] P
);

    reg signed [3:0] A;
    reg signed [3:0] Q_reg;
    reg               Q_minus_1;

    wire signed [3:0] A_shift;
    wire signed [3:0] Q_shift;
    wire               Q_minus_1_shift;

    integer i;


    always @(*) begin

        // Initial values
        A = 4'b0000;
        Q_reg = Q;
        Q_minus_1 = 1'b0;

        // 4 Booth iterations
        for (i = 0; i < 4; i = i + 1) begin

            case ({Q_reg[0], Q_minus_1})

                2'b00: begin
                    A = A;
                end

                2'b01: begin
                    A = A + M;
                end

                2'b10: begin
                    A = A - M;
                end

                2'b11: begin
                    A = A;
                end

            endcase

            // Arithmetic right shift
            Q_minus_1 = Q_reg[0];
            Q_reg = {A[0], Q_reg[3:1]};
            A = {A[3], A[3:1]};

        end

    end

    assign P = {A, Q_reg};

endmodule   