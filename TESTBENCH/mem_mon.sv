class mem_mon;
	virtual mem_interface vif;
	mem_tx tx;
	task run();
		vif=top.pif;
		forever begin
			@( vif.mon_mp.mon_cb);
			if(vif.mon_mp.mon_cb.valid==1 && vif.mon_mp.mon_cb.ready==1)begin 
				tx=new();
				tx.wr_rd=vif.mon_mp.mon_cb.wr_rd;
				tx.addr =vif.mon_mp.mon_cb.addr;
				tx.wdata=vif.mon_mp.mon_cb.wdata;
				if(tx.wr_rd==0)begin
					@(vif.mon_mp.mon_cb)
					tx.rdata=vif.mon_mp.mon_cb.rdata;
				end
				else
					tx.rdata=0;
					tx.print("mem_mon");
					common_class::mon2cov.put(tx);
					common_class::mon2sbd.put(tx);
			end
		end
	endtask
endclass
