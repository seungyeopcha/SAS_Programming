options obs=100; /* cap input rows for the captured run */
libname orion v9 ".";
data orion.sales;
   length Employee_ID 8 First_Name $ 12 Last_Name $ 16 Gender $ 1 Salary 8 Job_Title $ 24 Country $ 2 Birth_Date Hire_Date 8;
   format Birth_Date Hire_Date date9.;
   input Employee_ID First_Name $ Last_Name $ Gender $ Salary Job_Title $ Country $ Birth_Date :date9. Hire_Date :date9.;
   Job_Title = translate(Job_Title,' ','_');
datalines;
120101 Patrick Lu M 163040 Director AU 18aug1980 01jul2003
120102 Tom Zhou M 108255 Sales_Manager AU 11aug1973 01jun1993
120103 Wilson Dawes M 87975 Sales_Manager AU 22jan1953 01jan1978
120104 Irenie Elvish F 26600 Sales_Rep._II AU 02aug1968 01jan1995
120105 Christina Ngan f 27475 Sales_Rep._II AU 09jan1983 01may1999
120106 Kimiko Tominaga F 26190 Sales_Rep._I AU 13feb1979 01feb2006
120107 Lucian Daymond M 26480 Sales_Rep._I US 08nov1974 01jun1998
120108 Fong Hofmeister M 32040 Sales_Rep._IV AU 15nov1969 01sep1999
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
data orion.customer_dim;
   length Customer_ID 8 Customer_Country $ 2 Customer_Gender $ 1 Customer_BirthDate 8 Customer_Age 8;
   format Customer_BirthDate date9.;
   input Customer_ID Customer_Country $ Customer_Gender $ Customer_BirthDate :date9. Customer_Age;
datalines;
4 US M 30may1978 30
5 US F 24dec1976 31
10 DE F 01jan1940 68
11 DE M 15aug1990 18
12 AU F 04mar1985 .
27 US M 21feb1950 58
;
run;
