module mod_counter(
    input clk, reset,
    output [2:0] count_leds,
    output led_out
    );
    
    wire[2:0] Q, D, sum, Cout;
    wire cmp;
    
    assign cmp = sum[2] & sum[1] & ~sum[0];
    
    wire Cin0 = 0;
    
    full_adder fa0(
    .A(Q[0]),
    .B(1'b1),
    .Cin(Cin0),
    .Y(sum[0]),
    .Cout(Cout[0])
    );
    
    full_adder fa1(
    .A(Q[1]),
    .B(1'b0),
    .Cin(Cout[0]),
    .Y(sum[1]),
    .Cout(Cout[1])
    );
    
    full_adder fa2(
    .A(Q[2]),
    .B(1'b0),
    .Cin(Cout[1]),
    .Y(sum[2]),
    .Cout(Cout[2])
    );
    
    assign D[0] = cmp ? 1'b0 : sum[0];
    assign D[1] = cmp ? 1'b0 : sum[1];
    assign D[2] = cmp ? 1'b0 : sum[2];
    
    dflip_flop dff0(
    .D(D[0]),
    .clk(clk),
    .reset(reset),
    .Q(Q[0]),
    .Q_NOT()
    );
    
    dflip_flop dff1(
    .D(D[1]),
    .clk(clk),
    .reset(reset),
    .Q(Q[1]),
    .Q_NOT()
    );
    
    dflip_flop dff2(
    .D(D[2]),
    .clk(clk),
    .reset(reset),
    .Q(Q[2]),
    .Q_NOT()
    );
    
    wire led_next;
    assign led_next = led_out ^ cmp;
    dflip_flop dff3(
    .D(led_next),
    .clk(clk),
    .reset(reset),
    .Q(led_out),
    .Q_NOT()
    );
    
    assign count_leds = Q;
    
endmodule
