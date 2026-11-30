module top;
  int num1;
  int num2;
  initial
    begin
      num1 = int'(10.0 - 1.8); //Round off
      num2 = int'(5/3); // decimal point truncated
      $display (" num1 = %0d" , num1);
      $display (" num2 = %0d" , num2);
    end
endmodule
