`timescale 1ns / 1ps

module instruction_memory_tb;
    reg [7:0] addr;
    wire [15:0] inst;

    // Instantiate Unit Under Test (UUT)
    instruction_memory uut (
        .addr(addr),
        .inst(inst)
    );

    initial begin

        $dumpfile("instruction_memory_tb.vcd");
        $dumpvars(0, instruction_memory_tb);

        addr = 8'd0; #20;
        addr = 8'd1; #20; 
        addr = 8'd2; #20; 
        addr = 8'd3; #20; 
        addr = 8'd4; #20; 
        
        $finish;
    end
endmodule