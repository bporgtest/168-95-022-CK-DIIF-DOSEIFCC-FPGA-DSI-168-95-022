-- Version: 7.1 7.1.0.14

library ieee;
use ieee.std_logic_1164.all;
library proasic3;

entity cnt14up is 
    port( Data : in std_logic_vector(13 downto 0);Enable, Sload, 
        Clock : in std_logic; Q : out std_logic_vector(13 downto 
        0); Tcnt : out std_logic) ;
end cnt14up;


architecture DEF_ARCH of  cnt14up is

    component MX2
        port(A, B, S : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component AND3
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component BUFF
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component XOR2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component DFN1
        port(D, CLK : in std_logic := 'U'; Q : out std_logic) ;
    end component;

    component AND2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component INV
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    signal Q_0_net, Q_1_net, Q_2_net, Q_3_net, Q_4_net, Q_5_net, 
        Q_6_net, Q_7_net, Q_8_net, Q_9_net, Q_10_net, Q_11_net, 
        Q_12_net, Q_13_net, Sum_1_net, Sum_2_net, Sum_3_net, 
        Sum_4_net, Sum_5_net, Sum_6_net, Sum_7_net, Sum_8_net, 
        Sum_9_net, Sum_10_net, Sum_11_net, Sum_12_net, Sum_13_net, 
        Sum_14_net, Sum_0_net, AND3_13_Y, AND3_9_Y, AND2_0_Y, 
        AND3_18_Y, AND3_14_Y, AND3_16_Y, AND2_1_Y, AND3_3_Y, 
        AND2_6_Y, AND3_0_Y, AND3_6_Y, AND2_4_Y, AND3_7_Y, 
        AND2_2_Y, AND3_1_Y, AND3_8_Y, AND3_10_Y, AND3_2_Y, 
        AND2_7_Y, AND3_4_Y, AND3_5_Y, AND3_15_Y, AND3_20_Y, 
        AND3_11_Y, AND3_17_Y, AND2_3_Y, AND3_12_Y, AND2_5_Y, 
        AND3_19_Y, BUFF_2_Y, BUFF_1_Y, BUFF_0_Y, MX2_8_Y, MX2_1_Y, 
        MX2_3_Y, MX2_4_Y, MX2_12_Y, MX2_2_Y, MX2_6_Y, MX2_5_Y, 
        MX2_7_Y, MX2_9_Y, MX2_11_Y, MX2_13_Y, MX2_10_Y, MX2_0_Y : std_logic ;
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
    
    MX2_12 : MX2
      port map(A => Sum_3_net, B => Data(2), S => BUFF_2_Y, Y => 
        MX2_12_Y);
    AND3_5 : AND3
      port map(A => AND3_10_Y, B => Q_8_net, C => Q_9_net, Y => 
        AND3_5_Y);
    MX2_10 : MX2
      port map(A => Sum_6_net, B => Data(5), S => BUFF_1_Y, Y => 
        MX2_10_Y);
    AND3_10 : AND3
      port map(A => Enable, B => Q_0_net, C => Q_1_net, Y => 
        AND3_10_Y);
    AND3_18 : AND3
      port map(A => Q_9_net, B => Q_10_net, C => Q_11_net, Y => 
        AND3_18_Y);
    MX2_7 : MX2
      port map(A => Sum_8_net, B => Data(7), S => BUFF_1_Y, Y => 
        MX2_7_Y);
    AND3_19 : AND3
      port map(A => AND3_20_Y, B => AND3_17_Y, C => AND2_5_Y, 
        Y => AND3_19_Y);
    BUFF_0 : BUFF
      port map(A => Sload, Y => BUFF_0_Y);
    XOR2_Sum_5_inst : XOR2
      port map(A => AND3_0_Y, B => Q_4_net, Y => Sum_5_net);
    DFN1_Q_5_inst : DFN1
      port map(D => MX2_10_Y, CLK => Clock, Q => Q_5_net);
    AND3_14 : AND3
      port map(A => Q_6_net, B => Q_7_net, C => Q_8_net, Y => 
        AND3_14_Y);
    AND3_2 : AND3
      port map(A => AND3_10_Y, B => AND3_6_Y, C => AND3_8_Y, Y => 
        AND3_2_Y);
    XOR2_Sum_3_inst : XOR2
      port map(A => AND3_3_Y, B => Q_2_net, Y => Sum_3_net);
    AND2_0 : AND2
      port map(A => Q_12_net, B => Q_13_net, Y => AND2_0_Y);
    AND3_15 : AND3
      port map(A => AND3_5_Y, B => AND3_6_Y, C => AND3_8_Y, Y => 
        AND3_15_Y);
    DFN1_Q_12_inst : DFN1
      port map(D => MX2_8_Y, CLK => Clock, Q => Q_12_net);
    MX2_2 : MX2
      port map(A => Sum_5_net, B => Data(4), S => BUFF_2_Y, Y => 
        MX2_2_Y);
    DFN1_Q_0_inst : DFN1
      port map(D => MX2_13_Y, CLK => Clock, Q => Q_0_net);
    DFN1_Q_2_inst : DFN1
      port map(D => MX2_12_Y, CLK => Clock, Q => Q_2_net);
    AND3_9 : AND3
      port map(A => AND3_14_Y, B => AND3_13_Y, C => AND3_16_Y, 
        Y => AND3_9_Y);
    DFN1_Q_11_inst : DFN1
      port map(D => MX2_0_Y, CLK => Clock, Q => Q_11_net);
    XOR2_Sum_4_inst : XOR2
      port map(A => AND2_6_Y, B => Q_3_net, Y => Sum_4_net);
    XOR2_Sum_8_inst : XOR2
      port map(A => AND3_1_Y, B => Q_7_net, Y => Sum_8_net);
    AND2_2 : AND2
      port map(A => Q_5_net, B => Q_6_net, Y => AND2_2_Y);
    MX2_1 : MX2
      port map(A => Sum_11_net, B => Data(10), S => BUFF_0_Y, 
        Y => MX2_1_Y);
    AND2_5 : AND2
      port map(A => Q_11_net, B => Q_12_net, Y => AND2_5_Y);
    AND3_7 : AND3
      port map(A => AND3_3_Y, B => AND3_6_Y, C => Q_5_net, Y => 
        AND3_7_Y);
    AND3_6 : AND3
      port map(A => Q_2_net, B => Q_3_net, C => Q_4_net, Y => 
        AND3_6_Y);
    DFN1_Q_9_inst : DFN1
      port map(D => MX2_3_Y, CLK => Clock, Q => Q_9_net);
    AND3_Tcnt : AND3
      port map(A => AND2_0_Y, B => AND3_9_Y, C => AND3_18_Y, Y => 
        Tcnt);
    AND2_4 : AND2
      port map(A => AND3_3_Y, B => AND3_6_Y, Y => AND2_4_Y);
    AND2_1 : AND2
      port map(A => Enable, B => Q_0_net, Y => AND2_1_Y);
    AND3_11 : AND3
      port map(A => Q_2_net, B => Q_3_net, C => Q_4_net, Y => 
        AND3_11_Y);
    AND2_3 : AND2
      port map(A => AND3_17_Y, B => AND3_20_Y, Y => AND2_3_Y);
    AND2_7 : AND2
      port map(A => AND3_10_Y, B => Q_8_net, Y => AND2_7_Y);
    MX2_0 : MX2
      port map(A => Sum_12_net, B => Data(11), S => BUFF_0_Y, 
        Y => MX2_0_Y);
    AND3_0 : AND3
      port map(A => AND3_3_Y, B => Q_2_net, C => Q_3_net, Y => 
        AND3_0_Y);
    AND3_13 : AND3
      port map(A => Q_0_net, B => Q_1_net, C => Q_2_net, Y => 
        AND3_13_Y);
    AND3_12 : AND3
      port map(A => AND3_17_Y, B => AND3_20_Y, C => Q_11_net, 
        Y => AND3_12_Y);
    BUFF_1 : BUFF
      port map(A => Sload, Y => BUFF_1_Y);
    AND3_8 : AND3
      port map(A => Q_5_net, B => Q_6_net, C => Q_7_net, Y => 
        AND3_8_Y);
    XOR2_Sum_10_inst : XOR2
      port map(A => AND3_4_Y, B => Q_9_net, Y => Sum_10_net);
    DFN1_Q_4_inst : DFN1
      port map(D => MX2_2_Y, CLK => Clock, Q => Q_4_net);
    AND3_20 : AND3
      port map(A => Q_8_net, B => Q_9_net, C => Q_10_net, Y => 
        AND3_20_Y);
    DFN1_Q_13_inst : DFN1
      port map(D => MX2_6_Y, CLK => Clock, Q => Q_13_net);
    MX2_5 : MX2
      port map(A => Sum_2_net, B => Data(1), S => BUFF_2_Y, Y => 
        MX2_5_Y);
    DFN1_Q_6_inst : DFN1
      port map(D => MX2_11_Y, CLK => Clock, Q => Q_6_net);
    AND2_6 : AND2
      port map(A => AND3_3_Y, B => Q_2_net, Y => AND2_6_Y);
    INV_Sum_0_inst : INV
      port map(A => Enable, Y => Sum_0_net);
    MX2_9 : MX2
      port map(A => Sum_4_net, B => Data(3), S => BUFF_2_Y, Y => 
        MX2_9_Y);
    MX2_4 : MX2
      port map(A => Sum_9_net, B => Data(8), S => BUFF_1_Y, Y => 
        MX2_4_Y);
    AND3_16 : AND3
      port map(A => Q_3_net, B => Q_4_net, C => Q_5_net, Y => 
        AND3_16_Y);
    DFN1_Q_10_inst : DFN1
      port map(D => MX2_1_Y, CLK => Clock, Q => Q_10_net);
    XOR2_Sum_6_inst : XOR2
      port map(A => AND2_4_Y, B => Q_5_net, Y => Sum_6_net);
    AND3_3 : AND3
      port map(A => Enable, B => Q_0_net, C => Q_1_net, Y => 
        AND3_3_Y);
    DFN1_Q_3_inst : DFN1
      port map(D => MX2_9_Y, CLK => Clock, Q => Q_3_net);
    AND3_1 : AND3
      port map(A => AND3_3_Y, B => AND3_6_Y, C => AND2_2_Y, Y => 
        AND3_1_Y);
    AND3_17 : AND3
      port map(A => AND3_10_Y, B => AND3_11_Y, C => AND3_8_Y, 
        Y => AND3_17_Y);
    XOR2_Sum_13_inst : XOR2
      port map(A => AND3_12_Y, B => Q_12_net, Y => Sum_13_net);
    XOR2_Sum_1_inst : XOR2
      port map(A => Enable, B => Q_0_net, Y => Sum_1_net);
    XOR2_Sum_12_inst : XOR2
      port map(A => AND2_3_Y, B => Q_11_net, Y => Sum_12_net);
    MX2_6 : MX2
      port map(A => Sum_14_net, B => Data(13), S => BUFF_0_Y, 
        Y => MX2_6_Y);
    XOR2_Sum_7_inst : XOR2
      port map(A => AND3_7_Y, B => Q_6_net, Y => Sum_7_net);
    XOR2_Sum_2_inst : XOR2
      port map(A => AND2_1_Y, B => Q_1_net, Y => Sum_2_net);
    XOR2_Sum_14_inst : XOR2
      port map(A => AND3_19_Y, B => Q_13_net, Y => Sum_14_net);
    DFN1_Q_1_inst : DFN1
      port map(D => MX2_5_Y, CLK => Clock, Q => Q_1_net);
    MX2_13 : MX2
      port map(A => Sum_1_net, B => Data(0), S => BUFF_2_Y, Y => 
        MX2_13_Y);
    XOR2_Sum_11_inst : XOR2
      port map(A => AND3_15_Y, B => Q_10_net, Y => Sum_11_net);
    AND3_4 : AND3
      port map(A => AND2_7_Y, B => AND3_6_Y, C => AND3_8_Y, Y => 
        AND3_4_Y);
    DFN1_Q_8_inst : DFN1
      port map(D => MX2_4_Y, CLK => Clock, Q => Q_8_net);
    DFN1_Q_7_inst : DFN1
      port map(D => MX2_7_Y, CLK => Clock, Q => Q_7_net);
    XOR2_Sum_9_inst : XOR2
      port map(A => AND3_2_Y, B => Q_8_net, Y => Sum_9_net);
    MX2_3 : MX2
      port map(A => Sum_10_net, B => Data(9), S => BUFF_1_Y, Y => 
        MX2_3_Y);
    MX2_8 : MX2
      port map(A => Sum_13_net, B => Data(12), S => BUFF_0_Y, 
        Y => MX2_8_Y);
    MX2_11 : MX2
      port map(A => Sum_7_net, B => Data(6), S => BUFF_1_Y, Y => 
        MX2_11_Y);
    BUFF_2 : BUFF
      port map(A => Sload, Y => BUFF_2_Y);
end DEF_ARCH;
