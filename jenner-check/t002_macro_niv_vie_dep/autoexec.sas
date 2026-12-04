/* cap input rows for the captured run */
options obs=100;
options validvarname=any; /* names with spaces and accents, as PROC IMPORT creates them */

/* samples of the two joined tables the macro reads */
data indicateur_pauvrete;
  length commune $12;
  input commune $ "Médiane du niveau vie (€)"n;
  datalines;
REIMS 20100.5
EPERNAY 21400.0
CHALONS 19800.25
LYON 23500.0
NICE 21050.0
;
run;

data resultats_dnb;
  length commune_1 $12 numdep $3;
  input commune_1 $ numdep $;
  datalines;
REIMS 051
EPERNAY 051
CHALONS 051
LYON 069
NICE 006
;
run;
