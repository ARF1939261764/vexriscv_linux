module axi_sram_wrapper(
  //axi4 slave interface
  //clock & reset
  input  logic        clk,
  input  logic        rst_n,
  //aw
  input  logic[  7:0] sram_axi4_slv_awid,
  input  logic[ 31:0] sram_axi4_slv_awaddr,
  input  logic[  7:0] sram_axi4_slv_awlen,
  input  logic[  2:0] sram_axi4_slv_awsize,
  input  logic[  1:0] sram_axi4_slv_awburst,
  input  logic        sram_axi4_slv_awlock,
  input  logic[  3:0] sram_axi4_slv_awcache,
  input  logic[  2:0] sram_axi4_slv_awprot,
  input  logic[  3:0] sram_axi4_slv_awqos,
  input  logic[  3:0] sram_axi4_slv_awregion,
  input  logic        sram_axi4_slv_awvalid,
  output logic        sram_axi4_slv_awready,
  input  logic[ 63:0] sram_axi4_slv_wdata,
  input  logic[ 7:0]  sram_axi4_slv_wstrb,
  input  logic        sram_axi4_slv_wlast,
  input  logic        sram_axi4_slv_wvalid,
  output logic        sram_axi4_slv_wready,
  output logic[  7:0] sram_axi4_slv_bid,
  output logic[  1:0] sram_axi4_slv_bresp,
  output logic        sram_axi4_slv_bvalid,
  input  logic        sram_axi4_slv_bready,
  input  logic[  7:0] sram_axi4_slv_arid,
  input  logic[ 31:0] sram_axi4_slv_araddr,
  input  logic[  7:0] sram_axi4_slv_arlen,
  input  logic[  2:0] sram_axi4_slv_arsize,
  input  logic[  1:0] sram_axi4_slv_arburst,
  input  logic        sram_axi4_slv_arlock,
  input  logic[  3:0] sram_axi4_slv_arcache,
  input  logic[  2:0] sram_axi4_slv_arprot,
  input  logic[  3:0] sram_axi4_slv_arqos,
  input  logic[  3:0] sram_axi4_slv_arregion,
  input  logic        sram_axi4_slv_arvalid,
  output logic        sram_axi4_slv_arready,
  output logic[  7:0] sram_axi4_slv_rid,
  output logic[ 63:0] sram_axi4_slv_rdata,
	output logic[  1:0] sram_axi4_slv_rresp,
  output logic        sram_axi4_slv_rlast,
  output logic        sram_axi4_slv_rvalid,
  input  logic        sram_axi4_slv_rready
);

/*autowire*/

/*autotieoff*/

/*axi_sram_64 auto_template(
  .s_aclk(clk),
  .s_aresetn(rst_n),
	.\(.*\)_\(.*\)lock(\1_\2lock),
	.s_axi_\(.*\)(sram_axi4_slv_\1[]),
  ..*(),
);*/
axi_sram_64 axi_sram_64_inst(/*autoinst*/
			     // Outputs
			     .rsta_busy		(),		 // Templated
			     .rstb_busy		(),		 // Templated
			     .s_axi_awready	(sram_axi4_slv_awready), // Templated
			     .s_axi_wready	(sram_axi4_slv_wready), // Templated
			     .s_axi_bid		(sram_axi4_slv_bid[3:0]), // Templated
			     .s_axi_bresp	(sram_axi4_slv_bresp[1:0]), // Templated
			     .s_axi_bvalid	(sram_axi4_slv_bvalid), // Templated
			     .s_axi_arready	(sram_axi4_slv_arready), // Templated
			     .s_axi_rid		(sram_axi4_slv_rid[3:0]), // Templated
			     .s_axi_rdata	(sram_axi4_slv_rdata[63:0]), // Templated
			     .s_axi_rresp	(sram_axi4_slv_rresp[1:0]), // Templated
			     .s_axi_rlast	(sram_axi4_slv_rlast), // Templated
			     .s_axi_rvalid	(sram_axi4_slv_rvalid), // Templated
			     // Inputs
			     .s_aclk		(clk),		 // Templated
			     .s_aresetn		(rst_n),	 // Templated
			     .s_axi_awid	(sram_axi4_slv_awid[3:0]), // Templated
			     .s_axi_awaddr	(sram_axi4_slv_awaddr[31:0]), // Templated
			     .s_axi_awlen	(sram_axi4_slv_awlen[7:0]), // Templated
			     .s_axi_awsize	(sram_axi4_slv_awsize[2:0]), // Templated
			     .s_axi_awburst	(sram_axi4_slv_awburst[1:0]), // Templated
			     .s_axi_awvalid	(sram_axi4_slv_awvalid), // Templated
			     .s_axi_wdata	(sram_axi4_slv_wdata[63:0]), // Templated
			     .s_axi_wstrb	(sram_axi4_slv_wstrb[7:0]), // Templated
			     .s_axi_wlast	(sram_axi4_slv_wlast), // Templated
			     .s_axi_wvalid	(sram_axi4_slv_wvalid), // Templated
			     .s_axi_bready	(sram_axi4_slv_bready), // Templated
			     .s_axi_arid	(sram_axi4_slv_arid[3:0]), // Templated
			     .s_axi_araddr	(sram_axi4_slv_araddr[31:0]), // Templated
			     .s_axi_arlen	(sram_axi4_slv_arlen[7:0]), // Templated
			     .s_axi_arsize	(sram_axi4_slv_arsize[2:0]), // Templated
			     .s_axi_arburst	(sram_axi4_slv_arburst[1:0]), // Templated
			     .s_axi_arvalid	(sram_axi4_slv_arvalid), // Templated
			     .s_axi_rready	(sram_axi4_slv_rready)); // Templated

endmodule
// Local Variables:
// verilog-auto-tieoff-declaration:"assign"
// verilog-library-flags:("-y ../sim/model/axi_sram_64/")
// verilog-library-extensions:(".v" ".sv")
// End:
