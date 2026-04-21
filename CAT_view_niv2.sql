-- tables dont on extrait les vues
with OBJLST ( TABSCHEMA, TABNAME ) as ( 
SELECT  
a.TABSCHEMA ,
a.TABNAME
FROM SYSCAT.TABLES a
WHERE 1=1 
--and (a.TABSCHEMA not like '%CMW%' and  a.TABSCHEMA not like 'MONTH%')
and (a.TABSCHEMA like '%CMW%' or a.TABSCHEMA like 'MONTH%') 
and a.type = 'T'
)
-- Recursive common table expression for views
, RVD ( LEVEL, BSCHEMA, BNAME, TABSCHEMA, TABNAME) as (
select  1 as LEVEL,
  ROOT.BSCHEMA, ROOT.BNAME,
  ROOT.TABSCHEMA, ROOT.TABNAME
from SYSCAT.TABDEP ROOT
where (ROOT.BSCHEMA, ROOT.BNAME) in ( select
 TABSCHEMA, TABNAME from OBJLST )

union all select PARENT.LEVEL+1,
  CHILD.BSCHEMA, CHILD.BNAME,
  CHILD.TABSCHEMA, CHILD.TABNAME
from RVD PARENT, SYSCAT.TABDEP CHILD
where PARENT.TABSCHEMA = CHILD.BSCHEMA
  and PARENT.TABNAME = CHILD.BNAME
  and PARENT.LEVEL < 100 )

-- Query for view DDL 
select 
--LEVEL,   
--trim(cast(SV.TEXT as varchar(10000))) ||';' as TEXT
cast(LEVEL as char(1)) || ';' || trim(DV.TABSCHEMA) || '.' || trim(DV.TABNAME) || ';' ||  trim(cast(SV.TEXT as varchar(10000)))
from SYSIBM.SYSVIEWS SV
inner join ( select TABSCHEMA, TABNAME, max(LEVEL) LEVEL
 from RVD group by TABSCHEMA, TABNAME ) DV
on SV.CREATOR=DV.TABSCHEMA
 and SV.NAME=DV.TABNAME
left outer join OBJLST OL
on DV.TABSCHEMA = OL.TABSCHEMA
 and DV.TABNAME = OL.TABNAME
where OL.TABNAME is NULL
AND LEVEL > 1
order by LEVEL, SV.CREATOR, SV.NAME  
FOR FETCH ONLY with ur;

------------------------
-- version avec détail création vue
--------------------------
-- tables dont on extrait les vues
with OBJLST ( TABSCHEMA, TABNAME ) as ( 
SELECT  
a.TABSCHEMA ,
a.TABNAME
FROM SYSCAT.TABLES a
WHERE 1=1 
--and (a.TABSCHEMA not like '%CMW%' and  a.TABSCHEMA not like 'MONTH%')
and (a.TABSCHEMA like '%CMW%' or a.TABSCHEMA like 'MONTH%') 
and a.type = 'T'
)
-- Recursive common table expression for views
, RVD ( LEVEL, BSCHEMA, BNAME, TABSCHEMA, TABNAME) as (
select  1 as LEVEL,
  ROOT.BSCHEMA, ROOT.BNAME,
  ROOT.TABSCHEMA, ROOT.TABNAME
from SYSCAT.TABDEP ROOT
where (ROOT.BSCHEMA, ROOT.BNAME) in ( select
 TABSCHEMA, TABNAME from OBJLST )

union all select PARENT.LEVEL+1,
  CHILD.BSCHEMA, CHILD.BNAME,
  CHILD.TABSCHEMA, CHILD.TABNAME
from RVD PARENT, SYSCAT.TABDEP CHILD
where PARENT.TABSCHEMA = CHILD.BSCHEMA
  and PARENT.TABNAME = CHILD.BNAME
  and PARENT.LEVEL < 100 )

-- Query for view DDL 
select 
TAB.TABSCHEMA,
TAB.TABNAME ,
LEVEL,   
TAB.OWNER,
TAB.STATUS,
TAB.CREATE_TIME,
TAB.REMARKS

--trim(cast(SV.TEXT as varchar(10000))) ||';' as TEXT
--cast(LEVEL as char(1)) || ';' || trim(TABSCHEMA) || '.' || trim(TABNAME) || ';' ||  trim(cast(SV.TEXT as varchar(10000)))
from SYSIBM.SYSVIEWS SV
inner join ( select TABSCHEMA, TABNAME, max(LEVEL) LEVEL
 from RVD group by TABSCHEMA, TABNAME ) DV
on SV.CREATOR=DV.TABSCHEMA
 and SV.NAME=DV.TABNAME
left outer join OBJLST OL
on DV.TABSCHEMA = OL.TABSCHEMA
 and DV.TABNAME = OL.TABNAME
INNER JOIN SYSCAT.TABLES TAB ON (TAB.TABSCHEMA = DV.TABSCHEMA AND TAB.TABNAME = DV.TABNAME)   
where OL.TABNAME is NULL
AND LEVEL > 1
order by LEVEL, SV.CREATOR, SV.NAME  
FOR FETCH ONLY with ur;



































