module abh_slave_interface(hclk, hresetn, haddr, hwdata, hwrite, hreadyin, htrans, prdata, hresp, valid, haddr1, haddr2, hwdata1, hwdata2, 
	tempselx, hrdata,hwritereg, hwritereg1);

	input hclk, hresetn, hwrite, hreadyin;
	input [1:0] htrans;
	input [31:0] haddr, hwdata, prdata;
	output reg valid, hwritereg, hwritereg1;
	output [1:0] hresp;
	output reg[31:0] haddr1, haddr2, hwdata1, hwdata2;
	output reg[2:0] tempselx;
	output [31:0] hrdata;

	assign hresp = 1'b0;

	always@(posedge hclk)
	begin
		if(!hresetn)
		begin
			haddr1<=0;
			haddr2<=0;
		end
		else
		begin 
			haddr1<=haddr;
			haddr2<=haddr1;
		end
	end
	
	 always@(posedge hclk)
	begin
		if(!hresetn)
		begin
			hwdata1<=0;
			hwdata2<=0;
		end
		else
		begin 
			hwdata1<=hwdata;
			hwdata2<=hwdata1;
		end
	end

	always@(posedge hclk)
	begin
		if(!hresetn)
		begin
			hwritereg<=0;
			hwritereg1<=0;
		end
		else
		begin 
			hwritereg<=hwrite;
			hwritereg1<=hwritereg;
		end
	end

	always@(*)// layer of address
	begin
		if(haddr>= 32'h8000_0000 && haddr< 32'h8400_0000)
			tempselx=3'b001;
		else if(haddr>= 32'h8400_0000 && haddr< 32'h8800_0000)
			tempselx=3'b010;
		else if(haddr>= 32'h8800_0000 && haddr< 32'h8C00_0000)
			tempselx=3'b100;
	end

	always@(*)
	begin
		if((haddr>=32'h8000_0000 && haddr<32'h8C00_0000) && (htrans==2'b10 || htrans==2'b11) && hreadyin)
			valid=1'b1;
		else
			valid=1'b0;
	end
endmodule


