module top(
	/*autoinput*/
	// Beginning of automatic inputs (from unused autoinst inputs)
	input logic	clk,			// To noc_bus_wrapper_inst of noc_bus_wrapper.v, ...
	input logic [31:0] intr,		// To VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
	input logic	rst_n			// To noc_bus_wrapper_inst of noc_bus_wrapper.v, ...
	// End of automatics
	/*autooutput*/
);

/*autowire*/
// Beginning of automatic wires (for undeclared instantiated-module outputs)
logic [31:0]		cpu_dbus_axi4_mst_araddr;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [1:0]		cpu_dbus_axi4_mst_arburst;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [3:0]		cpu_dbus_axi4_mst_arcache;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [7:0]		cpu_dbus_axi4_mst_arid;	// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [7:0]		cpu_dbus_axi4_mst_arlen;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_dbus_axi4_mst_arlock;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [2:0]		cpu_dbus_axi4_mst_arprot;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [3:0]		cpu_dbus_axi4_mst_arqos;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_dbus_axi4_mst_arready;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [3:0]		cpu_dbus_axi4_mst_arregion;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [2:0]		cpu_dbus_axi4_mst_arsize;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_dbus_axi4_mst_arvalid;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [31:0]		cpu_dbus_axi4_mst_awaddr;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [1:0]		cpu_dbus_axi4_mst_awburst;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [3:0]		cpu_dbus_axi4_mst_awcache;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [7:0]		cpu_dbus_axi4_mst_awid;	// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [7:0]		cpu_dbus_axi4_mst_awlen;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_dbus_axi4_mst_awlock;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [2:0]		cpu_dbus_axi4_mst_awprot;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [3:0]		cpu_dbus_axi4_mst_awqos;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_dbus_axi4_mst_awready;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [3:0]		cpu_dbus_axi4_mst_awregion;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [2:0]		cpu_dbus_axi4_mst_awsize;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_dbus_axi4_mst_awvalid;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [7:0]		cpu_dbus_axi4_mst_bid;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			cpu_dbus_axi4_mst_bready;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [1:0]		cpu_dbus_axi4_mst_bresp;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			cpu_dbus_axi4_mst_bvalid;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [31:0]		cpu_dbus_axi4_mst_rdata;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [7:0]		cpu_dbus_axi4_mst_rid;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			cpu_dbus_axi4_mst_rlast;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			cpu_dbus_axi4_mst_rready;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [1:0]		cpu_dbus_axi4_mst_rresp;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			cpu_dbus_axi4_mst_rvalid;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [31:0]		cpu_dbus_axi4_mst_wdata;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_dbus_axi4_mst_wlast;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_dbus_axi4_mst_wready;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [3:0]		cpu_dbus_axi4_mst_wstrb;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_dbus_axi4_mst_wvalid;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [31:0]		cpu_ibus_axi4_mst_araddr;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [1:0]		cpu_ibus_axi4_mst_arburst;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [3:0]		cpu_ibus_axi4_mst_arcache;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [7:0]		cpu_ibus_axi4_mst_arid;	// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [7:0]		cpu_ibus_axi4_mst_arlen;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_ibus_axi4_mst_arlock;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [2:0]		cpu_ibus_axi4_mst_arprot;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [3:0]		cpu_ibus_axi4_mst_arqos;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_ibus_axi4_mst_arready;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [3:0]		cpu_ibus_axi4_mst_arregion;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [2:0]		cpu_ibus_axi4_mst_arsize;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_ibus_axi4_mst_arvalid;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [31:0]		cpu_ibus_axi4_mst_awaddr;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [1:0]		cpu_ibus_axi4_mst_awburst;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [3:0]		cpu_ibus_axi4_mst_awcache;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [7:0]		cpu_ibus_axi4_mst_awid;	// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [7:0]		cpu_ibus_axi4_mst_awlen;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_ibus_axi4_mst_awlock;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [2:0]		cpu_ibus_axi4_mst_awprot;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [3:0]		cpu_ibus_axi4_mst_awqos;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_ibus_axi4_mst_awready;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [3:0]		cpu_ibus_axi4_mst_awregion;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [2:0]		cpu_ibus_axi4_mst_awsize;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_ibus_axi4_mst_awvalid;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [7:0]		cpu_ibus_axi4_mst_bid;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			cpu_ibus_axi4_mst_bready;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [1:0]		cpu_ibus_axi4_mst_bresp;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			cpu_ibus_axi4_mst_bvalid;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [31:0]		cpu_ibus_axi4_mst_rdata;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [7:0]		cpu_ibus_axi4_mst_rid;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			cpu_ibus_axi4_mst_rlast;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			cpu_ibus_axi4_mst_rready;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [1:0]		cpu_ibus_axi4_mst_rresp;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			cpu_ibus_axi4_mst_rvalid;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [31:0]		cpu_ibus_axi4_mst_wdata;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_ibus_axi4_mst_wlast;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_ibus_axi4_mst_wready;// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [3:0]		cpu_ibus_axi4_mst_wstrb;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic			cpu_ibus_axi4_mst_wvalid;// From VexRiscv_Wrapper_inst of VexRiscv_Wrapper.v
logic [31:0]		sram_axi4_slv_araddr;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [1:0]		sram_axi4_slv_arburst;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [3:0]		sram_axi4_slv_arcache;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [7:0]		sram_axi4_slv_arid;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [7:0]		sram_axi4_slv_arlen;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			sram_axi4_slv_arlock;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [2:0]		sram_axi4_slv_arprot;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [3:0]		sram_axi4_slv_arqos;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			sram_axi4_slv_arready;	// From axi_sram_wrapper_inst of axi_sram_wrapper.v
logic [3:0]		sram_axi4_slv_arregion;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [2:0]		sram_axi4_slv_arsize;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			sram_axi4_slv_arvalid;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [31:0]		sram_axi4_slv_awaddr;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [1:0]		sram_axi4_slv_awburst;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [3:0]		sram_axi4_slv_awcache;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [7:0]		sram_axi4_slv_awid;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [7:0]		sram_axi4_slv_awlen;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			sram_axi4_slv_awlock;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [2:0]		sram_axi4_slv_awprot;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [3:0]		sram_axi4_slv_awqos;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			sram_axi4_slv_awready;	// From axi_sram_wrapper_inst of axi_sram_wrapper.v
logic [3:0]		sram_axi4_slv_awregion;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [2:0]		sram_axi4_slv_awsize;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			sram_axi4_slv_awvalid;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [7:0]		sram_axi4_slv_bid;	// From axi_sram_wrapper_inst of axi_sram_wrapper.v
logic			sram_axi4_slv_bready;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [1:0]		sram_axi4_slv_bresp;	// From axi_sram_wrapper_inst of axi_sram_wrapper.v
logic			sram_axi4_slv_bvalid;	// From axi_sram_wrapper_inst of axi_sram_wrapper.v
logic [63:0]		sram_axi4_slv_rdata;	// From axi_sram_wrapper_inst of axi_sram_wrapper.v
logic [7:0]		sram_axi4_slv_rid;	// From axi_sram_wrapper_inst of axi_sram_wrapper.v
logic			sram_axi4_slv_rlast;	// From axi_sram_wrapper_inst of axi_sram_wrapper.v
logic			sram_axi4_slv_rready;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic [1:0]		sram_axi4_slv_rresp;	// From axi_sram_wrapper_inst of axi_sram_wrapper.v
logic			sram_axi4_slv_rvalid;	// From axi_sram_wrapper_inst of axi_sram_wrapper.v
logic [63:0]		sram_axi4_slv_wdata;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			sram_axi4_slv_wlast;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			sram_axi4_slv_wready;	// From axi_sram_wrapper_inst of axi_sram_wrapper.v
logic [7:0]		sram_axi4_slv_wstrb;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
logic			sram_axi4_slv_wvalid;	// From noc_bus_wrapper_inst of noc_bus_wrapper.v
// End of automatics

