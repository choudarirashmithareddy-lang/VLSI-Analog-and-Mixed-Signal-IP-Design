
\m4_TLV_version 1d: tl-x.org

\SV
   m5_makerchip_module

\TLV
   // Assignment 2
   // Student ID: 10449
   // Operation: Y = (A+B+C)*D
   // Pipeline depth: 3 stages
   // Valid condition: Every cycle

   $reset = *reset;

   |pipe

      // INPUT STAGE
      @0
         $valid_in = 1'b1;

         $A[7:0] = 8'd10;
         $B[7:0] = 8'd4;
         $C[7:0] = 8'd49;
         $D[7:0] = 8'd18;

      // STAGE 1: ADDITION
      @1
         $valid_s1 = $valid_in;

         $sum[7:0] = $A + $B + $C;

      // STAGE 2: MULTIPLICATION
      @2
         $valid_s2 = $valid_s1;

         $product[15:0] = $sum * $D;

      // STAGE 3: OUTPUT
      @3
         $valid_out = $valid_s2;

         $Y[15:0] = $product;

\SV
   endmodule
