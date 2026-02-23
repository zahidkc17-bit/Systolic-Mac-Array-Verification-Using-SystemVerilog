class pe_sbd;
	pe_trans tx;
	int signed expected_acc;
	int count,pass_count,miss_count;

	int signed exp_accQ[$];
	task run();
		expected_acc = 0;
		common::miss_count = 0;
		common::pass_count = 0;
		forever begin
			common::mon2sbd.get(tx);
			if(tx.valid_in)begin
				if(tx.innitialize)begin
					if(count==common::NO)begin
						exp_accQ.push_back(expected_acc);
					end
					expected_acc=tx.ain*tx.bin;
					count = 1;
				end
				else begin
					expected_acc=expected_acc+(tx.ain*tx.bin);
					count = count+1;	
				end
			end
			if(tx.valid_out)begin
				if(exp_accQ.size()==0) $error("scorebored underflow");
				else begin
					int signed exp;
					exp = exp_accQ.pop_front();
					if(exp!=tx.cout)begin
						$error("mismatch: cout %d is not equal to expected %d",tx.cout,exp);
						common::miss_count= common::miss_count+1;
					end
					else begin
						$display("pass result = %d",tx.cout);
						common::pass_count=common::pass_count+1;
					end
				end
			end
		end
	endtask
endclass
