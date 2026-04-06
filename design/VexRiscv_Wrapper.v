module VexRiscv_Wrapper (
  input  logic        clk,
  input  logic        rst_n,
  //interrupt
  input  logic[31:0]	intr,
  //axi4 master
  output logic[  7:0] cpu_ibus_axi4_mst_awid,
  output logic[ 31:0] cpu_ibus_axi4_mst_awaddr,
  output logic[  7:0] cpu_ibus_axi4_mst_awlen,
  output logic[  2:0] cpu_ibus_axi4_mst_awsize,
  output logic[  1:0] cpu_ibus_axi4_mst_awburst,
  output logic        cpu_ibus_axi4_mst_awlock,
  output logic[  3:0] cpu_ibus_axi4_mst_awcache,
  output logic[  2:0] cpu_ibus_axi4_mst_awprot,
  output logic[  3:0] cpu_ibus_axi4_mst_awqos,
  output logic[  3:0] cpu_ibus_axi4_mst_awregion,
  output logic        cpu_ibus_axi4_mst_awvalid,
  input  logic        cpu_ibus_axi4_mst_awready,
  output logic[ 31:0] cpu_ibus_axi4_mst_wdata,
  output logic[  3:0] cpu_ibus_axi4_mst_wstrb,
  output logic        cpu_ibus_axi4_mst_wlast,
  output logic        cpu_ibus_axi4_mst_wvalid,
  input  logic        cpu_ibus_axi4_mst_wready,
  input  logic[  7:0] cpu_ibus_axi4_mst_bid,
  input  logic[  1:0] cpu_ibus_axi4_mst_bresp,
  input  logic        cpu_ibus_axi4_mst_bvalid,
  output logic        cpu_ibus_axi4_mst_bready,
  output logic[  7:0] cpu_ibus_axi4_mst_arid,
  output logic[ 31:0] cpu_ibus_axi4_mst_araddr,
  output logic[  7:0] cpu_ibus_axi4_mst_arlen,
  output logic[  2:0] cpu_ibus_axi4_mst_arsize,
  output logic[  1:0] cpu_ibus_axi4_mst_arburst,
  output logic        cpu_ibus_axi4_mst_arlock,
  output logic[  3:0] cpu_ibus_axi4_mst_arcache,
  output logic[  2:0] cpu_ibus_axi4_mst_arprot,
  output logic[  3:0] cpu_ibus_axi4_mst_arqos,
  output logic[  3:0] cpu_ibus_axi4_mst_arregion,
  output logic        cpu_ibus_axi4_mst_arvalid,
  input  logic        cpu_ibus_axi4_mst_arready,
  input  logic[  7:0] cpu_ibus_axi4_mst_rid,
  input  logic[ 31:0] cpu_ibus_axi4_mst_rdata,
  input  logic[  1:0] cpu_ibus_axi4_mst_rresp,
  input  logic        cpu_ibus_axi4_mst_rlast,
  input  logic        cpu_ibus_axi4_mst_rvalid,
  output logic        cpu_ibus_axi4_mst_rready,
  //axi4 master
  output logic[  7:0] cpu_dbus_axi4_mst_awid,
  output logic[ 31:0] cpu_dbus_axi4_mst_awaddr,
  output logic[  7:0] cpu_dbus_axi4_mst_awlen,
  output logic[  2:0] cpu_dbus_axi4_mst_awsize,
  output logic[  1:0] cpu_dbus_axi4_mst_awburst,
  output logic        cpu_dbus_axi4_mst_awlock,
  output logic[  3:0] cpu_dbus_axi4_mst_awcache,
  output logic[  2:0] cpu_dbus_axi4_mst_awprot,
  output logic[  3:0] cpu_dbus_axi4_mst_awqos,
  output logic[  3:0] cpu_dbus_axi4_mst_awregion,
  output logic        cpu_dbus_axi4_mst_awvalid,
  input  logic        cpu_dbus_axi4_mst_awready,
  output logic[ 31:0] cpu_dbus_axi4_mst_wdata,
  output logic[  3:0] cpu_dbus_axi4_mst_wstrb,
  output logic        cpu_dbus_axi4_mst_wlast,
  output logic        cpu_dbus_axi4_mst_wvalid,
  input  logic        cpu_dbus_axi4_mst_wready,
  input  logic[  7:0] cpu_dbus_axi4_mst_bid,
  input  logic[  1:0] cpu_dbus_axi4_mst_bresp,
  input  logic        cpu_dbus_axi4_mst_bvalid,
  output logic        cpu_dbus_axi4_mst_bready,
  output logic[  7:0] cpu_dbus_axi4_mst_arid,
  output logic[ 31:0] cpu_dbus_axi4_mst_araddr,
  output logic[  7:0] cpu_dbus_axi4_mst_arlen,
  output logic[  2:0] cpu_dbus_axi4_mst_arsize,
  output logic[  1:0] cpu_dbus_axi4_mst_arburst,
  output logic        cpu_dbus_axi4_mst_arlock,
  output logic[  3:0] cpu_dbus_axi4_mst_arcache,
  output logic[  2:0] cpu_dbus_axi4_mst_arprot,
  output logic[  3:0] cpu_dbus_axi4_mst_arqos,
  output logic[  3:0] cpu_dbus_axi4_mst_arregion,
  output logic        cpu_dbus_axi4_mst_arvalid,
  input  logic        cpu_dbus_axi4_mst_arready,
  input  logic[  7:0] cpu_dbus_axi4_mst_rid,
  input  logic[ 31:0] cpu_dbus_axi4_mst_rdata,
  input  logic[  1:0] cpu_dbus_axi4_mst_rresp,
  input  logic        cpu_dbus_axi4_mst_rlast,
  input  logic        cpu_dbus_axi4_mst_rvalid,
  output logic        cpu_dbus_axi4_mst_rready
  /*autoinput*/
  /*autooutput*/
);

