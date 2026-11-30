class pattern;
	rand int arr[];

	constraint size_c{ arr.size() == 5;}
	
	constraint arr_c{ foreach(arr[i])
				arr[i] == fact(i);}

	function int fact(input int i);
		int f=1;
		for(int j=1;j<i*2 +2;j++) 
			f*=j;
		return f;
	endfunction

	function void post_randomize();
		$display ("%p" , arr);
	endfunction
endclass

pattern ptn_h;

module test();
	initial begin
		ptn_h = new();
		assert(ptn_h.randomize());
	end
endmodule

