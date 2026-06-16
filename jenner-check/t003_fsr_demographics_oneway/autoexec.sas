options obs=100;
ods graphics off;

proc format;
value EDUCATION_FMT
	1='Less than High School'
	2='High School Graduate or GED'
	3='Some College or Technical School (1 to 3 years)'
	4='College Graduate'
	. = "Refused";
value AGE_FMT
	1="18-24" 2="25-34" 3="35-44" 4="45-64" 5="65+" .="Refused";
value GENDER_FMT
	1="Male" 2="Female" . = "Missing";
value RACE_FMT
	1="Asian/PI, non-Latino" 2="Black, non-Latino" 3="Latino"
	4="White, non-Latino" 5="Other, non-Latino" .="Don't know/refused";
value LOCATION_FMT 1="NYC" 2="Yonkers";
value YN_FMT 0 = "No" 1 = "Yes";
run;

/* nyc_chain_receipt_2015_17: a 100-row stratified sample of the study
   dataset (full set: 4,844 obs x 22 vars in the .sas7bdat). This inline
   DATA step substitutes the original
       libname sodium_icon_receipt_study 'C:\MyFolder';
       set sodium_icon_receipt_study.nyc_chain_receipt_2015_17;
   so the program is fully self-contained and needs no external file. */
data eval;
  length restaurant $14 type $3 residence $8;
  infile datalines dlm='09'x dsd truncover;
  input restaurant $ wave location include excl_detail address outlet type $
        purchased_sod sq_sod purchased_cal sq_cal totalwarnings warningpurchase
        twowarns missing_info gender race agegroup education residence $ residence2;
  format gender GENDER_FMT. race RACE_FMT. education EDUCATION_FMT.
         agegroup AGE_FMT. location LOCATION_FMT. warningpurchase YN_FMT.
         twowarns YN_FMT.;
