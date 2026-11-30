`timescale 1ns/1ps

module reset_sync (
    input  logic clk,
    input  logic async_reset,
    output logic local_reset
);
    (* async_reg = "true", keep = "true" *) logic first_stage, second_stage;

    always_ff @(posedge clk or posedge async_reset) begin
        if (async_reset) begin
            first_stage  <= 1'b1;
            second_stage <= 1'b1;
        end else begin
            first_stage  <= 1'b0;
            second_stage <= first_stage;
        end
    end

    assign local_reset = second_stage;
endmodule
