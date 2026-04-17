//Interface definition
//connecting testbench and DUT

interface interrupt_if (input logic clk);
    logic        rstn;
    logic [7:0]  irq_in;
    logic        ack;
    logic [7:0]  mask_reg;
    logic        irq_out;
    logic [2:0]  irq_id;
    
    //clocking blocks for synchronous operation
    clocking driver_cb @(posedge clk);
        default input #1 output #1;
        output rstn, irq_in, ack, mask_reg;
        input  irq_out, irq_id;
    endclocking
    
    clocking monitor_cb @(posedge clk);
        default input #1 output #1;
        input rstn, irq_in, ack, mask_reg, irq_out, irq_id;
    endclocking
    
    modport driver  (clocking driver_cb);
    modport monitor (clocking monitor_cb);
    modport dut     (input clk, rstn, irq_in, ack, mask_reg, 
                     output irq_out, irq_id);
    
endinterface