options obs=100; /* cap input rows for the captured run */
libname orion v9 ".";
data orion.aprsales;
   input Employee_ID Saleamt;
datalines;
120101 1250
120102 980
120103 2310
120104 420
;
run;
data orion.specialsals;
   length Dept $ 12 Salary 8;
   input Dept $ Salary;
datalines;
Sales 52000
Admin 41000
Sales 38000
Admin 29000
Finance 61000
Sales 27500
;
run;
data orion.order_fact;
   input Customer_ID Product_ID Order_Date :date9. Total_Retail_Price Order_Type;
   format Order_Date date9.;
datalines;
4 220100100022 12jan2007 66.50 1
4 220100100035 05mar2007 45.00 2
5 220100100058 17apr2007 120.10 1
10 220100100124 02may2007 33.90 3
10 220100100125 11jun2007 79.99 3
10 220100100199 30jul2007 15.00 1
90 220100100200 21aug2007 250.00 2
91 220100100201 09sep2007 12.25 1
;
run;
