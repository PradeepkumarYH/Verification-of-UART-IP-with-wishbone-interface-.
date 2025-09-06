interface uart_if(input bit clk);

	logic wb_rst_i;
	logic [2:0]wb_adr_i;
	logic [7:0]wb_dat_i;
	logic [7:0]wb_dat_o;
	logic int_o;
	logic baud;
	logic wb_we_i;
	logic wb_stb_i;
	logic wb_cyc_i;
	logic wb_ack_o;
	logic [3:0]wb_sel_i;

	clocking drv_cb @(posedge clk);
		default input #1 output #1;
		input wb_ack_o,wb_dat_o,int_o; 		//baud_o
		output wb_rst_i,wb_adr_i,wb_dat_i,wb_we_i,wb_stb_i,wb_cyc_i,wb_sel_i;
	endclocking

	clocking mon_cb @(posedge clk);
		default input #1 output #1;
		input wb_dat_o,wb_rst_i,wb_adr_i,wb_dat_i,wb_we_i,wb_stb_i,wb_cyc_i,wb_sel_i,wb_ack_o,int_o;		//baud_o
	endclocking

	modport drv_mp(clocking drv_cb);
	modport mon_mp(clocking mon_cb);

endinterface

