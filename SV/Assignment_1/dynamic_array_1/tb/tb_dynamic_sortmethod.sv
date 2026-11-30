module test();
  int da[];
  int i;
  initial begin
    da = new[10];
    foreach(da[i]) 
      da[i] = $urandom_range(1,100);
    
    $display("The array before sorting %0p", da);
    
	da.sort();
    $display ("The array after sorting %0p", da);

  end
endmodule
