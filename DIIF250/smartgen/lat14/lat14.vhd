-- Version: 7.1 7.1.0.14

library ieee;
use ieee.std_logic_1164.all;
library proasic3;

entity lat14 is 
    port( Data : in std_logic_vector(13 downto 0);Enable, Aclr, 
        Clock : in std_logic; Q : out std_logic_vector(13 downto 
        0)) ;
end lat14;


architecture DEF_ARCH of  lat14 is

    component DFN1C1
        port(D, CLK, CLR : in std_logic := 'U'; Q : out std_logic
        ) ;
    end component;

    component BUFF
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component MX2
        port(A, B, S : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    signal Q_0_net, Q_1_net, Q_2_net, Q_3_net, Q_4_net, Q_5_net, 
        Q_6_net, Q_7_net, Q_8_net, Q_9_net, Q_10_net, Q_11_net, 
        Q_12_net, Q_13_net, EnAux_0_net, EnAux_5_net, 
        EnAux_10_net, ClrAux_0_net, ClrAux_7_net, MX2_0_Y, 
        MX2_13_Y, MX2_3_Y, MX2_4_Y, MX2_6_Y, MX2_8_Y, MX2_1_Y, 
        MX2_2_Y, MX2_11_Y, MX2_7_Y, MX2_9_Y, MX2_5_Y, MX2_10_Y, 
        MX2_12_Y : std_logic ;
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
    
    DFN1C1_Q_4_inst : DFN1C1
      port map(D => MX2_6_Y, CLK => Clock, CLR => ClrAux_0_net, 
        Q => Q_4_net);
    BUFF_EnAux_0_inst : BUFF
      port map(A => Enable, Y => EnAux_0_net);
    DFN1C1_Q_1_inst : DFN1C1
      port map(D => MX2_1_Y, CLK => Clock, CLR => ClrAux_0_net, 
        Q => Q_1_net);
    DFN1C1_Q_11_inst : DFN1C1
      port map(D => MX2_7_Y, CLK => Clock, CLR => ClrAux_7_net, 
        Q => Q_11_net);
    BUFF_ClrAux_0_inst : BUFF
      port map(A => Aclr, Y => ClrAux_0_net);
    MX2_9 : MX2
      port map(A => Q_5_net, B => Data(5), S => EnAux_5_net, Y => 
        MX2_9_Y);
    DFN1C1_Q_10_inst : DFN1C1
      port map(D => MX2_5_Y, CLK => Clock, CLR => ClrAux_7_net, 
        Q => Q_10_net);
    DFN1C1_Q_12_inst : DFN1C1
      port map(D => MX2_11_Y, CLK => Clock, CLR => ClrAux_7_net, 
        Q => Q_12_net);
    MX2_0 : MX2
      port map(A => Q_7_net, B => Data(7), S => EnAux_5_net, Y => 
        MX2_0_Y);
    DFN1C1_Q_7_inst : DFN1C1
      port map(D => MX2_0_Y, CLK => Clock, CLR => ClrAux_7_net, 
        Q => Q_7_net);
    MX2_11 : MX2
      port map(A => Q_12_net, B => Data(12), S => EnAux_10_net, 
        Y => MX2_11_Y);
    MX2_6 : MX2
      port map(A => Q_4_net, B => Data(4), S => EnAux_0_net, Y => 
        MX2_6_Y);
    DFN1C1_Q_5_inst : DFN1C1
      port map(D => MX2_9_Y, CLK => Clock, CLR => ClrAux_0_net, 
        Q => Q_5_net);
    DFN1C1_Q_8_inst : DFN1C1
      port map(D => MX2_2_Y, CLK => Clock, CLR => ClrAux_7_net, 
        Q => Q_8_net);
    DFN1C1_Q_2_inst : DFN1C1
      port map(D => MX2_4_Y, CLK => Clock, CLR => ClrAux_0_net, 
        Q => Q_2_net);
    MX2_3 : MX2
      port map(A => Q_3_net, B => Data(3), S => EnAux_0_net, Y => 
        MX2_3_Y);
    BUFF_ClrAux_7_inst : BUFF
      port map(A => Aclr, Y => ClrAux_7_net);
    MX2_10 : MX2
      port map(A => Q_9_net, B => Data(9), S => EnAux_5_net, Y => 
        MX2_10_Y);
    DFN1C1_Q_9_inst : DFN1C1
      port map(D => MX2_10_Y, CLK => Clock, CLR => ClrAux_7_net, 
        Q => Q_9_net);
    MX2_4 : MX2
      port map(A => Q_2_net, B => Data(2), S => EnAux_0_net, Y => 
        MX2_4_Y);
    DFN1C1_Q_6_inst : DFN1C1
      port map(D => MX2_12_Y, CLK => Clock, CLR => ClrAux_0_net, 
        Q => Q_6_net);
    BUFF_EnAux_10_inst : BUFF
      port map(A => Enable, Y => EnAux_10_net);
    MX2_5 : MX2
      port map(A => Q_10_net, B => Data(10), S => EnAux_10_net, 
        Y => MX2_5_Y);
    DFN1C1_Q_0_inst : DFN1C1
      port map(D => MX2_13_Y, CLK => Clock, CLR => ClrAux_0_net, 
        Q => Q_0_net);
    MX2_8 : MX2
      port map(A => Q_13_net, B => Data(13), S => EnAux_10_net, 
        Y => MX2_8_Y);
    MX2_2 : MX2
      port map(A => Q_8_net, B => Data(8), S => EnAux_5_net, Y => 
        MX2_2_Y);
    MX2_7 : MX2
      port map(A => Q_11_net, B => Data(11), S => EnAux_10_net, 
        Y => MX2_7_Y);
    MX2_13 : MX2
      port map(A => Q_0_net, B => Data(0), S => EnAux_0_net, Y => 
        MX2_13_Y);
    MX2_1 : MX2
      port map(A => Q_1_net, B => Data(1), S => EnAux_0_net, Y => 
        MX2_1_Y);
    DFN1C1_Q_13_inst : DFN1C1
      port map(D => MX2_8_Y, CLK => Clock, CLR => ClrAux_7_net, 
        Q => Q_13_net);
    BUFF_EnAux_5_inst : BUFF
      port map(A => Enable, Y => EnAux_5_net);
    MX2_12 : MX2
      port map(A => Q_6_net, B => Data(6), S => EnAux_5_net, Y => 
        MX2_12_Y);
    DFN1C1_Q_3_inst : DFN1C1
      port map(D => MX2_3_Y, CLK => Clock, CLR => ClrAux_0_net, 
        Q => Q_3_net);
end DEF_ARCH;
