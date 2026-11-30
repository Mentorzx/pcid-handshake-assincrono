module asic_handshake (CLK_A,
    CLK_B,
    IN_READY,
    IN_VALID,
    OUT_DONE,
    OUT_READY,
    OUT_VALID,
    RESET,
    RX_DONE,
    DATA_IN,
    DATA_OUT);
 input CLK_A;
 input CLK_B;
 output IN_READY;
 input IN_VALID;
 output OUT_DONE;
 input OUT_READY;
 output OUT_VALID;
 input RESET;
 output RX_DONE;
 input [15:0] DATA_IN;
 output [15:0] DATA_OUT;

 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;
 wire net31;
 wire net32;
 wire net33;
 wire net34;
 wire net35;
 wire net36;
 wire net37;
 wire net18;
 wire net38;
 wire net19;
 wire net39;
 wire net20;
 wire net40;
 wire _0000_;
 wire _0001_;
 wire _0002_;
 wire _0003_;
 wire _0004_;
 wire _0005_;
 wire _0006_;
 wire _0007_;
 wire _0008_;
 wire _0009_;
 wire _0010_;
 wire _0011_;
 wire _0012_;
 wire _0013_;
 wire _0014_;
 wire _0015_;
 wire _0016_;
 wire _0017_;
 wire _0018_;
 wire _0019_;
 wire _0020_;
 wire _0021_;
 wire _0022_;
 wire _0023_;
 wire _0024_;
 wire _0025_;
 wire _0026_;
 wire _0027_;
 wire _0028_;
 wire _0029_;
 wire _0030_;
 wire _0031_;
 wire _0032_;
 wire _0033_;
 wire _0034_;
 wire _0035_;
 wire _0036_;
 wire _0037_;
 wire _0038_;
 wire _0039_;
 wire _0040_;
 wire _0041_;
 wire _0042_;
 wire _0043_;
 wire _0044_;
 wire _0045_;
 wire _0046_;
 wire _0047_;
 wire _0048_;
 wire _0049_;
 wire _0050_;
 wire _0051_;
 wire _0052_;
 wire _0053_;
 wire _0054_;
 wire _0055_;
 wire _0056_;
 wire _0057_;
 wire _0058_;
 wire _0059_;
 wire _0060_;
 wire _0061_;
 wire _0062_;
 wire _0063_;
 wire _0064_;
 wire _0065_;
 wire _0066_;
 wire _0067_;
 wire _0068_;
 wire _0069_;
 wire _0070_;
 wire _0071_;
 wire _0072_;
 wire _0073_;
 wire _0074_;
 wire _0075_;
 wire _0076_;
 wire _0077_;
 wire _0078_;
 wire _0079_;
 wire _0080_;
 wire _0081_;
 wire _0082_;
 wire _0083_;
 wire _0084_;
 wire _0085_;
 wire _0086_;
 wire _0087_;
 wire _0088_;
 wire _0089_;
 wire _0090_;
 wire _0091_;
 wire _0092_;
 wire _0093_;
 wire _0094_;
 wire _0095_;
 wire _0096_;
 wire _0097_;
 wire _0098_;
 wire _0099_;
 wire _0100_;
 wire _0102_;
 wire _0103_;
 wire _0104_;
 wire _0105_;
 wire _0106_;
 wire _0107_;
 wire _0108_;
 wire _0109_;
 wire _0110_;
 wire _0111_;
 wire _0114_;
 wire _0117_;
 wire _0118_;
 wire _0120_;
 wire _0121_;
 wire _0122_;
 wire _0123_;
 wire _0124_;
 wire _0125_;
 wire _0126_;
 wire _0127_;
 wire _0129_;
 wire _0131_;
 wire _0133_;
 wire _0134_;
 wire _0135_;
 wire _0136_;
 wire _0137_;
 wire _0138_;
 wire _0139_;
 wire _0140_;
 wire _0141_;
 wire _0142_;
 wire _0143_;
 wire _0144_;
 wire _0145_;
 wire _0146_;
 wire _0147_;
 wire _0148_;
 wire _0149_;
 wire _0150_;
 wire _0151_;
 wire _0152_;
 wire _0153_;
 wire _0154_;
 wire _0155_;
 wire _0156_;
 wire _0157_;
 wire _0158_;
 wire _0159_;
 wire _0160_;
 wire _0161_;
 wire _0162_;
 wire _0163_;
 wire _0164_;
 wire _0165_;
 wire _0166_;
 wire _0167_;
 wire _0168_;
 wire _0169_;
 wire _0170_;
 wire _0171_;
 wire _0172_;
 wire _0173_;
 wire _0174_;
 wire _0175_;
 wire _0176_;
 wire _0177_;
 wire _0178_;
 wire _0179_;
 wire _0180_;
 wire _0181_;
 wire _0182_;
 wire _0183_;
 wire _0184_;
 wire _0185_;
 wire _0186_;
 wire _0187_;
 wire _0188_;
 wire _0189_;
 wire _0190_;
 wire _0191_;
 wire _0192_;
 wire _0193_;
 wire _0194_;
 wire _0195_;
 wire _0196_;
 wire _0197_;
 wire _0198_;
 wire _0199_;
 wire _0200_;
 wire _0201_;
 wire _0202_;
 wire _0203_;
 wire _0204_;
 wire _0205_;
 wire _0206_;
 wire _0207_;
 wire _0208_;
 wire _0209_;
 wire _0210_;
 wire _0211_;
 wire _0212_;
 wire _0213_;
 wire _0214_;
 wire _0215_;
 wire _0216_;
 wire _0217_;
 wire _0218_;
 wire _0219_;
 wire _0220_;
 wire _0221_;
 wire _0222_;
 wire _0223_;
 wire _0224_;
 wire _0225_;
 wire _0226_;
 wire _0227_;
 wire _0228_;
 wire _0229_;
 wire _0230_;
 wire _0231_;
 wire _0232_;
 wire _0233_;
 wire _0234_;
 wire _0235_;
 wire _0236_;
 wire _0237_;
 wire _0238_;
 wire _0239_;
 wire _0240_;
 wire _0241_;
 wire _0242_;
 wire net125;
 wire clknet_leaf_2_CLK_A;
 wire clknet_leaf_3_CLK_A;
 wire clknet_leaf_4_CLK_A;
 wire _0247_;
 wire _0248_;
 wire clknet_leaf_5_CLK_A;
 wire clknet_leaf_6_CLK_A;
 wire _0251_;
 wire clknet_leaf_7_CLK_A;
 wire _0253_;
 wire clknet_leaf_8_CLK_A;
 wire clknet_leaf_10_CLK_A;
 wire _0256_;
 wire clknet_leaf_9_CLK_A;
 wire net103;
 wire clknet_leaf_11_CLK_A;
 wire _0260_;
 wire _0261_;
 wire net102;
 wire net101;
 wire _0264_;
 wire _0265_;
 wire _0266_;
 wire clknet_leaf_12_CLK_A;
 wire net100;
 wire _0271_;
 wire _0272_;
 wire _0273_;
 wire _0276_;
 wire _0277_;
 wire _0279_;
 wire _0280_;
 wire _0281_;
 wire _0284_;
 wire _0285_;
 wire _0286_;
 wire _0287_;
 wire _0289_;
 wire _0290_;
 wire _0291_;
 wire _0292_;
 wire _0293_;
 wire _0295_;
 wire _0296_;
 wire _0297_;
 wire _0298_;
 wire _0299_;
 wire _0300_;
 wire _0301_;
 wire _0302_;
 wire _0303_;
 wire _0305_;
 wire _0306_;
 wire _0307_;
 wire _0308_;
 wire _0310_;
 wire _0311_;
 wire _0312_;
 wire _0313_;
 wire _0314_;
 wire _0315_;
 wire _0316_;
 wire _0317_;
 wire _0318_;
 wire _0319_;
 wire _0320_;
 wire _0322_;
 wire _0323_;
 wire _0324_;
 wire _0325_;
 wire _0326_;
 wire _0327_;
 wire _0328_;
 wire _0329_;
 wire _0330_;
 wire _0331_;
 wire _0332_;
 wire _0333_;
 wire _0334_;
 wire _0335_;
 wire _0337_;
 wire _0338_;
 wire _0339_;
 wire _0340_;
 wire _0341_;
 wire _0342_;
 wire _0343_;
 wire _0344_;
 wire _0345_;
 wire _0346_;
 wire _0347_;
 wire _0348_;
 wire _0349_;
 wire _0350_;
 wire _0351_;
 wire _0352_;
 wire _0353_;
 wire _0354_;
 wire _0355_;
 wire _0356_;
 wire _0357_;
 wire _0358_;
 wire _0359_;
 wire _0360_;
 wire _0361_;
 wire _0362_;
 wire _0363_;
 wire _0364_;
 wire _0365_;
 wire _0366_;
 wire _0367_;
 wire _0368_;
 wire _0369_;
 wire _0370_;
 wire _0371_;
 wire _0372_;
 wire _0373_;
 wire _0374_;
 wire _0375_;
 wire _0376_;
 wire _0377_;
 wire _0378_;
 wire _0379_;
 wire _0380_;
 wire _0381_;
 wire _0382_;
 wire _0383_;
 wire _0384_;
 wire _0385_;
 wire _0386_;
 wire _0387_;
 wire _0388_;
 wire _0389_;
 wire _0390_;
 wire _0391_;
 wire _0392_;
 wire _0393_;
 wire _0394_;
 wire _0395_;
 wire _0396_;
 wire _0397_;
 wire _0398_;
 wire _0399_;
 wire _0400_;
 wire _0401_;
 wire _0402_;
 wire _0403_;
 wire _0404_;
 wire _0405_;
 wire _0406_;
 wire _0407_;
 wire _0408_;
 wire _0409_;
 wire _0410_;
 wire _0411_;
 wire _0412_;
 wire _0413_;
 wire _0414_;
 wire _0415_;
 wire _0416_;
 wire _0417_;
 wire _0418_;
 wire _0419_;
 wire _0420_;
 wire _0421_;
 wire _0422_;
 wire _0423_;
 wire _0424_;
 wire _0425_;
 wire _0426_;
 wire _0427_;
 wire _0428_;
 wire _0429_;
 wire _0430_;
 wire _0431_;
 wire _0432_;
 wire _0433_;
 wire _0434_;
 wire _0435_;
 wire _0436_;
 wire _0437_;
 wire _0438_;
 wire _0439_;
 wire _0440_;
 wire _0441_;
 wire _0442_;
 wire _0444_;
 wire _0445_;
 wire _0446_;
 wire _0447_;
 wire _0448_;
 wire _0450_;
 wire _0451_;
 wire _0452_;
 wire _0453_;
 wire _0454_;
 wire _0455_;
 wire _0456_;
 wire _0457_;
 wire _0458_;
 wire _0459_;
 wire _0460_;
 wire _0461_;
 wire _0462_;
 wire _0463_;
 wire _0464_;
 wire _0465_;
 wire _0466_;
 wire _0468_;
 wire _0469_;
 wire _0471_;
 wire _0474_;
 wire _0477_;
 wire _0478_;
 wire _0479_;
 wire _0480_;
 wire _0481_;
 wire _0482_;
 wire _0483_;
 wire _0484_;
 wire _0485_;
 wire _0486_;
 wire _0487_;
 wire _0488_;
 wire _0489_;
 wire _0490_;
 wire _0491_;
 wire _0492_;
 wire _0493_;
 wire _0494_;
 wire _0495_;
 wire _0496_;
 wire _0497_;
 wire _0498_;
 wire _0499_;
 wire _0500_;
 wire _0501_;
 wire _0502_;
 wire _0503_;
 wire _0504_;
 wire _0509_;
 wire _0512_;
 wire _0514_;
 wire _0515_;
 wire _0518_;
 wire _0519_;
 wire _0520_;
 wire _0521_;
 wire _0522_;
 wire _0523_;
 wire _0524_;
 wire _0525_;
 wire _0526_;
 wire _0527_;
 wire _0528_;
 wire _0529_;
 wire ack;
 wire \cdc_data[0] ;
 wire \cdc_data[10] ;
 wire \cdc_data[11] ;
 wire \cdc_data[12] ;
 wire \cdc_data[13] ;
 wire \cdc_data[14] ;
 wire \cdc_data[15] ;
 wire \cdc_data[1] ;
 wire \cdc_data[2] ;
 wire \cdc_data[3] ;
 wire \cdc_data[4] ;
 wire \cdc_data[5] ;
 wire \cdc_data[6] ;
 wire \cdc_data[7] ;
 wire \cdc_data[8] ;
 wire \cdc_data[9] ;
 wire req;
 wire net116;
 wire net110;
 wire \u_ack.meta ;
 wire \u_ack.settled ;
 wire \u_receiver.output_index[0] ;
 wire \u_receiver.output_index[1] ;
 wire \u_receiver.output_index[2] ;
 wire \u_receiver.output_index[3] ;
 wire \u_receiver.receive_index[0] ;
 wire \u_receiver.receive_index[1] ;
 wire \u_receiver.receive_index[2] ;
 wire \u_receiver.receive_index[3] ;
 wire \u_receiver.state[0] ;
 wire \u_receiver.state[1] ;
 wire \u_receiver.state[2] ;
 wire \u_receiver.words[0][0] ;
 wire \u_receiver.words[0][10] ;
 wire \u_receiver.words[0][11] ;
 wire \u_receiver.words[0][12] ;
 wire \u_receiver.words[0][13] ;
 wire \u_receiver.words[0][14] ;
 wire \u_receiver.words[0][15] ;
 wire \u_receiver.words[0][1] ;
 wire \u_receiver.words[0][2] ;
 wire \u_receiver.words[0][3] ;
 wire \u_receiver.words[0][4] ;
 wire \u_receiver.words[0][5] ;
 wire \u_receiver.words[0][6] ;
 wire \u_receiver.words[0][7] ;
 wire \u_receiver.words[0][8] ;
 wire \u_receiver.words[0][9] ;
 wire \u_receiver.words[10][0] ;
 wire \u_receiver.words[10][10] ;
 wire \u_receiver.words[10][11] ;
 wire \u_receiver.words[10][12] ;
 wire \u_receiver.words[10][13] ;
 wire \u_receiver.words[10][14] ;
 wire \u_receiver.words[10][15] ;
 wire \u_receiver.words[10][1] ;
 wire \u_receiver.words[10][2] ;
 wire \u_receiver.words[10][3] ;
 wire \u_receiver.words[10][4] ;
 wire \u_receiver.words[10][5] ;
 wire \u_receiver.words[10][6] ;
 wire \u_receiver.words[10][7] ;
 wire \u_receiver.words[10][8] ;
 wire \u_receiver.words[10][9] ;
 wire \u_receiver.words[11][0] ;
 wire \u_receiver.words[11][10] ;
 wire \u_receiver.words[11][11] ;
 wire \u_receiver.words[11][12] ;
 wire \u_receiver.words[11][13] ;
 wire \u_receiver.words[11][14] ;
 wire \u_receiver.words[11][15] ;
 wire \u_receiver.words[11][1] ;
 wire \u_receiver.words[11][2] ;
 wire \u_receiver.words[11][3] ;
 wire \u_receiver.words[11][4] ;
 wire \u_receiver.words[11][5] ;
 wire \u_receiver.words[11][6] ;
 wire \u_receiver.words[11][7] ;
 wire \u_receiver.words[11][8] ;
 wire \u_receiver.words[11][9] ;
 wire \u_receiver.words[12][0] ;
 wire \u_receiver.words[12][10] ;
 wire \u_receiver.words[12][11] ;
 wire \u_receiver.words[12][12] ;
 wire \u_receiver.words[12][13] ;
 wire \u_receiver.words[12][14] ;
 wire \u_receiver.words[12][15] ;
 wire \u_receiver.words[12][1] ;
 wire \u_receiver.words[12][2] ;
 wire \u_receiver.words[12][3] ;
 wire \u_receiver.words[12][4] ;
 wire \u_receiver.words[12][5] ;
 wire \u_receiver.words[12][6] ;
 wire \u_receiver.words[12][7] ;
 wire \u_receiver.words[12][8] ;
 wire \u_receiver.words[12][9] ;
 wire \u_receiver.words[13][0] ;
 wire \u_receiver.words[13][10] ;
 wire \u_receiver.words[13][11] ;
 wire \u_receiver.words[13][12] ;
 wire \u_receiver.words[13][13] ;
 wire \u_receiver.words[13][14] ;
 wire \u_receiver.words[13][15] ;
 wire \u_receiver.words[13][1] ;
 wire \u_receiver.words[13][2] ;
 wire \u_receiver.words[13][3] ;
 wire \u_receiver.words[13][4] ;
 wire \u_receiver.words[13][5] ;
 wire \u_receiver.words[13][6] ;
 wire \u_receiver.words[13][7] ;
 wire \u_receiver.words[13][8] ;
 wire \u_receiver.words[13][9] ;
 wire \u_receiver.words[14][0] ;
 wire \u_receiver.words[14][10] ;
 wire \u_receiver.words[14][11] ;
 wire \u_receiver.words[14][12] ;
 wire \u_receiver.words[14][13] ;
 wire \u_receiver.words[14][14] ;
 wire \u_receiver.words[14][15] ;
 wire \u_receiver.words[14][1] ;
 wire \u_receiver.words[14][2] ;
 wire \u_receiver.words[14][3] ;
 wire \u_receiver.words[14][4] ;
 wire \u_receiver.words[14][5] ;
 wire \u_receiver.words[14][6] ;
 wire \u_receiver.words[14][7] ;
 wire \u_receiver.words[14][8] ;
 wire \u_receiver.words[14][9] ;
 wire \u_receiver.words[15][0] ;
 wire \u_receiver.words[15][10] ;
 wire \u_receiver.words[15][11] ;
 wire \u_receiver.words[15][12] ;
 wire \u_receiver.words[15][13] ;
 wire \u_receiver.words[15][14] ;
 wire \u_receiver.words[15][15] ;
 wire \u_receiver.words[15][1] ;
 wire \u_receiver.words[15][2] ;
 wire \u_receiver.words[15][3] ;
 wire \u_receiver.words[15][4] ;
 wire \u_receiver.words[15][5] ;
 wire \u_receiver.words[15][6] ;
 wire \u_receiver.words[15][7] ;
 wire \u_receiver.words[15][8] ;
 wire \u_receiver.words[15][9] ;
 wire \u_receiver.words[1][0] ;
 wire \u_receiver.words[1][10] ;
 wire \u_receiver.words[1][11] ;
 wire \u_receiver.words[1][12] ;
 wire \u_receiver.words[1][13] ;
 wire \u_receiver.words[1][14] ;
 wire \u_receiver.words[1][15] ;
 wire \u_receiver.words[1][1] ;
 wire \u_receiver.words[1][2] ;
 wire \u_receiver.words[1][3] ;
 wire \u_receiver.words[1][4] ;
 wire \u_receiver.words[1][5] ;
 wire \u_receiver.words[1][6] ;
 wire \u_receiver.words[1][7] ;
 wire \u_receiver.words[1][8] ;
 wire \u_receiver.words[1][9] ;
 wire \u_receiver.words[2][0] ;
 wire \u_receiver.words[2][10] ;
 wire \u_receiver.words[2][11] ;
 wire \u_receiver.words[2][12] ;
 wire \u_receiver.words[2][13] ;
 wire \u_receiver.words[2][14] ;
 wire \u_receiver.words[2][15] ;
 wire \u_receiver.words[2][1] ;
 wire \u_receiver.words[2][2] ;
 wire \u_receiver.words[2][3] ;
 wire \u_receiver.words[2][4] ;
 wire \u_receiver.words[2][5] ;
 wire \u_receiver.words[2][6] ;
 wire \u_receiver.words[2][7] ;
 wire \u_receiver.words[2][8] ;
 wire \u_receiver.words[2][9] ;
 wire \u_receiver.words[3][0] ;
 wire \u_receiver.words[3][10] ;
 wire \u_receiver.words[3][11] ;
 wire \u_receiver.words[3][12] ;
 wire \u_receiver.words[3][13] ;
 wire \u_receiver.words[3][14] ;
 wire \u_receiver.words[3][15] ;
 wire \u_receiver.words[3][1] ;
 wire \u_receiver.words[3][2] ;
 wire \u_receiver.words[3][3] ;
 wire \u_receiver.words[3][4] ;
 wire \u_receiver.words[3][5] ;
 wire \u_receiver.words[3][6] ;
 wire \u_receiver.words[3][7] ;
 wire \u_receiver.words[3][8] ;
 wire \u_receiver.words[3][9] ;
 wire \u_receiver.words[4][0] ;
 wire \u_receiver.words[4][10] ;
 wire \u_receiver.words[4][11] ;
 wire \u_receiver.words[4][12] ;
 wire \u_receiver.words[4][13] ;
 wire \u_receiver.words[4][14] ;
 wire \u_receiver.words[4][15] ;
 wire \u_receiver.words[4][1] ;
 wire \u_receiver.words[4][2] ;
 wire \u_receiver.words[4][3] ;
 wire \u_receiver.words[4][4] ;
 wire \u_receiver.words[4][5] ;
 wire \u_receiver.words[4][6] ;
 wire \u_receiver.words[4][7] ;
 wire \u_receiver.words[4][8] ;
 wire \u_receiver.words[4][9] ;
 wire \u_receiver.words[5][0] ;
 wire \u_receiver.words[5][10] ;
 wire \u_receiver.words[5][11] ;
 wire \u_receiver.words[5][12] ;
 wire \u_receiver.words[5][13] ;
 wire \u_receiver.words[5][14] ;
 wire \u_receiver.words[5][15] ;
 wire \u_receiver.words[5][1] ;
 wire \u_receiver.words[5][2] ;
 wire \u_receiver.words[5][3] ;
 wire \u_receiver.words[5][4] ;
 wire \u_receiver.words[5][5] ;
 wire \u_receiver.words[5][6] ;
 wire \u_receiver.words[5][7] ;
 wire \u_receiver.words[5][8] ;
 wire \u_receiver.words[5][9] ;
 wire \u_receiver.words[6][0] ;
 wire \u_receiver.words[6][10] ;
 wire \u_receiver.words[6][11] ;
 wire \u_receiver.words[6][12] ;
 wire \u_receiver.words[6][13] ;
 wire \u_receiver.words[6][14] ;
 wire \u_receiver.words[6][15] ;
 wire \u_receiver.words[6][1] ;
 wire \u_receiver.words[6][2] ;
 wire \u_receiver.words[6][3] ;
 wire \u_receiver.words[6][4] ;
 wire \u_receiver.words[6][5] ;
 wire \u_receiver.words[6][6] ;
 wire \u_receiver.words[6][7] ;
 wire \u_receiver.words[6][8] ;
 wire \u_receiver.words[6][9] ;
 wire \u_receiver.words[7][0] ;
 wire \u_receiver.words[7][10] ;
 wire \u_receiver.words[7][11] ;
 wire \u_receiver.words[7][12] ;
 wire \u_receiver.words[7][13] ;
 wire \u_receiver.words[7][14] ;
 wire \u_receiver.words[7][15] ;
 wire \u_receiver.words[7][1] ;
 wire \u_receiver.words[7][2] ;
 wire \u_receiver.words[7][3] ;
 wire \u_receiver.words[7][4] ;
 wire \u_receiver.words[7][5] ;
 wire \u_receiver.words[7][6] ;
 wire \u_receiver.words[7][7] ;
 wire \u_receiver.words[7][8] ;
 wire \u_receiver.words[7][9] ;
 wire \u_receiver.words[8][0] ;
 wire \u_receiver.words[8][10] ;
 wire \u_receiver.words[8][11] ;
 wire \u_receiver.words[8][12] ;
 wire \u_receiver.words[8][13] ;
 wire \u_receiver.words[8][14] ;
 wire \u_receiver.words[8][15] ;
 wire \u_receiver.words[8][1] ;
 wire \u_receiver.words[8][2] ;
 wire \u_receiver.words[8][3] ;
 wire \u_receiver.words[8][4] ;
 wire \u_receiver.words[8][5] ;
 wire \u_receiver.words[8][6] ;
 wire \u_receiver.words[8][7] ;
 wire \u_receiver.words[8][8] ;
 wire \u_receiver.words[8][9] ;
 wire \u_receiver.words[9][0] ;
 wire \u_receiver.words[9][10] ;
 wire \u_receiver.words[9][11] ;
 wire \u_receiver.words[9][12] ;
 wire \u_receiver.words[9][13] ;
 wire \u_receiver.words[9][14] ;
 wire \u_receiver.words[9][15] ;
 wire \u_receiver.words[9][1] ;
 wire \u_receiver.words[9][2] ;
 wire \u_receiver.words[9][3] ;
 wire \u_receiver.words[9][4] ;
 wire \u_receiver.words[9][5] ;
 wire \u_receiver.words[9][6] ;
 wire \u_receiver.words[9][7] ;
 wire \u_receiver.words[9][8] ;
 wire \u_receiver.words[9][9] ;
 wire \u_req.meta ;
 wire \u_req.settled ;
 wire \u_reset_a.first_stage ;
 wire \u_reset_a.second_stage ;
 wire \u_reset_b.first_stage ;
 wire \u_reset_b.second_stage ;
 wire \u_sender.input_index[0] ;
 wire \u_sender.input_index[1] ;
 wire \u_sender.input_index[2] ;
 wire \u_sender.input_index[3] ;
 wire net120;
 wire net121;
 wire net109;
 wire net106;
 wire net107;
 wire net108;
 wire net112;
 wire net115;
 wire net117;
 wire net118;
 wire net119;
 wire net122;
 wire net123;
 wire net1;
 wire net;
 wire \u_sender.state[0] ;
 wire \u_sender.state[1] ;
 wire \u_sender.state[2] ;
 wire \u_sender.state[3] ;
 wire \u_sender.state[4] ;
 wire \u_sender.state[5] ;
 wire \u_sender.transfer_index[0] ;
 wire \u_sender.transfer_index[1] ;
 wire \u_sender.transfer_index[2] ;
 wire \u_sender.transfer_index[3] ;
 wire \u_sender.words[0][0] ;
 wire \u_sender.words[0][10] ;
 wire \u_sender.words[0][11] ;
 wire \u_sender.words[0][12] ;
 wire \u_sender.words[0][13] ;
 wire \u_sender.words[0][14] ;
 wire \u_sender.words[0][15] ;
 wire \u_sender.words[0][1] ;
 wire \u_sender.words[0][2] ;
 wire \u_sender.words[0][3] ;
 wire \u_sender.words[0][4] ;
 wire \u_sender.words[0][5] ;
 wire \u_sender.words[0][6] ;
 wire \u_sender.words[0][7] ;
 wire \u_sender.words[0][8] ;
 wire \u_sender.words[0][9] ;
 wire \u_sender.words[10][0] ;
 wire \u_sender.words[10][10] ;
 wire \u_sender.words[10][11] ;
 wire \u_sender.words[10][12] ;
 wire \u_sender.words[10][13] ;
 wire \u_sender.words[10][14] ;
 wire \u_sender.words[10][15] ;
 wire \u_sender.words[10][1] ;
 wire \u_sender.words[10][2] ;
 wire \u_sender.words[10][3] ;
 wire \u_sender.words[10][4] ;
 wire \u_sender.words[10][5] ;
 wire \u_sender.words[10][6] ;
 wire \u_sender.words[10][7] ;
 wire \u_sender.words[10][8] ;
 wire \u_sender.words[10][9] ;
 wire \u_sender.words[11][0] ;
 wire \u_sender.words[11][10] ;
 wire \u_sender.words[11][11] ;
 wire \u_sender.words[11][12] ;
 wire \u_sender.words[11][13] ;
 wire \u_sender.words[11][14] ;
 wire \u_sender.words[11][15] ;
 wire \u_sender.words[11][1] ;
 wire \u_sender.words[11][2] ;
 wire \u_sender.words[11][3] ;
 wire \u_sender.words[11][4] ;
 wire \u_sender.words[11][5] ;
 wire \u_sender.words[11][6] ;
 wire \u_sender.words[11][7] ;
 wire \u_sender.words[11][8] ;
 wire \u_sender.words[11][9] ;
 wire \u_sender.words[12][0] ;
 wire \u_sender.words[12][10] ;
 wire \u_sender.words[12][11] ;
 wire \u_sender.words[12][12] ;
 wire \u_sender.words[12][13] ;
 wire \u_sender.words[12][14] ;
 wire \u_sender.words[12][15] ;
 wire \u_sender.words[12][1] ;
 wire \u_sender.words[12][2] ;
 wire \u_sender.words[12][3] ;
 wire \u_sender.words[12][4] ;
 wire \u_sender.words[12][5] ;
 wire \u_sender.words[12][6] ;
 wire \u_sender.words[12][7] ;
 wire \u_sender.words[12][8] ;
 wire \u_sender.words[12][9] ;
 wire \u_sender.words[13][0] ;
 wire \u_sender.words[13][10] ;
 wire \u_sender.words[13][11] ;
 wire \u_sender.words[13][12] ;
 wire \u_sender.words[13][13] ;
 wire \u_sender.words[13][14] ;
 wire \u_sender.words[13][15] ;
 wire \u_sender.words[13][1] ;
 wire \u_sender.words[13][2] ;
 wire \u_sender.words[13][3] ;
 wire \u_sender.words[13][4] ;
 wire \u_sender.words[13][5] ;
 wire \u_sender.words[13][6] ;
 wire \u_sender.words[13][7] ;
 wire \u_sender.words[13][8] ;
 wire \u_sender.words[13][9] ;
 wire \u_sender.words[14][0] ;
 wire \u_sender.words[14][10] ;
 wire \u_sender.words[14][11] ;
 wire \u_sender.words[14][12] ;
 wire \u_sender.words[14][13] ;
 wire \u_sender.words[14][14] ;
 wire \u_sender.words[14][15] ;
 wire \u_sender.words[14][1] ;
 wire \u_sender.words[14][2] ;
 wire \u_sender.words[14][3] ;
 wire \u_sender.words[14][4] ;
 wire \u_sender.words[14][5] ;
 wire \u_sender.words[14][6] ;
 wire \u_sender.words[14][7] ;
 wire \u_sender.words[14][8] ;
 wire \u_sender.words[14][9] ;
 wire \u_sender.words[15][0] ;
 wire \u_sender.words[15][10] ;
 wire \u_sender.words[15][11] ;
 wire \u_sender.words[15][12] ;
 wire \u_sender.words[15][13] ;
 wire \u_sender.words[15][14] ;
 wire \u_sender.words[15][15] ;
 wire \u_sender.words[15][1] ;
 wire \u_sender.words[15][2] ;
 wire \u_sender.words[15][3] ;
 wire \u_sender.words[15][4] ;
 wire \u_sender.words[15][5] ;
 wire \u_sender.words[15][6] ;
 wire \u_sender.words[15][7] ;
 wire \u_sender.words[15][8] ;
 wire \u_sender.words[15][9] ;
 wire \u_sender.words[1][0] ;
 wire \u_sender.words[1][10] ;
 wire \u_sender.words[1][11] ;
 wire \u_sender.words[1][12] ;
 wire \u_sender.words[1][13] ;
 wire \u_sender.words[1][14] ;
 wire \u_sender.words[1][15] ;
 wire \u_sender.words[1][1] ;
 wire \u_sender.words[1][2] ;
 wire \u_sender.words[1][3] ;
 wire \u_sender.words[1][4] ;
 wire \u_sender.words[1][5] ;
 wire \u_sender.words[1][6] ;
 wire \u_sender.words[1][7] ;
 wire \u_sender.words[1][8] ;
 wire \u_sender.words[1][9] ;
 wire \u_sender.words[2][0] ;
 wire \u_sender.words[2][10] ;
 wire \u_sender.words[2][11] ;
 wire \u_sender.words[2][12] ;
 wire \u_sender.words[2][13] ;
 wire \u_sender.words[2][14] ;
 wire \u_sender.words[2][15] ;
 wire \u_sender.words[2][1] ;
 wire \u_sender.words[2][2] ;
 wire \u_sender.words[2][3] ;
 wire \u_sender.words[2][4] ;
 wire \u_sender.words[2][5] ;
 wire \u_sender.words[2][6] ;
 wire \u_sender.words[2][7] ;
 wire \u_sender.words[2][8] ;
 wire \u_sender.words[2][9] ;
 wire \u_sender.words[3][0] ;
 wire \u_sender.words[3][10] ;
 wire \u_sender.words[3][11] ;
 wire \u_sender.words[3][12] ;
 wire \u_sender.words[3][13] ;
 wire \u_sender.words[3][14] ;
 wire \u_sender.words[3][15] ;
 wire \u_sender.words[3][1] ;
 wire \u_sender.words[3][2] ;
 wire \u_sender.words[3][3] ;
 wire \u_sender.words[3][4] ;
 wire \u_sender.words[3][5] ;
 wire \u_sender.words[3][6] ;
 wire \u_sender.words[3][7] ;
 wire \u_sender.words[3][8] ;
 wire \u_sender.words[3][9] ;
 wire \u_sender.words[4][0] ;
 wire \u_sender.words[4][10] ;
 wire \u_sender.words[4][11] ;
 wire \u_sender.words[4][12] ;
 wire \u_sender.words[4][13] ;
 wire \u_sender.words[4][14] ;
 wire \u_sender.words[4][15] ;
 wire \u_sender.words[4][1] ;
 wire \u_sender.words[4][2] ;
 wire \u_sender.words[4][3] ;
 wire \u_sender.words[4][4] ;
 wire \u_sender.words[4][5] ;
 wire \u_sender.words[4][6] ;
 wire \u_sender.words[4][7] ;
 wire \u_sender.words[4][8] ;
 wire \u_sender.words[4][9] ;
 wire \u_sender.words[5][0] ;
 wire \u_sender.words[5][10] ;
 wire \u_sender.words[5][11] ;
 wire \u_sender.words[5][12] ;
 wire \u_sender.words[5][13] ;
 wire \u_sender.words[5][14] ;
 wire \u_sender.words[5][15] ;
 wire \u_sender.words[5][1] ;
 wire \u_sender.words[5][2] ;
 wire \u_sender.words[5][3] ;
 wire \u_sender.words[5][4] ;
 wire \u_sender.words[5][5] ;
 wire \u_sender.words[5][6] ;
 wire \u_sender.words[5][7] ;
 wire \u_sender.words[5][8] ;
 wire \u_sender.words[5][9] ;
 wire \u_sender.words[6][0] ;
 wire \u_sender.words[6][10] ;
 wire \u_sender.words[6][11] ;
 wire \u_sender.words[6][12] ;
 wire \u_sender.words[6][13] ;
 wire \u_sender.words[6][14] ;
 wire \u_sender.words[6][15] ;
 wire \u_sender.words[6][1] ;
 wire \u_sender.words[6][2] ;
 wire \u_sender.words[6][3] ;
 wire \u_sender.words[6][4] ;
 wire \u_sender.words[6][5] ;
 wire \u_sender.words[6][6] ;
 wire \u_sender.words[6][7] ;
 wire \u_sender.words[6][8] ;
 wire \u_sender.words[6][9] ;
 wire \u_sender.words[7][0] ;
 wire \u_sender.words[7][10] ;
 wire \u_sender.words[7][11] ;
 wire \u_sender.words[7][12] ;
 wire \u_sender.words[7][13] ;
 wire \u_sender.words[7][14] ;
 wire \u_sender.words[7][15] ;
 wire \u_sender.words[7][1] ;
 wire \u_sender.words[7][2] ;
 wire \u_sender.words[7][3] ;
 wire \u_sender.words[7][4] ;
 wire \u_sender.words[7][5] ;
 wire \u_sender.words[7][6] ;
 wire \u_sender.words[7][7] ;
 wire \u_sender.words[7][8] ;
 wire \u_sender.words[7][9] ;
 wire \u_sender.words[8][0] ;
 wire \u_sender.words[8][10] ;
 wire \u_sender.words[8][11] ;
 wire \u_sender.words[8][12] ;
 wire \u_sender.words[8][13] ;
 wire \u_sender.words[8][14] ;
 wire \u_sender.words[8][15] ;
 wire \u_sender.words[8][1] ;
 wire \u_sender.words[8][2] ;
 wire \u_sender.words[8][3] ;
 wire \u_sender.words[8][4] ;
 wire \u_sender.words[8][5] ;
 wire \u_sender.words[8][6] ;
 wire \u_sender.words[8][7] ;
 wire \u_sender.words[8][8] ;
 wire \u_sender.words[8][9] ;
 wire \u_sender.words[9][0] ;
 wire \u_sender.words[9][10] ;
 wire \u_sender.words[9][11] ;
 wire \u_sender.words[9][12] ;
 wire \u_sender.words[9][13] ;
 wire \u_sender.words[9][14] ;
 wire \u_sender.words[9][15] ;
 wire \u_sender.words[9][1] ;
 wire \u_sender.words[9][2] ;
 wire \u_sender.words[9][3] ;
 wire \u_sender.words[9][4] ;
 wire \u_sender.words[9][5] ;
 wire \u_sender.words[9][6] ;
 wire \u_sender.words[9][7] ;
 wire \u_sender.words[9][8] ;
 wire \u_sender.words[9][9] ;
 wire net111;
 wire net114;
 wire net113;
 wire clknet_leaf_1_CLK_A;
 wire net105;
 wire net124;
 wire clknet_leaf_0_CLK_A;
 wire net98;
 wire net104;
 wire net99;
 wire clknet_leaf_13_CLK_A;
 wire clknet_leaf_14_CLK_A;
 wire clknet_leaf_15_CLK_A;
 wire clknet_leaf_16_CLK_A;
 wire clknet_leaf_17_CLK_A;
 wire clknet_leaf_18_CLK_A;
 wire clknet_leaf_19_CLK_A;
 wire clknet_leaf_20_CLK_A;
 wire clknet_leaf_21_CLK_A;
 wire clknet_leaf_22_CLK_A;
 wire clknet_leaf_23_CLK_A;
 wire clknet_leaf_24_CLK_A;
 wire clknet_0_CLK_A;
 wire clknet_1_0__leaf_CLK_A;
 wire clknet_1_1__leaf_CLK_A;
 wire clknet_leaf_0_CLK_B;
 wire clknet_leaf_1_CLK_B;
 wire clknet_leaf_2_CLK_B;
 wire clknet_leaf_3_CLK_B;
 wire clknet_leaf_4_CLK_B;
 wire clknet_leaf_5_CLK_B;
 wire clknet_leaf_6_CLK_B;
 wire clknet_leaf_7_CLK_B;
 wire clknet_leaf_8_CLK_B;
 wire clknet_leaf_9_CLK_B;
 wire clknet_leaf_10_CLK_B;
 wire clknet_leaf_11_CLK_B;
 wire clknet_leaf_12_CLK_B;
 wire clknet_leaf_13_CLK_B;
 wire clknet_leaf_14_CLK_B;
 wire clknet_leaf_15_CLK_B;
 wire clknet_leaf_16_CLK_B;
 wire clknet_leaf_17_CLK_B;
 wire clknet_leaf_18_CLK_B;
 wire clknet_leaf_19_CLK_B;
 wire clknet_leaf_20_CLK_B;
 wire clknet_leaf_21_CLK_B;
 wire clknet_leaf_22_CLK_B;
 wire clknet_leaf_23_CLK_B;
 wire clknet_0_CLK_B;
 wire clknet_1_0__leaf_CLK_B;
 wire clknet_1_1__leaf_CLK_B;

 sky130_fd_sc_hd__mux4_2 _0535_ (.A0(\u_sender.words[8][0] ),
    .A1(\u_sender.words[9][0] ),
    .A2(\u_sender.words[10][0] ),
    .A3(\u_sender.words[11][0] ),
    .S0(net117),
    .S1(net116),
    .X(_0247_));
 sky130_fd_sc_hd__mux4_2 _0536_ (.A0(\u_sender.words[12][0] ),
    .A1(\u_sender.words[13][0] ),
    .A2(\u_sender.words[14][0] ),
    .A3(\u_sender.words[15][0] ),
    .S0(net117),
    .S1(net116),
    .X(_0248_));
 sky130_fd_sc_hd__mux2i_1 _0539_ (.A0(_0247_),
    .A1(_0248_),
    .S(\u_sender.transfer_index[2] ),
    .Y(_0251_));
 sky130_fd_sc_hd__and2_1 _0541_ (.A(net120),
    .B(\u_sender.transfer_index[3] ),
    .X(_0253_));
 sky130_fd_sc_hd__nand2b_1 _0544_ (.A_N(net116),
    .B(\u_sender.transfer_index[2] ),
    .Y(_0256_));
 sky130_fd_sc_hd__mux2i_1 _0548_ (.A0(\u_sender.words[4][0] ),
    .A1(\u_sender.words[5][0] ),
    .S(net118),
    .Y(_0260_));
 sky130_fd_sc_hd__nand2b_1 _0549_ (.A_N(\u_sender.transfer_index[2] ),
    .B(net116),
    .Y(_0261_));
 sky130_fd_sc_hd__mux2i_1 _0552_ (.A0(\u_sender.words[2][0] ),
    .A1(\u_sender.words[3][0] ),
    .S(net118),
    .Y(_0264_));
 sky130_fd_sc_hd__o22ai_1 _0553_ (.A1(_0256_),
    .A2(_0260_),
    .B1(_0261_),
    .B2(_0264_),
    .Y(_0265_));
 sky130_fd_sc_hd__or2_2 _0554_ (.A(net115),
    .B(net116),
    .X(_0266_));
 sky130_fd_sc_hd__mux2i_1 _0559_ (.A0(\u_sender.words[0][0] ),
    .A1(\u_sender.words[1][0] ),
    .S(net117),
    .Y(_0271_));
 sky130_fd_sc_hd__nor2_1 _0560_ (.A(_0266_),
    .B(_0271_),
    .Y(_0272_));
 sky130_fd_sc_hd__nand2_1 _0561_ (.A(\u_sender.transfer_index[2] ),
    .B(net116),
    .Y(_0273_));
 sky130_fd_sc_hd__mux2i_1 _0564_ (.A0(\u_sender.words[6][0] ),
    .A1(\u_sender.words[7][0] ),
    .S(net119),
    .Y(_0276_));
 sky130_fd_sc_hd__nor2b_1 _0565_ (.A(\u_sender.transfer_index[3] ),
    .B_N(net120),
    .Y(_0277_));
 sky130_fd_sc_hd__o21ai_0 _0567_ (.A1(_0273_),
    .A2(_0276_),
    .B1(net113),
    .Y(_0279_));
 sky130_fd_sc_hd__o32ai_1 _0568_ (.A1(_0265_),
    .A2(_0272_),
    .A3(_0279_),
    .B1(net120),
    .B2(\cdc_data[0] ),
    .Y(_0280_));
 sky130_fd_sc_hd__a21oi_1 _0569_ (.A1(_0251_),
    .A2(net114),
    .B1(_0280_),
    .Y(_0047_));
 sky130_fd_sc_hd__mux4_2 _0570_ (.A0(\u_sender.words[0][1] ),
    .A1(\u_sender.words[1][1] ),
    .A2(\u_sender.words[2][1] ),
    .A3(\u_sender.words[3][1] ),
    .S0(net119),
    .S1(net116),
    .X(_0281_));
 sky130_fd_sc_hd__mux4_2 _0573_ (.A0(\u_sender.words[4][1] ),
    .A1(\u_sender.words[5][1] ),
    .A2(\u_sender.words[6][1] ),
    .A3(\u_sender.words[7][1] ),
    .S0(net119),
    .S1(net116),
    .X(_0284_));
 sky130_fd_sc_hd__mux2i_1 _0574_ (.A0(_0281_),
    .A1(_0284_),
    .S(net115),
    .Y(_0285_));
 sky130_fd_sc_hd__mux2i_1 _0575_ (.A0(\u_sender.words[12][1] ),
    .A1(\u_sender.words[13][1] ),
    .S(net118),
    .Y(_0286_));
 sky130_fd_sc_hd__mux2i_1 _0576_ (.A0(\u_sender.words[10][1] ),
    .A1(\u_sender.words[11][1] ),
    .S(net118),
    .Y(_0287_));
 sky130_fd_sc_hd__o22ai_1 _0578_ (.A1(_0256_),
    .A2(_0286_),
    .B1(_0287_),
    .B2(_0261_),
    .Y(_0289_));
 sky130_fd_sc_hd__mux2i_1 _0579_ (.A0(\u_sender.words[8][1] ),
    .A1(\u_sender.words[9][1] ),
    .S(net118),
    .Y(_0290_));
 sky130_fd_sc_hd__nor2_1 _0580_ (.A(_0266_),
    .B(_0290_),
    .Y(_0291_));
 sky130_fd_sc_hd__mux2i_1 _0581_ (.A0(\u_sender.words[14][1] ),
    .A1(\u_sender.words[15][1] ),
    .S(net118),
    .Y(_0292_));
 sky130_fd_sc_hd__o21ai_0 _0582_ (.A1(_0273_),
    .A2(_0292_),
    .B1(net114),
    .Y(_0293_));
 sky130_fd_sc_hd__o32ai_1 _0584_ (.A1(_0289_),
    .A2(_0291_),
    .A3(_0293_),
    .B1(\cdc_data[1] ),
    .B2(net120),
    .Y(_0295_));
 sky130_fd_sc_hd__a21oi_1 _0585_ (.A1(net113),
    .A2(_0285_),
    .B1(_0295_),
    .Y(_0046_));
 sky130_fd_sc_hd__mux4_2 _0586_ (.A0(\u_sender.words[8][2] ),
    .A1(\u_sender.words[9][2] ),
    .A2(\u_sender.words[10][2] ),
    .A3(\u_sender.words[11][2] ),
    .S0(net117),
    .S1(net116),
    .X(_0296_));
 sky130_fd_sc_hd__mux4_2 _0587_ (.A0(\u_sender.words[12][2] ),
    .A1(\u_sender.words[13][2] ),
    .A2(\u_sender.words[14][2] ),
    .A3(\u_sender.words[15][2] ),
    .S0(net117),
    .S1(net116),
    .X(_0297_));
 sky130_fd_sc_hd__mux2i_1 _0588_ (.A0(_0296_),
    .A1(_0297_),
    .S(\u_sender.transfer_index[2] ),
    .Y(_0298_));
 sky130_fd_sc_hd__mux2i_1 _0589_ (.A0(\u_sender.words[4][2] ),
    .A1(\u_sender.words[5][2] ),
    .S(net118),
    .Y(_0299_));
 sky130_fd_sc_hd__mux2i_1 _0590_ (.A0(\u_sender.words[2][2] ),
    .A1(\u_sender.words[3][2] ),
    .S(net118),
    .Y(_0300_));
 sky130_fd_sc_hd__o22ai_1 _0591_ (.A1(_0256_),
    .A2(_0299_),
    .B1(_0300_),
    .B2(_0261_),
    .Y(_0301_));
 sky130_fd_sc_hd__mux2i_1 _0592_ (.A0(\u_sender.words[0][2] ),
    .A1(\u_sender.words[1][2] ),
    .S(net118),
    .Y(_0302_));
 sky130_fd_sc_hd__nor2_1 _0593_ (.A(_0266_),
    .B(_0302_),
    .Y(_0303_));
 sky130_fd_sc_hd__mux2i_1 _0595_ (.A0(\u_sender.words[6][2] ),
    .A1(\u_sender.words[7][2] ),
    .S(net119),
    .Y(_0305_));
 sky130_fd_sc_hd__o21ai_0 _0596_ (.A1(_0273_),
    .A2(_0305_),
    .B1(net113),
    .Y(_0306_));
 sky130_fd_sc_hd__o32ai_1 _0597_ (.A1(_0301_),
    .A2(_0303_),
    .A3(_0306_),
    .B1(\cdc_data[2] ),
    .B2(net120),
    .Y(_0307_));
 sky130_fd_sc_hd__a21oi_1 _0598_ (.A1(net114),
    .A2(_0298_),
    .B1(_0307_),
    .Y(_0045_));
 sky130_fd_sc_hd__mux4_2 _0599_ (.A0(\u_sender.words[0][3] ),
    .A1(\u_sender.words[1][3] ),
    .A2(\u_sender.words[2][3] ),
    .A3(\u_sender.words[3][3] ),
    .S0(net118),
    .S1(net116),
    .X(_0308_));
 sky130_fd_sc_hd__mux4_2 _0601_ (.A0(\u_sender.words[4][3] ),
    .A1(\u_sender.words[5][3] ),
    .A2(\u_sender.words[6][3] ),
    .A3(\u_sender.words[7][3] ),
    .S0(net118),
    .S1(net116),
    .X(_0310_));
 sky130_fd_sc_hd__mux2i_1 _0602_ (.A0(_0308_),
    .A1(_0310_),
    .S(net115),
    .Y(_0311_));
 sky130_fd_sc_hd__mux2i_1 _0603_ (.A0(\u_sender.words[12][3] ),
    .A1(\u_sender.words[13][3] ),
    .S(net117),
    .Y(_0312_));
 sky130_fd_sc_hd__mux2i_1 _0604_ (.A0(\u_sender.words[10][3] ),
    .A1(\u_sender.words[11][3] ),
    .S(net117),
    .Y(_0313_));
 sky130_fd_sc_hd__o22ai_1 _0605_ (.A1(_0256_),
    .A2(_0312_),
    .B1(_0313_),
    .B2(_0261_),
    .Y(_0314_));
 sky130_fd_sc_hd__mux2i_1 _0606_ (.A0(\u_sender.words[8][3] ),
    .A1(\u_sender.words[9][3] ),
    .S(net117),
    .Y(_0315_));
 sky130_fd_sc_hd__nor2_1 _0607_ (.A(_0266_),
    .B(_0315_),
    .Y(_0316_));
 sky130_fd_sc_hd__mux2i_1 _0608_ (.A0(\u_sender.words[14][3] ),
    .A1(\u_sender.words[15][3] ),
    .S(net117),
    .Y(_0317_));
 sky130_fd_sc_hd__o21ai_0 _0609_ (.A1(_0273_),
    .A2(_0317_),
    .B1(net114),
    .Y(_0318_));
 sky130_fd_sc_hd__o32ai_1 _0610_ (.A1(_0314_),
    .A2(_0316_),
    .A3(_0318_),
    .B1(\cdc_data[3] ),
    .B2(net120),
    .Y(_0319_));
 sky130_fd_sc_hd__a21oi_1 _0611_ (.A1(net113),
    .A2(_0311_),
    .B1(_0319_),
    .Y(_0044_));
 sky130_fd_sc_hd__mux4_2 _0612_ (.A0(\u_sender.words[0][4] ),
    .A1(\u_sender.words[1][4] ),
    .A2(\u_sender.words[2][4] ),
    .A3(\u_sender.words[3][4] ),
    .S0(net118),
    .S1(net116),
    .X(_0320_));
 sky130_fd_sc_hd__mux4_2 _0614_ (.A0(\u_sender.words[4][4] ),
    .A1(\u_sender.words[5][4] ),
    .A2(\u_sender.words[6][4] ),
    .A3(\u_sender.words[7][4] ),
    .S0(net118),
    .S1(net116),
    .X(_0322_));
 sky130_fd_sc_hd__mux2i_1 _0615_ (.A0(_0320_),
    .A1(_0322_),
    .S(net115),
    .Y(_0323_));
 sky130_fd_sc_hd__mux2i_1 _0616_ (.A0(\u_sender.words[12][4] ),
    .A1(\u_sender.words[13][4] ),
    .S(net118),
    .Y(_0324_));
 sky130_fd_sc_hd__mux2i_1 _0617_ (.A0(\u_sender.words[10][4] ),
    .A1(\u_sender.words[11][4] ),
    .S(net118),
    .Y(_0325_));
 sky130_fd_sc_hd__o22ai_1 _0618_ (.A1(_0256_),
    .A2(_0324_),
    .B1(_0325_),
    .B2(_0261_),
    .Y(_0326_));
 sky130_fd_sc_hd__mux2i_1 _0619_ (.A0(\u_sender.words[8][4] ),
    .A1(\u_sender.words[9][4] ),
    .S(net118),
    .Y(_0327_));
 sky130_fd_sc_hd__nor2_1 _0620_ (.A(_0266_),
    .B(_0327_),
    .Y(_0328_));
 sky130_fd_sc_hd__mux2i_1 _0621_ (.A0(\u_sender.words[14][4] ),
    .A1(\u_sender.words[15][4] ),
    .S(net118),
    .Y(_0329_));
 sky130_fd_sc_hd__o21ai_0 _0622_ (.A1(_0273_),
    .A2(_0329_),
    .B1(net114),
    .Y(_0330_));
 sky130_fd_sc_hd__o32ai_1 _0623_ (.A1(_0326_),
    .A2(_0328_),
    .A3(_0330_),
    .B1(\cdc_data[4] ),
    .B2(net120),
    .Y(_0331_));
 sky130_fd_sc_hd__a21oi_1 _0624_ (.A1(net113),
    .A2(_0323_),
    .B1(_0331_),
    .Y(_0043_));
 sky130_fd_sc_hd__mux4_2 _0625_ (.A0(\u_sender.words[0][5] ),
    .A1(\u_sender.words[1][5] ),
    .A2(\u_sender.words[2][5] ),
    .A3(\u_sender.words[3][5] ),
    .S0(net118),
    .S1(net116),
    .X(_0332_));
 sky130_fd_sc_hd__mux4_2 _0626_ (.A0(\u_sender.words[4][5] ),
    .A1(\u_sender.words[5][5] ),
    .A2(\u_sender.words[6][5] ),
    .A3(\u_sender.words[7][5] ),
    .S0(net118),
    .S1(net116),
    .X(_0333_));
 sky130_fd_sc_hd__mux2i_1 _0627_ (.A0(_0332_),
    .A1(_0333_),
    .S(net115),
    .Y(_0334_));
 sky130_fd_sc_hd__mux2i_1 _0628_ (.A0(\u_sender.words[12][5] ),
    .A1(\u_sender.words[13][5] ),
    .S(net118),
    .Y(_0335_));
 sky130_fd_sc_hd__mux2i_1 _0630_ (.A0(\u_sender.words[10][5] ),
    .A1(\u_sender.words[11][5] ),
    .S(net118),
    .Y(_0337_));
 sky130_fd_sc_hd__o22ai_1 _0631_ (.A1(_0256_),
    .A2(_0335_),
    .B1(_0337_),
    .B2(_0261_),
    .Y(_0338_));
 sky130_fd_sc_hd__mux2i_1 _0632_ (.A0(\u_sender.words[8][5] ),
    .A1(\u_sender.words[9][5] ),
    .S(net118),
    .Y(_0339_));
 sky130_fd_sc_hd__nor2_1 _0633_ (.A(_0266_),
    .B(_0339_),
    .Y(_0340_));
 sky130_fd_sc_hd__mux2i_1 _0634_ (.A0(\u_sender.words[14][5] ),
    .A1(\u_sender.words[15][5] ),
    .S(net118),
    .Y(_0341_));
 sky130_fd_sc_hd__o21ai_0 _0635_ (.A1(_0273_),
    .A2(_0341_),
    .B1(net114),
    .Y(_0342_));
 sky130_fd_sc_hd__o32ai_1 _0636_ (.A1(_0338_),
    .A2(_0340_),
    .A3(_0342_),
    .B1(\cdc_data[5] ),
    .B2(net120),
    .Y(_0343_));
 sky130_fd_sc_hd__a21oi_1 _0637_ (.A1(net113),
    .A2(_0334_),
    .B1(_0343_),
    .Y(_0042_));
 sky130_fd_sc_hd__mux4_2 _0638_ (.A0(\u_sender.words[8][6] ),
    .A1(\u_sender.words[9][6] ),
    .A2(\u_sender.words[10][6] ),
    .A3(\u_sender.words[11][6] ),
    .S0(net117),
    .S1(net116),
    .X(_0344_));
 sky130_fd_sc_hd__mux4_2 _0639_ (.A0(\u_sender.words[12][6] ),
    .A1(\u_sender.words[13][6] ),
    .A2(\u_sender.words[14][6] ),
    .A3(\u_sender.words[15][6] ),
    .S0(net117),
    .S1(net116),
    .X(_0345_));
 sky130_fd_sc_hd__mux2i_1 _0640_ (.A0(_0344_),
    .A1(_0345_),
    .S(\u_sender.transfer_index[2] ),
    .Y(_0346_));
 sky130_fd_sc_hd__mux2i_1 _0641_ (.A0(\u_sender.words[4][6] ),
    .A1(\u_sender.words[5][6] ),
    .S(net119),
    .Y(_0347_));
 sky130_fd_sc_hd__mux2i_1 _0642_ (.A0(\u_sender.words[2][6] ),
    .A1(\u_sender.words[3][6] ),
    .S(net118),
    .Y(_0348_));
 sky130_fd_sc_hd__o22ai_1 _0643_ (.A1(_0256_),
    .A2(_0347_),
    .B1(_0348_),
    .B2(_0261_),
    .Y(_0349_));
 sky130_fd_sc_hd__mux2i_1 _0644_ (.A0(\u_sender.words[0][6] ),
    .A1(\u_sender.words[1][6] ),
    .S(net117),
    .Y(_0350_));
 sky130_fd_sc_hd__nor2_1 _0645_ (.A(_0266_),
    .B(_0350_),
    .Y(_0351_));
 sky130_fd_sc_hd__mux2i_1 _0646_ (.A0(\u_sender.words[6][6] ),
    .A1(\u_sender.words[7][6] ),
    .S(net119),
    .Y(_0352_));
 sky130_fd_sc_hd__o21ai_0 _0647_ (.A1(_0273_),
    .A2(_0352_),
    .B1(net113),
    .Y(_0353_));
 sky130_fd_sc_hd__o32ai_1 _0648_ (.A1(_0349_),
    .A2(_0351_),
    .A3(_0353_),
    .B1(\cdc_data[6] ),
    .B2(net120),
    .Y(_0354_));
 sky130_fd_sc_hd__a21oi_1 _0649_ (.A1(net114),
    .A2(_0346_),
    .B1(_0354_),
    .Y(_0041_));
 sky130_fd_sc_hd__mux4_2 _0650_ (.A0(\u_sender.words[0][7] ),
    .A1(\u_sender.words[1][7] ),
    .A2(\u_sender.words[2][7] ),
    .A3(\u_sender.words[3][7] ),
    .S0(net119),
    .S1(net116),
    .X(_0355_));
 sky130_fd_sc_hd__mux4_2 _0651_ (.A0(\u_sender.words[4][7] ),
    .A1(\u_sender.words[5][7] ),
    .A2(\u_sender.words[6][7] ),
    .A3(\u_sender.words[7][7] ),
    .S0(net119),
    .S1(net116),
    .X(_0356_));
 sky130_fd_sc_hd__mux2i_1 _0652_ (.A0(_0355_),
    .A1(_0356_),
    .S(net115),
    .Y(_0357_));
 sky130_fd_sc_hd__mux2i_1 _0653_ (.A0(\u_sender.words[12][7] ),
    .A1(\u_sender.words[13][7] ),
    .S(net118),
    .Y(_0358_));
 sky130_fd_sc_hd__mux2i_1 _0654_ (.A0(\u_sender.words[10][7] ),
    .A1(\u_sender.words[11][7] ),
    .S(net118),
    .Y(_0359_));
 sky130_fd_sc_hd__o22ai_1 _0655_ (.A1(_0256_),
    .A2(_0358_),
    .B1(_0359_),
    .B2(_0261_),
    .Y(_0360_));
 sky130_fd_sc_hd__mux2i_1 _0656_ (.A0(\u_sender.words[8][7] ),
    .A1(\u_sender.words[9][7] ),
    .S(net118),
    .Y(_0361_));
 sky130_fd_sc_hd__nor2_1 _0657_ (.A(_0266_),
    .B(_0361_),
    .Y(_0362_));
 sky130_fd_sc_hd__mux2i_1 _0658_ (.A0(\u_sender.words[14][7] ),
    .A1(\u_sender.words[15][7] ),
    .S(net118),
    .Y(_0363_));
 sky130_fd_sc_hd__o21ai_0 _0659_ (.A1(_0273_),
    .A2(_0363_),
    .B1(net114),
    .Y(_0364_));
 sky130_fd_sc_hd__o32ai_1 _0660_ (.A1(_0360_),
    .A2(_0362_),
    .A3(_0364_),
    .B1(\cdc_data[7] ),
    .B2(net120),
    .Y(_0365_));
 sky130_fd_sc_hd__a21oi_1 _0661_ (.A1(net113),
    .A2(_0357_),
    .B1(_0365_),
    .Y(_0040_));
 sky130_fd_sc_hd__mux4_2 _0662_ (.A0(\u_sender.words[0][8] ),
    .A1(\u_sender.words[1][8] ),
    .A2(\u_sender.words[2][8] ),
    .A3(\u_sender.words[3][8] ),
    .S0(net119),
    .S1(net116),
    .X(_0366_));
 sky130_fd_sc_hd__mux4_2 _0663_ (.A0(\u_sender.words[4][8] ),
    .A1(\u_sender.words[5][8] ),
    .A2(\u_sender.words[6][8] ),
    .A3(\u_sender.words[7][8] ),
    .S0(net119),
    .S1(net116),
    .X(_0367_));
 sky130_fd_sc_hd__mux2i_1 _0664_ (.A0(_0366_),
    .A1(_0367_),
    .S(net115),
    .Y(_0368_));
 sky130_fd_sc_hd__mux2i_1 _0665_ (.A0(\u_sender.words[12][8] ),
    .A1(\u_sender.words[13][8] ),
    .S(net117),
    .Y(_0369_));
 sky130_fd_sc_hd__mux2i_1 _0666_ (.A0(\u_sender.words[10][8] ),
    .A1(\u_sender.words[11][8] ),
    .S(net117),
    .Y(_0370_));
 sky130_fd_sc_hd__o22ai_1 _0667_ (.A1(_0256_),
    .A2(_0369_),
    .B1(_0370_),
    .B2(_0261_),
    .Y(_0371_));
 sky130_fd_sc_hd__mux2i_1 _0668_ (.A0(\u_sender.words[8][8] ),
    .A1(\u_sender.words[9][8] ),
    .S(net117),
    .Y(_0372_));
 sky130_fd_sc_hd__nor2_1 _0669_ (.A(_0266_),
    .B(_0372_),
    .Y(_0373_));
 sky130_fd_sc_hd__mux2i_1 _0670_ (.A0(\u_sender.words[14][8] ),
    .A1(\u_sender.words[15][8] ),
    .S(net117),
    .Y(_0374_));
 sky130_fd_sc_hd__o21ai_0 _0671_ (.A1(_0273_),
    .A2(_0374_),
    .B1(net114),
    .Y(_0375_));
 sky130_fd_sc_hd__o32ai_1 _0672_ (.A1(_0371_),
    .A2(_0373_),
    .A3(_0375_),
    .B1(\cdc_data[8] ),
    .B2(net120),
    .Y(_0376_));
 sky130_fd_sc_hd__a21oi_1 _0673_ (.A1(net113),
    .A2(_0368_),
    .B1(_0376_),
    .Y(_0039_));
 sky130_fd_sc_hd__mux4_2 _0674_ (.A0(\u_sender.words[8][9] ),
    .A1(\u_sender.words[9][9] ),
    .A2(\u_sender.words[10][9] ),
    .A3(\u_sender.words[11][9] ),
    .S0(net118),
    .S1(net116),
    .X(_0377_));
 sky130_fd_sc_hd__mux4_2 _0675_ (.A0(\u_sender.words[12][9] ),
    .A1(\u_sender.words[13][9] ),
    .A2(\u_sender.words[14][9] ),
    .A3(\u_sender.words[15][9] ),
    .S0(net118),
    .S1(net116),
    .X(_0378_));
 sky130_fd_sc_hd__mux2i_1 _0676_ (.A0(_0377_),
    .A1(_0378_),
    .S(\u_sender.transfer_index[2] ),
    .Y(_0379_));
 sky130_fd_sc_hd__mux2i_1 _0677_ (.A0(\u_sender.words[4][9] ),
    .A1(\u_sender.words[5][9] ),
    .S(net119),
    .Y(_0380_));
 sky130_fd_sc_hd__mux2i_1 _0678_ (.A0(\u_sender.words[2][9] ),
    .A1(\u_sender.words[3][9] ),
    .S(net119),
    .Y(_0381_));
 sky130_fd_sc_hd__o22ai_1 _0679_ (.A1(_0256_),
    .A2(_0380_),
    .B1(_0381_),
    .B2(_0261_),
    .Y(_0382_));
 sky130_fd_sc_hd__mux2i_1 _0680_ (.A0(\u_sender.words[0][9] ),
    .A1(\u_sender.words[1][9] ),
    .S(net118),
    .Y(_0383_));
 sky130_fd_sc_hd__nor2_1 _0681_ (.A(_0266_),
    .B(_0383_),
    .Y(_0384_));
 sky130_fd_sc_hd__mux2i_1 _0682_ (.A0(\u_sender.words[6][9] ),
    .A1(\u_sender.words[7][9] ),
    .S(net119),
    .Y(_0385_));
 sky130_fd_sc_hd__o21ai_0 _0683_ (.A1(_0273_),
    .A2(_0385_),
    .B1(net113),
    .Y(_0386_));
 sky130_fd_sc_hd__o32ai_1 _0684_ (.A1(_0382_),
    .A2(_0384_),
    .A3(_0386_),
    .B1(\cdc_data[9] ),
    .B2(net120),
    .Y(_0387_));
 sky130_fd_sc_hd__a21oi_1 _0685_ (.A1(net114),
    .A2(_0379_),
    .B1(_0387_),
    .Y(_0038_));
 sky130_fd_sc_hd__mux4_2 _0686_ (.A0(\u_sender.words[8][10] ),
    .A1(\u_sender.words[9][10] ),
    .A2(\u_sender.words[10][10] ),
    .A3(\u_sender.words[11][10] ),
    .S0(net118),
    .S1(net116),
    .X(_0388_));
 sky130_fd_sc_hd__mux4_2 _0687_ (.A0(\u_sender.words[12][10] ),
    .A1(\u_sender.words[13][10] ),
    .A2(\u_sender.words[14][10] ),
    .A3(\u_sender.words[15][10] ),
    .S0(net118),
    .S1(net116),
    .X(_0389_));
 sky130_fd_sc_hd__mux2i_1 _0688_ (.A0(_0388_),
    .A1(_0389_),
    .S(\u_sender.transfer_index[2] ),
    .Y(_0390_));
 sky130_fd_sc_hd__mux2i_1 _0689_ (.A0(\u_sender.words[4][10] ),
    .A1(\u_sender.words[5][10] ),
    .S(net119),
    .Y(_0391_));
 sky130_fd_sc_hd__mux2i_1 _0690_ (.A0(\u_sender.words[2][10] ),
    .A1(\u_sender.words[3][10] ),
    .S(net119),
    .Y(_0392_));
 sky130_fd_sc_hd__o22ai_1 _0691_ (.A1(_0256_),
    .A2(_0391_),
    .B1(_0392_),
    .B2(_0261_),
    .Y(_0393_));
 sky130_fd_sc_hd__mux2i_1 _0692_ (.A0(\u_sender.words[0][10] ),
    .A1(\u_sender.words[1][10] ),
    .S(net118),
    .Y(_0394_));
 sky130_fd_sc_hd__nor2_1 _0693_ (.A(_0266_),
    .B(_0394_),
    .Y(_0395_));
 sky130_fd_sc_hd__mux2i_1 _0694_ (.A0(\u_sender.words[6][10] ),
    .A1(\u_sender.words[7][10] ),
    .S(net119),
    .Y(_0396_));
 sky130_fd_sc_hd__o21ai_0 _0695_ (.A1(_0273_),
    .A2(_0396_),
    .B1(net113),
    .Y(_0397_));
 sky130_fd_sc_hd__o32ai_1 _0696_ (.A1(_0393_),
    .A2(_0395_),
    .A3(_0397_),
    .B1(\cdc_data[10] ),
    .B2(net120),
    .Y(_0398_));
 sky130_fd_sc_hd__a21oi_1 _0697_ (.A1(net114),
    .A2(_0390_),
    .B1(_0398_),
    .Y(_0037_));
 sky130_fd_sc_hd__mux4_2 _0698_ (.A0(\u_sender.words[0][11] ),
    .A1(\u_sender.words[1][11] ),
    .A2(\u_sender.words[2][11] ),
    .A3(\u_sender.words[3][11] ),
    .S0(net119),
    .S1(net116),
    .X(_0399_));
 sky130_fd_sc_hd__mux4_2 _0699_ (.A0(\u_sender.words[4][11] ),
    .A1(\u_sender.words[5][11] ),
    .A2(\u_sender.words[6][11] ),
    .A3(\u_sender.words[7][11] ),
    .S0(net119),
    .S1(net116),
    .X(_0400_));
 sky130_fd_sc_hd__mux2i_1 _0700_ (.A0(_0399_),
    .A1(_0400_),
    .S(net115),
    .Y(_0401_));
 sky130_fd_sc_hd__mux2i_1 _0701_ (.A0(\u_sender.words[12][11] ),
    .A1(\u_sender.words[13][11] ),
    .S(net117),
    .Y(_0402_));
 sky130_fd_sc_hd__mux2i_1 _0702_ (.A0(\u_sender.words[10][11] ),
    .A1(\u_sender.words[11][11] ),
    .S(net117),
    .Y(_0403_));
 sky130_fd_sc_hd__o22ai_1 _0703_ (.A1(_0256_),
    .A2(_0402_),
    .B1(_0403_),
    .B2(_0261_),
    .Y(_0404_));
 sky130_fd_sc_hd__mux2i_1 _0704_ (.A0(\u_sender.words[8][11] ),
    .A1(\u_sender.words[9][11] ),
    .S(net117),
    .Y(_0405_));
 sky130_fd_sc_hd__nor2_1 _0705_ (.A(_0266_),
    .B(_0405_),
    .Y(_0406_));
 sky130_fd_sc_hd__mux2i_1 _0706_ (.A0(\u_sender.words[14][11] ),
    .A1(\u_sender.words[15][11] ),
    .S(net117),
    .Y(_0407_));
 sky130_fd_sc_hd__o21ai_0 _0707_ (.A1(_0273_),
    .A2(_0407_),
    .B1(net114),
    .Y(_0408_));
 sky130_fd_sc_hd__o32ai_1 _0708_ (.A1(_0404_),
    .A2(_0406_),
    .A3(_0408_),
    .B1(\cdc_data[11] ),
    .B2(net120),
    .Y(_0409_));
 sky130_fd_sc_hd__a21oi_1 _0709_ (.A1(net113),
    .A2(_0401_),
    .B1(_0409_),
    .Y(_0036_));
 sky130_fd_sc_hd__mux4_2 _0710_ (.A0(\u_sender.words[8][12] ),
    .A1(\u_sender.words[9][12] ),
    .A2(\u_sender.words[10][12] ),
    .A3(\u_sender.words[11][12] ),
    .S0(net118),
    .S1(net116),
    .X(_0410_));
 sky130_fd_sc_hd__mux4_2 _0711_ (.A0(\u_sender.words[12][12] ),
    .A1(\u_sender.words[13][12] ),
    .A2(\u_sender.words[14][12] ),
    .A3(\u_sender.words[15][12] ),
    .S0(net118),
    .S1(net116),
    .X(_0411_));
 sky130_fd_sc_hd__mux2i_1 _0712_ (.A0(_0410_),
    .A1(_0411_),
    .S(\u_sender.transfer_index[2] ),
    .Y(_0412_));
 sky130_fd_sc_hd__mux2i_1 _0713_ (.A0(\u_sender.words[4][12] ),
    .A1(\u_sender.words[5][12] ),
    .S(net119),
    .Y(_0413_));
 sky130_fd_sc_hd__mux2i_1 _0714_ (.A0(\u_sender.words[2][12] ),
    .A1(\u_sender.words[3][12] ),
    .S(net119),
    .Y(_0414_));
 sky130_fd_sc_hd__o22ai_1 _0715_ (.A1(_0256_),
    .A2(_0413_),
    .B1(_0414_),
    .B2(_0261_),
    .Y(_0415_));
 sky130_fd_sc_hd__mux2i_1 _0716_ (.A0(\u_sender.words[0][12] ),
    .A1(\u_sender.words[1][12] ),
    .S(net119),
    .Y(_0416_));
 sky130_fd_sc_hd__nor2_1 _0717_ (.A(_0266_),
    .B(_0416_),
    .Y(_0417_));
 sky130_fd_sc_hd__mux2i_1 _0718_ (.A0(\u_sender.words[6][12] ),
    .A1(\u_sender.words[7][12] ),
    .S(net119),
    .Y(_0418_));
 sky130_fd_sc_hd__o21ai_0 _0719_ (.A1(_0273_),
    .A2(_0418_),
    .B1(net113),
    .Y(_0419_));
 sky130_fd_sc_hd__o32ai_1 _0720_ (.A1(_0415_),
    .A2(_0417_),
    .A3(_0419_),
    .B1(\cdc_data[12] ),
    .B2(net120),
    .Y(_0420_));
 sky130_fd_sc_hd__a21oi_1 _0721_ (.A1(net114),
    .A2(_0412_),
    .B1(_0420_),
    .Y(_0035_));
 sky130_fd_sc_hd__mux4_2 _0722_ (.A0(\u_sender.words[8][13] ),
    .A1(\u_sender.words[9][13] ),
    .A2(\u_sender.words[10][13] ),
    .A3(\u_sender.words[11][13] ),
    .S0(net117),
    .S1(net116),
    .X(_0421_));
 sky130_fd_sc_hd__mux4_2 _0723_ (.A0(\u_sender.words[12][13] ),
    .A1(\u_sender.words[13][13] ),
    .A2(\u_sender.words[14][13] ),
    .A3(\u_sender.words[15][13] ),
    .S0(net117),
    .S1(net116),
    .X(_0422_));
 sky130_fd_sc_hd__mux2i_1 _0724_ (.A0(_0421_),
    .A1(_0422_),
    .S(net115),
    .Y(_0423_));
 sky130_fd_sc_hd__mux2i_1 _0725_ (.A0(\u_sender.words[4][13] ),
    .A1(\u_sender.words[5][13] ),
    .S(net119),
    .Y(_0424_));
 sky130_fd_sc_hd__mux2i_1 _0726_ (.A0(\u_sender.words[2][13] ),
    .A1(\u_sender.words[3][13] ),
    .S(net119),
    .Y(_0425_));
 sky130_fd_sc_hd__o22ai_1 _0727_ (.A1(_0256_),
    .A2(_0424_),
    .B1(_0425_),
    .B2(_0261_),
    .Y(_0426_));
 sky130_fd_sc_hd__mux2i_1 _0728_ (.A0(\u_sender.words[0][13] ),
    .A1(\u_sender.words[1][13] ),
    .S(net119),
    .Y(_0427_));
 sky130_fd_sc_hd__nor2_1 _0729_ (.A(_0266_),
    .B(_0427_),
    .Y(_0428_));
 sky130_fd_sc_hd__mux2i_1 _0730_ (.A0(\u_sender.words[6][13] ),
    .A1(\u_sender.words[7][13] ),
    .S(net119),
    .Y(_0429_));
 sky130_fd_sc_hd__o21ai_0 _0731_ (.A1(_0273_),
    .A2(_0429_),
    .B1(net113),
    .Y(_0430_));
 sky130_fd_sc_hd__o32ai_1 _0732_ (.A1(_0426_),
    .A2(_0428_),
    .A3(_0430_),
    .B1(\cdc_data[13] ),
    .B2(net120),
    .Y(_0431_));
 sky130_fd_sc_hd__a21oi_1 _0733_ (.A1(net114),
    .A2(_0423_),
    .B1(_0431_),
    .Y(_0034_));
 sky130_fd_sc_hd__mux4_2 _0734_ (.A0(\u_sender.words[0][14] ),
    .A1(\u_sender.words[1][14] ),
    .A2(\u_sender.words[2][14] ),
    .A3(\u_sender.words[3][14] ),
    .S0(net119),
    .S1(net116),
    .X(_0432_));
 sky130_fd_sc_hd__mux4_2 _0735_ (.A0(\u_sender.words[4][14] ),
    .A1(\u_sender.words[5][14] ),
    .A2(\u_sender.words[6][14] ),
    .A3(\u_sender.words[7][14] ),
    .S0(net119),
    .S1(net116),
    .X(_0433_));
 sky130_fd_sc_hd__mux2i_1 _0736_ (.A0(_0432_),
    .A1(_0433_),
    .S(net115),
    .Y(_0434_));
 sky130_fd_sc_hd__mux2i_1 _0737_ (.A0(\u_sender.words[12][14] ),
    .A1(\u_sender.words[13][14] ),
    .S(net118),
    .Y(_0435_));
 sky130_fd_sc_hd__mux2i_1 _0738_ (.A0(\u_sender.words[10][14] ),
    .A1(\u_sender.words[11][14] ),
    .S(net118),
    .Y(_0436_));
 sky130_fd_sc_hd__o22ai_1 _0739_ (.A1(_0256_),
    .A2(_0435_),
    .B1(_0436_),
    .B2(_0261_),
    .Y(_0437_));
 sky130_fd_sc_hd__mux2i_1 _0740_ (.A0(\u_sender.words[8][14] ),
    .A1(\u_sender.words[9][14] ),
    .S(net117),
    .Y(_0438_));
 sky130_fd_sc_hd__nor2_1 _0741_ (.A(_0266_),
    .B(_0438_),
    .Y(_0439_));
 sky130_fd_sc_hd__mux2i_1 _0742_ (.A0(\u_sender.words[14][14] ),
    .A1(\u_sender.words[15][14] ),
    .S(net118),
    .Y(_0440_));
 sky130_fd_sc_hd__o21ai_0 _0743_ (.A1(_0273_),
    .A2(_0440_),
    .B1(net114),
    .Y(_0441_));
 sky130_fd_sc_hd__o32ai_1 _0744_ (.A1(_0437_),
    .A2(_0439_),
    .A3(_0441_),
    .B1(\cdc_data[14] ),
    .B2(net120),
    .Y(_0442_));
 sky130_fd_sc_hd__a21oi_1 _0745_ (.A1(net113),
    .A2(_0434_),
    .B1(_0442_),
    .Y(_0033_));
 sky130_fd_sc_hd__inv_1 _0746_ (.A(\u_reset_a.second_stage ),
    .Y(_0030_));
 sky130_fd_sc_hd__nand3_2 _0748_ (.A(\u_sender.input_index[3] ),
    .B(\u_sender.input_index[2] ),
    .C(_0017_),
    .Y(_0444_));
 sky130_fd_sc_hd__a21boi_0 _0749_ (.A1(net18),
    .A2(_0444_),
    .B1_N(\u_sender.state[0] ),
    .Y(_0445_));
 sky130_fd_sc_hd__nor2_1 _0750_ (.A(\u_sender.state[2] ),
    .B(\u_sender.state[5] ),
    .Y(_0446_));
 sky130_fd_sc_hd__nor2_1 _0751_ (.A(net120),
    .B(\u_sender.state[4] ),
    .Y(_0447_));
 sky130_fd_sc_hd__nand3b_1 _0752_ (.A_N(\u_sender.state[1] ),
    .B(_0446_),
    .C(_0447_),
    .Y(_0448_));
 sky130_fd_sc_hd__nand3_1 _0754_ (.A(\u_sender.input_index[2] ),
    .B(\u_sender.input_index[0] ),
    .C(\u_sender.input_index[1] ),
    .Y(_0450_));
 sky130_fd_sc_hd__o31ai_1 _0755_ (.A1(_0445_),
    .A2(_0448_),
    .A3(_0450_),
    .B1(\u_sender.input_index[3] ),
    .Y(_0451_));
 sky130_fd_sc_hd__or4_1 _0756_ (.A(\u_sender.input_index[3] ),
    .B(_0445_),
    .C(_0448_),
    .D(_0450_),
    .X(_0452_));
 sky130_fd_sc_hd__nor4_1 _0757_ (.A(net120),
    .B(\u_sender.state[1] ),
    .C(\u_sender.state[0] ),
    .D(\u_sender.state[4] ),
    .Y(_0453_));
 sky130_fd_sc_hd__nand2_1 _0758_ (.A(_0446_),
    .B(_0453_),
    .Y(_0454_));
 sky130_fd_sc_hd__a21boi_0 _0759_ (.A1(_0451_),
    .A2(_0452_),
    .B1_N(_0454_),
    .Y(_0068_));
 sky130_fd_sc_hd__nand3_1 _0760_ (.A(_0019_),
    .B(\u_sender.transfer_index[3] ),
    .C(net115),
    .Y(_0455_));
 sky130_fd_sc_hd__nor4_4 _0761_ (.A(\u_sender.state[2] ),
    .B(\u_sender.state[0] ),
    .C(\u_ack.settled ),
    .D(\u_sender.state[5] ),
    .Y(_0456_));
 sky130_fd_sc_hd__nand3_2 _0762_ (.A(_0447_),
    .B(_0455_),
    .C(_0456_),
    .Y(_0457_));
 sky130_fd_sc_hd__nand3_1 _0763_ (.A(net115),
    .B(net116),
    .C(net117),
    .Y(_0458_));
 sky130_fd_sc_hd__o21ai_0 _0764_ (.A1(_0457_),
    .A2(_0458_),
    .B1(\u_sender.transfer_index[3] ),
    .Y(_0459_));
 sky130_fd_sc_hd__or3_1 _0765_ (.A(\u_sender.transfer_index[3] ),
    .B(_0457_),
    .C(_0458_),
    .X(_0460_));
 sky130_fd_sc_hd__a21boi_1 _0766_ (.A1(_0459_),
    .A2(_0460_),
    .B1_N(_0454_),
    .Y(_0067_));
 sky130_fd_sc_hd__inv_1 _0767_ (.A(\u_req.settled ),
    .Y(_0461_));
 sky130_fd_sc_hd__inv_1 _0768_ (.A(\u_receiver.state[2] ),
    .Y(_0462_));
 sky130_fd_sc_hd__a21oi_1 _0769_ (.A1(\u_receiver.state[0] ),
    .A2(_0462_),
    .B1(ack),
    .Y(_0463_));
 sky130_fd_sc_hd__o21ai_0 _0770_ (.A1(\u_receiver.state[0] ),
    .A2(_0462_),
    .B1(ack),
    .Y(_0464_));
 sky130_fd_sc_hd__o21ai_0 _0771_ (.A1(_0461_),
    .A2(_0463_),
    .B1(_0464_),
    .Y(_0066_));
 sky130_fd_sc_hd__nand2b_1 _0772_ (.A_N(\u_ack.settled ),
    .B(\u_sender.state[5] ),
    .Y(_0465_));
 sky130_fd_sc_hd__nand2_1 _0773_ (.A(_0453_),
    .B(_0465_),
    .Y(_0466_));
 sky130_fd_sc_hd__mux2_2 _0774_ (.A0(\u_sender.state[2] ),
    .A1(req),
    .S(_0466_),
    .X(_0065_));
 sky130_fd_sc_hd__inv_1 _0775_ (.A(\u_receiver.receive_index[0] ),
    .Y(_0000_));
 sky130_fd_sc_hd__inv_1 _0776_ (.A(\u_sender.input_index[0] ),
    .Y(_0011_));
 sky130_fd_sc_hd__and3_1 _0778_ (.A(net121),
    .B(\u_receiver.output_index[3] ),
    .C(_0008_),
    .X(_0468_));
 sky130_fd_sc_hd__nand2_1 _0779_ (.A(net19),
    .B(\u_receiver.state[1] ),
    .Y(_0469_));
 sky130_fd_sc_hd__nand2_1 _0781_ (.A(net121),
    .B(net123),
    .Y(_0471_));
 sky130_fd_sc_hd__nor4b_1 _0784_ (.A(_0468_),
    .B(_0469_),
    .C(_0471_),
    .D_N(net125),
    .Y(_0474_));
 sky130_fd_sc_hd__xor2_1 _0785_ (.A(\u_receiver.output_index[3] ),
    .B(_0474_),
    .X(_0064_));
 sky130_fd_sc_hd__nand3_1 _0788_ (.A(\u_receiver.receive_index[3] ),
    .B(\u_receiver.receive_index[2] ),
    .C(_0006_),
    .Y(_0477_));
 sky130_fd_sc_hd__nand2_1 _0789_ (.A(\u_req.settled ),
    .B(\u_receiver.state[0] ),
    .Y(_0478_));
 sky130_fd_sc_hd__o21bai_1 _0790_ (.A1(_0477_),
    .A2(_0478_),
    .B1_N(net40),
    .Y(_0063_));
 sky130_fd_sc_hd__inv_1 _0791_ (.A(\u_reset_b.second_stage ),
    .Y(_0031_));
 sky130_fd_sc_hd__a31o_2 _0792_ (.A1(net19),
    .A2(\u_receiver.state[1] ),
    .A3(_0468_),
    .B1(net38),
    .X(_0062_));
 sky130_fd_sc_hd__nand3_1 _0793_ (.A(_0461_),
    .B(\u_receiver.state[2] ),
    .C(_0477_),
    .Y(_0479_));
 sky130_fd_sc_hd__nand3_1 _0794_ (.A(\u_receiver.receive_index[0] ),
    .B(\u_receiver.receive_index[2] ),
    .C(\u_receiver.receive_index[1] ),
    .Y(_0480_));
 sky130_fd_sc_hd__nor2_1 _0795_ (.A(_0479_),
    .B(_0480_),
    .Y(_0481_));
 sky130_fd_sc_hd__xor2_1 _0796_ (.A(\u_receiver.receive_index[3] ),
    .B(_0481_),
    .X(_0061_));
 sky130_fd_sc_hd__mux4_2 _0797_ (.A0(\u_sender.words[0][15] ),
    .A1(\u_sender.words[1][15] ),
    .A2(\u_sender.words[2][15] ),
    .A3(\u_sender.words[3][15] ),
    .S0(net119),
    .S1(net116),
    .X(_0482_));
 sky130_fd_sc_hd__mux4_2 _0798_ (.A0(\u_sender.words[4][15] ),
    .A1(\u_sender.words[5][15] ),
    .A2(\u_sender.words[6][15] ),
    .A3(\u_sender.words[7][15] ),
    .S0(net119),
    .S1(net116),
    .X(_0483_));
 sky130_fd_sc_hd__mux2i_1 _0799_ (.A0(_0482_),
    .A1(_0483_),
    .S(net115),
    .Y(_0484_));
 sky130_fd_sc_hd__mux2i_1 _0800_ (.A0(\u_sender.words[12][15] ),
    .A1(\u_sender.words[13][15] ),
    .S(net118),
    .Y(_0485_));
 sky130_fd_sc_hd__mux2i_1 _0801_ (.A0(\u_sender.words[10][15] ),
    .A1(\u_sender.words[11][15] ),
    .S(net118),
    .Y(_0486_));
 sky130_fd_sc_hd__o22ai_1 _0802_ (.A1(_0256_),
    .A2(_0485_),
    .B1(_0486_),
    .B2(_0261_),
    .Y(_0487_));
 sky130_fd_sc_hd__mux2i_1 _0803_ (.A0(\u_sender.words[8][15] ),
    .A1(\u_sender.words[9][15] ),
    .S(net117),
    .Y(_0488_));
 sky130_fd_sc_hd__nor2_1 _0804_ (.A(_0266_),
    .B(_0488_),
    .Y(_0489_));
 sky130_fd_sc_hd__mux2i_1 _0805_ (.A0(\u_sender.words[14][15] ),
    .A1(\u_sender.words[15][15] ),
    .S(net118),
    .Y(_0490_));
 sky130_fd_sc_hd__o21ai_0 _0806_ (.A1(_0273_),
    .A2(_0490_),
    .B1(net114),
    .Y(_0491_));
 sky130_fd_sc_hd__o32ai_1 _0807_ (.A1(_0487_),
    .A2(_0489_),
    .A3(_0491_),
    .B1(\cdc_data[15] ),
    .B2(net120),
    .Y(_0492_));
 sky130_fd_sc_hd__a21oi_1 _0808_ (.A1(net113),
    .A2(_0484_),
    .B1(_0492_),
    .Y(_0060_));
 sky130_fd_sc_hd__xnor2_1 _0809_ (.A(\u_receiver.receive_index[0] ),
    .B(_0479_),
    .Y(_0059_));
 sky130_fd_sc_hd__mux2_2 _0810_ (.A0(_0003_),
    .A1(\u_receiver.receive_index[1] ),
    .S(_0479_),
    .X(_0058_));
 sky130_fd_sc_hd__inv_1 _0811_ (.A(_0007_),
    .Y(_0493_));
 sky130_fd_sc_hd__nor2_1 _0812_ (.A(_0493_),
    .B(_0479_),
    .Y(_0494_));
 sky130_fd_sc_hd__xor2_1 _0813_ (.A(\u_receiver.receive_index[2] ),
    .B(_0494_),
    .X(_0057_));
 sky130_fd_sc_hd__nand2_1 _0814_ (.A(\u_sender.state[0] ),
    .B(net18),
    .Y(_0495_));
 sky130_fd_sc_hd__nor2_1 _0815_ (.A(\u_reset_a.second_stage ),
    .B(_0495_),
    .Y(_0496_));
 sky130_fd_sc_hd__nand2_1 _0816_ (.A(_0018_),
    .B(_0496_),
    .Y(_0497_));
 sky130_fd_sc_hd__nand2b_1 _0817_ (.A_N(\u_sender.input_index[3] ),
    .B(\u_sender.input_index[2] ),
    .Y(_0498_));
 sky130_fd_sc_hd__nor2_2 _0818_ (.A(_0497_),
    .B(_0498_),
    .Y(_0098_));
 sky130_fd_sc_hd__nand2_1 _0819_ (.A(_0015_),
    .B(_0496_),
    .Y(_0499_));
 sky130_fd_sc_hd__nor3_2 _0820_ (.A(\u_sender.input_index[3] ),
    .B(\u_sender.input_index[2] ),
    .C(_0499_),
    .Y(_0093_));
 sky130_fd_sc_hd__nand2_1 _0821_ (.A(_0016_),
    .B(_0496_),
    .Y(_0500_));
 sky130_fd_sc_hd__nand2b_1 _0822_ (.A_N(\u_sender.input_index[2] ),
    .B(\u_sender.input_index[3] ),
    .Y(_0501_));
 sky130_fd_sc_hd__nor2_2 _0823_ (.A(_0500_),
    .B(_0501_),
    .Y(_0100_));
 sky130_fd_sc_hd__nor3_2 _0824_ (.A(\u_sender.input_index[3] ),
    .B(\u_sender.input_index[2] ),
    .C(_0500_),
    .Y(_0092_));
 sky130_fd_sc_hd__nand2_1 _0825_ (.A(\u_sender.input_index[3] ),
    .B(\u_sender.input_index[2] ),
    .Y(_0502_));
 sky130_fd_sc_hd__nor2_2 _0826_ (.A(_0502_),
    .B(_0499_),
    .Y(_0090_));
 sky130_fd_sc_hd__nor2_2 _0827_ (.A(_0498_),
    .B(_0499_),
    .Y(_0097_));
 sky130_fd_sc_hd__nand2_1 _0828_ (.A(_0013_),
    .B(_0496_),
    .Y(_0503_));
 sky130_fd_sc_hd__nor3_2 _0829_ (.A(\u_sender.input_index[3] ),
    .B(\u_sender.input_index[2] ),
    .C(_0503_),
    .Y(_0085_));
 sky130_fd_sc_hd__nor2b_1 _0830_ (.A(\u_reset_b.second_stage ),
    .B_N(\u_receiver.state[1] ),
    .Y(net39));
 sky130_fd_sc_hd__nand2_1 _0831_ (.A(\u_receiver.output_index[3] ),
    .B(net39),
    .Y(_0504_));
 sky130_fd_sc_hd__mux4_1 _0836_ (.A0(\u_receiver.words[8][14] ),
    .A1(\u_receiver.words[9][14] ),
    .A2(\u_receiver.words[10][14] ),
    .A3(\u_receiver.words[11][14] ),
    .S0(net125),
    .S1(net122),
    .X(_0509_));
 sky130_fd_sc_hd__mux4_2 _0839_ (.A0(\u_receiver.words[12][14] ),
    .A1(\u_receiver.words[13][14] ),
    .A2(\u_receiver.words[14][14] ),
    .A3(\u_receiver.words[15][14] ),
    .S0(net125),
    .S1(net122),
    .X(_0512_));
 sky130_fd_sc_hd__mux2i_1 _0841_ (.A0(_0509_),
    .A1(_0512_),
    .S(net121),
    .Y(_0514_));
 sky130_fd_sc_hd__nand2b_1 _0842_ (.A_N(\u_receiver.output_index[3] ),
    .B(net39),
    .Y(_0515_));
 sky130_fd_sc_hd__mux4_1 _0845_ (.A0(\u_receiver.words[0][14] ),
    .A1(\u_receiver.words[1][14] ),
    .A2(\u_receiver.words[2][14] ),
    .A3(\u_receiver.words[3][14] ),
    .S0(net125),
    .S1(net122),
    .X(_0518_));
 sky130_fd_sc_hd__mux4_1 _0846_ (.A0(\u_receiver.words[4][14] ),
    .A1(\u_receiver.words[5][14] ),
    .A2(\u_receiver.words[6][14] ),
    .A3(\u_receiver.words[7][14] ),
    .S0(net125),
    .S1(net122),
    .X(_0519_));
 sky130_fd_sc_hd__mux2i_1 _0848_ (.A0(_0518_),
    .A1(_0519_),
    .S(net121),
    .Y(_0102_));
 sky130_fd_sc_hd__o22ai_1 _0849_ (.A1(_0504_),
    .A2(_0514_),
    .B1(net111),
    .B2(_0102_),
    .Y(net26));
 sky130_fd_sc_hd__nor2_2 _0850_ (.A(_0502_),
    .B(_0503_),
    .Y(_0088_));
 sky130_fd_sc_hd__nand2_1 _0851_ (.A(\u_receiver.receive_index[3] ),
    .B(\u_receiver.receive_index[2] ),
    .Y(_0103_));
 sky130_fd_sc_hd__nor2_1 _0852_ (.A(\u_reset_b.second_stage ),
    .B(_0478_),
    .Y(_0104_));
 sky130_fd_sc_hd__nand2_1 _0853_ (.A(_0007_),
    .B(_0104_),
    .Y(_0105_));
 sky130_fd_sc_hd__nor2_2 _0854_ (.A(_0103_),
    .B(_0105_),
    .Y(_0075_));
 sky130_fd_sc_hd__nand2_1 _0855_ (.A(_0004_),
    .B(_0104_),
    .Y(_0106_));
 sky130_fd_sc_hd__nor2_2 _0856_ (.A(_0103_),
    .B(_0106_),
    .Y(_0074_));
 sky130_fd_sc_hd__nor2_2 _0857_ (.A(_0502_),
    .B(_0497_),
    .Y(_0091_));
 sky130_fd_sc_hd__nand2_1 _0858_ (.A(_0005_),
    .B(_0104_),
    .Y(_0107_));
 sky130_fd_sc_hd__nor2_2 _0859_ (.A(_0103_),
    .B(_0107_),
    .Y(_0073_));
 sky130_fd_sc_hd__nand2_1 _0860_ (.A(_0002_),
    .B(_0104_),
    .Y(_0108_));
 sky130_fd_sc_hd__nor2_2 _0861_ (.A(_0103_),
    .B(_0108_),
    .Y(_0072_));
 sky130_fd_sc_hd__mux4_1 _0862_ (.A0(\u_receiver.words[8][13] ),
    .A1(\u_receiver.words[9][13] ),
    .A2(\u_receiver.words[10][13] ),
    .A3(\u_receiver.words[11][13] ),
    .S0(net124),
    .S1(net123),
    .X(_0109_));
 sky130_fd_sc_hd__mux4_1 _0863_ (.A0(\u_receiver.words[12][13] ),
    .A1(\u_receiver.words[13][13] ),
    .A2(\u_receiver.words[14][13] ),
    .A3(\u_receiver.words[15][13] ),
    .S0(net124),
    .S1(net123),
    .X(_0110_));
 sky130_fd_sc_hd__mux2i_1 _0864_ (.A0(_0109_),
    .A1(_0110_),
    .S(net121),
    .Y(_0111_));
 sky130_fd_sc_hd__mux4_2 _0867_ (.A0(\u_receiver.words[0][13] ),
    .A1(\u_receiver.words[1][13] ),
    .A2(\u_receiver.words[2][13] ),
    .A3(\u_receiver.words[3][13] ),
    .S0(net125),
    .S1(net123),
    .X(_0114_));
 sky130_fd_sc_hd__mux4_1 _0870_ (.A0(\u_receiver.words[4][13] ),
    .A1(\u_receiver.words[5][13] ),
    .A2(\u_receiver.words[6][13] ),
    .A3(\u_receiver.words[7][13] ),
    .S0(net125),
    .S1(net123),
    .X(_0117_));
 sky130_fd_sc_hd__mux2i_1 _0871_ (.A0(_0114_),
    .A1(_0117_),
    .S(net121),
    .Y(_0118_));
 sky130_fd_sc_hd__o22ai_1 _0873_ (.A1(_0504_),
    .A2(_0111_),
    .B1(_0118_),
    .B2(net111),
    .Y(net25));
 sky130_fd_sc_hd__nand2b_1 _0874_ (.A_N(\u_receiver.receive_index[2] ),
    .B(\u_receiver.receive_index[3] ),
    .Y(_0120_));
 sky130_fd_sc_hd__nor2_4 _0875_ (.A(_0105_),
    .B(_0120_),
    .Y(_0071_));
 sky130_fd_sc_hd__nor2_4 _0876_ (.A(_0106_),
    .B(_0120_),
    .Y(_0070_));
 sky130_fd_sc_hd__nor2_2 _0877_ (.A(_0497_),
    .B(_0501_),
    .Y(_0087_));
 sky130_fd_sc_hd__nor2_2 _0878_ (.A(_0107_),
    .B(_0120_),
    .Y(_0084_));
 sky130_fd_sc_hd__nor2_4 _0879_ (.A(_0108_),
    .B(_0120_),
    .Y(_0083_));
 sky130_fd_sc_hd__nand2b_1 _0880_ (.A_N(\u_receiver.receive_index[3] ),
    .B(\u_receiver.receive_index[2] ),
    .Y(_0121_));
 sky130_fd_sc_hd__nor2_4 _0881_ (.A(_0105_),
    .B(_0121_),
    .Y(_0082_));
 sky130_fd_sc_hd__nor2_2 _0882_ (.A(_0498_),
    .B(_0500_),
    .Y(_0096_));
 sky130_fd_sc_hd__nor2_4 _0883_ (.A(_0106_),
    .B(_0121_),
    .Y(_0081_));
 sky130_fd_sc_hd__nor2_2 _0884_ (.A(_0498_),
    .B(_0503_),
    .Y(_0095_));
 sky130_fd_sc_hd__nor2_4 _0885_ (.A(_0107_),
    .B(_0121_),
    .Y(_0080_));
 sky130_fd_sc_hd__nor2_4 _0886_ (.A(_0108_),
    .B(_0121_),
    .Y(_0079_));
 sky130_fd_sc_hd__nor2_2 _0887_ (.A(_0499_),
    .B(_0501_),
    .Y(_0086_));
 sky130_fd_sc_hd__nor2_2 _0888_ (.A(_0501_),
    .B(_0503_),
    .Y(_0099_));
 sky130_fd_sc_hd__nor3_2 _0889_ (.A(\u_receiver.receive_index[3] ),
    .B(\u_receiver.receive_index[2] ),
    .C(_0105_),
    .Y(_0078_));
 sky130_fd_sc_hd__mux4_1 _0890_ (.A0(\u_receiver.words[8][12] ),
    .A1(\u_receiver.words[9][12] ),
    .A2(\u_receiver.words[10][12] ),
    .A3(\u_receiver.words[11][12] ),
    .S0(net124),
    .S1(net122),
    .X(_0122_));
 sky130_fd_sc_hd__mux4_1 _0891_ (.A0(\u_receiver.words[12][12] ),
    .A1(\u_receiver.words[13][12] ),
    .A2(\u_receiver.words[14][12] ),
    .A3(\u_receiver.words[15][12] ),
    .S0(net124),
    .S1(net122),
    .X(_0123_));
 sky130_fd_sc_hd__mux2i_1 _0892_ (.A0(_0122_),
    .A1(_0123_),
    .S(net121),
    .Y(_0124_));
 sky130_fd_sc_hd__mux4_2 _0893_ (.A0(\u_receiver.words[0][12] ),
    .A1(\u_receiver.words[1][12] ),
    .A2(\u_receiver.words[2][12] ),
    .A3(\u_receiver.words[3][12] ),
    .S0(net124),
    .S1(net122),
    .X(_0125_));
 sky130_fd_sc_hd__mux4_1 _0894_ (.A0(\u_receiver.words[4][12] ),
    .A1(\u_receiver.words[5][12] ),
    .A2(\u_receiver.words[6][12] ),
    .A3(\u_receiver.words[7][12] ),
    .S0(net124),
    .S1(net122),
    .X(_0126_));
 sky130_fd_sc_hd__mux2i_1 _0895_ (.A0(_0125_),
    .A1(_0126_),
    .S(net121),
    .Y(_0127_));
 sky130_fd_sc_hd__o22ai_1 _0896_ (.A1(_0504_),
    .A2(_0124_),
    .B1(_0127_),
    .B2(net111),
    .Y(net24));
 sky130_fd_sc_hd__nor3_2 _0897_ (.A(\u_sender.input_index[3] ),
    .B(\u_sender.input_index[2] ),
    .C(_0497_),
    .Y(_0094_));
 sky130_fd_sc_hd__nor3_2 _0898_ (.A(\u_receiver.receive_index[3] ),
    .B(\u_receiver.receive_index[2] ),
    .C(_0106_),
    .Y(_0077_));
 sky130_fd_sc_hd__nor2_2 _0899_ (.A(_0502_),
    .B(_0500_),
    .Y(_0089_));
 sky130_fd_sc_hd__nor3_2 _0900_ (.A(\u_receiver.receive_index[3] ),
    .B(\u_receiver.receive_index[2] ),
    .C(_0107_),
    .Y(_0076_));
 sky130_fd_sc_hd__mux4_1 _0902_ (.A0(\u_receiver.words[8][11] ),
    .A1(\u_receiver.words[9][11] ),
    .A2(\u_receiver.words[10][11] ),
    .A3(\u_receiver.words[11][11] ),
    .S0(net124),
    .S1(net122),
    .X(_0129_));
 sky130_fd_sc_hd__mux4_1 _0904_ (.A0(\u_receiver.words[12][11] ),
    .A1(\u_receiver.words[13][11] ),
    .A2(\u_receiver.words[14][11] ),
    .A3(\u_receiver.words[15][11] ),
    .S0(net124),
    .S1(net122),
    .X(_0131_));
 sky130_fd_sc_hd__mux2i_1 _0906_ (.A0(_0129_),
    .A1(_0131_),
    .S(net121),
    .Y(_0133_));
 sky130_fd_sc_hd__mux4_2 _0907_ (.A0(\u_receiver.words[0][11] ),
    .A1(\u_receiver.words[1][11] ),
    .A2(\u_receiver.words[2][11] ),
    .A3(\u_receiver.words[3][11] ),
    .S0(net124),
    .S1(net122),
    .X(_0134_));
 sky130_fd_sc_hd__mux4_1 _0908_ (.A0(\u_receiver.words[4][11] ),
    .A1(\u_receiver.words[5][11] ),
    .A2(\u_receiver.words[6][11] ),
    .A3(\u_receiver.words[7][11] ),
    .S0(net124),
    .S1(net122),
    .X(_0135_));
 sky130_fd_sc_hd__mux2i_1 _0909_ (.A0(_0134_),
    .A1(_0135_),
    .S(net121),
    .Y(_0136_));
 sky130_fd_sc_hd__o22ai_1 _0910_ (.A1(_0504_),
    .A2(_0133_),
    .B1(_0136_),
    .B2(net111),
    .Y(net23));
 sky130_fd_sc_hd__nor3_2 _0911_ (.A(\u_receiver.receive_index[3] ),
    .B(\u_receiver.receive_index[2] ),
    .C(_0108_),
    .Y(_0069_));
 sky130_fd_sc_hd__mux4_1 _0912_ (.A0(\u_receiver.words[8][10] ),
    .A1(\u_receiver.words[9][10] ),
    .A2(\u_receiver.words[10][10] ),
    .A3(\u_receiver.words[11][10] ),
    .S0(net124),
    .S1(net123),
    .X(_0137_));
 sky130_fd_sc_hd__mux4_2 _0913_ (.A0(\u_receiver.words[12][10] ),
    .A1(\u_receiver.words[13][10] ),
    .A2(\u_receiver.words[14][10] ),
    .A3(\u_receiver.words[15][10] ),
    .S0(net124),
    .S1(net123),
    .X(_0138_));
 sky130_fd_sc_hd__mux2i_1 _0914_ (.A0(_0137_),
    .A1(_0138_),
    .S(net121),
    .Y(_0139_));
 sky130_fd_sc_hd__mux4_2 _0915_ (.A0(\u_receiver.words[0][10] ),
    .A1(\u_receiver.words[1][10] ),
    .A2(\u_receiver.words[2][10] ),
    .A3(\u_receiver.words[3][10] ),
    .S0(net125),
    .S1(net123),
    .X(_0140_));
 sky130_fd_sc_hd__mux4_1 _0916_ (.A0(\u_receiver.words[4][10] ),
    .A1(\u_receiver.words[5][10] ),
    .A2(\u_receiver.words[6][10] ),
    .A3(\u_receiver.words[7][10] ),
    .S0(net125),
    .S1(net123),
    .X(_0141_));
 sky130_fd_sc_hd__mux2i_1 _0917_ (.A0(_0140_),
    .A1(_0141_),
    .S(net121),
    .Y(_0142_));
 sky130_fd_sc_hd__o22ai_1 _0918_ (.A1(_0504_),
    .A2(_0139_),
    .B1(_0142_),
    .B2(net111),
    .Y(net22));
 sky130_fd_sc_hd__mux4_1 _0919_ (.A0(\u_receiver.words[8][9] ),
    .A1(\u_receiver.words[9][9] ),
    .A2(\u_receiver.words[10][9] ),
    .A3(\u_receiver.words[11][9] ),
    .S0(net124),
    .S1(net123),
    .X(_0143_));
 sky130_fd_sc_hd__mux4_2 _0920_ (.A0(\u_receiver.words[12][9] ),
    .A1(\u_receiver.words[13][9] ),
    .A2(\u_receiver.words[14][9] ),
    .A3(\u_receiver.words[15][9] ),
    .S0(net124),
    .S1(net123),
    .X(_0144_));
 sky130_fd_sc_hd__mux2i_1 _0921_ (.A0(_0143_),
    .A1(_0144_),
    .S(net121),
    .Y(_0145_));
 sky130_fd_sc_hd__mux4_2 _0922_ (.A0(\u_receiver.words[0][9] ),
    .A1(\u_receiver.words[1][9] ),
    .A2(\u_receiver.words[2][9] ),
    .A3(\u_receiver.words[3][9] ),
    .S0(net124),
    .S1(net123),
    .X(_0146_));
 sky130_fd_sc_hd__mux4_1 _0923_ (.A0(\u_receiver.words[4][9] ),
    .A1(\u_receiver.words[5][9] ),
    .A2(\u_receiver.words[6][9] ),
    .A3(\u_receiver.words[7][9] ),
    .S0(net124),
    .S1(net123),
    .X(_0147_));
 sky130_fd_sc_hd__mux2i_1 _0924_ (.A0(_0146_),
    .A1(_0147_),
    .S(net121),
    .Y(_0148_));
 sky130_fd_sc_hd__o22ai_1 _0925_ (.A1(_0504_),
    .A2(_0145_),
    .B1(_0148_),
    .B2(net111),
    .Y(net36));
 sky130_fd_sc_hd__nor2_1 _0926_ (.A(net121),
    .B(_0504_),
    .Y(_0149_));
 sky130_fd_sc_hd__mux4_2 _0927_ (.A0(\u_receiver.words[8][8] ),
    .A1(\u_receiver.words[9][8] ),
    .A2(\u_receiver.words[10][8] ),
    .A3(\u_receiver.words[11][8] ),
    .S0(net125),
    .S1(net122),
    .X(_0150_));
 sky130_fd_sc_hd__nand2b_1 _0928_ (.A_N(net123),
    .B(net121),
    .Y(_0151_));
 sky130_fd_sc_hd__nor2b_1 _0929_ (.A(net124),
    .B_N(\u_receiver.words[4][8] ),
    .Y(_0152_));
 sky130_fd_sc_hd__a211oi_1 _0930_ (.A1(net124),
    .A2(\u_receiver.words[5][8] ),
    .B1(_0151_),
    .C1(_0152_),
    .Y(_0153_));
 sky130_fd_sc_hd__nor2b_1 _0931_ (.A(net125),
    .B_N(\u_receiver.words[6][8] ),
    .Y(_0154_));
 sky130_fd_sc_hd__a211oi_1 _0932_ (.A1(net125),
    .A2(\u_receiver.words[7][8] ),
    .B1(_0471_),
    .C1(_0154_),
    .Y(_0155_));
 sky130_fd_sc_hd__mux4_2 _0933_ (.A0(\u_receiver.words[12][8] ),
    .A1(\u_receiver.words[13][8] ),
    .A2(\u_receiver.words[14][8] ),
    .A3(\u_receiver.words[15][8] ),
    .S0(net124),
    .S1(net122),
    .X(_0156_));
 sky130_fd_sc_hd__inv_1 _0934_ (.A(_0156_),
    .Y(_0157_));
 sky130_fd_sc_hd__o32ai_1 _0935_ (.A1(net111),
    .A2(_0153_),
    .A3(_0155_),
    .B1(_0157_),
    .B2(_0504_),
    .Y(_0158_));
 sky130_fd_sc_hd__mux4_2 _0936_ (.A0(\u_receiver.words[0][8] ),
    .A1(\u_receiver.words[1][8] ),
    .A2(\u_receiver.words[2][8] ),
    .A3(\u_receiver.words[3][8] ),
    .S0(net125),
    .S1(net123),
    .X(_0159_));
 sky130_fd_sc_hd__nor4b_1 _0937_ (.A(net111),
    .B(_0153_),
    .C(_0155_),
    .D_N(_0159_),
    .Y(_0160_));
 sky130_fd_sc_hd__a221o_1 _0938_ (.A1(_0149_),
    .A2(_0150_),
    .B1(_0158_),
    .B2(net121),
    .C1(_0160_),
    .X(net35));
 sky130_fd_sc_hd__mux4_2 _0939_ (.A0(\u_receiver.words[8][7] ),
    .A1(\u_receiver.words[9][7] ),
    .A2(\u_receiver.words[10][7] ),
    .A3(\u_receiver.words[11][7] ),
    .S0(net125),
    .S1(net122),
    .X(_0161_));
 sky130_fd_sc_hd__nor2b_1 _0940_ (.A(net124),
    .B_N(\u_receiver.words[4][7] ),
    .Y(_0162_));
 sky130_fd_sc_hd__a211oi_1 _0941_ (.A1(net124),
    .A2(\u_receiver.words[5][7] ),
    .B1(_0151_),
    .C1(_0162_),
    .Y(_0163_));
 sky130_fd_sc_hd__nor2b_1 _0942_ (.A(net125),
    .B_N(\u_receiver.words[6][7] ),
    .Y(_0164_));
 sky130_fd_sc_hd__a211oi_1 _0943_ (.A1(net125),
    .A2(\u_receiver.words[7][7] ),
    .B1(_0471_),
    .C1(_0164_),
    .Y(_0165_));
 sky130_fd_sc_hd__mux4_2 _0944_ (.A0(\u_receiver.words[12][7] ),
    .A1(\u_receiver.words[13][7] ),
    .A2(\u_receiver.words[14][7] ),
    .A3(\u_receiver.words[15][7] ),
    .S0(net124),
    .S1(net122),
    .X(_0166_));
 sky130_fd_sc_hd__inv_1 _0945_ (.A(_0166_),
    .Y(_0167_));
 sky130_fd_sc_hd__o32ai_1 _0946_ (.A1(net111),
    .A2(_0163_),
    .A3(_0165_),
    .B1(_0167_),
    .B2(_0504_),
    .Y(_0168_));
 sky130_fd_sc_hd__mux4_2 _0947_ (.A0(\u_receiver.words[0][7] ),
    .A1(\u_receiver.words[1][7] ),
    .A2(\u_receiver.words[2][7] ),
    .A3(\u_receiver.words[3][7] ),
    .S0(net124),
    .S1(net123),
    .X(_0169_));
 sky130_fd_sc_hd__nor4b_1 _0948_ (.A(net111),
    .B(_0163_),
    .C(_0165_),
    .D_N(_0169_),
    .Y(_0170_));
 sky130_fd_sc_hd__a221o_1 _0949_ (.A1(_0149_),
    .A2(_0161_),
    .B1(_0168_),
    .B2(net121),
    .C1(_0170_),
    .X(net34));
 sky130_fd_sc_hd__o21a_1 _0950_ (.A1(\u_sender.state[1] ),
    .A2(\u_sender.state[5] ),
    .B1(\u_ack.settled ),
    .X(_0022_));
 sky130_fd_sc_hd__inv_1 _0951_ (.A(\u_receiver.state[0] ),
    .Y(_0171_));
 sky130_fd_sc_hd__a21oi_1 _0952_ (.A1(_0171_),
    .A2(_0462_),
    .B1(_0461_),
    .Y(_0023_));
 sky130_fd_sc_hd__inv_1 _0953_ (.A(net18),
    .Y(_0172_));
 sky130_fd_sc_hd__o21a_1 _0954_ (.A1(_0172_),
    .A2(_0444_),
    .B1(\u_sender.state[0] ),
    .X(_0024_));
 sky130_fd_sc_hd__nand2b_1 _0955_ (.A_N(\u_ack.settled ),
    .B(\u_sender.state[1] ),
    .Y(_0173_));
 sky130_fd_sc_hd__nand2b_1 _0956_ (.A_N(_0173_),
    .B(_0455_),
    .Y(_0174_));
 sky130_fd_sc_hd__o21ai_0 _0957_ (.A1(_0444_),
    .A2(_0495_),
    .B1(_0174_),
    .Y(_0025_));
 sky130_fd_sc_hd__o21bai_1 _0958_ (.A1(_0455_),
    .A2(_0173_),
    .B1_N(\u_sender.state[4] ),
    .Y(_0026_));
 sky130_fd_sc_hd__nand2b_1 _0959_ (.A_N(\u_sender.state[2] ),
    .B(_0465_),
    .Y(_0027_));
 sky130_fd_sc_hd__o21ai_0 _0960_ (.A1(\u_req.settled ),
    .A2(_0171_),
    .B1(_0479_),
    .Y(_0028_));
 sky130_fd_sc_hd__nand2_1 _0961_ (.A(net19),
    .B(_0468_),
    .Y(_0175_));
 sky130_fd_sc_hd__nand2_1 _0962_ (.A(\u_receiver.state[1] ),
    .B(_0175_),
    .Y(_0176_));
 sky130_fd_sc_hd__o31ai_1 _0963_ (.A1(\u_req.settled ),
    .A2(_0462_),
    .A3(_0477_),
    .B1(_0176_),
    .Y(_0029_));
 sky130_fd_sc_hd__nor2_1 _0964_ (.A(_0468_),
    .B(_0469_),
    .Y(_0177_));
 sky130_fd_sc_hd__xor2_1 _0965_ (.A(net125),
    .B(_0177_),
    .X(_0056_));
 sky130_fd_sc_hd__mux4_2 _0966_ (.A0(\u_receiver.words[8][6] ),
    .A1(\u_receiver.words[9][6] ),
    .A2(\u_receiver.words[10][6] ),
    .A3(\u_receiver.words[11][6] ),
    .S0(net125),
    .S1(net122),
    .X(_0178_));
 sky130_fd_sc_hd__nor2b_1 _0967_ (.A(net124),
    .B_N(\u_receiver.words[4][6] ),
    .Y(_0179_));
 sky130_fd_sc_hd__a211oi_1 _0968_ (.A1(net124),
    .A2(\u_receiver.words[5][6] ),
    .B1(_0151_),
    .C1(_0179_),
    .Y(_0180_));
 sky130_fd_sc_hd__nor2b_1 _0969_ (.A(net125),
    .B_N(\u_receiver.words[6][6] ),
    .Y(_0181_));
 sky130_fd_sc_hd__a211oi_1 _0970_ (.A1(net125),
    .A2(\u_receiver.words[7][6] ),
    .B1(_0471_),
    .C1(_0181_),
    .Y(_0182_));
 sky130_fd_sc_hd__mux4_1 _0971_ (.A0(\u_receiver.words[12][6] ),
    .A1(\u_receiver.words[13][6] ),
    .A2(\u_receiver.words[14][6] ),
    .A3(\u_receiver.words[15][6] ),
    .S0(net124),
    .S1(net123),
    .X(_0183_));
 sky130_fd_sc_hd__inv_1 _0972_ (.A(_0183_),
    .Y(_0184_));
 sky130_fd_sc_hd__o32ai_1 _0973_ (.A1(net111),
    .A2(_0180_),
    .A3(_0182_),
    .B1(_0184_),
    .B2(_0504_),
    .Y(_0185_));
 sky130_fd_sc_hd__mux4_2 _0974_ (.A0(\u_receiver.words[0][6] ),
    .A1(\u_receiver.words[1][6] ),
    .A2(\u_receiver.words[2][6] ),
    .A3(\u_receiver.words[3][6] ),
    .S0(net125),
    .S1(net122),
    .X(_0186_));
 sky130_fd_sc_hd__nor4b_1 _0975_ (.A(net111),
    .B(_0180_),
    .C(_0182_),
    .D_N(_0186_),
    .Y(_0187_));
 sky130_fd_sc_hd__a221o_1 _0976_ (.A1(_0149_),
    .A2(_0178_),
    .B1(_0185_),
    .B2(net121),
    .C1(_0187_),
    .X(net33));
 sky130_fd_sc_hd__mux4_2 _0977_ (.A0(\u_receiver.words[8][5] ),
    .A1(\u_receiver.words[9][5] ),
    .A2(\u_receiver.words[10][5] ),
    .A3(\u_receiver.words[11][5] ),
    .S0(net124),
    .S1(net122),
    .X(_0188_));
 sky130_fd_sc_hd__mux4_1 _0978_ (.A0(\u_receiver.words[12][5] ),
    .A1(\u_receiver.words[13][5] ),
    .A2(\u_receiver.words[14][5] ),
    .A3(\u_receiver.words[15][5] ),
    .S0(net124),
    .S1(net122),
    .X(_0189_));
 sky130_fd_sc_hd__mux2i_1 _0979_ (.A0(_0188_),
    .A1(_0189_),
    .S(net121),
    .Y(_0190_));
 sky130_fd_sc_hd__mux4_2 _0980_ (.A0(\u_receiver.words[0][5] ),
    .A1(\u_receiver.words[1][5] ),
    .A2(\u_receiver.words[2][5] ),
    .A3(\u_receiver.words[3][5] ),
    .S0(net124),
    .S1(net122),
    .X(_0191_));
 sky130_fd_sc_hd__mux4_1 _0981_ (.A0(\u_receiver.words[4][5] ),
    .A1(\u_receiver.words[5][5] ),
    .A2(\u_receiver.words[6][5] ),
    .A3(\u_receiver.words[7][5] ),
    .S0(net124),
    .S1(net122),
    .X(_0192_));
 sky130_fd_sc_hd__mux2i_1 _0982_ (.A0(_0191_),
    .A1(_0192_),
    .S(net121),
    .Y(_0193_));
 sky130_fd_sc_hd__o22ai_1 _0983_ (.A1(_0504_),
    .A2(_0190_),
    .B1(_0193_),
    .B2(net111),
    .Y(net32));
 sky130_fd_sc_hd__mux4_1 _0984_ (.A0(\u_receiver.words[8][4] ),
    .A1(\u_receiver.words[9][4] ),
    .A2(\u_receiver.words[10][4] ),
    .A3(\u_receiver.words[11][4] ),
    .S0(net124),
    .S1(net122),
    .X(_0194_));
 sky130_fd_sc_hd__mux4_1 _0985_ (.A0(\u_receiver.words[12][4] ),
    .A1(\u_receiver.words[13][4] ),
    .A2(\u_receiver.words[14][4] ),
    .A3(\u_receiver.words[15][4] ),
    .S0(net124),
    .S1(net122),
    .X(_0195_));
 sky130_fd_sc_hd__mux2i_1 _0986_ (.A0(_0194_),
    .A1(_0195_),
    .S(net121),
    .Y(_0196_));
 sky130_fd_sc_hd__mux4_2 _0987_ (.A0(\u_receiver.words[0][4] ),
    .A1(\u_receiver.words[1][4] ),
    .A2(\u_receiver.words[2][4] ),
    .A3(\u_receiver.words[3][4] ),
    .S0(net124),
    .S1(net122),
    .X(_0197_));
 sky130_fd_sc_hd__mux4_1 _0988_ (.A0(\u_receiver.words[4][4] ),
    .A1(\u_receiver.words[5][4] ),
    .A2(\u_receiver.words[6][4] ),
    .A3(\u_receiver.words[7][4] ),
    .S0(net124),
    .S1(net122),
    .X(_0198_));
 sky130_fd_sc_hd__mux2i_1 _0989_ (.A0(_0197_),
    .A1(_0198_),
    .S(net121),
    .Y(_0199_));
 sky130_fd_sc_hd__o22ai_1 _0990_ (.A1(_0504_),
    .A2(_0196_),
    .B1(_0199_),
    .B2(net111),
    .Y(net31));
 sky130_fd_sc_hd__mux4_1 _0991_ (.A0(\u_receiver.words[8][3] ),
    .A1(\u_receiver.words[9][3] ),
    .A2(\u_receiver.words[10][3] ),
    .A3(\u_receiver.words[11][3] ),
    .S0(net124),
    .S1(net123),
    .X(_0200_));
 sky130_fd_sc_hd__mux4_1 _0992_ (.A0(\u_receiver.words[12][3] ),
    .A1(\u_receiver.words[13][3] ),
    .A2(\u_receiver.words[14][3] ),
    .A3(\u_receiver.words[15][3] ),
    .S0(net124),
    .S1(net123),
    .X(_0201_));
 sky130_fd_sc_hd__mux2i_1 _0993_ (.A0(_0200_),
    .A1(_0201_),
    .S(net121),
    .Y(_0202_));
 sky130_fd_sc_hd__mux4_2 _0994_ (.A0(\u_receiver.words[0][3] ),
    .A1(\u_receiver.words[1][3] ),
    .A2(\u_receiver.words[2][3] ),
    .A3(\u_receiver.words[3][3] ),
    .S0(net124),
    .S1(net123),
    .X(_0203_));
 sky130_fd_sc_hd__mux4_1 _0995_ (.A0(\u_receiver.words[4][3] ),
    .A1(\u_receiver.words[5][3] ),
    .A2(\u_receiver.words[6][3] ),
    .A3(\u_receiver.words[7][3] ),
    .S0(net124),
    .S1(net123),
    .X(_0204_));
 sky130_fd_sc_hd__mux2i_1 _0996_ (.A0(_0203_),
    .A1(_0204_),
    .S(net121),
    .Y(_0205_));
 sky130_fd_sc_hd__o22ai_1 _0997_ (.A1(_0504_),
    .A2(_0202_),
    .B1(_0205_),
    .B2(net111),
    .Y(net30));
 sky130_fd_sc_hd__mux4_1 _0998_ (.A0(\u_receiver.words[8][2] ),
    .A1(\u_receiver.words[9][2] ),
    .A2(\u_receiver.words[10][2] ),
    .A3(\u_receiver.words[11][2] ),
    .S0(net124),
    .S1(net123),
    .X(_0206_));
 sky130_fd_sc_hd__mux4_2 _0999_ (.A0(\u_receiver.words[12][2] ),
    .A1(\u_receiver.words[13][2] ),
    .A2(\u_receiver.words[14][2] ),
    .A3(\u_receiver.words[15][2] ),
    .S0(net124),
    .S1(net123),
    .X(_0207_));
 sky130_fd_sc_hd__mux2i_1 _1000_ (.A0(_0206_),
    .A1(_0207_),
    .S(net121),
    .Y(_0208_));
 sky130_fd_sc_hd__mux4_2 _1001_ (.A0(\u_receiver.words[0][2] ),
    .A1(\u_receiver.words[1][2] ),
    .A2(\u_receiver.words[2][2] ),
    .A3(\u_receiver.words[3][2] ),
    .S0(net125),
    .S1(net123),
    .X(_0209_));
 sky130_fd_sc_hd__mux4_1 _1002_ (.A0(\u_receiver.words[4][2] ),
    .A1(\u_receiver.words[5][2] ),
    .A2(\u_receiver.words[6][2] ),
    .A3(\u_receiver.words[7][2] ),
    .S0(net125),
    .S1(net123),
    .X(_0210_));
 sky130_fd_sc_hd__mux2i_1 _1003_ (.A0(_0209_),
    .A1(_0210_),
    .S(net121),
    .Y(_0211_));
 sky130_fd_sc_hd__o22ai_1 _1004_ (.A1(_0504_),
    .A2(_0208_),
    .B1(_0211_),
    .B2(net111),
    .Y(net29));
 sky130_fd_sc_hd__mux4_2 _1005_ (.A0(\u_receiver.words[8][1] ),
    .A1(\u_receiver.words[9][1] ),
    .A2(\u_receiver.words[10][1] ),
    .A3(\u_receiver.words[11][1] ),
    .S0(net124),
    .S1(net123),
    .X(_0212_));
 sky130_fd_sc_hd__mux4_2 _1006_ (.A0(\u_receiver.words[12][1] ),
    .A1(\u_receiver.words[13][1] ),
    .A2(\u_receiver.words[14][1] ),
    .A3(\u_receiver.words[15][1] ),
    .S0(net124),
    .S1(net123),
    .X(_0213_));
 sky130_fd_sc_hd__mux2i_1 _1007_ (.A0(_0212_),
    .A1(_0213_),
    .S(net121),
    .Y(_0214_));
 sky130_fd_sc_hd__mux4_2 _1008_ (.A0(\u_receiver.words[0][1] ),
    .A1(\u_receiver.words[1][1] ),
    .A2(\u_receiver.words[2][1] ),
    .A3(\u_receiver.words[3][1] ),
    .S0(net125),
    .S1(net123),
    .X(_0215_));
 sky130_fd_sc_hd__mux4_1 _1009_ (.A0(\u_receiver.words[4][1] ),
    .A1(\u_receiver.words[5][1] ),
    .A2(\u_receiver.words[6][1] ),
    .A3(\u_receiver.words[7][1] ),
    .S0(net125),
    .S1(net123),
    .X(_0216_));
 sky130_fd_sc_hd__mux2i_1 _1010_ (.A0(_0215_),
    .A1(_0216_),
    .S(net121),
    .Y(_0217_));
 sky130_fd_sc_hd__o22ai_1 _1011_ (.A1(_0504_),
    .A2(_0214_),
    .B1(_0217_),
    .B2(net111),
    .Y(net28));
 sky130_fd_sc_hd__mux2_2 _1012_ (.A0(net122),
    .A1(_0009_),
    .S(_0177_),
    .X(_0055_));
 sky130_fd_sc_hd__mux4_1 _1013_ (.A0(\u_receiver.words[8][0] ),
    .A1(\u_receiver.words[9][0] ),
    .A2(\u_receiver.words[10][0] ),
    .A3(\u_receiver.words[11][0] ),
    .S0(net124),
    .S1(net123),
    .X(_0218_));
 sky130_fd_sc_hd__mux4_1 _1014_ (.A0(\u_receiver.words[12][0] ),
    .A1(\u_receiver.words[13][0] ),
    .A2(\u_receiver.words[14][0] ),
    .A3(\u_receiver.words[15][0] ),
    .S0(net124),
    .S1(net123),
    .X(_0219_));
 sky130_fd_sc_hd__mux2i_1 _1015_ (.A0(_0218_),
    .A1(_0219_),
    .S(net121),
    .Y(_0220_));
 sky130_fd_sc_hd__mux4_1 _1016_ (.A0(\u_receiver.words[0][0] ),
    .A1(\u_receiver.words[1][0] ),
    .A2(\u_receiver.words[2][0] ),
    .A3(\u_receiver.words[3][0] ),
    .S0(net125),
    .S1(net123),
    .X(_0221_));
 sky130_fd_sc_hd__mux4_1 _1017_ (.A0(\u_receiver.words[4][0] ),
    .A1(\u_receiver.words[5][0] ),
    .A2(\u_receiver.words[6][0] ),
    .A3(\u_receiver.words[7][0] ),
    .S0(net125),
    .S1(net123),
    .X(_0222_));
 sky130_fd_sc_hd__mux2i_1 _1018_ (.A0(_0221_),
    .A1(_0222_),
    .S(net121),
    .Y(_0223_));
 sky130_fd_sc_hd__o22ai_1 _1019_ (.A1(_0504_),
    .A2(_0220_),
    .B1(_0223_),
    .B2(net111),
    .Y(net21));
 sky130_fd_sc_hd__nand2_1 _1020_ (.A(_0010_),
    .B(_0177_),
    .Y(_0224_));
 sky130_fd_sc_hd__xnor2_1 _1021_ (.A(net121),
    .B(_0224_),
    .Y(_0054_));
 sky130_fd_sc_hd__nand2_1 _1022_ (.A(\u_sender.state[0] ),
    .B(_0011_),
    .Y(_0225_));
 sky130_fd_sc_hd__nor2_1 _1023_ (.A(_0445_),
    .B(_0448_),
    .Y(_0226_));
 sky130_fd_sc_hd__mux2i_1 _1024_ (.A0(_0011_),
    .A1(_0225_),
    .S(_0226_),
    .Y(_0053_));
 sky130_fd_sc_hd__mux4_2 _1025_ (.A0(\u_receiver.words[8][15] ),
    .A1(\u_receiver.words[9][15] ),
    .A2(\u_receiver.words[10][15] ),
    .A3(\u_receiver.words[11][15] ),
    .S0(net125),
    .S1(net123),
    .X(_0227_));
 sky130_fd_sc_hd__mux4_1 _1026_ (.A0(\u_receiver.words[12][15] ),
    .A1(\u_receiver.words[13][15] ),
    .A2(\u_receiver.words[14][15] ),
    .A3(\u_receiver.words[15][15] ),
    .S0(net125),
    .S1(net123),
    .X(_0228_));
 sky130_fd_sc_hd__mux2i_1 _1027_ (.A0(_0227_),
    .A1(_0228_),
    .S(net121),
    .Y(_0229_));
 sky130_fd_sc_hd__mux4_1 _1028_ (.A0(\u_receiver.words[0][15] ),
    .A1(\u_receiver.words[1][15] ),
    .A2(\u_receiver.words[2][15] ),
    .A3(\u_receiver.words[3][15] ),
    .S0(net125),
    .S1(net122),
    .X(_0230_));
 sky130_fd_sc_hd__mux4_1 _1029_ (.A0(\u_receiver.words[4][15] ),
    .A1(\u_receiver.words[5][15] ),
    .A2(\u_receiver.words[6][15] ),
    .A3(\u_receiver.words[7][15] ),
    .S0(net125),
    .S1(net122),
    .X(_0231_));
 sky130_fd_sc_hd__mux2i_1 _1030_ (.A0(_0230_),
    .A1(_0231_),
    .S(net121),
    .Y(_0232_));
 sky130_fd_sc_hd__o22ai_1 _1031_ (.A1(_0504_),
    .A2(_0229_),
    .B1(_0232_),
    .B2(net111),
    .Y(net27));
 sky130_fd_sc_hd__inv_1 _1032_ (.A(\u_sender.input_index[1] ),
    .Y(_0012_));
 sky130_fd_sc_hd__nand2_1 _1033_ (.A(\u_sender.state[0] ),
    .B(_0014_),
    .Y(_0233_));
 sky130_fd_sc_hd__mux2i_1 _1034_ (.A0(_0012_),
    .A1(_0233_),
    .S(_0226_),
    .Y(_0052_));
 sky130_fd_sc_hd__inv_1 _1035_ (.A(net20),
    .Y(_0032_));
 sky130_fd_sc_hd__nand2_1 _1036_ (.A(\u_sender.input_index[2] ),
    .B(_0454_),
    .Y(_0234_));
 sky130_fd_sc_hd__nand2b_1 _1037_ (.A_N(\u_sender.input_index[2] ),
    .B(_0454_),
    .Y(_0235_));
 sky130_fd_sc_hd__nor3b_1 _1038_ (.A(_0445_),
    .B(_0448_),
    .C_N(_0018_),
    .Y(_0236_));
 sky130_fd_sc_hd__mux2i_1 _1039_ (.A0(_0234_),
    .A1(_0235_),
    .S(_0236_),
    .Y(_0051_));
 sky130_fd_sc_hd__nand4_1 _1040_ (.A(\u_sender.state[1] ),
    .B(_0447_),
    .C(_0455_),
    .D(_0456_),
    .Y(_0237_));
 sky130_fd_sc_hd__nand3_1 _1041_ (.A(net117),
    .B(_0454_),
    .C(_0457_),
    .Y(_0238_));
 sky130_fd_sc_hd__o21ai_0 _1042_ (.A1(net117),
    .A2(_0237_),
    .B1(_0238_),
    .Y(_0050_));
 sky130_fd_sc_hd__nor2b_1 _1043_ (.A(\u_reset_a.second_stage ),
    .B_N(\u_sender.state[0] ),
    .Y(net37));
 sky130_fd_sc_hd__nand2_1 _1044_ (.A(\u_sender.state[1] ),
    .B(_0020_),
    .Y(_0239_));
 sky130_fd_sc_hd__nand3_1 _1045_ (.A(net116),
    .B(_0454_),
    .C(_0457_),
    .Y(_0240_));
 sky130_fd_sc_hd__o21ai_0 _1046_ (.A1(_0457_),
    .A2(_0239_),
    .B1(_0240_),
    .Y(_0049_));
 sky130_fd_sc_hd__nand4_1 _1047_ (.A(_0021_),
    .B(_0447_),
    .C(_0455_),
    .D(_0456_),
    .Y(_0241_));
 sky130_fd_sc_hd__xor2_1 _1048_ (.A(net115),
    .B(_0241_),
    .X(_0242_));
 sky130_fd_sc_hd__a21oi_1 _1049_ (.A1(_0446_),
    .A2(_0453_),
    .B1(_0242_),
    .Y(_0048_));
 sky130_fd_sc_hd__inv_1 _1050_ (.A(\u_receiver.receive_index[1] ),
    .Y(_0001_));
 sky130_fd_sc_hd__ha_1 _1051_ (.A(_0000_),
    .B(_0001_),
    .COUT(_0002_),
    .SUM(_0003_));
 sky130_fd_sc_hd__ha_1 _1052_ (.A(_0000_),
    .B(\u_receiver.receive_index[1] ),
    .COUT(_0004_),
    .SUM(_0520_));
 sky130_fd_sc_hd__ha_1 _1053_ (.A(\u_receiver.receive_index[0] ),
    .B(_0001_),
    .COUT(_0005_),
    .SUM(_0521_));
 sky130_fd_sc_hd__ha_1 _1054_ (.A(\u_receiver.receive_index[0] ),
    .B(\u_receiver.receive_index[1] ),
    .COUT(_0006_),
    .SUM(_0522_));
 sky130_fd_sc_hd__ha_1 _1055_ (.A(\u_receiver.receive_index[0] ),
    .B(\u_receiver.receive_index[1] ),
    .COUT(_0007_),
    .SUM(_0523_));
 sky130_fd_sc_hd__ha_1 _1056_ (.A(net125),
    .B(net122),
    .COUT(_0008_),
    .SUM(_0009_));
 sky130_fd_sc_hd__ha_1 _1057_ (.A(net125),
    .B(net122),
    .COUT(_0010_),
    .SUM(_0524_));
 sky130_fd_sc_hd__ha_1 _1058_ (.A(_0011_),
    .B(_0012_),
    .COUT(_0013_),
    .SUM(_0014_));
 sky130_fd_sc_hd__ha_1 _1059_ (.A(_0011_),
    .B(\u_sender.input_index[1] ),
    .COUT(_0015_),
    .SUM(_0525_));
 sky130_fd_sc_hd__ha_1 _1060_ (.A(\u_sender.input_index[0] ),
    .B(_0012_),
    .COUT(_0016_),
    .SUM(_0526_));
 sky130_fd_sc_hd__ha_1 _1061_ (.A(\u_sender.input_index[0] ),
    .B(\u_sender.input_index[1] ),
    .COUT(_0017_),
    .SUM(_0527_));
 sky130_fd_sc_hd__ha_1 _1062_ (.A(\u_sender.input_index[0] ),
    .B(\u_sender.input_index[1] ),
    .COUT(_0018_),
    .SUM(_0528_));
 sky130_fd_sc_hd__ha_1 _1063_ (.A(net117),
    .B(net116),
    .COUT(_0019_),
    .SUM(_0020_));
 sky130_fd_sc_hd__ha_1 _1064_ (.A(net117),
    .B(net116),
    .COUT(_0021_),
    .SUM(_0529_));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_CLK_A (.A(CLK_A),
    .X(clknet_0_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_CLK_B (.A(CLK_B),
    .X(clknet_0_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_0__f_CLK_A (.A(clknet_0_CLK_A),
    .X(clknet_1_0__leaf_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_0__f_CLK_B (.A(clknet_0_CLK_B),
    .X(clknet_1_0__leaf_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_1__f_CLK_A (.A(clknet_0_CLK_A),
    .X(clknet_1_1__leaf_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_1__f_CLK_B (.A(clknet_0_CLK_B),
    .X(clknet_1_1__leaf_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_0_CLK_A (.A(clknet_1_0__leaf_CLK_A),
    .X(clknet_leaf_0_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_0_CLK_B (.A(clknet_1_0__leaf_CLK_B),
    .X(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_10_CLK_A (.A(clknet_1_1__leaf_CLK_A),
    .X(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_10_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_11_CLK_A (.A(clknet_1_1__leaf_CLK_A),
    .X(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_11_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_12_CLK_A (.A(clknet_1_1__leaf_CLK_A),
    .X(clknet_leaf_12_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_12_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_12_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_13_CLK_A (.A(clknet_1_1__leaf_CLK_A),
    .X(clknet_leaf_13_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_13_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_13_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_14_CLK_A (.A(clknet_1_1__leaf_CLK_A),
    .X(clknet_leaf_14_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_14_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_15_CLK_A (.A(clknet_1_0__leaf_CLK_A),
    .X(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_15_CLK_B (.A(clknet_1_0__leaf_CLK_B),
    .X(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_16_CLK_A (.A(clknet_1_0__leaf_CLK_A),
    .X(clknet_leaf_16_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_16_CLK_B (.A(clknet_1_0__leaf_CLK_B),
    .X(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_17_CLK_A (.A(clknet_1_0__leaf_CLK_A),
    .X(clknet_leaf_17_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_17_CLK_B (.A(clknet_1_0__leaf_CLK_B),
    .X(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_18_CLK_A (.A(clknet_1_0__leaf_CLK_A),
    .X(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_18_CLK_B (.A(clknet_1_0__leaf_CLK_B),
    .X(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_19_CLK_A (.A(clknet_1_0__leaf_CLK_A),
    .X(clknet_leaf_19_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_19_CLK_B (.A(clknet_1_0__leaf_CLK_B),
    .X(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_1_CLK_A (.A(clknet_1_0__leaf_CLK_A),
    .X(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_1_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_20_CLK_A (.A(clknet_1_0__leaf_CLK_A),
    .X(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_20_CLK_B (.A(clknet_1_0__leaf_CLK_B),
    .X(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_21_CLK_A (.A(clknet_1_0__leaf_CLK_A),
    .X(clknet_leaf_21_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_21_CLK_B (.A(clknet_1_0__leaf_CLK_B),
    .X(clknet_leaf_21_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_22_CLK_A (.A(clknet_1_0__leaf_CLK_A),
    .X(clknet_leaf_22_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_22_CLK_B (.A(clknet_1_0__leaf_CLK_B),
    .X(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_23_CLK_A (.A(clknet_1_0__leaf_CLK_A),
    .X(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_23_CLK_B (.A(clknet_1_0__leaf_CLK_B),
    .X(clknet_leaf_23_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_24_CLK_A (.A(clknet_1_0__leaf_CLK_A),
    .X(clknet_leaf_24_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_2_CLK_A (.A(clknet_1_1__leaf_CLK_A),
    .X(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_2_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_2_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_3_CLK_A (.A(clknet_1_1__leaf_CLK_A),
    .X(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_3_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_3_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_4_CLK_A (.A(clknet_1_1__leaf_CLK_A),
    .X(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_4_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_4_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_5_CLK_A (.A(clknet_1_1__leaf_CLK_A),
    .X(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_5_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_6_CLK_A (.A(clknet_1_1__leaf_CLK_A),
    .X(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_6_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_6_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_7_CLK_A (.A(clknet_1_1__leaf_CLK_A),
    .X(clknet_leaf_7_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_7_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_8_CLK_A (.A(clknet_1_1__leaf_CLK_A),
    .X(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_8_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_9_CLK_A (.A(clknet_1_1__leaf_CLK_A),
    .X(clknet_leaf_9_CLK_A));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_leaf_9_CLK_B (.A(clknet_1_1__leaf_CLK_B),
    .X(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__clkbuf_16 clkload0 (.A(clknet_1_0__leaf_CLK_A));
 sky130_fd_sc_hd__clkinv_1 clkload1 (.A(clknet_leaf_0_CLK_A));
 sky130_fd_sc_hd__clkinv_1 clkload10 (.A(clknet_leaf_24_CLK_A));
 sky130_fd_sc_hd__clkinv_2 clkload11 (.A(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__clkinv_2 clkload12 (.A(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__clkinv_1 clkload13 (.A(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__clkinv_2 clkload14 (.A(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__clkinv_1 clkload15 (.A(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__bufinv_16 clkload16 (.A(clknet_leaf_7_CLK_A));
 sky130_fd_sc_hd__clkinv_1 clkload17 (.A(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__clkinvlp_4 clkload18 (.A(clknet_leaf_9_CLK_A));
 sky130_fd_sc_hd__clkinv_2 clkload19 (.A(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__clkbuf_1 clkload2 (.A(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__bufinv_16 clkload20 (.A(clknet_leaf_12_CLK_A));
 sky130_fd_sc_hd__bufinv_16 clkload21 (.A(clknet_leaf_13_CLK_A));
 sky130_fd_sc_hd__bufinv_16 clkload22 (.A(clknet_leaf_14_CLK_A));
 sky130_fd_sc_hd__inv_16 clkload23 (.A(clknet_1_0__leaf_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload24 (.A(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload25 (.A(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload26 (.A(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload27 (.A(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload28 (.A(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload29 (.A(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__clkinv_1 clkload3 (.A(clknet_leaf_16_CLK_A));
 sky130_fd_sc_hd__clkinv_2 clkload30 (.A(clknet_leaf_21_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload31 (.A(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__inv_6 clkload32 (.A(clknet_leaf_23_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload33 (.A(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__clkinv_2 clkload34 (.A(clknet_leaf_2_CLK_B));
 sky130_fd_sc_hd__clkinv_1 clkload35 (.A(clknet_leaf_3_CLK_B));
 sky130_fd_sc_hd__clkinv_1 clkload36 (.A(clknet_leaf_4_CLK_B));
 sky130_fd_sc_hd__clkinv_1 clkload37 (.A(clknet_leaf_6_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload38 (.A(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload39 (.A(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__clkinv_1 clkload4 (.A(clknet_leaf_17_CLK_A));
 sky130_fd_sc_hd__clkbuf_1 clkload40 (.A(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload41 (.A(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload42 (.A(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__clkinv_1 clkload43 (.A(clknet_leaf_12_CLK_B));
 sky130_fd_sc_hd__clkinv_1 clkload44 (.A(clknet_leaf_13_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload45 (.A(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__clkbuf_1 clkload5 (.A(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__clkinv_1 clkload6 (.A(clknet_leaf_19_CLK_A));
 sky130_fd_sc_hd__clkbuf_1 clkload7 (.A(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__bufinv_16 clkload8 (.A(clknet_leaf_21_CLK_A));
 sky130_fd_sc_hd__bufinv_16 clkload9 (.A(clknet_leaf_22_CLK_A));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input10 (.A(DATA_IN[1]),
    .X(net9));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input11 (.A(DATA_IN[2]),
    .X(net10));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input12 (.A(DATA_IN[3]),
    .X(net11));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input13 (.A(DATA_IN[4]),
    .X(net12));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input14 (.A(DATA_IN[5]),
    .X(net13));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input15 (.A(DATA_IN[6]),
    .X(net14));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input16 (.A(DATA_IN[7]),
    .X(net15));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input17 (.A(DATA_IN[8]),
    .X(net16));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input18 (.A(DATA_IN[9]),
    .X(net17));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input19 (.A(IN_VALID),
    .X(net18));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input20 (.A(OUT_READY),
    .X(net19));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input21 (.A(RESET),
    .X(net20));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input3 (.A(DATA_IN[0]),
    .X(net2));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input4 (.A(DATA_IN[10]),
    .X(net3));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input5 (.A(DATA_IN[11]),
    .X(net4));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input6 (.A(DATA_IN[12]),
    .X(net5));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input7 (.A(DATA_IN[13]),
    .X(net6));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input8 (.A(DATA_IN[14]),
    .X(net7));
 sky130_fd_sc_hd__clkdlybuf4s50_1 input9 (.A(DATA_IN[15]),
    .X(net8));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output22 (.A(net21),
    .X(DATA_OUT[0]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output23 (.A(net22),
    .X(DATA_OUT[10]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output24 (.A(net23),
    .X(DATA_OUT[11]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output25 (.A(net24),
    .X(DATA_OUT[12]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output26 (.A(net25),
    .X(DATA_OUT[13]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output27 (.A(net26),
    .X(DATA_OUT[14]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output28 (.A(net27),
    .X(DATA_OUT[15]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output29 (.A(net28),
    .X(DATA_OUT[1]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output30 (.A(net29),
    .X(DATA_OUT[2]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output31 (.A(net30),
    .X(DATA_OUT[3]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output32 (.A(net31),
    .X(DATA_OUT[4]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output33 (.A(net32),
    .X(DATA_OUT[5]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output34 (.A(net33),
    .X(DATA_OUT[6]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output35 (.A(net34),
    .X(DATA_OUT[7]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output36 (.A(net35),
    .X(DATA_OUT[8]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output37 (.A(net36),
    .X(DATA_OUT[9]));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output38 (.A(net37),
    .X(IN_READY));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output39 (.A(net38),
    .X(OUT_DONE));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output40 (.A(net39),
    .X(OUT_VALID));
 sky130_fd_sc_hd__clkdlybuf4s50_1 output41 (.A(net40),
    .X(RX_DONE));
 sky130_fd_sc_hd__buf_4 place100 (.A(_0076_),
    .X(net99));
 sky130_fd_sc_hd__buf_4 place101 (.A(_0077_),
    .X(net100));
 sky130_fd_sc_hd__buf_4 place102 (.A(_0094_),
    .X(net101));
 sky130_fd_sc_hd__buf_4 place103 (.A(_0078_),
    .X(net102));
 sky130_fd_sc_hd__buf_4 place104 (.A(_0084_),
    .X(net103));
 sky130_fd_sc_hd__buf_4 place105 (.A(_0072_),
    .X(net104));
 sky130_fd_sc_hd__buf_4 place106 (.A(_0073_),
    .X(net105));
 sky130_fd_sc_hd__buf_4 place107 (.A(_0074_),
    .X(net106));
 sky130_fd_sc_hd__buf_4 place108 (.A(_0075_),
    .X(net107));
 sky130_fd_sc_hd__buf_4 place109 (.A(_0085_),
    .X(net108));
 sky130_fd_sc_hd__buf_4 place110 (.A(_0092_),
    .X(net109));
 sky130_fd_sc_hd__buf_4 place111 (.A(_0093_),
    .X(net110));
 sky130_fd_sc_hd__buf_4 place112 (.A(_0515_),
    .X(net111));
 sky130_fd_sc_hd__buf_4 place113 (.A(_0030_),
    .X(net112));
 sky130_fd_sc_hd__buf_4 place114 (.A(_0277_),
    .X(net113));
 sky130_fd_sc_hd__buf_4 place115 (.A(_0253_),
    .X(net114));
 sky130_fd_sc_hd__buf_4 place116 (.A(\u_sender.transfer_index[2] ),
    .X(net115));
 sky130_fd_sc_hd__buf_4 place117 (.A(\u_sender.transfer_index[1] ),
    .X(net116));
 sky130_fd_sc_hd__buf_4 place118 (.A(\u_sender.transfer_index[0] ),
    .X(net117));
 sky130_fd_sc_hd__buf_4 place119 (.A(net119),
    .X(net118));
 sky130_fd_sc_hd__buf_4 place120 (.A(\u_sender.transfer_index[0] ),
    .X(net119));
 sky130_fd_sc_hd__buf_4 place121 (.A(\u_sender.state[3] ),
    .X(net120));
 sky130_fd_sc_hd__buf_4 place122 (.A(\u_receiver.output_index[2] ),
    .X(net121));
 sky130_fd_sc_hd__buf_4 place123 (.A(\u_receiver.output_index[1] ),
    .X(net122));
 sky130_fd_sc_hd__buf_4 place124 (.A(\u_receiver.output_index[1] ),
    .X(net123));
 sky130_fd_sc_hd__buf_4 place125 (.A(net125),
    .X(net124));
 sky130_fd_sc_hd__buf_4 place126 (.A(\u_receiver.output_index[0] ),
    .X(net125));
 sky130_fd_sc_hd__buf_4 place99 (.A(_0069_),
    .X(net98));
 sky130_fd_sc_hd__dfrtp_1 \u_ack.meta$_DFF_PP0_  (.D(ack),
    .Q(\u_ack.meta ),
    .RESET_B(_0030_),
    .CLK(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_ack.settled$_DFF_PP0_  (.D(\u_ack.meta ),
    .Q(\u_ack.settled ),
    .RESET_B(_0030_),
    .CLK(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_receiver.ack$_DFFE_PP0P_  (.D(_0066_),
    .Q(ack),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_receiver.out_done$_DFFE_PP0P_  (.D(_0062_),
    .Q(net38),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_21_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_receiver.output_index[0]$_DFFE_PP0P_  (.D(_0056_),
    .Q(\u_receiver.output_index[0] ),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_receiver.output_index[1]$_DFFE_PP0P_  (.D(_0055_),
    .Q(\u_receiver.output_index[1] ),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__dfrtp_2 \u_receiver.output_index[2]$_DFFE_PP0P_  (.D(_0054_),
    .Q(\u_receiver.output_index[2] ),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_receiver.output_index[3]$_DFFE_PP0P_  (.D(_0064_),
    .Q(\u_receiver.output_index[3] ),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_21_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_receiver.receive_index[0]$_DFFE_PP0P_  (.D(_0059_),
    .Q(\u_receiver.receive_index[0] ),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_receiver.receive_index[1]$_DFFE_PP0P_  (.D(_0058_),
    .Q(\u_receiver.receive_index[1] ),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_23_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_receiver.receive_index[2]$_DFFE_PP0P_  (.D(_0057_),
    .Q(\u_receiver.receive_index[2] ),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_receiver.receive_index[3]$_DFFE_PP0P_  (.D(_0061_),
    .Q(\u_receiver.receive_index[3] ),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_receiver.rx_done$_DFFE_PP0P_  (.D(_0063_),
    .Q(net40),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__dfstp_2 \u_receiver.state[0]$_DFF_PP1_  (.D(_0028_),
    .Q(\u_receiver.state[0] ),
    .SET_B(_0031_),
    .CLK(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_receiver.state[1]$_DFF_PP0_  (.D(_0029_),
    .Q(\u_receiver.state[1] ),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_receiver.state[2]$_DFF_PP0_  (.D(_0023_),
    .Q(\u_receiver.state[2] ),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(net98),
    .Q(\u_receiver.words[0][0] ),
    .CLK(clknet_leaf_12_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(net98),
    .Q(\u_receiver.words[0][10] ),
    .CLK(clknet_leaf_12_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(net98),
    .Q(\u_receiver.words[0][11] ),
    .CLK(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(net98),
    .Q(\u_receiver.words[0][12] ),
    .CLK(clknet_leaf_6_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(net98),
    .Q(\u_receiver.words[0][13] ),
    .CLK(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(net98),
    .Q(\u_receiver.words[0][14] ),
    .CLK(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(net98),
    .Q(\u_receiver.words[0][15] ),
    .CLK(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(net98),
    .Q(\u_receiver.words[0][1] ),
    .CLK(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(net98),
    .Q(\u_receiver.words[0][2] ),
    .CLK(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(net98),
    .Q(\u_receiver.words[0][3] ),
    .CLK(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(net98),
    .Q(\u_receiver.words[0][4] ),
    .CLK(clknet_leaf_4_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(net98),
    .Q(\u_receiver.words[0][5] ),
    .CLK(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(net98),
    .Q(\u_receiver.words[0][6] ),
    .CLK(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(net98),
    .Q(\u_receiver.words[0][7] ),
    .CLK(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(net98),
    .Q(\u_receiver.words[0][8] ),
    .CLK(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[0][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(net98),
    .Q(\u_receiver.words[0][9] ),
    .CLK(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][0] ),
    .CLK(clknet_leaf_13_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][10] ),
    .CLK(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][11] ),
    .CLK(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][12] ),
    .CLK(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][13] ),
    .CLK(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][14] ),
    .CLK(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][15] ),
    .CLK(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][1] ),
    .CLK(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][2] ),
    .CLK(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][3] ),
    .CLK(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][4] ),
    .CLK(clknet_leaf_3_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][5] ),
    .CLK(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][6] ),
    .CLK(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][7] ),
    .CLK(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][8] ),
    .CLK(clknet_leaf_21_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[10][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(_0070_),
    .Q(\u_receiver.words[10][9] ),
    .CLK(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][0] ),
    .CLK(clknet_leaf_13_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][10] ),
    .CLK(clknet_leaf_13_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][11] ),
    .CLK(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][12] ),
    .CLK(clknet_leaf_2_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][13] ),
    .CLK(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][14] ),
    .CLK(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][15] ),
    .CLK(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][1] ),
    .CLK(clknet_leaf_13_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][2] ),
    .CLK(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][3] ),
    .CLK(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][4] ),
    .CLK(clknet_leaf_4_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][5] ),
    .CLK(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][6] ),
    .CLK(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][7] ),
    .CLK(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][8] ),
    .CLK(clknet_leaf_21_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[11][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(_0071_),
    .Q(\u_receiver.words[11][9] ),
    .CLK(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(net104),
    .Q(\u_receiver.words[12][0] ),
    .CLK(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(net104),
    .Q(\u_receiver.words[12][10] ),
    .CLK(clknet_leaf_13_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(net104),
    .Q(\u_receiver.words[12][11] ),
    .CLK(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(net104),
    .Q(\u_receiver.words[12][12] ),
    .CLK(clknet_leaf_2_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(net104),
    .Q(\u_receiver.words[12][13] ),
    .CLK(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(net104),
    .Q(\u_receiver.words[12][14] ),
    .CLK(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(net104),
    .Q(\u_receiver.words[12][15] ),
    .CLK(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(net104),
    .Q(\u_receiver.words[12][1] ),
    .CLK(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(net104),
    .Q(\u_receiver.words[12][2] ),
    .CLK(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(net104),
    .Q(\u_receiver.words[12][3] ),
    .CLK(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(net104),
    .Q(\u_receiver.words[12][4] ),
    .CLK(clknet_leaf_4_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(net104),
    .Q(\u_receiver.words[12][5] ),
    .CLK(clknet_leaf_2_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(net104),
    .Q(\u_receiver.words[12][6] ),
    .CLK(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(net104),
    .Q(\u_receiver.words[12][7] ),
    .CLK(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(net104),
    .Q(\u_receiver.words[12][8] ),
    .CLK(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[12][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(net104),
    .Q(\u_receiver.words[12][9] ),
    .CLK(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(net105),
    .Q(\u_receiver.words[13][0] ),
    .CLK(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(net105),
    .Q(\u_receiver.words[13][10] ),
    .CLK(clknet_leaf_13_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(net105),
    .Q(\u_receiver.words[13][11] ),
    .CLK(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(net105),
    .Q(\u_receiver.words[13][12] ),
    .CLK(clknet_leaf_2_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(net105),
    .Q(\u_receiver.words[13][13] ),
    .CLK(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(net105),
    .Q(\u_receiver.words[13][14] ),
    .CLK(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(net105),
    .Q(\u_receiver.words[13][15] ),
    .CLK(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(net105),
    .Q(\u_receiver.words[13][1] ),
    .CLK(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(net105),
    .Q(\u_receiver.words[13][2] ),
    .CLK(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(net105),
    .Q(\u_receiver.words[13][3] ),
    .CLK(clknet_leaf_4_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(net105),
    .Q(\u_receiver.words[13][4] ),
    .CLK(clknet_leaf_4_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(net105),
    .Q(\u_receiver.words[13][5] ),
    .CLK(clknet_leaf_2_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(net105),
    .Q(\u_receiver.words[13][6] ),
    .CLK(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(net105),
    .Q(\u_receiver.words[13][7] ),
    .CLK(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(net105),
    .Q(\u_receiver.words[13][8] ),
    .CLK(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[13][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(net105),
    .Q(\u_receiver.words[13][9] ),
    .CLK(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(net106),
    .Q(\u_receiver.words[14][0] ),
    .CLK(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(net106),
    .Q(\u_receiver.words[14][10] ),
    .CLK(clknet_leaf_13_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(net106),
    .Q(\u_receiver.words[14][11] ),
    .CLK(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(net106),
    .Q(\u_receiver.words[14][12] ),
    .CLK(clknet_leaf_2_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(net106),
    .Q(\u_receiver.words[14][13] ),
    .CLK(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(net106),
    .Q(\u_receiver.words[14][14] ),
    .CLK(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(net106),
    .Q(\u_receiver.words[14][15] ),
    .CLK(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(net106),
    .Q(\u_receiver.words[14][1] ),
    .CLK(clknet_leaf_6_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(net106),
    .Q(\u_receiver.words[14][2] ),
    .CLK(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(net106),
    .Q(\u_receiver.words[14][3] ),
    .CLK(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(net106),
    .Q(\u_receiver.words[14][4] ),
    .CLK(clknet_leaf_4_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(net106),
    .Q(\u_receiver.words[14][5] ),
    .CLK(clknet_leaf_2_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(net106),
    .Q(\u_receiver.words[14][6] ),
    .CLK(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(net106),
    .Q(\u_receiver.words[14][7] ),
    .CLK(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(net106),
    .Q(\u_receiver.words[14][8] ),
    .CLK(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[14][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(net106),
    .Q(\u_receiver.words[14][9] ),
    .CLK(clknet_leaf_6_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(net107),
    .Q(\u_receiver.words[15][0] ),
    .CLK(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(net107),
    .Q(\u_receiver.words[15][10] ),
    .CLK(clknet_leaf_13_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(net107),
    .Q(\u_receiver.words[15][11] ),
    .CLK(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(net107),
    .Q(\u_receiver.words[15][12] ),
    .CLK(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(net107),
    .Q(\u_receiver.words[15][13] ),
    .CLK(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(net107),
    .Q(\u_receiver.words[15][14] ),
    .CLK(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(net107),
    .Q(\u_receiver.words[15][15] ),
    .CLK(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(net107),
    .Q(\u_receiver.words[15][1] ),
    .CLK(clknet_leaf_6_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(net107),
    .Q(\u_receiver.words[15][2] ),
    .CLK(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(net107),
    .Q(\u_receiver.words[15][3] ),
    .CLK(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(net107),
    .Q(\u_receiver.words[15][4] ),
    .CLK(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(net107),
    .Q(\u_receiver.words[15][5] ),
    .CLK(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(net107),
    .Q(\u_receiver.words[15][6] ),
    .CLK(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(net107),
    .Q(\u_receiver.words[15][7] ),
    .CLK(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(net107),
    .Q(\u_receiver.words[15][8] ),
    .CLK(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[15][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(net107),
    .Q(\u_receiver.words[15][9] ),
    .CLK(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(net99),
    .Q(\u_receiver.words[1][0] ),
    .CLK(clknet_leaf_12_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(net99),
    .Q(\u_receiver.words[1][10] ),
    .CLK(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(net99),
    .Q(\u_receiver.words[1][11] ),
    .CLK(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(net99),
    .Q(\u_receiver.words[1][12] ),
    .CLK(clknet_leaf_6_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(net99),
    .Q(\u_receiver.words[1][13] ),
    .CLK(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(net99),
    .Q(\u_receiver.words[1][14] ),
    .CLK(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(net99),
    .Q(\u_receiver.words[1][15] ),
    .CLK(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(net99),
    .Q(\u_receiver.words[1][1] ),
    .CLK(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(net99),
    .Q(\u_receiver.words[1][2] ),
    .CLK(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(net99),
    .Q(\u_receiver.words[1][3] ),
    .CLK(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(net99),
    .Q(\u_receiver.words[1][4] ),
    .CLK(clknet_leaf_4_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(net99),
    .Q(\u_receiver.words[1][5] ),
    .CLK(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(net99),
    .Q(\u_receiver.words[1][6] ),
    .CLK(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(net99),
    .Q(\u_receiver.words[1][7] ),
    .CLK(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(net99),
    .Q(\u_receiver.words[1][8] ),
    .CLK(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[1][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(net99),
    .Q(\u_receiver.words[1][9] ),
    .CLK(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(net100),
    .Q(\u_receiver.words[2][0] ),
    .CLK(clknet_leaf_12_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(net100),
    .Q(\u_receiver.words[2][10] ),
    .CLK(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(net100),
    .Q(\u_receiver.words[2][11] ),
    .CLK(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(net100),
    .Q(\u_receiver.words[2][12] ),
    .CLK(clknet_leaf_6_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(net100),
    .Q(\u_receiver.words[2][13] ),
    .CLK(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(net100),
    .Q(\u_receiver.words[2][14] ),
    .CLK(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(net100),
    .Q(\u_receiver.words[2][15] ),
    .CLK(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(net100),
    .Q(\u_receiver.words[2][1] ),
    .CLK(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(net100),
    .Q(\u_receiver.words[2][2] ),
    .CLK(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(net100),
    .Q(\u_receiver.words[2][3] ),
    .CLK(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(net100),
    .Q(\u_receiver.words[2][4] ),
    .CLK(clknet_leaf_4_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(net100),
    .Q(\u_receiver.words[2][5] ),
    .CLK(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(net100),
    .Q(\u_receiver.words[2][6] ),
    .CLK(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(net100),
    .Q(\u_receiver.words[2][7] ),
    .CLK(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(net100),
    .Q(\u_receiver.words[2][8] ),
    .CLK(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[2][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(net100),
    .Q(\u_receiver.words[2][9] ),
    .CLK(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(net102),
    .Q(\u_receiver.words[3][0] ),
    .CLK(clknet_leaf_12_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(net102),
    .Q(\u_receiver.words[3][10] ),
    .CLK(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(net102),
    .Q(\u_receiver.words[3][11] ),
    .CLK(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(net102),
    .Q(\u_receiver.words[3][12] ),
    .CLK(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(net102),
    .Q(\u_receiver.words[3][13] ),
    .CLK(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(net102),
    .Q(\u_receiver.words[3][14] ),
    .CLK(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(net102),
    .Q(\u_receiver.words[3][15] ),
    .CLK(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(net102),
    .Q(\u_receiver.words[3][1] ),
    .CLK(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(net102),
    .Q(\u_receiver.words[3][2] ),
    .CLK(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(net102),
    .Q(\u_receiver.words[3][3] ),
    .CLK(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(net102),
    .Q(\u_receiver.words[3][4] ),
    .CLK(clknet_leaf_4_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(net102),
    .Q(\u_receiver.words[3][5] ),
    .CLK(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(net102),
    .Q(\u_receiver.words[3][6] ),
    .CLK(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(net102),
    .Q(\u_receiver.words[3][7] ),
    .CLK(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(net102),
    .Q(\u_receiver.words[3][8] ),
    .CLK(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[3][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(net102),
    .Q(\u_receiver.words[3][9] ),
    .CLK(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][0] ),
    .CLK(clknet_leaf_12_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][10] ),
    .CLK(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][11] ),
    .CLK(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][12] ),
    .CLK(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][13] ),
    .CLK(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][14] ),
    .CLK(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][15] ),
    .CLK(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][1] ),
    .CLK(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][2] ),
    .CLK(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][3] ),
    .CLK(clknet_leaf_4_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][4] ),
    .CLK(clknet_leaf_3_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][5] ),
    .CLK(clknet_leaf_3_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][6] ),
    .CLK(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][7] ),
    .CLK(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][8] ),
    .CLK(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[4][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(_0079_),
    .Q(\u_receiver.words[4][9] ),
    .CLK(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][0] ),
    .CLK(clknet_leaf_12_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][10] ),
    .CLK(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][11] ),
    .CLK(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][12] ),
    .CLK(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][13] ),
    .CLK(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][14] ),
    .CLK(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][15] ),
    .CLK(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][1] ),
    .CLK(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][2] ),
    .CLK(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][3] ),
    .CLK(clknet_leaf_4_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][4] ),
    .CLK(clknet_leaf_3_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][5] ),
    .CLK(clknet_leaf_3_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][6] ),
    .CLK(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][7] ),
    .CLK(clknet_leaf_20_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][8] ),
    .CLK(clknet_leaf_19_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[5][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(_0080_),
    .Q(\u_receiver.words[5][9] ),
    .CLK(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][0] ),
    .CLK(clknet_leaf_12_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][10] ),
    .CLK(clknet_leaf_12_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][11] ),
    .CLK(clknet_leaf_6_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][12] ),
    .CLK(clknet_leaf_6_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][13] ),
    .CLK(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][14] ),
    .CLK(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][15] ),
    .CLK(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][1] ),
    .CLK(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][2] ),
    .CLK(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][3] ),
    .CLK(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][4] ),
    .CLK(clknet_leaf_3_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][5] ),
    .CLK(clknet_leaf_3_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][6] ),
    .CLK(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][7] ),
    .CLK(clknet_leaf_21_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][8] ),
    .CLK(clknet_leaf_21_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[6][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(_0081_),
    .Q(\u_receiver.words[6][9] ),
    .CLK(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][0] ),
    .CLK(clknet_leaf_12_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][10] ),
    .CLK(clknet_leaf_12_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][11] ),
    .CLK(clknet_leaf_1_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][12] ),
    .CLK(clknet_leaf_6_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][13] ),
    .CLK(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][14] ),
    .CLK(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][15] ),
    .CLK(clknet_leaf_16_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][1] ),
    .CLK(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][2] ),
    .CLK(clknet_leaf_10_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][3] ),
    .CLK(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][4] ),
    .CLK(clknet_leaf_3_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][5] ),
    .CLK(clknet_leaf_3_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][6] ),
    .CLK(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][7] ),
    .CLK(clknet_leaf_21_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][8] ),
    .CLK(clknet_leaf_21_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[7][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(_0082_),
    .Q(\u_receiver.words[7][9] ),
    .CLK(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][0] ),
    .CLK(clknet_leaf_13_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][10] ),
    .CLK(clknet_leaf_6_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][11] ),
    .CLK(clknet_leaf_2_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][12] ),
    .CLK(clknet_leaf_2_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][13] ),
    .CLK(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][14] ),
    .CLK(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][15] ),
    .CLK(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][1] ),
    .CLK(clknet_leaf_11_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][2] ),
    .CLK(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][3] ),
    .CLK(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][4] ),
    .CLK(clknet_leaf_3_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][5] ),
    .CLK(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][6] ),
    .CLK(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][7] ),
    .CLK(clknet_leaf_21_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][8] ),
    .CLK(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[8][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(_0083_),
    .Q(\u_receiver.words[8][9] ),
    .CLK(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][0]$_DFFE_PP_  (.D(\cdc_data[0] ),
    .DE(net103),
    .Q(\u_receiver.words[9][0] ),
    .CLK(clknet_leaf_13_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][10]$_DFFE_PP_  (.D(\cdc_data[10] ),
    .DE(net103),
    .Q(\u_receiver.words[9][10] ),
    .CLK(clknet_leaf_6_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][11]$_DFFE_PP_  (.D(\cdc_data[11] ),
    .DE(net103),
    .Q(\u_receiver.words[9][11] ),
    .CLK(clknet_leaf_0_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][12]$_DFFE_PP_  (.D(\cdc_data[12] ),
    .DE(net103),
    .Q(\u_receiver.words[9][12] ),
    .CLK(clknet_leaf_2_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][13]$_DFFE_PP_  (.D(\cdc_data[13] ),
    .DE(net103),
    .Q(\u_receiver.words[9][13] ),
    .CLK(clknet_leaf_14_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][14]$_DFFE_PP_  (.D(\cdc_data[14] ),
    .DE(_0084_),
    .Q(\u_receiver.words[9][14] ),
    .CLK(clknet_leaf_17_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][15]$_DFFE_PP_  (.D(\cdc_data[15] ),
    .DE(_0084_),
    .Q(\u_receiver.words[9][15] ),
    .CLK(clknet_leaf_15_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][1]$_DFFE_PP_  (.D(\cdc_data[1] ),
    .DE(net103),
    .Q(\u_receiver.words[9][1] ),
    .CLK(clknet_leaf_13_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][2]$_DFFE_PP_  (.D(\cdc_data[2] ),
    .DE(net103),
    .Q(\u_receiver.words[9][2] ),
    .CLK(clknet_leaf_9_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][3]$_DFFE_PP_  (.D(\cdc_data[3] ),
    .DE(net103),
    .Q(\u_receiver.words[9][3] ),
    .CLK(clknet_leaf_8_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][4]$_DFFE_PP_  (.D(\cdc_data[4] ),
    .DE(net103),
    .Q(\u_receiver.words[9][4] ),
    .CLK(clknet_leaf_3_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][5]$_DFFE_PP_  (.D(\cdc_data[5] ),
    .DE(net103),
    .Q(\u_receiver.words[9][5] ),
    .CLK(clknet_leaf_5_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][6]$_DFFE_PP_  (.D(\cdc_data[6] ),
    .DE(_0084_),
    .Q(\u_receiver.words[9][6] ),
    .CLK(clknet_leaf_18_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][7]$_DFFE_PP_  (.D(\cdc_data[7] ),
    .DE(_0084_),
    .Q(\u_receiver.words[9][7] ),
    .CLK(clknet_leaf_22_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][8]$_DFFE_PP_  (.D(\cdc_data[8] ),
    .DE(_0084_),
    .Q(\u_receiver.words[9][8] ),
    .CLK(clknet_leaf_21_CLK_B));
 sky130_fd_sc_hd__edfxtp_1 \u_receiver.words[9][9]$_DFFE_PP_  (.D(\cdc_data[9] ),
    .DE(net103),
    .Q(\u_receiver.words[9][9] ),
    .CLK(clknet_leaf_7_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_req.meta$_DFF_PP0_  (.D(req),
    .Q(\u_req.meta ),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_23_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_req.settled$_DFF_PP0_  (.D(\u_req.meta ),
    .Q(\u_req.settled ),
    .RESET_B(_0031_),
    .CLK(clknet_leaf_23_CLK_B));
 sky130_fd_sc_hd__dfstp_2 \u_reset_a.first_stage$_DFF_PP1_  (.D(net),
    .Q(\u_reset_a.first_stage ),
    .SET_B(_0032_),
    .CLK(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__conb_1 \u_reset_a.first_stage$_DFF_PP1__1  (.LO(net));
 sky130_fd_sc_hd__dfstp_2 \u_reset_a.second_stage$_DFF_PP1_  (.D(\u_reset_a.first_stage ),
    .Q(\u_reset_a.second_stage ),
    .SET_B(_0032_),
    .CLK(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__dfstp_2 \u_reset_b.first_stage$_DFF_PP1_  (.D(net1),
    .Q(\u_reset_b.first_stage ),
    .SET_B(_0032_),
    .CLK(clknet_leaf_23_CLK_B));
 sky130_fd_sc_hd__conb_1 \u_reset_b.first_stage$_DFF_PP1__2  (.LO(net1));
 sky130_fd_sc_hd__dfstp_2 \u_reset_b.second_stage$_DFF_PP1_  (.D(\u_reset_b.first_stage ),
    .Q(\u_reset_b.second_stage ),
    .SET_B(_0032_),
    .CLK(clknet_leaf_23_CLK_B));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.input_index[0]$_DFFE_PP0P_  (.D(_0053_),
    .Q(\u_sender.input_index[0] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_22_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.input_index[1]$_DFFE_PP0P_  (.D(_0052_),
    .Q(\u_sender.input_index[1] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_22_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.input_index[2]$_DFFE_PP0P_  (.D(_0051_),
    .Q(\u_sender.input_index[2] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_22_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.input_index[3]$_DFFE_PP0P_  (.D(_0068_),
    .Q(\u_sender.input_index[3] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_19_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[0]$_DFFE_PP0P_  (.D(_0047_),
    .Q(\cdc_data[0] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_9_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[10]$_DFFE_PP0P_  (.D(_0037_),
    .Q(\cdc_data[10] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_12_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[11]$_DFFE_PP0P_  (.D(_0036_),
    .Q(\cdc_data[11] ),
    .RESET_B(_0030_),
    .CLK(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[12]$_DFFE_PP0P_  (.D(_0035_),
    .Q(\cdc_data[12] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_13_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[13]$_DFFE_PP0P_  (.D(_0034_),
    .Q(\cdc_data[13] ),
    .RESET_B(_0030_),
    .CLK(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[14]$_DFFE_PP0P_  (.D(_0033_),
    .Q(\cdc_data[14] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[15]$_DFFE_PP0P_  (.D(_0060_),
    .Q(\cdc_data[15] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[1]$_DFFE_PP0P_  (.D(_0046_),
    .Q(\cdc_data[1] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_14_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[2]$_DFFE_PP0P_  (.D(_0045_),
    .Q(\cdc_data[2] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_9_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[3]$_DFFE_PP0P_  (.D(_0044_),
    .Q(\cdc_data[3] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_12_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[4]$_DFFE_PP0P_  (.D(_0043_),
    .Q(\cdc_data[4] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_9_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[5]$_DFFE_PP0P_  (.D(_0042_),
    .Q(\cdc_data[5] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_9_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[6]$_DFFE_PP0P_  (.D(_0041_),
    .Q(\cdc_data[6] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[7]$_DFFE_PP0P_  (.D(_0040_),
    .Q(\cdc_data[7] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_21_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[8]$_DFFE_PP0P_  (.D(_0039_),
    .Q(\cdc_data[8] ),
    .RESET_B(_0030_),
    .CLK(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.payload[9]$_DFFE_PP0P_  (.D(_0038_),
    .Q(\cdc_data[9] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_12_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.req$_DFFE_PP0P_  (.D(_0065_),
    .Q(req),
    .RESET_B(net112),
    .CLK(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__dfstp_2 \u_sender.state[0]$_DFF_PP1_  (.D(_0024_),
    .Q(\u_sender.state[0] ),
    .SET_B(net112),
    .CLK(clknet_leaf_19_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.state[1]$_DFF_PP0_  (.D(_0022_),
    .Q(\u_sender.state[1] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_19_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.state[2]$_DFF_PP0_  (.D(net120),
    .Q(\u_sender.state[2] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_19_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.state[3]$_DFF_PP0_  (.D(_0025_),
    .Q(\u_sender.state[3] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_19_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.state[4]$_DFF_PP0_  (.D(_0026_),
    .Q(\u_sender.state[4] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_19_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.state[5]$_DFF_PP0_  (.D(_0027_),
    .Q(\u_sender.state[5] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.transfer_index[0]$_DFFE_PP0P_  (.D(_0050_),
    .Q(\u_sender.transfer_index[0] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__dfrtp_2 \u_sender.transfer_index[1]$_DFFE_PP0P_  (.D(_0049_),
    .Q(\u_sender.transfer_index[1] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_19_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.transfer_index[2]$_DFFE_PP0P_  (.D(_0048_),
    .Q(\u_sender.transfer_index[2] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_19_CLK_A));
 sky130_fd_sc_hd__dfrtp_1 \u_sender.transfer_index[3]$_DFFE_PP0P_  (.D(_0067_),
    .Q(\u_sender.transfer_index[3] ),
    .RESET_B(net112),
    .CLK(clknet_leaf_19_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][0]$_DFFE_PP_  (.D(net2),
    .DE(net108),
    .Q(\u_sender.words[0][0] ),
    .CLK(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][10]$_DFFE_PP_  (.D(net3),
    .DE(net108),
    .Q(\u_sender.words[0][10] ),
    .CLK(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][11]$_DFFE_PP_  (.D(net4),
    .DE(net108),
    .Q(\u_sender.words[0][11] ),
    .CLK(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][12]$_DFFE_PP_  (.D(net5),
    .DE(net108),
    .Q(\u_sender.words[0][12] ),
    .CLK(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][13]$_DFFE_PP_  (.D(net6),
    .DE(net108),
    .Q(\u_sender.words[0][13] ),
    .CLK(clknet_leaf_22_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][14]$_DFFE_PP_  (.D(net7),
    .DE(net108),
    .Q(\u_sender.words[0][14] ),
    .CLK(clknet_leaf_22_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][15]$_DFFE_PP_  (.D(net8),
    .DE(net108),
    .Q(\u_sender.words[0][15] ),
    .CLK(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][1]$_DFFE_PP_  (.D(net9),
    .DE(net108),
    .Q(\u_sender.words[0][1] ),
    .CLK(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][2]$_DFFE_PP_  (.D(net10),
    .DE(net108),
    .Q(\u_sender.words[0][2] ),
    .CLK(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][3]$_DFFE_PP_  (.D(net11),
    .DE(net108),
    .Q(\u_sender.words[0][3] ),
    .CLK(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][4]$_DFFE_PP_  (.D(net12),
    .DE(net108),
    .Q(\u_sender.words[0][4] ),
    .CLK(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][5]$_DFFE_PP_  (.D(net13),
    .DE(net108),
    .Q(\u_sender.words[0][5] ),
    .CLK(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][6]$_DFFE_PP_  (.D(net14),
    .DE(net108),
    .Q(\u_sender.words[0][6] ),
    .CLK(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][7]$_DFFE_PP_  (.D(net15),
    .DE(net108),
    .Q(\u_sender.words[0][7] ),
    .CLK(clknet_leaf_24_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][8]$_DFFE_PP_  (.D(net16),
    .DE(net108),
    .Q(\u_sender.words[0][8] ),
    .CLK(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[0][9]$_DFFE_PP_  (.D(net17),
    .DE(net108),
    .Q(\u_sender.words[0][9] ),
    .CLK(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][0]$_DFFE_PP_  (.D(net2),
    .DE(_0086_),
    .Q(\u_sender.words[10][0] ),
    .CLK(clknet_leaf_13_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][10]$_DFFE_PP_  (.D(net3),
    .DE(_0086_),
    .Q(\u_sender.words[10][10] ),
    .CLK(clknet_leaf_14_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][11]$_DFFE_PP_  (.D(net4),
    .DE(_0086_),
    .Q(\u_sender.words[10][11] ),
    .CLK(clknet_leaf_17_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][12]$_DFFE_PP_  (.D(net5),
    .DE(_0086_),
    .Q(\u_sender.words[10][12] ),
    .CLK(clknet_leaf_14_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][13]$_DFFE_PP_  (.D(net6),
    .DE(_0086_),
    .Q(\u_sender.words[10][13] ),
    .CLK(clknet_leaf_17_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][14]$_DFFE_PP_  (.D(net7),
    .DE(_0086_),
    .Q(\u_sender.words[10][14] ),
    .CLK(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][15]$_DFFE_PP_  (.D(net8),
    .DE(_0086_),
    .Q(\u_sender.words[10][15] ),
    .CLK(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][1]$_DFFE_PP_  (.D(net9),
    .DE(_0086_),
    .Q(\u_sender.words[10][1] ),
    .CLK(clknet_leaf_14_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][2]$_DFFE_PP_  (.D(net10),
    .DE(_0086_),
    .Q(\u_sender.words[10][2] ),
    .CLK(clknet_leaf_13_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][3]$_DFFE_PP_  (.D(net11),
    .DE(_0086_),
    .Q(\u_sender.words[10][3] ),
    .CLK(clknet_leaf_14_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][4]$_DFFE_PP_  (.D(net12),
    .DE(_0086_),
    .Q(\u_sender.words[10][4] ),
    .CLK(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][5]$_DFFE_PP_  (.D(net13),
    .DE(_0086_),
    .Q(\u_sender.words[10][5] ),
    .CLK(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][6]$_DFFE_PP_  (.D(net14),
    .DE(_0086_),
    .Q(\u_sender.words[10][6] ),
    .CLK(clknet_leaf_12_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][7]$_DFFE_PP_  (.D(net15),
    .DE(_0086_),
    .Q(\u_sender.words[10][7] ),
    .CLK(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][8]$_DFFE_PP_  (.D(net16),
    .DE(_0086_),
    .Q(\u_sender.words[10][8] ),
    .CLK(clknet_leaf_16_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[10][9]$_DFFE_PP_  (.D(net17),
    .DE(_0086_),
    .Q(\u_sender.words[10][9] ),
    .CLK(clknet_leaf_14_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][0]$_DFFE_PP_  (.D(net2),
    .DE(_0087_),
    .Q(\u_sender.words[11][0] ),
    .CLK(clknet_leaf_13_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][10]$_DFFE_PP_  (.D(net3),
    .DE(_0087_),
    .Q(\u_sender.words[11][10] ),
    .CLK(clknet_leaf_14_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][11]$_DFFE_PP_  (.D(net4),
    .DE(_0087_),
    .Q(\u_sender.words[11][11] ),
    .CLK(clknet_leaf_17_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][12]$_DFFE_PP_  (.D(net5),
    .DE(_0087_),
    .Q(\u_sender.words[11][12] ),
    .CLK(clknet_leaf_14_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][13]$_DFFE_PP_  (.D(net6),
    .DE(_0087_),
    .Q(\u_sender.words[11][13] ),
    .CLK(clknet_leaf_17_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][14]$_DFFE_PP_  (.D(net7),
    .DE(_0087_),
    .Q(\u_sender.words[11][14] ),
    .CLK(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][15]$_DFFE_PP_  (.D(net8),
    .DE(_0087_),
    .Q(\u_sender.words[11][15] ),
    .CLK(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][1]$_DFFE_PP_  (.D(net9),
    .DE(_0087_),
    .Q(\u_sender.words[11][1] ),
    .CLK(clknet_leaf_14_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][2]$_DFFE_PP_  (.D(net10),
    .DE(_0087_),
    .Q(\u_sender.words[11][2] ),
    .CLK(clknet_leaf_13_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][3]$_DFFE_PP_  (.D(net11),
    .DE(_0087_),
    .Q(\u_sender.words[11][3] ),
    .CLK(clknet_leaf_12_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][4]$_DFFE_PP_  (.D(net12),
    .DE(_0087_),
    .Q(\u_sender.words[11][4] ),
    .CLK(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][5]$_DFFE_PP_  (.D(net13),
    .DE(_0087_),
    .Q(\u_sender.words[11][5] ),
    .CLK(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][6]$_DFFE_PP_  (.D(net14),
    .DE(_0087_),
    .Q(\u_sender.words[11][6] ),
    .CLK(clknet_leaf_12_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][7]$_DFFE_PP_  (.D(net15),
    .DE(_0087_),
    .Q(\u_sender.words[11][7] ),
    .CLK(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][8]$_DFFE_PP_  (.D(net16),
    .DE(_0087_),
    .Q(\u_sender.words[11][8] ),
    .CLK(clknet_leaf_16_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[11][9]$_DFFE_PP_  (.D(net17),
    .DE(_0087_),
    .Q(\u_sender.words[11][9] ),
    .CLK(clknet_leaf_14_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][0]$_DFFE_PP_  (.D(net2),
    .DE(_0088_),
    .Q(\u_sender.words[12][0] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][10]$_DFFE_PP_  (.D(net3),
    .DE(_0088_),
    .Q(\u_sender.words[12][10] ),
    .CLK(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][11]$_DFFE_PP_  (.D(net4),
    .DE(_0088_),
    .Q(\u_sender.words[12][11] ),
    .CLK(clknet_leaf_17_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][12]$_DFFE_PP_  (.D(net5),
    .DE(_0088_),
    .Q(\u_sender.words[12][12] ),
    .CLK(clknet_leaf_16_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][13]$_DFFE_PP_  (.D(net6),
    .DE(_0088_),
    .Q(\u_sender.words[12][13] ),
    .CLK(clknet_leaf_17_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][14]$_DFFE_PP_  (.D(net7),
    .DE(_0088_),
    .Q(\u_sender.words[12][14] ),
    .CLK(clknet_leaf_21_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][15]$_DFFE_PP_  (.D(net8),
    .DE(_0088_),
    .Q(\u_sender.words[12][15] ),
    .CLK(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][1]$_DFFE_PP_  (.D(net9),
    .DE(_0088_),
    .Q(\u_sender.words[12][1] ),
    .CLK(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][2]$_DFFE_PP_  (.D(net10),
    .DE(_0088_),
    .Q(\u_sender.words[12][2] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][3]$_DFFE_PP_  (.D(net11),
    .DE(_0088_),
    .Q(\u_sender.words[12][3] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][4]$_DFFE_PP_  (.D(net12),
    .DE(_0088_),
    .Q(\u_sender.words[12][4] ),
    .CLK(clknet_leaf_9_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][5]$_DFFE_PP_  (.D(net13),
    .DE(_0088_),
    .Q(\u_sender.words[12][5] ),
    .CLK(clknet_leaf_9_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][6]$_DFFE_PP_  (.D(net14),
    .DE(_0088_),
    .Q(\u_sender.words[12][6] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][7]$_DFFE_PP_  (.D(net15),
    .DE(_0088_),
    .Q(\u_sender.words[12][7] ),
    .CLK(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][8]$_DFFE_PP_  (.D(net16),
    .DE(_0088_),
    .Q(\u_sender.words[12][8] ),
    .CLK(clknet_leaf_17_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[12][9]$_DFFE_PP_  (.D(net17),
    .DE(_0088_),
    .Q(\u_sender.words[12][9] ),
    .CLK(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][0]$_DFFE_PP_  (.D(net2),
    .DE(_0089_),
    .Q(\u_sender.words[13][0] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][10]$_DFFE_PP_  (.D(net3),
    .DE(_0089_),
    .Q(\u_sender.words[13][10] ),
    .CLK(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][11]$_DFFE_PP_  (.D(net4),
    .DE(_0089_),
    .Q(\u_sender.words[13][11] ),
    .CLK(clknet_leaf_17_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][12]$_DFFE_PP_  (.D(net5),
    .DE(_0089_),
    .Q(\u_sender.words[13][12] ),
    .CLK(clknet_leaf_16_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][13]$_DFFE_PP_  (.D(net6),
    .DE(_0089_),
    .Q(\u_sender.words[13][13] ),
    .CLK(clknet_leaf_17_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][14]$_DFFE_PP_  (.D(net7),
    .DE(_0089_),
    .Q(\u_sender.words[13][14] ),
    .CLK(clknet_leaf_21_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][15]$_DFFE_PP_  (.D(net8),
    .DE(_0089_),
    .Q(\u_sender.words[13][15] ),
    .CLK(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][1]$_DFFE_PP_  (.D(net9),
    .DE(_0089_),
    .Q(\u_sender.words[13][1] ),
    .CLK(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][2]$_DFFE_PP_  (.D(net10),
    .DE(_0089_),
    .Q(\u_sender.words[13][2] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][3]$_DFFE_PP_  (.D(net11),
    .DE(_0089_),
    .Q(\u_sender.words[13][3] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][4]$_DFFE_PP_  (.D(net12),
    .DE(_0089_),
    .Q(\u_sender.words[13][4] ),
    .CLK(clknet_leaf_9_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][5]$_DFFE_PP_  (.D(net13),
    .DE(_0089_),
    .Q(\u_sender.words[13][5] ),
    .CLK(clknet_leaf_9_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][6]$_DFFE_PP_  (.D(net14),
    .DE(_0089_),
    .Q(\u_sender.words[13][6] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][7]$_DFFE_PP_  (.D(net15),
    .DE(_0089_),
    .Q(\u_sender.words[13][7] ),
    .CLK(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][8]$_DFFE_PP_  (.D(net16),
    .DE(_0089_),
    .Q(\u_sender.words[13][8] ),
    .CLK(clknet_leaf_17_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[13][9]$_DFFE_PP_  (.D(net17),
    .DE(_0089_),
    .Q(\u_sender.words[13][9] ),
    .CLK(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][0]$_DFFE_PP_  (.D(net2),
    .DE(_0090_),
    .Q(\u_sender.words[14][0] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][10]$_DFFE_PP_  (.D(net3),
    .DE(_0090_),
    .Q(\u_sender.words[14][10] ),
    .CLK(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][11]$_DFFE_PP_  (.D(net4),
    .DE(_0090_),
    .Q(\u_sender.words[14][11] ),
    .CLK(clknet_leaf_16_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][12]$_DFFE_PP_  (.D(net5),
    .DE(_0090_),
    .Q(\u_sender.words[14][12] ),
    .CLK(clknet_leaf_16_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][13]$_DFFE_PP_  (.D(net6),
    .DE(_0090_),
    .Q(\u_sender.words[14][13] ),
    .CLK(clknet_leaf_17_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][14]$_DFFE_PP_  (.D(net7),
    .DE(_0090_),
    .Q(\u_sender.words[14][14] ),
    .CLK(clknet_leaf_21_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][15]$_DFFE_PP_  (.D(net8),
    .DE(_0090_),
    .Q(\u_sender.words[14][15] ),
    .CLK(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][1]$_DFFE_PP_  (.D(net9),
    .DE(_0090_),
    .Q(\u_sender.words[14][1] ),
    .CLK(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][2]$_DFFE_PP_  (.D(net10),
    .DE(_0090_),
    .Q(\u_sender.words[14][2] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][3]$_DFFE_PP_  (.D(net11),
    .DE(_0090_),
    .Q(\u_sender.words[14][3] ),
    .CLK(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][4]$_DFFE_PP_  (.D(net12),
    .DE(_0090_),
    .Q(\u_sender.words[14][4] ),
    .CLK(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][5]$_DFFE_PP_  (.D(net13),
    .DE(_0090_),
    .Q(\u_sender.words[14][5] ),
    .CLK(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][6]$_DFFE_PP_  (.D(net14),
    .DE(_0090_),
    .Q(\u_sender.words[14][6] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][7]$_DFFE_PP_  (.D(net15),
    .DE(_0090_),
    .Q(\u_sender.words[14][7] ),
    .CLK(clknet_leaf_21_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][8]$_DFFE_PP_  (.D(net16),
    .DE(_0090_),
    .Q(\u_sender.words[14][8] ),
    .CLK(clknet_leaf_16_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[14][9]$_DFFE_PP_  (.D(net17),
    .DE(_0090_),
    .Q(\u_sender.words[14][9] ),
    .CLK(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][0]$_DFFE_PP_  (.D(net2),
    .DE(_0091_),
    .Q(\u_sender.words[15][0] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][10]$_DFFE_PP_  (.D(net3),
    .DE(_0091_),
    .Q(\u_sender.words[15][10] ),
    .CLK(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][11]$_DFFE_PP_  (.D(net4),
    .DE(_0091_),
    .Q(\u_sender.words[15][11] ),
    .CLK(clknet_leaf_16_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][12]$_DFFE_PP_  (.D(net5),
    .DE(_0091_),
    .Q(\u_sender.words[15][12] ),
    .CLK(clknet_leaf_16_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][13]$_DFFE_PP_  (.D(net6),
    .DE(_0091_),
    .Q(\u_sender.words[15][13] ),
    .CLK(clknet_leaf_16_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][14]$_DFFE_PP_  (.D(net7),
    .DE(_0091_),
    .Q(\u_sender.words[15][14] ),
    .CLK(clknet_leaf_21_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][15]$_DFFE_PP_  (.D(net8),
    .DE(_0091_),
    .Q(\u_sender.words[15][15] ),
    .CLK(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][1]$_DFFE_PP_  (.D(net9),
    .DE(_0091_),
    .Q(\u_sender.words[15][1] ),
    .CLK(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][2]$_DFFE_PP_  (.D(net10),
    .DE(_0091_),
    .Q(\u_sender.words[15][2] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][3]$_DFFE_PP_  (.D(net11),
    .DE(_0091_),
    .Q(\u_sender.words[15][3] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][4]$_DFFE_PP_  (.D(net12),
    .DE(_0091_),
    .Q(\u_sender.words[15][4] ),
    .CLK(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][5]$_DFFE_PP_  (.D(net13),
    .DE(_0091_),
    .Q(\u_sender.words[15][5] ),
    .CLK(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][6]$_DFFE_PP_  (.D(net14),
    .DE(_0091_),
    .Q(\u_sender.words[15][6] ),
    .CLK(clknet_leaf_11_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][7]$_DFFE_PP_  (.D(net15),
    .DE(_0091_),
    .Q(\u_sender.words[15][7] ),
    .CLK(clknet_leaf_21_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][8]$_DFFE_PP_  (.D(net16),
    .DE(_0091_),
    .Q(\u_sender.words[15][8] ),
    .CLK(clknet_leaf_16_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[15][9]$_DFFE_PP_  (.D(net17),
    .DE(_0091_),
    .Q(\u_sender.words[15][9] ),
    .CLK(clknet_leaf_10_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][0]$_DFFE_PP_  (.D(net2),
    .DE(net109),
    .Q(\u_sender.words[1][0] ),
    .CLK(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][10]$_DFFE_PP_  (.D(net3),
    .DE(net109),
    .Q(\u_sender.words[1][10] ),
    .CLK(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][11]$_DFFE_PP_  (.D(net4),
    .DE(net109),
    .Q(\u_sender.words[1][11] ),
    .CLK(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][12]$_DFFE_PP_  (.D(net5),
    .DE(net109),
    .Q(\u_sender.words[1][12] ),
    .CLK(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][13]$_DFFE_PP_  (.D(net6),
    .DE(net109),
    .Q(\u_sender.words[1][13] ),
    .CLK(clknet_leaf_22_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][14]$_DFFE_PP_  (.D(net7),
    .DE(net109),
    .Q(\u_sender.words[1][14] ),
    .CLK(clknet_leaf_22_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][15]$_DFFE_PP_  (.D(net8),
    .DE(net109),
    .Q(\u_sender.words[1][15] ),
    .CLK(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][1]$_DFFE_PP_  (.D(net9),
    .DE(net109),
    .Q(\u_sender.words[1][1] ),
    .CLK(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][2]$_DFFE_PP_  (.D(net10),
    .DE(net109),
    .Q(\u_sender.words[1][2] ),
    .CLK(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][3]$_DFFE_PP_  (.D(net11),
    .DE(net109),
    .Q(\u_sender.words[1][3] ),
    .CLK(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][4]$_DFFE_PP_  (.D(net12),
    .DE(net109),
    .Q(\u_sender.words[1][4] ),
    .CLK(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][5]$_DFFE_PP_  (.D(net13),
    .DE(net109),
    .Q(\u_sender.words[1][5] ),
    .CLK(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][6]$_DFFE_PP_  (.D(net14),
    .DE(net109),
    .Q(\u_sender.words[1][6] ),
    .CLK(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][7]$_DFFE_PP_  (.D(net15),
    .DE(net109),
    .Q(\u_sender.words[1][7] ),
    .CLK(clknet_leaf_24_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][8]$_DFFE_PP_  (.D(net16),
    .DE(net109),
    .Q(\u_sender.words[1][8] ),
    .CLK(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[1][9]$_DFFE_PP_  (.D(net17),
    .DE(net109),
    .Q(\u_sender.words[1][9] ),
    .CLK(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][0]$_DFFE_PP_  (.D(net2),
    .DE(net110),
    .Q(\u_sender.words[2][0] ),
    .CLK(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][10]$_DFFE_PP_  (.D(net3),
    .DE(net110),
    .Q(\u_sender.words[2][10] ),
    .CLK(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][11]$_DFFE_PP_  (.D(net4),
    .DE(net110),
    .Q(\u_sender.words[2][11] ),
    .CLK(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][12]$_DFFE_PP_  (.D(net5),
    .DE(net110),
    .Q(\u_sender.words[2][12] ),
    .CLK(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][13]$_DFFE_PP_  (.D(net6),
    .DE(net110),
    .Q(\u_sender.words[2][13] ),
    .CLK(clknet_leaf_21_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][14]$_DFFE_PP_  (.D(net7),
    .DE(net110),
    .Q(\u_sender.words[2][14] ),
    .CLK(clknet_leaf_22_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][15]$_DFFE_PP_  (.D(net8),
    .DE(net110),
    .Q(\u_sender.words[2][15] ),
    .CLK(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][1]$_DFFE_PP_  (.D(net9),
    .DE(net110),
    .Q(\u_sender.words[2][1] ),
    .CLK(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][2]$_DFFE_PP_  (.D(net10),
    .DE(net110),
    .Q(\u_sender.words[2][2] ),
    .CLK(clknet_leaf_7_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][3]$_DFFE_PP_  (.D(net11),
    .DE(net110),
    .Q(\u_sender.words[2][3] ),
    .CLK(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][4]$_DFFE_PP_  (.D(net12),
    .DE(net110),
    .Q(\u_sender.words[2][4] ),
    .CLK(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][5]$_DFFE_PP_  (.D(net13),
    .DE(net110),
    .Q(\u_sender.words[2][5] ),
    .CLK(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][6]$_DFFE_PP_  (.D(net14),
    .DE(net110),
    .Q(\u_sender.words[2][6] ),
    .CLK(clknet_leaf_7_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][7]$_DFFE_PP_  (.D(net15),
    .DE(net110),
    .Q(\u_sender.words[2][7] ),
    .CLK(clknet_leaf_24_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][8]$_DFFE_PP_  (.D(net16),
    .DE(net110),
    .Q(\u_sender.words[2][8] ),
    .CLK(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[2][9]$_DFFE_PP_  (.D(net17),
    .DE(net110),
    .Q(\u_sender.words[2][9] ),
    .CLK(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][0]$_DFFE_PP_  (.D(net2),
    .DE(net101),
    .Q(\u_sender.words[3][0] ),
    .CLK(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][10]$_DFFE_PP_  (.D(net3),
    .DE(net101),
    .Q(\u_sender.words[3][10] ),
    .CLK(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][11]$_DFFE_PP_  (.D(net4),
    .DE(net101),
    .Q(\u_sender.words[3][11] ),
    .CLK(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][12]$_DFFE_PP_  (.D(net5),
    .DE(net101),
    .Q(\u_sender.words[3][12] ),
    .CLK(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][13]$_DFFE_PP_  (.D(net6),
    .DE(net101),
    .Q(\u_sender.words[3][13] ),
    .CLK(clknet_leaf_21_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][14]$_DFFE_PP_  (.D(net7),
    .DE(net101),
    .Q(\u_sender.words[3][14] ),
    .CLK(clknet_leaf_22_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][15]$_DFFE_PP_  (.D(net8),
    .DE(net101),
    .Q(\u_sender.words[3][15] ),
    .CLK(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][1]$_DFFE_PP_  (.D(net9),
    .DE(net101),
    .Q(\u_sender.words[3][1] ),
    .CLK(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][2]$_DFFE_PP_  (.D(net10),
    .DE(net101),
    .Q(\u_sender.words[3][2] ),
    .CLK(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][3]$_DFFE_PP_  (.D(net11),
    .DE(net101),
    .Q(\u_sender.words[3][3] ),
    .CLK(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][4]$_DFFE_PP_  (.D(net12),
    .DE(net101),
    .Q(\u_sender.words[3][4] ),
    .CLK(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][5]$_DFFE_PP_  (.D(net13),
    .DE(net101),
    .Q(\u_sender.words[3][5] ),
    .CLK(clknet_leaf_5_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][6]$_DFFE_PP_  (.D(net14),
    .DE(net101),
    .Q(\u_sender.words[3][6] ),
    .CLK(clknet_leaf_6_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][7]$_DFFE_PP_  (.D(net15),
    .DE(net101),
    .Q(\u_sender.words[3][7] ),
    .CLK(clknet_leaf_24_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][8]$_DFFE_PP_  (.D(net16),
    .DE(net101),
    .Q(\u_sender.words[3][8] ),
    .CLK(clknet_leaf_24_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[3][9]$_DFFE_PP_  (.D(net17),
    .DE(net101),
    .Q(\u_sender.words[3][9] ),
    .CLK(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][0]$_DFFE_PP_  (.D(net2),
    .DE(_0095_),
    .Q(\u_sender.words[4][0] ),
    .CLK(clknet_leaf_7_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][10]$_DFFE_PP_  (.D(net3),
    .DE(_0095_),
    .Q(\u_sender.words[4][10] ),
    .CLK(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][11]$_DFFE_PP_  (.D(net4),
    .DE(_0095_),
    .Q(\u_sender.words[4][11] ),
    .CLK(clknet_leaf_0_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][12]$_DFFE_PP_  (.D(net5),
    .DE(_0095_),
    .Q(\u_sender.words[4][12] ),
    .CLK(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][13]$_DFFE_PP_  (.D(net6),
    .DE(_0095_),
    .Q(\u_sender.words[4][13] ),
    .CLK(clknet_leaf_0_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][14]$_DFFE_PP_  (.D(net7),
    .DE(_0095_),
    .Q(\u_sender.words[4][14] ),
    .CLK(clknet_leaf_0_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][15]$_DFFE_PP_  (.D(net8),
    .DE(_0095_),
    .Q(\u_sender.words[4][15] ),
    .CLK(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][1]$_DFFE_PP_  (.D(net9),
    .DE(_0095_),
    .Q(\u_sender.words[4][1] ),
    .CLK(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][2]$_DFFE_PP_  (.D(net10),
    .DE(_0095_),
    .Q(\u_sender.words[4][2] ),
    .CLK(clknet_leaf_7_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][3]$_DFFE_PP_  (.D(net11),
    .DE(_0095_),
    .Q(\u_sender.words[4][3] ),
    .CLK(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][4]$_DFFE_PP_  (.D(net12),
    .DE(_0095_),
    .Q(\u_sender.words[4][4] ),
    .CLK(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][5]$_DFFE_PP_  (.D(net13),
    .DE(_0095_),
    .Q(\u_sender.words[4][5] ),
    .CLK(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][6]$_DFFE_PP_  (.D(net14),
    .DE(_0095_),
    .Q(\u_sender.words[4][6] ),
    .CLK(clknet_leaf_7_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][7]$_DFFE_PP_  (.D(net15),
    .DE(_0095_),
    .Q(\u_sender.words[4][7] ),
    .CLK(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][8]$_DFFE_PP_  (.D(net16),
    .DE(_0095_),
    .Q(\u_sender.words[4][8] ),
    .CLK(clknet_leaf_0_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[4][9]$_DFFE_PP_  (.D(net17),
    .DE(_0095_),
    .Q(\u_sender.words[4][9] ),
    .CLK(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][0]$_DFFE_PP_  (.D(net2),
    .DE(_0096_),
    .Q(\u_sender.words[5][0] ),
    .CLK(clknet_leaf_7_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][10]$_DFFE_PP_  (.D(net3),
    .DE(_0096_),
    .Q(\u_sender.words[5][10] ),
    .CLK(clknet_leaf_7_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][11]$_DFFE_PP_  (.D(net4),
    .DE(_0096_),
    .Q(\u_sender.words[5][11] ),
    .CLK(clknet_leaf_0_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][12]$_DFFE_PP_  (.D(net5),
    .DE(_0096_),
    .Q(\u_sender.words[5][12] ),
    .CLK(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][13]$_DFFE_PP_  (.D(net6),
    .DE(_0096_),
    .Q(\u_sender.words[5][13] ),
    .CLK(clknet_leaf_0_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][14]$_DFFE_PP_  (.D(net7),
    .DE(_0096_),
    .Q(\u_sender.words[5][14] ),
    .CLK(clknet_leaf_0_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][15]$_DFFE_PP_  (.D(net8),
    .DE(_0096_),
    .Q(\u_sender.words[5][15] ),
    .CLK(clknet_leaf_23_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][1]$_DFFE_PP_  (.D(net9),
    .DE(_0096_),
    .Q(\u_sender.words[5][1] ),
    .CLK(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][2]$_DFFE_PP_  (.D(net10),
    .DE(_0096_),
    .Q(\u_sender.words[5][2] ),
    .CLK(clknet_leaf_7_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][3]$_DFFE_PP_  (.D(net11),
    .DE(_0096_),
    .Q(\u_sender.words[5][3] ),
    .CLK(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][4]$_DFFE_PP_  (.D(net12),
    .DE(_0096_),
    .Q(\u_sender.words[5][4] ),
    .CLK(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][5]$_DFFE_PP_  (.D(net13),
    .DE(_0096_),
    .Q(\u_sender.words[5][5] ),
    .CLK(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][6]$_DFFE_PP_  (.D(net14),
    .DE(_0096_),
    .Q(\u_sender.words[5][6] ),
    .CLK(clknet_leaf_7_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][7]$_DFFE_PP_  (.D(net15),
    .DE(_0096_),
    .Q(\u_sender.words[5][7] ),
    .CLK(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][8]$_DFFE_PP_  (.D(net16),
    .DE(_0096_),
    .Q(\u_sender.words[5][8] ),
    .CLK(clknet_leaf_0_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[5][9]$_DFFE_PP_  (.D(net17),
    .DE(_0096_),
    .Q(\u_sender.words[5][9] ),
    .CLK(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][0]$_DFFE_PP_  (.D(net2),
    .DE(_0097_),
    .Q(\u_sender.words[6][0] ),
    .CLK(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][10]$_DFFE_PP_  (.D(net3),
    .DE(_0097_),
    .Q(\u_sender.words[6][10] ),
    .CLK(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][11]$_DFFE_PP_  (.D(net4),
    .DE(_0097_),
    .Q(\u_sender.words[6][11] ),
    .CLK(clknet_leaf_24_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][12]$_DFFE_PP_  (.D(net5),
    .DE(_0097_),
    .Q(\u_sender.words[6][12] ),
    .CLK(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][13]$_DFFE_PP_  (.D(net6),
    .DE(_0097_),
    .Q(\u_sender.words[6][13] ),
    .CLK(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][14]$_DFFE_PP_  (.D(net7),
    .DE(_0097_),
    .Q(\u_sender.words[6][14] ),
    .CLK(clknet_leaf_0_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][15]$_DFFE_PP_  (.D(net8),
    .DE(_0097_),
    .Q(\u_sender.words[6][15] ),
    .CLK(clknet_leaf_24_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][1]$_DFFE_PP_  (.D(net9),
    .DE(_0097_),
    .Q(\u_sender.words[6][1] ),
    .CLK(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][2]$_DFFE_PP_  (.D(net10),
    .DE(_0097_),
    .Q(\u_sender.words[6][2] ),
    .CLK(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][3]$_DFFE_PP_  (.D(net11),
    .DE(_0097_),
    .Q(\u_sender.words[6][3] ),
    .CLK(clknet_leaf_4_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][4]$_DFFE_PP_  (.D(net12),
    .DE(_0097_),
    .Q(\u_sender.words[6][4] ),
    .CLK(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][5]$_DFFE_PP_  (.D(net13),
    .DE(_0097_),
    .Q(\u_sender.words[6][5] ),
    .CLK(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][6]$_DFFE_PP_  (.D(net14),
    .DE(_0097_),
    .Q(\u_sender.words[6][6] ),
    .CLK(clknet_leaf_7_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][7]$_DFFE_PP_  (.D(net15),
    .DE(_0097_),
    .Q(\u_sender.words[6][7] ),
    .CLK(clknet_leaf_24_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][8]$_DFFE_PP_  (.D(net16),
    .DE(_0097_),
    .Q(\u_sender.words[6][8] ),
    .CLK(clknet_leaf_24_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[6][9]$_DFFE_PP_  (.D(net17),
    .DE(_0097_),
    .Q(\u_sender.words[6][9] ),
    .CLK(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][0]$_DFFE_PP_  (.D(net2),
    .DE(_0098_),
    .Q(\u_sender.words[7][0] ),
    .CLK(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][10]$_DFFE_PP_  (.D(net3),
    .DE(_0098_),
    .Q(\u_sender.words[7][10] ),
    .CLK(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][11]$_DFFE_PP_  (.D(net4),
    .DE(_0098_),
    .Q(\u_sender.words[7][11] ),
    .CLK(clknet_leaf_0_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][12]$_DFFE_PP_  (.D(net5),
    .DE(_0098_),
    .Q(\u_sender.words[7][12] ),
    .CLK(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][13]$_DFFE_PP_  (.D(net6),
    .DE(_0098_),
    .Q(\u_sender.words[7][13] ),
    .CLK(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][14]$_DFFE_PP_  (.D(net7),
    .DE(_0098_),
    .Q(\u_sender.words[7][14] ),
    .CLK(clknet_leaf_0_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][15]$_DFFE_PP_  (.D(net8),
    .DE(_0098_),
    .Q(\u_sender.words[7][15] ),
    .CLK(clknet_leaf_24_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][1]$_DFFE_PP_  (.D(net9),
    .DE(_0098_),
    .Q(\u_sender.words[7][1] ),
    .CLK(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][2]$_DFFE_PP_  (.D(net10),
    .DE(_0098_),
    .Q(\u_sender.words[7][2] ),
    .CLK(clknet_leaf_1_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][3]$_DFFE_PP_  (.D(net11),
    .DE(_0098_),
    .Q(\u_sender.words[7][3] ),
    .CLK(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][4]$_DFFE_PP_  (.D(net12),
    .DE(_0098_),
    .Q(\u_sender.words[7][4] ),
    .CLK(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][5]$_DFFE_PP_  (.D(net13),
    .DE(_0098_),
    .Q(\u_sender.words[7][5] ),
    .CLK(clknet_leaf_2_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][6]$_DFFE_PP_  (.D(net14),
    .DE(_0098_),
    .Q(\u_sender.words[7][6] ),
    .CLK(clknet_leaf_7_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][7]$_DFFE_PP_  (.D(net15),
    .DE(_0098_),
    .Q(\u_sender.words[7][7] ),
    .CLK(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][8]$_DFFE_PP_  (.D(net16),
    .DE(_0098_),
    .Q(\u_sender.words[7][8] ),
    .CLK(clknet_leaf_24_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[7][9]$_DFFE_PP_  (.D(net17),
    .DE(_0098_),
    .Q(\u_sender.words[7][9] ),
    .CLK(clknet_leaf_3_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][0]$_DFFE_PP_  (.D(net2),
    .DE(_0099_),
    .Q(\u_sender.words[8][0] ),
    .CLK(clknet_leaf_13_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][10]$_DFFE_PP_  (.D(net3),
    .DE(_0099_),
    .Q(\u_sender.words[8][10] ),
    .CLK(clknet_leaf_9_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][11]$_DFFE_PP_  (.D(net4),
    .DE(_0099_),
    .Q(\u_sender.words[8][11] ),
    .CLK(clknet_leaf_19_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][12]$_DFFE_PP_  (.D(net5),
    .DE(_0099_),
    .Q(\u_sender.words[8][12] ),
    .CLK(clknet_leaf_13_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][13]$_DFFE_PP_  (.D(net6),
    .DE(_0099_),
    .Q(\u_sender.words[8][13] ),
    .CLK(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][14]$_DFFE_PP_  (.D(net7),
    .DE(_0099_),
    .Q(\u_sender.words[8][14] ),
    .CLK(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][15]$_DFFE_PP_  (.D(net8),
    .DE(_0099_),
    .Q(\u_sender.words[8][15] ),
    .CLK(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][1]$_DFFE_PP_  (.D(net9),
    .DE(_0099_),
    .Q(\u_sender.words[8][1] ),
    .CLK(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][2]$_DFFE_PP_  (.D(net10),
    .DE(_0099_),
    .Q(\u_sender.words[8][2] ),
    .CLK(clknet_leaf_13_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][3]$_DFFE_PP_  (.D(net11),
    .DE(_0099_),
    .Q(\u_sender.words[8][3] ),
    .CLK(clknet_leaf_12_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][4]$_DFFE_PP_  (.D(net12),
    .DE(_0099_),
    .Q(\u_sender.words[8][4] ),
    .CLK(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][5]$_DFFE_PP_  (.D(net13),
    .DE(_0099_),
    .Q(\u_sender.words[8][5] ),
    .CLK(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][6]$_DFFE_PP_  (.D(net14),
    .DE(_0099_),
    .Q(\u_sender.words[8][6] ),
    .CLK(clknet_leaf_12_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][7]$_DFFE_PP_  (.D(net15),
    .DE(_0099_),
    .Q(\u_sender.words[8][7] ),
    .CLK(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][8]$_DFFE_PP_  (.D(net16),
    .DE(_0099_),
    .Q(\u_sender.words[8][8] ),
    .CLK(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[8][9]$_DFFE_PP_  (.D(net17),
    .DE(_0099_),
    .Q(\u_sender.words[8][9] ),
    .CLK(clknet_leaf_12_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][0]$_DFFE_PP_  (.D(net2),
    .DE(_0100_),
    .Q(\u_sender.words[9][0] ),
    .CLK(clknet_leaf_13_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][10]$_DFFE_PP_  (.D(net3),
    .DE(_0100_),
    .Q(\u_sender.words[9][10] ),
    .CLK(clknet_leaf_9_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][11]$_DFFE_PP_  (.D(net4),
    .DE(_0100_),
    .Q(\u_sender.words[9][11] ),
    .CLK(clknet_leaf_19_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][12]$_DFFE_PP_  (.D(net5),
    .DE(_0100_),
    .Q(\u_sender.words[9][12] ),
    .CLK(clknet_leaf_13_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][13]$_DFFE_PP_  (.D(net6),
    .DE(_0100_),
    .Q(\u_sender.words[9][13] ),
    .CLK(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][14]$_DFFE_PP_  (.D(net7),
    .DE(_0100_),
    .Q(\u_sender.words[9][14] ),
    .CLK(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][15]$_DFFE_PP_  (.D(net8),
    .DE(_0100_),
    .Q(\u_sender.words[9][15] ),
    .CLK(clknet_leaf_20_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][1]$_DFFE_PP_  (.D(net9),
    .DE(_0100_),
    .Q(\u_sender.words[9][1] ),
    .CLK(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][2]$_DFFE_PP_  (.D(net10),
    .DE(_0100_),
    .Q(\u_sender.words[9][2] ),
    .CLK(clknet_leaf_13_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][3]$_DFFE_PP_  (.D(net11),
    .DE(_0100_),
    .Q(\u_sender.words[9][3] ),
    .CLK(clknet_leaf_12_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][4]$_DFFE_PP_  (.D(net12),
    .DE(_0100_),
    .Q(\u_sender.words[9][4] ),
    .CLK(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][5]$_DFFE_PP_  (.D(net13),
    .DE(_0100_),
    .Q(\u_sender.words[9][5] ),
    .CLK(clknet_leaf_8_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][6]$_DFFE_PP_  (.D(net14),
    .DE(_0100_),
    .Q(\u_sender.words[9][6] ),
    .CLK(clknet_leaf_12_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][7]$_DFFE_PP_  (.D(net15),
    .DE(_0100_),
    .Q(\u_sender.words[9][7] ),
    .CLK(clknet_leaf_15_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][8]$_DFFE_PP_  (.D(net16),
    .DE(_0100_),
    .Q(\u_sender.words[9][8] ),
    .CLK(clknet_leaf_18_CLK_A));
 sky130_fd_sc_hd__edfxtp_1 \u_sender.words[9][9]$_DFFE_PP_  (.D(net17),
    .DE(_0100_),
    .Q(\u_sender.words[9][9] ),
    .CLK(clknet_leaf_14_CLK_A));
endmodule
