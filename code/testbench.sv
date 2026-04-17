//Main testbench file
//includes all testbench components and the testbench top module

import uvm_pkg::*;
`include "uvm_macros.svh"

// include all UVM components
`include "interrupt_transaction.sv"
`include "interrupt_coverage.sv"
`include "interrupt_sequencer.sv"
`include "interrupt_driver.sv"
`include "interrupt_monitor.sv"
`include "interrupt_scoreboard.sv"
`include "interrupt_agent.sv"
`include "interrupt_env.sv"
`include "interrupt_sequence.sv"
`include "interrupt_test.sv"
`include "testbench_top.sv"