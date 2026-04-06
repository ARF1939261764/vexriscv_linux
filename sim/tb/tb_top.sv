`timescale 1ns/1ps
module tb_top;

logic clk;
logic rst_n;
logic [31:0] intr;

top top(/*autoinst*/
	// Inputs
	.clk				(clk),
	.intr				(intr[31:0]),
	.rst_n				(rst_n));


initial begin
  rst_n = 0;
  intr = 0;
  #100;
   rst_n = 1;
end

initial begin
  forever begin
    #5 clk = ~clk;
  end
end


initial begin
  $fsdbDumpfile("wave.fsdb");
  $fsdbDumpvars();
  $fsdbDumpMDA();
end

endmodule
// Local Variables:
// verilog-auto-tieoff-declaration:"assign"
// verilog-library-flags:("-y ./" "-y ../../design/")
// verilog-library-extensions:(".v" ".sv")
// End:

