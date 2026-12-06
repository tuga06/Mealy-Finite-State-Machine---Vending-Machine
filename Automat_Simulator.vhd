library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_automat_bauturi is
end tb_automat_bauturi;

architecture sim of tb_automat_bauturi is

    signal clk             : STD_LOGIC := '0';
    signal reset           : STD_LOGIC := '0';

    signal input_start     : STD_LOGIC := '0';
    signal bancnota_1leu   : STD_LOGIC := '0';
    signal bancnota_5lei   : STD_LOGIC := '0';
    signal bancnota_10lei  : STD_LOGIC := '0';
    signal bancnota_not1lei    : STD_LOGIC := '0';
    signal bancnota_not5lei    : STD_LOGIC := '0';
    signal bancnota_not10lei   : STD_LOGIC := '0';
    signal cerere_not_rest     : STD_LOGIC := '0';

    signal cerere_comanda  : STD_LOGIC := '0';
    signal adauga_bani     : STD_LOGIC := '0';
    signal cerere_produs   : STD_LOGIC := '0';
    signal cerere_apa      : STD_LOGIC := '0';
    signal cerere_pepsi    : STD_LOGIC := '0';
    signal cerere_rest     : STD_LOGIC := '0';

    signal elibereaza_apa   : STD_LOGIC;
    signal elibereaza_pepsi : STD_LOGIC;
    signal rest_1leu        : STD_LOGIC;
    signal rest_5lei        : STD_LOGIC;
    signal eroare           : STD_LOGIC;

    signal suma_curenta     : STD_LOGIC_VECTOR(3 downto 0);

begin

    DUT: entity work.automat_bauturi
    port map(
        clk             => clk,
        reset           => reset,
        input_start     => input_start,
        bancnota_1leu   => bancnota_1leu,
        bancnota_5lei   => bancnota_5lei,
        bancnota_10lei  => bancnota_10lei,
        cerere_comanda  => cerere_comanda,
        adauga_bani     => adauga_bani,
        cerere_produs   => cerere_produs,
        cerere_apa      => cerere_apa,
        cerere_pepsi    => cerere_pepsi,
        cerere_rest     => cerere_rest,
        elibereaza_apa  => elibereaza_apa,
        elibereaza_pepsi=> elibereaza_pepsi,
        rest_1leu       => rest_1leu,
        rest_5lei       => rest_5lei,
        eroare          => eroare,
        suma_curenta    => suma_curenta,
        bancnota_not1lei=>bancnota_not1lei,
        bancnota_not5lei=>bancnota_not5lei,
        bancnota_not10lei=>bancnota_not10lei,
        cerere_not_rest=>cerere_not_rest
    );

    clk_process : process
    begin
        clk <= '0';
        wait for 10 ns;
        clk <= '1';
        wait for 10 ns;
    end process;

    stim_proc : process
    begin

        reset <= '1';
        wait for 40 ns;
        reset <= '0';
        wait for 20 ns;

        input_start <= '1';
        wait for 20 ns;
        input_start <= '0';
        wait for 40 ns;

        adauga_bani <= '1';
        wait for 20 ns;
        adauga_bani <= '0';
        wait for 20 ns;

        bancnota_1leu <= '1';
        wait for 20 ns;
        bancnota_1leu <= '0';
        wait for 40 ns;

        adauga_bani <= '1';
        wait for 20 ns;
        adauga_bani <= '0';
        wait for 20 ns;
        
        bancnota_not1lei <= '1';
        wait for 20 ns;
        bancnota_not1lei <= '0';
        wait for 20 ns;

        bancnota_5lei <= '1';
        wait for 20 ns;
        bancnota_5lei <= '0';
        wait for 40 ns;

        cerere_comanda <= '1';
        wait for 20 ns;
        cerere_comanda <= '0';
        wait for 20 ns;

        cerere_produs <= '1';
        wait for 20 ns;
        cerere_produs <= '0';
        wait for 20 ns;

        cerere_pepsi <= '1';
        wait for 20 ns;
        cerere_pepsi <= '0';
        wait for 60 ns;

        cerere_rest <= '1';
        wait for 20 ns;
        cerere_rest <= '0';
        wait for 200 ns;
        wait;
        
    end process;

end sim;