libname orion v9 ".";

/*==================[Chapter9]==================*/
/*반복문장*/
data compound;
	amount = 50000 ;
	rate = 0.045 ;
	yearly = amount * rate ;
	quarterly+((quarterly+amount)*rate/4);
	quarterly+((quarterly+amount)*rate/4);
	quarterly+((quarterly+amount)*rate/4);
	quarterly+((quarterly+amount)*rate/4);
run;
proc print data=compound noobs;
run; 

/*DO Loop 작업*/


/*문제 6년 반복 do loop 사용*/
data forecast;
   set orion.growth;/*6obs*/
   do Year=1 to 6;
   	Total_Employees=ceil(Total_Employees*(1+Increase));
   	output;
	end;
run;

/*조건이 참인 동안 반복 do while*/
/*300명 이상 일 때까지 반복*/
data forecast;
   set orion.growth;/*6obs*/
   year =0 ;
   output ;

   do while(total_employees < 300);
   		year +1 ;
   		Total_Employees=ceil(Total_Employees*(1+Increase));
   		output;
	end;
run;

/*do until 참일때 까지 돌려라*/ /*적어도 한번은 루프를 실행하고 평가함*/
data forecast;
   set orion.growth;/*6obs*/
   year =0 ;
   output ;

   do until(total_employees >= 300);
   		year +1 ;
   		Total_Employees=ceil(Total_Employees*(1+Increase));
   		output;
	end;
run;

/*구구단*/
data test;
	do i =1 to 9;
		do j= 1 to 9;
		 value = i*j ;
		output ;
		end;
	end;
run;

/*array processing*/
data donations(drop= i) ;
	set orion.employee_donations(keep=employee_id qtr1 qtr2 qtr3 qtr4);

	array contrib[4] qtr1 qtr2 qtr3 qtr4 ;/*4개의 변수  하나의 array*/
	do i = 1 to 4;
		contrib[i] = contrib[i] *1.25;
	end;
run;
/*array sas 변수들에 대한 임시 그룹*/
/*같은 속성을 같는 변수들을 하나의 array로*/



/*모든 숫자변수의 미싱값을 0으로 표시*/
data donations(drop= i) ;
	set orion.employee_donations(keep=employee_id qtr1-qtr4);

	array contrib[*] _numeric_ ;/*4개의 변수  하나의 array*/
	do i = 1 to dim(contrib);
		if contrib{i} =. then contrib{i} =0 ; 
	end;
run;
