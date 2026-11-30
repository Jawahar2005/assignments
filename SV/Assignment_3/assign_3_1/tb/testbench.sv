// Code your testbench here
// or browse Examples
class base;
  static int i;
  
  static function static get();
    int a;
    a++;
    i++;
    $display("a - %d",a);
    $display("i - %d",i);
  endfunction
endclass

base b1,b2;

module test();
  initial
    begin
      b1.get();
      b1.get();
      b2.get();
    end
endmodule
