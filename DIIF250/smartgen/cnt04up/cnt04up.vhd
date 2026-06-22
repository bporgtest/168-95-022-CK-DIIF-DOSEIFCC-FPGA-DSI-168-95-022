-- Version: 7.1 7.1.0.14

library ieee;
use ieee.std_logic_1164.all;
library proasic3;

entity cnt04up is 
    port( Data : in std_logic_vector(3 downto 0);Enable, Sload, 
        Clock : in std_logic; Q : out std_logic_vector(3 downto 0
        ); Tcnt : out std_logic) ;
end cnt04up;


architecture DEF_ARCH of  cnt04up is

    component AND2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component DFN1
        port(D, CLK : in std_logic := 'U'; Q : out std_logic) ;
    end component;

    component MX2
        port(A, B, S : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component AND3
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component XOR2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component INV
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    signal Q_0_net, Q_1_net, Q_2_net, Q_3_net, Sum_1_net, 
        Sum_2_net, Sum_3_net, Sum_4_net, Sum_0_net, AND3_1_Y, 
        AND2_0_Y, AND3_0_Y, AND2_1_Y, MX2_2_Y, MX2_3_Y, MX2_1_Y, 
        MX2_0_Y : std_logic ;
    begin   

    Q(0) <= Q_0_net;
    
    Q(1) <= Q_1_net;
    
    Q(2) <= Q_2_net;
    
    Q(3) <= Q_3_net;
    
    AND2_0 : AND2
      port map(A => Enable, B => Q_0_net, Y => AND2_0_Y);
    DFN1_Q_2_inst : DFN1
      port map(D => MX2_1_Y, CLK => Clock, Q => Q_2_net);
    MX2_0 : MX2
      port map(A => Sum_4_net, B => Data(3), S => Sload, Y => 
        MX2_0_Y);
    AND2_1 : AND2
      port map(A => AND3_0_Y, B => Q_2_net, Y => AND2_1_Y);
    AND3_0 : AND3
      port map(A => Enable, B => Q_0_net, C => Q_1_net, Y => 
        AND3_0_Y);
    XOR2_Sum_1_inst : XOR2
      port map(A => Enable, B => Q_0_net, Y => Sum_1_net);
    MX2_3 : MX2
      port map(A => Sum_1_net, B => Data(0), S => Sload, Y => 
        MX2_3_Y);
    DFN1_Q_0_inst : DFN1
      port map(D => MX2_3_Y, CLK => Clock, Q => Q_0_net);
    AND3_1 : AND3
      port map(A => Q_0_net, B => Q_1_net, C => Q_2_net, Y => 
        AND3_1_Y);
    XOR2_Sum_2_inst : XOR2
      port map(A => AND2_0_Y, B => Q_1_net, Y => Sum_2_net);
    XOR2_Sum_3_inst : XOR2
      port map(A => AND3_0_Y, B => Q_2_net, Y => Sum_3_net);
    DFN1_Q_3_inst : DFN1
      port map(D => MX2_0_Y, CLK => Clock, Q => Q_3_net);
    XOR2_Sum_4_inst : XOR2
      port map(A => AND2_1_Y, B => Q_3_net, Y => Sum_4_net);
    MX2_2 : MX2
      port map(A => Sum_2_net, B => Data(1), S => Sload, Y => 
        MX2_2_Y);
    AND2_Tcnt : AND2
      port map(A => AND3_1_Y, B => Q_3_net, Y => Tcnt);
    MX2_1 : MX2
      port map(A => Sum_3_net, B => Data(2), S => Sload, Y => 
        MX2_1_Y);
    INV_Sum_0_inst : INV
      port map(A => Enable, Y => Sum_0_net);
    DFN1_Q_1_inst : DFN1
      port map(D => MX2_2_Y, CLK => Clock, Q => Q_1_net);
end DEF_ARCH;
