-- Version: 7.1 7.1.0.14

library ieee;
use ieee.std_logic_1164.all;
library proasic3;

entity piso18en is 
    port( Data : in std_logic_vector(17 downto 0);Enable, Shiften, 
        Shiftin, Aclr, Clock : in std_logic;  Shiftout : out 
        std_logic) ;
end piso18en;


architecture DEF_ARCH of  piso18en is

    component MX2
        port(A, B, S : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component BUFF
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component DFN1C1
        port(D, CLK, CLR : in std_logic := 'U'; Q : out std_logic
        ) ;
    end component;

    signal Shiftout_1_net, BUFF_4_Y, BUFF_3_Y, BUFF_6_Y, BUFF_2_Y, 
        BUFF_1_Y, BUFF_0_Y, BUFF_5_Y, BUFF_8_Y, BUFF_7_Y, 
        DFN1C1_8_Q, DFN1C1_7_Q, DFN1C1_15_Q, DFN1C1_13_Q, 
        DFN1C1_14_Q, DFN1C1_2_Q, DFN1C1_9_Q, DFN1C1_11_Q, 
        DFN1C1_3_Q, DFN1C1_5_Q, DFN1C1_0_Q, DFN1C1_16_Q, 
        DFN1C1_10_Q, DFN1C1_4_Q, DFN1C1_6_Q, DFN1C1_1_Q, 
        DFN1C1_12_Q, MX2_9_Y, MX2_44_Y, MX2_42_Y, MX2_51_Y, 
        MX2_18_Y, MX2_0_Y, MX2_53_Y, MX2_50_Y, MX2_14_Y, MX2_35_Y, 
        MX2_21_Y, MX2_39_Y, MX2_23_Y, MX2_10_Y, MX2_5_Y, MX2_52_Y, 
        MX2_7_Y, MX2_16_Y, MX2_17_Y, MX2_30_Y, MX2_38_Y, MX2_48_Y, 
        MX2_29_Y, MX2_46_Y, MX2_1_Y, MX2_20_Y, MX2_25_Y, MX2_47_Y, 
        MX2_34_Y, MX2_32_Y, MX2_26_Y, MX2_31_Y, MX2_4_Y, MX2_8_Y, 
        MX2_41_Y, MX2_33_Y, MX2_19_Y, MX2_40_Y, MX2_36_Y, 
        MX2_49_Y, MX2_13_Y, MX2_27_Y, MX2_12_Y, MX2_24_Y, MX2_6_Y, 
        MX2_11_Y, MX2_37_Y, MX2_43_Y, MX2_15_Y, MX2_22_Y, MX2_2_Y, 
        MX2_28_Y, MX2_45_Y, MX2_3_Y : std_logic ;
    begin   

    Shiftout <= Shiftout_1_net;
    
    MX2_18 : MX2
      port map(A => Data(3), B => Data(3), S => BUFF_2_Y, Y => 
        MX2_18_Y);
    BUFF_6 : BUFF
      port map(A => Enable, Y => BUFF_6_Y);
    MX2_12 : MX2
      port map(A => DFN1C1_1_Q, B => DFN1C1_6_Q, S => BUFF_0_Y, 
        Y => MX2_12_Y);
    DFN1C1_1 : DFN1C1
      port map(D => MX2_6_Y, CLK => Clock, CLR => BUFF_7_Y, Q => 
        DFN1C1_1_Q);
    MX2_10 : MX2
      port map(A => Data(0), B => Data(0), S => BUFF_2_Y, Y => 
        MX2_10_Y);
    DFN1C1_11 : DFN1C1
      port map(D => MX2_3_Y, CLK => Clock, CLR => BUFF_8_Y, Q => 
        DFN1C1_11_Q);
    MX2_7 : MX2
      port map(A => Data(6), B => Data(6), S => BUFF_1_Y, Y => 
        MX2_7_Y);
    MX2_53 : MX2
      port map(A => DFN1C1_7_Q, B => DFN1C1_8_Q, S => BUFF_2_Y, 
        Y => MX2_53_Y);
    MX2_15 : MX2
      port map(A => DFN1C1_16_Q, B => DFN1C1_0_Q, S => BUFF_1_Y, 
        Y => MX2_15_Y);
    BUFF_0 : BUFF
      port map(A => Shiften, Y => BUFF_0_Y);
    MX2_26 : MX2
      port map(A => DFN1C1_3_Q, B => DFN1C1_11_Q, S => BUFF_1_Y, 
        Y => MX2_26_Y);
    DFN1C1_0 : DFN1C1
      port map(D => MX2_42_Y, CLK => Clock, CLR => BUFF_8_Y, Q => 
        DFN1C1_0_Q);
    BUFF_8 : BUFF
      port map(A => Aclr, Y => BUFF_8_Y);
    MX2_43 : MX2
      port map(A => MX2_11_Y, B => MX2_37_Y, S => BUFF_6_Y, Y => 
        MX2_43_Y);
    DFN1C1_7 : DFN1C1
      port map(D => MX2_14_Y, CLK => Clock, CLR => BUFF_5_Y, Q => 
        DFN1C1_7_Q);
    MX2_47 : MX2
      port map(A => DFN1C1_12_Q, B => DFN1C1_1_Q, S => BUFF_0_Y, 
        Y => MX2_47_Y);
    MX2_16 : MX2
      port map(A => MX2_52_Y, B => MX2_7_Y, S => BUFF_3_Y, Y => 
        MX2_16_Y);
    MX2_51 : MX2
      port map(A => DFN1C1_13_Q, B => DFN1C1_15_Q, S => BUFF_2_Y, 
        Y => MX2_51_Y);
    MX2_34 : MX2
      port map(A => Data(16), B => Data(16), S => BUFF_0_Y, Y => 
        MX2_34_Y);
    MX2_52 : MX2
      port map(A => DFN1C1_9_Q, B => DFN1C1_2_Q, S => BUFF_1_Y, 
        Y => MX2_52_Y);
    BUFF_7 : BUFF
      port map(A => Aclr, Y => BUFF_7_Y);
    MX2_2 : MX2
      port map(A => MX2_15_Y, B => MX2_22_Y, S => BUFF_3_Y, Y => 
        MX2_2_Y);
    MX2_50 : MX2
      port map(A => Data(1), B => Data(1), S => BUFF_2_Y, Y => 
        MX2_50_Y);
    MX2_49 : MX2
      port map(A => DFN1C1_4_Q, B => DFN1C1_10_Q, S => BUFF_0_Y, 
        Y => MX2_49_Y);
    MX2_41 : MX2
      port map(A => Data(4), B => Data(4), S => BUFF_2_Y, Y => 
        MX2_41_Y);
    MX2_48 : MX2
      port map(A => DFN1C1_6_Q, B => DFN1C1_4_Q, S => BUFF_0_Y, 
        Y => MX2_48_Y);
    MX2_42 : MX2
      port map(A => MX2_9_Y, B => MX2_44_Y, S => BUFF_3_Y, Y => 
        MX2_42_Y);
    MX2_1 : MX2
      port map(A => DFN1C1_5_Q, B => DFN1C1_3_Q, S => BUFF_1_Y, 
        Y => MX2_1_Y);
    MX2_40 : MX2
      port map(A => Data(17), B => Data(17), S => BUFF_0_Y, Y => 
        MX2_40_Y);
    DFN1C1_4 : DFN1C1
      port map(D => MX2_27_Y, CLK => Clock, CLR => BUFF_7_Y, Q => 
        DFN1C1_4_Q);
    MX2_45 : MX2
      port map(A => Data(7), B => Data(7), S => BUFF_1_Y, Y => 
        MX2_45_Y);
    MX2_0 : MX2
      port map(A => MX2_51_Y, B => MX2_18_Y, S => BUFF_4_Y, Y => 
        MX2_0_Y);
    BUFF_1 : BUFF
      port map(A => Shiften, Y => BUFF_1_Y);
    MX2_24 : MX2
      port map(A => Data(15), B => Data(15), S => BUFF_0_Y, Y => 
        MX2_24_Y);
    MX2_46 : MX2
      port map(A => MX2_48_Y, B => MX2_29_Y, S => BUFF_6_Y, Y => 
        MX2_46_Y);
    MX2_5 : MX2
      port map(A => MX2_23_Y, B => MX2_10_Y, S => BUFF_4_Y, Y => 
        MX2_5_Y);
    DFN1C1_15 : DFN1C1
      port map(D => MX2_39_Y, CLK => Clock, CLR => BUFF_5_Y, Q => 
        DFN1C1_15_Q);
    MX2_14 : MX2
      port map(A => MX2_53_Y, B => MX2_50_Y, S => BUFF_4_Y, Y => 
        MX2_14_Y);
    MX2_9 : MX2
      port map(A => DFN1C1_0_Q, B => DFN1C1_5_Q, S => BUFF_1_Y, 
        Y => MX2_9_Y);
    DFN1C1_5 : DFN1C1
      port map(D => MX2_25_Y, CLK => Clock, CLR => BUFF_8_Y, Q => 
        DFN1C1_5_Q);
    MX2_33 : MX2
      port map(A => MX2_8_Y, B => MX2_41_Y, S => BUFF_4_Y, Y => 
        MX2_33_Y);
    MX2_37 : MX2
      port map(A => Data(12), B => Data(12), S => BUFF_0_Y, Y => 
        MX2_37_Y);
    DFN1C1_14 : DFN1C1
      port map(D => MX2_33_Y, CLK => Clock, CLR => BUFF_5_Y, Q => 
        DFN1C1_14_Q);
    MX2_4 : MX2
      port map(A => MX2_26_Y, B => MX2_31_Y, S => BUFF_3_Y, Y => 
        MX2_4_Y);
    DFN1C1_3 : DFN1C1
      port map(D => MX2_4_Y, CLK => Clock, CLR => BUFF_8_Y, Q => 
        DFN1C1_3_Q);
    DFN1C1_13 : DFN1C1
      port map(D => MX2_0_Y, CLK => Clock, CLR => BUFF_5_Y, Q => 
        DFN1C1_13_Q);
    MX2_39 : MX2
      port map(A => MX2_35_Y, B => MX2_21_Y, S => BUFF_4_Y, Y => 
        MX2_39_Y);
    DFN1C1_2 : DFN1C1
      port map(D => MX2_38_Y, CLK => Clock, CLR => BUFF_5_Y, Q => 
        DFN1C1_2_Q);
    MX2_31 : MX2
      port map(A => Data(8), B => Data(8), S => BUFF_1_Y, Y => 
        MX2_31_Y);
    MX2_38 : MX2
      port map(A => MX2_17_Y, B => MX2_30_Y, S => BUFF_4_Y, Y => 
        MX2_38_Y);
    MX2_32 : MX2
      port map(A => MX2_47_Y, B => MX2_34_Y, S => BUFF_6_Y, Y => 
        MX2_32_Y);
    DFN1C1_10 : DFN1C1
      port map(D => MX2_43_Y, CLK => Clock, CLR => BUFF_7_Y, Q => 
        DFN1C1_10_Q);
    MX2_30 : MX2
      port map(A => Data(5), B => Data(5), S => BUFF_2_Y, Y => 
        MX2_30_Y);
    MX2_35 : MX2
      port map(A => DFN1C1_15_Q, B => DFN1C1_7_Q, S => BUFF_2_Y, 
        Y => MX2_35_Y);
    MX2_6 : MX2
      port map(A => MX2_12_Y, B => MX2_24_Y, S => BUFF_6_Y, Y => 
        MX2_6_Y);
    MX2_23 : MX2
      port map(A => DFN1C1_8_Q, B => Shiftin, S => BUFF_2_Y, Y => 
        MX2_23_Y);
    MX2_44 : MX2
      port map(A => Data(10), B => Data(10), S => BUFF_1_Y, Y => 
        MX2_44_Y);
    DFN1C1_6 : DFN1C1
      port map(D => MX2_46_Y, CLK => Clock, CLR => BUFF_7_Y, Q => 
        DFN1C1_6_Q);
    MX2_27 : MX2
      port map(A => MX2_49_Y, B => MX2_13_Y, S => BUFF_6_Y, Y => 
        MX2_27_Y);
    DFN1C1_Shiftout : DFN1C1
      port map(D => MX2_36_Y, CLK => Clock, CLR => BUFF_7_Y, Q => 
        Shiftout_1_net);
    MX2_36 : MX2
      port map(A => MX2_19_Y, B => MX2_40_Y, S => BUFF_6_Y, Y => 
        MX2_36_Y);
    DFN1C1_9 : DFN1C1
      port map(D => MX2_16_Y, CLK => Clock, CLR => BUFF_8_Y, Q => 
        DFN1C1_9_Q);
    MX2_13 : MX2
      port map(A => Data(13), B => Data(13), S => BUFF_0_Y, Y => 
        MX2_13_Y);
    MX2_29 : MX2
      port map(A => Data(14), B => Data(14), S => BUFF_0_Y, Y => 
        MX2_29_Y);
    MX2_17 : MX2
      port map(A => DFN1C1_2_Q, B => DFN1C1_14_Q, S => BUFF_2_Y, 
        Y => MX2_17_Y);
    MX2_21 : MX2
      port map(A => Data(2), B => Data(2), S => BUFF_2_Y, Y => 
        MX2_21_Y);
    BUFF_5 : BUFF
      port map(A => Aclr, Y => BUFF_5_Y);
    MX2_28 : MX2
      port map(A => DFN1C1_11_Q, B => DFN1C1_9_Q, S => BUFF_1_Y, 
        Y => MX2_28_Y);
    DFN1C1_12 : DFN1C1
      port map(D => MX2_32_Y, CLK => Clock, CLR => BUFF_7_Y, Q => 
        DFN1C1_12_Q);
    DFN1C1_8 : DFN1C1
      port map(D => MX2_5_Y, CLK => Clock, CLR => BUFF_5_Y, Q => 
        DFN1C1_8_Q);
    MX2_22 : MX2
      port map(A => Data(11), B => Data(11), S => BUFF_1_Y, Y => 
        MX2_22_Y);
    MX2_20 : MX2
      port map(A => Data(9), B => Data(9), S => BUFF_1_Y, Y => 
        MX2_20_Y);
    MX2_19 : MX2
      port map(A => Shiftout_1_net, B => DFN1C1_12_Q, S => 
        BUFF_0_Y, Y => MX2_19_Y);
    BUFF_4 : BUFF
      port map(A => Enable, Y => BUFF_4_Y);
    DFN1C1_16 : DFN1C1
      port map(D => MX2_2_Y, CLK => Clock, CLR => BUFF_8_Y, Q => 
        DFN1C1_16_Q);
    BUFF_3 : BUFF
      port map(A => Enable, Y => BUFF_3_Y);
    MX2_3 : MX2
      port map(A => MX2_28_Y, B => MX2_45_Y, S => BUFF_3_Y, Y => 
        MX2_3_Y);
    MX2_8 : MX2
      port map(A => DFN1C1_14_Q, B => DFN1C1_13_Q, S => BUFF_2_Y, 
        Y => MX2_8_Y);
    MX2_11 : MX2
      port map(A => DFN1C1_10_Q, B => DFN1C1_16_Q, S => BUFF_0_Y, 
        Y => MX2_11_Y);
    BUFF_2 : BUFF
      port map(A => Shiften, Y => BUFF_2_Y);
    MX2_25 : MX2
      port map(A => MX2_1_Y, B => MX2_20_Y, S => BUFF_3_Y, Y => 
        MX2_25_Y);
end DEF_ARCH;
