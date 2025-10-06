//Copyright (C)2014-2025 Gowin Semiconductor Corporation.
//All rights reserved.
//File Title: IP file
//Tool Version: V1.9.11.03 Education
//Part Number: GW2AR-LV18QN88C8/I7
//Device: GW2AR-18
//Device Version: C
//Created Time: Mon Sep 29 14:24:43 2025


//takes 27mhz as input and gives 150 and 25MHz as output

//150MHz for clockout 
//25MHz for clockoutd 
//module Gowin_rPLL1 (clkout, clkoutd, clkin, reset, locked);

//output clkout;
//output clkoutd;
//input clkin;
//input reset;
//output locked;

//wire lock_o;
//wire clkoutp_o;
//wire clkoutd3_o;
//wire gw_gnd;

//assign gw_gnd = 1'b0;

//rPLL rpll_inst (
//    .CLKOUT(clkout),
//    .LOCK(locked),
//    .CLKOUTP(clkoutp_o),
//    .CLKOUTD(clkoutd),
//    .CLKOUTD3(clkoutd3_o),
//    .RESET(reset),
//    .RESET_P(gw_gnd),
//    .CLKIN(clkin),
//    .CLKFB(gw_gnd),
//    .FBDSEL({gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
//    .IDSEL({gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
//    .ODSEL({gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
//    .PSDA({gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
//    .DUTYDA({gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
//    .FDLY({gw_gnd,gw_gnd,gw_gnd,gw_gnd})
//);

//defparam rpll_inst.FCLKIN = "27";
//defparam rpll_inst.DYN_IDIV_SEL = "false";
//defparam rpll_inst.IDIV_SEL = 8;
//defparam rpll_inst.DYN_FBDIV_SEL = "false";
//defparam rpll_inst.FBDIV_SEL = 49;
//defparam rpll_inst.DYN_ODIV_SEL = "false";
//defparam rpll_inst.ODIV_SEL = 4;
//defparam rpll_inst.PSDA_SEL = "0000";
//defparam rpll_inst.DYN_DA_EN = "true";
//defparam rpll_inst.DUTYDA_SEL = "1000";
//defparam rpll_inst.CLKOUT_FT_DIR = 1'b1;
//defparam rpll_inst.CLKOUTP_FT_DIR = 1'b1;
//defparam rpll_inst.CLKOUT_DLY_STEP = 0;
//defparam rpll_inst.CLKOUTP_DLY_STEP = 0;
//defparam rpll_inst.CLKFB_SEL = "internal";
//defparam rpll_inst.CLKOUT_BYPASS = "false";
//defparam rpll_inst.CLKOUTP_BYPASS = "false";
//defparam rpll_inst.CLKOUTD_BYPASS = "false";
//defparam rpll_inst.DYN_SDIV_SEL = 6;
//defparam rpll_inst.CLKOUTD_SRC = "CLKOUT";
//defparam rpll_inst.CLKOUTD3_SRC = "CLKOUT";
//defparam rpll_inst.DEVICE = "GW2AR-18C";

//endmodule //Gowin_rPLL


//Copyright (C)2014-2025 Gowin Semiconductor Corporation.
//All rights reserved.
//File Title: IP file
//Tool Version: V1.9.11.03 Education
//Part Number: GW2AR-LV18QN88C8/I7
//Device: GW2AR-18
//Device Version: C
//Created Time: Tue Sep 30 14:50:09 2025

//module Gowin_rPLL1 (clkout, clkoutd, clkin, reset, locked);

//output clkout;
//output clkoutd;
//output locked;
//input clkin;
//input reset;

//wire lock_o;
//wire clkoutp_o;
//wire clkoutd3_o;
//wire gw_gnd;

//assign gw_gnd = 1'b0;

//rPLL rpll_inst (
//    .CLKOUT(clkout),
//    .LOCK(locked),
//    .CLKOUTP(clkoutp_o),
//    .CLKOUTD(clkoutd),
//    .CLKOUTD3(clkoutd3_o),
//    .RESET(reset),
//    .RESET_P(gw_gnd),
//    .CLKIN(clkin),
//    .CLKFB(gw_gnd),
//    .FBDSEL({gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
//    .IDSEL({gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
//    .ODSEL({gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
//    .PSDA({gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
//    .DUTYDA({gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
//    .FDLY({gw_gnd,gw_gnd,gw_gnd,gw_gnd})
//);

