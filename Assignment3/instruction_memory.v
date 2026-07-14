module instruction_memory (
    input wire [7:0] addr,
    output wire [15:0] inst
);
    reg [15:0] rom [255:0];

    // Initialize ROM with a test program
    initial begin
        // Format: [Opcode(4-bit)] [DestReg(3-bit)] [SrcReg1(3-bit)] [SrcReg2(3-bit)] [Padding(3-bit)]
        // Or for Immediate: [Opcode(4-bit)] [DestReg(3-bit)] [Immediate(8-bit)]
        
        // Let's assume Opcode 4'b1000 is "Load Immediate" (reg[Dest] = Immediate)
        rom[0] = 16'b1000_001_00000101; // R1 = 5 (Immediate)
        rom[1] = 16'b1000_010_00000011; // R2 = 3 (Immediate)
        
        // Let's assume Opcode 4'b0000 is "ADD" (R3 = R1 + R2)
        rom[2] = 16'b0000_011_001_010_000; // R3 = R1 + R2
        
        // Let's assume Opcode 4'b0001 is "SUB" (R4 = R1 - R2)
        rom[3] = 16'b0001_100_001_010_000; // R4 = R1 - R2
        
        // Fill the rest with NOPs
        for (integer i = 4; i < 256; i = i + 1) begin
            rom[i] = 16'b0;
        end
    end

    assign inst = rom[addr];
endmodule