module mac_controll #(parameter DATA_WIDTH,NO,MUL,ACC)(clk,rst,start,done,valid_in,clr,compute_en,stream);
	input clk,rst,start,done;
	output logic valid_in,compute_en,clr,stream;

	typedef enum logic[1:0]{IDLE,LOAD,COMPUTE} state_t;
	logic [5:0]global_count,count,load_cnt,shift_cnt;

	state_t state,next_state;
	always_ff @(posedge clk)begin
		if(!rst)begin
			//next_state <= 00;
			global_count <=0;
			load_cnt <=0;
			shift_cnt<=0;
			count <= 0;
		end
		else begin	
			state <= next_state;
			global_count <=global_count+1;
			case(state)
				LOAD:begin
					shift_cnt<=0;
					load_cnt <= (load_cnt==NO-1)?0:load_cnt+1;
				end
				COMPUTE: begin 
					count <= (count==3*NO+1)?0:count+1;
					shift_cnt<= (shift_cnt==NO)?0:shift_cnt+1;;
				end
			endcase
		end
	end
	always_comb begin
		case(state)
			IDLE:if(start) next_state=LOAD;
			LOAD:if(load_cnt==NO-1) next_state=COMPUTE;
			COMPUTE:begin
				if(count==3*NO+1) begin
					if(done) next_state=IDLE;
				end
			end
			default:next_state=IDLE;
		endcase
	end
	always_comb begin
		case(state)
			IDLE:begin
				valid_in = 0;
				compute_en =0;
				clr=1;
				stream=0;
			end
			LOAD:begin
				clr=0;
				valid_in = 1;
				compute_en = 0;
				stream=0;
			end
			COMPUTE:begin
				valid_in = 1;
				compute_en =1;
				clr = 0;
				if(shift_cnt==NO) stream=1;
			end
		endcase	
	end
endmodule
