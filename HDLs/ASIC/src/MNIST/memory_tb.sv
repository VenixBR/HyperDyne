module memory_tb;

    logic clk, rst, ce, we;
    logic [11:0] addr;
    logic [9:0] data_i, data_o;

    sram_wrapper #( 
        .imageFileName ("../HDLs/HyperInference/sim/MNIST/MNIST_hvs.txt")
    ) DUV (
        .clk     ( clk    ),
        //.rst     ( rst    ),
        .we_n_i  ( we     ),
        .addr_i  ( addr   ),
        .wdata_i ( data_i ),
        .CEN     ( ce     ),
        .STOV    ( 1'b1   ),
        .EMA     ( 3'b100 ),
        .EMAW    ( 2'b00  ),
        .EMAS    ( 1'b0   ),
        .RET1N   ( 1'b1   ),
        .RAWL    ( 1'b1   ),
        .RAWLM   ( 2'b01  ),
        .WABL    ( 1'b1   ),
        .WABLM   ( 3'b001 ),
        .rdata_o ( data_o )
    );

    always #5 clk <= ~clk;

    initial begin
        clk = 0;
        rst = 0;
        we = 0;
        ce = 0;
        addr   = 12'b000000000000;
        data_i = 10'b0000011111;

        @(negedge clk)
        we =0;

        

        @(negedge clk)
        we = 1;
        @(negedge clk)
        $display("data[addr] = %b", data_o);
        addr   = 12'b000000000001;
        @(negedge clk)
        $display("data[addr] = %b", data_o);

        $finish;


    end



endmodule