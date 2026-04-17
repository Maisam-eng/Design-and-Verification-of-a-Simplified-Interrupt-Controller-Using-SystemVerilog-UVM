//Testbench Top Module
module testbench;
    reg clk;
    
    interrupt_if intf(clk);
    
    interrupt_controller dut (
        .clk(intf.clk),
        .rstn(intf.rstn),
        .irq_in(intf.irq_in),
        .ack(intf.ack),
        .mask_reg(intf.mask_reg),
        .irq_out(intf.irq_out),
        .irq_id(intf.irq_id)
    );
    
    initial begin
        clk = 0;
        forever #5 clk = ~clk;
    end
    
    initial begin
        // UVM Config
        uvm_config_db#(virtual interrupt_if)::set(null, "*", "vif", intf);
        
        // enable UVM
        uvm_top.enable_print_topology = 1;
        
        run_test("interrupt_test");
    end
    
    initial begin
        $dumpfile("interrupt_controller_improved.vcd");
        $dumpvars(0, testbench);
        
        $display("Starting interrupt controller testbench...");
    end
    
    //increased for longer test
    initial begin
        #100000; 
        `uvm_fatal("TIMEOUT", "Test timeout - simulation ran too long")
    end
    
endmodule