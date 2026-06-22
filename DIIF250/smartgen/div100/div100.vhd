-- Version: 7.1 7.1.0.14

library ieee;
use ieee.std_logic_1164.all;
library proasic3;

entity div100 is 
    port( Data : in std_logic_vector(7 downto 0);Sload, Clock : 
        in std_logic; Q : out std_logic_vector(7 downto 0); Tcnt : 
        out std_logic) ;
end div100;


architecture DEF_ARCH of  div100 is

    component OR3
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component NOR3
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component AND2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component DFN1
        port(D, CLK : in std_logic := 'U'; Q : out std_logic) ;
    end component;

    component BUFF
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component MX2
        port(A, B, S : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component XOR2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component XNOR2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component AND2A
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component AND3B
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component OR2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component NOR2
        port(A, B : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component INV
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component AND3A
        port(A, B, C : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    signal Q_0_net, Q_1_net, Q_2_net, Q_3_net, Q_4_net, Q_5_net, 
        Q_6_net, Q_7_net, Sum_0_net, Sum_1_net, Sum_2_net, 
        Sum_3_net, Sum_4_net, Sum_5_net, Sum_6_net, Sum_7_net, 
        OR3_0_Y, OR2_0_Y, OR3_1_Y, NOR2_0_Y, NOR3_0_Y, AND2A_0_Y, 
        AND3B_0_Y, NOR3_1_Y, AND2_0_Y, AND3A_0_Y, BUFF_1_Y, 
        BUFF_0_Y, MX2_1_Y, MX2_7_Y, MX2_2_Y, MX2_5_Y, MX2_0_Y, 
        MX2_6_Y, MX2_4_Y, MX2_3_Y : std_logic ;
    begin   

    Q(0) <= Q_0_net;
    
    Q(1) <= Q_1_net;
    
    Q(2) <= Q_2_net;
    
    Q(3) <= Q_3_net;
    
    Q(4) <= Q_4_net;
    
    Q(5) <= Q_5_net;
    
    Q(6) <= Q_6_net;
    
    Q(7) <= Q_7_net;
    
    OR3_1 : OR3
      port map(A => Q_3_net, B => Q_4_net, C => Q_5_net, Y => 
        OR3_1_Y);
    NOR3_0 : NOR3
      port map(A => Q_0_net, B => Q_1_net, C => Q_2_net, Y => 
        NOR3_0_Y);
    OR3_0 : OR3
      port map(A => Q_0_net, B => Q_1_net, C => Q_2_net, Y => 
        OR3_0_Y);
    AND2_0 : AND2
      port map(A => NOR3_0_Y, B => NOR3_1_Y, Y => AND2_0_Y);
    DFN1_Q_7_inst : DFN1
      port map(D => MX2_2_Y, CLK => Clock, Q => Q_7_net);
    DFN1_Q_2_inst : DFN1
      port map(D => MX2_6_Y, CLK => Clock, Q => Q_2_net);
    BUFF_1 : BUFF
      port map(A => Sload, Y => BUFF_1_Y);
    MX2_0 : MX2
      port map(A => Sum_4_net, B => Data(4), S => BUFF_0_Y, Y => 
        MX2_0_Y);
    XOR2_Sum_6_inst : XOR2
      port map(A => AND2_0_Y, B => Q_6_net, Y => Sum_6_net);
    NOR3_Tcnt : NOR3
      port map(A => OR2_0_Y, B => OR3_0_Y, C => OR3_1_Y, Y => 
        Tcnt);
    MX2_6 : MX2
      port map(A => Sum_2_net, B => Data(2), S => BUFF_1_Y, Y => 
        MX2_6_Y);
    XNOR2_Sum_1_inst : XNOR2
      port map(A => Q_0_net, B => Q_1_net, Y => Sum_1_net);
    MX2_3 : MX2
      port map(A => Sum_3_net, B => Data(3), S => BUFF_1_Y, Y => 
        MX2_3_Y);
    DFN1_Q_0_inst : DFN1
      port map(D => MX2_7_Y, CLK => Clock, Q => Q_0_net);
    MX2_4 : MX2
      port map(A => Sum_5_net, B => Data(5), S => BUFF_0_Y, Y => 
        MX2_4_Y);
    XOR2_Sum_7_inst : XOR2
      port map(A => AND3A_0_Y, B => Q_7_net, Y => Sum_7_net);
    XOR2_Sum_2_inst : XOR2
      port map(A => NOR2_0_Y, B => Q_2_net, Y => Sum_2_net);
    XOR2_Sum_3_inst : XOR2
      port map(A => NOR3_0_Y, B => Q_3_net, Y => Sum_3_net);
    DFN1_Q_6_inst : DFN1
      port map(D => MX2_5_Y, CLK => Clock, Q => Q_6_net);
    NOR3_1 : NOR3
      port map(A => Q_3_net, B => Q_4_net, C => Q_5_net, Y => 
        NOR3_1_Y);
    BUFF_0 : BUFF
      port map(A => Sload, Y => BUFF_0_Y);
    DFN1_Q_3_inst : DFN1
      port map(D => MX2_3_Y, CLK => Clock, Q => Q_3_net);
    XOR2_Sum_4_inst : XOR2
      port map(A => AND2A_0_Y, B => Q_4_net, Y => Sum_4_net);
    MX2_5 : MX2
      port map(A => Sum_6_net, B => Data(6), S => BUFF_0_Y, Y => 
        MX2_5_Y);
    DFN1_Q_4_inst : DFN1
      port map(D => MX2_0_Y, CLK => Clock, Q => Q_4_net);
    AND2A_0 : AND2A
      port map(A => Q_3_net, B => NOR3_0_Y, Y => AND2A_0_Y);
    XOR2_Sum_5_inst : XOR2
      port map(A => AND3B_0_Y, B => Q_5_net, Y => Sum_5_net);
    AND3B_0 : AND3B
      port map(A => Q_3_net, B => Q_4_net, C => NOR3_0_Y, Y => 
        AND3B_0_Y);
    OR2_0 : OR2
      port map(A => Q_6_net, B => Q_7_net, Y => OR2_0_Y);
    MX2_2 : MX2
      port map(A => Sum_7_net, B => Data(7), S => BUFF_0_Y, Y => 
        MX2_2_Y);
    MX2_7 : MX2
      port map(A => Sum_0_net, B => Data(0), S => BUFF_1_Y, Y => 
        MX2_7_Y);
    MX2_1 : MX2
      port map(A => Sum_1_net, B => Data(1), S => BUFF_1_Y, Y => 
        MX2_1_Y);
    NOR2_0 : NOR2
      port map(A => Q_0_net, B => Q_1_net, Y => NOR2_0_Y);
    INV_Sum_0_inst : INV
      port map(A => Q_0_net, Y => Sum_0_net);
    AND3A_0 : AND3A
      port map(A => Q_6_net, B => NOR3_0_Y, C => NOR3_1_Y, Y => 
        AND3A_0_Y);
    DFN1_Q_1_inst : DFN1
      port map(D => MX2_1_Y, CLK => Clock, Q => Q_1_net);
    DFN1_Q_5_inst : DFN1
      port map(D => MX2_4_Y, CLK => Clock, Q => Q_5_net);
end DEF_ARCH;
