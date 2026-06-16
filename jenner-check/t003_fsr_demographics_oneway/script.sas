/* Participant demographic distributions for the FSR NYC sample
   (Table 1 descriptives): gender, age group, race/ethnicity, and
   education. The PROC FORMAT value labels defined in the setup are
   applied so the frequency tables show readable category names rather
   than the underlying numeric codes. MISSING includes the refused /
   missing categories in the counts. */
proc freq data=eval;
where location=1 and type="fsr" and include=1;
tables gender agegroup race education / missing;
run;
