module noc_bus_wrapper (
  input  logic        clk,
  input  logic        rst_n,
  //axi4 master
  input  logic[  7:0] cpu_ibus_axi4_mst_awid,
  input  logic[ 31:0] cpu_ibus_axi4_mst_awaddr,
  input  logic[  7:0] cpu_ibus_axi4_mst_awlen,
  input  logic[  2:0] cpu_ibus_axi4_mst_awsize,
  input  logic[  1:0] cpu_ibus_axi4_mst_awburst,
  input  logic        cpu_ibus_axi4_mst_awlock,
  input  logic[  3:0] cpu_ibus_axi4_mst_awcache,
  input  logic[  2:0] cpu_ibus_axi4_mst_awprot,
  input  logic[  3:0] cpu_ibus_axi4_mst_awqos,
  input  logic[  3:0] cpu_ibus_axi4_mst_awregion,
  input  logic        cpu_ibus_axi4_mst_awvalid,
  output logic        cpu_ibus_axi4_mst_awready,
  input  logic[ 31:0] cpu_ibus_axi4_mst_wdata,
  input  logic[  3:0] cpu_ibus_axi4_mst_wstrb,
  input  logic        cpu_ibus_axi4_mst_wlast,
  input  logic        cpu_ibus_axi4_mst_wvalid,
  output logic        cpu_ibus_axi4_mst_wready,
  output logic[  7:0] cpu_ibus_axi4_mst_bid,
  output logic[  1:0] cpu_ibus_axi4_mst_bresp,
  output logic        cpu_ibus_axi4_mst_bvalid,
  input  logic        cpu_ibus_axi4_mst_bready,
  input  logic[  7:0] cpu_ibus_axi4_mst_arid,
  input  logic[ 31:0] cpu_ibus_axi4_mst_araddr,
  input  logic[  7:0] cpu_ibus_axi4_mst_arlen,
  input  logic[  2:0] cpu_ibus_axi4_mst_arsize,
  input  logic[  1:0] cpu_ibus_axi4_mst_arburst,
  input  logic        cpu_ibus_axi4_mst_arlock,
  input  logic[  3:0] cpu_ibus_axi4_mst_arcache,
  input  logic[  2:0] cpu_ibus_axi4_mst_arprot,
  input  logic[  3:0] cpu_ibus_axi4_mst_arqos,
  input  logic[  3:0] cpu_ibus_axi4_mst_arregion,
  input  logic        cpu_ibus_axi4_mst_arvalid,
  output logic        cpu_ibus_axi4_mst_arready,
  output logic[  7:0] cpu_ibus_axi4_mst_rid,
  output logic[ 31:0] cpu_ibus_axi4_mst_rdata,
  output logic[  1:0] cpu_ibus_axi4_mst_rresp,
  output logic        cpu_ibus_axi4_mst_rlast,
  output logic        cpu_ibus_axi4_mst_rvalid,
  input  logic        cpu_ibus_axi4_mst_rready,
  //axi4 master
  input  logic[  7:0] cpu_dbus_axi4_mst_awid,
  input  logic[ 31:0] cpu_dbus_axi4_mst_awaddr,
  input  logic[  7:0] cpu_dbus_axi4_mst_awlen,
  input  logic[  2:0] cpu_dbus_axi4_mst_awsize,
  input  logic[  1:0] cpu_dbus_axi4_mst_awburst,
  input  logic        cpu_dbus_axi4_mst_awlock,
  input  logic[  3:0] cpu_dbus_axi4_mst_awcache,
  input  logic[  2:0] cpu_dbus_axi4_mst_awprot,
  input  logic[  3:0] cpu_dbus_axi4_mst_awqos,
  input  logic[  3:0] cpu_dbus_axi4_mst_awregion,
  input  logic        cpu_dbus_axi4_mst_awvalid,
  output logic        cpu_dbus_axi4_mst_awready,
  input  logic[ 31:0] cpu_dbus_axi4_mst_wdata,
  input  logic[  3:0] cpu_dbus_axi4_mst_wstrb,
  input  logic        cpu_dbus_axi4_mst_wlast,
  input  logic        cpu_dbus_axi4_mst_wvalid,
  output logic        cpu_dbus_axi4_mst_wready,
  output logic[  7:0] cpu_dbus_axi4_mst_bid,
  output logic[  1:0] cpu_dbus_axi4_mst_bresp,
  output logic        cpu_dbus_axi4_mst_bvalid,
  input  logic        cpu_dbus_axi4_mst_bready,
  input  logic[  7:0] cpu_dbus_axi4_mst_arid,
  input  logic[ 31:0] cpu_dbus_axi4_mst_araddr,
  input  logic[  7:0] cpu_dbus_axi4_mst_arlen,
  input  logic[  2:0] cpu_dbus_axi4_mst_arsize,
  input  logic[  1:0] cpu_dbus_axi4_mst_arburst,
  input  logic        cpu_dbus_axi4_mst_arlock,
  input  logic[  3:0] cpu_dbus_axi4_mst_arcache,
  input  logic[  2:0] cpu_dbus_axi4_mst_arprot,
  input  logic[  3:0] cpu_dbus_axi4_mst_arqos,
  input  logic[  3:0] cpu_dbus_axi4_mst_arregion,
  input  logic        cpu_dbus_axi4_mst_arvalid,
  output logic        cpu_dbus_axi4_mst_arready,
  output logic[  7:0] cpu_dbus_axi4_mst_rid,
  output logic[ 31:0] cpu_dbus_axi4_mst_rdata,
  output logic[  1:0] cpu_dbus_axi4_mst_rresp,
  output logic        cpu_dbus_axi4_mst_rlast,
  output logic        cpu_dbus_axi4_mst_rvalid,
  input  logic        cpu_dbus_axi4_mst_rready,


  output logic[  7:0] sram_axi4_slv_awid,
  output logic[ 31:0] sram_axi4_slv_awaddr,
  output logic[  7:0] sram_axi4_slv_awlen,
  output logic[  2:0] sram_axi4_slv_awsize,
  output logic[  1:0] sram_axi4_slv_awburst,
  output logic        sram_axi4_slv_awlock,
  output logic[  3:0] sram_axi4_slv_awcache,
  output logic[  2:0] sram_axi4_slv_awprot,
  output logic[  3:0] sram_axi4_slv_awqos,
  output logic[  3:0] sram_axi4_slv_awregion,
  output logic        sram_axi4_slv_awvalid,
  input  logic        sram_axi4_slv_awready,
  output logic[ 63:0] sram_axi4_slv_wdata,
  output logic[ 7:0]  sram_axi4_slv_wstrb,
  output logic        sram_axi4_slv_wlast,
  output logic        sram_axi4_slv_wvalid,
  input  logic        sram_axi4_slv_wready,
  input  logic[  7:0] sram_axi4_slv_bid,
  input  logic[  1:0] sram_axi4_slv_bresp,
  input  logic        sram_axi4_slv_bvalid,
  output logic        sram_axi4_slv_bready,
  output logic[  7:0] sram_axi4_slv_arid,
  output logic[ 31:0] sram_axi4_slv_araddr,
  output logic[  7:0] sram_axi4_slv_arlen,
  output logic[  2:0] sram_axi4_slv_arsize,
  output logic[  1:0] sram_axi4_slv_arburst,
  output logic        sram_axi4_slv_arlock,
  output logic[  3:0] sram_axi4_slv_arcache,
  output logic[  2:0] sram_axi4_slv_arprot,
  output logic[  3:0] sram_axi4_slv_arqos,
  output logic[  3:0] sram_axi4_slv_arregion,
  output logic        sram_axi4_slv_arvalid,
  input  logic        sram_axi4_slv_arready,
  input  logic[  7:0] sram_axi4_slv_rid,
  input  logic[ 63:0] sram_axi4_slv_rdata,
	input  logic[  1:0] sram_axi4_slv_rresp,
  input  logic        sram_axi4_slv_rlast,
  input  logic        sram_axi4_slv_rvalid,
  output logic        sram_axi4_slv_rready
  /*autoinput*/
  /*autooutput*/

);

