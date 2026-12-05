options obs=100; /* cap input rows for the captured run */
libname orion v9 ".";
data orion.employee_donations;
   input Employee_ID Qtr1 Qtr2 Qtr3 Qtr4;
datalines;
120265 . 15 20 20
120267 15 15 15 15
120269 20 20 20 20
120270 20 10 5 .
120271 20 20 20 20
;
run;
data orion.nonsales;
   length Employee_ID 8 First $ 12 Last $ 16 Gender $ 1 Salary 8 Job_Title $ 24 Country $ 2 Birth_Date Hire_Date 8;
   format Birth_Date Hire_Date date9.;
   input Employee_ID First $ Last $ Gender $ Salary Job_Title $ Country $ Birth_Date :date9. Hire_Date :date9.;
   Job_Title = translate(Job_Title,' ','_');
datalines;
120760 Rosette Wu F 29875 Security_Guard AU 09jul1960 01jul1980
120761 Jennifer Harris F 33280 Chief_Executive US 15dec1951 01jan1975
120762 Robert Bonner M 41245 Warehouse_Worker us 28mar1971 01dec1991
120763 Sandy Kirby F . Warehouse_Worker US 10nov1961 01oct1982
120764 Mark Cameron M 36100 Security_Guard AU 04feb1980 01jan2005
120765 Lilly Chu F 28850 Security_Guard US 17may1965 01aug1985
;
run;
