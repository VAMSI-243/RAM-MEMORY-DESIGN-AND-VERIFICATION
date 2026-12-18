class mem_sbd;
	mem_tx tx;
	int ass[*];	
	task run();
		forever begin
			common_class::mon2sbd.get(tx);
			tx.print("mem_sbd");
			if(tx.wr_rd==1) ass[tx.addr]=tx.wdata;
			else begin
				if(tx.rdata == ass[tx.addr])common_class::matchings++;
				else common_class::mismatchings++;
			end
		end
	endtask
endclass
