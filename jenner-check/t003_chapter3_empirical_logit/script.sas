data pva1; set pmlr.pva; run;

%let var = LIFETIME_GIFT_RANGE;
proc rank data=pva1 groups=10 out=out;
   var &var;
   ranks bin;
run;

proc means data=out noprint nway;
   class bin;
   var target_b &var;
   output out=bins sum(target_b)=target_b 
          mean(&var)=&var;
run;

data bins;
   set bins;
   elogit=log((target_b+(sqrt(_FREQ_ )/2))/
          ( _FREQ_ -target_b+(sqrt(_FREQ_ )/2)));
run;

proc sgplot data = bins;
   reg y=elogit x=&var /
       curvelabel="Linear Relationship?"
	   curvelabelloc=outside
	   lineattrs=(color=ligr);
   series y=elogit x=&var;
   title "Empirical Logit against &var";
run;

proc sgplot data = bins;
   reg y=elogit x=bin /
       curvelabel="Linear Relationship?"
	   curvelabelloc=outside
	   lineattrs=(color=ligr);
   series y=elogit x=bin;
   title "Empirical Logit against Binned &var";
run;

