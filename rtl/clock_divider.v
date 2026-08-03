module clock_divider #(
    parameter CLK_FREQ = 50_000_000,
    parameter PERIOD = 10          // seconds
)(
    input clk,
    input reset,
    output reg slow_clk
);

localparam integer COUNT_MAX = (CLK_FREQ * PERIOD)/2 - 1;

reg [31:0] count;

always @(posedge clk ) begin
    if (reset) begin
        count <= 0;
        slow_clk <= 0;
    end
    else begin
        if (count == COUNT_MAX) begin
            count <= 0;
            slow_clk <= ~slow_clk;
        end
        else
            count <= count + 1;
    end
end

endmodule