class pattern;
	rand int arr[];
	
	constraint size_c {arr.size() == 10;}
	constraint pattern_c {foreach(arr[i])
				if(i%2 == 0) arr[i] == 0;
				else arr[i] == i/2 +1;}
	
	function void post_randomize();
		$display ("%p", arr);
	endfunction
endclass

pattern ptn_h;

module test();
	initial begin
		ptn_h =new();
		assert(ptn_h.randomize());
	end
endmodule
