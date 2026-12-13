module top;
  reg clk_i,rst_i;
  mem_intf pif(clk_i,rst_i);
  

  memory #(.DEPTH(DEPTH),.WIDTH(WIDTH)) dut (
                                              .clk_i  (pif.clk_i),
											  .rst_i  (pif.rst_i),
											  .wr_rd_i (pif.wr_rd_i),
											  .addr_i(pif.addr_i),
											  .wdata_i(pif.wdata_i),
											  .rdata_o(pif.rdata_o),
											  .valid_i(pif.valid_i),
											  .ready_o(pif.ready_o));
				
//--> clock_generation:-
initial begin
  clk_i=0;
  forever #5 clk_i=~clk_i;
end
//-->Applying and releasing the reset:
initial begin
  rst_i=1;
  reset_mem();
  repeat(2)@(posedge clk_i);
  rst_i=0;
end
//--> implement the task for making the input signals as 0;
task reset_mem();
 pif. wr_rd_i=0;
 pif. addr_i=0;
 pif.valid_i=0;
 pif. wdata_i=0;
endtask

 initial begin
    run_test("base_test");
 end

initial begin//--> what it refers means we are working on the vif=top.pif as sv in the bfm and mon so instead of the we can use the config_db set connections data in top module
  uvm_config_db #(virtual mem_intf)::set(null,"*","vif",pif);//--> it is used to perfom the connections between my physical handle interface to the virtual hanlde 
end
//initial begin
//  $fsdbDumpfile("uady,fsdb");
//  $fsdbDumpvars(0,top);
//  $fsdbDumpSVA();
//end

endmodule
