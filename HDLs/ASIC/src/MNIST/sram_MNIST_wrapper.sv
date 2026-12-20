
`timescale 1ns / 1ps

module sram_MNIST_wrapper #(
  `ifdef TESTBENCH
  parameter string   imageFileName  = "",
  `endif
  parameter int unsigned DATA_WIDTH = 10,
  parameter int unsigned ADDR_WIDTH = 12
) (
  input  logic                   clk,      // Clock
  input  logic                   we_n_i,     // write enable
  input  logic  [ADDR_WIDTH-1:0] addr_i,     // request address
  input  logic  [DATA_WIDTH-1:0] wdata_i,    // write data
  input  logic                   chip_enable,
  output logic  [DATA_WIDTH-1:0] rdata_o    // read data
);
  localparam INTER = 1;
  localparam INTER_SIZE = $clog2(INTER);

  logic        clk_delayed;
  logic [31:0] rdata;
  logic [DATA_WIDTH-1:0] MEM_Q;


  // delay clock to respect setup and hold times
  `ifdef TESTBENCH
  always @* begin
    // clk_delayed = #1ns clk;
    clk_delayed = clk;
  end
  `else
  always @* begin
    clk_delayed = clk;
  end
  `endif // ASIC_SYNTHESIS

  `ifdef TESTBENCH
    MNIST_mem #(
      .imageFileName ( imageFileName )
    ) sram (
        /* 
        'CONFIDENTIAL
        */
      );
  `else
      MNIST_mem sram (
        /* 
          CONFIDENTIAL
        */
      );
    `endif
endmodule

