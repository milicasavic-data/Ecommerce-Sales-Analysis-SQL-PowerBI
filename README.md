# E-Trgovina — Analiza prihoda, profita i povraćaja robe (SQL + Power BI)

## Pregled projekta
Cilj ovog projekta je analiza poslovanja onlajn prodavnice kroz praćenje ukupnog prihoda, čistog profita po kategorijama proizvoda, vrednosti VIP kupaca i stope vraćene robe (*Return Rate*) po kanalima prodaje.

![E-Commerce Dashboard](Ecommerce_Dashboard.png)

## Korišćeni alati i veštine
* **SQL (SQLite):** Povezivanje više tabela (`INNER JOIN`), filtriranje (`WHERE`), grupisanje (`GROUP BY`), uslovno brojanje (`SUM(CASE WHEN ...)`) i rangiranje kupaca (`RANK() OVER`).
* **Power BI & DAX:** Izrada modela podataka, interaktivni filteri (Sliceri) i DAX mere (`SUMX`, `RELATED`, `CALCULATE`, `COUNTROWS`, `DIVIDE`).
* **Excel:** Priprema i povezivanje relacionih tabela (`Kupci`, `Proizvodi`, `Porudzbine`).

## Ključni poslovni zaključci
1. **Alarmantna stopa povraćaja preko Instagrama:** Ukupna stopa povraćaja robe iznosi **25,00%**, ali kanal **Instagram** beleži čak **66,67%** vraćenih porudžbina (2 od 3), dok **Web sajt** ima **0%** povraćaja.
2. **Elektronika nosi najveći profit:** Kategorija **Elektronika** generiše ubedljivo najveći deo prihoda (**1.075 EUR**) i čistog profita (**570 EUR**), ispred Opreme i Dodataka.
3. **VIP kupci kao oslonac prodaje:** Tri VIP kupca (**Ana Jovanović**, **Jelena Nikolić** i **Stefan Ilić**) ostvaruju najveći deo ukupnog prihoda kompanije.

## Sadržaj repozitorijuma
* `E_Trgovina_Baza.xlsx` — Izvorna baza podataka sa tri povezane tabele.
* `E_Trgovina_Upiti.sql` — SQL upiti korišćeni za analizu profita, povraćaja robe po kanalima i rangiranje VIP kupaca.
* `E_Trgovina_Portfolio.pbix` — Kompletan interaktivni Power BI izveštaj.
