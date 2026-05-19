//SPI testbench 

`timescale 1ns/1ps

module spi_tb ;

reg [7:0] tx_data;
reg clk, start ;
wire MISO ;
wire [7:0] rx_data;
wire done , sclk ,MOSI ,cs ;


 spi_master  dut(.clk(clk) , .start(start) ,.tx_data(tx_data), .MISO(MISO), .MOSI(MOSI),.rx_data(rx_data), .done(done), .cs(cs),.sclk(sclk));

initial clk=0;
initial start=0;
always #10 clk =~clk;

assign MISO = MOSI ;
 initial begin
    

    #20 start = 1; tx_data = 8'b00110001 ;

    #20 start =0;

    #30 wait (done==1);
    #100

    if(tx_data==rx_data)
      $display("PASS : tx=%b rx=%b", tx_data , rx_data);

   else
      $display("FAIL : tx=%b  rx =%b" , tx_data , rx_data);

    $finish;

 end

 initial begin

    $dumpfile ("spi_tb.vcd");
    $dumpvars(0, spi_tb);

 end
endmodule