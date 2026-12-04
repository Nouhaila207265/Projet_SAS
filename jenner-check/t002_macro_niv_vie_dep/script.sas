%macro niv_vie_dep;
proc sql;
	select distinct(numdep), avg("Médiane du niveau vie (€)"n) format = 8.2 as med
	from indicateur_pauvrete as ip
	inner join resultats_dnb as rb on ip.commune = rb.commune_1
	where numdep = '051'
	group by 1;
quit;
%put &dep&med;
%mend;
%niv_vie_dep;
