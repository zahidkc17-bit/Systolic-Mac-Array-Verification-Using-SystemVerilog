vlog list1.svh
vopt work.mac_tb +cover=fcbest -o all_test
vsim -coverage all_test -assertdebug
coverage save -onexit all_test.ucdb
add wave -r sim:/mac_tb/assertion/*
do exclude.do
run -all
