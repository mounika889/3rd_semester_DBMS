show user;
select table_name from user_tables;

create table abc(id int,name varchar2(50));
show user;

insert into abc values (1,'chittihasini');
insert into abc values(2,'harshimaggs');
insert into abc values(3,'Dineshuma');
insert into abc values(4,'Pranavmanya');

select * from abc;

alter table abc  add  age int;

update abc set age=17 where id =4;

SAVEPOINT after_update;

delete from abc where id=2;
delete from abc where id=4;
commit;

rollback to after_update;

select * from abc;


