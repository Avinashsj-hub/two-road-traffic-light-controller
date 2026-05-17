library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_traffic_light_controller is
end tb_traffic_light_controller;

architecture Behavioral of tb_traffic_light_controller is

    signal clk       : STD_LOGIC := '0';
    signal reset     : STD_LOGIC := '0';

    signal ns_red    : STD_LOGIC;
    signal ns_yellow : STD_LOGIC;
    signal ns_green  : STD_LOGIC;

    signal ew_red    : STD_LOGIC;
    signal ew_yellow : STD_LOGIC;
    signal ew_green  : STD_LOGIC;

    constant clk_period : time := 10 ns;

begin

    uut: entity work.traffic_light_controller
        port map (
            clk       => clk,
            reset     => reset,

            ns_red    => ns_red,
            ns_yellow => ns_yellow,
            ns_green  => ns_green,

            ew_red    => ew_red,
            ew_yellow => ew_yellow,
            ew_green  => ew_green
        );

    clk_process: process
    begin
        while true loop
            clk <= '0';
            wait for clk_period / 2;
            clk <= '1';
            wait for clk_period / 2;
        end loop;
    end process;

    stim_process: process
    begin
        reset <= '1';
        wait for 20 ns;

        reset <= '0';
        wait for 300 ns; 
        
        assert false report "Simulation finished" severity note;
        wait;
    end process;

end Behavioral;