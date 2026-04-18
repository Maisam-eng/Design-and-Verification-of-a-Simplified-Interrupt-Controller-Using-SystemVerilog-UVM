Interrupt Controller – Design and UVM Verification
Overview

This project implements and verifies a simplified 8-input interrupt controller using SystemVerilog and the Universal Verification Methodology (UVM).

The controller receives multiple interrupt requests from peripherals and determines the highest-priority unmasked interrupt, forwarding it to the CPU along with its ID.

A complete UVM-based verification environment is developed to validate functionality through directed and constrained-random testing.

Features
Supports 8 interrupt inputs (IRQ0 – IRQ7)
Priority-based arbitration (IRQ0 highest priority)
Interrupt masking capability
Pending interrupt tracking
Acknowledge (ACK) handling
Outputs:
irq_out: global interrupt signal
irq_id: selected interrupt ID
Design Architecture
Core Components

Pending Register
Stores active interrupts until they are acknowledged.

Mask Register
Allows selective disabling of interrupts.

Priority Encoder
Selects the highest-priority unmasked interrupt.

Acknowledge Logic
Clears the interrupt after CPU acknowledgment.

Operation Flow
IRQ is asserted
Pending bit is set
Mask is applied
Priority is resolved
Output is generated (irq_out, irq_id)
ACK clears the interrupt
Project Structure
Design Files
design.sv – Top-level design include file
interrupt_controller.sv – Main DUT
interrupt_if.sv – Interface between testbench and DUT
UVM Testbench Files
interrupt_transaction.sv – Sequence item
interrupt_sequence.sv – Test sequences
interrupt_sequencer.sv – Sequencer
interrupt_driver.sv – Driver
interrupt_monitor.sv – Monitor
interrupt_scoreboard.sv – Scoreboard with reference model
interrupt_coverage.sv – Functional coverage
interrupt_agent.sv – Agent (driver, monitor, sequencer)
interrupt_env.sv – Environment
interrupt_test.sv – Test class
Top-Level Testbench
testbench.sv – Includes all UVM components
testbench_top.sv – Top-level module
Prerequisites
Simulator: Synopsys VCS (2023.03 or compatible)
Language: SystemVerilog
Methodology: UVM 1.2
Recommended Compile Options
-timescale=1ns/1ns 
+vcs+flush+all 
+warn=all 
-sverilog
Runtime Option
+ntb_random_seed_automatic
How to Run
Upload all SystemVerilog files to your simulation environment
Set:
Language: SystemVerilog
Library: UVM 1.2
Simulator: VCS
Compile and run the simulation

EDA Playground link is provided in the project report appendix.

File Dependencies

design.sv includes:

interrupt_if.sv
interrupt_controller.sv

testbench.sv includes:

interrupt_transaction.sv
interrupt_coverage.sv
interrupt_sequencer.sv
interrupt_driver.sv
interrupt_monitor.sv
interrupt_scoreboard.sv
interrupt_agent.sv
interrupt_env.sv
interrupt_sequence.sv
interrupt_test.sv
testbench_top.sv
Verification Strategy
Goals
Verify priority resolution
Validate masking behavior
Ensure correct acknowledgment handling
Cover corner cases and edge conditions
Testbench Architecture
Driver: drives DUT inputs
Monitor: captures DUT outputs
Scoreboard: compares DUT behavior with reference model
Sequencer: manages test execution
Coverage: tracks functional coverage
Test Scenarios
Directed Tests
Reset behavior
Single interrupt activation
Priority resolution
Full and partial masking
Randomized Tests
Random interrupt generation
Random mask configurations
Random acknowledgment timing
Results Summary
Functional coverage: approximately 89.5%
Pass rate: 80% to 86% depending on random seed
Observations
Correct priority handling in most scenarios
Masking functionality behaves as expected
Some mismatches observed in edge cases
Conclusion

The project successfully demonstrates the design and verification of an interrupt controller using SystemVerilog and UVM. The verification environment achieves high coverage and validates most functional requirements within the project constraints.

Future Work
Support nested interrupts
Configurable priority schemes
Enhanced edge and level detection
Extended regression testing
FPGA implementation
Author

Maisam AbuJaber
Course Project – Design Verification
