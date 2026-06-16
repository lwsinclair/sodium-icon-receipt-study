/* High-sodium purchasing at full-service restaurants (FSR), by location.
   Cross-tabulation of NYC vs Yonkers against whether a participant
   purchased at least one item displaying the sodium warning icon
   (warningpurchase), with a chi-square test of independence. This is the
   primary outcome of the study's difference-in-difference analysis. */
proc freq data=eval;
where type="fsr" and include=1;
tables location*warningpurchase / chisq;
run;
