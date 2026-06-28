`timescale 1ns/1ps

module mux_tb;

parameter N = 8;

reg  [N-1:0] a;
reg  [N-1:0] b;
reg          sel;
wire [N-1:0] y;


mux #(N) uut (
    .a(a),
    .b(b),
    .sel(sel),
    .y(y)
);

initial begin

    
    $dumpfile("waveform.vcd");
    $dumpvars(0, mux_tb);

    $display("Time\tSel\tA\t\tB\t\tY");
    $monitor("%0t\t%b\t%b\t%b\t%b",
             $time, sel, a, b, y);

    
    a   = 8'b10101010;
    b   = 8'b01010101;
    sel = 0;

    #10;

    
    sel = 1;

    #10;


    a = 8'b11110000;
    b = 8'b00001111;

    #10;

    
    sel = 0;

    #10;

    $finish;

end

endmodule