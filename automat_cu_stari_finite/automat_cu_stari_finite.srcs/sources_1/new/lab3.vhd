----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/15/2025 08:30:43 AM
-- Design Name: 
-- Module Name: lab3 - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity ASF_Mealy is
port( x, clk,rst:IN std_logic;
z:out std_logic );
end ASF_Mealy;
architecture ASF_Mealy of ASF_Mealy is
type state is (S0,S1,S2,S3,S4,S5,S6);
signal pr_state,nx_state: state;
begin
process(clk,rst)
begin

if rst='1' then pr_state<=S0;
elsif rising_edge(clk) then
pr_state<=nx_state;
end if;
end process;

process(x,pr_state)
begin
CASE pr_state IS

WHEN S0 =>
IF x='0' THEN
nx_state<=S1;
z<='1';
elsif x='1' then
nx_state<=S2;
z<='0';
end if;

WHEN S1=>
IF x='0' THEN
nx_state<=S3;
z<='1';
elsif x='1' then
nx_state<=S4;
z<='0';
end if;

WHEN S2=>
IF x='0' THEN
nx_state<=S4;
z<='0';
elsif x='1' THEN
nx_state<=S4;
z<='1';
end if;

WHEN S3=>
IF x='0' THEN
nx_state<=S5;
z<='0';
elsif x='1' THEN
nx_state<=S5;
z<='1';
end if;

WHEN S4=>
IF x='0' THEN
nx_state<=S5;
z<='1';
elsif x='1' THEN
nx_state<=S6;
z<='0';
end if;

WHEN S5 =>
IF x='0' THEN
nx_state<=S0;
z<='0';
elsif x='1' THEN
nx_state<=S0;
z<='1';
end if;

WHEN S6 =>
IF x='0' THEN
nx_state<=S0;
z<='0';
end if;
END CASE;
end process;
end ASF_Mealy;


LIBRARY ieee;
USE ieee.std_logic_1164.all;

entity TB_ASF_MEALY is
end entity;

architecture TB_ASF_MEALY of TB_ASF_MEALY is
component ASF_Mealy is
port(x, clk,rst:IN std_logic; 
z:out std_logic);
end component;
signal tb_x, tb_rst,tb_z: std_logic;
signal tb_clk : std_logic:='0';

begin
tb_x<='0', '1' after 42 ns;
tb_rst<='1','0' after 7 ns, '1' after 33ns, '0' after 41ns,'1' after 85ns;
tb_clk<= not tb_clk after 5ns;
et: ASF_MEALY port map(tb_x, tb_clk,tb_rst, tb_z);
end architecture;