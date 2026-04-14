`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/13/2026 06:31:59 PM
// Design Name: 
// Module Name: blink_led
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


module blink_led (
    input wire clk_p,    // Differential clock positive input
    input wire clk_n,    // Differential clock negative input
    output reg led       // LED output
);

    wire clk;
    reg [27:0] counter = 0; // Counter for clock division

    // Differential clock buffer (IBUFDS) for LVDS clock
    IBUFDS #(
        .DIFF_TERM("TRUE"),
        .IBUF_LOW_PWR("TRUE"),
        .IOSTANDARD("LVDS")
    ) clk_buffer (
        .I(clk_p),
        .IB(clk_n),
        .O(clk)
    );

    always @(posedge clk) begin
        counter <= counter + 1;
        if (counter == 100_000_000) begin // Adjusted for 200 MHz clock (200M / 2 = 100M cycles for 1 Hz toggle)
            led <= ~led;
            counter <= 0;
        end
    end

endmodule