/*autowire*/
// Beginning of automatic wires (for undeclared instantiated-module outputs)
wire [31:0]		dBusAxi_arw_payload_addr;// From VexRiscv_inst of VexRiscv.v
wire [3:0]		dBusAxi_arw_payload_cache;// From VexRiscv_inst of VexRiscv.v
wire [7:0]		dBusAxi_arw_payload_len;// From VexRiscv_inst of VexRiscv.v
wire [2:0]		dBusAxi_arw_payload_prot;// From VexRiscv_inst of VexRiscv.v
wire [2:0]		dBusAxi_arw_payload_size;// From VexRiscv_inst of VexRiscv.v
wire			dBusAxi_arw_payload_write;// From VexRiscv_inst of VexRiscv.v
wire			dBusAxi_arw_ready;	// From VexRiscv_IAdapter_inst of VexRiscv_IAdapter.v
wire			dBusAxi_arw_valid;	// From VexRiscv_inst of VexRiscv.v
wire [1:0]		dBusAxi_b_payload_resp;	// From VexRiscv_IAdapter_inst of VexRiscv_IAdapter.v
wire			dBusAxi_b_ready;	// From VexRiscv_inst of VexRiscv.v
wire			dBusAxi_b_valid;	// From VexRiscv_IAdapter_inst of VexRiscv_IAdapter.v
wire [31:0]		dBusAxi_r_payload_data;	// From VexRiscv_IAdapter_inst of VexRiscv_IAdapter.v
wire			dBusAxi_r_payload_last;	// From VexRiscv_IAdapter_inst of VexRiscv_IAdapter.v
wire [1:0]		dBusAxi_r_payload_resp;	// From VexRiscv_IAdapter_inst of VexRiscv_IAdapter.v
wire			dBusAxi_r_ready;	// From VexRiscv_inst of VexRiscv.v
wire			dBusAxi_r_valid;	// From VexRiscv_IAdapter_inst of VexRiscv_IAdapter.v
wire [31:0]		dBusAxi_w_payload_data;	// From VexRiscv_inst of VexRiscv.v
wire			dBusAxi_w_payload_last;	// From VexRiscv_inst of VexRiscv.v
wire [3:0]		dBusAxi_w_payload_strb;	// From VexRiscv_inst of VexRiscv.v
wire			dBusAxi_w_ready;	// From VexRiscv_IAdapter_inst of VexRiscv_IAdapter.v
wire			dBusAxi_w_valid;	// From VexRiscv_inst of VexRiscv.v
wire [31:0]		iBusAxi_ar_payload_addr;// From VexRiscv_inst of VexRiscv.v
wire [1:0]		iBusAxi_ar_payload_burst;// From VexRiscv_inst of VexRiscv.v
wire [3:0]		iBusAxi_ar_payload_cache;// From VexRiscv_inst of VexRiscv.v
wire [7:0]		iBusAxi_ar_payload_len;	// From VexRiscv_inst of VexRiscv.v
wire [2:0]		iBusAxi_ar_payload_prot;// From VexRiscv_inst of VexRiscv.v
wire			iBusAxi_ar_ready;	// From VexRiscv_IAdapter_inst of VexRiscv_IAdapter.v
wire			iBusAxi_ar_valid;	// From VexRiscv_inst of VexRiscv.v
wire [31:0]		iBusAxi_r_payload_data;	// From VexRiscv_IAdapter_inst of VexRiscv_IAdapter.v
wire			iBusAxi_r_payload_last;	// From VexRiscv_IAdapter_inst of VexRiscv_IAdapter.v
wire [1:0]		iBusAxi_r_payload_resp;	// From VexRiscv_IAdapter_inst of VexRiscv_IAdapter.v
wire			iBusAxi_r_ready;	// From VexRiscv_inst of VexRiscv.v
wire			iBusAxi_r_valid;	// From VexRiscv_IAdapter_inst of VexRiscv_IAdapter.v
// End of automatics

