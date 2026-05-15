`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Rishi Bala
// 
// Create Date: 05/15/2026 03:48:56 PM
// Design Name: 
// Module Name: top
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


module top(output logic tx, output logic led, output logic led2, output logic led3,input logic rx, input logic clk);
logic uart_clk;
logic [9:0] counter;

logic [9:0] por_counter = 0;
logic rst;

always_ff @(posedge clk) begin
    if (por_counter < 1000)
        por_counter <= por_counter + 1;
end

assign rst = (por_counter < 15);

logic rx_s1, rx_sync;
always_ff @(posedge clk) begin
    rx_s1  <= rx;
    rx_sync <= rx_s1;
end

always_ff @(posedge clk) begin
 if(rst) begin
  uart_clk <= 0;
  counter <= 0;
 end else if(counter >= 868) begin
  uart_clk <= 1;
  counter <= 0;
 end else begin
  counter <= counter + 1;
  uart_clk <= 0;
 end
end

logic valid_rx;
logic [7:0] data;
logic ready_tx;

uartrx uartrx(
    .data(data),
    .valid(valid_rx),
    .led(led),
    .rx(rx_sync),
    .rst(rst),
    .clk(clk)
);

uarttx uarttx(
    .tx(tx),
    .baud(uart_clk),
    .data(data),
    .ready(ready_tx),
    .rst(rst),
    .clk(clk)
);
always_ff @(posedge clk) begin
    if (rst) begin
        ready_tx <= 0;
    end else begin
        ready_tx <= 0;
        if (valid_rx)
            ready_tx <= 1;
    end
end

always_ff @(posedge clk) begin
    if (rst) begin
        led2 <= 0;
        led3 <= 0;
    end else begin
        if (valid_rx) led2 <= 1;  
        if (ready_tx) led3 <= 1; 
    end
end

endmodule