noc_bus_wrapper noc_bus_wrapper_inst(/*autoinst*/
				     // Outputs
				     .cpu_ibus_axi4_mst_awready(cpu_ibus_axi4_mst_awready),
				     .cpu_ibus_axi4_mst_wready(cpu_ibus_axi4_mst_wready),
				     .cpu_ibus_axi4_mst_bid(cpu_ibus_axi4_mst_bid[7:0]),
				     .cpu_ibus_axi4_mst_bresp(cpu_ibus_axi4_mst_bresp[1:0]),
				     .cpu_ibus_axi4_mst_bvalid(cpu_ibus_axi4_mst_bvalid),
				     .cpu_ibus_axi4_mst_arready(cpu_ibus_axi4_mst_arready),
				     .cpu_ibus_axi4_mst_rid(cpu_ibus_axi4_mst_rid[7:0]),
				     .cpu_ibus_axi4_mst_rdata(cpu_ibus_axi4_mst_rdata[31:0]),
				     .cpu_ibus_axi4_mst_rresp(cpu_ibus_axi4_mst_rresp[1:0]),
				     .cpu_ibus_axi4_mst_rlast(cpu_ibus_axi4_mst_rlast),
				     .cpu_ibus_axi4_mst_rvalid(cpu_ibus_axi4_mst_rvalid),
				     .cpu_dbus_axi4_mst_awready(cpu_dbus_axi4_mst_awready),
				     .cpu_dbus_axi4_mst_wready(cpu_dbus_axi4_mst_wready),
				     .cpu_dbus_axi4_mst_bid(cpu_dbus_axi4_mst_bid[7:0]),
				     .cpu_dbus_axi4_mst_bresp(cpu_dbus_axi4_mst_bresp[1:0]),
				     .cpu_dbus_axi4_mst_bvalid(cpu_dbus_axi4_mst_bvalid),
				     .cpu_dbus_axi4_mst_arready(cpu_dbus_axi4_mst_arready),
				     .cpu_dbus_axi4_mst_rid(cpu_dbus_axi4_mst_rid[7:0]),
				     .cpu_dbus_axi4_mst_rdata(cpu_dbus_axi4_mst_rdata[31:0]),
				     .cpu_dbus_axi4_mst_rresp(cpu_dbus_axi4_mst_rresp[1:0]),
				     .cpu_dbus_axi4_mst_rlast(cpu_dbus_axi4_mst_rlast),
				     .cpu_dbus_axi4_mst_rvalid(cpu_dbus_axi4_mst_rvalid),
				     .sram_axi4_slv_awid(sram_axi4_slv_awid[7:0]),
				     .sram_axi4_slv_awaddr(sram_axi4_slv_awaddr[31:0]),
				     .sram_axi4_slv_awlen(sram_axi4_slv_awlen[7:0]),
				     .sram_axi4_slv_awsize(sram_axi4_slv_awsize[2:0]),
				     .sram_axi4_slv_awburst(sram_axi4_slv_awburst[1:0]),
				     .sram_axi4_slv_awlock(sram_axi4_slv_awlock),
				     .sram_axi4_slv_awcache(sram_axi4_slv_awcache[3:0]),
				     .sram_axi4_slv_awprot(sram_axi4_slv_awprot[2:0]),
				     .sram_axi4_slv_awqos(sram_axi4_slv_awqos[3:0]),
				     .sram_axi4_slv_awregion(sram_axi4_slv_awregion[3:0]),
				     .sram_axi4_slv_awvalid(sram_axi4_slv_awvalid),
				     .sram_axi4_slv_wdata(sram_axi4_slv_wdata[63:0]),
				     .sram_axi4_slv_wstrb(sram_axi4_slv_wstrb[7:0]),
				     .sram_axi4_slv_wlast(sram_axi4_slv_wlast),
				     .sram_axi4_slv_wvalid(sram_axi4_slv_wvalid),
				     .sram_axi4_slv_bready(sram_axi4_slv_bready),
				     .sram_axi4_slv_arid(sram_axi4_slv_arid[7:0]),
				     .sram_axi4_slv_araddr(sram_axi4_slv_araddr[31:0]),
				     .sram_axi4_slv_arlen(sram_axi4_slv_arlen[7:0]),
				     .sram_axi4_slv_arsize(sram_axi4_slv_arsize[2:0]),
				     .sram_axi4_slv_arburst(sram_axi4_slv_arburst[1:0]),
				     .sram_axi4_slv_arlock(sram_axi4_slv_arlock),
				     .sram_axi4_slv_arcache(sram_axi4_slv_arcache[3:0]),
				     .sram_axi4_slv_arprot(sram_axi4_slv_arprot[2:0]),
				     .sram_axi4_slv_arqos(sram_axi4_slv_arqos[3:0]),
				     .sram_axi4_slv_arregion(sram_axi4_slv_arregion[3:0]),
				     .sram_axi4_slv_arvalid(sram_axi4_slv_arvalid),
				     .sram_axi4_slv_rready(sram_axi4_slv_rready),
				     // Inputs
				     .clk		(clk),
				     .rst_n		(rst_n),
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
				     .sram_axi4_slv_awready(sram_axi4_slv_awready),
				     .sram_axi4_slv_wready(sram_axi4_slv_wready),
				     .sram_axi4_slv_bid	(sram_axi4_slv_bid[7:0]),
				     .sram_axi4_slv_bresp(sram_axi4_slv_bresp[1:0]),
				     .sram_axi4_slv_bvalid(sram_axi4_slv_bvalid),
				     .sram_axi4_slv_arready(sram_axi4_slv_arready),
				     .sram_axi4_slv_rid	(sram_axi4_slv_rid[7:0]),
				     .sram_axi4_slv_rdata(sram_axi4_slv_rdata[63:0]),
				     .sram_axi4_slv_rresp(sram_axi4_slv_rresp[1:0]),
				     .sram_axi4_slv_rlast(sram_axi4_slv_rlast),
				     .sram_axi4_slv_rvalid(sram_axi4_slv_rvalid));

