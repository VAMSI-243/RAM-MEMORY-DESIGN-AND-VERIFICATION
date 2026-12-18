class mem_cov;
	mem_tx tx;
	covergroup cp;
		WR_RD:coverpoint tx.wr_rd{
			bins WRITE={1'b1};
			bins READ={1'b0};
		}
		ADDRESS:coverpoint tx.addr{
			bins addr0={5'b00000};
			bins addr1={5'b00001};   
			bins addr2={5'b00010};   
			bins addr3={5'b00011};
			bins addr4={5'b00100};
			bins addr5={5'b00101};
			bins addr6={5'b00110};
			bins addr7={5'b00111};
			bins addr8={5'b01000};
			bins addr9={5'b01001};
			bins addr10={5'b01010};
			bins addr11={5'b01011};
			bins addr12={5'b01100};
			bins addr13={5'b01101};
			bins addr14={5'b01110};
			bins addr15={5'b01111};
			bins addr16={5'b10000};
			bins addr17={5'b10001};
			bins addr18={5'b10010};
			bins addr19={5'b10011};
			bins addr20={5'b10100};
			bins addr21={5'b10101};
			bins addr22={5'b10110};
			bins addr23={5'b10111};
			bins addr24={5'b11000};
			bins addr25={5'b11001};
			bins addr26={5'b11010};
			bins addr27={5'b11011};
			bins addr28={5'b11100};
			bins addr29={5'b11101};
			bins addr30={5'b11110};
			bins addr31={5'b11111};
		}
	endgroup
	function new();
	cp=new();
	endfunction
	task run();
		forever begin
			common_class::mon2cov.get(tx);
			tx.print("mem_cov");
			cp.sample();
		end
	endtask
endclass

