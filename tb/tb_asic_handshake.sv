`timescale 1ns/1ps

module tb_asic_handshake;
    localparam int WORDS = 16;

    logic CLK_A = 1'b0;
    logic CLK_B = 1'b0;
    logic RESET = 1'b0;
    logic [15:0] DATA_IN = '0;
    logic IN_VALID = 1'b0;
    logic IN_READY;
    logic RX_DONE;
    logic OUT_READY = 1'b0;
    logic [15:0] DATA_OUT;
    logic OUT_VALID;
    logic OUT_DONE;

    asic_handshake dut (
        .CLK_A(CLK_A), .CLK_B(CLK_B), .RESET(RESET),
        .DATA_IN(DATA_IN), .IN_VALID(IN_VALID), .IN_READY(IN_READY),
        .RX_DONE(RX_DONE), .OUT_READY(OUT_READY), .DATA_OUT(DATA_OUT),
        .OUT_VALID(OUT_VALID), .OUT_DONE(OUT_DONE)
    );

    int clk_a_ns, clk_b_ns, phase_b_ps;
    string vcd_file;
    string scenario = "initial reset";
    int resets_checked = 0;

    logic [15:0] expected [0:WORDS-1];
    int input_count, request_count, ack_count, handshake_count, output_count;
    int input_bubbles, output_stalls;
    int stalls_by_word [0:WORDS-1];
    logic [1:0] cdc_phase;
    logic [15:0] cdc_held_word, stalled_output;
    bit stall_pending, rx_done_seen;

    realtime last_a_edge, last_b_edge, phase_event_time;
    int a_edges_since_reset, b_edges_since_reset;
    logic ack_sample, ack_previous_sample, ack_a_at_edge;
    logic req_sample, req_previous_sample, req_b_at_edge;

    initial begin
        if (!$value$plusargs("clk_a_ns=%d", clk_a_ns))
            clk_a_ns = 10;
        if (!$value$plusargs("clk_b_ns=%d", clk_b_ns))
            clk_b_ns = 14;
        if (!$value$plusargs("phase_b_ps=%d", phase_b_ps))
            phase_b_ps = 2300;
        if (clk_a_ns < 2 || clk_b_ns < 2 || clk_a_ns == clk_b_ns || phase_b_ps <= 0)
            $fatal(1, "Clock periods must be distinct and >= 2 ns, with a positive B phase offset");

        // Without +vcd, write to the current directory so that flows which do
        // not create build/ (e.g. the course Makefile.simulation) still work.
        if (!$value$plusargs("vcd=%s", vcd_file))
            vcd_file = "asic_handshake.vcd";
        $dumpfile(vcd_file);
        $dumpvars(0, tb_asic_handshake);
        $display("Clocks: A=%0d ns, B=%0d ns, B offset=%0d ps", clk_a_ns, clk_b_ns, phase_b_ps);

        fork
            forever #(clk_a_ns / 2.0) CLK_A = ~CLK_A;
            begin
                #(phase_b_ps / 1000.0);
                forever #(clk_b_ns / 2.0) CLK_B = ~CLK_B;
            end
            begin
                #(500 * (clk_a_ns + clk_b_ns) + phase_b_ps / 1000.0);
                $fatal(1, "[%s] Timeout (inputs=%0d requests=%0d acks=%0d handshakes=%0d outputs=%0d)",
                       scenario, input_count, request_count, ack_count, handshake_count, output_count);
            end
        join
    end

    // Sample before nonblocking assignments to match what the DUT sees at each edge.
    always @(posedge CLK_A or posedge RESET) begin
        if (RESET) begin
            a_edges_since_reset = 0;
            ack_sample = 1'b0;
            ack_previous_sample = 1'b0;
            ack_a_at_edge = 1'b0;
            input_count = 0;
            input_bubbles = 0;
        end else begin
            last_a_edge = $realtime;
            a_edges_since_reset++;
            ack_previous_sample = ack_sample;
            ack_sample = dut.ack;
            ack_a_at_edge = dut.ack_a;

            if (dut.reset_a === 1'b0) begin
                if (IN_READY !== (input_count < WORDS))
                    $fatal(1, "[%s] IN_READY=%b after %0d accepted words", scenario, IN_READY, input_count);
                if (IN_READY && IN_VALID) begin
                    if (DATA_IN !== expected[input_count])
                        $fatal(1, "[%s] Input %0d: got %h, expected %h",
                               scenario, input_count, DATA_IN, expected[input_count]);
                    input_count++;
                end else if (IN_READY) begin
                    input_bubbles++;
                end
            end
        end
    end

    always @(posedge CLK_B or posedge RESET) begin
        if (RESET) begin
            b_edges_since_reset = 0;
            req_sample = 1'b0;
            req_previous_sample = 1'b0;
            req_b_at_edge = 1'b0;
            output_count = 0;
            output_stalls = 0;
            stall_pending = 1'b0;
            rx_done_seen = 1'b0;
            stalled_output = '0;
            for (int word_index = 0; word_index < WORDS; word_index++)
                stalls_by_word[word_index] = 0;
        end else begin
            last_b_edge = $realtime;
            b_edges_since_reset++;
            req_previous_sample = req_sample;
            req_sample = dut.req;
            req_b_at_edge = dut.req_b;

            if (dut.reset_b === 1'b0) begin
                if ((^{RX_DONE, OUT_VALID, OUT_DONE}) === 1'bx)
                    $fatal(1, "[%s] Unknown receiver status", scenario);
                if (RX_DONE && ack_count < WORDS)
                    $fatal(1, "[%s] RX_DONE after only %0d acknowledgements", scenario, ack_count);
                if (rx_done_seen && !RX_DONE)
                    $fatal(1, "[%s] RX_DONE cleared before reset", scenario);
                if (OUT_DONE !== (output_count == WORDS))
                    $fatal(1, "[%s] OUT_DONE=%b after %0d accepted outputs", scenario, OUT_DONE, output_count);
                if (stall_pending && (!OUT_VALID || DATA_OUT !== stalled_output))
                    $fatal(1, "[%s] OUT_VALID or DATA_OUT changed during backpressure on word %0d",
                           scenario, output_count);

                rx_done_seen = RX_DONE;
                stall_pending = OUT_VALID && !OUT_READY;
                if (OUT_VALID) begin
                    if (!RX_DONE || output_count >= WORDS)
                        $fatal(1, "[%s] Unexpected OUT_VALID (RX_DONE=%b, outputs=%0d)",
                               scenario, RX_DONE, output_count);
                    if (DATA_OUT !== expected[output_count])
                        $fatal(1, "[%s] Output %0d: got %h, expected %h",
                               scenario, output_count, DATA_OUT, expected[output_count]);

                    if (OUT_READY) begin
                        output_count++;
                    end else begin
                        stalled_output = DATA_OUT;
                        output_stalls++;
                        stalls_by_word[output_count]++;
                    end
                end
            end
        end
    end

    always @(negedge dut.reset_a) begin
        if (RESET !== 1'b0 || $realtime != last_a_edge || a_edges_since_reset < 2)
            $fatal(1, "[%s] Sender reset did not release on a synchronized CLK_A edge", scenario);
    end

    always @(negedge dut.reset_b) begin
        if (RESET !== 1'b0 || $realtime != last_b_edge || b_edges_since_reset < 2)
            $fatal(1, "[%s] Receiver reset did not release on a synchronized CLK_B edge", scenario);
    end

    always @(dut.ack_a) begin
        if (RESET === 1'b0 && dut.reset_a === 1'b0 &&
            ($realtime != last_a_edge || dut.ack_a !== ack_previous_sample))
            $fatal(1, "[%s] ACK crossed without synchronization to CLK_A", scenario);
    end

    always @(dut.req_b) begin
        if (RESET === 1'b0 && dut.reset_b === 1'b0 &&
            ($realtime != last_b_edge || dut.req_b !== req_previous_sample))
            $fatal(1, "[%s] REQ crossed without synchronization to CLK_B", scenario);
    end

    // The 1 ps delay groups changes from the same RTL update in a single observation.
    always @(dut.req or dut.ack or dut.cdc_data or posedge RESET) begin
        phase_event_time = $realtime;
        #1ps;
        if (RESET) begin
            cdc_phase = 2'b00;
            cdc_held_word = '0;
            request_count = 0;
            ack_count = 0;
            handshake_count = 0;
        end else if (dut.reset_a === 1'b0 && dut.reset_b === 1'b0) begin
            if (cdc_phase != 2'b00 && dut.cdc_data !== cdc_held_word)
                $fatal(1, "[%s] CDC data changed before handshake %0d completed", scenario, request_count);

            if ({dut.req, dut.ack} !== cdc_phase) begin
                case ({cdc_phase, dut.req, dut.ack})
                    4'b00_10: begin
                        if (input_count != WORDS || request_count >= WORDS ||
                            ack_a_at_edge !== 1'b0 || phase_event_time != last_a_edge)
                            $fatal(1, "[%s] Unexpected REQ rise (inputs=%0d, previous requests=%0d)",
                                   scenario, input_count, request_count);
                        if (dut.cdc_data !== expected[request_count])
                            $fatal(1, "[%s] CDC word %0d: got %h, expected %h",
                                   scenario, request_count, dut.cdc_data, expected[request_count]);
                        cdc_held_word = dut.cdc_data;
                        request_count++;
                    end
                    4'b10_11: begin
                        if (req_b_at_edge !== 1'b1 || phase_event_time != last_b_edge)
                            $fatal(1, "[%s] ACK rose before the receiver sampled synchronized REQ", scenario);
                        ack_count++;
                    end
                    4'b11_01: begin
                        if (ack_a_at_edge !== 1'b1 || phase_event_time != last_a_edge)
                            $fatal(1, "[%s] REQ fell before the sender sampled synchronized ACK", scenario);
                    end
                    4'b01_00: begin
                        if (req_b_at_edge !== 1'b0 || phase_event_time != last_b_edge)
                            $fatal(1, "[%s] ACK fell before the receiver sampled deasserted REQ", scenario);
                        handshake_count++;
                    end
                    default: $fatal(1, "[%s] Invalid CDC phase transition %b -> %b%b",
                                    scenario, cdc_phase, dut.req, dut.ack);
                endcase
                cdc_phase = {dut.req, dut.ack};
            end
        end
    end

    always @(posedge RX_DONE) begin
        // RX_DONE and the last ACK may rise on the same edge.
        #2ps;
        if (!RESET && ack_count != WORDS)
            $fatal(1, "[%s] RX_DONE rose before all words were received", scenario);
    end

    always @(posedge OUT_DONE) begin
        if (!RESET && output_count != WORDS)
            $fatal(1, "[%s] OUT_DONE rose before the last output was accepted", scenario);
    end

    task automatic reset_dut;
        RESET = 1'b1;
        IN_VALID = 1'b0;
        OUT_READY = 1'b0;
        DATA_IN = '0;

        #2ps;
        if ({dut.reset_a, dut.reset_b} !== 2'b11 ||
            {dut.req, dut.ack, dut.req_b, dut.ack_a, IN_READY, RX_DONE, OUT_VALID, OUT_DONE} !== 8'b0)
            $fatal(1, "[%s] Asynchronous reset did not clear the protocol and interfaces", scenario);

        repeat (2) @(negedge CLK_A);
        #247ps;
        RESET = 1'b0;
        wait (dut.reset_a === 1'b0 && dut.reset_b === 1'b0);
        @(negedge CLK_A);
        if ({IN_READY, RX_DONE, OUT_VALID, OUT_DONE} !== 4'b1000 ||
            {dut.req, dut.ack, dut.req_b, dut.ack_a} !== 4'b0 || cdc_phase !== 2'b00)
            $fatal(1, "[%s] Incorrect idle state after reset release", scenario);
        resets_checked++;
    endtask

    task automatic load_words(input logic [15:0] tag);
        // Distinct tags make stale words from any interrupted block observable.
        expected[0]  = 16'h0000 ^ tag;
        expected[1]  = 16'hffff ^ tag;
        expected[2]  = 16'h8001 ^ tag;
        expected[3]  = 16'h7ffe ^ tag;
        expected[4]  = 16'h55aa ^ tag;
        expected[5]  = 16'haa55 ^ tag;
        expected[6]  = 16'h0123 ^ tag;
        expected[7]  = 16'hfedc ^ tag;
        expected[8]  = 16'h0f0f ^ tag;
        expected[9]  = 16'hf0f0 ^ tag;
        expected[10] = 16'h1357 ^ tag;
        expected[11] = 16'h2468 ^ tag;
        expected[12] = 16'hdead ^ tag;
        expected[13] = 16'hbeef ^ tag;
        expected[14] = 16'h00ff ^ tag;
        expected[15] = 16'hff00 ^ tag;
    endtask

    task automatic send_words(input int count);
        int bubble_cycles;
        for (int word_index = 0; word_index < count; word_index++) begin
            case (word_index)
                0: bubble_cycles = 3;
                3, 7, 12, 15: bubble_cycles = 2;
                default: bubble_cycles = 0;
            endcase

            @(negedge CLK_A);
            if (bubble_cycles != 0) begin
                IN_VALID = 1'b0;
                DATA_IN = 16'hf00d;
                repeat (bubble_cycles) @(negedge CLK_A);
            end
            IN_VALID = 1'b1;
            DATA_IN = expected[word_index];
            do @(posedge CLK_A); while (IN_READY !== 1'b1);
        end
        @(negedge CLK_A);
        IN_VALID = 1'b0;
    endtask

    task automatic abort_handshake(input string name, input logic [15:0] tag, input logic [1:0] phase);
        scenario = name;
        load_words(tag);
        send_words(WORDS);
        wait ({dut.req, dut.ack} === phase);
        #25ps;
        if (cdc_phase !== phase || output_count != 0)
            $fatal(1, "[%s] Did not reach the requested CDC phase", scenario);
        reset_dut();
        $display("Reset recovered from CDC phase %b (%s)", phase, scenario);
    endtask

    task automatic receive_block;
        int stall_cycles;
        wait (RX_DONE === 1'b1);
        for (int word_index = 0; word_index < WORDS; word_index++) begin
            case (word_index)
                0: stall_cycles = 3;
                6: stall_cycles = 2;
                15: stall_cycles = 4;
                default: stall_cycles = 0;
            endcase

            if (stall_cycles != 0) begin
                @(negedge CLK_B);
                OUT_READY = 1'b0;
                wait (OUT_VALID === 1'b1);
                repeat (stall_cycles) @(posedge CLK_B);
            end
            @(negedge CLK_B);
            OUT_READY = 1'b1;
            do @(posedge CLK_B); while (OUT_VALID !== 1'b1);
        end
    endtask

    initial begin
        #1ns;
        reset_dut();

        scenario = "partial input capture";
        load_words(16'h5000);
        send_words(5);
        #25ps;
        if (input_count != 5 || request_count != 0)
            $fatal(1, "[%s] Did not reach the requested partial capture", scenario);
        reset_dut();
        $display("Reset recovered after five accepted inputs");

        abort_handshake("request pending", 16'h1000, 2'b10);
        abort_handshake("request acknowledged", 16'h2000, 2'b11);
        abort_handshake("acknowledgement pending deassertion", 16'h3000, 2'b01);

        scenario = "output stalled";
        load_words(16'h4000);
        send_words(WORDS);
        wait (OUT_VALID === 1'b1);
        repeat (3) @(posedge CLK_B);
        #25ps;
        if (output_count != 0 || output_stalls < 3)
            $fatal(1, "[%s] Did not reach backpressure on the first output", scenario);
        reset_dut();
        $display("Reset recovered from backpressure on the first output");

        scenario = "complete block after reset";
        load_words(16'h0000);
        send_words(WORDS);
        receive_block();
        wait (OUT_DONE === 1'b1);

        // Offer an extra input with the consumer still ready to expose wraparound.
        @(negedge CLK_A);
        IN_VALID = 1'b1;
        DATA_IN = 16'hbadd;
        repeat (8) @(negedge CLK_A);
        repeat (8) @(negedge CLK_B);

        if (input_count != WORDS || request_count != WORDS || ack_count != WORDS ||
            handshake_count != WORDS || output_count != WORDS || cdc_phase !== 2'b00)
            $fatal(1, "[%s] Incorrect counts (inputs=%0d requests=%0d acks=%0d handshakes=%0d outputs=%0d)",
                   scenario, input_count, request_count, ack_count, handshake_count, output_count);
        if (input_bubbles < 11 || stalls_by_word[0] < 3 || stalls_by_word[6] < 2 || stalls_by_word[15] < 4)
            $fatal(1, "[%s] Input bubbles or output stalls were not exercised", scenario);
        if ({IN_READY, RX_DONE, OUT_VALID, OUT_DONE} !== 4'b0101)
            $fatal(1, "[%s] Incorrect interface status after the last output", scenario);

        $display("Completed block: inputs=%0d handshakes=%0d outputs=%0d input_bubbles=%0d output_stalls=%0d",
                 input_count, handshake_count, output_count, input_bubbles, output_stalls);

        scenario = "reset after completion";
        reset_dut();
        $display("PASS asic_handshake resets=%0d", resets_checked);
        $finish;
    end
endmodule
