`timescale 1ns / 1ps

module link_reboot #(
	parameter CLK_HZ = 150_000_000.0, 	/* hz 	*/
	parameter WAIT_LINKUP_TIME = 1.0, 	/* mics */
	parameter REBOOT_HOLD_TIME = 1.0,	/* mics */
	parameter CDC_FOR_LINK_SIG = 1		/* bool	*/
) (
    input 	clk		,
    input 	rst		,
    input 	link	,
    output 	reboot
);
	localparam WAIT_REBT_WIDTH 	= $clog2(REBOOT_HOLD_TIME / 1_000_000.0 * CLK_HZ);
	localparam CNT_WIDTH 		= $clog2((REBOOT_HOLD_TIME + WAIT_LINKUP_TIME) / 1_000_000.0 * CLK_HZ);
	
	wire link_sig;
	generate
		if (CDC_FOR_LINK_SIG) begin
		
			reg [3:0] cdc_link_sig;
			
			always @(posedge clk, posedge rst) begin
				if (rst) begin
					cdc_link_sig <= 4'h0;
				end else begin
					cdc_link_sig <= {cdc_link_sig[2:0], link};
				end
			end
			
			assign link_sig = cdc_link_sig[3];
			
		end else begin
		
			assign link_sig = link;
			
		end
	endgenerate
	
	reg 				 cnt_en		;
	reg 				 reboot_r	; assign reboot = reboot_r;
	reg  [CNT_WIDTH-1:0] cnt		;
	wire [CNT_WIDTH-1:0] reb = {{(CNT_WIDTH - WAIT_REBT_WIDTH){1'b0}}, {WAIT_REBT_WIDTH{1'b1}}};
	
	always @(posedge clk, posedge rst) begin
		if (rst) begin
			cnt_en 		<= 1'b0;
			reboot_r 	<= 1'b0;
			cnt 		<= {CNT_WIDTH{1'b0}};
		end else begin
			
			if (~cnt_en) begin
				cnt_en <= link_sig ? 1'b0: 1'b1;
			end else begin
				cnt_en		<= (&cnt) ? 1'b0: 1'b1;
				reboot_r 	<= (cnt < reb) ? 1'b1: 1'b0;
				cnt 		<= cnt + 1'b1;
			end
			
		end
	end
	
endmodule
