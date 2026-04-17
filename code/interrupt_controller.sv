// interrupt_controller.sv - Main design module
// this module implements an 8input priority interrupt controller
// with masking capability and priority encoding

module interrupt_controller (
    input  logic       clk,
    input  logic       rstn,
    input  logic [7:0] irq_in,      // IRQ0-IRQ7 (IRQ0 highest priority)
    input  logic       ack,         // CPU acknowledge signal
  input  logic [7:0] mask_reg,    // mask register (1=masked, 0=enabled)
    output logic       irq_out,     // global interrupt output
    output logic [2:0] irq_id       // Interrupt ID (0-7)
);

    // Internal registers and wires
    logic [7:0] pending_reg;
    logic [7:0] pending_reg_next; // Wire for next state of pending_reg
    logic [7:0] unmasked_pending;
    logic       any_pending;

    always_ff @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            pending_reg <= 8'b0;
        end else begin
            pending_reg <= pending_reg_next;
        end
    end

    always_comb begin
       
        pending_reg_next = pending_reg | irq_in; 

      
        if (ack && irq_out) begin
            pending_reg_next = pending_reg_next & ~(1'b1 << irq_id);
        end
    end

    // calculate unmasked pending interrupts
    assign unmasked_pending = pending_reg & ~mask_reg;
    assign any_pending = |unmasked_pending;

 
    always_comb begin
        irq_id = 3'b000;
        irq_out = 1'b0;

        if (any_pending) begin
            irq_out = 1'b1;
            //check from highest to lowest priority
            casez (unmasked_pending)
                8'b???????1: irq_id = 3'd0;  // IRQ0 highest priority
                8'b??????10: irq_id = 3'd1;
                8'b?????100: irq_id = 3'd2;
                8'b????1000: irq_id = 3'd3;
                8'b???10000: irq_id = 3'd4;
                8'b??100000: irq_id = 3'd5;
                8'b?1000000: irq_id = 3'd6;
                8'b10000000: irq_id = 3'd7;  // IRQ7 lowest priority
                default:     irq_id = 3'd0;
            endcase
        end
    end

endmodule