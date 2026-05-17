library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity traffic_light_controller is
    Port (
        clk       : in  STD_LOGIC;
        reset     : in  STD_LOGIC;

        ns_red    : out STD_LOGIC;
        ns_yellow : out STD_LOGIC;
        ns_green  : out STD_LOGIC;

        ew_red    : out STD_LOGIC;
        ew_yellow : out STD_LOGIC;
        ew_green  : out STD_LOGIC
    );
end traffic_light_controller;

architecture Behavioral of traffic_light_controller is

    type state_type is (
        NS_GREEN_STATE,
        NS_YELLOW_STATE,
        EW_GREEN_STATE,
        EW_YELLOW_STATE
    );

    signal state : state_type := NS_GREEN_STATE;
    signal count : integer range 0 to 15 := 0;

    constant GREEN_TIME  : integer := 10;
    constant YELLOW_TIME : integer := 3;

begin

    process(clk, reset)
    begin
        if reset = '1' then
            state <= NS_GREEN_STATE;
            count <= 0;

        elsif rising_edge(clk) then
            case state is

                when NS_GREEN_STATE =>
                    if count = GREEN_TIME - 1 then
                        count <= 0;
                        state <= NS_YELLOW_STATE;
                    else
                        count <= count + 1;
                    end if;

                when NS_YELLOW_STATE =>
                    if count = YELLOW_TIME - 1 then
                        count <= 0;
                        state <= EW_GREEN_STATE;
                    else
                        count <= count + 1;
                    end if;

                when EW_GREEN_STATE =>
                    if count = GREEN_TIME - 1 then
                        count <= 0;
                        state <= EW_YELLOW_STATE;
                    else
                        count <= count + 1;
                    end if;

                when EW_YELLOW_STATE =>
                    if count = YELLOW_TIME - 1 then
                        count <= 0;
                        state <= NS_GREEN_STATE;
                    else
                        count <= count + 1;
                    end if;

            end case;
        end if;
    end process;

    process(state)
    begin
        ns_red    <= '0';
        ns_yellow <= '0';
        ns_green  <= '0';

        ew_red    <= '0';
        ew_yellow <= '0';
        ew_green  <= '0';

        case state is

            when NS_GREEN_STATE =>
                ns_green <= '1';
                ew_red   <= '1';

            when NS_YELLOW_STATE =>
                ns_yellow <= '1';
                ew_red    <= '1';

            when EW_GREEN_STATE =>
                ns_red   <= '1';
                ew_green <= '1';

            when EW_YELLOW_STATE =>
                ns_red    <= '1';
                ew_yellow <= '1';

        end case;
    end process;

end Behavioral;