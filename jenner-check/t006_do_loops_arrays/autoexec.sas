options obs=100; /* cap input rows for the captured run */
libname orion v9 ".";
data orion.growth;
   length Department $ 14 Total_Employees 8 Increase 8;
   input Department $ Total_Employees Increase;
datalines;
Administration 34 0.25
Engineering 9 0.30
IS 25 0.10
Marketing 20 0.20
Sales 201 0.30
Executives 11 0.10
;
run;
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
