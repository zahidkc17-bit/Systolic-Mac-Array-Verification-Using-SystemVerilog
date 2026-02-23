class mac_cov;
	mac_tx tx;
	covergroup CG;
		coverpoint tx.a[0][0]{
			bins ZERO={0};
			bins MAX_POS={mac_com::max_pos};
			bins MAX_NEG={mac_com::max_neg};
		}
		coverpoint tx.b[0][0]{
			bins ZERO={0};
			bins MAX_POS={mac_com::max_pos};
			bins MAX_NEG={mac_com::max_neg};
		}
		coverpoint tx.start{
			bins START = {1'b1};
		}
		coverpoint tx.valid_out{
			bins VALID_OUT = {1'b1};
		}
	endgroup
	function new();
		CG = new();
	endfunction

	task run();
		forever begin
			mac_com::mon2cov.get(tx);
			CG.sample();
		end
	endtask
endclass
