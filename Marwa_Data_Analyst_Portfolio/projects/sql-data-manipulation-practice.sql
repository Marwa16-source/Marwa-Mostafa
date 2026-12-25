use trial ;
insert into judge values (5,"ali","mohamed", "dgdre");
insert into judge (first_name , last_name)values("ali","mohamed");
update judge 
set
age = 20
where 
id =1;
delete from judge where last_name = "mohamed";
truncate table cases ;



