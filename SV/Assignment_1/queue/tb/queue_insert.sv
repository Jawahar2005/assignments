module test();
  
  int queue1[$] = {0,2,5,6};
  int queue2[$] = {23,45,345,345,675,345};
  
  
  initial 
    begin
      $display ("The queue 1: %0p", queue1);
      $display ("The queue 2: %0p", queue2);
      
      foreach(queue1[i])
        //.insert(position, value) method
        queue2.insert(i+6, queue1[i]);
  
      $display ("The queue 1: %0p", queue1);
      $display ("The queue 2 (After queue1 insertion in last): %0p", queue2);
      
    
      queue2 = {queue1,queue2};
      
      $display ("The queue 1: %0p", queue1);
      $display ("The queue 2 (After queue1 insertion in front): %0p", queue2);
    end
endmodule
