-- Version: 7.1 7.1.0.14

library ieee;
use ieee.std_logic_1164.all;
library proasic3;

entity mux05x08 is 
    port( Data0_port : in std_logic_vector(4 downto 0); 
        Data1_port : in std_logic_vector(4 downto 0); Data2_port : 
        in std_logic_vector(4 downto 0); Data3_port : in 
        std_logic_vector(4 downto 0); Data4_port : in 
        std_logic_vector(4 downto 0); Data5_port : in 
        std_logic_vector(4 downto 0); Data6_port : in 
        std_logic_vector(4 downto 0); Data7_port : in 
        std_logic_vector(4 downto 0);Sel0, Sel1, Sel2 : in 
        std_logic; Result : out std_logic_vector(4 downto 0)) ;
end mux05x08;


architecture DEF_ARCH of  mux05x08 is

    component MX2
        port(A, B, S : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component BUFF
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    signal SelAux_0_0_net, SelAux_0_5_net, SelAux_0_10_net, 
        SelAux_0_15_net, SelAux_1_0_net, SelAux_1_5_net, MX2_7_Y, 
        MX2_2_Y, MX2_3_Y, MX2_26_Y, MX2_0_Y, MX2_12_Y, MX2_15_Y, 
        MX2_27_Y, MX2_22_Y, MX2_25_Y, MX2_17_Y, MX2_13_Y, 
        MX2_28_Y, MX2_5_Y, MX2_21_Y, MX2_18_Y, MX2_23_Y, MX2_19_Y, 
        MX2_10_Y, MX2_4_Y, MX2_16_Y, MX2_1_Y, MX2_11_Y, MX2_20_Y, 
        MX2_14_Y, MX2_29_Y, MX2_6_Y, MX2_24_Y, MX2_8_Y, MX2_9_Y : std_logic ;
    begin   

    MX2_Result_3_inst : MX2
      port map(A => MX2_22_Y, B => MX2_25_Y, S => Sel2, Y => 
        Result(3));
    MX2_29 : MX2
      port map(A => Data2_port(1), B => Data3_port(1), S => 
        SelAux_0_5_net, Y => MX2_29_Y);
    BUFF_SelAux_1_5_inst : BUFF
      port map(A => Sel1, Y => SelAux_1_5_net);
    MX2_19 : MX2
      port map(A => Data6_port(2), B => Data7_port(2), S => 
        SelAux_0_10_net, Y => MX2_19_Y);
    MX2_9 : MX2
      port map(A => Data6_port(1), B => Data7_port(1), S => 
        SelAux_0_5_net, Y => MX2_9_Y);
    MX2_0 : MX2
      port map(A => Data4_port(4), B => Data5_port(4), S => 
        SelAux_0_15_net, Y => MX2_0_Y);
    MX2_21 : MX2
      port map(A => MX2_28_Y, B => MX2_5_Y, S => SelAux_1_0_net, 
        Y => MX2_21_Y);
    BUFF_SelAux_0_15_inst : BUFF
      port map(A => Sel0, Y => SelAux_0_15_net);
    BUFF_SelAux_1_0_inst : BUFF
      port map(A => Sel1, Y => SelAux_1_0_net);
    MX2_11 : MX2
      port map(A => Data4_port(0), B => Data5_port(0), S => 
        SelAux_0_0_net, Y => MX2_11_Y);
    MX2_6 : MX2
      port map(A => MX2_14_Y, B => MX2_29_Y, S => SelAux_1_0_net, 
        Y => MX2_6_Y);
    MX2_20 : MX2
      port map(A => Data6_port(0), B => Data7_port(0), S => 
        SelAux_0_0_net, Y => MX2_20_Y);
    MX2_3 : MX2
      port map(A => MX2_7_Y, B => MX2_2_Y, S => SelAux_1_5_net, 
        Y => MX2_3_Y);
    MX2_10 : MX2
      port map(A => Data0_port(0), B => Data1_port(0), S => 
        SelAux_0_0_net, Y => MX2_10_Y);
    BUFF_SelAux_0_10_inst : BUFF
      port map(A => Sel0, Y => SelAux_0_10_net);
    MX2_Result_0_inst : MX2
      port map(A => MX2_16_Y, B => MX2_1_Y, S => Sel2, Y => 
        Result(0));
    MX2_4 : MX2
      port map(A => Data2_port(0), B => Data3_port(0), S => 
        SelAux_0_0_net, Y => MX2_4_Y);
    MX2_Result_2_inst : MX2
      port map(A => MX2_21_Y, B => MX2_18_Y, S => Sel2, Y => 
        Result(2));
    BUFF_SelAux_0_0_inst : BUFF
      port map(A => Sel0, Y => SelAux_0_0_net);
    MX2_27 : MX2
      port map(A => Data2_port(3), B => Data3_port(3), S => 
        SelAux_0_10_net, Y => MX2_27_Y);
    MX2_25 : MX2
      port map(A => MX2_17_Y, B => MX2_13_Y, S => SelAux_1_5_net, 
        Y => MX2_25_Y);
    MX2_5 : MX2
      port map(A => Data2_port(2), B => Data3_port(2), S => 
        SelAux_0_5_net, Y => MX2_5_Y);
    MX2_26 : MX2
      port map(A => MX2_0_Y, B => MX2_12_Y, S => SelAux_1_5_net, 
        Y => MX2_26_Y);
    MX2_17 : MX2
      port map(A => Data4_port(3), B => Data5_port(3), S => 
        SelAux_0_10_net, Y => MX2_17_Y);
    MX2_Result_1_inst : MX2
      port map(A => MX2_6_Y, B => MX2_24_Y, S => Sel2, Y => 
        Result(1));
    MX2_15 : MX2
      port map(A => Data0_port(3), B => Data1_port(3), S => 
        SelAux_0_10_net, Y => MX2_15_Y);
    BUFF_SelAux_0_5_inst : BUFF
      port map(A => Sel0, Y => SelAux_0_5_net);
    MX2_8 : MX2
      port map(A => Data4_port(1), B => Data5_port(1), S => 
        SelAux_0_5_net, Y => MX2_8_Y);
    MX2_16 : MX2
      port map(A => MX2_10_Y, B => MX2_4_Y, S => SelAux_1_0_net, 
        Y => MX2_16_Y);
    MX2_23 : MX2
      port map(A => Data4_port(2), B => Data5_port(2), S => 
        SelAux_0_10_net, Y => MX2_23_Y);
    MX2_2 : MX2
      port map(A => Data2_port(4), B => Data3_port(4), S => 
        SelAux_0_15_net, Y => MX2_2_Y);
    MX2_24 : MX2
      port map(A => MX2_8_Y, B => MX2_9_Y, S => SelAux_1_0_net, 
        Y => MX2_24_Y);
    MX2_7 : MX2
      port map(A => Data0_port(4), B => Data1_port(4), S => 
        SelAux_0_15_net, Y => MX2_7_Y);
    MX2_13 : MX2
      port map(A => Data6_port(3), B => Data7_port(3), S => 
        SelAux_0_15_net, Y => MX2_13_Y);
    MX2_1 : MX2
      port map(A => MX2_11_Y, B => MX2_20_Y, S => SelAux_1_0_net, 
        Y => MX2_1_Y);
    MX2_14 : MX2
      port map(A => Data0_port(1), B => Data1_port(1), S => 
        SelAux_0_0_net, Y => MX2_14_Y);
    MX2_28 : MX2
      port map(A => Data0_port(2), B => Data1_port(2), S => 
        SelAux_0_5_net, Y => MX2_28_Y);
    MX2_22 : MX2
      port map(A => MX2_15_Y, B => MX2_27_Y, S => SelAux_1_5_net, 
        Y => MX2_22_Y);
    MX2_Result_4_inst : MX2
      port map(A => MX2_3_Y, B => MX2_26_Y, S => Sel2, Y => 
        Result(4));
    MX2_18 : MX2
      port map(A => MX2_23_Y, B => MX2_19_Y, S => SelAux_1_5_net, 
        Y => MX2_18_Y);
    MX2_12 : MX2
      port map(A => Data6_port(4), B => Data7_port(4), S => 
        SelAux_0_15_net, Y => MX2_12_Y);
end DEF_ARCH;
