module VexRiscv_IAdapter (
  input  wire          iBusAxi_ar_valid,
  output wire          iBusAxi_ar_ready,
  input  wire [31:0]   iBusAxi_ar_payload_addr,
  input  wire [7:0]    iBusAxi_ar_payload_len,
  input  wire [1:0]    iBusAxi_ar_payload_burst,
  input  wire [3:0]    iBusAxi_ar_payload_cache,
  input  wire [2:0]    iBusAxi_ar_payload_prot,
  output wire          iBusAxi_r_valid,
  input  wire          iBusAxi_r_ready,
  output wire [31:0]   iBusAxi_r_payload_data,
  output wire [1:0]    iBusAxi_r_payload_resp,
  output wire          iBusAxi_r_payload_last,
  input  wire          dBusAxi_arw_valid,
  output wire          dBusAxi_arw_ready,
  input  wire [31:0]   dBusAxi_arw_payload_addr,
  input  wire [7:0]    dBusAxi_arw_payload_len,
  input  wire [2:0]    dBusAxi_arw_payload_size,
  input  wire [3:0]    dBusAxi_arw_payload_cache,
  input  wire [2:0]    dBusAxi_arw_payload_prot,
  input  wire          dBusAxi_arw_payload_write,
  input  wire          dBusAxi_w_valid,
  output wire          dBusAxi_w_ready,
  input  wire [31:0]   dBusAxi_w_payload_data,
  input  wire [3:0]    dBusAxi_w_payload_strb,
  input  wire          dBusAxi_w_payload_last,
  output wire          dBusAxi_b_valid,
  input  wire          dBusAxi_b_ready,
  output wire [1:0]    dBusAxi_b_payload_resp,
  output wire          dBusAxi_r_valid,
  input  wire          dBusAxi_r_ready,
  output wire [31:0]   dBusAxi_r_payload_data,
  output wire [1:0]    dBusAxi_r_payload_resp,
  output wire          dBusAxi_r_payload_last,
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
);



//ibus,read only
//aw
assign cpu_ibus_axi4_mst_awid     = 8'd0;
assign cpu_ibus_axi4_mst_awaddr   = 32'd0;
assign cpu_ibus_axi4_mst_awlen    = 8'd0;
assign cpu_ibus_axi4_mst_awsize   = 3'd0;
assign cpu_ibus_axi4_mst_awburst  = 2'd0;
assign cpu_ibus_axi4_mst_awlock   = 1'd0;
assign cpu_ibus_axi4_mst_awcache  = 4'd0;
assign cpu_ibus_axi4_mst_awprot   = 3'd0;
assign cpu_ibus_axi4_mst_awqos    = 4'd0;
assign cpu_ibus_axi4_mst_awregion = 4'd0;
assign cpu_ibus_axi4_mst_awvalid  = 1'd0;
//w
assign cpu_ibus_axi4_mst_wdata    = 32'd0;
assign cpu_ibus_axi4_mst_wstrb    = 4'd0;
assign cpu_ibus_axi4_mst_wlast    = 1'd0;
assign cpu_ibus_axi4_mst_wvalid   = 1'd0;
//b
assign cpu_ibus_axi4_mst_bready   = 1'd0;
//ar
assign cpu_ibus_axi4_mst_arid     = 8'd0;
assign cpu_ibus_axi4_mst_araddr   = iBusAxi_ar_payload_addr;
assign cpu_ibus_axi4_mst_arlen    = iBusAxi_ar_payload_len;
assign cpu_ibus_axi4_mst_arsize   = 3'd2;
assign cpu_ibus_axi4_mst_arburst  = iBusAxi_ar_payload_burst;
assign cpu_ibus_axi4_mst_arlock   = 1'd0;
assign cpu_ibus_axi4_mst_arcache  = iBusAxi_ar_payload_cache;
assign cpu_ibus_axi4_mst_arprot   = iBusAxi_ar_payload_prot;
assign cpu_ibus_axi4_mst_arqos    = 4'd0;
assign cpu_ibus_axi4_mst_arregion = 4'd0;
assign cpu_ibus_axi4_mst_arvalid  = iBusAxi_ar_valid;
assign iBusAxi_ar_ready   = cpu_ibus_axi4_mst_arready;
//r
assign iBusAxi_r_valid        = cpu_ibus_axi4_mst_rvalid;
assign iBusAxi_r_payload_data = cpu_ibus_axi4_mst_rdata;
assign iBusAxi_r_payload_resp = cpu_ibus_axi4_mst_rresp;
assign iBusAxi_r_payload_last = cpu_ibus_axi4_mst_rlast;
assign cpu_ibus_axi4_mst_rready       = iBusAxi_r_ready;

