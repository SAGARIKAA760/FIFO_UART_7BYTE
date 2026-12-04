`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 20:01:00
// Design Name: 
// Module Name: fifo_uart_board_top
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



module fifo_uart_board_top (
    input  logic       clk,
    input  logic       btnC,
    input  logic       btnU,
    output logic       uart_tx,
    output logic [7:0] led
);

    logic btn_meta;
    logic btn_sync;
    logic btn_prev;

    logic event_valid;
    logic [55:0] event_data;

    logic fifo_full;
    logic fifo_empty;
    logic [4:0] fifo_count;
    logic uart_busy;
    logic uart_done;

    // Synchronize button input and detect rising edge
    always_ff @(posedge clk) begin
        if (btnU) begin
            btn_meta <= 1'b0;
            btn_sync <= 1'b0;
            btn_prev <= 1'b0;
        end else begin
            btn_meta <= btnC;
            btn_sync <= btn_meta;
            btn_prev <= btn_sync;
        end
    end

    // Generate one-cycle event pulse
    assign event_valid = btn_sync & ~btn_prev;

    // Fixed 56-bit event data
    assign event_data = 56'h11223344556677;

    // Existing FIFO-to-UART design
    fifo_uart_top design_inst (
        .clk(clk),
        .reset(btnU),
        .event_valid(event_valid),
        .event_data(event_data),
        .uart_tx_out(uart_tx),
        .fifo_full(fifo_full),
        .fifo_empty(fifo_empty),
        .fifo_count(fifo_count),
        .uart_busy(uart_busy),
        .uart_done(uart_done)
    );

    // LED status indicators
    assign led[0]   = btn_sync;
    assign led[1]   = fifo_full;
    assign led[2]   = fifo_empty;
    assign led[3]   = uart_busy;
    assign led[7:4] = fifo_count[3:0];

endmodule

