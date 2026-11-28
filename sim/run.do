# Run from the repository root in ModelSim or Questa.
onerror {quit -code 1}
onbreak {quit -code 1}

if {![file isdirectory work]} {
    vlib work
}
vmap work work
vcom rtl/priority_arbiter.vhd
vcom tb/tb_priority_arbiter.vhd
vsim work.tb_priority_arbiter
set BreakOnAssertion 3

if {[batch_mode]} {
    run -all
    quit -code 0
}

add wave sim:/tb_priority_arbiter/req
add wave sim:/tb_priority_arbiter/grant
run -all
wave zoom full
