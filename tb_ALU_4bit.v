`timescale 1ns/1ps

module tb_ALU_4bit;

    reg  [3:0] A, B;
    reg  [2:0] Op;
    wire [3:0] Res;
    wire Co, Overflow, Zero;

    integer test_no;
    integer errors;

    ALU_4bit DUT (
        .A(A), .B(B), .Op(Op),
        .Res(Res), .Co(Co), .Overflow(Overflow), .Zero(Zero)
    );

    // EDA Playground EPWave waveform dump
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_ALU_4bit);
    end

    task check;
        input [3:0] expected_res;
        input expected_co, expected_ov, expected_zero;
        begin
            #1;
            if (Res !== expected_res ||
                Co !== expected_co ||
                Overflow !== expected_ov ||
                Zero !== expected_zero) begin
                errors = errors + 1;
                $display("FAIL Op=%b A=%b B=%b | got Res=%b Co=%b Ov=%b Z=%b",
                         Op, A, B, Res, Co, Overflow, Zero);
                $display("     expected Res=%b Co=%b Ov=%b Z=%b",
                         expected_res, expected_co, expected_ov, expected_zero);
            end else begin
                $display("PASS Op=%b A=%b B=%b -> Res=%b Co=%b Ov=%b Z=%b",
                         Op, A, B, Res, Co, Overflow, Zero);
            end
            #9;
        end
    endtask

    initial begin
        errors = 0;
        test_no = 0;
        A = 0; B = 0; Op = 0;
        #10;

        // 000 Addition: 4 + 12 = 16 -> 0, carry 1
        A=4'b0100; B=4'b1100; Op=3'b000;
        check(4'b0000, 1'b1, 1'b0, 1'b1);

        // 001 Subtraction: 12 - 4 = 8, no borrow
        A=4'b1100; B=4'b0100; Op=3'b001;
        check(4'b1000, 1'b1, 1'b0, 1'b0);

        // 010 AND: 0100 & 1100 = 0100
        A=4'b0100; B=4'b1100; Op=3'b010;
        check(4'b0100, 1'b0, 1'b0, 1'b0);

        // 011 OR: 0100 | 1100 = 1100
        A=4'b0100; B=4'b1100; Op=3'b011;
        check(4'b1100, 1'b0, 1'b0, 1'b0);

        // 100 XOR: 0100 ^ 1100 = 1000
        A=4'b0100; B=4'b1100; Op=3'b100;
        check(4'b1000, 1'b0, 1'b0, 1'b0);

        // 101 NOT A: ~0100 = 1011 (4-bit)
        A=4'b0100; B=4'b0000; Op=3'b101;
        check(4'b1011, 1'b0, 1'b0, 1'b0);

        // 110 Left shift: 1001 << 1 = 0010, carry=A[3]
        A=4'b1001; B=4'b0000; Op=3'b110;
        check(4'b0010, 1'b1, 1'b0, 1'b0);

        // 111 Right shift: 1001 >> 1 = 0100, carry=A[0]
        A=4'b1001; B=4'b0000; Op=3'b111;
        check(4'b0100, 1'b1, 1'b0, 1'b0);

        // Extra signed overflow checks for 4-bit arithmetic
        // 7 + 1 = 8 (signed overflow)
        A=4'b0111; B=4'b0001; Op=3'b000;
        check(4'b1000, 1'b0, 1'b1, 1'b0);

        // 7 - (-1) represented as 0111 - 1111 = 1000, overflow
        A=4'b0111; B=4'b1111; Op=3'b001;
        check(4'b1000, 1'b0, 1'b1, 1'b0);

        #10;
        $display("------------------------------------");
        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TESTS FAILED: %0d errors", errors);
        $display("------------------------------------");
        $finish;
    end
endmodule
