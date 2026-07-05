`timescale 1ns/1ps

module t_ff_tb;

reg clk;
reg t;
wire q;
wire q_b;

// DUT Instantiation
t_ff uut (
    .clk(clk),
    .t(t),
    .q(q),
    .q_b(q_b)
);

// Clock Generation
initial begin
    clk = 0;
    forever #10 clk = ~clk;
end

// Stimulus
initial begin
    t = 0;          // Hold
    #20;

    t = 1;
    #20;
  
    t = 0;          // Hold
    #20;

    t = 1;
    #20;

    t = 0;
    #60;   // Keep T high for three clock edges

    t = 1;
    #20;

$finish;

    $finish;
end

// Waveform Generation
initial begin
    $dumpfile("t_ff.vcd");
    $dumpvars(0, t_ff_tb);

    $monitor("Time=%0t clk=%b t=%b q=%b q_b=%b",
              $time, clk, t, q, q_b);
end

endmodule