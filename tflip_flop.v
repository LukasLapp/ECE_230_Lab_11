module tflip_flop(
    input T, clk, reset,
    output Q, Q_NOT
    );
    
    wire D;
    
    assign D = T ^ Q;
    
    dflip_flop dff(
        .D(D),
        .clk(clk),
        .reset(reset),
        .Q(Q),
        .Q_NOT(Q_NOT)
        );
    
endmodule