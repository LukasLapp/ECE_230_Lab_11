module ripple(
    input clk, reset,
    output [2:0] Q
);

wire q0, q1, q2;
wire q0_n, q1_n, q2_n;

tflip_flop t0(
    .T(1'b1),
    .clk(clk),
    .reset(reset),
    .Q(q0),
    .Q_NOT(q0_n)
    );
    
tflip_flop t1(
    .T(1'b1),
    .clk(q0),
    .reset(reset),
    .Q(q1),
    .Q_NOT(q1_n)
    );
    
tflip_flop t2(
    .T(1'b1),
    .clk(q1),
    .reset(reset),
    .Q(q2),
    .Q_NOT(q2_n)
    );
    
assign Q[0] = q0;
assign Q[1] = q1;
assign Q[2] = q2;

endmodule