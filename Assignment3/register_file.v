module register_file (
    input wire clk,
    input wire rst,
    input wire [2:0] read_reg1,
    input wire [2:0] read_reg2,
    input wire [2:0] write_reg,
    
    input wire [7:0] write_data,
    input wire write_enable,
    output wire [7:0] reg_out1,
    output wire [7:0] reg_out2
);
    reg [7:0] registers [7:0];
    integer i;

    assign reg_out1 = registers[read_reg1];
    assign reg_out2 = registers[read_reg2];

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            for (i = 0; i < 8; i = i + 1) begin
                registers[i] <= 8'b0;
            end
        end else if (write_enable) begin
            registers[write_reg] <= write_data;
        end
    end
endmodule