`timescale 1ns / 1ps

module control_unit_tb;
    reg clk;
    reg rst;
    reg [15:0] inst;
    wire [7:0] pc;
    wire [2:0] read_reg1;
    wire [2:0] read_reg2;
    wire [2:0] write_reg;
    wire write_enable;
    wire [7:0] immediate;
    wire sel_2s_comp;
    wire sel_operand1;
    wire [2:0] alu_op;

    // Instantiate Unit Under Test (UUT)
    control_unit uut (
        .clk(clk),
        .rst(rst),
        .inst(inst),
        .pc(pc),
        .read_reg1(read_reg1),
        .read_reg2(read_reg2),
        .write_reg(write_reg),
        .write_enable(write_enable),
        .immediate(immediate),
        .sel_2s_comp(sel_2s_comp),
        .sel_operand1(sel_operand1),
        .alu_op(alu_op)
    );

    // Clock Generation
    always #10 clk = ~clk;

    initial begin

        $dumpfile("control_unit_tb.vcd");
        $dumpvars(0, control_unit_tb);

        clk = 0;
        rst = 1;
        inst = 16'b0;

        #25;
        rst = 0; // Release system reset

        // Test Case 1: ADD Instruction (R3 = R1 + R2)
        // Format: Opcode=0000, Dest=011, Src1=001, Src2=010
        inst = 16'b0000_011_001_010_000;
        #20;

        // Test Case 2: SUB Instruction (R4 = R1 - R2)
        // Format: Opcode=0001, Dest=100, Src1=001, Src2=010
        inst = 16'b0001_100_001_010_000;
        #20;

        // Test Case 3: Load Immediate Instruction (R1 = 8'h05)
        // Format: Opcode=1000, Dest=001, Imm=00000101
        inst = 16'b1000_001_00000101;
        #20;

        $finish;
    end
endmodule