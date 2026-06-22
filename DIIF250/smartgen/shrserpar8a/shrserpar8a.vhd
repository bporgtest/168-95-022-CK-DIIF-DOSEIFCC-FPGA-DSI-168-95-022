-- Version: 7.1 7.1.0.14

library ieee;
use ieee.std_logic_1164.all;
library proasic3;

entity shrserpar8a is 
    port(Shiften, Shiftin, Clock : in std_logic; Q : out 
        std_logic_vector(7 downto 0)) ;
end shrserpar8a;


architecture DEF_ARCH of  shrserpar8a is

    component DFN1
        port(D, CLK : in std_logic := 'U'; Q : out std_logic) ;
    end component;

    component BUFF
        port(A : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    component MX2
        port(A, B, S : in std_logic := 'U'; Y : out std_logic) ;
    end component;

    signal Q_0_net, Q_1_net, Q_2_net, Q_3_net, Q_4_net, Q_5_net, 
        Q_6_net, Q_7_net, BUFF_0_Y, BUFF_1_Y, MX2_1_Y, MX2_6_Y, 
        MX2_7_Y, MX2_3_Y, MX2_0_Y, MX2_4_Y, MX2_2_Y, MX2_5_Y : std_logic ;
    begin   

    Q(0) <= Q_0_net;
    
    Q(1) <= Q_1_net;
    
    Q(2) <= Q_2_net;
    
    Q(3) <= Q_3_net;
    
    Q(4) <= Q_4_net;
    
    Q(5) <= Q_5_net;
    
    Q(6) <= Q_6_net;
    
    Q(7) <= Q_7_net;
    
    DFN1_Q_7_inst : DFN1
      port map(D => MX2_7_Y, CLK => Clock, Q => Q_7_net);
    BUFF_1 : BUFF
      port map(A => Shiften, Y => BUFF_1_Y);
    MX2_0 : MX2
      port map(A => Q_3_net, B => Q_4_net, S => BUFF_1_Y, Y => 
        MX2_0_Y);
    DFN1_Q_2_inst : DFN1
      port map(D => MX2_4_Y, CLK => Clock, Q => Q_2_net);
    MX2_6 : MX2
      port map(A => Shiftin, B => Q_0_net, S => BUFF_0_Y, Y => 
        MX2_6_Y);
    DFN1_Q_0_inst : DFN1
      port map(D => MX2_6_Y, CLK => Clock, Q => Q_0_net);
    MX2_3 : MX2
      port map(A => Q_5_net, B => Q_6_net, S => BUFF_1_Y, Y => 
        MX2_3_Y);
    MX2_4 : MX2
      port map(A => Q_1_net, B => Q_2_net, S => BUFF_0_Y, Y => 
        MX2_4_Y);
    DFN1_Q_6_inst : DFN1
      port map(D => MX2_3_Y, CLK => Clock, Q => Q_6_net);
    BUFF_0 : BUFF
      port map(A => Shiften, Y => BUFF_0_Y);
    DFN1_Q_3_inst : DFN1
      port map(D => MX2_5_Y, CLK => Clock, Q => Q_3_net);
    MX2_5 : MX2
      port map(A => Q_2_net, B => Q_3_net, S => BUFF_0_Y, Y => 
        MX2_5_Y);
    DFN1_Q_4_inst : DFN1
      port map(D => MX2_0_Y, CLK => Clock, Q => Q_4_net);
    MX2_2 : MX2
      port map(A => Q_4_net, B => Q_5_net, S => BUFF_1_Y, Y => 
        MX2_2_Y);
    MX2_7 : MX2
      port map(A => Q_6_net, B => Q_7_net, S => BUFF_1_Y, Y => 
        MX2_7_Y);
    MX2_1 : MX2
      port map(A => Q_0_net, B => Q_1_net, S => BUFF_0_Y, Y => 
        MX2_1_Y);
    DFN1_Q_1_inst : DFN1
      port map(D => MX2_1_Y, CLK => Clock, Q => Q_1_net);
    DFN1_Q_5_inst : DFN1
      port map(D => MX2_2_Y, CLK => Clock, Q => Q_5_net);
end DEF_ARCH;
