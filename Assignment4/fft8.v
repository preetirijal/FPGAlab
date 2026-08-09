`timescale 1ns/1ps

module fft8 (
    input signed [15:0] x0,
    input signed [15:0] x1,
    input signed [15:0] x2,
    input signed [15:0] x3,
    input signed [15:0] x4,
    input signed [15:0] x5,
    input signed [15:0] x6,
    input signed [15:0] x7,

    output reg signed [31:0] X0,
    output reg signed [31:0] X1,
    output reg signed [31:0] X2,
    output reg signed [31:0] X3,
    output reg signed [31:0] X4,
    output reg signed [31:0] X5,
    output reg signed [31:0] X6,
    output reg signed [31:0] X7
);

    // Input array
    reg signed [31:0] x [0:7];

    // FFT stages
    reg signed [31:0] stage1 [0:7];
    reg signed [31:0] stage2 [0:7];
    reg signed [31:0] stage3 [0:7];


    always @(*) begin

        // ================================================
        // Input Assignment
        // ================================================

        x[0] = x0;
        x[1] = x1;
        x[2] = x2;
        x[3] = x3;
        x[4] = x4;
        x[5] = x5;
        x[6] = x6;
        x[7] = x7;


        // ================================================
        // STAGE 1
        // 2-point butterflies
        // ================================================

        stage1[0] = x[0] + x[4];
        stage1[1] = x[0] - x[4];

        stage1[2] = x[2] + x[6];
        stage1[3] = x[2] - x[6];

        stage1[4] = x[1] + x[5];
        stage1[5] = x[1] - x[5];

        stage1[6] = x[3] + x[7];
        stage1[7] = x[3] - x[7];


        // ================================================
        // STAGE 2
        // 4-point butterflies
        // ================================================

        stage2[0] = stage1[0] + stage1[2];
        stage2[2] = stage1[0] - stage1[2];

        stage2[1] = stage1[1] + stage1[3];
        stage2[3] = stage1[1] - stage1[3];

        stage2[4] = stage1[4] + stage1[6];
        stage2[6] = stage1[4] - stage1[6];

        stage2[5] = stage1[5] + stage1[7];
        stage2[7] = stage1[5] - stage1[7];


        // ================================================
        // STAGE 3
        // 8-point butterflies
        // ================================================

        stage3[0] = stage2[0] + stage2[4];
        stage3[4] = stage2[0] - stage2[4];

        stage3[1] = stage2[1] + stage2[5];
        stage3[5] = stage2[1] - stage2[5];

        stage3[2] = stage2[2] + stage2[6];
        stage3[6] = stage2[2] - stage2[6];

        stage3[3] = stage2[3] + stage2[7];
        stage3[7] = stage2[3] - stage2[7];


        // ================================================
        // Output Assignment
        // ================================================

        X0 = stage3[0];
        X1 = stage3[1];
        X2 = stage3[2];
        X3 = stage3[3];

        X4 = stage3[4];
        X5 = stage3[5];
        X6 = stage3[6];
        X7 = stage3[7];

    end

endmodule