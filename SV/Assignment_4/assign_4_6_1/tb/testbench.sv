class pattern;
	rand int seq_arr[];
	
	constraint size_c{seq_arr.size() == 9;}
	constraint seq_c{ foreach(seq_arr[i])
				if (i%4 == 1) seq_arr[i] == i+1;
				else if (i%4 == 2) seq_arr[i] == i-1;
				else seq_arr[i] == i; }
endclass

pattern pat_h;

module test();
	initial begin
		pat_h = new();
		assert(pat_h.randomize());
		$display ("%p", pat_h.seq_arr);
	end
endmodule
