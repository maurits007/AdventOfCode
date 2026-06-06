`timescale 1ns/1ps
module tb (

  );

  logic clk = 0;
  logic rst = 1;
  logic start = 0;
  logic [6:0] start_count = 7'd50;
  logic [10:0] amount_of_0s;
  logic done;

  logic [15:0] mem [5000];

  initial begin
    $dumpfile("tb.vcd");
    $dumpvars(0, tb, tb.DUT);
  end

  initial
  begin
    $display("Starting");
    $display("Initializing memory");
    $readmemh("2025/Day1/val_bin.mem", mem);
    $display("Memory initialized");
    $display("Test memory contents:");
    $display("Value at 0: %h", mem[0]);
    $display("Value at 1: %h", mem[1]);
    $display("Value at 2: %h", mem[2]);

    $display("Starting function");
    #100 rst = 0;
    #100 start = 1;
    #10 start = 0;




  end

  always
  begin
    #5;
    clk = ~clk;
  end

initial begin
  wait(done == 1);
  $finish;

end

  top_module DUT(.*);

//Watchdog
int counter_wd = 0;
always_ff @( posedge clk ) begin
  counter_wd <= counter_wd + 1;
  if(counter_wd > 100000) $finish;
end

endmodule

