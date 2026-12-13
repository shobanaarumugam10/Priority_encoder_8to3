module priority_encoder_8to3 (
    input  wire [7:0] in,     // 8-bit input
    output reg  [2:0] out,    // 3-bit encoded output
    output reg        valid   // Valid output flag (1 when any input bit is high)
);

    always @(*) begin
        // Default assignments to prevent inferred latches
        valid = 1'b1;
        out   = 3'b000;

        casez (in)
            8'b1???????: out = 3'b111; // in[7] has highest priority
            8'b01??????: out = 3'b110; // in[6]
            8'b001?????: out = 3'b101; // in[5]
            8'b0001????: out = 3'b100; // in[4]
            8'b00001???: out = 3'b011; // in[3]
            8'b000001??: out = 3'b010; // in[2]
            8'b0000001?: out = 3'b001; // in[1]
            8'b00000001: out = 3'b000; // in[0] has lowest priority
            default: begin
                out   = 3'b000;
                valid = 1'b0;          // No active high inputs (in == 8'b00000000)
            end
        endcase
    end

endmodule
