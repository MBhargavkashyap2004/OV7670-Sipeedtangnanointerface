`timescale 1ns / 1ps

module top_module (
    // Clock and Reset
    input wire clk,       // 27MHz board clock
    input wire rst_n,

    // User Keys
//    input wire [3:0] key,

    // OV7670 Camera IO
    input  wire       cmos_pclk,
    input  wire       cmos_href,
    input  wire       cmos_vsync,
    input  wire [7:0] cmos_db,
    inout  wire       cmos_sda,
    inout  wire       cmos_scl,
//    output wire       cmos_rst_n,
//    output wire       cmos_pwdn,
//    output wire       cmos_xclk,

    // HDMI/DVI Output
    output wire       hdmi_clk_p,
    output wire       hdmi_clk_n,
    output wire [2:0] hdmi_data_p,
    output wire [2:0] hdmi_data_n,

    // SDRAM IO
    output wire       sdram_clk,
    output wire       sdram_cke,
    output wire       sdram_cs_n,
    output wire       sdram_ras_n,
    output wire       sdram_cas_n,
    output wire       sdram_we_n,
    output wire [12:0] sdram_addr,
    output wire [1:0]  sdram_ba,
    output wire [1:0]  sdram_dqm,
    inout  wire [15:0] sdram_dq
    
    // LEDs for debugging
//    output wire [3:0] led
);

//------------------------------------------------------------------
// Clock Generation & Master Reset
//------------------------------------------------------------------
wire clk_150mhz; // For SDRAM and main logic
wire clk_25mhz;  // For camera XCLK
wire clk_125mhz;
wire pll_sys_locked;
wire pll_cam_locked;

wire safe_rst_n = rst_n && pll_sys_locked && pll_cam_locked;

Gowin_rPLL1 pll_sys (
    .clkin(clk),
    .clkout(clk_150mhz),
    .clkoutd(clk_25mhz),
    .locked(pll_sys_locked),
    .reset(!rst_n)
);

Gowin_rPLL2 pll_cam (
    .clkin(clk),
    .clkout(clk_125mhz),
    .locked(pll_cam_locked),
    .reset(!rst_n)
);

wire clk_pixel = clk_25mhz; // no need, 24mhz clock is generated

//------------------------------------------------------------------
// Wires and Signals
//------------------------------------------------------------------
wire [15:0] cam_pixel_data;
wire        cam_pixel_valid;
wire        cam_fifo_full;
wire [9:0]  cam_fifo_data_count;
wire        dvi_fifo_empty;
wire [15:0] dvi_pixel_data;
wire [9:0]  dvi_fifo_data_count;
wire        video_on;
wire        vsync, hsync;
wire        sdrc_init_done;
wire        sdrc_cmd_ack;
reg  [2:0]  sdrc_cmd;
reg         sdrc_cmd_en;
reg  [23:0] sdrc_addr;
wire [15:0] sdrc_read_data;
wire [15:0] fifo_read_data;
wire        sdram_read_valid;

//------------------------------------------------------------------
// Module Instantiations
//------------------------------------------------------------------

// 1. Simplified Camera Interface
camera_interface cam_inst (
    .clk(clk),
    .clk_100(clk_150mhz),
    .rst_n(safe_rst_n),
    .key(4'b0),
    .pixel_data(cam_pixel_data),
    .pixel_valid(cam_pixel_valid),
    .cmos_pclk(cmos_pclk),
    .cmos_href(cmos_href),
    .cmos_vsync(cmos_vsync),
    .cmos_db(cmos_db),
    .cmos_sda(cmos_sda),
    .cmos_scl(cmos_scl),
//    .cmos_rst_n(cmos_rst_n),
//    .cmos_pwdn(cmos_pwdn),
//    .cmos_xclk(cmos_xclk),
    .led()
);

// 2. Camera-to-SDRAM FIFO
asyn_fifo #(
    .DATA_WIDTH(16),
    .FIFO_DEPTH_WIDTH(10)
) cam_to_sdram_fifo (
    .rst_n(safe_rst_n),
    .clk_write(clk_150mhz),
    .clk_read(clk_150mhz),
    .write(cam_pixel_valid),
    .read(sdrc_cmd == 3'b100 && sdrc_cmd_en), // Read when SDRAM sends write command
    .data_write(cam_pixel_data),
    .data_read(fifo_read_data),
    .full(cam_fifo_full),
    .empty(),
    .data_count_w(),
    .data_count_r(cam_fifo_data_count)
);

// 3. SDRAM-to-DVI FIFO
asyn_fifo #(
    .DATA_WIDTH(16),
    .FIFO_DEPTH_WIDTH(10)
) sdram_to_dvi_fifo (
    .rst_n(safe_rst_n),
    .clk_write(clk_150mhz),
    .clk_read(clk_25mhz),
    .write(sdram_read_valid),
    .read(video_on),
    .data_write(sdrc_read_data),
    .data_read(dvi_pixel_data),
    .full(),
    .empty(dvi_fifo_empty),
    .data_count_w(dvi_fifo_data_count),
    .data_count_r()
);

// 4. Video Timing Generator
vga_core timing_gen (
    .clk(clk_pixel),
    .rst_n(safe_rst_n),
    .hsync(hsync),
    .vsync(vsync),
    .video_on(video_on),
    .pixel_x(),
    .pixel_y()
);

// 5. DVI Transmitter (converting RGB565 to RGB888)
DVI_TX_Top dvi_inst (
    .I_rst_n(safe_rst_n),
    .I_serial_clk(clk_125mhz),
    .I_rgb_clk(clk_pixel),
    .I_rgb_vs(vsync),
    .I_rgb_hs(hsync),
    .I_rgb_de(video_on),
    .I_rgb_r({dvi_pixel_data[15:11], 3'b0}),
    .I_rgb_g({dvi_pixel_data[10:5], 2'b0}),
    .I_rgb_b({dvi_pixel_data[4:0], 3'b0}),
    .O_tmds_clk_p(hdmi_clk_p),
    .O_tmds_clk_n(hdmi_clk_n),
    .O_tmds_data_p(hdmi_data_p),
    .O_tmds_data_n(hdmi_data_n)
);

// 6. SDRAM Controller
SDRAM_Controller_HS_Top sdram_inst (
    .O_sdram_clk(sdram_clk),
    .O_sdram_cke(sdram_cke),
    .O_sdram_cs_n(sdram_cs_n),
    .O_sdram_cas_n(sdram_cas_n),
    .O_sdram_ras_n(sdram_ras_n),
    .O_sdram_wen_n(sdram_we_n),
    .O_sdram_dqm(sdram_dqm),
    .O_sdram_addr(sdram_addr),
    .O_sdram_ba(sdram_ba),
    .IO_sdram_dq(sdram_dq),
    .I_sdrc_rst_n(safe_rst_n),
    .I_sdrc_clk(clk_150mhz),
    .I_sdram_clk(clk_150mhz),
    .I_sdrc_cmd_en(sdrc_cmd_en),
    .I_sdrc_cmd(sdrc_cmd),
    .I_sdrc_addr(sdrc_addr),
    .I_sdrc_data(fifo_read_data),
    .O_sdrc_data(sdrc_read_data),
    .O_sdrc_init_done(sdrc_init_done),
    .O_sdrc_cmd_ack(sdrc_cmd_ack),
    .I_sdrc_precharge_ctrl(1'b0),
    .I_sdram_power_down(1'b0),
    .I_sdram_selfrefresh(1'b0),
    .I_sdrc_dqm(2'b00),
    .I_sdrc_data_len(9'd255) // Burst length of 256 for simplicity
);

assign sdram_read_valid = (sdrc_cmd == 3'b101 && sdrc_cmd_ack);

//------------------------------------------------------------------
// Frame Buffer Control Logic
//------------------------------------------------------------------
localparam FRAME_SIZE = 640 * 480;
reg [23:0] wr_addr = 0;
reg [23:0] rd_addr = 0;
reg state = 0; // 0 for write, 1 for read

always @(posedge clk_150mhz or negedge safe_rst_n) begin
    if (!safe_rst_n) begin
        sdrc_cmd_en <= 1'b0;
        sdrc_cmd <= 3'b0;
        wr_addr <= 0;
        rd_addr <= 0;
        state <= 0;
    end else if (sdrc_init_done && !sdrc_cmd_en) begin
        case(state)
            0: begin // Write State
                if (cam_fifo_data_count > 256) begin
                    sdrc_cmd_en <= 1'b1;
                    sdrc_cmd    <= 3'b100; // WRITE command
                    sdrc_addr   <= wr_addr;
                    wr_addr     <= wr_addr + 256;
                    if (wr_addr >= FRAME_SIZE - 256) begin
                        wr_addr <= 0;
                        state   <= 1; // Switch to read
                    end
                end
            end
            1: begin // Read State
                if (dvi_fifo_data_count < 512) begin
                    sdrc_cmd_en <= 1'b1;
                    sdrc_cmd    <= 3'b101; // READ command
                    sdrc_addr   <= rd_addr;
                    rd_addr     <= rd_addr + 256;
                    if (rd_addr >= FRAME_SIZE - 256) begin
                        rd_addr <= 0;
                        state   <= 0; // Switch to write
                    end
                end
            end
        endcase
    end else if (sdrc_cmd_ack) begin
        sdrc_cmd_en <= 1'b0;
    end
end

endmodule