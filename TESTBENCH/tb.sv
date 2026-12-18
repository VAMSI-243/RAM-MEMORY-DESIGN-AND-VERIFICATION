
module top;
  mem_env env;
  reg clk, rst;

  mem_interface pif(clk, rst);

  memory dut (
   	 .clk   (pif.clk),
   	 .rst   (pif.rst),
   	 .wr_rd (pif.wr_rd),
   	 .addr  (pif.addr),
   	 .wdata (pif.wdata),
   	 .rdata (pif.rdata),
   	 .valid (pif.valid),
   	 .ready (pif.ready)
  );

// memory dut (pif.design_mp); 

 mem_assert uut (
    		.clk   (pif.clk),
    		.rst   (pif.rst),
    		.wr_rd (pif.wr_rd),
    		.addr  (pif.addr),
    		.wdata (pif.wdata),
    		.rdata (pif.rdata),
    		.valid (pif.valid),
    		.ready (pif.ready)
  );
  always #5 clk = ~clk;

  initial begin

    clk = 0;
    rst = 1;

    repeat (2) @(posedge clk);
    rst = 0;

    $value$plusargs("testname=%s", common_class::testname);

    $value$plusargs("N=%d", common_class::N);

    env = new();
    env.run();
  end

  // Print coverage before finishing
  initial begin
	#5000;
	if(common_class::matchings>0 && common_class::mismatchings==0)begin
		$display("----------TEST PASSED -------------");
	$display("matchings=%0d,mismatchings=%0d",common_class::matchings,common_class::mismatchings);
	end
	else begin
		$display("----------TEST FAILED -------------");
	$display("matchings=%0d,mismatchings=%0d",common_class::matchings,common_class::mismatchings);
	end
    
    $finish;
  end

endmodule

