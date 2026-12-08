
module uart_rx #(
    parameter CLKS_PER_BIT = 4
)(
    input clk,
    input rst,
    input rx,
    output reg [7:0] rx_data,
    output reg rx_valid
);

    localparam IDLE  = 2'b00;
    localparam START = 2'b01;
    localparam DATA  = 2'b10;
    localparam STOP  = 2'b11;

    reg [1:0] state;
    reg [7:0] shift_reg;
    reg [2:0] bit_index;
    reg [15:0] clk_count;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state     <= IDLE;
            rx_data   <= 8'b0;
            shift_reg <= 8'b0;
            rx_valid  <= 1'b0;
            bit_index <= 0;
            clk_count <= 0;
        end
        else begin
            rx_valid <= 1'b0;

            case (state)

                IDLE: begin
                    clk_count <= 0;
                    bit_index <= 0;

                    if (rx == 1'b0)
                        state <= START;
                end

                START: begin
                    if (clk_count < (CLKS_PER_BIT - 1) / 2)
                        clk_count <= clk_count + 1;
                    else begin
                        clk_count <= 0;

                        if (rx == 1'b0)
                            state <= DATA;
                        else
                            state <= IDLE;
                    end
                end

                DATA: begin
                    if (clk_count < CLKS_PER_BIT - 1)
                        clk_count <= clk_count + 1;
                    else begin
                        clk_count <= 0;

                        shift_reg <= {rx, shift_reg[7:1]};

                        if (bit_index < 7)
                            bit_index <= bit_index + 1;
                        else begin
                            bit_index <= 0;
                            state <= STOP;
                        end
                    end
                end

                STOP: begin
                    if (clk_count < CLKS_PER_BIT - 1)
                        clk_count <= clk_count + 1;
                    else begin
                        clk_count <= 0;
                        state <= IDLE;

                        if (rx == 1'b1) begin
                            rx_data <= shift_reg;
                            rx_valid <= 1'b1;
                        end
                    end
                end

                default: begin
                    state <= IDLE;
                    clk_count <= 0;
                end

            endcase
        end
    end

endmodule
