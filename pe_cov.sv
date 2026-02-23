class pe_cov;
	pe_trans tx;
	covergroup CG;
		coverpoint tx.valid_in{
			bins START={1'b1};
			bins STOP ={1'b0};
		}
		coverpoint tx.clr{
			bins CLEAR_ACC={1'b1};
			bins DONT_CLR ={1'b0};
		}
		coverpoint tx.compute_en{
			bins COMPUTE_STARTS={1'b1};
			bins STOP_COMPUTE ={1'b0};
		}
		coverpoint {common::complete,tx.valid_out}{
			bins ACCUMALATOR_RESULT = {2'b11};
		}
		coverpoint tx.valid_out{
			bins RESULT = {1'b1};
		}
		coverpoint {tx.ain[common::DATA_WIDTH-1],tx.bin[common::DATA_WIDTH-1]}{
			bins POS_POS = {2'b00};
			bins POS_NEG = {2'b01};
			bins NEG_POS = {2'b10};
			bins NEG_NEG = {2'b11};
		}
		coverpoint tx.innitialize{
			bins INITIAL_ACC1 = {1'b1};
			bins INITIAL_ACC0 = {1'b0};
		}
		coverpoint tx.compute_en{
			bins COMPUTE_STOP = {1'b0};
			bins COMPUTE_START = {1'b1};
		}


	endgroup
	function new();
		CG=new();
	endfunction

	task run();
      	forever begin
		//$display("cov is happened");
			common::mon2cov.get(tx);
			//tx.print("cov");
			CG.sample();
        end
	endtask
endclass
