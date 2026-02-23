module input_skew #(parameter DATA_WIDTH,NO,MUL,ACC)(clk,flat_in,skew_out,shift_row,master_shift_enable,rst);
	input  logic clk,rst;
	input logic master_shift_enable;
    input signed [DATA_WIDTH-1:0] flat_in [NO]; // Flat input (all arrive at T=0)
    output signed [DATA_WIDTH-1:0] skew_out [NO]; // Delayed output

    // Shift registers for each row/col
    // Row 0 needs 0 registers
    // Row 1 needs 1 register
    // ...
    // Row 3 needs 3 registers
    
    genvar i, k;
    generate
        for (i = 0; i < NO; i++) begin : SKEW_ROW
            if (i == 0) begin
                // No Delay for Index 0
                assign skew_out[0] = flat_in[0];
            end else begin
                // Chain of registers for Index i
                logic [DATA_WIDTH-1:0] delay_chain [i:0]; // Depth = i
                
                assign delay_chain[0] = flat_in[i]; // Input
                
                for (k = 0; k < i; k++) begin : CHAIN
                    always_ff @(posedge clk) begin
                        delay_chain[k+1] <= delay_chain[k];
                    end
                end
                
                assign skew_out[i] = delay_chain[i]; // Output
            end
        end
    endgenerate
	// ============================================================
    // STAGGERED ROW SHIFT CONTROL (4-3-2-1 Pattern)
    // ============================================================
    // A 4-bit bus where bit 0 controls Row 0, bit 1 controls Row 1, etc.
    output logic [NO-1:0] shift_row; 

    always_ff @(posedge clk or posedge rst) begin
        if (!rst) begin
            shift_row <= '0;
        end else begin
            // 'master_shift_enable' is the signal from your testbench
            // Hold it HIGH for exactly 4 cycles to run this sequence.
            if (master_shift_enable) begin
                // Shift a '1' into the register from the right on every clock edge
                shift_row <= {shift_row[NO-2:0], 1'b1};
            end else begin
                // Clear all shift signals when we are done
                shift_row <= '0;
            end
        end
    end

endmodule