/*autotieoff*/
// Beginning of automatic tieoffs (for this module's unterminated outputs)
assign cpu_ibus_axi4_mst_awready		= 1'h0;
assign cpu_ibus_axi4_mst_bid			= 8'h0;
assign cpu_ibus_axi4_mst_bresp			= 2'h0;
assign cpu_ibus_axi4_mst_bvalid			= 1'h0;
assign cpu_ibus_axi4_mst_wready			= 1'h0;
assign sram_axi4_slv_arqos			= 4'h0;
assign sram_axi4_slv_arregion			= 4'h0;
assign sram_axi4_slv_awqos			= 4'h0;
assign sram_axi4_slv_awregion			= 4'h0;
// End of automatics

wire unused_ok ={
/*autounused*/
// Beginning of automatic unused inputs
cpu_dbus_axi4_mst_arregion,
cpu_dbus_axi4_mst_awregion,
cpu_ibus_axi4_mst_arregion,
cpu_ibus_axi4_mst_awaddr,
cpu_ibus_axi4_mst_awburst,
cpu_ibus_axi4_mst_awcache,
cpu_ibus_axi4_mst_awid,
cpu_ibus_axi4_mst_awlen,
cpu_ibus_axi4_mst_awlock,
cpu_ibus_axi4_mst_awprot,
cpu_ibus_axi4_mst_awqos,
cpu_ibus_axi4_mst_awregion,
cpu_ibus_axi4_mst_awsize,
cpu_ibus_axi4_mst_awvalid,
cpu_ibus_axi4_mst_bready,
cpu_ibus_axi4_mst_wdata,
cpu_ibus_axi4_mst_wlast,
cpu_ibus_axi4_mst_wstrb,
cpu_ibus_axi4_mst_wvalid,
// End of automatics
1'd0
};
/*noc_bus auto_template(
  .clk(clk),
  .rst_n(rst_n),
  .cpu_dbus_axi_mst_\(.*\)(cpu_dbus_axi4_mst_\1[]),
  .cpu_ibus_axi_mst_\(.*\)(cpu_ibus_axi4_mst_\1[]),
  .mem_axi_slv_\(.*\)(sram_axi4_slv_\1[]),
  ..*(DESIGN_ERROR),
);*/
noc_bus noc_bus_inst(/*autoinst*/
		     // Outputs
		     .cpu_dbus_axi_mst_arready(cpu_dbus_axi4_mst_arready), // Templated
		     .cpu_dbus_axi_mst_awready(cpu_dbus_axi4_mst_awready), // Templated
		     .cpu_dbus_axi_mst_bid(cpu_dbus_axi4_mst_bid[7:0]), // Templated
		     .cpu_dbus_axi_mst_bresp(cpu_dbus_axi4_mst_bresp[1:0]), // Templated
		     .cpu_dbus_axi_mst_bvalid(cpu_dbus_axi4_mst_bvalid), // Templated
		     .cpu_dbus_axi_mst_rdata(cpu_dbus_axi4_mst_rdata[31:0]), // Templated
		     .cpu_dbus_axi_mst_rid(cpu_dbus_axi4_mst_rid[7:0]), // Templated
		     .cpu_dbus_axi_mst_rlast(cpu_dbus_axi4_mst_rlast), // Templated
		     .cpu_dbus_axi_mst_rresp(cpu_dbus_axi4_mst_rresp[1:0]), // Templated
		     .cpu_dbus_axi_mst_rvalid(cpu_dbus_axi4_mst_rvalid), // Templated
		     .cpu_dbus_axi_mst_wready(cpu_dbus_axi4_mst_wready), // Templated
		     .cpu_ibus_axi_mst_arready(cpu_ibus_axi4_mst_arready), // Templated
		     .cpu_ibus_axi_mst_rdata(cpu_ibus_axi4_mst_rdata[31:0]), // Templated
		     .cpu_ibus_axi_mst_rid(cpu_ibus_axi4_mst_rid[7:0]), // Templated
		     .cpu_ibus_axi_mst_rlast(cpu_ibus_axi4_mst_rlast), // Templated
		     .cpu_ibus_axi_mst_rresp(cpu_ibus_axi4_mst_rresp[1:0]), // Templated
		     .cpu_ibus_axi_mst_rvalid(cpu_ibus_axi4_mst_rvalid), // Templated
		     .mem_axi_slv_araddr(sram_axi4_slv_araddr[31:0]), // Templated
		     .mem_axi_slv_arburst(sram_axi4_slv_arburst[1:0]), // Templated
		     .mem_axi_slv_arcache(sram_axi4_slv_arcache[3:0]), // Templated
		     .mem_axi_slv_arid	(sram_axi4_slv_arid[3:0]), // Templated
		     .mem_axi_slv_arlen	(sram_axi4_slv_arlen[7:0]), // Templated
		     .mem_axi_slv_arlock(sram_axi4_slv_arlock),	 // Templated
		     .mem_axi_slv_arprot(sram_axi4_slv_arprot[2:0]), // Templated
		     .mem_axi_slv_arsize(sram_axi4_slv_arsize[2:0]), // Templated
		     .mem_axi_slv_arvalid(sram_axi4_slv_arvalid), // Templated
		     .mem_axi_slv_awaddr(sram_axi4_slv_awaddr[31:0]), // Templated
		     .mem_axi_slv_awburst(sram_axi4_slv_awburst[1:0]), // Templated
		     .mem_axi_slv_awcache(sram_axi4_slv_awcache[3:0]), // Templated
		     .mem_axi_slv_awid	(sram_axi4_slv_awid[3:0]), // Templated
		     .mem_axi_slv_awlen	(sram_axi4_slv_awlen[7:0]), // Templated
		     .mem_axi_slv_awlock(sram_axi4_slv_awlock),	 // Templated
		     .mem_axi_slv_awprot(sram_axi4_slv_awprot[2:0]), // Templated
		     .mem_axi_slv_awsize(sram_axi4_slv_awsize[2:0]), // Templated
		     .mem_axi_slv_awvalid(sram_axi4_slv_awvalid), // Templated
		     .mem_axi_slv_bready(sram_axi4_slv_bready),	 // Templated
		     .mem_axi_slv_rready(sram_axi4_slv_rready),	 // Templated
		     .mem_axi_slv_wdata	(sram_axi4_slv_wdata[63:0]), // Templated
		     .mem_axi_slv_wlast	(sram_axi4_slv_wlast),	 // Templated
		     .mem_axi_slv_wstrb	(sram_axi4_slv_wstrb[7:0]), // Templated
		     .mem_axi_slv_wvalid(sram_axi4_slv_wvalid),	 // Templated
		     // Inputs
		     .clk		(clk),			 // Templated
		     .cpu_dbus_axi_mst_araddr(cpu_dbus_axi4_mst_araddr[31:0]), // Templated
		     .cpu_dbus_axi_mst_arburst(cpu_dbus_axi4_mst_arburst[1:0]), // Templated
		     .cpu_dbus_axi_mst_arcache(cpu_dbus_axi4_mst_arcache[3:0]), // Templated
		     .cpu_dbus_axi_mst_arid(cpu_dbus_axi4_mst_arid[7:0]), // Templated
		     .cpu_dbus_axi_mst_arlen(cpu_dbus_axi4_mst_arlen[7:0]), // Templated
		     .cpu_dbus_axi_mst_arlock(cpu_dbus_axi4_mst_arlock), // Templated
		     .cpu_dbus_axi_mst_arprot(cpu_dbus_axi4_mst_arprot[2:0]), // Templated
		     .cpu_dbus_axi_mst_arqos(cpu_dbus_axi4_mst_arqos[3:0]), // Templated
		     .cpu_dbus_axi_mst_arsize(cpu_dbus_axi4_mst_arsize[2:0]), // Templated
		     .cpu_dbus_axi_mst_arvalid(cpu_dbus_axi4_mst_arvalid), // Templated
		     .cpu_dbus_axi_mst_awaddr(cpu_dbus_axi4_mst_awaddr[31:0]), // Templated
		     .cpu_dbus_axi_mst_awburst(cpu_dbus_axi4_mst_awburst[1:0]), // Templated
		     .cpu_dbus_axi_mst_awcache(cpu_dbus_axi4_mst_awcache[3:0]), // Templated
		     .cpu_dbus_axi_mst_awid(cpu_dbus_axi4_mst_awid[7:0]), // Templated
		     .cpu_dbus_axi_mst_awlen(cpu_dbus_axi4_mst_awlen[7:0]), // Templated
		     .cpu_dbus_axi_mst_awlock(cpu_dbus_axi4_mst_awlock), // Templated
		     .cpu_dbus_axi_mst_awprot(cpu_dbus_axi4_mst_awprot[2:0]), // Templated
		     .cpu_dbus_axi_mst_awqos(cpu_dbus_axi4_mst_awqos[3:0]), // Templated
		     .cpu_dbus_axi_mst_awsize(cpu_dbus_axi4_mst_awsize[2:0]), // Templated
		     .cpu_dbus_axi_mst_awvalid(cpu_dbus_axi4_mst_awvalid), // Templated
		     .cpu_dbus_axi_mst_bready(cpu_dbus_axi4_mst_bready), // Templated
		     .cpu_dbus_axi_mst_rready(cpu_dbus_axi4_mst_rready), // Templated
		     .cpu_dbus_axi_mst_wdata(cpu_dbus_axi4_mst_wdata[31:0]), // Templated
		     .cpu_dbus_axi_mst_wlast(cpu_dbus_axi4_mst_wlast), // Templated
		     .cpu_dbus_axi_mst_wstrb(cpu_dbus_axi4_mst_wstrb[3:0]), // Templated
		     .cpu_dbus_axi_mst_wvalid(cpu_dbus_axi4_mst_wvalid), // Templated
		     .cpu_ibus_axi_mst_araddr(cpu_ibus_axi4_mst_araddr[31:0]), // Templated
		     .cpu_ibus_axi_mst_arburst(cpu_ibus_axi4_mst_arburst[1:0]), // Templated
		     .cpu_ibus_axi_mst_arcache(cpu_ibus_axi4_mst_arcache[3:0]), // Templated
		     .cpu_ibus_axi_mst_arid(cpu_ibus_axi4_mst_arid[7:0]), // Templated
		     .cpu_ibus_axi_mst_arlen(cpu_ibus_axi4_mst_arlen[7:0]), // Templated
		     .cpu_ibus_axi_mst_arlock(cpu_ibus_axi4_mst_arlock), // Templated
		     .cpu_ibus_axi_mst_arprot(cpu_ibus_axi4_mst_arprot[2:0]), // Templated
		     .cpu_ibus_axi_mst_arqos(cpu_ibus_axi4_mst_arqos[3:0]), // Templated
		     .cpu_ibus_axi_mst_arsize(cpu_ibus_axi4_mst_arsize[2:0]), // Templated
		     .cpu_ibus_axi_mst_arvalid(cpu_ibus_axi4_mst_arvalid), // Templated
		     .cpu_ibus_axi_mst_rready(cpu_ibus_axi4_mst_rready), // Templated
		     .mem_axi_slv_arready(sram_axi4_slv_arready), // Templated
		     .mem_axi_slv_awready(sram_axi4_slv_awready), // Templated
		     .mem_axi_slv_bid	(sram_axi4_slv_bid[3:0]), // Templated
		     .mem_axi_slv_bresp	(sram_axi4_slv_bresp[1:0]), // Templated
		     .mem_axi_slv_bvalid(sram_axi4_slv_bvalid),	 // Templated
		     .mem_axi_slv_rdata	(sram_axi4_slv_rdata[63:0]), // Templated
		     .mem_axi_slv_rid	(sram_axi4_slv_rid[3:0]), // Templated
		     .mem_axi_slv_rlast	(sram_axi4_slv_rlast),	 // Templated
		     .mem_axi_slv_rresp	(sram_axi4_slv_rresp[1:0]), // Templated
		     .mem_axi_slv_rvalid(sram_axi4_slv_rvalid),	 // Templated
		     .mem_axi_slv_wready(sram_axi4_slv_wready),	 // Templated
		     .rst_n		(rst_n));		 // Templated

endmodule
// Local Variables:
// verilog-auto-tieoff-declaration:"assign"
// verilog-library-flags:("-y ./noc/rtl/")
// verilog-library-extensions:(".v" ".sv")
// End:

