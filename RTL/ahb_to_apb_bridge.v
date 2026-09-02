module ahb_to_apb();
	reg hclk, hreset;
	wire pwrite_out, penable_out;
	wire [2:0] psel_out;
	wire[31:0] paddr_out, pwdata_out, prdata;
	wire[31:0] hrdata;
	wire hwrite, hreadyin, hreadyout;
	wire[31:0] haddr,hwdata;
	wire[1:0] htrans;
	wire penable, pwrite;
	wire [31:0] paddr, pwdata;
	wire[2:0] psel; 
	wire[1:0] hresp;  

	ahb_master ahb_m1(hclk,hreset, hreadyout, hrdata, haddr, hwdata, hreadyin, hwrite, htrans);
	bridge_top bt_m2(hwrite, hclk, hreset, hreadyin, htrans,haddr, hwdata, prdata, penable,pwrite, hreadyout, psel, paddr, pwdata, hrdata, hresp);
	apb_interface apb_m3(pwrite, penable, psel, paddr, pwdata, pwrite_out, penable_out, psel_out, paddr_out, pwdata_out, prdata);

	initial
		hclk=1'b0;
	always   
	#10 hclk=~hclk;
	
	task reset;
	begin
		@(negedge hclk);
		hreset=1'b0;
		@(negedge hclk);
		hreset=1'b1;
	end
	endtask
	
	initial
	begin
		reset;		
		ahb_m1.single_write;
		//ahb_m1.single_read;
		//ahb_m1.burst_4_incr_write;
	end
	
	initial
		#1000 $finish;
endmodule


