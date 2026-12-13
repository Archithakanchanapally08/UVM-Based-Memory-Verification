/*//-> implementation of UVM_AGENT:-
class mem_agent extends uvm_agent;
  mem_sequencer mem_sqr_i;
  mem_driver mem_drv_i;
  mem_monitor mem_mon_i;
  mem_coverage mem_cov_i;
  `uvm_component_utils(mem_agent)
  `NEW_COMP
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);//--> for tlm ports we cant able to mention the mem inside the create method so there will be some restrictions and we need to follow that
	mem_sqr_i=mem_sequencer  ::type_id::create("mem_sqr_i",this);
	mem_drv_i=mem_driver     ::type_id::create("mem_drv_i",this);
	mem_mon_i=mem_monitor    ::type_id::create("mem_mon_i",this);
	mem_cov_i=mem_coverage   ::type_id::create("mem_cov_i",this);
endfunction

function void connect_phase(uvm_phase phase);
    //mem_drv_i.seq_item_port.connect(mem_sqr_i.seq_item_export);
	// mem_mon_i.analysis_port.connect(mem_cov_i.analysis_export);

endfunction */

// Implementation of UVM_AGENT

class mem_agent extends uvm_agent;

  `uvm_component_utils(mem_agent)

  mem_sequencer mem_sqr_i;
  mem_driver    mem_drv_i;
  mem_monitor   mem_mon_i;
  mem_coverage  mem_cov_i;

  function new(string name = "mem_agent",
               uvm_component parent = null);
    super.new(name, parent);
  endfunction

  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    mem_sqr_i = mem_sequencer::type_id::create("mem_sqr_i", this);
    mem_drv_i = mem_driver::type_id::create("mem_drv_i", this);
    mem_mon_i = mem_monitor::type_id::create("mem_mon_i", this);
    mem_cov_i = mem_coverage::type_id::create("mem_cov_i", this);

  endfunction

  function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

    
	mem_drv_i.seq_item_port.connect(mem_sqr_i.seq_item_export);
    mem_mon_i.analysis_port.connect(mem_cov_i.analysis_export);

  endfunction

endclass
