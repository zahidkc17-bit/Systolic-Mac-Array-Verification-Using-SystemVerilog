class pe_gen;
	pe_trans tx;
	
	task run();
		common::count2=0;
		case(common::testname)
			"full_calculation":begin
				repeat(78)begin
					tx=new();
					tx.randomize() with {tx.compute_en==1;tx.clr==0;valid_in==1;if((common::count2 % common::NO)==1'b0) tx.innitialize==1;else tx.innitialize==0;};	
					common::gen2bfm.put(tx);
					tx.print("full_calculation");
					common::count2=common::count2+1;
				end
				tx=new();
				tx.randomize() with {tx.compute_en==0;tx.clr==0;valid_in==0;tx.ain==0;tx.bin==0;};
				common::gen2bfm.put(tx);
				tx=new();
				tx.randomize() with {tx.compute_en==0;tx.clr==1;valid_in==1;tx.ain==0;tx.bin==0;};
				common::gen2bfm.put(tx);
				tx.print("full_calculation");
			end
			"random_test":begin
				repeat(50)begin
					tx=new();
					tx.randomize() with {if((common::count2 % common::NO)==1'b0) tx.innitialize==1;else tx.innitialize==0;};	
					common::gen2bfm.put(tx);
					tx.print("random_test");
					common::count2=common::count2+1;
				end
				tx=new();
				tx.randomize();
				common::gen2bfm.put(tx);
				tx.print("full_calculation");
			end
		endcase

	endtask
endclass
