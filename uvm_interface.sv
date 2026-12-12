//--> Implementation of UVM Interface:-

interface mem_intf(input reg clk_i,rst_i);
  logic wr_rd_i;
  logic valid_i;
  logic ready_o;
  logic [ADDR_WIDTH-1:0] addr_i;
  logic [WIDTH-1:0] wdata_i;
  logic [WIDTH-1:0] rdata_o;

  clocking drv_cb@(posedge clk_i);
    default input #0 output #1;
	input rdata_o,ready_o;
	output wr_rd_i,addr_i,wdata_i,valid_i;
 endclocking 
 clocking mon_cb@(posedge clk_i);
   default input #1;
   input rdata_o,ready_o,wr_rd_i,addr_i,wdata_i,valid_i;
 endclocking 
  property handshake;
     @(posedge clk_i) valid_i==1 |=> ready_o==1;
  endproperty
  HANDSHAKE_PRTY:assert property(handshake);

  property wr_rd;
    @(posedge clk_i) (valid_i==1 && ready_o==1) |=> (wr_rd_i==1 || wr_rd_i==0);
  endproperty
  WR_RD_PRTY:assert property(wr_rd);

  property address;
    @(posedge clk_i) (wr_rd_i==1 || wr_rd_i==0) |=> (!$isunknown(addr_i));
  endproperty
  ADDRESS_PRTY:assert property(address);

  property write_data;
    @(posedge clk_i) wr_rd_i==1 |=> (!$isunknown(wdata_i));
  endproperty
  WRITE_DATA_PRTY:assert property(write_data);

  property read_data;
    @(posedge clk_i) wr_rd_i==0 |=> (!$isunknown(rdata_o));
  endproperty
  read_DATA_PRTY:assert property(read_data);
endinterface
