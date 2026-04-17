//UVM sequencer

class interrupt_sequencer extends uvm_sequencer #(interrupt_transaction);
    `uvm_component_utils(interrupt_sequencer)
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction
endclass