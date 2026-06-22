-- Version: 7.1 7.1.0.14

library ieee;
use ieee.std_logic_1164.all;
library proasic3;

entity sipo20en is 
    port(Shiften, Shiftin, Aclr, Clock : in std_logic; Q : out 
        std_logic_vector(19 downto 0)) ;
end sipo20en;


architecture DEF_ARCH of  sipo20en is

    component BUFF
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component DFN1C1
        port(D, CLK, CLR : in std_logic := 'U'; Q : out std_logic
        ) ;
    end component;

    component MX2
        port(A, B, S : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    signal Q_0_net, Q_1_net, Q_2_net, Q_3_net, Q_4_net, Q_5_net, 
        Q_6_net, Q_7_net, Q_8_net, Q_9_net, Q_10_net, Q_11_net, 
        Q_12_net, Q_13_net, Q_14_net, Q_15_net, Q_16_net, 
        Q_17_net, Q_18_net, Q_19_net, BUFF_3_Y, BUFF_2_Y, 
        BUFF_1_Y, BUFF_0_Y, BUFF_4_Y, BUFF_6_Y, BUFF_5_Y, 
        MX2_12_Y, MX2_9_Y, MX2_8_Y, MX2_15_Y, MX2_19_Y, MX2_5_Y, 
        MX2_16_Y, MX2_1_Y, MX2_14_Y, MX2_13_Y, MX2_17_Y, MX2_2_Y, 
        MX2_6_Y, MX2_10_Y, MX2_18_Y, MX2_0_Y, MX2_4_Y, MX2_3_Y, 
        MX2_7_Y, MX2_11_Y : std_logic ;
    begin   

    Q(0) <= Q_0_net;
    
    Q(1) <= Q_1_net;
    
    Q(2) <= Q_2_net;
    
    Q(3) <= Q_3_net;
    
    Q(4) <= Q_4_net;
    
    Q(5) <= Q_5_net;
    
    Q(6) <= Q_6_net;
    
    Q(7) <= Q_7_net;
    
    Q(8) <= Q_8_net;
    
    Q(9) <= Q_9_net;
    
    Q(10) <= Q_10_net;
    
    Q(11) <= Q_11_net;
    
    Q(12) <= Q_12_net;
    
    Q(13) <= Q_13_net;
    
    Q(14) <= Q_14_net;
    
    Q(15) <= Q_15_net;
    
    Q(16) <= Q_16_net;
    
    Q(17) <= Q_17_net;
    
    Q(18) <= Q_18_net;
    
    Q(19) <= Q_19_net;
    
    BUFF_6 : BUFF
      port map(A => Aclr, Y => BUFF_6_Y);
    DFN1C1_Q_4_inst : DFN1C1
      port map(D => MX2_1_Y, CLK => Clock, CLR => BUFF_4_Y, Q => 
        Q_4_net);
    DFN1C1_Q_1_inst : DFN1C1
      port map(D => MX2_17_Y, CLK => Clock, CLR => BUFF_4_Y, Q => 
        Q_1_net);
    DFN1C1_Q_11_inst : DFN1C1
      port map(D => MX2_18_Y, CLK => Clock, CLR => BUFF_6_Y, Q => 
        Q_11_net);
    BUFF_3 : BUFF
      port map(A => Shiften, Y => BUFF_3_Y);
    DFN1C1_Q_17_inst : DFN1C1
      port map(D => MX2_15_Y, CLK => Clock, CLR => BUFF_5_Y, Q => 
        Q_17_net);
    MX2_19 : MX2
      port map(A => Q_3_net, B => Q_2_net, S => BUFF_3_Y, Y => 
        MX2_19_Y);
    MX2_9 : MX2
      port map(A => Q_7_net, B => Q_6_net, S => BUFF_2_Y, Y => 
        MX2_9_Y);
    DFN1C1_Q_10_inst : DFN1C1
      port map(D => MX2_3_Y, CLK => Clock, CLR => BUFF_6_Y, Q => 
        Q_10_net);
    DFN1C1_Q_12_inst : DFN1C1
      port map(D => MX2_10_Y, CLK => Clock, CLR => BUFF_6_Y, Q => 
        Q_12_net);
    BUFF_1 : BUFF
      port map(A => Shiften, Y => BUFF_1_Y);
    MX2_0 : MX2
      port map(A => Q_5_net, B => Q_4_net, S => BUFF_2_Y, Y => 
        MX2_0_Y);
    DFN1C1_Q_7_inst : DFN1C1
      port map(D => MX2_9_Y, CLK => Clock, CLR => BUFF_6_Y, Q => 
        Q_7_net);
    MX2_11 : MX2
      port map(A => Q_6_net, B => Q_5_net, S => BUFF_2_Y, Y => 
        MX2_11_Y);
    MX2_6 : MX2
      port map(A => Q_18_net, B => Q_17_net, S => BUFF_0_Y, Y => 
        MX2_6_Y);
    DFN1C1_Q_8_inst : DFN1C1
      port map(D => MX2_2_Y, CLK => Clock, CLR => BUFF_6_Y, Q => 
        Q_8_net);
    DFN1C1_Q_5_inst : DFN1C1
      port map(D => MX2_0_Y, CLK => Clock, CLR => BUFF_4_Y, Q => 
        Q_5_net);
    DFN1C1_Q_2_inst : DFN1C1
      port map(D => MX2_5_Y, CLK => Clock, CLR => BUFF_4_Y, Q => 
        Q_2_net);
    DFN1C1_Q_14_inst : DFN1C1
      port map(D => MX2_14_Y, CLK => Clock, CLR => BUFF_5_Y, Q => 
        Q_14_net);
    MX2_3 : MX2
      port map(A => Q_10_net, B => Q_9_net, S => BUFF_1_Y, Y => 
        MX2_3_Y);
    MX2_10 : MX2
      port map(A => Q_12_net, B => Q_11_net, S => BUFF_1_Y, Y => 
        MX2_10_Y);
    DFN1C1_Q_9_inst : DFN1C1
      port map(D => MX2_7_Y, CLK => Clock, CLR => BUFF_6_Y, Q => 
        Q_9_net);
    BUFF_4 : BUFF
      port map(A => Aclr, Y => BUFF_4_Y);
    MX2_4 : MX2
      port map(A => Q_19_net, B => Q_18_net, S => BUFF_0_Y, Y => 
        MX2_4_Y);
    DFN1C1_Q_6_inst : DFN1C1
      port map(D => MX2_11_Y, CLK => Clock, CLR => BUFF_4_Y, Q => 
        Q_6_net);
    BUFF_2 : BUFF
      port map(A => Shiften, Y => BUFF_2_Y);
    DFN1C1_Q_15_inst : DFN1C1
      port map(D => MX2_12_Y, CLK => Clock, CLR => BUFF_5_Y, Q => 
        Q_15_net);
    DFN1C1_Q_18_inst : DFN1C1
      port map(D => MX2_6_Y, CLK => Clock, CLR => BUFF_5_Y, Q => 
        Q_18_net);
    BUFF_0 : BUFF
      port map(A => Shiften, Y => BUFF_0_Y);
    DFN1C1_Q_19_inst : DFN1C1
      port map(D => MX2_4_Y, CLK => Clock, CLR => BUFF_5_Y, Q => 
        Q_19_net);
    MX2_5 : MX2
      port map(A => Q_2_net, B => Q_1_net, S => BUFF_3_Y, Y => 
        MX2_5_Y);
    MX2_17 : MX2
      port map(A => Q_1_net, B => Q_0_net, S => BUFF_3_Y, Y => 
        MX2_17_Y);
    MX2_15 : MX2
      port map(A => Q_17_net, B => Q_16_net, S => BUFF_0_Y, Y => 
        MX2_15_Y);
    MX2_8 : MX2
      port map(A => Q_0_net, B => Shiftin, S => BUFF_3_Y, Y => 
        MX2_8_Y);
    DFN1C1_Q_0_inst : DFN1C1
      port map(D => MX2_8_Y, CLK => Clock, CLR => BUFF_4_Y, Q => 
        Q_0_net);
    MX2_16 : MX2
      port map(A => Q_16_net, B => Q_15_net, S => BUFF_0_Y, Y => 
        MX2_16_Y);
    MX2_2 : MX2
      port map(A => Q_8_net, B => Q_7_net, S => BUFF_2_Y, Y => 
        MX2_2_Y);
    BUFF_5 : BUFF
      port map(A => Aclr, Y => BUFF_5_Y);
    MX2_7 : MX2
      port map(A => Q_9_net, B => Q_8_net, S => BUFF_2_Y, Y => 
        MX2_7_Y);
    MX2_13 : MX2
      port map(A => Q_13_net, B => Q_12_net, S => BUFF_1_Y, Y => 
        MX2_13_Y);
    MX2_1 : MX2
      port map(A => Q_4_net, B => Q_3_net, S => BUFF_3_Y, Y => 
        MX2_1_Y);
    MX2_14 : MX2
      port map(A => Q_14_net, B => Q_13_net, S => BUFF_1_Y, Y => 
        MX2_14_Y);
    DFN1C1_Q_13_inst : DFN1C1
      port map(D => MX2_13_Y, CLK => Clock, CLR => BUFF_6_Y, Q => 
        Q_13_net);
    DFN1C1_Q_16_inst : DFN1C1
      port map(D => MX2_16_Y, CLK => Clock, CLR => BUFF_5_Y, Q => 
        Q_16_net);
    MX2_18 : MX2
      port map(A => Q_11_net, B => Q_10_net, S => BUFF_1_Y, Y => 
        MX2_18_Y);
    MX2_12 : MX2
      port map(A => Q_15_net, B => Q_14_net, S => BUFF_0_Y, Y => 
        MX2_12_Y);
    DFN1C1_Q_3_inst : DFN1C1
      port map(D => MX2_19_Y, CLK => Clock, CLR => BUFF_4_Y, Q => 
        Q_3_net);
end DEF_ARCH;
