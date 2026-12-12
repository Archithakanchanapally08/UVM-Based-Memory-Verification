class base_seq extends uvm_sequence #(mem_tx);
  mem_tx temp,txQ[$];
     uvm_phase phase;
     `uvm_object_utils(base_seq)
     `NEW_OBJ

   //  task pre_body()//--> it is used whenever we work on the Automatic Reterival
	  // phase=get_starting_phase();
	   //if(phase !=null)begin
	     //phase.raise_objection(this);
		 //phase.phase_done.set_drain_time(this,100);
	 // end

	// endtask

	 //task post_body();
	  //if(phase !=null)
	   //phase.drop_objection(this);
	 //endtask
endclass
class seq_1wr extends base_seq;
  `uvm_object_utils(seq_1wr)
   `NEW_OBJ
   task body();
     `uvm_do_with(req, {req.wr_rd==1'b1;})
   endtask
endclass

class seq_5wr extends base_seq;
  `uvm_object_utils(seq_5wr)
  `NEW_OBJ
  task body();
  repeat(5) `uvm_do_with(req, {req.wr_rd==1'b1;})
  endtask
endclass

class seq_nwr extends base_seq;
  `uvm_object_utils(seq_nwr)
  `NEW_OBJ
  task body();
  repeat(`COUNT) `uvm_do_with(req, {req.wr_rd==1'b1;})
  endtask
endclass

class seq_1wr_1rd extends base_seq;
  `uvm_object_utils(seq_1wr_1rd)
  `NEW_OBJ

  task body();
    `uvm_do_with(req, {req.wr_rd==1'b1; req.addr=='hc;})
	`uvm_do_with(req, {req.wr_rd==1'b0; req.addr=='hc; req.wdata==0;})
  endtask
endclass

class seq_5wr_5rd extends base_seq;
  `uvm_object_utils(seq_5wr_5rd)
  `NEW_OBJ

  task body();
  repeat(5)begin;
    `uvm_do_with(req, {req.wr_rd==1'b1;})
	temp=new req;
	txQ.push_back(temp);
  end
  repeat(5) begin
  temp=txQ.pop_front();
	`uvm_do_with(req, {req.wr_rd==1'b0; req.addr==temp.addr; req.wdata==0;})
 end
  endtask
endclass

class seq_nwr_nrd extends base_seq;
  `uvm_object_utils(seq_nwr_nrd)
  `NEW_OBJ

  task body();
  repeat(`COUNT)begin;
    `uvm_do_with(req, {req.wr_rd==1'b1;})
	temp=new req;
	txQ.push_back(temp);
  end
  repeat(`COUNT) begin
  temp=txQ.pop_front();
	`uvm_do_with(req, {req.wr_rd==1'b0; req.addr==temp.addr; req.wdata==0;})
 end
  endtask
endclass








































//--> so these are call back methos--> call back means whenever im calling the one sequnece or one condition it automatically calls the previous and next condition also like pre randomize and post randomize but in uvm we have the pre bodya nd post body

