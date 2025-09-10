`timescale 1ns / 1ps

module tb_top;
    parameter real CLK_HZ   	= 150_000_000.0;	// Hz
    localparam real CLK_PER 	= 1e9 / CLK_HZ;     // clock period in ns
    localparam real HALF_PER 	= CLK_PER / 2.0;

    parameter real TB_WAIT_LINKUP_TIME_US 	= 1000.0;
    parameter real TB_REBOOT_HOLD_TIME_US  	= 10.0;
	parameter	   TB_CDC_FOR_LINK_SIG 		= 1;
	
    reg clk;
    initial begin
        clk = 0;
        forever #(HALF_PER) clk = ~clk;
    end
	
    reg rst;
    initial begin
        rst = 1;
        #(10 * CLK_PER) rst = 0;
    end
	
	reg link_rand;
	parameter MIN_US = 2000;
	parameter MAX_US = 2500;
	integer rand_us;
	integer cycles;
	initial begin
		link_rand = 1;
		forever begin
			rand_us = MIN_US + ($random % (MAX_US - MIN_US + 1));
			if (rand_us < 0) rand_us = -rand_us; // $random can be negative
			cycles  = (rand_us * CLK_HZ) / 1_000_000; // integer cycles
			repeat (cycles) @(posedge clk);
			link_rand = ~link_rand;
		end
	end
	
	wire reboot;
	wire link = reboot ? 1'b0: link_rand;
	
	link_reboot_ip #(
		.CLK_HZ				(CLK_HZ					), 	/* hz 	*/
		.WAIT_LINKUP_TIME 	(TB_WAIT_LINKUP_TIME_US	), 	/* mics */
		.REBOOT_HOLD_TIME 	(TB_REBOOT_HOLD_TIME_US	),	/* mics */
		.CDC_FOR_LINK_SIG 	(TB_CDC_FOR_LINK_SIG	)	/* bool	*/
	) link_reboot_ip_inst (
		.clk	(clk	),	
		.rst	(rst	),	
		.link	(link	),	
		.reboot	(reboot	)	
	);

endmodule
