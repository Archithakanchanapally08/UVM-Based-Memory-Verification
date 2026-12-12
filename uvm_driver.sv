//-> Implementation of driver:-
class mem_driver extends uvm_driver #(mem_tx);
mem_tx tx;
virtual mem_intf vif;
  `uvm_component_utils(mem_driver)
  `NEW_COMP

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
	assert(uvm_config_db #(virtual mem_intf)::get(this,"","vif",vif));
  endfunction
  task run_phase(uvm_phase phase);
    forever begin
	 seq_item_port.get_next_item(req);
	 drive_tx(req);
	 req.print();
	 seq_item_port.item_done();
	end
endtask
task drive_tx(mem_tx tx);
     @(vif.drv_cb);
	 vif.drv_cb.valid_i<=1'b1;
	 wait(vif.drv_cb.ready_o==1'b1);
	 vif.drv_cb.wr_rd_i<=tx.wr_rd;
	 vif.drv_cb.addr_i<=tx.addr;
	 if(tx.wr_rd==1'b1)begin
	  vif.drv_cb.wdata_i<=tx.wdata;
	 end
	 @(vif.drv_cb);
	 if(tx.wr_rd==1'b0)begin
	   tx.rdata=vif.drv_cb.rdata_o;
	   vif.drv_cb.wdata_i<=0;
	 end
	  else tx.rdata=0;
	  vif.drv_cb.valid_i<=0;
	  vif.drv_cb.wr_rd_i<=0;
	  vif.drv_cb.addr_i<=0;
	  vif.drv_cb.wdata_i<=0;
	endtask
endclass 

