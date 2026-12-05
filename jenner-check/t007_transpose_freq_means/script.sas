libname orion v9 ".";

/*==================[Chapter10]==================*/
/*전치*/
proc transpose data=orion.employee_donations
						out=work.trans1 (rename=(_name_=period col1=value)) ;
		var qtr1-qtr4 ;
		by Employee_ID ; /*전치 기준 변수*/
run;

proc transpose data=work.trans1 out=work.trans2 ;
	var value ;
	by Employee_ID;
	id period ;
run;

/*빈도 freq*/
proc freq data=orion.nonsales;
	tables Country gender ;
	tables country * gender / /*옵션*/ out= work.country_gender ; /*Y*X*/
run ;

proc freq data=orion.nonsales /*유용 옵션*/order=freq nlevels;
	table job_title;
run ;

/* 요약통계량 : means */
proc means data=orion.nonsales /*옵션*/ n nmiss sum mean  ;
	var salary ; /*분석변수*/
	class Country gender ; /*분류변수 : ~ 별로*/
run;

/*means 데이터 내보내기*//*sql group by 보다 빠름*/
proc means data=orion.nonsales noprint nway;
 var salary;
 class country gender ;
 output out=work.nonsales_summary n=salary_n sum= salary_sum mean = salary_mean ;
run ;
