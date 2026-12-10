# Reťazec BPSK/NRZ v základnom pásme na Basys 3 (Verilog), overený v MATLAB/Simulink

Dmytro Heiko, 2026

Vysielač a prijímač BPSK v základnom pásme (NRZ, 8 vzoriek na bit) sú napísané vo Verilogu.
Kanál (zosilnenie, šum AWGN, prevod na 8 bitov, oneskorenie) je realizovaný v Simulinku.
Ten istý kód vo Verilogu je overený kosimuláciou (Vivado Simulator) a FPGA-in-the-Loop (FIL)
na doske Basys 3; nameraná BER sa porovnáva s teóriou.

## Obsah repozitára

| Súbor | Popis |
|---|---|
| `cosimulation_wrapper.v` | Horný modul: spája vysielač a prijímač, porty pre Simulink |
| `Maper.v`, `set.v`, `caunterr.v` | Vysielač: raz za 8 taktov prevezme nový bit a zmení ho na symbol ±1 |
| `Detector.v`, `CL.v` | Prijímač: integrate-and-dump za 8 vzoriek (11 bitov) a rozhodnutie `sum > 0` |
| `setup_vivado_path.m` | Zadanie cesty k Vivadu (`hdlsetuptoolpath`) |
| `find_receive_delay.m` | Hľadanie oneskorenia D skúšaním |
| `waterfall.m` | Vykreslenie krivky BER |
| `cosimulation.slx` | Model Simulink pre kosimuláciu (blok HDL Cosimulation) |
| `fil_test.slx` | Model Simulink pre FIL (blok FIL) |
| `hdlverifier_compile.m`, `hdlverifier_compile.tcl` | Skripty na kompiláciu HDL vytvorené sprievodcom `cosimWizard` |
| `hdlverifier_gendll_cosimulation_wrapper.m`, `hdlverifier_gendll.tcl` | Skripty na vytvorenie knižnice HDL (Generate DLL) vytvorené sprievodcom |
| `cosimWizard_cosimulation_wrapper.mat` | Uložené nastavenia sprievodcu `cosimWizard` |
| `Cosimulation_Wizard_screenshots.pdf` | Príloha: všetky kroky nastavenia kosimulácie |
| `FIL_Wizard_and_Board_screenshots.pdf` | Príloha: popis dosky Basys 3 a nastavenie FIL |
| `model.png`, `convert.png`, `toolboxes.png`, `fil_model.png` | Model Simulink, nastavenia, nainštalované produkty, model FIL |
| `waterfall_cosim.png`, `waterfall_fil.png` | Krivky BER z kosimulácie a FIL |

## Postup

1. Overenie dosky Basys 3 na hotovom projekte (sedemsegmentový displej).
2. Nastavenie MATLABu: `setup_vivado_path.m`.
3. Kosimulácia: `cosimWizard` (Vivado Simulator, Simulink, súbory `.v`, horný modul
   `cosimulation_wrapper`), kroky v `Cosimulation_Wizard_screenshots.pdf`.
4. Model Simulink (`model.png`): oneskorenie z⁻⁷ pred prijímačom, Receive delay D = 3
   (`find_receive_delay.m`).
5. Krivka BER: pre každú disperziu šumu spustiť simuláciu a sekcie skriptu `waterfall.m`.
6. FIL: doska Basys 3 nie je v knižnici HDL Verifier, preto sa vytvára ručne
   (`xc7a35t-cpg236-1`, JTAG, takt 100 MHz na vývode `W5`, `LVCMOS33`), potom `filWizard`;
   kroky v `FIL_Wizard_and_Board_screenshots.pdf`, model `fil_model.png`.

## Výsledky

Teória: Eb/N0 = 16/σ², BER = ½·erfc(√(Eb/N0)).

| σ² | Eb/N0 [dB] | Teoretická BER |
|---|---|---|
| 10 | 2,04 | 3,7·10⁻² |
| 8 | 3,01 | 2,3·10⁻² |
| 6 | 4,26 | 1,0·10⁻² |
| 4 | 6,02 | 2,3·10⁻³ |
| 2 | 9,03 | 3,2·10⁻⁵ |

Namerané body sledujú teoretickú krivku v úseku 2–4 dB a zostávajú jej blízko približne do 6 dB.
V bode 9,03 dB je nameraná BER približne 10⁻⁴. Výsledok FIL sa zhoduje s výsledkom kosimulácie
(`waterfall_cosim.png`, `waterfall_fil.png`).

## Literatúra

1. B. Sklar, P. K. Ray, *Digital Communications: Fundamentals and Applications*, 2nd ed., Pearson Education, Delhi.
2. M. Rice, *Digital Communications: A Discrete-Time Approach*, Pearson Prentice Hall, Upper Saddle River, NJ, 2009.
3. MathWorks, *HDL Verifier documentation* (HDL cosimulation, FPGA-in-the-Loop).
4. MathWorks, *Communications Toolbox documentation* (Error Rate Calculation).
5. Digilent, *Basys 3 FPGA Board Reference Manual*.
6. Avinashabroy, *Seven Segment Display FPGA Project*, GitHub, https://github.com/Avinashabroy/Seven_Segment_Display_FPGA_Project
