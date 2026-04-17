//coverage collector

class interrupt_coverage extends uvm_subscriber #(interrupt_transaction);
    interrupt_transaction tr;
    
    covergroup interrupt_cg;
        option.per_instance = 1;
        
        cp_rstn: coverpoint tr.rstn {
            bins reset = {0};
            bins normal = {1};
        }
        
        cp_irq_in: coverpoint tr.irq_in {
            bins no_irq = {8'h00};
            bins single_irq[] = {8'h01, 8'h02, 8'h04, 8'h08, 8'h10, 8'h20, 8'h40, 8'h80};
            bins multiple_irq = default;
            bins all_irq = {8'hFF};
        }
        
        cp_mask: coverpoint tr.mask_reg {
            bins no_mask = {8'h00};
            bins partial_mask = default;
            bins all_mask = {8'hFF};
        }
        
        cp_ack: coverpoint tr.ack {
            bins no_ack = {0};
            bins ack = {1};
        }
        
        cp_irq_out: coverpoint tr.irq_out {
            bins no_interrupt = {0};
            bins interrupt_active = {1};
        }
        
        cp_irq_id: coverpoint tr.irq_id {
            bins irq_ids[] = {[0:7]};
        }
        
        // cross coverage
        cross_irq_mask: cross cp_irq_in, cp_mask;
        cross_ack_id: cross cp_ack, cp_irq_id;
        cross_out_id: cross cp_irq_out, cp_irq_id;
    endgroup
    
    `uvm_component_utils(interrupt_coverage)
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
        interrupt_cg = new();
    endfunction
    
    function void write(interrupt_transaction t);
        tr = t;
        interrupt_cg.sample();
    endfunction
    
    function void report_phase(uvm_phase phase);
        `uvm_info("COV", $sformatf("Coverage = %.2f%%", interrupt_cg.get_coverage()), UVM_LOW)
    endfunction
endclass