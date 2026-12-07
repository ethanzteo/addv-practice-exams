`timescale 1ns/1ns

//////////////////////
// DUT
//////////////////////
module half_adder (
    input  logic a,
    input  logic b,
    output logic sum,
    output logic carry
);
    assign sum   = a ^ b;
    assign carry = a & b;
endmodule

module full_adder (
    input  logic a,
    input  logic b,
    input  logic cin,
    output logic sum,
    output logic cout
);
    assign sum  = a ^ b ^ cin;
    assign cout = (a & b) | (a & cin) | (b & cin);
endmodule

// 8-bit ripple-carry adder with a registered output.
// The result of a+b (modulo 256) appears on c after the next rising clock edge.
module ripple_carry_adder_8bit (
    input  logic       clk,
    input  logic [7:0] a,
    input  logic [7:0] b,
    output logic [7:0] c
);

    logic [8:0] carry;
    logic [7:0] sum;

    // No carry-in for bit 0
    assign carry[0] = 1'b0;

    half_adder HA0 (
        .a     (a[0]),
        .b     (b[0]),
        .sum   (sum[0]),
        .carry (carry[1])
    );

    // Bits 1 through 7
    generate
        for (genvar i = 1; i < 8; i++) begin : gen_adders
            full_adder FA (
                .a    (a[i]),
                .b    (b[i]),
                .cin  (carry[i]),
                .sum  (sum[i]),
                .cout (carry[i+1])
            );
        end
    endgenerate

    always_ff @(posedge clk) begin
        c <= sum;
    end

endmodule
