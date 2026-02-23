module pe_tb;
	pe_env env;
	reg clk,rst;
	pe_interface pif(clk,rst);
	pe_top #(.DATA_WIDTH(common::DATA_WIDTH),.NO(common::NO),.MUL(common::MUL),.ACC(common::ACC)) dut(.clk(pif.clk),.rst(pif.rst),.compute_en(pif.compute_en),.clr(pif.clr),.ain(pif.ain),.bin(pif.bin),.aout(pif.aout),.bout(pif.bout),.cout(pif.cout),.valid_in(pif.valid_in),.valid_out(pif.valid_out),.reg_done(pif.reg_done),.innitialize(pif.innitialize));

	pe_assert assertion(.clk(pif.clk),.rst(pif.rst),.compute_en(pif.compute_en),.clr(pif.clr),.ain(pif.ain),.bin(pif.bin),.aout(pif.aout),.bout(pif.bout),.cout(pif.cout),.valid_in(pif.valid_in),.valid_out(pif.valid_out),.reg_done(pif.reg_done),.innitialize(pif.innitialize),.complete(common::count1));
	always #5 clk=~clk;
	always@(posedge clk)begin
		if(!rst) common::count1=0;
		else begin
			if(pif.valid_out!=1'b1) common::count1=common::count1+1;
		end
		if(common::count1== ((common::NO+3)-1)) common::complete <= 1'b1;
	end

	initial begin
		clk = 0;
		rst = 0;
		repeat(2)@(posedge clk);
		rst = 1;
		env = new();
		env.run();
	end
	initial begin
		#1000;
		$display("pass count = %d   miss count = %d",common::pass_count,common::miss_count);
		$finish;
	end
	initial begin
		$dumpfile("pe_tb.vcd");
		$dumpvars;
	end
endmodule
