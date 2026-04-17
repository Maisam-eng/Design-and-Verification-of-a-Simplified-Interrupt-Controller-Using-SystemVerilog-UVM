//UVM Test

class interrupt_test extends uvm_test;
    interrupt_env env;
    
    `uvm_component_utils(interrupt_test)
    
    function new(string name = "interrupt_test", uvm_component parent=null);
        super.new(name, parent);
    endfunction
    
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        env = interrupt_env::type_id::create("env", this);
    endfunction
    
    task run_phase(uvm_phase phase);
        interrupt_sequence seq;
        
        phase.raise_objection(this);
        
        seq = interrupt_sequence::type_id::create("seq");
        seq.start(env.agent.sequencer);
        
        // simulation increased time for longer sequence
        #5000; 
        phase.drop_objection(this);
    endtask
    
    function void report_phase(uvm_phase phase);
        uvm_report_server server;
        int err_num;
        
        super.report_phase(phase);
        server = get_report_server();
        err_num = server.get_severity_count(UVM_ERROR);
        
        if (err_num != 0) begin
            $display("TEST FAILED with %0d errors", err_num);
        end else begin
            $display("TEST PASSED!");
        end
    endfunction
endclass