/*VexRiscv auto_template(
  .clk(clk),
  .reset(~rst_n),
  .externalResetVector(32'h40000000),
  .softwareInterrupt(1'd0),
  .timerInterrupt(1'd0),
  .externalInterruptArray(intr[]),
);*/
VexRiscv VexRiscv_inst(/*autoinst*/
		       // Outputs
		       .iBusAxi_ar_valid(iBusAxi_ar_valid),
		       .iBusAxi_ar_payload_addr(iBusAxi_ar_payload_addr[31:0]),
		       .iBusAxi_ar_payload_len(iBusAxi_ar_payload_len[7:0]),
		       .iBusAxi_ar_payload_burst(iBusAxi_ar_payload_burst[1:0]),
		       .iBusAxi_ar_payload_cache(iBusAxi_ar_payload_cache[3:0]),
		       .iBusAxi_ar_payload_prot(iBusAxi_ar_payload_prot[2:0]),
		       .iBusAxi_r_ready	(iBusAxi_r_ready),
		       .dBusAxi_arw_valid(dBusAxi_arw_valid),
		       .dBusAxi_arw_payload_addr(dBusAxi_arw_payload_addr[31:0]),
		       .dBusAxi_arw_payload_len(dBusAxi_arw_payload_len[7:0]),
		       .dBusAxi_arw_payload_size(dBusAxi_arw_payload_size[2:0]),
		       .dBusAxi_arw_payload_cache(dBusAxi_arw_payload_cache[3:0]),
		       .dBusAxi_arw_payload_prot(dBusAxi_arw_payload_prot[2:0]),
		       .dBusAxi_arw_payload_write(dBusAxi_arw_payload_write),
		       .dBusAxi_w_valid	(dBusAxi_w_valid),
		       .dBusAxi_w_payload_data(dBusAxi_w_payload_data[31:0]),
		       .dBusAxi_w_payload_strb(dBusAxi_w_payload_strb[3:0]),
		       .dBusAxi_w_payload_last(dBusAxi_w_payload_last),
		       .dBusAxi_b_ready	(dBusAxi_b_ready),
		       .dBusAxi_r_ready	(dBusAxi_r_ready),
		       // Inputs
		       .externalResetVector(32'h40000000),	 // Templated
		       .timerInterrupt	(1'd0),			 // Templated
		       .softwareInterrupt(1'd0),		 // Templated
		       .externalInterruptArray(intr[31:0]),	 // Templated
		       .iBusAxi_ar_ready(iBusAxi_ar_ready),
		       .iBusAxi_r_valid	(iBusAxi_r_valid),
		       .iBusAxi_r_payload_data(iBusAxi_r_payload_data[31:0]),
		       .iBusAxi_r_payload_resp(iBusAxi_r_payload_resp[1:0]),
		       .iBusAxi_r_payload_last(iBusAxi_r_payload_last),
		       .dBusAxi_arw_ready(dBusAxi_arw_ready),
		       .dBusAxi_w_ready	(dBusAxi_w_ready),
		       .dBusAxi_b_valid	(dBusAxi_b_valid),
		       .dBusAxi_b_payload_resp(dBusAxi_b_payload_resp[1:0]),
		       .dBusAxi_r_valid	(dBusAxi_r_valid),
		       .dBusAxi_r_payload_data(dBusAxi_r_payload_data[31:0]),
		       .dBusAxi_r_payload_resp(dBusAxi_r_payload_resp[1:0]),
		       .dBusAxi_r_payload_last(dBusAxi_r_payload_last),
		       .clk		(clk),			 // Templated
		       .reset		(~rst_n));		 // Templated

VexRiscv_IAdapter VexRiscv_IAdapter_inst(/*autoinst*/
					 // Outputs
					 .iBusAxi_ar_ready	(iBusAxi_ar_ready),
					 .iBusAxi_r_valid	(iBusAxi_r_valid),
					 .iBusAxi_r_payload_data(iBusAxi_r_payload_data[31:0]),
					 .iBusAxi_r_payload_resp(iBusAxi_r_payload_resp[1:0]),
					 .iBusAxi_r_payload_last(iBusAxi_r_payload_last),
					 .dBusAxi_arw_ready	(dBusAxi_arw_ready),
					 .dBusAxi_w_ready	(dBusAxi_w_ready),
					 .dBusAxi_b_valid	(dBusAxi_b_valid),
					 .dBusAxi_b_payload_resp(dBusAxi_b_payload_resp[1:0]),
					 .dBusAxi_r_valid	(dBusAxi_r_valid),
					 .dBusAxi_r_payload_data(dBusAxi_r_payload_data[31:0]),
					 .dBusAxi_r_payload_resp(dBusAxi_r_payload_resp[1:0]),
					 .dBusAxi_r_payload_last(dBusAxi_r_payload_last),
					 .cpu_ibus_axi4_mst_awid(cpu_ibus_axi4_mst_awid[7:0]),
					 .cpu_ibus_axi4_mst_awaddr(cpu_ibus_axi4_mst_awaddr[31:0]),
					 .cpu_ibus_axi4_mst_awlen(cpu_ibus_axi4_mst_awlen[7:0]),
					 .cpu_ibus_axi4_mst_awsize(cpu_ibus_axi4_mst_awsize[2:0]),
					 .cpu_ibus_axi4_mst_awburst(cpu_ibus_axi4_mst_awburst[1:0]),
					 .cpu_ibus_axi4_mst_awlock(cpu_ibus_axi4_mst_awlock),
					 .cpu_ibus_axi4_mst_awcache(cpu_ibus_axi4_mst_awcache[3:0]),
					 .cpu_ibus_axi4_mst_awprot(cpu_ibus_axi4_mst_awprot[2:0]),
					 .cpu_ibus_axi4_mst_awqos(cpu_ibus_axi4_mst_awqos[3:0]),
					 .cpu_ibus_axi4_mst_awregion(cpu_ibus_axi4_mst_awregion[3:0]),
					 .cpu_ibus_axi4_mst_awvalid(cpu_ibus_axi4_mst_awvalid),
					 .cpu_ibus_axi4_mst_wdata(cpu_ibus_axi4_mst_wdata[31:0]),
					 .cpu_ibus_axi4_mst_wstrb(cpu_ibus_axi4_mst_wstrb[3:0]),
					 .cpu_ibus_axi4_mst_wlast(cpu_ibus_axi4_mst_wlast),
					 .cpu_ibus_axi4_mst_wvalid(cpu_ibus_axi4_mst_wvalid),
					 .cpu_ibus_axi4_mst_bready(cpu_ibus_axi4_mst_bready),
					 .cpu_ibus_axi4_mst_arid(cpu_ibus_axi4_mst_arid[7:0]),
					 .cpu_ibus_axi4_mst_araddr(cpu_ibus_axi4_mst_araddr[31:0]),
					 .cpu_ibus_axi4_mst_arlen(cpu_ibus_axi4_mst_arlen[7:0]),
					 .cpu_ibus_axi4_mst_arsize(cpu_ibus_axi4_mst_arsize[2:0]),
					 .cpu_ibus_axi4_mst_arburst(cpu_ibus_axi4_mst_arburst[1:0]),
					 .cpu_ibus_axi4_mst_arlock(cpu_ibus_axi4_mst_arlock),
					 .cpu_ibus_axi4_mst_arcache(cpu_ibus_axi4_mst_arcache[3:0]),
					 .cpu_ibus_axi4_mst_arprot(cpu_ibus_axi4_mst_arprot[2:0]),
					 .cpu_ibus_axi4_mst_arqos(cpu_ibus_axi4_mst_arqos[3:0]),
					 .cpu_ibus_axi4_mst_arregion(cpu_ibus_axi4_mst_arregion[3:0]),
					 .cpu_ibus_axi4_mst_arvalid(cpu_ibus_axi4_mst_arvalid),
					 .cpu_ibus_axi4_mst_rready(cpu_ibus_axi4_mst_rready),
					 .cpu_dbus_axi4_mst_awid(cpu_dbus_axi4_mst_awid[7:0]),
					 .cpu_dbus_axi4_mst_awaddr(cpu_dbus_axi4_mst_awaddr[31:0]),
					 .cpu_dbus_axi4_mst_awlen(cpu_dbus_axi4_mst_awlen[7:0]),
					 .cpu_dbus_axi4_mst_awsize(cpu_dbus_axi4_mst_awsize[2:0]),
					 .cpu_dbus_axi4_mst_awburst(cpu_dbus_axi4_mst_awburst[1:0]),
					 .cpu_dbus_axi4_mst_awlock(cpu_dbus_axi4_mst_awlock),
					 .cpu_dbus_axi4_mst_awcache(cpu_dbus_axi4_mst_awcache[3:0]),
					 .cpu_dbus_axi4_mst_awprot(cpu_dbus_axi4_mst_awprot[2:0]),
					 .cpu_dbus_axi4_mst_awqos(cpu_dbus_axi4_mst_awqos[3:0]),
					 .cpu_dbus_axi4_mst_awregion(cpu_dbus_axi4_mst_awregion[3:0]),
					 .cpu_dbus_axi4_mst_awvalid(cpu_dbus_axi4_mst_awvalid),
					 .cpu_dbus_axi4_mst_wdata(cpu_dbus_axi4_mst_wdata[31:0]),
					 .cpu_dbus_axi4_mst_wstrb(cpu_dbus_axi4_mst_wstrb[3:0]),
					 .cpu_dbus_axi4_mst_wlast(cpu_dbus_axi4_mst_wlast),
					 .cpu_dbus_axi4_mst_wvalid(cpu_dbus_axi4_mst_wvalid),
					 .cpu_dbus_axi4_mst_bready(cpu_dbus_axi4_mst_bready),
					 .cpu_dbus_axi4_mst_arid(cpu_dbus_axi4_mst_arid[7:0]),
					 .cpu_dbus_axi4_mst_araddr(cpu_dbus_axi4_mst_araddr[31:0]),
					 .cpu_dbus_axi4_mst_arlen(cpu_dbus_axi4_mst_arlen[7:0]),
					 .cpu_dbus_axi4_mst_arsize(cpu_dbus_axi4_mst_arsize[2:0]),
					 .cpu_dbus_axi4_mst_arburst(cpu_dbus_axi4_mst_arburst[1:0]),
					 .cpu_dbus_axi4_mst_arlock(cpu_dbus_axi4_mst_arlock),
					 .cpu_dbus_axi4_mst_arcache(cpu_dbus_axi4_mst_arcache[3:0]),
					 .cpu_dbus_axi4_mst_arprot(cpu_dbus_axi4_mst_arprot[2:0]),
					 .cpu_dbus_axi4_mst_arqos(cpu_dbus_axi4_mst_arqos[3:0]),
					 .cpu_dbus_axi4_mst_arregion(cpu_dbus_axi4_mst_arregion[3:0]),
					 .cpu_dbus_axi4_mst_arvalid(cpu_dbus_axi4_mst_arvalid),
					 .cpu_dbus_axi4_mst_rready(cpu_dbus_axi4_mst_rready),
					 // Inputs
					 .iBusAxi_ar_valid	(iBusAxi_ar_valid),
					 .iBusAxi_ar_payload_addr(iBusAxi_ar_payload_addr[31:0]),
					 .iBusAxi_ar_payload_len(iBusAxi_ar_payload_len[7:0]),
					 .iBusAxi_ar_payload_burst(iBusAxi_ar_payload_burst[1:0]),
					 .iBusAxi_ar_payload_cache(iBusAxi_ar_payload_cache[3:0]),
					 .iBusAxi_ar_payload_prot(iBusAxi_ar_payload_prot[2:0]),
					 .iBusAxi_r_ready	(iBusAxi_r_ready),
					 .dBusAxi_arw_valid	(dBusAxi_arw_valid),
					 .dBusAxi_arw_payload_addr(dBusAxi_arw_payload_addr[31:0]),
					 .dBusAxi_arw_payload_len(dBusAxi_arw_payload_len[7:0]),
					 .dBusAxi_arw_payload_size(dBusAxi_arw_payload_size[2:0]),
					 .dBusAxi_arw_payload_cache(dBusAxi_arw_payload_cache[3:0]),
					 .dBusAxi_arw_payload_prot(dBusAxi_arw_payload_prot[2:0]),
					 .dBusAxi_arw_payload_write(dBusAxi_arw_payload_write),
					 .dBusAxi_w_valid	(dBusAxi_w_valid),
					 .dBusAxi_w_payload_data(dBusAxi_w_payload_data[31:0]),
					 .dBusAxi_w_payload_strb(dBusAxi_w_payload_strb[3:0]),
					 .dBusAxi_w_payload_last(dBusAxi_w_payload_last),
					 .dBusAxi_b_ready	(dBusAxi_b_ready),
					 .dBusAxi_r_ready	(dBusAxi_r_ready),
					 .cpu_ibus_axi4_mst_awready(cpu_ibus_axi4_mst_awready),
					 .cpu_ibus_axi4_mst_wready(cpu_ibus_axi4_mst_wready),
					 .cpu_ibus_axi4_mst_bid	(cpu_ibus_axi4_mst_bid[7:0]),
					 .cpu_ibus_axi4_mst_bresp(cpu_ibus_axi4_mst_bresp[1:0]),
					 .cpu_ibus_axi4_mst_bvalid(cpu_ibus_axi4_mst_bvalid),
					 .cpu_ibus_axi4_mst_arready(cpu_ibus_axi4_mst_arready),
					 .cpu_ibus_axi4_mst_rid	(cpu_ibus_axi4_mst_rid[7:0]),
					 .cpu_ibus_axi4_mst_rdata(cpu_ibus_axi4_mst_rdata[31:0]),
					 .cpu_ibus_axi4_mst_rresp(cpu_ibus_axi4_mst_rresp[1:0]),
					 .cpu_ibus_axi4_mst_rlast(cpu_ibus_axi4_mst_rlast),
					 .cpu_ibus_axi4_mst_rvalid(cpu_ibus_axi4_mst_rvalid),
					 .cpu_dbus_axi4_mst_awready(cpu_dbus_axi4_mst_awready),
					 .cpu_dbus_axi4_mst_wready(cpu_dbus_axi4_mst_wready),
					 .cpu_dbus_axi4_mst_bid	(cpu_dbus_axi4_mst_bid[7:0]),
					 .cpu_dbus_axi4_mst_bresp(cpu_dbus_axi4_mst_bresp[1:0]),
					 .cpu_dbus_axi4_mst_bvalid(cpu_dbus_axi4_mst_bvalid),
					 .cpu_dbus_axi4_mst_arready(cpu_dbus_axi4_mst_arready),
					 .cpu_dbus_axi4_mst_rid	(cpu_dbus_axi4_mst_rid[7:0]),
					 .cpu_dbus_axi4_mst_rdata(cpu_dbus_axi4_mst_rdata[31:0]),
					 .cpu_dbus_axi4_mst_rresp(cpu_dbus_axi4_mst_rresp[1:0]),
					 .cpu_dbus_axi4_mst_rlast(cpu_dbus_axi4_mst_rlast),
					 .cpu_dbus_axi4_mst_rvalid(cpu_dbus_axi4_mst_rvalid));

endmodule
// Local Variables:
// verilog-auto-tieoff-declaration:"assign"
// verilog-library-flags:("-v ./VexRiscv_Linux.v")
// verilog-library-extensions:(".v" ".sv")
// End:

