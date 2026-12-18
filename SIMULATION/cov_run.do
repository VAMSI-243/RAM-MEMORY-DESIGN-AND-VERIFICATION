##creating workspace
#vlib work
##compilation
#vlog  files.sv
##optimization
#vopt top +cover=fcbest -o 5WR
##Elaboration
#vsim -coverage 5WR  +testname=5WR +N=32  -sv_seed 12345
##saving the coverage
#coverage save -onexit 5WR.ucdb
##waveform
#add wave -r sim:/top/pif/*
#run -all



vlib work
vlog files.sv
vopt top +cover=fcbest -o 1WR

vsim -coverage 1WR +testname=1WR 
add wave -r sim:/top/pif/*
run -all
coverage save -onexit 1WR.ucdb
do exclusion.do
quit -sim

vopt top +cover=fcbest -o 5WR
vsim -coverage 5WR +testname=5WR
run -all
coverage save -onexit 5WR.ucdb
quit -sim

vopt top +cover=fcbest -o 1WR_1RD
vsim -coverage 1WR_1RD +testname=1WR_1RD
run -all
coverage save -onexit 1WR_1RD.ucdb
quit -sim

vopt top +cover=fcbest -o 5WR_5RD
vsim -coverage 5WR_5RD +testname=5WR_5RD
run -all
coverage save -onexit 5WR_5RD.ucdb
quit -sim

vopt top +cover=fcbest -o NWR_NRD
vsim -coverage NWR_NRD +testname=NWR_NRD +N=32
run -all
coverage save -onexit NWR_NRD.ucdb
quit -sim

vopt top +cover=fcbest -o DEFAULT_TEST
vsim -coverage DEFAULT_TEST +testname=UNKNOWN
run -all
coverage save -onexit DEFAULT_TEST.ucdb
quit -sim

vcover merge -out final.ucdb \
    1WR.ucdb \
    5WR.ucdb \
    1WR_1RD.ucdb \
    5WR_5RD.ucdb \
    NWR_NRD.ucdb \
    DEFAULT_TEST.ucdb

vcover report -details -all final.ucdb


