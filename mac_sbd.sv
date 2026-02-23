class mac_sbd;
	mac_tx tx;
	logic signed [mac_com::ACC-1:0] exp_result[mac_com::NO][mac_com::NO];
	task run();
		forever begin
			mac_com::mon2sbd.get(tx);
			if(tx.start==1)begin
				for (int i = 0; i < mac_com::NO; i++)
            		for (int j = 0; j < mac_com::NO; j++) begin
                		exp_result[i][j] = 0;
                		for (int k = 0; k < mac_com::NO; k++)
                    		exp_result[i][j] += tx.a[i][k] * tx.b[k][j];
            		end	
			end
			if(tx.valid_out==1)begin
				int e = 0;
        		for (int i = 0; i < mac_com::NO; i++)
            		for (int j = 0; j < mac_com::NO; j++)
                		if (tx.cout[i][j] !== exp_result[i][j]) begin
                    		$display("  [MISMATCH] [%0d][%0d]  got=%0d   exp=%0d",i, j, tx.cout[i][j], exp_result[i][j]);
                   			 e++;
                		end
        		if (e == 0) begin
					$display("all values are matched");
					$display("------------------expected_result-------------------");
					$display("%p",exp_result);
					$display("------------------actual_result----------------------");
					$display("%p",tx.cout);
					
				end
        		else $display("fail %d mismatches",e);
			end
		end
	endtask
endclass
