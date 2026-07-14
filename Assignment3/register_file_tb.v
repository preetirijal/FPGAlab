`timescale 1ns / 1ps

module register_file_tb;
    reg clk;
    reg rst;
    reg [2:0] read_reg1;
    reg [2:0] read_reg2;
    reg [2:0] write_reg;
    reg [7:0] write_data;
    reg write_enable;
    wire [7:0] reg_out1;
    wire [7:0] reg_out2;

    // Instantiate Unit Under Test (UUT)
    register_file uut (
        .clk(clk),
        .rst(rst),
        .read_reg1(read_reg1),
        .read_reg2(read_reg2),
        .write_reg(write_reg),
        .write_data(write_data),
        .write_enable(write_enable),
        .reg_out1(reg_out1),
        .reg_out2(reg_out2)
    );

    // Clock generation (50MHz)
    always #10 clk = ~clk;

    initial begin
        clk = 0;
        rst = 1;
        write_enable = 0;
        read_reg1 = 0;
        read_reg2 = 0;
        write_reg = 0;
        write_data = 0;

        #25;
        rst = 0; // Release reset

        $dumpfile("register_file_tb.vcd");
        $dumpvars(0, register_file_tb);

        // Write 8'hA5 into Register 1 (R1)
        @(posedge clk);
        write_reg = 3'b001;
        write_data = 8'hA5;
        write_enable = 1;

        // Write 8'h5A into Register 2 (R2)
        @(posedge clk);
        write_reg = 3'b010;
        write_data = 8'h5A;
        write_enable = 1;

        // Disable writing and read back both registers simultaneously
        @(posedge clk);
        write_enable = 0;
        read_reg1 = 3'b001; // Should output 8'hA5 on reg_out1
        read_reg2 = 3'b010; // Should output 8'h5A on reg_out2

        #40;
        $finish;
    end
endmodule