create database if not exists movies;
use movies;
drop table if exists ratings;

create table ratings (
	Person varchar(10),
    Ne_Zha_2 tinyint null,
    Detective tinyint null,
    The_Lychee_Road tinyint null,
    Her_Story tinyint null,
    The_Stage tinyint null,
    Panda_Plan tinyint null
);

load data infile 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/ratings.csv'
	into table ratings
	fields terminated by ','
    optionally enclosed by '"'
    lines terminated by '\n'
    ignore 1 rows;

select * from ratings;
select 'Ne_Zha_2' as movie, round(avg(Ne_Zha_2),2) as avg_rating, count(Ne_Zha_2) as n from ratings
	union all select 'Detective', round(avg(Detective),2), count(Detective) from ratings
    union all select 'The_Lychee_Road', round(avg(The_Lychee_Road),2), count(The_Lychee_Road) from ratings
	union all select 'Her_Story', round(avg(Her_Story),2), count(Her_Story) from ratings
	union all select 'The_Stage', round(avg(The_Stage),2), count(The_Stage) from ratings
    union all select 'Panda_Plan', round(avg(Panda_Plan),2), count(Panda_Plan) from ratings;