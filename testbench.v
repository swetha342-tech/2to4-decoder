module decoder_2to4_tb;
  reg a0,a1;
  wire y0,y1,y2,y3;
  decoder_2to4 dut ( .a0(a0), .a1(a1), .y0(y0), .y1(y1), .y2(y2), .y3(y3));
  initial begin 
    $dumpfile("waveform.vcd");
    $dumpvars(0,decoder_2to4_tb);
    $monitor("time=%0t | a0 =%b a1 =%b | y0 =%b y1=%b y2=%b y3=%b", $time,a0,a1,y0,y1,y2,y3);
    a0=0; a1=0; #10;
    a0=0; a1=1; #10;
    a0=1; a1=0; #10;
    a0=1; a1=1; #10;
    $finish;
  end 
endmodule
  
