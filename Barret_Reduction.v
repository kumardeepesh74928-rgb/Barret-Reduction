module BarretReduction ( A , M,rst, Barret_Out);

input [15:0]A;
input [15:0]M;
input rst;
  output reg [15:0]Barret_Out;

reg [31:0] Z_u;
    reg [31:0] u;
    reg [31:0] q;
    reg [15:0] r;
parameter b = 2;
integer k;

always @(*) begin
  
  if(rst)begin
    
    Barret_Out <= 0;
    u          <= 32'd0;
    q          <= 32'd0;
    r          <= 16'd0;
    k          <= 8;
    
  end
  
  else begin

  if(A == 0 || A == M)
  
  Barret_Out = 0;

    if(A < M) begin
  
  Barret_Out <= A[3:0];
    end

if(A > M) begin
 
   Z_u =  b ** (2 * k);

//if( Z_u  > M) begin

   u =    Z_u / M;

//end

 //else begin
 
  //k = k + 1;

 //end

 q =  (A * u) >> (2 * k);

 
 r = A - (q * M);
end

if (r > M) begin

  Barret_Out  = r - M;

  end

else begin

  Barret_Out = r;

   end

end
  
end
  

 endmodule
