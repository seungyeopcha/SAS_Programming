libname orion v9 ".";

/*==================[Chapter8]==================*/
/*RETAIN 누적변수*/
data acc1;
	set orion.aprsales ;
	retain m2t 0 ;
	m2t = sum(saleamt , m2t) ;
run;

/*Sum 누적 변수 */
data acc1_1;
	set orion.aprsales ;
	m2t + saleamt ; /*sum*/
	n +1 ;
run;

/*그룹 별 누적*/

/*1) 그룹별 정렬*/
proc sort data=orion.specialsals out=sorted ;
	by dept ;
run ;

/*BY-Group*/
data acc2 (keep=dept acc);
	set work.sorted ;
	by dept ; /*2) 그룹 처리 변수 지정 : first.dept , last.dept*/
	if first.dept =1 then acc =0; /*3) 그룹내 첫번째 관측치 = 0 세팅*/
	acc + salary ; /*4) 값 누적*/
	if last.dept=1 then output ; /*그룹내 마지막 관측치 출력*/
run;

/*2개 이상 그룹*/


/*문제*/
/*1. 단일 그룹*/
proc sort data=orion.order_fact (keep=Customer_ID order_type total_retail_price) out=order_sort ;
	by Customer_ID ;
run ;

data work.cust ;
	set work.order_sort ;
	by Customer_ID;
	if first.customer_id = 1 then do ; 
		total1 = 0 ; cnt1 =0 ;
	end;
	total1 + total_retail_price ;
	cnt1+1;
	if last.customer_id=1 then output ;
	keep customer_id cnt1 total1;
run;

/*2. 2개 그룹*/
proc sort data=orion.order_fact(keep=Customer_ID order_type total_retail_price) out=order_sort2 ;
	by Customer_ID order_type;
run ;

data work.cust_type ;
	set work.order_sort2;
	by Customer_ID Order_type;
	if first.customer_id = 1 and first.order_type =1 then do; 
		total2 = 0;
		cnt2  =0 ;
	end;
	total2 + total_retail_price ;
	cnt2+1;
 	if last.customer_id=1 and last.order_type =1 then output ;
 	keep Customer_ID Order_Type cnt2 total2;
run;

/*2. 정답*/
data work.cust_type ;
	set work.order_sort2;
	by Customer_ID Order_type;

	if first.order_type =1 then do; /*가장 낮은 그룹변수만*/
		cnt2=0; total2=0;
	end;

	cnt2+1;
	total2+total_retail_price;


	if last.order_type=1 then output;
	keep Customer_ID Order_Type cnt2 total2;
run;

/*1,2 한번에 추출 */
data cust (keep = customer_id cnt1 total1) cust_type(keep=customer_id order_type cnt2 total2);
	set order_sort2 ;
	by customer_id order_type ;

	if first.customer_id =1 then do ;
	cnt1 =0 ; total1= 0;
	cnt1+1 ;
	total1+total_retail_price;
	end;

	if first.order_type =1 then do ; 
	cnt2 =0 ; total2=0;
	cnt2+1 ;
	total2+total_retail_price;
	end;

	if last.customer_id =1 then output cust ;
	if last.order_type =1 then output cust_type;
run;
