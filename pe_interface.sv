interface pe_interface(input reg clk,rst);
	 bit signed [common::DATA_WIDTH-1:0]ain,bin;
	 bit signed [common:: DATA_WIDTH-1:0]aout,bout;
	 bit signed [common:: ACC-1:0]cout;
	 bit compute_en,clr,valid_in,innitialize;
	 bit valid_out,reg_done;

	clocking bfm_cb@(posedge clk);
	 	default input#0 output#0;
		input aout,bout,valid_out,cout,reg_done;
		output ain,bin,compute_en,clr,valid_in,innitialize;
	 endclocking
	 clocking mon_cb@(posedge clk);
	 	default input#0 ;
		input aout,bout,valid_out,cout,bin,compute_en,clr,valid_in,reg_done,innitialize;
		input ain;
	 endclocking
endinterface
