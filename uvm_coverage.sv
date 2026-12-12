//-> Implementation of coverage:-
class mem_coverage extends uvm_subscriber #(mem_tx);
  mem_tx tx;
  `uvm_component_utils(mem_coverage)
  //`NEW_COMP//--> here no need to use this one 

  covergroup cg;
    WR_RD_CP:coverpoint tx.wr_rd
	{
	  bins WRITE={1'b1};
	  bins READ={1'b0};
	}
	ADDR_CP:coverpoint tx.addr
	{
	  option.auto_bin_max=4;//i making the 16 loc as4 4 grops
	}
	WR_RD_X_ADDR_CP:cross WR_RD_CP,ADDR_CP;
  endgroup
  //--> for covergroup i need to allocate mem in function new only it is mandatory!! thats the reason we comment the NEW_COMP
  
  function new(string name="",uvm_component parent=null);
    super.new(name,parent);
	cg=new();
  endfunction
   
  virtual function void write(mem_tx t);//here im getting the tx with the write method
    $cast(tx,t);//here im performing the $cast operation (object copying) t to tx
	cg.sample();// and sampling the output 
  endfunction
endclass 

//Note: whenever your working on the synopsys tool in a single time we can get the both functional coverage and code coverage 
//but where as in questasim we can check one cov at a time whether it is funtional or code coverage 
