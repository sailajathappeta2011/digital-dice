```verilog
//============================================================
// Testbench for Digital Dice
//============================================================

`timescale 1ns/1ps

module digital_dice_tb;

    reg clk;
    reg reset;
    reg roll;

    wire [2:0] dice;
    wire valid;

    // Instantiate the Digital Dice
    digital_dice uut (
        .clk   (clk),
        .reset (reset),
        .roll  (roll),
        .dice  (dice),
        .valid (valid)
    );

    // Clock generation
    // 10 ns clock period
    always #5 clk = ~clk;

    // Test sequence
    initial begin

        // Initialize signals
        clk   = 1'b0;
        reset = 1'b1;
        roll  = 1'b0;

        // Reset
        #20;
        reset = 1'b0;

        // Roll 1
        #20;
        roll = 1'b1;
        #10;
        roll = 1'b0;

        // Roll 2
        #30;
        roll = 1'b1;
        #10;
        roll = 1'b0;

        // Roll 3
        #30;
        roll = 1'b1;
        #10;
        roll = 1'b0;

        // Roll 4
        #30;
        roll = 1'b1;
        #10;
        roll = 1'b0;

        // Roll 5
        #30;
        roll = 1'b1;
        #10;
        roll = 1'b0;

        // Roll 6
        #30;
        roll = 1'b1;
        #10;
        roll = 1'b0;

        #30;

        $finish;
    end

    // Display results
    always @(posedge clk) begin
        if (valid) begin
            $display("Time = %0t ns : Dice Value = %0d",
                     $time, dice);
        end
    end

endmodule
```
