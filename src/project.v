/*
 * Copyright (c) 2024 Your Name
 * SPDX-License-Identifier: Apache-2.0
 */

`default_nettype none

module tt_um_ALU (
    input  wire [7:0] ui_in,    // Dedicated inputs
    output wire [7:0] uo_out,   // Dedicated outputs
    input  wire [7:0] uio_in,   // IOs: Input path
    output wire [7:0] uio_out,  // IOs: Output path
    output wire [7:0] uio_oe,   // IOs: Enable path (active high: 0=input, 1=output)
    input  wire       ena,      // always 1 when the design is powered, so you can ignore it
    input  wire       clk,      // clock
    input  wire       rst_n     // reset_n - low to reset
);
    wire [2:0] A;
    wire [2:0] B;
    wire [1:0] opcode;
    reg [3:0] result;
    assign uo_out[3:0]= result [3:0];

    assign opcode=  ui_in [7:6];
    assign A = ui_in[2:0];
    assign B= ui_in [5:3];

  // All output pins must be assigned. If not used, assign to 0.
  assign uo_out  = ui_in + uio_in;  // Example: ou_out is the sum of ui_in and uio_in
  assign uio_out = 0;
  assign uio_oe  = 0;
    assign uo_out[7:4] = 0;
  // List all unused inputs to prevent warnings
  wire _unused = &{ena, clk, rst_n,uio_in , 1'b0};
    always @(*) begin
        case (opcode)
            2'b00: result = A + B;  // Addition
            2'b01: result = A - B;  // Subtraction
            2'b10: result = A | B;  // OR
            2'b11: result = A & B;  // AND

            default: result = 4'b0000;

        endcase
    end

endmodule
