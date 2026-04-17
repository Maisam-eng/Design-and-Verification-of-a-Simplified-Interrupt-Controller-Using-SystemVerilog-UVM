//UVM Driver


class interrupt_driver extends uvm_driver #(interrupt_transaction);
    virtual interrupt_if vif;
    
    `uvm_component_utils(interrupt_driver)
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction
    
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(virtual interrupt_if)::get(this, "", "vif", vif))
            `uvm_fatal("DRIVER", "No virtual interface specified for this driver instance")
    endfunction
    
    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        
        // Initialize
        vif.driver_cb.rstn <= 1'b0;
        vif.driver_cb.irq_in <= 8'h00;
        vif.driver_cb.ack <= 1'b0;
        vif.driver_cb.mask_reg <= 8'h00;
        
      repeat(10) @(vif.driver_cb); // reset
        vif.driver_cb.rstn <= 1'b1;
      repeat(2) @(vif.driver_cb); //stabilize after reset
        
        forever begin
            seq_item_port.get_next_item(req);
            drive_item(req);
            seq_item_port.item_done();
        end
    endtask
    
    task drive_item(interrupt_transaction tr);
        @(vif.driver_cb);
        vif.driver_cb.rstn <= tr.rstn;
        vif.driver_cb.irq_in <= tr.irq_in;
        vif.driver_cb.ack <= tr.ack;
        vif.driver_cb.mask_reg <= tr.mask_reg;
        
        //delay to settle
        #1;
    endtask
endclass