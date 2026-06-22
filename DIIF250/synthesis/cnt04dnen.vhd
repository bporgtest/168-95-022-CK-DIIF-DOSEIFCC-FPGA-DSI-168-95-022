-- Version: 8.1 SP1 8.1.3.1

library ieee;
use ieee.std_logic_1164.all;
library proasic3;
use proasic3.all;

entity cnt04dnen is

    port( Data   : in    std_logic_vector(3 downto 0);
          Enable : in    std_logic;
          Sload  : in    std_logic;
          Clock  : in    std_logic;
          Q      : out   std_logic_vector(3 downto 0);
          Tcnt   : out   std_logic
        );

end cnt04dnen;

architecture DEF_ARCH of cnt04dnen is 

  component NOR2
    port( A : in    std_logic := 'U';
          B : in    std_logic := 'U';
          Y : out   std_logic
        );
  end component;

  component INBUF
    port( PAD : in    std_logic := 'U';
          Y   : out   std_logic
        );
  end component;

  component AND2A
    port( A : in    std_logic := 'U';
          B : in    std_logic := 'U';
          Y : out   std_logic
        );
  end component;

  component XOR2
    port( A : in    std_logic := 'U';
          B : in    std_logic := 'U';
          Y : out   std_logic
        );
  end component;

  component VCC
    port( Y : out   std_logic
        );
  end component;

  component MX2
    port( A : in    std_logic := 'U';
          B : in    std_logic := 'U';
          S : in    std_logic := 'U';
          Y : out   std_logic
        );
  end component;

  component OUTBUF
    port( D   : in    std_logic := 'U';
          PAD : out   std_logic
        );
  end component;

  component GND
    port( Y : out   std_logic
        );
  end component;

  component DFN1
    port( D   : in    std_logic := 'U';
          CLK : in    std_logic := 'U';
          Q   : out   std_logic
        );
  end component;

  component XNOR2
    port( A : in    std_logic := 'U';
          B : in    std_logic := 'U';
          Y : out   std_logic
        );
  end component;

  component NOR3
    port( A : in    std_logic := 'U';
          B : in    std_logic := 'U';
          C : in    std_logic := 'U';
          Y : out   std_logic
        );
  end component;

  component INV
    port( A : in    std_logic := 'U';
          Y : out   std_logic
        );
  end component;

  component OR3
    port( A : in    std_logic := 'U';
          B : in    std_logic := 'U';
          C : in    std_logic := 'U';
          Y : out   std_logic
        );
  end component;

    signal EnAux, NOR3_0_Y, OR3_0_Y, MX2_1_Y, Sum_4_net, MX2_0_Y, 
        Sum_1_net, MX2_3_Y, NOR2_0_Y, Sum_2_net, Sum_3_net, 
        AND2A_0_Y, MX2_2_Y, \GND\, \VCC\, \Data_c[0]\, 
        \Data_c[1]\, \Data_c[2]\, \Data_c[3]\, Enable_c, Sload_c, 
        Clock_c, Q_0_net_c, Q_1_net_c, Q_2_net_c, Q_3_net_c, 
        Tcnt_c, GND_net_1, VCC_net_1 : std_logic;

begin 


    NOR2_Tcnt : NOR2
      port map(A => OR3_0_Y, B => Q_3_net_c, Y => Tcnt_c);
    
    Sload_pad : INBUF
      port map(PAD => Sload, Y => Sload_c);
    
    AND2A_0 : AND2A
      port map(A => Q_2_net_c, B => NOR3_0_Y, Y => AND2A_0_Y);
    
    XOR2_Sum_4_inst : XOR2
      port map(A => AND2A_0_Y, B => Q_3_net_c, Y => Sum_4_net);
    
    VCC_i : VCC
      port map(Y => \VCC\);
    
    MX2_2 : MX2
      port map(A => Sum_2_net, B => \Data_c[1]\, S => Sload_c, Y
         => MX2_2_Y);
    
    \Data_pad[3]\ : INBUF
      port map(PAD => Data(3), Y => \Data_c[3]\);
    
    XOR2_Sum_3_inst : XOR2
      port map(A => NOR3_0_Y, B => Q_2_net_c, Y => Sum_3_net);
    
    MX2_1 : MX2
      port map(A => Sum_3_net, B => \Data_c[2]\, S => Sload_c, Y
         => MX2_1_Y);
    
    \Q_pad[2]\ : OUTBUF
      port map(D => Q_2_net_c, PAD => Q(2));
    
    MX2_0 : MX2
      port map(A => Sum_4_net, B => \Data_c[3]\, S => Sload_c, Y
         => MX2_0_Y);
    
    XOR2_Sum_2_inst : XOR2
      port map(A => NOR2_0_Y, B => Q_1_net_c, Y => Sum_2_net);
    
    GND_i : GND
      port map(Y => \GND\);
    
    DFN1_Q_3_inst : DFN1
      port map(D => MX2_0_Y, CLK => Clock_c, Q => Q_3_net_c);
    
    XNOR2_Sum_1_inst : XNOR2
      port map(A => EnAux, B => Q_0_net_c, Y => Sum_1_net);
    
    \Q_pad[3]\ : OUTBUF
      port map(D => Q_3_net_c, PAD => Q(3));
    
    \Data_pad[2]\ : INBUF
      port map(PAD => Data(2), Y => \Data_c[2]\);
    
    \Q_pad[1]\ : OUTBUF
      port map(D => Q_1_net_c, PAD => Q(1));
    
    DFN1_Q_0_inst : DFN1
      port map(D => MX2_3_Y, CLK => Clock_c, Q => Q_0_net_c);
    
    \Data_pad[1]\ : INBUF
      port map(PAD => Data(1), Y => \Data_c[1]\);
    
    \Data_pad[0]\ : INBUF
      port map(PAD => Data(0), Y => \Data_c[0]\);
    
    \Q_pad[0]\ : OUTBUF
      port map(D => Q_0_net_c, PAD => Q(0));
    
    NOR3_0 : NOR3
      port map(A => EnAux, B => Q_0_net_c, C => Q_1_net_c, Y => 
        NOR3_0_Y);
    
    INV_EnAux : INV
      port map(A => Enable_c, Y => EnAux);
    
    NOR2_0 : NOR2
      port map(A => EnAux, B => Q_0_net_c, Y => NOR2_0_Y);
    
    Tcnt_pad : OUTBUF
      port map(D => Tcnt_c, PAD => Tcnt);
    
    OR3_0 : OR3
      port map(A => Q_0_net_c, B => Q_1_net_c, C => Q_2_net_c, Y
         => OR3_0_Y);
    
    Clock_pad : INBUF
      port map(PAD => Clock, Y => Clock_c);
    
    Enable_pad : INBUF
      port map(PAD => Enable, Y => Enable_c);
    
    DFN1_Q_1_inst : DFN1
      port map(D => MX2_2_Y, CLK => Clock_c, Q => Q_1_net_c);
    
    MX2_3 : MX2
      port map(A => Sum_1_net, B => \Data_c[0]\, S => Sload_c, Y
         => MX2_3_Y);
    
    DFN1_Q_2_inst : DFN1
      port map(D => MX2_1_Y, CLK => Clock_c, Q => Q_2_net_c);
    
    VCC_i_0 : VCC
      port map(Y => VCC_net_1);
    
    GND_i_0 : GND
      port map(Y => GND_net_1);
    

end DEF_ARCH; 
