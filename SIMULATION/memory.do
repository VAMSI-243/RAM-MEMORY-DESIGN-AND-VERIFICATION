vlib work
vlog  files.sv
vsim -novopt -suppress 12110 top -assertdebug \
 +testname=NWR_NRD +N=32
do wave.do
run -all



