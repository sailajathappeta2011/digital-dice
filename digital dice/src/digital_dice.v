```verilog
//============================================================
// Digital Dice
// Description : Generates a dice value from 1 to 6
// Inputs      : clk, reset, roll
// Outputs     : dice, valid
//============================================================

module digital_dice (
    input  wire       clk,
    input  wire       reset,
    input  wire       roll,

    output reg  [2:0] dice,
    output reg        valid
);

    // Free-running counter
    reg [15:0] counter;

    // Counter
    always @(posedge clk or posedge reset) begin
        if (reset)
            counter <= 16'd0;
        else
            counter <= counter + 16'd1;
    end

    // Dice generation
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            dice  <= 3'd1;
            valid <= 1'b0;
        end
        else begin
            valid <= 1'b0;

            if (roll) begin

                // Convert counter value to 1-6
                case (counter % 6)

                    3'd0: dice <= 3'd1;
                    3'd1: dice <= 3'd2;
                    3'd2: dice <= 3'd3;
                    3'd3: dice <= 3'd4;
                    3'd4: dice <= 3'd5;
                    3'd5: dice <= 3'd6;

                    default: dice <= 3'd1;

                endcase

                valid <= 1'b1;
            end
        end
    end

endmodule
```