VexRiscv_Wrapper VexRiscv_Wrapper_inst(/*autoinst*/
				       // Outputs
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
				       .clk		(clk),
				       .rst_n		(rst_n),
				       .intr		(intr[31:0]),
				       .cpu_ibus_axi4_mst_awready(cpu_ibus_axi4_mst_awready),
				       .cpu_ibus_axi4_mst_wready(cpu_ibus_axi4_mst_wready),
				       .cpu_ibus_axi4_mst_bid(cpu_ibus_axi4_mst_bid[7:0]),
				       .cpu_ibus_axi4_mst_bresp(cpu_ibus_axi4_mst_bresp[1:0]),
				       .cpu_ibus_axi4_mst_bvalid(cpu_ibus_axi4_mst_bvalid),
				       .cpu_ibus_axi4_mst_arready(cpu_ibus_axi4_mst_arready),
				       .cpu_ibus_axi4_mst_rid(cpu_ibus_axi4_mst_rid[7:0]),
				       .cpu_ibus_axi4_mst_rdata(cpu_ibus_axi4_mst_rdata[31:0]),
				       .cpu_ibus_axi4_mst_rresp(cpu_ibus_axi4_mst_rresp[1:0]),
				       .cpu_ibus_axi4_mst_rlast(cpu_ibus_axi4_mst_rlast),
				       .cpu_ibus_axi4_mst_rvalid(cpu_ibus_axi4_mst_rvalid),
				       .cpu_dbus_axi4_mst_awready(cpu_dbus_axi4_mst_awready),
				       .cpu_dbus_axi4_mst_wready(cpu_dbus_axi4_mst_wready),
				       .cpu_dbus_axi4_mst_bid(cpu_dbus_axi4_mst_bid[7:0]),
				       .cpu_dbus_axi4_mst_bresp(cpu_dbus_axi4_mst_bresp[1:0]),
				       .cpu_dbus_axi4_mst_bvalid(cpu_dbus_axi4_mst_bvalid),
				       .cpu_dbus_axi4_mst_arready(cpu_dbus_axi4_mst_arready),
				       .cpu_dbus_axi4_mst_rid(cpu_dbus_axi4_mst_rid[7:0]),
				       .cpu_dbus_axi4_mst_rdata(cpu_dbus_axi4_mst_rdata[31:0]),
				       .cpu_dbus_axi4_mst_rresp(cpu_dbus_axi4_mst_rresp[1:0]),
				       .cpu_dbus_axi4_mst_rlast(cpu_dbus_axi4_mst_rlast),
				       .cpu_dbus_axi4_mst_rvalid(cpu_dbus_axi4_mst_rvalid));

