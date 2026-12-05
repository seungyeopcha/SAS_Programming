*----------------------------------*
l     SAS Programming 교육 :)       l
*----------------------------------*;
/*===================22.11.02================*/
/*==================[Chapter3]==================*/
/*-@ PROC CONTENTS : sas 데이터 셋 속성 살펴보기*/

proc contents data=sashelp.class;
run;

*내가 지정한 변수 순서대로 CONTENTS 실행;
proc contents data=sashelp.class varnum ; /*문장 옵션 :변수 순서대로*/;
run;
/*레이블 : 변수에 대한 설명*/

/*-@ DATA Portion : 데이터 값 보기 proc print*/
proc print data=sashelp.class (obs=10) ; /*데이터 옵션 : 10개 관측치 읽어오기*/ ;
run;
