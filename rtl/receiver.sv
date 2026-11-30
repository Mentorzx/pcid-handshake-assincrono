`timescale 1ns/1ps

module receiver (
    input  logic        clk,
    input  logic        reset,
    input  logic        req_sync,
    input  logic [15:0] cdc_data,
    output logic        ack,
    output logic        rx_done,
    input  logic        out_ready,
    output logic [15:0] data_out,
    output logic        out_valid,
    output logic        out_done
);
    localparam logic [3:0] LAST_WORD = 4'd15;

    typedef enum logic [1:0] {WAIT_REQ_HIGH, WAIT_REQ_LOW, TRANSMIT, COMPLETE} state_t;

    state_t state;
    logic [3:0] receive_index, output_index;
    logic [15:0] words [0:15];

    assign out_valid = !reset && state == TRANSMIT;
    assign data_out  = out_valid ? words[output_index] : 16'd0;

    always_ff @(posedge clk) begin
        if (!reset && state == WAIT_REQ_HIGH && req_sync)
            words[receive_index] <= cdc_data;
    end

    always_ff @(posedge clk or posedge reset) begin
        if (reset) begin
            state         <= WAIT_REQ_HIGH;
            receive_index <= 4'd0;
            output_index  <= 4'd0;
            ack           <= 1'b0;
            rx_done       <= 1'b0;
            out_done      <= 1'b0;
        end else begin
            case (state)
                WAIT_REQ_HIGH: if (req_sync) begin
                    ack   <= 1'b1;
                    state <= WAIT_REQ_LOW;
                    if (receive_index == LAST_WORD)
                        rx_done <= 1'b1;
                end
                WAIT_REQ_LOW: if (!req_sync) begin
                    ack <= 1'b0;
                    if (receive_index == LAST_WORD)
                        state <= TRANSMIT;
                    else begin
                        receive_index <= receive_index + 4'd1;
                        state         <= WAIT_REQ_HIGH;
                    end
                end
                TRANSMIT: if (out_ready) begin
                    if (output_index == LAST_WORD) begin
                        out_done <= 1'b1;
                        state    <= COMPLETE;
                    end else
                        output_index <= output_index + 4'd1;
                end
                COMPLETE: begin end
                default: begin
                    state         <= WAIT_REQ_HIGH;
                    receive_index <= 4'd0;
                    output_index  <= 4'd0;
                    ack           <= 1'b0;
                    rx_done       <= 1'b0;
                    out_done      <= 1'b0;
                end
            endcase
        end
    end
endmodule
