-- Version: 7.1 7.1.0.14

library ieee;
use ieee.std_logic_1164.all;
library proasic3;

entity cnt04dnen is 
    port( Data : in std_logic_vector(3 downto 0);Enable, Sload, 
        Clock : in std_logic; Q : out std_logic_vector(3 downto 0
        ); Tcnt : out std_logic) ;
end cnt04dnen;


architecture DEF_ARCH of  cnt04dnen is

    component NOR3
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component OR3
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component DFN1
        port(D, CLK : in std_logic := 'U'; Q : out std_logic) ;
    end component;

    component MX2
        port(A, B, S : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component XNOR2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component INV
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component NOR2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component XOR2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component AND2A
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    signal Q_0_net, Q_1_net, Q_2_net, Q_3_net, Sum_1_net, 
        Sum_2_net, Sum_3_net, Sum_4_net, EnAux, Sum_0_net, 
        OR3_0_Y, NOR2_0_Y, NOR3_0_Y, AND2A_0_Y, MX2_2_Y, MX2_3_Y, 
        MX2_1_Y, MX2_0_Y : std_logic ;
    begin   

    Q(0) <= Q_0_net;
    
    Q(1) <= Q_1_net;
    
    Q(2) <= Q_2_net;
    
    Q(3) <= Q_3_net;
    
    NOR3_0 : NOR3
      port map(A => EnAux, B => Q_0_net, C => Q_1_net, Y => 
        NOR3_0_Y);
    OR3_0 : OR3
      port map(A => Q_0_net, B => Q_1_net, C => Q_2_net, Y => 
        OR3_0_Y);
    DFN1_Q_2_inst : DFN1
      port map(D => MX2_1_Y, CLK => Clock, Q => Q_2_net);
    MX2_0 : MX2
      port map(A => Sum_4_net, B => Data(3), S => Sload, Y => 
        MX2_0_Y);
    XNOR2_Sum_1_inst : XNOR2
      port map(A => EnAux, B => Q_0_net, Y => Sum_1_net);
    INV_EnAux : INV
      port map(A => Enable, Y => EnAux);
    NOR2_Tcnt : NOR2
      port map(A => OR3_0_Y, B => Q_3_net, Y => Tcnt);
    MX2_3 : MX2
      port map(A => Sum_1_net, B => Data(0), S => Sload, Y => 
        MX2_3_Y);
    DFN1_Q_0_inst : DFN1
      port map(D => MX2_3_Y, CLK => Clock, Q => Q_0_net);
    XOR2_Sum_2_inst : XOR2
      port map(A => NOR2_0_Y, B => Q_1_net, Y => Sum_2_net);
    XOR2_Sum_3_inst : XOR2
      port map(A => NOR3_0_Y, B => Q_2_net, Y => Sum_3_net);
    XOR2_Sum_4_inst : XOR2
      port map(A => AND2A_0_Y, B => Q_3_net, Y => Sum_4_net);
    DFN1_Q_3_inst : DFN1
      port map(D => MX2_0_Y, CLK => Clock, Q => Q_3_net);
    AND2A_0 : AND2A
      port map(A => Q_2_net, B => NOR3_0_Y, Y => AND2A_0_Y);
    MX2_2 : MX2
      port map(A => Sum_2_net, B => Data(1), S => Sload, Y => 
        MX2_2_Y);
    MX2_1 : MX2
      port map(A => Sum_3_net, B => Data(2), S => Sload, Y => 
        MX2_1_Y);
    INV_Sum_0_inst : INV
      port map(A => EnAux, Y => Sum_0_net);
    NOR2_0 : NOR2
      port map(A => EnAux, B => Q_0_net, Y => NOR2_0_Y);
    DFN1_Q_1_inst : DFN1
      port map(D => MX2_2_Y, CLK => Clock, Q => Q_1_net);
end DEF_ARCH;
