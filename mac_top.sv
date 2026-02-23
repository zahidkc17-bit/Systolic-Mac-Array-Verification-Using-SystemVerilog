`include "mac_4x4.sv"
`include "input_buffer.sv"
`include "mac_controll.sv"
`include "output_buffer.sv"
module mac_top #(parameter DATA_WIDTH,ACC,MUL,NO)(clk,rst,start,done,cout,a,b,valid_out);
	input clk,rst,start,done;
	input signed [DATA_WIDTH-1:0] a[NO][NO];
	input signed [DATA_WIDTH-1:0] b[NO][NO];
	output logic signed [ACC-1:0]cout[NO][NO];
	output valid_out;
	
	wire clr,valid_in,stream,innitialize,compute_en;
	wire reg_done[NO][NO];
	wire signed [DATA_WIDTH-1:0] skew_outa[NO];
	wire signed [DATA_WIDTH-1:0] skew_outb[NO];
	wire signed [DATA_WIDTH-1:0] ain[NO];
	wire signed [DATA_WIDTH-1:0] bin[NO];
	wire signed [ACC-1:0] cin[NO];
	wire [NO-1:0] shift_row;
	
	mac_4x4  #(.DATA_WIDTH(DATA_WIDTH),.NO(NO),.MUL(MUL),.ACC(ACC)) array(.clk(clk),.rst(rst),.clr(clr),.valid_in(valid_in),.ain(ain),.bin(bin),.reg_done(reg_done),.compute_en(compute_en),.cout(cin));

	input_buffer #(.DATA_WIDTH(DATA_WIDTH),.NO(NO),.MUL(MUL),.ACC(ACC)) inputa(.clk(clk),.rst(rst),.a(a),.b(b),.compute_en(compute_en),.aout(ain),.bout(bin),.valid_in(valid_in));

	mac_controll #(.DATA_WIDTH(DATA_WIDTH),.NO(NO),.MUL(MUL),.ACC(ACC)) controll(.clk(clk),.rst(rst),.start(start),.done(done),.valid_in(valid_in),.clr(clr),.compute_en(compute_en),.stream(stream));

	output_buffer #(.DATA_WIDTH(DATA_WIDTH),.NO(NO),.MUL(MUL),.ACC(ACC)) out(.clk(clk),.rst(rst),.stream(stream),.cin(cin),.cout(cout),.valid_out(valid_out),.clr(clr));
endmodule
/*module tb;
	parameter DATA_WIDTH=8;
	parameter NO=4;
	parameter MUL=2*DATA_WIDTH;
	parameter ACC= MUL + $clog2(NO);

	reg clk,rst,start,done;
	reg signed [DATA_WIDTH-1:0] a[NO][NO];
	reg signed [DATA_WIDTH-1:0] b[NO][NO];
	wire signed [ACC-1:0]cout[NO][NO];
	wire valid_out;
	integer i,p;

	
    mac_top #(.DATA_WIDTH(DATA_WIDTH),.NO(NO),.MUL(MUL),.ACC(ACC)) dut(.clk(clk),.rst(rst),.start(start),.done(done),.cout(cout),.a(a),.b(b),.valid_out(valid_out));

	always #5 clk=~clk;
	initial begin
		clk = 0;
		rst = 0;
		start = 0;
		repeat(2)@(posedge clk);
		rst = 1;
		start=1;
		done = 0;
		wait(valid_out);
		done=1;
		start=0;
	end
	initial begin
		for(integer i=0;i<NO;i=i+1) begin
			for(integer p=0;p<NO;p++)begin
				a[i][p] = $random();
				b[i][p] = $random();
			end
		end
	//	$display("a=%p",a);
	//	$display("b=%p",b);
	end
/*	always@(posedge clk)begin
		$strobe("aout = %p ",a);
		$strobe("bout = %p ",b);
	end
	initial begin
		wait(valid_out);
		$display("cout = %p",cout);
		#1000;
		//$display("cout=%p",cout);
		$finish;
	end
endmodule*/
