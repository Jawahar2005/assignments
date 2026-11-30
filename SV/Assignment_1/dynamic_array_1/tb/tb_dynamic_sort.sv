module test();
  int da[];
  int i;
  initial begin
    da = new[10];
    foreach(da[i]) 
      da[i] = $urandom_range(1,100);
    
    $display("The array before sorting %0p", da);
    
    for(int j=0;j<9;j++) begin
      for(int k=j+1;k<10;k++) begin
        if(da[j] > da[k]) begin
          da[j] = da[j]+da[k];
          da[k] = da[j] - da[k];
          da[j] = da[j] - da[k];
        end
      end
    end
    $display ("The array after sorting %0p", da);

  end
endmodule
