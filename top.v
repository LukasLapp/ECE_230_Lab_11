module top(
    input btnC, btnU,
    output [6:0] led
);

wire[2:0] ripple_out;

ripple rc(
    .clk(btnC),
    .reset(btnU),
    .Q(ripple_out)
    );
    
assign led[0] = ripple_out[0];
assign led[1] = ripple_out[1];
assign led[2] = ripple_out[2];

wire[2:0] mod_count;
wire mod_out;

mod_counter mc(
    .clk(btnC),
    .reset(btnU),
    .count_leds(mod_count),
    .led_out(mod_out)
);

assign led[3] = mod_count[0];
assign led[4] = mod_count[1];
assign led[5] = mod_count[2];
assign led[6] = mod_out;

endmodule