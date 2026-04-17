//UVM Monitor

class interrupt_monitor extends uvm_monitor;
    virtual interrupt_if vif;
    uvm_analysis_port #(interrupt_transaction) item_collected_port;
    interrupt_transaction trans_collected;
    
    // edge detection tracking
    bit [7:0] prev_irq_in = 8'h00;
    
    `uvm_component_utils(interrupt_monitor)
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
        item_collected_port = new("item_collected_port", this);
    endfunction
    
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(virtual interrupt_if)::get(this, "", "vif", vif))
            `uvm_fatal("MONITOR", "No virtual interface specified for this monitor instance")
    endfunction
    
    task run_phase(uvm_phase phase);
        forever begin
            @(vif.monitor_cb);
            trans_collected = interrupt_transaction::type_id::create("trans_collected");
            
            trans_collected.rstn = vif.monitor_cb.rstn;
            trans_collected.irq_in = vif.monitor_cb.irq_in;
            trans_collected.ack = vif.monitor_cb.ack;
            trans_collected.mask_reg = vif.monitor_cb.mask_reg;
            trans_collected.irq_out = vif.monitor_cb.irq_out;
            trans_collected.irq_id = vif.monitor_cb.irq_id;
            trans_collected.prev_irq_in = prev_irq_in;
            
            item_collected_port.write(trans_collected);
            
            prev_irq_in = vif.monitor_cb.irq_in;
        end
    endtask
endclass