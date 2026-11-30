`timescale 1ns/1ps

module ALU_4bit (
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire [2:0] Op,
    output reg  [3:0] Res,
    output reg        Co,
    output reg        Overflow,
    output reg        Zero
);

    reg [4:0] temp;

    always @(*) begin
        Res      = 4'b0000;
        Co       = 1'b0;
        Overflow = 1'b0;
        temp     = 5'b00000;

        case (Op)
            3'b000: begin // Addition
                temp = {1'b0, A} + {1'b0, B};
                Res = temp[3:0];
                Co  = temp[4];
                Overflow = (~(A[3] ^ B[3])) & (Res[3] ^ A[3]);
            end

            3'b001: begin // Subtraction
                Res = A - B;
                Co  = (A >= B); // 1 when no borrow
                Overflow = (A[3] ^ B[3]) & (Res[3] ^ A[3]);
            end

            3'b010: Res = A & B;
            3'b011: Res = A | B;
            3'b100: Res = A ^ B;
            3'b101: Res = ~A;

            3'b110: begin // Left shift
                Res = A << 1;
                Co  = A[3];
            end

            3'b111: begin // Right shift
                Res = A >> 1;
                Co  = A[0];
            end

            default: begin
                Res      = 4'b0000;
                Co       = 1'b0;
                Overflow = 1'b0;
            end
        endcase

        Zero = (Res == 4'b0000);
    end
endmodule
