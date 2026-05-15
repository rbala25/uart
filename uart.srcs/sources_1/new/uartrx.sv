`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Rishi Bala
// 
// Create Date: 05/15/2026 03:40:26 PM
// Design Name: 
// Module Name: uartrx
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


//module uartrx(output logic [7:0] data, output logic valid, output logic led, input logic baud, input logic rx, input logic rst, input logic clk);
//logic busy;
//logic [7:0] sr;
//logic [3:0] count;

//// logic [9:0] baud_ct;

//always_ff @(posedge clk) begin
// if(rst) begin
//  led <= 0;
//  valid <= 0;
//  busy <= 0;
//  sr <= 8'b0;
//  count <= 0;
// end else if(!busy && !rx) begin
//  led <= 1;
//  busy <= 1;
//  valid <= 0;
//  count <= 0;
//  sr <= 8'b0;
// end else if(busy && baud) begin
//  if(count<8) begin
//   sr <= {rx, sr[7:1]};
//   count <= count + 1;
//  end else begin
//   data <= sr;
//   valid <= 1;
//   busy <= 0;
//  end
// end else begin
//  valid <= 0;
// end

//end
//endmodule

module uartrx(output logic [7:0] data, output logic valid, output logic led,
              input logic rx, input logic rst, input logic clk);
logic busy;
logic [7:0] sr;
logic [3:0] count;
logic [13:0] bit_timer;

always_ff @(posedge clk) begin
  if(rst) begin
    led <= 0; 
    valid <= 0; 
    busy <= 0;
    sr <= 8'b0; 
    count <= 0; 
    bit_timer <= 0; 
    data <= 8'b0;
  end else begin
    valid <= 0;
    if(!busy && !rx) begin
      led <= 1; 
      busy <= 1;
      bit_timer <= 0; 
      count <= 0; 
      sr <= 8'b0;
    end else if(busy) begin
      bit_timer <= bit_timer + 1;
      if(bit_timer == (14'd1302 + count * 14'd869)) begin
        if(count < 8) begin
          sr    <= {rx, sr[7:1]};
          count <= count + 1;
        end else begin
          data  <= sr;
          valid <= 1;
          busy  <= 0;
          led   <= 0;
        end
      end
    end
  end
end
endmodule
