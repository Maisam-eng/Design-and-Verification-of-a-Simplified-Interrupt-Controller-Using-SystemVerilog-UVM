# Interrupt Controller – Design and UVM Verification

## Overview
This project implements and verifies a simplified 8-input interrupt controller using SystemVerilog and the Universal Verification Methodology (UVM).

The controller receives multiple interrupt requests from peripherals and determines the highest-priority unmasked interrupt, forwarding it to the CPU along with its ID.

A complete UVM-based verification environment is developed to validate functionality through directed and constrained-random testing.

---

## Features

- Supports 8 interrupt inputs (IRQ0 – IRQ7)  
- Priority-based arbitration (IRQ0 highest priority)  
- Interrupt masking capability  
- Pending interrupt tracking  
- Acknowledge (ACK) handling  

### Outputs
- `irq_out`: Global interrupt signal  
- `irq_id`: Selected interrupt ID  

---

## Design Architecture

### Core Components

**Pending Register**  
Stores active interrupts until they are acknowledged.

**Mask Register**  
Allows selective disabling of interrupts.

**Priority Encoder**  
Selects the highest-priority unmasked interrupt.

**Acknowledge Logic**  
Clears the interrupt after CPU acknowledgment.

---

### Operation Flow

1. IRQ is asserted  
2. Pending bit is set  
3. Mask is applied  
4. Priority is resolved  
5. Output is generated (`irq_out`, `irq_id`)  
6. ACK clears the interrupt  

---

## Project Structure

### Design Files
- `design.sv` – Top-level design include file  
- `interrupt_controller.sv` – Main DUT  
- `interrupt_if.sv` – Interface  

### UVM Testbench Files
- `interrupt_transaction.sv` – Sequence item  
- `interrupt_sequence.sv` – Test sequences  
- `interrupt_sequencer.sv` – Sequencer  
- `interrupt_driver.sv` – Driver  
- `interrupt_monitor.sv` – Monitor  
- `interrupt_scoreboard.sv` – Scoreboard  
- `interrupt_coverage.sv` – Coverage  
- `interrupt_agent.sv` – Agent  
- `interrupt_env.sv` – Environment  
- `interrupt_test.sv` – Test  

### Top-Level
- `testbench.sv` – Includes all UVM components  
- `testbench_top.sv` – Top module  

---

## Prerequisites

- Synopsys VCS (2023.03 or compatible)  
- SystemVerilog  
- UVM 1.2  

### Compile Options
```
-timescale=1ns/1ns 
+vcs+flush+all 
+warn=all 
-sverilog
```

### Runtime Option
```
+ntb_random_seed_automatic
```

---

## How to Run

1. Upload all `.sv` files  
2. Set:
   - Language: SystemVerilog  
   - Library: UVM 1.2  
   - Simulator: VCS  
3. Compile and run  

---

## File Dependencies

### design.sv includes:
- interrupt_if.sv  
- interrupt_controller.sv  

### testbench.sv includes:
- interrupt_transaction.sv  
- interrupt_coverage.sv  
- interrupt_sequencer.sv  
- interrupt_driver.sv  
- interrupt_monitor.sv  
- interrupt_scoreboard.sv  
- interrupt_agent.sv  
- interrupt_env.sv  
- interrupt_sequence.sv  
- interrupt_test.sv  
- testbench_top.sv  

---

## Verification Strategy

### Goals
- Verify priority resolution  
- Validate masking behavior  
- Ensure correct ACK handling  
- Cover edge and corner cases  

### Architecture
- Driver  
- Monitor  
- Scoreboard  
- Sequencer  
- Coverage  

---

## Test Scenarios

### Directed Tests
- Reset testing  
- Single interrupt testing  
- Priority resolution  
- Masking tests  

### Random Tests
- Random IRQ patterns  
- Random masks  
- Random ACK timing  

---

## Results Summary

- Functional coverage: ~89.5%  
- Pass rate: 80% – 86%  

### Notes
- Priority works correctly in most cases  
- Masking behaves as expected  
- Some edge-case mismatches detected  

---

## Conclusion

The project successfully demonstrates the design and verification of an interrupt controller using SystemVerilog and UVM. The verification environment achieved high coverage and validated most functional requirements.

---

## Future Work

- Nested interrupt support  
- Configurable priority  
- Enhanced detection modes  
- Extended regression testing  
- FPGA implementation  

---

## Appendix

[1] EDA Playground Project:  
https://edaplayground.com/x/dUhy

---

## Author

Maisam AbuJaber  
Course Project – Design Verification
