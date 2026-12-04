`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 20:02:39
// Design Name: 
// Module Name: tb_fifo_uart_board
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



`timescale 1ns/1ps

module tb_fifo_uart_board;

    logic clk;
    logic btnC;
    logic btnU;

    wire uart_tx;
    wire [7:0] led;

    fifo_uart_board_top dut (
        .clk(clk),
        .btnC(btnC),
        .btnU(btnU),
        .uart_tx(uart_tx),
        .led(led)
    );

    // 100 MHz clock
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        btnC = 0;
        btnU = 1;

        // Reset
        repeat (10) @(negedge clk);
        btnU = 0;

        // Wait after reset
        repeat (10) @(negedge clk);

        // Press center button
        btnC = 1;
        repeat (20) @(negedge clk);

        // Release button
        btnC = 0;

        // Wait for 7 UART bytes
        #8000000;

        $display("Wrapper simulation completed");
        $display("UART TX = %b", uart_tx);
        $display("LED status = %b", led);

        $finish;
    end

endmodule

