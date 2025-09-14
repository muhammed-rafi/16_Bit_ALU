`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03/14/2025 10:44:24 AM
// Design Name: 
// Module Name: ALU_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module ALU_tb;
    //inputs
    integer i, j;

    // Arrays of test inputs
    reg [15:0] test_A [0:3];
    reg [15:0] test_B [0:3];
    
    reg [15:0] A;
    reg [15:0] B;
    reg[3:0] ALU_Sel;
    
    //Outputs
     wire[15:0] ALU_Out;
     wire CarryOut;
    
    integer i;
    ALU_RTL_16 test_unit(
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .ALU_Out(ALU_Out),
        .CarryOut(CarryOut)
    );

    initial begin
        // Initialize test vectors
        test_A[0] = 16'h000A;  test_B[0] = 16'h0002;  // simple case
        test_A[1] = 16'h00F6;  test_B[1] = 16'h000A;  // normal values
        test_A[2] = 16'hFFFF;  test_B[2] = 16'h0001;  // edge case (max value + 1)
        test_A[3] = 16'h1234;  test_B[3] = 16'h4321;  // random values

        // Loop through all test vectors
        for (i = 0; i < 4; i = i + 1) begin
            A = test_A[i];
            B = test_B[i];

            // For each pair, try all ALU operations
            for (j = 0; j < 16; j = j + 1) begin
                ALU_Sel = j[3:0];
                #10;
            end
        end

        $finish;
    end
    
    initial begin
        $monitor("Time=%0t | A=%h | B=%h | ALU_Sel=%b | ALU_Out=%h | Carry=%b",
                  $time, A, B, ALU_Sel, ALU_Out, CarryOut);
    end
endmodule
    

