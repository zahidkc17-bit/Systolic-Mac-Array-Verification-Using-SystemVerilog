class pe_trans;
	rand bit signed [common::DATA_WIDTH-1:0]ain,bin;
		 bit signed [common:: DATA_WIDTH-1:0]aout,bout;
		 bit signed [common:: ACC-1:0]cout;
	rand bit compute_en,clr,valid_in,innitialize;
		 bit valid_out,reg_done;

	function void print(input string str = "transaction class");
		$display("----------------------%s-----------------",str);
		$display("%t innitialize=%b",$time,innitialize);
		$display("%t ain=%d",$time,ain);
		$display("%t bin=%d",$time,bin);
		$display("%t aout=%d",$time,aout);
		$display("%t bout=%d",$time,bout);
		$display("%t cout=%d",$time,cout);
		$display("%t compute enable=%b",$time,compute_en);
		$display("%t clear=%b",$time,clr);
		$display("%t valid_in=%b",$time,valid_in);
		$display("%t valid_out=%b",$time,valid_out);
		$display("%t count = %d",$time,common::count);
		$display("%t reg done = %d",$time,reg_done);
	endfunction

endclass
