`timescale 1ns/1ps

module fifo_tb;

reg clk;
reg rst;

reg wr_en;
reg rd_en;

reg [7:0] data_in;

wire [7:0] data_out;
wire full;
wire empty;

fifo DUT(
    .clk(clk),
    .rst(rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .data_in(data_in),
    .data_out(data_out),
    .full(full),
    .empty(empty)
);

always #10 clk = ~clk;

initial
begin

    $dumpfile("fifo.vcd");
    $dumpvars(0,fifo_tb);

    clk = 0;
    rst = 1;

    wr_en = 0;
    rd_en = 0;

    #20;
    rst = 0;

    // Write data
    data_in = 8'h11; wr_en = 1; #20;
    data_in = 8'h22; #20;
    data_in = 8'h33; #20;
    data_in = 8'h44; #20;

    wr_en = 0;

    // Read data
    rd_en = 1;

    #80;

    rd_en = 0;

    #50;

    $finish;

end

initial
begin
    $monitor("Time=%0t DataOut=%h Full=%b Empty=%b",
              $time,data_out,full,empty);
end

endmodule