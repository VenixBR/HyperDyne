`timescale 1ns/1ps

module HyperInference_tb;

    localparam int DIMENSIONS         = 4096;
    localparam int CLASSES            = 26;
    localparam int PARALLEL           = 256;
    localparam int COUNTER_ADDERS     = 13;

    localparam string VCD_NAME        = "VCD_ISOLET_P256.vcd";

    // Memory image files
    localparam string SAMPLE_IMG      = "../HDLs/HyperInference/sim/ISOLET/ISOLET_sample.txt";
    localparam string CLASSES_IMG     = "../HDLs/HyperInference/sim/ISOLET/ISOLET_hvs.txt";
    localparam string INDEXES_IMG     = "../HDLs/HyperInference/sim/ISOLET/ISOLET_idxs.txt";

    // Memories constants
    localparam int SAMPLE_ADDR_WIDTH  = 10;
    localparam int SAMPLE_DATA_WIDTH  = 8;
    localparam int CLASS_ADDR_WIDTH   = 12;
    localparam int CLASS_DATA_WIDTH   = CLASSES;
    localparam int EFFECTIVE_INDEXES  = 3700;

    logic [SAMPLE_ADDR_WIDTH-1:0] samples_addr;
    logic [SAMPLE_DATA_WIDTH-1:0] feature;
    logic done;
    logic clk = 1'b0;
    logic rst;
    logic start;

    // Clock: período de 5 ns = 200 MHz
    always #2.5 clk = ~clk;

    // Clock: período de 5.03ns = 198.81 MHz
    //always #2.515 clk = ~clk;

    // Clock: período de 5.13ns = 194.93 MHz
    //always #2.565 clk = ~clk;

    // Clock: período de 5.18ns = 193.05 MHz
    //always #2.59 clk = ~clk;

    // Clock: período de 5.38ns = 185.87 MHz
    // always #2.69 clk = ~clk;


    // always #2.75 clk = ~clk;  // 5.5 ns = 181.81 MHz
    // always #3    clk = ~clk;  // 6 ns   = 166.66 MHz
    // always #3.25 clk = ~clk;  // 6.5 ns = 153.84 MHz
    // always #3.5  clk = ~clk;  // 7 ns   = 142.85 MHz
    // always #4    clk = ~clk;  // 8 ns   = 125 MHz

    // Reset: '1' em t=0, '0' após 1 ns
    initial begin
        rst = 1'b1;
        #1 rst = 1'b0;
    end

    HyperInference #(
        .SAMPLE_ADDR_WIDTH (SAMPLE_ADDR_WIDTH),
        .SAMPLE_DATA_WIDTH (SAMPLE_DATA_WIDTH),
        .CLASS_ADDR_WIDTH  (CLASS_ADDR_WIDTH),
        .CLASS_DATA_WIDTH  (CLASS_DATA_WIDTH),
        .COUNTER_ADDERS    (COUNTER_ADDERS),
        .PARALLEL          (PARALLEL),
        .DIMENSIONS        (DIMENSIONS),
        .EFFECTIVE_INDEXES (EFFECTIVE_INDEXES),
        .CLASSES           (CLASSES)
        // .INDEXES_IMG    (INDEXES_IMG),
        // .CLASSES_IMG    (CLASSES_IMG)
    ) HYPER_INFERENCE (
        .clk          (clk),
        .rst          (rst),
        .start        (start),
        .samples_addr (samples_addr),
        .feature      (feature),
        .done         (done)
    );

    Memory #(
        .imageFileName (SAMPLE_IMG),
        .DATA_WIDTH    (SAMPLE_DATA_WIDTH),
        .ADDR_WIDTH    (SAMPLE_ADDR_WIDTH)
    ) SAMPLE (
        .clock         (clk),
        .wr            (1'b0),
        .write_address ('0),
        .read_address  (samples_addr),
        .data_i        ('0),
        .data_o        (feature)
    );


    genvar g;
generate
    for (g = 0; g < PARALLEL; g++) begin : dump_bit_enc
        initial begin
            $dumpvars(0, HYPER_INFERENCE.HV_ENCODER.PARALLEL_BIT_ENCODERS[g].BIT_ENCODER);
        end
    end
endgenerate


    // Estímulo de start
    initial begin
        $dumpfile(VCD_NAME);
        $dumpvars(1, HYPER_INFERENCE);
        $dumpvars(1, HYPER_INFERENCE.HV_ENCODER);


        // for (int g = 0; g < PARALLEL; g++) begin : dump_bit_enc

        //         $dumpvars(0, HYPER_INFERENCE.HV_ENCODER.PARALLEL_BIT_ENCODERS[g].BIT_ENCODER);
        // end

        start = 1'b0;
        @(posedge clk);
        @(posedge clk);
        start = 1'b1;
        @(posedge clk);
        start = 1'b0;

        @(negedge done)
        $display("\n\nInference Time = %0d us", $time/1000);
        #5
        $finish;
    end

endmodule