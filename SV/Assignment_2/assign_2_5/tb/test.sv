module test();

    int d, result;
    int a = 2, b = 3;

    task automatic mult (input int a, input int b, output int c);
        #5;
        c = (a * b) + 2;
        a++;
        $display("-------------------------------Inside Function-------------------------------");
      $display("@time t = %0d: a = %0d and b = %0d and c = %0d", $time, a, b, c); // 3 3 8 and 3 4 10
    endtask

    initial
        fork
            begin
                #1;
                mult(2, 3, d);
                $display("-------------------------------Begin block1-------------------------------");
              $display("@time t = %0d: a = %0d and b = %0d and d = %0d", $time, a, b, d); // 2 3 8
            end
            begin
                #2;
                mult(2, 4, d);
                $display("-------------------------------Begin block2-------------------------------");
              $display("@time t = %0d: a = %0d and b = %0d and d = %0d", $time, a, b, d); // 2 3 10
            end
        join

endmodule
