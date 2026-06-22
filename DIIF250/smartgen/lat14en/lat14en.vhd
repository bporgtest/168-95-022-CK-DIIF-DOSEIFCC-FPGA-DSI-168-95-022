-- Version: 7.1 7.1.0.14

library ieee;
use ieee.std_logic_1164.all;
library proasic3;

entity lat14en is 
    port( Data : in std_logic_vector(3 downto 0);Enable, Aclr, 
        Clock : in std_logic; Q : out std_logic_vector(3 downto 0
        )) ;
end lat14en;


architecture DEF_ARCH of  lat14en is

    component DFN1C1
        port(D, CLK, CLR : in std_logic := 'U'; Q : out std_logic
        ) ;
    end component;

    component MX2
        port(A, B, S : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    signal Q_0_net, Q_1_net, Q_2_net, Q_3_net, MX2_2_Y, MX2_0_Y, 
        MX2_1_Y, MX2_3_Y : std_logic ;
    begin   

    Q(0) <= Q_0_net;
    
    Q(1) <= Q_1_net;
    
    Q(2) <= Q_2_net;
    
    Q(3) <= Q_3_net;
    
    DFN1C1_Q_1_inst : DFN1C1
      port map(D => MX2_2_Y, CLK => Clock, CLR => Aclr, Q => 
        Q_1_net);
    MX2_0 : MX2
      port map(A => Q_0_net, B => Data(0), S => Enable, Y => 
        MX2_0_Y);
    DFN1C1_Q_2_inst : DFN1C1
      port map(D => MX2_1_Y, CLK => Clock, CLR => Aclr, Q => 
        Q_2_net);
    MX2_3 : MX2
      port map(A => Q_3_net, B => Data(3), S => Enable, Y => 
        MX2_3_Y);
    DFN1C1_Q_0_inst : DFN1C1
      port map(D => MX2_0_Y, CLK => Clock, CLR => Aclr, Q => 
        Q_0_net);
    MX2_2 : MX2
      port map(A => Q_1_net, B => Data(1), S => Enable, Y => 
        MX2_2_Y);
    MX2_1 : MX2
      port map(A => Q_2_net, B => Data(2), S => Enable, Y => 
        MX2_1_Y);
    DFN1C1_Q_3_inst : DFN1C1
      port map(D => MX2_3_Y, CLK => Clock, CLR => Aclr, Q => 
        Q_3_net);
end DEF_ARCH;
