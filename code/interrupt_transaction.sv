//UVM Transaction class

class interrupt_transaction extends uvm_sequence_item;
    // inputs
    rand bit       rstn;
    rand bit [7:0] irq_in;
    rand bit       ack;
    rand bit [7:0] mask_reg;
    
    // outputs
    bit       irq_out;
    bit [2:0] irq_id;
    
    bit [7:0] prev_irq_in;
    
    // constraints
    constraint reset_c {
      rstn dist {0 := 1, 1 := 99}; // reset rarely
    }
    
    constraint irq_c {
        irq_in dist {8'h00 := 20, [8'h01:8'hFE] := 70, 8'hFF := 10};
    }
    
    constraint ack_c {
        ack dist {0 := 70, 1 := 30}; // ACK less frequently
    }
    
    `uvm_object_utils_begin(interrupt_transaction)
        `uvm_field_int(rstn, UVM_ALL_ON)
        `uvm_field_int(irq_in, UVM_ALL_ON)
        `uvm_field_int(ack, UVM_ALL_ON)
        `uvm_field_int(mask_reg, UVM_ALL_ON)
        `uvm_field_int(irq_out, UVM_ALL_ON)
        `uvm_field_int(irq_id, UVM_ALL_ON)
        `uvm_field_int(prev_irq_in, UVM_ALL_ON)
    `uvm_object_utils_end
    
    function new(string name = "interrupt_transaction");
        super.new(name);
    endfunction
endclass