axi_sram_wrapper axi_sram_wrapper_inst(/*autoinst*/
				       // Outputs
				       .sram_axi4_slv_awready(sram_axi4_slv_awready),
				       .sram_axi4_slv_wready(sram_axi4_slv_wready),
				       .sram_axi4_slv_bid(sram_axi4_slv_bid[7:0]),
				       .sram_axi4_slv_bresp(sram_axi4_slv_bresp[1:0]),
				       .sram_axi4_slv_bvalid(sram_axi4_slv_bvalid),
				       .sram_axi4_slv_arready(sram_axi4_slv_arready),
				       .sram_axi4_slv_rid(sram_axi4_slv_rid[7:0]),
				       .sram_axi4_slv_rdata(sram_axi4_slv_rdata[63:0]),
				       .sram_axi4_slv_rresp(sram_axi4_slv_rresp[1:0]),
				       .sram_axi4_slv_rlast(sram_axi4_slv_rlast),
				       .sram_axi4_slv_rvalid(sram_axi4_slv_rvalid),
				       // Inputs
				       .clk		(clk),
				       .rst_n		(rst_n),
				       .sram_axi4_slv_awid(sram_axi4_slv_awid[7:0]),
				       .sram_axi4_slv_awaddr(sram_axi4_slv_awaddr[31:0]),
				       .sram_axi4_slv_awlen(sram_axi4_slv_awlen[7:0]),
				       .sram_axi4_slv_awsize(sram_axi4_slv_awsize[2:0]),
				       .sram_axi4_slv_awburst(sram_axi4_slv_awburst[1:0]),
				       .sram_axi4_slv_awlock(sram_axi4_slv_awlock),
				       .sram_axi4_slv_awcache(sram_axi4_slv_awcache[3:0]),
				       .sram_axi4_slv_awprot(sram_axi4_slv_awprot[2:0]),
				       .sram_axi4_slv_awqos(sram_axi4_slv_awqos[3:0]),
				       .sram_axi4_slv_awregion(sram_axi4_slv_awregion[3:0]),
				       .sram_axi4_slv_awvalid(sram_axi4_slv_awvalid),
				       .sram_axi4_slv_wdata(sram_axi4_slv_wdata[63:0]),
				       .sram_axi4_slv_wstrb(sram_axi4_slv_wstrb[7:0]),
				       .sram_axi4_slv_wlast(sram_axi4_slv_wlast),
				       .sram_axi4_slv_wvalid(sram_axi4_slv_wvalid),
				       .sram_axi4_slv_bready(sram_axi4_slv_bready),
				       .sram_axi4_slv_arid(sram_axi4_slv_arid[7:0]),
				       .sram_axi4_slv_araddr(sram_axi4_slv_araddr[31:0]),
				       .sram_axi4_slv_arlen(sram_axi4_slv_arlen[7:0]),
				       .sram_axi4_slv_arsize(sram_axi4_slv_arsize[2:0]),
				       .sram_axi4_slv_arburst(sram_axi4_slv_arburst[1:0]),
				       .sram_axi4_slv_arlock(sram_axi4_slv_arlock),
				       .sram_axi4_slv_arcache(sram_axi4_slv_arcache[3:0]),
				       .sram_axi4_slv_arprot(sram_axi4_slv_arprot[2:0]),
				       .sram_axi4_slv_arqos(sram_axi4_slv_arqos[3:0]),
				       .sram_axi4_slv_arregion(sram_axi4_slv_arregion[3:0]),
				       .sram_axi4_slv_arvalid(sram_axi4_slv_arvalid),
				       .sram_axi4_slv_rready(sram_axi4_slv_rready));

endmodule
// Local Variables:
// verilog-auto-tieoff-declaration:"assign"
// verilog-library-flags:("-v ./VexRiscv_Linux.v")
// verilog-library-extensions:(".v" ".sv")
// End:
