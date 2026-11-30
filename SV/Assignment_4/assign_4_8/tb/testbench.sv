class ran_gen;
	rand real arr[];
	
	constraint size_c {arr.size() == 10;}

	constraint arr_c { foreach(arr[i])
				arr[i] inside {[1.356:2.683]}; }

	function void post_randomize();
		$display ("%p", arr);
	endfunction
endclass

ran_gen gnt_h;

module test();
	initial begin
		gnt_h = new();
		assert(gnt_h.randomize());
	end
endmodule
	
