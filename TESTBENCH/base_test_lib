//--> Implementation of Base_test_lib:-

class base_test extends uvm_test;
 mem_environment mem_env_i;
 `uvm_component_utils(base_test)
 `NEW_COMP

 function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   mem_env_i=mem_environment::type_id::create("mem_env_i",this);
 endfunction
 //--> so here i want to print the topology also
 function void end_of_elaboration_phase(uvm_phase phase);
  uvm_top.print_topology();
 endfunction
//--> this is for sbd logic: here i have the report phase(so reporting meansreporting the data once im done with all the logic things in sbd now im reporting in the test_lib as report phase
 function void report_phase(uvm_phase phase);
    if(num_matches==`COUNT && num_miss_matches==0)begin
     `uvm_info("TEST_PASSED","************************************",UVM_LOW)
     `uvm_info("TEST_PASSED",$sformatf("Num_matches:- %0d || Num_miss_matches:- %0d",num_matches,num_miss_matches),UVM_LOW)
        `uvm_info("TEST_PASSED","************************************",UVM_LOW)

	  end
	  else begin
	  `uvm_info("TEST_FAILED","************************************",UVM_LOW)
	  `uvm_info("TEST_FAILED",$sformatf("Num_matches:- %0d || Num_miss_matches:- %0d",num_matches,num_miss_matches),UVM_LOW)
`uvm_info("TEST_FAILED","************************************",UVM_LOW)

end
endfunction
endclass
 //--> after completion of the skeleton structure of the seq_lib i need to
 //create the test_cases here right:
 class test_1wr extends base_test;
   `uvm_component_utils(test_1wr)
   `NEW_COMP
    task run_phase(uvm_phase phase);
	   seq_1wr wr_seq;
	   wr_seq=new("wr_seq");//--> SV style of memory allocation
	   //wr_seq=seq_1wr::type_id::create("wr_seq");//-->uvm style of memory allocation
       phase.raise_objection(this);
	   wr_seq.start(mem_env_i.mem_agent_i.mem_sqr_i);
	   phase.phase_done.set_drain_time(this,100);
	  // #100;-->sv style of delay
	  phase.drop_objection(this);
	 endtask
endclass

class test_5wr extends base_test;
  `uvm_component_utils(test_5wr)
  `NEW_COMP
  task run_phase(uvm_phase phase);
    seq_5wr wr_seq =seq_5wr::type_id::create("wr_seq");

	//wr_seq=new("wr_seq")
	phase.raise_objection(this);
	wr_seq.start(mem_env_i.mem_agent_i.mem_sqr_i);
	phase.phase_done.set_drain_time(this,100);
	phase.drop_objection(this);
 endtask
endclass

class test_nwr extends base_test;
  `uvm_component_utils(test_nwr)
  `NEW_COMP
  task run_phase(uvm_phase phase);
    seq_nwr wr_seq =seq_nwr::type_id::create("wr_seq");

	//wr_seq=new("wr_seq")
	phase.raise_objection(this);
	wr_seq.start(mem_env_i.mem_agent_i.mem_sqr_i);
	phase.phase_done.set_drain_time(this,100);
	phase.drop_objection(this);
 endtask
endclass

class test_1wr_1rd extends base_test;
  `uvm_component_utils(test_1wr_1rd)
  `NEW_COMP
  task run_phase(uvm_phase phase);
    seq_1wr_1rd wr_seq =seq_1wr_1rd::type_id::create("wr_seq");

	//wr_seq=new("wr_seq")
	phase.raise_objection(this);
	wr_seq.start(mem_env_i.mem_agent_i.mem_sqr_i);
	phase.phase_done.set_drain_time(this,100);
	phase.drop_objection(this);
 endtask
endclass

class test_5wr_5rd extends base_test;
  `uvm_component_utils(test_5wr_5rd)
  `NEW_COMP
  task run_phase(uvm_phase phase);
    seq_5wr_5rd wr_seq =seq_5wr_5rd::type_id::create("wr_seq");

	//wr_seq=new("wr_seq")
	phase.raise_objection(this);
	wr_seq.start(mem_env_i.mem_agent_i.mem_sqr_i);
	phase.phase_done.set_drain_time(this,100);
	phase.drop_objection(this);
 endtask
endclass

class test_nwr_nrd extends base_test;
  `uvm_component_utils(test_nwr_nrd)
  `NEW_COMP
  task run_phase(uvm_phase phase);
    seq_nwr_nrd wr_seq =seq_nwr_nrd::type_id::create("wr_seq");

	//wr_seq=new("wr_seq")
	phase.raise_objection(this);
	wr_seq.start(mem_env_i.mem_agent_i.mem_sqr_i);
	phase.phase_done.set_drain_time(this,100);
	phase.drop_objection(this);
 endtask
endclass
