class common;
	parameter DATA_WIDTH=8;
	parameter NO=4;
	parameter MUL=2*DATA_WIDTH;
	parameter ACC= MUL + $clog2(NO);
	static string testname = "full_calculation";
	static integer count,count1,count2,pass_count,miss_count;
	static integer complete;	
	static mailbox gen2bfm = new();
	static mailbox mon2cov = new();
	static mailbox mon2sbd = new();
endclass
