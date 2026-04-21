-------------------------------------------------------
-- §10_04_17 check inlined LOB size ADMIN_IS_INLINED() 
-------------------------------------------------------
select 
*
from MDL.CAL_CALENDARS 
with UR;


select 
CAL_ICALENDAR,
CAL_NAME 
from MDL.CAL_CALENDARS 
with UR;

-- eg find value col CAL_CALENDARS where col CAL_ICALENDAR is not inlined:
select length(CAL_ICALENDAR) LEN, 
case when ADMIN_IS_INLINED(CAL_ICALENDAR)=0 then 'N'
else 'Y' END INLINE_LOB,
CAL_NAME 
from MDL.CAL_CALENDARS where length(CAL_ICALENDAR) > 2000 
order by length(CAL_ICALENDAR) desc with UR;

/* 
LEN  INLINE_LOB CAL_NAME
 ---- ---------- --------
 8063 N          US5DENDM
 6812 Y          US10L-4
 6695 Y          US5WD4LW
 
CREATE TABLE CAL_CALENDARS (
		CAL_ID CHAR (16) FOR BIT DATA NOT NULL, 
		CAL_NAME VARCHAR(16 OCTETS) NOT NULL, 
		CAL_DESCRIPTION VARCHAR(120 OCTETS), 
		CAL_ICALENDAR CLOB(1048576 OCTETS) INLINE LENGTH 7700 NOT NULL, 
	) 
*/

drop table MDL.CAL_CALENDARS_BCK202001;
CREATE TABLE MDL.CAL_CALENDARS_BCK202001
like MDL.CAL_CALENDARS;
insert into MDL.CAL_CALENDARS_BCK202001 
( 
select *
from MDL.CAL_CALENDARS 
) ;


select * from MDL.CAL_CALENDARS_BCK202001;

-----------------------------------------



select 
 substr(CAL_ICALENDAR,1,4) as deb
,trim(char(year(current date) -2)) || '12' as borne_max  
,CAL_ICALENDAR
,CAL_NAME 
from DBA.TAB01
where 1=1
and substr(CAL_ICALENDAR,1,4) < char(year(current date) -1 )
with UR;

-- delete calendar dates < current year - 1
select
substr(CAL_ICALENDAR,position(trim(char(year(current date) -2)) || '12',CAL_ICALENDAR, OCTETS) + 9, length(CAL_ICALENDAR)) as extract1
,substr(CAL_ICALENDAR,position('201812',CAL_ICALENDAR, OCTETS) + 9, length(CAL_ICALENDAR)) as extract2
,position('201812',CAL_ICALENDAR, OCTETS) as pos
,trim(char(year(current date) -2)) || '12' as borne_max  
,CAL_ICALENDAR
,CAL_NAME 
from DBA.TAB01
where 1=1
and substr(CAL_ICALENDAR,1,4) < char(year(current date) -1 )
with UR;


-- delete calendar dates < current year - 1 if length > 2000
-- eg replace
-- 20161003,20161004,20161005,20190101,20190102,20190103
-- by 
-- 20190101,20190102,20190103
select
substr(CAL_ICALENDAR,position(trim(char(year(current date) -1)) || '01',CAL_ICALENDAR, OCTETS), length(CAL_ICALENDAR)) as extract1
,CAL_ICALENDAR
,CAL_NAME 
from DBA.TAB01
where 1=1
and substr(CAL_ICALENDAR,1,4) < char(year(current date) -1 )
and length(CAL_ICALENDAR) > 2000
with UR;


update DBA.TAB01 
set CAL_ICALENDAR 
= substr(CAL_ICALENDAR,position(trim(char(year(current date) -1)) || '01',CAL_ICALENDAR, OCTETS), length(CAL_ICALENDAR)) 
where 1=1
and substr(CAL_ICALENDAR,1,4) < char(year(current date) -1 )
and length(CAL_ICALENDAR) > 2000
with UR;
commit;

select 
A.CAL_NAME
,substr(A.CAL_ICALENDAR,1,50) new
,substr(B.CAL_ICALENDAR,1,50) old
from MDL.CAL_CALENDARS A 
inner join MDL.CAL_CALENDARS_BCK202001 B on (A.CAL_NAME = B.CAL_NAME) 
where A.CAL_ICALENDAR <> B.CAL_ICALENDAR
order by A.CAL_NAME
with UR;

-- 

values (year(current date) -1 );
values (char(year(current date) -1 ));

----------------------------------------------------------------------------------------
-- TWS_purge_calendar.sql
-- outlined LOB can't be sync vai HARD, and inlined LOB limit is 7700 char.
-- rule: delete calendar dates < current year - 1 if length > 2000
-- DABADIE Pascal 2020-01-14
----------------------------------------------------------------------------------------
update MDL.CAL_CALENDARS
set CAL_ICALENDAR 
= substr(CAL_ICALENDAR,position(trim(char(year(current date) -1)) || '01',CAL_ICALENDAR, OCTETS), length(CAL_ICALENDAR)) 
where 1=1
and substr(CAL_ICALENDAR,1,4) < char(year(current date) -1 )
and length(CAL_ICALENDAR) > 2000
;
commit;

call admin_cmd('reorg TABLE MDL.CAL_CALENDARS longlobdata');
call admin_cmd('runstats on table MDL.CAL_CALENDARS with distribution and detailed indexes all'); 

----------- restore db2insta --------------
--delete 
--select * 
from MDL.CAL_CALENDARS
where CAL_NAME in (
'F3DL3WD',
'JP1OML4',
'MON23FSS',
'MONT15',
'W1TOLWD',
'W4TO20W',
'W4TOLWD',
'WB2T20B')
;
-- A parent row cannot be deleted because the relationship "MDL.RCY_RUN_CYCLES.FK_RCY_CAL_01" restricts the deletion.. SQLCODE=-532, SQLSTATE=23504, DRIVER=4.19.56

-- OK
update MDL.CAL_CALENDARS A
set A.CAL_ICALENDAR = 
( 
select B.CAL_ICALENDAR
from MDL.CAL_CALENDARS_BCK202001 B
 where A.CAL_NAME = B.CAL_NAME 
) 
where 1=1
AND A.CAL_NAME in (
'F3DL3WD',
'JP1OML4',
'MON23FSS',
'MONT15',
'W1TOLWD',
'W4TO20W',
'W4TOLWD',
'WB2T20B')
;
















select B.CAL_ICALENDAR 
from MDL.CAL_CALENDARS_BCK202001 B
 where 1=1
 AND  CAL_NAME in (
'F3DL3WD',
'JP1OML4',
'MON23FSS',
'MONT15',
'W1TOLWD',
'W4TO20W',
'W4TOLWD',
'WB2T20B')
;





