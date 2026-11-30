class AB;
	int i;
	pure virtual function void disp();
endclass

class BC extends AB;
	int j;
	function void disp(int z);
		j=z;
		$display ("%0d",j);
	endfunction
endclass

class CD extends AB;
	int k;
	function void display(int z);
		k=z;
		$display("%0d",k);
	endfunction
endclass

AB a_h = new();
BC b_h = new();
CD c_h = new();

module test();
	initial begin
		a_h.disp();
		b_h.disp(2);
		c_h.display(3);
	end
endmodule
