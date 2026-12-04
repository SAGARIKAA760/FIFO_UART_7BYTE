`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 18:49:52
// Design Name: 
// Module Name: baud_generator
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




module baud_generator #(
    parameter integer CLK_FREQ = 100_000_000,
    parameter integer BAUD_RATE = 9600
)(
    input  logic clk,
    input  logic reset,
    output logic baud_tick
);

    localparam integer CLKS_PER_BIT =
        (CLK_FREQ + BAUD_RATE/2) / BAUD_RATE;

    logic [$clog2(CLKS_PER_BIT)-1:0] counter;

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            counter   <= 0;
            baud_tick <= 0;
        end
        else begin
            if (counter == CLKS_PER_BIT - 1) begin
                counter   <= 0;
                baud_tick <= 1;
            end
            else begin
                counter   <= counter + 1'b1;
                baud_tick <= 0;
            end
        end
    end

endmodule


