`timescale 1ns/1ps

module cdc_sync (
    input  logic clk,
    input  logic reset,
    input  logic async_in,
    output logic sync_out
);
    (* async_reg = "true", keep = "true" *) logic meta, settled;

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            meta    <= 1'b0;
            settled <= 1'b0;
        end else begin
            meta    <= async_in;
            settled <= meta;
        end
    end

    assign sync_out = settled;
endmodule
