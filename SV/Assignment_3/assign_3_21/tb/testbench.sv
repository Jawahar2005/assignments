class AB;
	rand int i;
	task xyz(string s);
		fork 
			begin
				#(i);
			end
			begin
				#(20);
				$display("in object of %s, 20ns delay is completed",s);
			end
		join_any
		disable fork;
	endtask
endclass

AB a1 = new();
AB a2 = new();

module test();
	initial begin
		a1.i = 5;
		a2.i = 30;
			fork
				a1.xyz("a1");
				a2.xyz("a2");
			join
	end
endmodule
