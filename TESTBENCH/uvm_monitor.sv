//-> Implementation of monitor:-
class mem_monitor extends uvm_monitor;
   mem_tx tx;
   virtual mem_intf vif;
   uvm_analysis_port #(mem_tx) analysis_port;//--> so here i need to implement the one port my monitor doesnt have any ports so create the analysis port 
  `uvm_component_utils(mem_monitor)
  `NEW_COMP
   
   function void build_phase(uvm_phase phase);
     super.build_phase(phase);
	 assert(uvm_config_db #(virtual mem_intf)::get(this,"","vif",vif));
	 analysis_port=new("analysis_port",this);
  endfunction

  task run_phase(uvm_phase phase);
    forever begin//--> so whenever my hanshaking is done we need to convert the port or pin level data to tx or pkt level data 
	@(vif.mon_cb);
	tx=mem_tx::type_id::create("tx");
	//tx=new("tx");
	if(vif.mon_cb.valid_i==1 && vif.mon_cb.ready_o==1)begin
	tx.wr_rd=vif.mon_cb.wr_rd_i;
	tx.addr=vif.mon_cb.addr_i;
	if(vif.mon_cb.wr_rd_i==1)tx.wdata=vif.mon_cb.wdata_i;
	@(vif.mon_cb); 
	if(vif.mon_cb.wr_rd_i==0)tx.rdata=vif.mon_cb.rdata_o;//--> so once i done this i need to put in the mbox here there is no mbox so we need to put the data through the analysis port.
	analysis_port.write(tx);//--> here write method already i implemented in the coverage so i will data to this write method(cov) from the mon
   end
  end
  endtask
endclass 

