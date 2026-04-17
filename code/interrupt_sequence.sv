// UVM Sequence

class interrupt_sequence extends uvm_sequence #(interrupt_transaction);
    `uvm_object_utils(interrupt_sequence)
    
    function new(string name = "interrupt_sequence");
        super.new(name);
    endfunction
    
    task body();
        interrupt_transaction tr;
        
        //test 1: Reset sequence
        `uvm_info("SEQ", "=== Testing Reset Behavior ===", UVM_LOW)
        repeat(5) begin
            tr = interrupt_transaction::type_id::create("tr");
            start_item(tr);
            tr.rstn = 0;
            tr.irq_in = $random;
            tr.mask_reg = $random;
            tr.ack = $random;
            finish_item(tr);
        end
        
        //test 2: repeats this for 5 cycles to confirm the DUT doesn't generate false interrupts or change states
        repeat(5) begin
            tr = interrupt_transaction::type_id::create("tr");
            start_item(tr);
            tr.rstn = 1;
            tr.irq_in = 8'h00;
            tr.mask_reg = 8'h00;
            tr.ack = 0;
            finish_item(tr);
        end
        
        //test 3:interrupt testing with edge behavior
        `uvm_info("SEQ", "=== Testing Individual Interrupts (Edge Triggered) ===", UVM_LOW)
        for (int i = 0; i < 8; i++) begin
            //interrupt is low first
            `uvm_do_with(tr, {rstn == 1; irq_in == 8'h00; mask_reg == 8'h00; ack == 0;})
            
            //rising edge
            `uvm_do_with(tr, {rstn == 1; irq_in == (1 << i); mask_reg == 8'h00; ack == 0;})
            
            //keep interrupt high 
            `uvm_do_with(tr, {rstn == 1; irq_in == (1 << i); mask_reg == 8'h00; ack == 0;})
          //ack
            
            `uvm_do_with(tr, {rstn == 1; irq_in == (1 << i); mask_reg == 8'h00; ack == 1;})
            
            //stop ack
            `uvm_do_with(tr, {rstn == 1; irq_in == (1 << i); mask_reg == 8'h00; ack == 0;})
            
            //clear
            `uvm_do_with(tr, {rstn == 1; irq_in == 8'h00; mask_reg == 8'h00; ack == 0;})
        end
        
        //test 4: Priority testing
        `uvm_info("SEQ", "=== Testing Priority Encoding ===", UVM_LOW)
        `uvm_do_with(tr, {rstn == 1; irq_in == 8'h00; mask_reg == 8'h00; ack == 0;})
        `uvm_do_with(tr, {rstn == 1; irq_in == 8'hFF; mask_reg == 8'h00; ack == 0;})
      `uvm_do_with(tr, {rstn == 1; irq_in == 8'hFF; mask_reg == 8'h00; ack == 1;}) //ack (clear IRQ0)
        `uvm_do_with(tr, {rstn == 1; irq_in == 8'hFF; mask_reg == 8'h00; ack == 0;})
        
        //test 5: masking functionality
        `uvm_info("SEQ", "=== Testing Interrupt Masking ===", UVM_LOW)
        `uvm_do_with(tr, {rstn == 1; irq_in == 8'h00; mask_reg == 8'h00; ack == 0;})
        `uvm_do_with(tr, {rstn == 1; irq_in == 8'b00000011; mask_reg == 8'b00000001; ack == 0;})
        `uvm_do_with(tr, {rstn == 1; irq_in == 8'b00000011; mask_reg == 8'b00000001; ack == 0;})

        //RANDOM TESTS 
        
        //test 6: full random stimulus to find various corner cases
        `uvm_info("SEQ", "=== NEW: Comprehensive Random Testing (200 cycles) ===", UVM_LOW)
        repeat(200) begin
            `uvm_do(tr)
        end
        
        //test 7:test for masking and priority
        `uvm_info("SEQ", "=== NEW: Masking and Priority Test (100 cycles) ===", UVM_LOW)
        repeat(100) begin
            `uvm_do_with(tr, {
                rstn == 1;
                irq_in != 0;
                mask_reg != 8'hFF;
            })
        end

        //test 8: acknowledge timing test
        `uvm_info("SEQ", "=== NEW: Acknowledge Timing Test ===", UVM_LOW)
        repeat(50) begin
            //random, unmasked interrupt and dont ack immediately
            `uvm_do_with(tr, {
                rstn == 1;
                ack == 0;
                irq_in != 0;
                mask_reg == 0;
            })

            // keep the state for a few cycles
            repeat($urandom_range(1, 5)) begin
                `uvm_do_with(tr, {
                    rstn == 1;
                    ack == 0;
                    soft irq_in == tr.irq_in;
                    soft mask_reg == tr.mask_reg;
                })
            end
            
            //acknowledge it
            `uvm_do_with(tr, {
                rstn == 1;
                ack == 1;
                soft irq_in == tr.irq_in;
                soft mask_reg == tr.mask_reg;
            })

            //ack
            `uvm_do_with(tr, {
                rstn == 1;
                ack == 0;
                soft irq_in == tr.irq_in;
                soft mask_reg == tr.mask_reg;
            })
        end
    endtask
endclass