libname orion v9 ".";

/*==================[Chapter5]==================*/
proc contents data=orion.nonsales varnum;
run;
proc print data=orion.nonsales (obs=10) ;
run;

data work.comp;
	set orion.nonsales ; /*변수 9개*/
	bonus = 500 ;
	comp = salary + bonus ; /*문장 순서 중요!*/
	bmonth = month(hire_date) ;
	
	drop first last  ;
run;

/*함수*/
/*missing value 무시
	sum(1,2,3) = 6
	sum(1,2,.) = 3
	mean(1,2,3) = 2
	mean(1,2,.) = 1.5 */

data work.comp;
	set orion.nonsales ; /*변수 9개*/
	bonus = 500 ;
	comp = sum(salary, bonus) ; /*missing value 무시*/
	bmonth = month(hire_date) ;
	drop first last  ;
run;

/*나이 구하기+보너스 데이*/
data work.comp;
	set orion.nonsales ; /*변수 9개*/
	bonus = 500 ;
	comp = sum(salary, bonus) ; /*missing value 무시*/
	bmonth = month(hire_date) ;
	pay_day = mdy(bmonth,15,year(today())) ; 
	/*
	mdy
	0 = '01jan1960'd = mdy(1,1,1996)
	*/
	age = ceil((today()-birth_date ) / 365.25) ; /*ceil = 올림*/
	age2 = (year(today())-year(birth_date)) ;
	format pay_day yymmdd10. ;
	drop first last  ;
run;

/*나라별 보너스*/
/*컴파일 -> PDV(이름/타입/길이) -> E(값)*/
/*do 문장 end : 문장 실행*/
/*문자변수 만들땐 크기에 대한 정의 필요 !! 중요! */
data work.comp2 ;
	set orion.nonsales;
	/*if 조건 then 실행 문장*/
	length check $ 7 ; /*변수 크기 설정*/
	if upcase(country) ='AU' /*upcase :대문자 치환*/ then do ; 
		bonus =100 ; 
		check = 'Type I'; 
	end; 
	else if country in ('us', 'US') then do ; 
 		bonus = 200 ;
		check = 'Type II' ;
	end;
	else bonus = 50;
	comp = sum(salary,bonus) ;

	keep Employee_ID Country Salary bonus comp check;
run ;

/*연습문제 P5-35. 3번*/
proc contents data=orion.customer_dim varnum;
run;
proc print data=orion.customer_dim (obs=10);
run;

data work.season;
	set orion.customer_dim ;

	c_qtr = qtr(customer_birthdate) ;

	length promo promo2 $ 10 ; /*변수 길이*/ 

	if c_qtr = 1 then promo='Winter' ;
	else if c_qtr = 2 then promo='Spring' ;
	else if c_qtr = 3 then promo='Summer';
	else if c_qtr =4 then promo ='Fall';
	
	if customer_age >= 65 then promo2 ='Senior';
	else if 18 <= customer_age <=25 then promo2 = 'Ya' ;

	keep Customer_ID Customer_BirthDate Customer_Age promo promo2;
	format Customer_BirthDate yymmdd10. ;
run ;
/*조건 정확하게 끝까지 주기 missing value 고려*/
