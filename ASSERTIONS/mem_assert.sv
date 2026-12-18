module mem_assert(clk,rst,wr_rd,addr,wdata,rdata,valid,ready);
    input  clk,rst,valid,wr_rd,ready;
    input [`ADDR_WIDTH-1:0]addr;
    input [`WIDTH-1:0]wdata;
    input [`WIDTH-1:0]rdata;
    property reset;
    	@(posedge clk)(rst==1) |->(wr_rd==0 && addr==0 && wdata==0 && rdata==0 && valid==0 && ready==0);
    endproperty
    RESET: assert property(reset);
    property preset;
    	@(posedge clk)(rst==0) |=>((!($isunknown(wr_rd))) && (!($isunknown(addr))) &&  (!($isunknown(wdata))) && (!($isunknown(rdata))) && (!($isunknown(valid))) && (!($isunknown(ready))));
    endproperty
    PRESET:assert property(preset);
    	
    property handshaking;
    	@(posedge clk)(valid==1) |=>(ready==1);
    endproperty
    HANDSHAKING:assert property(handshaking);
    
    property writes;
    	@(posedge clk)(wr_rd==1) |=>((!($isunknown(wdata))) && (!($isunknown(addr))));
    endproperty
    WTITES:assert property(writes);
    
    property reads;
    	@(posedge clk)(wr_rd==0) |=>((!($isunknown(rdata))) && (!($isunknown(addr))));
    endproperty
    READS:assert property(reads);
    
endmodule
