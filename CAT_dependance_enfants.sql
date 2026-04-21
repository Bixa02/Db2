--SELECT  
--a.TABSCHEMA ,
--a.TABNAME
--FROM SYSCAT.TABLES a
--WHERE 1=1 
--and (a.TABSCHEMA not like '%CMW%' and  a.TABSCHEMA not like 'MONTH%')
--and (a.TABSCHEMA like '%CMW%' or a.TABSCHEMA like 'MONTH%') 
--and a.type = 'T'
VALUES 
('CMWSYS', 'CMWT_PARAMETRE'),
('CMWSYS', 'CMWT_SUIVTRAIT_REF_DOMAINE_FONCTIONNEL'),
('CMWSYS', 'CMWT_SUIVTRAIT_REF_FILIERE'),
('CMWSYS', 'CMWT_SUIVTRAIT_REF_TRAITEMENT')
;

-------------------------------------------------------------
-- version 1
-------------------------------------------------------------
-- tables dont on extrait les vues
with OBJLST ( TABSCHEMA, TABNAME ) as ( 
SELECT  
a.TABSCHEMA ,
a.TABNAME
FROM SYSCAT.TABLES a
WHERE 1=1 
and a.TABSCHEMA = 'PIQSYS'
and a.type = 'T'
)
-- Recursive common table expression for views
, RVD ( LEVEL, BSCHEMA, BNAME, TABSCHEMA, TABNAME) as (
select  
  1 as LEVEL,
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
LEVEL,
DV.TABSCHEMA,   
DV.TABNAME,   
trim(cast(SV.TEXT as varchar(10000))) ||';' as TEXT
--cast(LEVEL as char(1)) || ';' || trim(TABSCHEMA) || '.' || trim(TABNAME) || ';' ||  trim(cast(SV.TEXT as varchar(10000))) 
from SYSIBM.SYSVIEWS SV
inner join ( select TABSCHEMA, TABNAME, max(LEVEL) LEVEL
 from RVD group by TABSCHEMA, TABNAME ) DV
on SV.CREATOR=DV.TABSCHEMA
 and SV.NAME=DV.TABNAME
left outer join OBJLST OL
on DV.TABSCHEMA = OL.TABSCHEMA
 and DV.TABNAME = OL.TABNAME
where OL.TABNAME is NULL
--AND LEVEL > 1  -- vues de niveau 2 seulement
order by LEVEL, SV.CREATOR, SV.NAME  
FOR FETCH ONLY with ur;


-------------------------------------------------------------
-- version 2 extraction REMARKS des vues
-------------------------------------------------------------
-- tables dont on extrait les vues
with 
OBJLST ( TABSCHEMA, TABNAME ) as ( 
--SELECT  
--a.TABSCHEMA ,
--a.TABNAME
--FROM SYSCAT.TABLES a
--WHERE 1=1 
--and (a.TABSCHEMA not like '%CMW%' and  a.TABSCHEMA not like 'MONTH%')
--and (a.TABSCHEMA like '%CMW%' or a.TABSCHEMA like 'MONTH%') 
--and a.type = 'T'
VALUES 
('CMWSYS', 'CMWT_PARAMETRE'),
('CMWSYS', 'CMWT_SUIVTRAIT_REF_DOMAINE_FONCTIONNEL'),
('CMWSYS', 'CMWT_SUIVTRAIT_REF_FILIERE'),
('CMWSYS', 'CMWT_SUIVTRAIT_REF_TRAITEMENT')
)
-- Recursive common table expression for views
, RVD ( LEVEL, BSCHEMA, BNAME, TABSCHEMA, TABNAME) as (
select  
  1 as LEVEL,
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
-- LEVEL, DV.TABSCHEMA, DV.TABNAME, TB.REMARKS,  
trim(cast(SV.TEXT as varchar(10000))) ||';' as TEXT,
chr(10), -- saut ligne
COALESCE('COMMENT ON TABLE '|| trim(DV.TABSCHEMA) || '.' || trim(DV.TABNAME) || ' IS ''' || TB.REMARKS || ''';', ' '), 
chr(10)
--cast(LEVEL as char(1)) || ';' || trim(TABSCHEMA) || '.' || trim(TABNAME) || ';' ||  trim(cast(SV.TEXT as varchar(10000))) 
from SYSIBM.SYSVIEWS SV
inner join ( select TABSCHEMA, TABNAME, max(LEVEL) LEVEL
 from RVD group by TABSCHEMA, TABNAME ) DV
on SV.CREATOR=DV.TABSCHEMA
 and SV.NAME=DV.TABNAME
left outer join OBJLST OL
on DV.TABSCHEMA = OL.TABSCHEMA
 and DV.TABNAME = OL.TABNAME
inner join SYSCAT.TABLES TB -- pour REMARKS
 on (    TB.TABSCHEMA = DV.TABSCHEMA
     AND TB.TABNAME = DV.TABNAME) 
where OL.TABNAME is NULL
--AND LEVEL > 1  -- vues de niveau 2 seulement
order by LEVEL, DV.TABSCHEMA, DV.TABNAME  
FOR FETCH ONLY with ur;


---------------
SELECT 
trim(TB.TABSCHEMA) || '.' || trim(TB.TABNAME) || chr(10) || 'commit' ||';' 
FROM SYSCAT.TABLES TB 
WHERE 1=1
AND TB.TABNAME = 'CMWT_PARAMETRE'
FOR FETCH ONLY with ur;

-- " ||'commit'||';'||chr(10)||''||chr(10) as TEXT" >> $FICSQL

















