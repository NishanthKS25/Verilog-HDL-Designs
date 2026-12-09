
`timescale 1ns / 1ps

module sync_fifo_tb;

    parameter DATA_WIDTH = 8;
    parameter FIFO_DEPTH = 8;

    reg clk, rst, wr_en, rd_en;
    reg [DATA_WIDTH-1:0] din;

    wire [DATA_WIDTH-1:0] dout;
    wire full, empty;

    integer i;
    integer errors;

    sync_fifo #(
        .DATA_WIDTH(DATA_WIDTH),
        .FIFO_DEPTH(FIFO_DEPTH)
    ) DUT (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .din(din),
        .dout(dout),
        .full(full),
        .empty(empty)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        rst = 1;
        wr_en = 0;
        rd_en = 0;
        din = 0;
        errors = 0;

        // Reset
        repeat(2) @(negedge clk);
        rst = 0;

        // Test 1: Write 8 words
        for(i = 0; i < FIFO_DEPTH; i = i + 1) begin
            @(negedge clk);
            wr_en = 1;
            din = i + 8'h10;
        end

        @(negedge clk);
        wr_en = 0;

        #1;
        if(full !== 1'b1) begin
            $display("ERROR: FULL flag");
            errors = errors + 1;
        end
        else
            $display("PASS: FULL detected");

        // Test 2: Overflow
        @(negedge clk);
        wr_en = 1;
        din = 8'hFF;

        @(negedge clk);
        wr_en = 0;

        if(full !== 1'b1) begin
            $display("ERROR: Overflow");
            errors = errors + 1;
        end
        else
            $display("PASS: Overflow blocked");

        // Test 3: Read all data
        @(negedge clk);
        rd_en = 1;

        for(i = 0; i < FIFO_DEPTH; i = i + 1) begin
            @(posedge clk);
            #1;

            if(dout !== (i + 8'h10)) begin
                $display("ERROR: Expected %h, got %h",
                         i + 8'h10, dout);
                errors = errors + 1;
            end
            else
                $display("PASS: Read %h", dout);
        end

        @(negedge clk);
        rd_en = 0;

        #1;
        if(empty !== 1'b1) begin
            $display("ERROR: EMPTY flag");
            errors = errors + 1;
        end
        else
            $display("PASS: EMPTY detected");

        // Test 4: Underflow
        @(negedge clk);
        rd_en = 1;

        @(negedge clk);
        rd_en = 0;

        if(empty !== 1'b1) begin
            $display("ERROR: Underflow");
            errors = errors + 1;
        end
        else
            $display("PASS: Underflow blocked");

        // Test 5: Simultaneous read and write
        // First write one word
        @(negedge clk);
        wr_en = 1;
        din = 8'hA5;

        @(negedge clk);
        wr_en = 0;
        rd_en = 1;

        // Now perform simultaneous read/write
        @(negedge clk);
        wr_en = 1;
        rd_en = 1;
        din = 8'h5A;

        @(posedge clk);
        #1;

        if(dout !== 8'hA5) begin
            $display("ERROR: Simultaneous read/write");
            errors = errors + 1;
        end
        else
            $display("PASS: Simultaneous read/write");

        @(negedge clk);
        wr_en = 0;
        rd_en = 0;

        // Final result
        if(errors == 0)
            $display("ALL TESTS PASSED!");
        else
            $display("TESTS FAILED: %0d errors", errors);

        $finish;
    end

endmodule
