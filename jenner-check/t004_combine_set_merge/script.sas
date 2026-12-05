libname orion v9 ".";

/*==================[Chapter6]==================*/
/*combining data set*/
/*여러 데이터는 set 문장에 나열*/

/*연습문제 p.6-23*/
data work.allemp_1980 ;
 set orion.sales orion.nonsales(rename=(first=first_name last=last_name)) ; 
 /*rename 으로 변수 이름 맞춰서 합치기*/
 bonus = salary * 0.1 ;
 where Hire_Date > '01jan1980'd /* 또는 mdy(1,1,1980) */ ;
 keep Employee_ID First_Name Last_Name Salary bonus Hire_Date ;
 format Hire_Date yymmdd10. ;
run;

proc contents data=work.allemp_1980 varnum;
run;
proc print data=work.allemp_1980 (obs=10);
run;

/*merge : 연결할 변수에 대한 사전 정렬
 정렬 -> 가로 결합*/
proc sort data=orion.order_fact out=work.order_fact /*따로 만들기 원본업데이트 주의!*/;
	by Customer_ID ;
run ;
/*원본 업데이트 주의!!*/

proc sort data=orion.customer_dim out=work.customer_dim ;
	by Customer_id ;
run ;

/*merge by : 옆으로 연결*/

data work.order_cust;
 merge work.order_fact work.customer_dim; /*매칭 데이터 !!매칭기준 변수로 정렬을 해야함!!*/
 by customer_id; /*매칭 기준*/
 country1 = upcase(customer_country) ;
 if country1 = 'US' then tax = total_retail_price * 0.3 ;
 else if country1 = 'AU' then tax = total_retail_price * 0.2 ;
 else tax = total_retail_price * 0.1 ;
 keep customer_id product_id order_date total_retail_price customer_country customer_gender tax;
run; 

proc contents data=work.order_cust varnum;
run;
proc print data=work.order_cust (obs=10);
run;


/*in 데이터 유무*/
data work.order_cust;
 merge work.order_fact(in=ina) work.customer_dim(in=inb); /*매칭 데이터 !!매칭기준 변수로 정렬을 해야함!!*/
 by customer_id; /*매칭 기준*/

 /*if ina=1 and inb=1;*/
 if ina=0 and inb=1;
run;

/* 3개 data 만들기
거래=1 and 고객 =1 => order_cust
거래=0 and 고객 =1 => noorder
거래=1 and 고객 =0 => nocust
*/
data work.order_cust work.noorder work.nocust ;
 merge work.order_fact(in=ina) work.customer_dim(in=inb); /*매칭 데이터 !!매칭기준 변수로 정렬을 해야함!!*/
 by customer_id; /*매칭 기준*/
 if ina=1 and inb=1 then output work.order_cust; /*2. output수동출력 : PDV 공간의 내용을 출력데이터로 생성*/
 else if ina=0 and inb=1 then output work.noorder;
 else if ina=1 and inb=0 then output work.nocust;  
run;/*output 실행시 자동출력(x) 자동리턴*/
