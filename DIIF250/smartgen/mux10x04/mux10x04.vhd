-- Version: 7.1 7.1.0.14

library ieee;
use ieee.std_logic_1164.all;
library proasic3;

entity mux10x04 is 
    port( Data0_port : in std_logic_vector(9 downto 0); 
        Data1_port : in std_logic_vector(9 downto 0); Data2_port : 
        in std_logic_vector(9 downto 0); Data3_port : in 
        std_logic_vector(9 downto 0);Sel0, Sel1 : in std_logic; 
        Result : out std_logic_vector(9 downto 0)) ;
end mux10x04;


architecture DEF_ARCH of  mux10x04 is

    component MX2
        port(A, B, S : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component BUFF
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    signal SelAux_0_0_net, SelAux_0_5_net, SelAux_0_10_net, 
        SelAux_0_15_net, SelAux_1_0_net, SelAux_1_5_net, MX2_10_Y, 
        MX2_16_Y, MX2_0_Y, MX2_8_Y, MX2_6_Y, MX2_4_Y, MX2_14_Y, 
        MX2_17_Y, MX2_18_Y, MX2_5_Y, MX2_15_Y, MX2_13_Y, MX2_7_Y, 
        MX2_1_Y, MX2_11_Y, MX2_19_Y, MX2_2_Y, MX2_12_Y, MX2_9_Y, 
        MX2_3_Y : std_logic ;
    begin   

    MX2_Result_3_inst : MX2
      port map(A => MX2_14_Y, B => MX2_17_Y, S => SelAux_1_0_net, 
        Y => Result(3));
    BUFF_SelAux_1_5_inst : BUFF
      port map(A => Sel1, Y => SelAux_1_5_net);
    MX2_Result_6_inst : MX2
      port map(A => MX2_0_Y, B => MX2_8_Y, S => SelAux_1_5_net, 
        Y => Result(6));
    MX2_Result_9_inst : MX2
      port map(A => MX2_10_Y, B => MX2_16_Y, S => SelAux_1_5_net, 
        Y => Result(9));
    MX2_19 : MX2
      port map(A => Data2_port(1), B => Data3_port(1), S => 
        SelAux_0_0_net, Y => MX2_19_Y);
    MX2_9 : MX2
      port map(A => Data0_port(0), B => Data1_port(0), S => 
        SelAux_0_0_net, Y => MX2_9_Y);
    MX2_0 : MX2
      port map(A => Data0_port(6), B => Data1_port(6), S => 
        SelAux_0_10_net, Y => MX2_0_Y);
    BUFF_SelAux_0_15_inst : BUFF
      port map(A => Sel0, Y => SelAux_0_15_net);
    BUFF_SelAux_1_0_inst : BUFF
      port map(A => Sel1, Y => SelAux_1_0_net);
    MX2_11 : MX2
      port map(A => Data0_port(1), B => Data1_port(1), S => 
        SelAux_0_0_net, Y => MX2_11_Y);
    MX2_6 : MX2
      port map(A => Data0_port(8), B => Data1_port(8), S => 
        SelAux_0_15_net, Y => MX2_6_Y);
    MX2_3 : MX2
      port map(A => Data2_port(0), B => Data3_port(0), S => 
        SelAux_0_0_net, Y => MX2_3_Y);
    MX2_Result_8_inst : MX2
      port map(A => MX2_6_Y, B => MX2_4_Y, S => SelAux_1_5_net, 
        Y => Result(8));
    MX2_10 : MX2
      port map(A => Data0_port(9), B => Data1_port(9), S => 
        SelAux_0_15_net, Y => MX2_10_Y);
    MX2_Result_0_inst : MX2
      port map(A => MX2_9_Y, B => MX2_3_Y, S => SelAux_1_0_net, 
        Y => Result(0));
    BUFF_SelAux_0_10_inst : BUFF
      port map(A => Sel0, Y => SelAux_0_10_net);
    MX2_4 : MX2
      port map(A => Data2_port(8), B => Data3_port(8), S => 
        SelAux_0_15_net, Y => MX2_4_Y);
    MX2_Result_2_inst : MX2
      port map(A => MX2_18_Y, B => MX2_5_Y, S => SelAux_1_0_net, 
        Y => Result(2));
    BUFF_SelAux_0_0_inst : BUFF
      port map(A => Sel0, Y => SelAux_0_0_net);
    MX2_Result_5_inst : MX2
      port map(A => MX2_15_Y, B => MX2_13_Y, S => SelAux_1_5_net, 
        Y => Result(5));
    MX2_5 : MX2
      port map(A => Data2_port(2), B => Data3_port(2), S => 
        SelAux_0_5_net, Y => MX2_5_Y);
    MX2_17 : MX2
      port map(A => Data2_port(3), B => Data3_port(3), S => 
        SelAux_0_5_net, Y => MX2_17_Y);
    MX2_15 : MX2
      port map(A => Data0_port(5), B => Data1_port(5), S => 
        SelAux_0_10_net, Y => MX2_15_Y);
    BUFF_SelAux_0_5_inst : BUFF
      port map(A => Sel0, Y => SelAux_0_5_net);
    MX2_8 : MX2
      port map(A => Data2_port(6), B => Data3_port(6), S => 
        SelAux_0_10_net, Y => MX2_8_Y);
    MX2_Result_1_inst : MX2
      port map(A => MX2_11_Y, B => MX2_19_Y, S => SelAux_1_0_net, 
        Y => Result(1));
    MX2_16 : MX2
      port map(A => Data2_port(9), B => Data3_port(9), S => 
        SelAux_0_15_net, Y => MX2_16_Y);
    MX2_2 : MX2
      port map(A => Data0_port(7), B => Data1_port(7), S => 
        SelAux_0_10_net, Y => MX2_2_Y);
    MX2_Result_7_inst : MX2
      port map(A => MX2_2_Y, B => MX2_12_Y, S => SelAux_1_5_net, 
        Y => Result(7));
    MX2_7 : MX2
      port map(A => Data0_port(4), B => Data1_port(4), S => 
        SelAux_0_5_net, Y => MX2_7_Y);
    MX2_13 : MX2
      port map(A => Data2_port(5), B => Data3_port(5), S => 
        SelAux_0_10_net, Y => MX2_13_Y);
    MX2_1 : MX2
      port map(A => Data2_port(4), B => Data3_port(4), S => 
        SelAux_0_5_net, Y => MX2_1_Y);
    MX2_14 : MX2
      port map(A => Data0_port(3), B => Data1_port(3), S => 
        SelAux_0_5_net, Y => MX2_14_Y);
    MX2_18 : MX2
      port map(A => Data0_port(2), B => Data1_port(2), S => 
        SelAux_0_0_net, Y => MX2_18_Y);
    MX2_12 : MX2
      port map(A => Data2_port(7), B => Data3_port(7), S => 
        SelAux_0_15_net, Y => MX2_12_Y);
    MX2_Result_4_inst : MX2
      port map(A => MX2_7_Y, B => MX2_1_Y, S => SelAux_1_0_net, 
        Y => Result(4));
end DEF_ARCH;
