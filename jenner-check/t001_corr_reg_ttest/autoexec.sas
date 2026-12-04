/* cap input rows for the captured run */
options obs=100;
options validvarname=any; /* names with spaces and accents, as PROC IMPORT creates them */

/* sample of the joined table the analysis reads */
data fusion_data;
  length "Secteur d'enseignement"n $8;
  input "Médiane du niveau vie (€)"n Taux_de_réussite "Secteur d'enseignement"n $;
  datalines;
21305 94.7 Privé
22468 86.7 Public
17186 86.3 Public
17542 88.8 Privé
16950 86.9 Public
19517 80.8 Public
23104 91.0 Privé
19943 81.4 Public
22955 82.1 Public
25264 89.4 Privé
19657 85.6 Public
25551 90.1 Public
25455 93.2 Privé
16812 87.4 Public
16763 84.0 Public
18181 88.4 Privé
18363 84.4 Public
25353 84.9 Public
29371 95.2 Privé
17688 84.5 Public
26467 84.3 Public
17596 90.2 Privé
17028 84.2 Public
26141 84.4 Public
27147 93.3 Privé
28734 86.1 Public
25593 89.9 Public
21924 89.7 Privé
29015 85.1 Public
28776 85.5 Public
;
run;
