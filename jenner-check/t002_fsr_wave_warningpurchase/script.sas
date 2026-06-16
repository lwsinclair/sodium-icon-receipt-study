/* Change in high-sodium purchasing at full-service restaurants (FSR)
   across study waves. Cross-tabulation of wave (1 = 2015-16,
   2 = 2017) against whether a participant purchased at least one item
   displaying the sodium warning icon (warningpurchase), with a
   chi-square test of independence. */
proc freq data=eval;
where type="fsr" and include=1;
tables wave*warningpurchase / chisq;
run;
