select * from branches;
select 4*25 as multiplication ;
select upper('harsh'||'maggs'),length(upper('harsh'||'maggs')) as lovebirds from dual;
select substr('Technical hub',1,1)||substr('Technical hub',-4) from dual;
select sysdate,current_date from dual;
select to_char (current_date,'YYYY-DD-MM  HH24:MI:SS') as harshmaggs_timezone;

select abs(to_date('2007-05-03 08:20:46 PM','YYYY-MM-DD HH12:MI:SS PM')-to_date('2025-05-08 15:34:46','YYYY-MM-DD HH24:MI:SS'))  ;