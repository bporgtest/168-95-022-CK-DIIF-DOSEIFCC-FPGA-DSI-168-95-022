-- Version: 7.1 7.1.0.14

library ieee;
use ieee.std_logic_1164.all;
library proasic3;

entity cnt08upen is 
    port(Enable, Aclr, Clock : in std_logic; Q : out 
        std_logic_vector(7 downto 0); Tcnt : out std_logic) ;
end cnt08upen;


architecture DEF_ARCH of  cnt08upen is

    component DFN1C1
        port(D, CLK, CLR : in std_logic := 'U'; Q : out std_logic
        ) ;
    end component;

    component AND3
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component AND2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component XOR2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component INV
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    signal Q_0_net, Q_1_net, Q_2_net, Q_3_net, Q_4_net, Q_5_net, 
        Q_6_net, Q_7_net, Sum_1_net, Sum_2_net, Sum_3_net, 
        Sum_4_net, Sum_5_net, Sum_6_net, Sum_7_net, Sum_8_net, 
        Sum_0_net, AND3_3_Y, AND2_1_Y, AND3_2_Y, AND2_2_Y, 
        AND3_1_Y, AND2_3_Y, AND3_4_Y, AND3_6_Y, AND2_0_Y, 
        AND3_0_Y, AND2_4_Y, AND3_5_Y : std_logic ;
    begin   

    Q(0) <= Q_0_net;
    
    Q(1) <= Q_1_net;
    
    Q(2) <= Q_2_net;
    
    Q(3) <= Q_3_net;
    
    Q(4) <= Q_4_net;
    
    Q(5) <= Q_5_net;
    
    Q(6) <= Q_6_net;
    
    Q(7) <= Q_7_net;
    
    DFN1C1_Q_1_inst : DFN1C1
      port map(D => Sum_2_net, CLK => Clock, CLR => Aclr, Q => 
        Q_1_net);
    DFN1C1_Q_4_inst : DFN1C1
      port map(D => Sum_5_net, CLK => Clock, CLR => Aclr, Q => 
        Q_4_net);
    AND3_4 : AND3
      port map(A => AND3_1_Y, B => Q_2_net, C => Q_3_net, Y => 
        AND3_4_Y);
    AND3_2 : AND3
      port map(A => Q_3_net, B => Q_4_net, C => Q_5_net, Y => 
        AND3_2_Y);
    AND3_6 : AND3
      port map(A => Q_2_net, B => Q_3_net, C => Q_4_net, Y => 
        AND3_6_Y);
    AND2_0 : AND2
      port map(A => AND3_1_Y, B => AND3_6_Y, Y => AND2_0_Y);
    XOR2_Sum_6_inst : XOR2
      port map(A => AND2_0_Y, B => Q_5_net, Y => Sum_6_net);
    AND2_4 : AND2
      port map(A => Q_5_net, B => Q_6_net, Y => AND2_4_Y);
    AND2_3 : AND2
      port map(A => AND3_1_Y, B => Q_2_net, Y => AND2_3_Y);
    DFN1C1_Q_7_inst : DFN1C1
      port map(D => Sum_8_net, CLK => Clock, CLR => Aclr, Q => 
        Q_7_net);
    XOR2_Sum_8_inst : XOR2
      port map(A => AND3_5_Y, B => Q_7_net, Y => Sum_8_net);
    AND2_1 : AND2
      port map(A => Q_6_net, B => Q_7_net, Y => AND2_1_Y);
    DFN1C1_Q_5_inst : DFN1C1
      port map(D => Sum_6_net, CLK => Clock, CLR => Aclr, Q => 
        Q_5_net);
    AND3_0 : AND3
      port map(A => AND3_1_Y, B => AND3_6_Y, C => Q_5_net, Y => 
        AND3_0_Y);
    DFN1C1_Q_2_inst : DFN1C1
      port map(D => Sum_3_net, CLK => Clock, CLR => Aclr, Q => 
        Q_2_net);
    XOR2_Sum_1_inst : XOR2
      port map(A => Enable, B => Q_0_net, Y => Sum_1_net);
    AND3_1 : AND3
      port map(A => Enable, B => Q_0_net, C => Q_1_net, Y => 
        AND3_1_Y);
    XOR2_Sum_2_inst : XOR2
      port map(A => AND2_2_Y, B => Q_1_net, Y => Sum_2_net);
    XOR2_Sum_7_inst : XOR2
      port map(A => AND3_0_Y, B => Q_6_net, Y => Sum_7_net);
    AND3_5 : AND3
      port map(A => AND3_1_Y, B => AND3_6_Y, C => AND2_4_Y, Y => 
        AND3_5_Y);
    DFN1C1_Q_6_inst : DFN1C1
      port map(D => Sum_7_net, CLK => Clock, CLR => Aclr, Q => 
        Q_6_net);
    XOR2_Sum_3_inst : XOR2
      port map(A => AND3_1_Y, B => Q_2_net, Y => Sum_3_net);
    XOR2_Sum_4_inst : XOR2
      port map(A => AND2_3_Y, B => Q_3_net, Y => Sum_4_net);
    AND3_Tcnt : AND3
      port map(A => AND2_1_Y, B => AND3_3_Y, C => AND3_2_Y, Y => 
        Tcnt);
    AND2_2 : AND2
      port map(A => Enable, B => Q_0_net, Y => AND2_2_Y);
    XOR2_Sum_5_inst : XOR2
      port map(A => AND3_4_Y, B => Q_4_net, Y => Sum_5_net);
    DFN1C1_Q_0_inst : DFN1C1
      port map(D => Sum_1_net, CLK => Clock, CLR => Aclr, Q => 
        Q_0_net);
    INV_Sum_0_inst : INV
      port map(A => Enable, Y => Sum_0_net);
    AND3_3 : AND3
      port map(A => Q_0_net, B => Q_1_net, C => Q_2_net, Y => 
        AND3_3_Y);
    DFN1C1_Q_3_inst : DFN1C1
      port map(D => Sum_4_net, CLK => Clock, CLR => Aclr, Q => 
        Q_3_net);
end DEF_ARCH;
