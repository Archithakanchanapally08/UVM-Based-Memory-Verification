//-> implementation of UVM_Environment:-
class mem_environment extends uvm_env;
  mem_agent mem_agent_i;
  mem_scoreboard mem_sbd_i;
  `uvm_component_utils(mem_environment)
  `NEW_COMP
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
	mem_agent_i=mem_agent      ::type_id::create("mem_agent_i",this);
	mem_sbd_i=mem_scoreboard   ::type_id::create("mem_sbd_i",this);
endfunction

function void connect_phase(uvm_phase phase);
     mem_agent_i.mem_mon_i.analysis_port.connect(mem_sbd_i.analysis_imp);//--> so inside the environment i have the scoreboard and inside the agent i have the monitor so we need to do the connection for monitor and sbd as per the tb(see the test bench for better understanding).*/
endfunction
endclass
