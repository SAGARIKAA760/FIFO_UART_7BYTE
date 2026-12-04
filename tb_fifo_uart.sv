`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04.12.2026 18:57:00
// Design Name: 
// Module Name: tb_fifo_uart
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

module tb_fifo_uart;

    logic clk;
    logic reset;
    logic event_valid;
    logic [55:0] event_data;

    wire uart_tx_out;
    wire fifo_full;
    wire fifo_empty;
    wire [4:0] fifo_count;
    wire uart_busy;
    wire uart_done;

    integer done_count;

    fifo_uart_top dut (
        .clk(clk),
        .reset(reset),
        .event_valid(event_valid),
        .event_data(event_data),
        .uart_tx_out(uart_tx_out),
        .fifo_full(fifo_full),
        .fifo_empty(fifo_empty),
        .fifo_count(fifo_count),
        .uart_busy(uart_busy),
        .uart_done(uart_done)
    );

    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        done_count = 0;
        reset = 1;
        event_valid = 0;
        event_data = 56'h11223344556677;

        repeat (5) @(posedge clk);

        @(negedge clk);
        reset = 0;

        @(negedge clk);
        event_valid = 1;

        @(negedge clk);
        event_valid = 0;

        wait (done_count == 7);

        $display("--------------------------------");
        $display("All 7 bytes transmitted!");
        $display("Event data = %h", event_data);
        $display("Byte count = %0d", done_count);
        $display("--------------------------------");

        repeat (5) @(posedge clk);
        $finish;
    end

    always @(posedge clk) begin
        if (reset)
            done_count <= 0;
        else if (uart_done)
            done_count <= done_count + 1;
    end

    initial begin
        #15000000;
        $display("ERROR: Simulation timeout!");
        $finish;
    end

endmodule
