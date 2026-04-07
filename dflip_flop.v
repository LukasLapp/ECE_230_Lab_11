module dflip_flop(
    input D, clk, reset,
    output reg Q,
    output Q_NOT
    );
    
    initial begin
        Q <= 0;
    end
    
    always @(posedge clk or posedge reset) begin
        if (reset) begin
            Q <= 1'b0;
        end else begin
            Q <= D;
        end
    end
    
    assign Q_NOT = ~Q;
    
endmodule