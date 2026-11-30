`timescale 1ns/1ps

module sender (
    input  logic        clk,
    input  logic        reset,
    input  logic [15:0] data_in,
    input  logic        in_valid,
    output logic        in_ready,
    input  logic        ack_sync,
    output logic        req,
    output logic [15:0] cdc_data
);
    localparam logic [3:0] LAST_WORD = 4'd15;

    typedef enum logic [2:0] {
        CAPTURE, LOAD_DATA, ASSERT_REQ, WAIT_ACK_HIGH, WAIT_ACK_LOW, COMPLETE
    } state_t;

    state_t state;
    logic [3:0] input_index, transfer_index;
    logic [15:0] words [0:15];
    (* keep = "true" *) logic [15:0] payload;

    assign in_ready = !reset && state == CAPTURE;
    assign cdc_data = payload;

    // Control state makes unwritten entries inaccessible after reset.
    always_ff @(posedge clk) begin
        if (in_valid && in_ready)
            words[input_index] <= data_in;
    end

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            state          <= CAPTURE;
            input_index    <= 4'd0;
            transfer_index <= 4'd0;
            payload        <= 16'd0;
            req            <= 1'b0;
        end else begin
            case (state)
                CAPTURE: if (in_valid) begin
                    if (input_index == LAST_WORD)
                        state <= LOAD_DATA;
                    else
                        input_index <= input_index + 4'd1;
                end
                LOAD_DATA: begin
                    payload <= words[transfer_index];
                    state   <= ASSERT_REQ;
                end
                ASSERT_REQ: begin
                    // Payload has been stable since the preceding CLK_A edge.
                    req   <= 1'b1;
                    state <= WAIT_ACK_HIGH;
                end
                WAIT_ACK_HIGH: if (ack_sync) begin
                    req   <= 1'b0;
                    state <= WAIT_ACK_LOW;
                end
                WAIT_ACK_LOW: if (!ack_sync) begin
                    if (transfer_index == LAST_WORD)
                        state <= COMPLETE;
                    else begin
                        transfer_index <= transfer_index + 4'd1;
                        state          <= LOAD_DATA;
                    end
                end
                COMPLETE: begin end
                default: begin
                    state          <= CAPTURE;
                    input_index    <= 4'd0;
                    transfer_index <= 4'd0;
                    req            <= 1'b0;
                end
            endcase
        end
    end
endmodule