//dbus,read/write
//arw
assign cpu_dbus_axi4_mst_awid     = 8'd0;
assign cpu_dbus_axi4_mst_awaddr   = dBusAxi_arw_payload_addr;
assign cpu_dbus_axi4_mst_awlen    = dBusAxi_arw_payload_len;
assign cpu_dbus_axi4_mst_awsize   = dBusAxi_arw_payload_size;
assign cpu_dbus_axi4_mst_awburst  = 2'd1;
assign cpu_dbus_axi4_mst_awlock   = 1'd0;
assign cpu_dbus_axi4_mst_awcache  = dBusAxi_arw_payload_cache;
assign cpu_dbus_axi4_mst_awprot   = dBusAxi_arw_payload_prot;
assign cpu_dbus_axi4_mst_awqos    = 4'd0;
assign cpu_dbus_axi4_mst_awregion = 4'd0;
assign cpu_dbus_axi4_mst_awvalid  = dBusAxi_arw_payload_write && dBusAxi_arw_valid;

//w
assign cpu_dbus_axi4_mst_wdata    = dBusAxi_w_payload_data;
assign cpu_dbus_axi4_mst_wstrb    = dBusAxi_w_payload_strb;
assign cpu_dbus_axi4_mst_wlast    = dBusAxi_w_payload_last;
assign cpu_dbus_axi4_mst_wvalid   = dBusAxi_w_valid;
assign dBusAxi_w_ready    = dBusAxi_w_valid && cpu_dbus_axi4_mst_wready;
//b
assign dBusAxi_b_valid    = cpu_dbus_axi4_mst_bvalid;
assign dBusAxi_b_payload_resp = cpu_dbus_axi4_mst_bresp;
assign cpu_dbus_axi4_mst_bready   = dBusAxi_b_ready;
//ar
assign cpu_dbus_axi4_mst_arid     = 8'd0;
assign cpu_dbus_axi4_mst_araddr   = dBusAxi_arw_payload_addr;
assign cpu_dbus_axi4_mst_arlen    = dBusAxi_arw_payload_len;
assign cpu_dbus_axi4_mst_arsize   = dBusAxi_arw_payload_size;
assign cpu_dbus_axi4_mst_arburst  = 2'd1;
assign cpu_dbus_axi4_mst_arlock   = 1'd0;
assign cpu_dbus_axi4_mst_arcache  = dBusAxi_arw_payload_cache;
assign cpu_dbus_axi4_mst_arprot   = dBusAxi_arw_payload_prot;
assign cpu_dbus_axi4_mst_arqos    = 4'd0;
assign cpu_dbus_axi4_mst_arregion = 4'd0;
assign cpu_dbus_axi4_mst_arvalid  = !dBusAxi_arw_payload_write && dBusAxi_arw_valid;
//r
assign dBusAxi_r_valid        = cpu_dbus_axi4_mst_rvalid;
assign dBusAxi_r_payload_data = cpu_dbus_axi4_mst_rdata;
assign dBusAxi_r_payload_resp = cpu_dbus_axi4_mst_rresp;
assign dBusAxi_r_payload_last = cpu_dbus_axi4_mst_rlast;
assign cpu_dbus_axi4_mst_rready       = dBusAxi_r_ready;

//arw_ready
assign dBusAxi_arw_ready  = (!dBusAxi_arw_payload_write && cpu_dbus_axi4_mst_arready) || (dBusAxi_arw_payload_write && cpu_dbus_axi4_mst_awready);

endmodule
