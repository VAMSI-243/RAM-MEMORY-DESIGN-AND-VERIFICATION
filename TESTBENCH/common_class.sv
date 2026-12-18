
`define WIDTH 8
`define DEPTH 32
`define ADDR_WIDTH $clog2(`DEPTH)
class common_class;
	static string testname;
	static int N;
	static int matchings,mismatchings;
	static mailbox mbox=new();
	static mailbox mon2cov=new();
	static mailbox mon2sbd=new();
endclass
