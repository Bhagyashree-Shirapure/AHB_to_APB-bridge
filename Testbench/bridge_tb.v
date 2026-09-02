module bridge_top(hwrite, hclk, hreset, hreadyin, htrans,haddr, hwdata, prdata, penable,pwrite, hreadyout, pselx, paddr, pwdata, hrdata, hresp);

	input hwrite, hclk, hreset, hreadyin;
	input[1:0] htrans;
	input[31:0] haddr, hwdata, prdata;
	output penable, pwrite, hreadyout; 
	output[2:0] pselx;
	output[31:0] paddr, pwdata, hrdata;
	output[1:0] hresp;
	
	wire hwritereg, hwritereg1, valid;
	wire[31:0] haddr1, haddr2, hwdata1, hwdata2;
	wire[2:0] tempselx;
	
	abh_slave_interface ASI(hclk, hreset, haddr, hwdata, hwrite, hreadyin, htrans, prdata, hresp, valid, haddr1, haddr2, hwdata1, hwdata2, 
	tempselx, hrdata,hwritereg, hwritereg1);
	APB_controller AC(valid, hwritereg, hclk, hreset, hwrite, haddr1, haddr2, hwdata1, hwdata2, haddr, hwdata, tempselx, pwrite, penable, 
			pselx, hreadyout, pwdata, paddr);

endmodule
