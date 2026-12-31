module blink_tb;
  logic clk = 0;
  logic [3:0] cnt = 0;

  always #5 clk = ~clk;              // clock with a 10 ns period
  always @(posedge clk) cnt <= cnt + 1;

  initial begin
    $dumpfile("blink.vcd");
    $dumpvars(0, blink_tb);
    #200 $finish;
  end
endmodule
