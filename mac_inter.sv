interface mac_inter(input reg clk,rst);
		logic signed [mac_com::DATA_WIDTH-1:0] a[mac_com::NO][mac_com::NO];
		logic signed [mac_com::DATA_WIDTH-1:0] b[mac_com::NO][mac_com::NO];
		logic start,done;
		logic signed [mac_com::ACC-1:0] cout[mac_com::NO][mac_com::NO];
		logic valid_out;
		clocking bfm_cb@(posedge clk);
			default input#0 output#0;
			input cout,valid_out;
			output a,b,start,done;
		endclocking
		clocking mon_cb@(posedge clk);
			default input#0;
			input cout,valid_out;
			input a,b,start,done;
		endclocking
endinterface