//defparam rpll_inst.FCLKIN = "27";
//defparam rpll_inst.DYN_IDIV_SEL = "false";
//defparam rpll_inst.IDIV_SEL = 8;
//defparam rpll_inst.DYN_FBDIV_SEL = "false";
//defparam rpll_inst.FBDIV_SEL = 49;
//defparam rpll_inst.DYN_ODIV_SEL = "false";
//defparam rpll_inst.ODIV_SEL = 4;
//defparam rpll_inst.PSDA_SEL = "0000";
//defparam rpll_inst.DYN_DA_EN = "true";
//defparam rpll_inst.DUTYDA_SEL = "1000";
//defparam rpll_inst.CLKOUT_FT_DIR = 1'b1;
//defparam rpll_inst.CLKOUTP_FT_DIR = 1'b1;
//defparam rpll_inst.CLKOUT_DLY_STEP = 0;
//defparam rpll_inst.CLKOUTP_DLY_STEP = 0;
//defparam rpll_inst.CLKFB_SEL = "internal";
//defparam rpll_inst.CLKOUT_BYPASS = "false";
//defparam rpll_inst.CLKOUTP_BYPASS = "false";
//defparam rpll_inst.CLKOUTD_BYPASS = "false";
//defparam rpll_inst.DYN_SDIV_SEL = 6;
//defparam rpll_inst.CLKOUTD_SRC = "CLKOUT";
//defparam rpll_inst.CLKOUTD3_SRC = "CLKOUT";
//defparam rpll_inst.DEVICE = "GW2AR-18C";

//endmodule //Gowin_rPLL

//Copyright (C)2014-2025 Gowin Semiconductor Corporation.
//All rights reserved.
//File Title: IP file
//Tool Version: V1.9.11.03 Education
//Part Number: GW2AR-LV18QN88C8/I7
//Device: GW2AR-18
//Device Version: C
//Created Time: Mon Oct  6 11:15:15 2025

module Gowin_rPLL1 (clkout, clkoutd, clkin, reset, locked);

output clkout;
output clkoutd;
input clkin;
input reset;
output locked;

wire lock_o;
wire clkoutp_o;
wire clkoutd3_o;
wire gw_gnd;

assign gw_gnd = 1'b0;

rPLL rpll_inst (
    .CLKOUT(clkout),
    .LOCK(locked),
    .CLKOUTP(clkoutp_o),
    .CLKOUTD(clkoutd),
    .CLKOUTD3(clkoutd3_o),
    .RESET(reset),
    .RESET_P(gw_gnd),
    .CLKIN(clkin),
    .CLKFB(gw_gnd),
    .FBDSEL({gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
    .IDSEL({gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
    .ODSEL({gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
    .PSDA({gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
    .DUTYDA({gw_gnd,gw_gnd,gw_gnd,gw_gnd}),
    .FDLY({gw_gnd,gw_gnd,gw_gnd,gw_gnd})
);

defparam rpll_inst.FCLKIN = "27";
defparam rpll_inst.DYN_IDIV_SEL = "false";
defparam rpll_inst.IDIV_SEL = 8;
defparam rpll_inst.DYN_FBDIV_SEL = "false";
defparam rpll_inst.FBDIV_SEL = 49;
defparam rpll_inst.DYN_ODIV_SEL = "false";
defparam rpll_inst.ODIV_SEL = 4;
defparam rpll_inst.PSDA_SEL = "0000";
defparam rpll_inst.DYN_DA_EN = "true";
defparam rpll_inst.DUTYDA_SEL = "1000";
defparam rpll_inst.CLKOUT_FT_DIR = 1'b1;
defparam rpll_inst.CLKOUTP_FT_DIR = 1'b1;
defparam rpll_inst.CLKOUT_DLY_STEP = 0;
defparam rpll_inst.CLKOUTP_DLY_STEP = 0;
defparam rpll_inst.CLKFB_SEL = "internal";
defparam rpll_inst.CLKOUT_BYPASS = "false";
defparam rpll_inst.CLKOUTP_BYPASS = "false";
defparam rpll_inst.CLKOUTD_BYPASS = "false";
defparam rpll_inst.DYN_SDIV_SEL = 6;
defparam rpll_inst.CLKOUTD_SRC = "CLKOUT";
defparam rpll_inst.CLKOUTD3_SRC = "CLKOUT";
defparam rpll_inst.DEVICE = "GW2AR-18C";

endmodule //Gowin_rPLL
