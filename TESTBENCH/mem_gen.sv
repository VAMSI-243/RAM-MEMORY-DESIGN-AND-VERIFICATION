class mem_gen;
	mem_tx tx,temp,que[$];
	task run(input string testname);
		case(common_class::testname)
			"1WR":begin
			tx=new();
			tx.randomize() with {tx.wr_rd==1;};
			tx.print("mem_gen");
			common_class::mbox.put(tx);
			end
			"5WR":begin
				tx=new();
				repeat(5)begin
					tx.randomize() with {tx.wr_rd==1;};
					temp=new tx;
					tx.print("mem_gen");
					common_class::mbox.put(temp);
				end
			end
			"1WR_1RD":begin
			tx=new();
			tx.randomize() with {tx.wr_rd==1;};
			tx.print("mem_gen");
			temp=new tx;
			common_class::mbox.put(temp);
			
			tx=new();
			tx.randomize() with {tx.wr_rd==0;tx.addr==temp.addr;tx.wdata==0;};
			tx.print("mem_gen");
			common_class::mbox.put(tx);
			end
			"5WR_5RD":begin
				tx=new();
				repeat(5)begin
					tx.randomize() with {tx.wr_rd==1;};
					temp=new tx;
					que.push_back(temp);
					tx.print("mem_gen");
					common_class::mbox.put(temp);
				end
				repeat(5)begin
					temp=que.pop_front();
					tx=new();
					tx.randomize() with {tx.wr_rd==0;tx.addr==temp.addr;tx.wdata==0;};
					tx.print("mem_gen");
					common_class::mbox.put(tx);
				end
			end
			"NWR_NRD":begin
				tx=new();
				repeat(common_class::N)begin
					tx.randomize() with {tx.wr_rd==1;};
					temp=new tx;
					que.push_back(temp);
					tx.print("mem_gen");
					common_class::mbox.put(temp);
				end
				repeat(common_class::N)begin
					temp=que.pop_front();
					tx=new();
					tx.randomize() with {tx.wr_rd==0;tx.addr==temp.addr;tx.wdata==0;};
					tx.print("mem_gen");
					common_class::mbox.put(tx);
				end
		    end
		    default:begin
				tx=new();
				repeat(10)begin
					tx.randomize() with {tx.wr_rd==1;};
					temp=new tx;
					que.push_back(temp);
					tx.print("mem_gen");
					common_class::mbox.put(temp);
				end
				repeat(10)begin
					temp=que.pop_front();
					tx=new();
					tx.randomize() with {tx.wr_rd==0;tx.wdata==0;};
					tx.print("mem_gen");
					common_class::mbox.put(tx);
				end
		    end
		endcase
	endtask
endclass
