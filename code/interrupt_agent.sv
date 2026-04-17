//UVM Agent

class interrupt_agent extends uvm_agent;
    interrupt_driver    driver;
    interrupt_sequencer sequencer;
    interrupt_monitor   monitor;
    interrupt_coverage  coverage;
    
    `uvm_component_utils(interrupt_agent)
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction
    
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        
        if(get_is_active() == UVM_ACTIVE) begin
            driver = interrupt_driver::type_id::create("driver", this);
            sequencer = interrupt_sequencer::type_id::create("sequencer", this);
        end
        monitor = interrupt_monitor::type_id::create("monitor", this);
        coverage = interrupt_coverage::type_id::create("coverage", this);
    endfunction
    
    function void connect_phase(uvm_phase phase);
        if(get_is_active() == UVM_ACTIVE) begin
            driver.seq_item_port.connect(sequencer.seq_item_export);
        end
        monitor.item_collected_port.connect(coverage.analysis_export);
    endfunction
endclass