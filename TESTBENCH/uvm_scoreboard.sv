//-> Implementation of scoreboard:-
class mem_scoreboard extends uvm_scoreboard; 
  mem_tx tx, txQ[$],temp ;
  uvm_analysis_imp #(mem_tx, mem_scoreboard) analysis_imp;
  int mem_AA[*];

  `uvm_component_utils(mem_scoreboard)
  `NEW_COMP
 //--> so my tlm ports not register to the factory then i need to allocate the memory
 function void build_phase(uvm_phase phase);
   super.build_phase(phase);
   analysis_imp =new("analysis_imp",this);
 endfunction
//--> i need to implement the logic inside my run phase :
task run_phase(uvm_phase phase);//--> in the below im getting the data inside my fucntion then i need to push into the run phase->the data need to pass from fun to task-> how means by using the QUES Q's.
  forever begin
    wait(txQ.size() !=0);//-> when the Q size != 0 then only im doing the copting untill unless im not doing copying(to avoid the racing condition because we are in the forever loop)
    temp=txQ.pop_front();
	if(tx.wr_rd==1) mem_AA[tx.addr]=tx.wdata;
	else begin 
	  if(tx.rdata==mem_AA[tx.addr]) num_matches++;
	  else num_miss_matches++;
	end
  end
 endtask
 //--> then here i need to get the data right:
 virtual function void write(mem_tx t);
   $cast(tx,t);
   //tx=new t;
   txQ.push_back(tx);
 endfunction
endclass
