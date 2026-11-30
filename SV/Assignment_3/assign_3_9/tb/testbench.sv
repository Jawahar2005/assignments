// Code your testbench here
// or browse Examples
class base;
  int i;
  
  function static get();
    int a;
    a++;
 
    $display("a - %d",a);
 
  endfunction
endclass

base b1,b2;

module test();
  initial
    begin
      b1 = new();
      b2 = new();
      b1.get();
      b1.get();
      b2.get();
    end
endmodule
