
`timescale 1ns / 1ps

module demux_1to4(
    input s1, s0, d,
    output reg i0, i1, i2, i3
);

    always @(*) begin

        i0 = 1'b0;
        i1 = 1'b0;
        i2 = 1'b0;
        i3 = 1'b0;

        case({s1,s0})

            2'b00: i0 = d;
            2'b01: i1 = d;
            2'b10: i2 = d;
            2'b11: i3 = d;

        endcase
    end

endmodule
