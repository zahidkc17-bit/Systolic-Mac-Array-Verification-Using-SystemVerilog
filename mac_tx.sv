class mac_tx;
	rand logic signed [mac_com::DATA_WIDTH-1:0] a[mac_com::NO][mac_com::NO];
	rand logic signed [mac_com::DATA_WIDTH-1:0] b[mac_com::NO][mac_com::NO];
	rand logic start,done;
		 logic signed [mac_com::ACC-1:0] cout[mac_com::NO][mac_com::NO];
		 logic valid_out;

	function void print(input string str="transaction_class");
		$display("--------------%S-------------------",str);
		$display("start==%b",start);
		$display("a==%p",a);
		$display("b==%p",b);
		$display("valid_out==%b",valid_out);
		$display("cout==%p",cout);
		$display("done==%b",done);
	endfunction
endclass
