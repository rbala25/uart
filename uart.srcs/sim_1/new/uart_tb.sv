`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 05/15/2026 04:36:03 PM
// Design Name: 
// Module Name: uart_tb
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


module uart_tb();

logic clk, rst;
logic tx_out;
logic rx_in;

top dut (
    .tx(tx_out),
    .rx(rx_in),
    .clk(clk),
    .rst(rst)
);

always #5 clk = ~clk;

task send_uart_byte(input [7:0] data);
    integer i;
    begin
        rx_in = 0;
        #(868 * 10);
        
        for (i = 0; i < 8; i = i + 1) begin
            rx_in = data[i];
            #(868 * 10);
        end
        
        rx_in = 1;
        #(868 * 10);
    end
endtask

initial begin
    $dumpfile("uart_tb.vcd");
    $dumpvars(0, uart_tb);
    
    clk = 0;
    rst = 1;
    rx_in = 1;
    
    #100;
    rst = 0;
    #100;
    
    send_uart_byte(8'h41);
    #(868 * 10 * 5);
    
    send_uart_byte(8'h42);
    #(868 * 10 * 5);
    
    send_uart_byte(8'h55);
    send_uart_byte(8'hAA);
    #(868 * 10 * 5);
    
    $finish;
end

initial begin
    $monitor("Time=%0t | rx_in=%b | tx_out=%b", $time, rx_in, tx_out);
end

endmodule
