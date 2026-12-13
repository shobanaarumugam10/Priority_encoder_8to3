timescale 1ns / 1ps

module tb_priority_encoder_8to3;

    // Testbench signals
    reg  [7:0] in;
    wire [2:0] out;
    wire       valid;

    // Instantiate the Unit Under Test (UUT)
    priority_encoder_8to3 uut (
        .in(in),
        .out(out),
        .valid(valid)
    );

    initial begin
        // Display header for simulation console
        $display("Time\t Input (in)\t\t Output (out)\t Valid");
        $display("-------------------------------------------------------");
        $monitor("%0t\t %b\t %b (%0d)\t %b", $time, in, out, out, valid);

        // 1. Test all-zero input (valid should be 0)
        in = 8'b0000_0000; #10;

        // 2. Test individual active bits from LSB to MSB
        in = 8'b0000_0001; #10; // Expect out = 000, valid = 1
        in = 8'b0000_0010; #10; // Expect out = 001, valid = 1
        in = 8'b0000_0100; #10; // Expect out = 010, valid = 1
        in = 8'b0000_1000; #10; // Expect out = 011, valid = 1
        in = 8'b0001_0000; #10; // Expect out = 100, valid = 1
        in = 8'b0010_0000; #10; // Expect out = 101, valid = 1
        in = 8'b0100_0000; #10; // Expect out = 110, valid = 1
        in = 8'b1000_0000; #10; // Expect out = 111, valid = 1

        // 3. Test priority behavior with multiple simultaneous high inputs
        in = 8'b0000_1011; #10; // Highest active is in[3] -> Expect out = 011
        in = 8'b0111_0000; #10; // Highest active is in[6] -> Expect out = 110
        in = 8'b1010_1010; #10; // Highest active is in[7] -> Expect out = 111
        in = 8'b1111_1111; #10; // Highest active is in[7] -> Expect out = 111

        // End simulation
        $finish;
    end

endmodule
