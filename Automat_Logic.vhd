library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity automat_bauturi is
    Port (
        clk, reset : in STD_LOGIC;

        input_start    : in STD_LOGIC;
        bancnota_1leu  : in STD_LOGIC;
        bancnota_5lei  : in STD_LOGIC;
        bancnota_10lei : in STD_LOGIC;

        bancnota_not1lei    : in STD_LOGIC;
        bancnota_not5lei    : in STD_LOGIC;
        bancnota_not10lei   : in STD_LOGIC;
        cerere_not_rest     : in STD_LOGIC;

        cerere_comanda : in STD_LOGIC;
        adauga_bani    : in STD_LOGIC;
        cerere_produs  : in STD_LOGIC;
        cerere_apa     : in STD_LOGIC;
        cerere_pepsi   : in STD_LOGIC;
        cerere_rest    : in STD_LOGIC;

        elibereaza_apa   : out STD_LOGIC;
        elibereaza_pepsi : out STD_LOGIC;
        rest_1leu        : out STD_LOGIC;
        rest_5lei        : out STD_LOGIC;
        eroare           : out STD_LOGIC;

        suma_curenta : out STD_LOGIC_VECTOR(3 downto 0)
    );
end automat_bauturi;

architecture Behavioral of automat_bauturi is

    type state_type is (
        S0, S1, S2, S3, S4, S5, S6, S7, S8, S9,
        S10, S11, S12, S13, S14, S15, S16, S17, S18
    );

    signal stare : state_type := S0;
    signal suma  : unsigned(3 downto 0) := (others => '0');
    signal eliberat_produs  :  STD_LOGIC := '0';

    constant PRET_APA    : unsigned(3 downto 0) := "0010"; -- 2
    constant PRET_PEPSI : unsigned(3 downto 0) := "0011"; -- 3
    constant MAX_SUMA   : unsigned(3 downto 0) := "1010"; -- 10

begin

process(clk, reset)
begin
    if reset = '1' then
        stare <= S0;
        suma <= (others => '0');

    elsif rising_edge(clk) then

        elibereaza_apa <= '0';
        elibereaza_pepsi <= '0';
        rest_1leu <= '0';
        rest_5lei <= '0';
        eroare <= '0';

        case stare is

            when S0 =>
                if input_start='1' then
                    stare <= S1;
                end if;

            when S1 =>
                eroare <= '0';
                if adauga_bani='1' then
                    stare <= S2;
                elsif cerere_comanda='1' then
                    stare <= S6;
                end if;

            when S2 =>
                if suma=MAX_SUMA then
                    stare <= S6;
                else
                    stare <= S3;
                end if;

            when S3 =>
                if bancnota_1leu='1' then
                    suma <= suma + to_unsigned(1, suma'length);
                    stare <= S1;
                elsif bancnota_not1lei='1' then
                    stare <= S4;
                end if;

            when S4 =>
                if bancnota_5lei='1' then
                    stare <= S13;
                elsif bancnota_not5lei='1' then
                    stare <= S5;
                end if;
            
            when S5 =>
                if bancnota_10lei='1' then
                    stare <= S16;
                elsif bancnota_not10lei='1' then
                    stare <= S3;
                end if;
            
            when S6 =>
                if cerere_produs='1' then
                    stare <= S7;
                elsif cerere_rest='1' then
                    stare <= S8;
                end if;

            when S7 =>
                if cerere_apa='1' then
                    stare <= S9;
                elsif cerere_pepsi='1' then
                    stare <= S10;
                end if;

            when S8 =>
                if suma = 0 then
                    stare <= S0;
                else
                    stare <= S18;
                end if;

            when S9 =>
                if suma >= PRET_APA then
                    stare <= S11;
                else
                    stare <= S1;
                end if;
            
            when S10 =>
                if suma >= PRET_PEPSI then
                    stare <= S12;
                else
                    stare <= S1;
                end if;

            when S11 =>
                if eliberat_produs='0' then
                    elibereaza_apa <= '1';
                    suma <= suma - PRET_APA;
                    eliberat_produs <= '1';
                end if;
                if cerere_rest='1' then
                    eliberat_produs <= '0';
                    stare <= S8;
                elsif cerere_not_rest='1' then
                    eliberat_produs <= '0';
                    stare <= S7;
                end if;

            when S12 =>
                if eliberat_produs='0' then
                    elibereaza_pepsi <= '1';
                    suma <= suma - PRET_PEPSI;
                    eliberat_produs <= '1';
                end if;
                if cerere_rest='1' then
                    eliberat_produs <= '0';
                    stare <= S8;
                elsif cerere_not_rest='1' then
                    eliberat_produs <= '0';
                    stare <= S7;
                end if;

            when S13 =>
                if (suma + to_unsigned(5, suma'length)) > MAX_SUMA then
                    stare <= S14;
                else
                    stare <= S15;
                end if;
            
            when S14 =>
                eroare <= '1';
                -- wait for 5 ns;
                stare <= S1;

            when S15 =>
                suma <= suma + to_unsigned(5, suma'length);
                stare <= S1;

            when S16 =>
                if (suma + to_unsigned(10, suma'length)) > MAX_SUMA then
                    stare <= S14;
                else
                    stare <= S17;
                end if;

            when S17 =>
                suma <= suma + to_unsigned(10, suma'length);
                stare <= S6;

            when S18 =>
                if suma >= to_unsigned(5, suma'length) then
                    rest_5lei <= '1';
                    stare <= S8;
                    suma <= suma - to_unsigned(5, suma'length);
                else
                    rest_1leu <= '1';
                    stare <= S8;
                    suma <= suma - to_unsigned(1, suma'length);
                end if;

        end case;
    end if;
end process;

suma_curenta <= std_logic_vector(suma);

end Behavioral;