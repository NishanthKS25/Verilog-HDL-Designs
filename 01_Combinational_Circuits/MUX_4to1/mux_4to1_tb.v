`timescale 1ns / 1ps

module mux_4to1_tb;

    reg a, b, c, d;
    reg [1:0] s;
    wire y;

    integer i, j;

    mux_4to1 DUT(
        .a(a),
        .b(b),
        .c(c),
        .d(d),
        .s(s),
        .y(y)
    );

    initial begin

        for (i = 0; i < 16; i = i + 1) begin

            {a,b,c,d} = i;

            for (j = 0; j < 4; j = j + 1) begin

                s = j;
                #10;

                case(s)
                    2'b00: if(y !== a) $display("ERROR");
                    2'b01: if(y !== b) $display("ERROR");
                    2'b10: if(y !== c) $display("ERROR");
                    2'b11: if(y !== d) $display("ERROR");
                endcase

            end
        end

        $display("Simulation completed!");
        $finish;

    end

endmodule