datalines;
IHOP	1	1	1	0	5	5	fsr	6060	77.85	2850	53.39	2	1	1	1	1	5	2	2	NYC	1
IHOP	1	1	1	0	5	5	fsr	2620	51.19	750	27.39	0	0	0	2	1	5	3	3	NYC	1
IHOP	1	1	1	0	7	5	fsr	2620	51.19	1000	31.62	1	1	0	2	2	2	3	3	NYC	1
IHOP	1	1	1	0	7	5	fsr	1805	42.49	790	28.11	0	0	0	2	1	2	2	2	NYC	1
IHOP	1	1	1	0	7	5	fsr	2470	49.7	1490	38.6	1	1	0	2	2	2	3	4	NYC	1
IHOP	1	1	1	0	7	5	fsr	2120	46.04	940	30.66	0	0	0	2	1	2	2	2	NYC	1
IHOP	1	1	1	0	8	5	fsr	5260	72.53	2540	50.4	1	1	0	2	1	2	2	4	NYC	1
IHOP	1	1	1	0	8	5	fsr	3150	56.12	1900	43.59	0	0	0	2	2	1	1	3	NYC	1
IHOP	1	1	1	0	9	5	fsr	950	30.82	770	27.75	0	0	0	2	2	2	2	3	NYC	1
IHOP	1	1	1	0	11	5	fsr	490	22.14	320	17.89	0	0	0	1	2	3	4	3	NYC	1
IHOP	1	1	1	0	12	5	fsr	3105	55.72	2460	49.6	0	0	0	2	1	4	1	3	NYC	1
IHOP	1	1	1	0	14	5	fsr	3070	55.41	1180	34.35	1	1	0	2	1	3	4	1	NYC	1
IHOP	1	1	1	0	14	5	fsr	785	28.02	655	25.59	0	0	0	2	1	3	3	3	NYC	1
TGI Friday's	1	1	1	0	38	6	fsr	2410	49.09	1110	33.32	2	1	1	1	1	4	2	3	NYC	1
TGI Friday's	1	1	1	0	39	6	fsr	5080	71.27	2260	47.54	2	1	1	1	1	2	3	3	NYC	1
TGI Friday's	1	1	1	0	39	6	fsr	2350	48.48	1110	33.32	1	1	0	2	2	3	1	3	NYC	1
IHOP	1	2	1	0	10	5	fsr	535	23.13	530	23.02	0	0	0	2	1	2	2	3	Yonkers	2
IHOP	1	2	1	0	10	5	fsr	3070	55.41	1185	34.42	1	1	0	1	1	4	3	3	Yonkers	2
IHOP	1	2	1	0	10	5	fsr	2660	51.58	1430	37.82	1	1	0	2	1	2	1	4	Yonkers	2
IHOP	1	2	1	0	10	5	fsr	2000	44.72	1370	37.01	1	1	0	2	2	4	3	3	Yonkers	2
TGI Friday's	1	2	1	0	41	6	fsr	740	27.2	270	16.43	1	1	0	2	1	3	2	2	Yonkers	2
TGI Friday's	1	2	1	0	41	6	fsr	2410	49.09	1110	33.32	1	1	0	2	1	5	3	3	Yonkers	2
TGI Friday's	1	2	1	0	41	6	fsr	2655	51.53	875	29.58	1	1	0	2	2	2	4	3	Yonkers	2
TGI Friday's	1	2	1	0	41	6	fsr	1385	37.22	615	24.8	1	1	0	1	2	3	5	1	Yonkers	2
TGI Friday's	1	2	1	0	41	6	fsr	1575	39.69	620	24.9	0	0	0	2	1	2	1	4	Yonkers	2
TGI Friday's	1	2	1	0	41	6	fsr	7375	85.88	3410	58.4	2	1	1	1	2	2	3	3	Yonkers	2
TGI Friday's	1	2	1	0	41	6	fsr	1610	40.12	765	27.66	0	0	0	2	1	3	4	2	Yonkers	2
TGI Friday's	1	2	1	0	41	6	fsr	2785	52.77	1380	37.15	1	1	0	2	2	3	2	4	Yonkers	2
TGI Friday's	1	2	1	0	41	6	fsr	326.67	18.07	96.67	9.83	1	1	0	2	1	3	4	4	Yonkers	2
TGI Friday's	1	2	1	0	41	6	fsr	4040	63.56	1490	38.6	1	1	0	2	1	4	3	2	Yonkers	2
TGI Friday's	1	2	1	0	41	6	fsr	620	24.9	270	16.43	0	0	0	2	1	2	2	2	Yonkers	2
TGI Friday's	1	2	1	0	41	6	fsr	3150	56.12	1240	35.21	1	1	0	2	2	2	1	4	Other	2
IHOP	2	1	1	0	6	5	fsr	1530	39.12	850	29.15	0	0	0	2	2	3	1	3	Other	2
IHOP	2	1	1	0	6	5	fsr	2375	48.73	1530	39.12	0	0	0	2	2	3	2	4	NYC	1
IHOP	2	1	1	0	6	5	fsr	2330	48.27	1290	35.92	1	1	0	2	1	3	1	2	NYC	1
IHOP	2	1	1	0	7	5	fsr	1760	41.95	890	29.83	1	1	0	2	2	2	4	2	NYC	1
IHOP	2	1	1	0	7	5	fsr	2090	45.72	1140	33.76	0	0	0	2	2	2	3	4	NYC	1
IHOP	2	1	1	0	7	5	fsr	2015	44.89	1270	35.64	1	1	0	2	2	2	1	3	NYC	1
IHOP	2	1	1	0	11	5	fsr	1375	37.08	660	25.69	0	0	0	2	1	4	4	4	Other	2
IHOP	2	1	1	0	11	5	fsr	1940	44.05	1070	32.71	0	0	0	2	2	4	2	4	NYC	1
IHOP	2	1	1	0	12	5	fsr	2595	50.94	1090	33.02	1	1	0	2	2	2	3	4	NYC	1
IHOP	2	1	1	0	12	5	fsr	1875	43.3	1150	33.91	0	0	0	2	1	2	3	4	NYC	1
IHOP	2	1	1	0	13	5	fsr	1285	35.85	1400	37.42	0	0	0	2	1	2	2	4	NYC	1
TGI Friday's	2	1	1	0	37	6	fsr	2550	50.5	350	18.71	1	1	0	2	2	4	4	4	Other	2
TGI Friday's	2	1	1	0	37	6	fsr	3055	55.27	1450	38.08	1	1	0	2	1	4	2	4	Other	2
TGI Friday's	2	1	1	0	38	6	fsr	2170	46.58	1000	31.62	1	1	0	2	2	4	4	4	NYC	1
TGI Friday's	2	1	1	0	39	6	fsr	1420	37.68	390	19.75	0	0	0	2	1	2	2	4	NYC	1
TGI Friday's	2	1	1	0	40	6	fsr	870	29.5	860	29.33	0	0	0	2	2	4	2	4	NYC	1
IHOP	2	2	1	0	10	5	fsr	1805	42.49	930	30.5	0	0	0	1	2	4	2	4	Yonkers	2
IHOP	2	2	1	0	10	5	fsr	2050	45.28	1410	37.55	1	1	0	2	2	3	3	4	NYC	1
IHOP	2	2	1	0	10	5	fsr	2750	52.44	1215	34.86	1	1	0	2	2	3	2	4	Other	2
IHOP	2	2	1	0	10	5	fsr	1660	40.74	840	28.98	0	0	0	1	2	4	4	4	Other	2
IHOP	2	2	1	0	10	5	fsr	890	29.83	830	28.81	0	0	0	2	2	4	4	3	NYC	1
IHOP	2	2	1	0	10	5	fsr	1315	36.26	670	25.88	0	0	0	1	1	2	3	3	Yonkers	2
IHOP	2	2	1	0	10	5	fsr	425	20.62	340	18.44	0	0	0	1	2	2	3	3	Yonkers	2
IHOP	2	2	1	0	10	5	fsr	1090	33.02	930	30.5	0	0	0	2	2	2	3	4	Other	2
IHOP	2	2	1	0	10	5	fsr	2785	52.77	1440	37.95	1	1	0	2	2	2	1	3	NYC	1
IHOP	2	2	1	0	10	5	fsr	4705	68.59	1930	43.93	1	1	0	2	1	2	3	4	Yonkers	2
IHOP	2	2	1	0	10	5	fsr	2360	48.58	1240	35.21	1	1	0	2	1	2	4	3	Yonkers	2
IHOP	2	2	1	0	10	5	fsr	2750	52.44	1205	34.71	1	1	0	2	1	4	4	4	Yonkers	2
IHOP	2	2	1	0	10	5	fsr	2920	54.04	1320	36.33	1	1	0	2	2	4	4	3	Yonkers	2
IHOP	2	2	1	0	10	5	fsr	2850	53.39	1425	37.75	0	0	0	2	2	2	2	3	Other	2
IHOP	2	2	1	0	10	5	fsr	3335	57.75	1310	36.19	1	1	0	2	1	3	2	3	Yonkers	2
IHOP	2	2	1	0	10	5	fsr	1395	37.35	440	20.98	0	0	0	2	2	4	5	4	Yonkers	2
Popeyes	1	1	1	0	25	3	qsr	910	30.17	520	22.8	0	0	0	2	2	2	4	2	NYC	1
Popeyes	1	1	1	0	28	3	qsr	2852	53.4	1425	37.75	1	1	0	2	1	2	4	1	NYC	1
Popeyes	1	1	1	0	28	3	qsr	3500	59.16	1250	35.36	1	1	0	2	1	2	2	3	NYC	1
Subway	1	1	1	0	30	4	qsr	1040	32.25	530	23.02	0	0	0	2	1	4	2	2	NYC	1
Subway	1	1	1	0	30	4	qsr	810	28.46	430	20.74	0	0	0	2	2	4	1	4	NYC	1
Subway	1	1	1	0	30	4	qsr	545	23.35	410	20.25	0	0	0	2	2	4	3	4	NYC	1
Subway	1	1	1	0	36	4	qsr	1480	38.47	740	27.2	0	0	0	2	1	4	3	4	Other	2
Subway	1	1	1	0	36	4	qsr	976	31.24	695	26.36	0	0	0	2	1	3	5	2	NYC	1
Subway	1	1	1	0	36	4	qsr	1000	31.62	808	28.43	0	0	0	2	1	2	4	4	NYC	1
Popeyes	1	2	1	0	27	3	qsr	3472	58.92	1630	40.37	1	1	0	2	1	2	4	2	Yonkers	2
Popeyes	1	2	1	0	27	3	qsr	9580	97.88	3990	63.17	1	1	0	2	2	3	1	4	Yonkers	2
Popeyes	1	2	1	0	27	3	qsr	2774	52.67	1114	33.38	1	1	0	2	1	5	4	4	Yonkers	2
Popeyes	1	2	1	0	27	3	qsr	3584	59.87	1446	38.03	1	1	0	2	2	2	3	4	Yonkers	2
Popeyes	1	2	1	0	27	3	qsr	3544	59.53	1579	39.74	1	1	0	2	1	2	4	3	Yonkers	2
Popeyes	1	2	1	0	27	3	qsr	9400	96.95	3850	62.05	1	1	0	2	1	3	2	3	Yonkers	2
Popeyes	1	2	1	0	27	3	qsr	340	18.44	320	17.89	0	0	0	2	1	3	1	4	Yonkers	2
Popeyes	1	2	1	0	27	3	qsr	5630	75.03	1944	44.09	0	0	0	2	2	2	4	3	Other	2
Popeyes	1	2	1	0	27	3	qsr	0	0	0	0	0	0	0	1	2	2	4	3	NYC	1
Popeyes	2	1	1	0	25	3	qsr	1660	40.74	840	28.98	0	0	0	2	1	2	4	2	NYC	1
Popeyes	2	1	1	0	25	3	qsr	460	21.45	260	16.12	0	0	0	2	1	2	4	2	NYC	1
Popeyes	2	1	1	0	26	3	qsr	1900	43.59	700	26.46	0	0	0	2	1	4	5	4	NYC	1
Popeyes	2	1	1	0	26	3	qsr	3577	59.81	1460	38.21	1	1	0	2	2	2	2	4	NYC	1
Subway	2	1	1	0	32	4	qsr	1790	42.31	1075	32.79	1	1	0	2	2	2	3	3	NYC	1
Subway	2	1	1	0	32	4	qsr	385	19.62	400	20	1	1	0	1	2	3	1	4	NYC	1
Subway	2	1	1	0	33	4	qsr	1130	33.62	819	28.62	0	0	0	2	2	4	1	3	NYC	1
Subway	2	1	1	0	36	4	qsr	1150	33.91	960	30.98	0	0	0	2	1	2	2	4	NYC	1
Subway	2	1	1	0	36	4	qsr	1150	33.91	960	30.98	0	0	0	2	1	3	1	2	NYC	1
Popeyes	2	2	1	0	27	3	qsr	2142	46.28	1190	34.5	1	1	0	2	2	3	2	2	Yonkers	2
Popeyes	2	2	1	0	27	3	qsr	1942	44.07	830	28.81	1	1	0	2	1	3	3	4	Yonkers	2
Popeyes	2	2	1	0	27	3	qsr	2750	52.44	1020	31.94	1	1	0	2	1	4	2	4	Yonkers	2
Popeyes	2	2	1	0	27	3	qsr	2650	51.48	1110	33.32	1	1	0	2	1	2	2	2	Yonkers	2
Popeyes	2	2	1	0	27	3	qsr	2702	51.98	1590	39.87	1	1	0	2	1	2	4	3	Yonkers	2
Popeyes	2	2	1	0	27	3	qsr	2142	46.28	1190	34.5	1	1	0	1	2	3	3	3	NYC	1
Subway	2	2	1	0	29	4	qsr	760	27.57	280	16.73	0	0	0	2	2	2	2	4	Yonkers	2
Subway	2	2	1	0	34	4	qsr	1360	36.88	870	29.5	0	0	0	2	2	3	2	2	Other	2
Subway	2	2	1	0	34	4	qsr	330	18.17	330	18.17	0	0	0	2	1	3	3	4	Yonkers	2
;
run;
