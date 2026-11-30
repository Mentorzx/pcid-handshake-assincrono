`timescale 1ns/1ps

module asic_handshake (
    input  logic        CLK_A,
    input  logic        CLK_B,
    input  logic        RESET,
    input  logic [15:0] DATA_IN,
    input  logic        IN_VALID,
    output logic        IN_READY,
    output logic        RX_DONE,
    input  logic        OUT_READY,
    output logic [15:0] DATA_OUT,
    output logic        OUT_VALID,
    output logic        OUT_DONE
);
    (* keep = "true" *) logic reset_a, reset_b;
    (* keep = "true" *) logic req, ack;
    logic req_b, ack_a;
    (* keep = "true" *) logic [15:0] cdc_data;

    reset_sync u_reset_a (.clk(CLK_A), .async_reset(RESET), .local_reset(reset_a));
    reset_sync u_reset_b (.clk(CLK_B), .async_reset(RESET), .local_reset(reset_b));

    cdc_sync u_req (.clk(CLK_B), .reset(reset_b), .async_in(req), .sync_out(req_b));
    cdc_sync u_ack (.clk(CLK_A), .reset(reset_a), .async_in(ack), .sync_out(ack_a));

    sender u_sender (
        .clk(CLK_A), .reset(reset_a), .data_in(DATA_IN), .in_valid(IN_VALID),
        .in_ready(IN_READY), .ack_sync(ack_a), .req(req), .cdc_data(cdc_data)
    );

    receiver u_receiver (
        .clk(CLK_B), .reset(reset_b), .req_sync(req_b), .cdc_data(cdc_data),
        .ack(ack), .rx_done(RX_DONE), .out_ready(OUT_READY), .data_out(DATA_OUT),
        .out_valid(OUT_VALID), .out_done(OUT_DONE)
    );
endmodule
