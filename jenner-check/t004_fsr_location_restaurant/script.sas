/* FSR sample balance check for the 2015-16 wave: how the surveyed
   full-service restaurant chains (IHOP, TGI Friday's) are distributed
   across the two study locations (NYC, Yonkers), with a chi-square
   test of independence. Mirrors the location-stratified comparison
   used to establish baseline comparability in Table 1. */
proc freq data=eval;
where wave=1 and type="fsr" and include=1;
tables location*restaurant / chisq;
run;
