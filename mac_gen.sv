class mac_gen;
	mac_tx tx;


	task run();
		case(mac_com::test_name)
			"one_operation":begin
				tx=new();
				tx.randomize() with{start==1;done==1;};
				mac_com::gen2bfm.put(tx);
				//tx.print("mac_gen");
			end
			"all_test":begin
				tx=new();
				tx.randomize() with{start==1;done==1;a[0][0]==0;b[0][0]==0;};
				mac_com::gen2bfm.put(tx);
				//tx.print("mac_gen");
				tx=new();
				tx.randomize() with{start==1;done==1;a[0][0]==mac_com::max_pos;b[0][0]==mac_com::max_pos;};
				mac_com::gen2bfm.put(tx);
				//tx.print("mac_gen");
				tx=new();
				tx.randomize() with{start==1;done==1;a[0][0]==mac_com::max_neg;b[0][0]==mac_com::max_neg;};
				mac_com::gen2bfm.put(tx);
				//tx.print("mac_gen");
			end

		endcase
	endtask
endclass
