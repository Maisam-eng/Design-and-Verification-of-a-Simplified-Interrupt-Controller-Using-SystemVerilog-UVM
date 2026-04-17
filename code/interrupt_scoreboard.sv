//UVM Scoreboard

class interrupt_scoreboard extends uvm_scoreboard;
    uvm_analysis_imp #(interrupt_transaction, interrupt_scoreboard) item_collected_export;
    
    int pass_count = 0;
    int fail_count = 0;
    
    `uvm_component_utils(interrupt_scoreboard)
    
    function new(string name, uvm_component parent);
        super.new(name, parent);
        item_collected_export = new("item_collected_export", this);
    endfunction
    
    // track pending interrupts 
    bit [7:0] sb_pending_reg = 8'h00;
    bit [7:0] sb_prev_irq_in = 8'h00;
    
    function void write(interrupt_transaction tr);
        bit [7:0] expected_unmasked;
        bit expected_irq_out;
        bit [2:0] expected_irq_id;
        bit [7:0] rising_edges;
        
        if (!tr.rstn) begin
            //reset state
            sb_pending_reg = 8'h00;
            sb_prev_irq_in = 8'h00;
            expected_irq_out = 1'b0;
            expected_irq_id = 3'b000;
        end else begin
            // detect rising edges on interrupt inputs
            rising_edges = tr.irq_in & ~sb_prev_irq_in;
            
            // update pending register
            for (int i = 0; i < 8; i++) begin
                if (rising_edges[i]) begin
                    //set pending on rising edge
                    sb_pending_reg[i] = 1'b1;
                end else if (tr.ack && (tr.irq_id == i) && tr.irq_out) begin
                    //clear on acknowledge (only if currently servicing this IRQ)
                    sb_pending_reg[i] = 1'b0;
                end
            end
            
            // calculate expected outputs
            expected_unmasked = sb_pending_reg & ~tr.mask_reg;
            expected_irq_out = |expected_unmasked;
            
            //priority encoding IRQ0 has highest priority
            expected_irq_id = 3'd0;
            if (expected_irq_out) begin
                casez (expected_unmasked)
                    8'b???????1: expected_irq_id = 3'd0;
                    8'b??????10: expected_irq_id = 3'd1;
                    8'b?????100: expected_irq_id = 3'd2;
                    8'b????1000: expected_irq_id = 3'd3;
                    8'b???10000: expected_irq_id = 3'd4;
                    8'b??100000: expected_irq_id = 3'd5;
                    8'b?1000000: expected_irq_id = 3'd6;
                    8'b10000000: expected_irq_id = 3'd7;
                endcase
            end
        end
        
        //check results
        if (tr.irq_out == expected_irq_out && 
            (tr.irq_out == 0 || tr.irq_id == expected_irq_id)) begin
            pass_count++;
            `uvm_info("SCOREBOARD", $sformatf("PASS: pending=%h, mask=%h, irq_out=%b (exp=%b), irq_id=%d (exp=%d)", 
                          sb_pending_reg, tr.mask_reg, tr.irq_out, expected_irq_out, tr.irq_id, expected_irq_id), UVM_MEDIUM)
        end else begin
            fail_count++;
            `uvm_error("SCOREBOARD", $sformatf("FAIL: pending=%h, mask=%h, irq_out=%b (exp=%b), irq_id=%d (exp=%d), rising_edges=%h", 
                          sb_pending_reg, tr.mask_reg, tr.irq_out, expected_irq_out, tr.irq_id, expected_irq_id, rising_edges))
        end
        
        // update irq_in 
        sb_prev_irq_in = tr.irq_in;
    endfunction
    
    function void report_phase(uvm_phase phase);
        real pass_rate;
        if (pass_count + fail_count > 0)
            pass_rate = (pass_count * 100.0) / (pass_count + fail_count);
        else
            pass_rate = 0.0;
            
        `uvm_info("SCOREBOARD", $sformatf("=== TEST RESULTS ==="), UVM_LOW)
        `uvm_info("SCOREBOARD", $sformatf("PASS: %0d", pass_count), UVM_LOW)
        `uvm_info("SCOREBOARD", $sformatf("FAIL: %0d", fail_count), UVM_LOW)
        `uvm_info("SCOREBOARD", $sformatf("PASS RATE: %.2f%%", pass_rate), UVM_LOW)
        
        if (fail_count > 0) begin
            `uvm_error("SCOREBOARD", "Test completed with failures!")
        end else begin
            `uvm_info("SCOREBOARD", "Test PASSED - All checks successful!", UVM_LOW)
        end
    endfunction
endclass