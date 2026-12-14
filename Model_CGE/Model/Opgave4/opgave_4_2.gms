# ======================================================================================================================
# Opgave 4.2 - En lille åben økonomi med to typer arbejdskraft (Heckscher-Ohlin og Armington)
# ======================================================================================================================
# Navne:
#
# Kør filen fra run.py (cellen "Kør opgave 4") eller med: run("Opgave4/opgave_4_2.gms") fra mappen Model/.
# Output: Opgave4/LST/opgave_4_2.lst, ../Output/opgave_4_2.gdx og ../Output/opgave_4.xlsx.

$Import ../settings.gms

set j "Typer af arbejdskraft" /
  1 "Lavtuddannet"
  2 "Højtuddannet"
/;


# ----------------------------------------------------------------------------------------------------------------------
# Data
# ----------------------------------------------------------------------------------------------------------------------
# Datafilen definerer sættene i og o og parametrene IO(i,o) og bef(j).
$Import ../../Data/Opgave4/IOdata1_2.gms


# ----------------------------------------------------------------------------------------------------------------------
# Tabel 2 til Excel (opsætning)
# ----------------------------------------------------------------------------------------------------------------------
# Rækkerne følger Tabel 2 i bilag 2.
# GAMS skelner ikke mellem store og små bogstaver, så rækken pC i tabellen hedder vC her (og ikke pC).
set raekker "Rækker i Tabel 2" /
  w1, w2, rho1w1 "rho1*w1", rho2w2 "rho2*w2", p, pc, w1_pc "w1/pc", w2_pc "w2/pc", w1_p "w1/p", w2_p "w2/p",
  Y, L "Sum af L(j)", L1, L2, C, vC "p*C", Cf, pfCf "pf*Cf", X, pX "p*X", wrhoN "Disponibel indkomst",
  N "Sum af N(j)", N1, N2, EV, EV_P "Priseffekt", EV_I "Indkomsteffekt"
/;
set koersel "Kolonner i Tabel 2" / grund_HO, grund_Arm, s1_HO, s1_Arm /;
parameter tabel2[raekker, koersel] "Tabel 2, niveauer";


# ----------------------------------------------------------------------------------------------------------------------
# 4.2.1
# ----------------------------------------------------------------------------------------------------------------------


# ----------------------------------------------------------------------------------------------------------------------
# 4.2.2
# ----------------------------------------------------------------------------------------------------------------------


# ----------------------------------------------------------------------------------------------------------------------
# Tabel 2 til Excel (udskrivning)
# ----------------------------------------------------------------------------------------------------------------------
execute_unload '../Output/opgave_4_2.gdx';
# Excel-filen må ikke være åben, når linjen nedenfor kører.
execute 'gdxxrw.exe I=../Output/opgave_4_2.gdx O=../Output/opgave_4.xlsx par=tabel2 rng=Tabel2!A1';
