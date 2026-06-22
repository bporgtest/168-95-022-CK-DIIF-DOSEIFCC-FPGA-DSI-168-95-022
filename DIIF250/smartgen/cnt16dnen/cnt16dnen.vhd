-- Version: 7.1 7.1.0.14

library ieee;
use ieee.std_logic_1164.all;
library proasic3;

entity cnt16dnen is 
    port( Data : in std_logic_vector(15 downto 0);Enable, Sload, 
        Clock : in std_logic; Q : out std_logic_vector(15 downto 
        0); Tcnt : out std_logic) ;
end cnt16dnen;


architecture DEF_ARCH of  cnt16dnen is

    component MX2
        port(A, B, S : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component AND3
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component NOR3
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component AND2A
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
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

    component XNOR2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component NOR2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component OR3
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component AND3B
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component OR2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component INV
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component AND3A
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    signal Q_0_net, Q_1_net, Q_2_net, Q_3_net, Q_4_net, Q_5_net, 
        Q_6_net, Q_7_net, Q_8_net, Q_9_net, Q_10_net, Q_11_net, 
        Q_12_net, Q_13_net, Q_14_net, Q_15_net, Sum_1_net, 
        Sum_2_net, Sum_3_net, Sum_4_net, Sum_5_net, Sum_6_net, 
        Sum_7_net, Sum_8_net, Sum_9_net, Sum_10_net, Sum_11_net, 
        Sum_12_net, Sum_13_net, Sum_14_net, Sum_15_net, 
        Sum_16_net, EnAux, Sum_0_net, OR3_2_Y, OR3_1_Y, OR2_0_Y, 
        OR3_0_Y, OR3_5_Y, OR3_3_Y, OR3_4_Y, NOR2_1_Y, NOR3_2_Y, 
        AND2A_0_Y, AND3B_1_Y, NOR3_5_Y, AND2_2_Y, AND3A_0_Y, 
        NOR2_2_Y, AND3_5_Y, NOR3_0_Y, NOR3_1_Y, AND3_2_Y, 
        AND2A_1_Y, AND3_0_Y, AND3B_0_Y, AND3_4_Y, NOR3_3_Y, 
        NOR3_4_Y, AND3_1_Y, AND2_1_Y, AND3A_2_Y, NOR2_0_Y, 
        AND3_3_Y, NOR3_6_Y, AND3_6_Y, AND2_0_Y, AND3A_1_Y, 
        BUFF_2_Y, BUFF_1_Y, BUFF_0_Y, MX2_3_Y, MX2_8_Y, MX2_15_Y, 
        MX2_10_Y, MX2_14_Y, MX2_2_Y, MX2_11_Y, MX2_7_Y, MX2_6_Y, 
        MX2_5_Y, MX2_9_Y, MX2_0_Y, MX2_12_Y, MX2_1_Y, MX2_4_Y, 
        MX2_13_Y : std_logic ;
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
    
    MX2_12 : MX2
      port map(A => Sum_6_net, B => Data(5), S => BUFF_2_Y, Y => 
        MX2_12_Y);
    AND3_5 : AND3
      port map(A => NOR3_2_Y, B => NOR3_5_Y, C => NOR2_2_Y, Y => 
        AND3_5_Y);
    MX2_10 : MX2
      port map(A => Sum_4_net, B => Data(3), S => BUFF_2_Y, Y => 
        MX2_10_Y);
    NOR3_2 : NOR3
      port map(A => EnAux, B => Q_0_net, C => Q_1_net, Y => 
        NOR3_2_Y);
    MX2_7 : MX2
      port map(A => Sum_14_net, B => Data(13), S => BUFF_0_Y, 
        Y => MX2_7_Y);
    MX2_15 : MX2
      port map(A => Sum_1_net, B => Data(0), S => BUFF_2_Y, Y => 
        MX2_15_Y);
    NOR3_Tcnt : NOR3
      port map(A => OR3_0_Y, B => OR3_1_Y, C => OR3_5_Y, Y => 
        Tcnt);
    AND2A_0 : AND2A
      port map(A => Q_2_net, B => NOR3_2_Y, Y => AND2A_0_Y);
    BUFF_0 : BUFF
      port map(A => Sload, Y => BUFF_0_Y);
    XOR2_Sum_5_inst : XOR2
      port map(A => AND3B_1_Y, B => Q_4_net, Y => Sum_5_net);
    AND2A_1 : AND2A
      port map(A => Q_8_net, B => NOR3_1_Y, Y => AND2A_1_Y);
    DFN1_Q_5_inst : DFN1
      port map(D => MX2_12_Y, CLK => Clock, Q => Q_5_net);
    AND3_2 : AND3
      port map(A => NOR3_1_Y, B => NOR3_5_Y, C => NOR3_0_Y, Y => 
        AND3_2_Y);
    XOR2_Sum_3_inst : XOR2
      port map(A => NOR3_2_Y, B => Q_2_net, Y => Sum_3_net);
    AND2_0 : AND2
      port map(A => NOR3_6_Y, B => NOR3_3_Y, Y => AND2_0_Y);
    DFN1_Q_12_inst : DFN1
      port map(D => MX2_9_Y, CLK => Clock, Q => Q_12_net);
    MX2_2 : MX2
      port map(A => Sum_5_net, B => Data(4), S => BUFF_2_Y, Y => 
        MX2_2_Y);
    XNOR2_Sum_1_inst : XNOR2
      port map(A => EnAux, B => Q_0_net, Y => Sum_1_net);
    DFN1_Q_0_inst : DFN1
      port map(D => MX2_15_Y, CLK => Clock, Q => Q_0_net);
    DFN1_Q_2_inst : DFN1
      port map(D => MX2_14_Y, CLK => Clock, Q => Q_2_net);
    NOR3_1 : NOR3
      port map(A => EnAux, B => Q_0_net, C => Q_1_net, Y => 
        NOR3_1_Y);
    NOR2_1 : NOR2
      port map(A => EnAux, B => Q_0_net, Y => NOR2_1_Y);
    DFN1_Q_11_inst : DFN1
      port map(D => MX2_0_Y, CLK => Clock, Q => Q_11_net);
    XOR2_Sum_4_inst : XOR2
      port map(A => AND2A_0_Y, B => Q_3_net, Y => Sum_4_net);
    AND2_2 : AND2
      port map(A => NOR3_2_Y, B => NOR3_5_Y, Y => AND2_2_Y);
    XOR2_Sum_8_inst : XOR2
      port map(A => AND3_5_Y, B => Q_7_net, Y => Sum_8_net);
    MX2_1 : MX2
      port map(A => Sum_11_net, B => Data(10), S => BUFF_1_Y, 
        Y => MX2_1_Y);
    AND3_6 : AND3
      port map(A => NOR3_3_Y, B => AND3_1_Y, C => NOR3_6_Y, Y => 
        AND3_6_Y);
    DFN1_Q_9_inst : DFN1
      port map(D => MX2_4_Y, CLK => Clock, Q => Q_9_net);
    AND2_1 : AND2
      port map(A => NOR3_3_Y, B => AND3_1_Y, Y => AND2_1_Y);
    OR3_3 : OR3
      port map(A => Q_6_net, B => Q_7_net, C => Q_8_net, Y => 
        OR3_3_Y);
    MX2_0 : MX2
      port map(A => Sum_12_net, B => Data(11), S => BUFF_0_Y, 
        Y => MX2_0_Y);
    AND3_0 : AND3
      port map(A => AND2A_1_Y, B => NOR3_5_Y, C => NOR3_0_Y, Y => 
        AND3_0_Y);
    BUFF_1 : BUFF
      port map(A => Sload, Y => BUFF_1_Y);
    XOR2_Sum_10_inst : XOR2
      port map(A => AND3_0_Y, B => Q_9_net, Y => Sum_10_net);
    OR3_4 : OR3
      port map(A => Q_3_net, B => Q_4_net, C => Q_5_net, Y => 
        OR3_4_Y);
    NOR3_4 : NOR3
      port map(A => Q_2_net, B => Q_3_net, C => Q_4_net, Y => 
        NOR3_4_Y);
    DFN1_Q_4_inst : DFN1
      port map(D => MX2_2_Y, CLK => Clock, Q => Q_4_net);
    DFN1_Q_15_inst : DFN1
      port map(D => MX2_3_Y, CLK => Clock, Q => Q_15_net);
    AND3B_0 : AND3B
      port map(A => Q_8_net, B => Q_9_net, C => NOR3_1_Y, Y => 
        AND3B_0_Y);
    OR2_0 : OR2
      port map(A => Q_14_net, B => Q_15_net, Y => OR2_0_Y);
    OR3_1 : OR3
      port map(A => OR3_3_Y, B => OR3_2_Y, C => OR3_4_Y, Y => 
        OR3_1_Y);
    DFN1_Q_13_inst : DFN1
      port map(D => MX2_7_Y, CLK => Clock, Q => Q_13_net);
    MX2_5 : MX2
      port map(A => Sum_9_net, B => Data(8), S => BUFF_1_Y, Y => 
        MX2_5_Y);
    MX2_14 : MX2
      port map(A => Sum_3_net, B => Data(2), S => BUFF_2_Y, Y => 
        MX2_14_Y);
    DFN1_Q_6_inst : DFN1
      port map(D => MX2_13_Y, CLK => Clock, Q => Q_6_net);
    INV_Sum_0_inst : INV
      port map(A => EnAux, Y => Sum_0_net);
    MX2_9 : MX2
      port map(A => Sum_13_net, B => Data(12), S => BUFF_0_Y, 
        Y => MX2_9_Y);
    AND3A_2 : AND3A
      port map(A => Q_11_net, B => AND3_1_Y, C => NOR3_3_Y, Y => 
        AND3A_2_Y);
    MX2_4 : MX2
      port map(A => Sum_10_net, B => Data(9), S => BUFF_1_Y, Y => 
        MX2_4_Y);
    DFN1_Q_10_inst : DFN1
      port map(D => MX2_1_Y, CLK => Clock, Q => Q_10_net);
    XOR2_Sum_15_inst : XOR2
      port map(A => AND3_6_Y, B => Q_14_net, Y => Sum_15_net);
    XOR2_Sum_6_inst : XOR2
      port map(A => AND2_2_Y, B => Q_5_net, Y => Sum_6_net);
    OR3_5 : OR3
      port map(A => Q_9_net, B => Q_10_net, C => Q_11_net, Y => 
        OR3_5_Y);
    NOR3_5 : NOR3
      port map(A => Q_2_net, B => Q_3_net, C => Q_4_net, Y => 
        NOR3_5_Y);
    DFN1_Q_14_inst : DFN1
      port map(D => MX2_11_Y, CLK => Clock, Q => Q_14_net);
    AND3_3 : AND3
      port map(A => NOR3_3_Y, B => AND3_1_Y, C => NOR2_0_Y, Y => 
        AND3_3_Y);
    AND3B_1 : AND3B
      port map(A => Q_2_net, B => Q_3_net, C => NOR3_2_Y, Y => 
        AND3B_1_Y);
    DFN1_Q_3_inst : DFN1
      port map(D => MX2_10_Y, CLK => Clock, Q => Q_3_net);
    AND3_1 : AND3
      port map(A => NOR3_1_Y, B => NOR3_4_Y, C => NOR3_0_Y, Y => 
        AND3_1_Y);
    XOR2_Sum_13_inst : XOR2
      port map(A => AND3A_2_Y, B => Q_12_net, Y => Sum_13_net);
    INV_EnAux : INV
      port map(A => Enable, Y => EnAux);
    NOR3_0 : NOR3
      port map(A => Q_5_net, B => Q_6_net, C => Q_7_net, Y => 
        NOR3_0_Y);
    MX2_6 : MX2
      port map(A => Sum_2_net, B => Data(1), S => BUFF_2_Y, Y => 
        MX2_6_Y);
    XOR2_Sum_12_inst : XOR2
      port map(A => AND2_1_Y, B => Q_11_net, Y => Sum_12_net);
    NOR2_0 : NOR2
      port map(A => Q_11_net, B => Q_12_net, Y => NOR2_0_Y);
    XOR2_Sum_7_inst : XOR2
      port map(A => AND3A_0_Y, B => Q_6_net, Y => Sum_7_net);
    OR3_0 : OR3
      port map(A => Q_12_net, B => Q_13_net, C => OR2_0_Y, Y => 
        OR3_0_Y);
    XOR2_Sum_2_inst : XOR2
      port map(A => NOR2_1_Y, B => Q_1_net, Y => Sum_2_net);
    DFN1_Q_1_inst : DFN1
      port map(D => MX2_6_Y, CLK => Clock, Q => Q_1_net);
    XOR2_Sum_14_inst : XOR2
      port map(A => AND3_3_Y, B => Q_13_net, Y => Sum_14_net);
    MX2_13 : MX2
      port map(A => Sum_7_net, B => Data(6), S => BUFF_1_Y, Y => 
        MX2_13_Y);
    XOR2_Sum_16_inst : XOR2
      port map(A => AND3A_1_Y, B => Q_15_net, Y => Sum_16_net);
    XOR2_Sum_11_inst : XOR2
      port map(A => AND3_4_Y, B => Q_10_net, Y => Sum_11_net);
    NOR3_3 : NOR3
      port map(A => Q_8_net, B => Q_9_net, C => Q_10_net, Y => 
        NOR3_3_Y);
    OR3_2 : OR3
      port map(A => Q_0_net, B => Q_1_net, C => Q_2_net, Y => 
        OR3_2_Y);
    AND3A_0 : AND3A
      port map(A => Q_5_net, B => NOR3_2_Y, C => NOR3_5_Y, Y => 
        AND3A_0_Y);
    NOR2_2 : NOR2
      port map(A => Q_5_net, B => Q_6_net, Y => NOR2_2_Y);
    NOR3_6 : NOR3
      port map(A => Q_11_net, B => Q_12_net, C => Q_13_net, Y => 
        NOR3_6_Y);
    AND3A_1 : AND3A
      port map(A => Q_14_net, B => AND3_1_Y, C => AND2_0_Y, Y => 
        AND3A_1_Y);
    AND3_4 : AND3
      port map(A => AND3B_0_Y, B => NOR3_5_Y, C => NOR3_0_Y, Y => 
        AND3_4_Y);
    DFN1_Q_8_inst : DFN1
      port map(D => MX2_5_Y, CLK => Clock, Q => Q_8_net);
    DFN1_Q_7_inst : DFN1
      port map(D => MX2_8_Y, CLK => Clock, Q => Q_7_net);
    MX2_3 : MX2
      port map(A => Sum_16_net, B => Data(15), S => BUFF_0_Y, 
        Y => MX2_3_Y);
    XOR2_Sum_9_inst : XOR2
      port map(A => AND3_2_Y, B => Q_8_net, Y => Sum_9_net);
    MX2_8 : MX2
      port map(A => Sum_8_net, B => Data(7), S => BUFF_1_Y, Y => 
        MX2_8_Y);
    MX2_11 : MX2
      port map(A => Sum_15_net, B => Data(14), S => BUFF_0_Y, 
        Y => MX2_11_Y);
    BUFF_2 : BUFF
      port map(A => Sload, Y => BUFF_2_Y);
end DEF_ARCH;
