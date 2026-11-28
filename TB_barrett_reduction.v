module tb_BarretReduction;

reg [15:0] A;
reg [15:0] M;
  reg rst;
  wire [15:0] Barret_Out;

BarretReduction uut (
    .A(A),
    .M(M),
  .Barret_Out(Barret_Out), .rst(rst)
);

  initial begin
    
    rst = 1; # 20;
    
    rst = 0;
  end
  
initial begin

  $fsdbDumpfile("BarretReduction.fsdb");
    $fsdbDumpvars(0, tb_BarretReduction);

    $monitor("Time=%0t | A=%0d | M=%0d | Output=%0d",
              $time, A, M, Barret_Out);

    A = 0;  M = 7;
    #10;

    A = 7;  M = 7;
    #10;

    A = 8976;  M = 86;
    #10;

    A = 62246; M = 49;
    #10;

    A = 4521; M = 56;
    #20;

    A =3654; M = 524;
    #10;

    $finish;

end

endmodule
