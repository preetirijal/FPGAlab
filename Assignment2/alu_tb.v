`timescale 1ns/1ps

module alu_tb;

reg [7:0] A;
reg [7:0] B;
reg [2:0] sel;
wire [7:0] Y;

// Instantiate ALU
alu uut (
    .A(A),
    .B(B),
    .sel(sel),
    .Y(Y)
);

initial begin

    // Generate waveform
    $dumpfile("alu.vcd");
    $dumpvars(0, alu_tb);

    $display("Time\tSel\tA\t\tB\t\tY");
    $monitor("%0t\t%b\t%b\t%b\t%b",
             $time, sel, A, B, Y);

    A = 8'b00001111;
    B = 8'b00000011;

    sel = 3'b000; #10;   // Add
    sel = 3'b001; #10;   // Sub
    sel = 3'b010; #10;   // AND
    sel = 3'b011; #10;   // OR
    sel = 3'b100; #10;   // XOR
    sel = 3'b101; #10;   // NOT
    sel = 3'b110; #10;   // Left Shift
    sel = 3'b111; #10;   // Right Shift

    $finish;

end

endmodule