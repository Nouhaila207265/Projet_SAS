proc corr data=fusion_data;
var "Médiane du niveau vie (€)"n Taux_de_réussite;
run;

proc reg data=fusion_data corr;
model Taux_de_réussite="Médiane du niveau vie (€)"n /clb cli clm;
plot Taux_de_réussite*"Médiane du niveau vie (€)"n /pred;
plot residual.*"Médiane du niveau vie (€)"n;
run;

/* T Test */
proc ttest data=fusion_data;
 var Taux_de_réussite;
 class "Secteur d'enseignement"n;
run;
