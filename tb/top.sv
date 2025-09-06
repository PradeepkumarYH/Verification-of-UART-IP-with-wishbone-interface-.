`timescale 1ns/10ps
module top;

	import uvm_pkg::*;
	import utest_pkg::*;
	
	bit clk1,clk2;
	wire rx;
	wire tx;

	always
		#10 clk1 = !clk1;
	
	always
		#20 clk2 = !clk2;
	uart_if in1(clk1),in2(clk2);
	
	uart_top DUV1 ( 		.wb_clk_i(clk1),
					.wb_rst_i(in1.wb_rst_i),
					.wb_sel_i(in1.wb_sel_i),
					.wb_adr_i(in1.wb_adr_i),
					.wb_dat_i(in1.wb_dat_i),
					.wb_we_i(in1.wb_we_i),
					.wb_stb_i(in1.wb_stb_i),
					.wb_cyc_i(in1.wb_cyc_i),
					.baud_o(in1.baud),
					.int_o(in1.int_o),
					.wb_ack_o(in1.wb_ack_o),
					.wb_dat_o(in1.wb_dat_o),
					.srx_pad_i(rx),
					.stx_pad_o(tx)
					);
	uart_top DUV2 ( 		.wb_clk_i(clk2),
					.wb_rst_i(in2.wb_rst_i),
					.wb_sel_i(in2.wb_sel_i),
					.wb_adr_i(in2.wb_adr_i),
					.wb_dat_i(in2.wb_dat_i),
					.wb_we_i(in2.wb_we_i),
					.wb_stb_i(in2.wb_stb_i),
					.wb_cyc_i(in2.wb_cyc_i),
					.baud_o(in2.baud),
					.int_o(in2.int_o),
					.wb_ack_o(in2.wb_ack_o),
					.srx_pad_i(tx),
					.stx_pad_o(rx),
					.wb_dat_o(in2.wb_dat_o)
					);	
	initial 
		begin
		
		`ifdef VCS
         		$fsdbDumpvars(0, top);
        		`endif

			uvm_config_db#(virtual uart_if)::set(null,"*","vif0",in1);
			uvm_config_db#(virtual uart_if)::set(null,"*","vif1",in2);
			
			run_test();
		end

endmodule

