`timescale 1ns/1ps

module fft8_tb;

   

    reg signed [15:0] x0;
    reg signed [15:0] x1;
    reg signed [15:0] x2;
    reg signed [15:0] x3;
    reg signed [15:0] x4;
    reg signed [15:0] x5;
    reg signed [15:0] x6;
    reg signed [15:0] x7;


    

    wire signed [31:0] X0;
    wire signed [31:0] X1;
    wire signed [31:0] X2;
    wire signed [31:0] X3;
    wire signed [31:0] X4;
    wire signed [31:0] X5;
    wire signed [31:0] X6;
    wire signed [31:0] X7;




    fft8 uut (
        .x0(x0),
        .x1(x1),
        .x2(x2),
        .x3(x3),
        .x4(x4),
        .x5(x5),
        .x6(x6),
        .x7(x7),

        .X0(X0),
        .X1(X1),
        .X2(X2),
        .X3(X3),
        .X4(X4),
        .X5(X5),
        .X6(X6),
        .X7(X7)
    );



    initial begin

        
        $dumpfile("fft8.vcd");
        $dumpvars(0, fft8_tb);


       

        x0 = 16'sd1;
        x1 = 16'sd2;
        x2 = 16'sd3;
        x3 = 16'sd4;
        x4 = 16'sd5;
        x5 = 16'sd6;
        x6 = 16'sd7;
        x7 = 16'sd8;

        #10;

        $display("==============================================");
        $display("             8-POINT DIT FFT");
        $display("==============================================");

        $display("Input:");
        $display("x0 = %d", x0);
        $display("x1 = %d", x1);
        $display("x2 = %d", x2);
        $display("x3 = %d", x3);
        $display("x4 = %d", x4);
        $display("x5 = %d", x5);
        $display("x6 = %d", x6);
        $display("x7 = %d", x7);

        $display("");
        $display("FFT Output:");

        $display("X0 = %d", X0);
        $display("X1 = %d", X1);
        $display("X2 = %d", X2);
        $display("X3 = %d", X3);
        $display("X4 = %d", X4);
        $display("X5 = %d", X5);
        $display("X6 = %d", X6);
        $display("X7 = %d", X7);

        $display("==============================================");


        

        #10;

        x0 = 16'sd1;
        x1 = 16'sd0;
        x2 = 16'sd0;
        x3 = 16'sd0;
        x4 = 16'sd0;
        x5 = 16'sd0;
        x6 = 16'sd0;
        x7 = 16'sd0;

        #10;

        $display("");
        $display("Test 2: Impulse Input");
        $display("X0 = %d", X0);
        $display("X1 = %d", X1);
        $display("X2 = %d", X2);
        $display("X3 = %d", X3);
        $display("X4 = %d", X4);
        $display("X5 = %d", X5);
        $display("X6 = %d", X6);
        $display("X7 = %d", X7);


        #10;

        $finish;

    end

endmodule