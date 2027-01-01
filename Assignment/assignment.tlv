\m5_TLV_version 1d: tl-x.org
\m5

   //use(m5-1.0)

\SV
   m5_makerchip_module

\TLV
   |calc
      // Student ID: 24EG104C35
      // A=10, B=4, C=35, D=13
      // Y = (A+B)*C+D

      @0
         // Input initialization
         $reset = *reset;

         $A[7:0] = 8'd10;
         $B[7:0] = 8'd4;
         $C[7:0] = 8'd35;
         $D[7:0] = 8'd13;

         // Valid-control condition
         $valid_in = !$reset;

      @1
         // Stage 1: Addition
         $Y1[8:0] = $A + $B;
         $valid_s1 = $valid_in;

      @2
         // Stage 2: Multiplication
         $Y2[16:0] = $Y1 * $C;

         // Forward operand D
         $D_2[7:0] = $D;
         $valid_s2 = $valid_s1;

      @3
         // Stage 3: Final addition
         $Y_out[16:0] = $Y2 + $D_2;
         $valid_out = $valid_s2;

         // Functional verification
         *passed = $valid_out && ($Y_out == 17'd503);
         *failed = $valid_out && ($Y_out != 17'd503);

\SV
   endmodule
