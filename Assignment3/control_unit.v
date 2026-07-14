module control_unit (
    input wire clk,
    input wire rst,
    input wire [15:0] inst,
    output reg [7:0] pc,

    output wire [2:0] read_reg1,
    output wire [2:0] read_reg2,
    output wire [2:0] write_reg,
    output reg write_enable,

    output reg [7:0] immediate,
    output reg sel_2s_comp,
    output reg sel_operand1,

    output reg [2:0] alu_op
);
    assign write_reg = inst[11:9];
    assign read_reg1 = inst[8:6];
    assign read_reg2 = inst[5:3];

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            pc <= 8'b0;
        end else begin
            pc <= pc + 1'b1; // Increments every cycle
        end
    end

    always @(*) begin
        write_enable  = 1'b0;
        immediate     = inst[7:0];
        sel_2s_comp   = 1'b0;
        sel_operand1  = 1'b0; 
        alu_op        = 3'b000;

        case (inst[15:12])
            4'b0000: begin
                write_enable  = 1'b1;
                sel_2s_comp   = 1'b0; 
                sel_operand1  = 1'b0; 
                alu_op        = 3'b000;
            end

            // 4'b0001: SUB (R-type)
            4'b0001: begin
                write_enable  = 1'b1;
                sel_2s_comp   = 1'b1; // Activate 2's Complement for subtraction
                sel_operand1  = 1'b0; 
                alu_op        = 3'b001; // Add REGOUT1 + (-REGOUT2)
            end

            // 4'b1000: Load Immediate (I-type)
            4'b1000: begin
                write_enable  = 1'b1;
                sel_operand1  = 1'b1; // Select Immediate value path for Operand 1
                alu_op        = 3'b010; // Pass immediate through ALU (with OPERAND2 = 0 or similar)
            end

            default: begin
                write_enable  = 1'b0;
                sel_2s_comp   = 1'b0;
                sel_operand1  = 1'b0;
                alu_op        = 3'b100;
            end
        endcase
    end
endmodule