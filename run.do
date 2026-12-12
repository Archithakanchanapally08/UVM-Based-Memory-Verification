#--> Compilation:-
vlog list.svh \
+incdir+C:/uvm-1.2/src

#--> Elaboration:- 
vsim -novopt -suppress 12110 top -sv_seed 2101 \
-sv_lib C:/questasim64_10.7c/uvm-1.2/win64/uvm_dpi \
+UVM_TESTNAME=test_nwr_nrd -assertdebug

#--> Adding the waveform:-
add wave -position insertpoint sim:/top/pif/*


#--> Simulation:-
run -all 
