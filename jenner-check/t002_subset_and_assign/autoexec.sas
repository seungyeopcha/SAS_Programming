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
data orion.orders;
   input Order_ID Employee_ID Customer_ID Order_Date :date9. Delivery_Date :date9.;
   format Order_Date Delivery_Date date9.;
datalines;
1230000033 99999999 24 12aug2008 20aug2008
1230000034 99999999 24 03aug2008 05aug2008
1230000035 99999999 31 15sep2008 25sep2008
1230000036 121039 31 10aug2008 18aug2008
1230000037 99999999 56 28aug2008 07sep2008
;
run;
