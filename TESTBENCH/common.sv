`define NEW_COMP \
  function new(string name="",uvm_component parent=null); \
    super.new(name,parent); \
  endfunction

`define NEW_OBJ \
  function new(string name=""); \
    super.new(name); \
  endfunction


`define COUNT 10
parameter DEPTH=16;
parameter WIDTH=08;
parameter ADDR_WIDTH=$clog2(DEPTH);

int num_matches, num_miss_matches;


