
SELECT char_string, length(char_string) AS LG
,substr(char_string, position('[', char_string, OCTETS), 5) AS EVO_OLD
,substr(char_string, position('[', char_string, OCTETS), length(char_string) + 1 - position('[', char_string, OCTETS)) AS EVO_NEW
,trim(substr(char_string, position('[', char_string, OCTETS), length(char_string) + 1 - position('[', char_string, OCTETS))) AS EVO_NEWT
  FROM (
  VALUES 
  'aaa [250] ccc [300]                ', 
  'aaa [300] ccc [250]    ',
  'aaa [bbb] ccc [ddd]   ' 
  ) t(char_string)
WHERE 
char_string like '%[250]%'
;


select 
  substr(a.remarks, position('[', a.remarks, OCTETS), length(a.remarks) + 1 - position('[', a.remarks, OCTETS)) as EVO 
 ,trim(substr(a.remarks, position('[', a.remarks, OCTETS), length(a.remarks) + 1 - position('[', a.remarks, OCTETS))) as EVOT
 ,CHAR(a.TBSPACE, 30) as TBSPACE ,
 a.CREATE_TIME ,a.TBSPACEID ,
 a.TBSPACETYPE ,a.DATATYPE ,a.PAGESIZE ,a.DBPGNAME ,a.BUFFERPOOLID 
 from SYSCAT.TABLESPACES A 
 where 1=1 
 and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) in ('269', '287', '297', '299', '306', '308', '314', '339') 
 order by substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3), a.TBSPACE 
 WITH UR FOR FETCH ONLY
;

-- ----------------------------------------------
-- tbs manquants
-- ----------------------------------------------
select 
 a.remarks
,CHAR(a.TBSPACE, 30) as TBSPACE 
,a.CREATE_TIME
,a.TBSPACEID		
,a.TBSPACETYPE	
,a.DATATYPE	
,a.PAGESIZE		
,a.DBPGNAME		
,a.BUFFERPOOLID 
from SYSCAT.TABLESPACES A
where 1=1
and A.tbspace in (
'PNB_DA08DN01',  
'PNB_IX08DN01',  
'PNB_DA08DP01',  
'PNB_IX08DP01',  
'PNBREF_DA08DP01',
'PNBREF_IX08DP01'
)
order by 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3), 
a.TBSPACE
WITH UR FOR FETCH ONLY;



-- ----------------------------------------------
-- contrôle F292 CMW 4.8 24/09/12
-- ----------------------------------------------
-- ----------------------------------------------
values('contrôle tablespaces');
-- ----------------------------------------------
select 
substr(a.remarks, position('[', a.remarks, OCTETS), length(a.remarks) + 1 - position('[', a.remarks, OCTETS)) as EVO -- premier '[' jusqu'à fin de commentaire
,CHAR(a.TBSPACE, 30) as TBSPACE 
,a.CREATE_TIME
,a.TBSPACEID		
,a.TBSPACETYPE	
,a.DATATYPE	
,a.PAGESIZE		
,a.DBPGNAME		
,a.BUFFERPOOLID 
from SYSCAT.TABLESPACES A
where 1=1
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
order by 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3), 
a.TBSPACE
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('contrôle tables');
-- ----------------------------------------------
select 
substr(a.remarks, position('[', a.remarks, OCTETS), length(a.remarks) + 1 - position('[', a.remarks, OCTETS)) as EVO,
CHAR(a.tabschema, 10) as schema, 
CHAR(a.tabname, 55) as tabname, type, status, card, 
create_time, alter_time,
a.PARTITION_MODE, a.CLUSTERED, a.ACTIVE_BLOCKS, a.colcount 
from syscat.tables a
where 1=1
and a.type = 'T'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
order by 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3), 
a.tabname, a.tabschema
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('contrôle vues');
-- ----------------------------------------------
select 
substr(a.remarks, position('[', a.remarks, OCTETS), length(a.remarks) + 1 - position('[', a.remarks, OCTETS)) as EVO, 
CHAR(a.tabschema, 10) as schema, 
CHAR(a.tabname, 55) as tabname, type, status,
create_time, alter_time
from syscat.tables a
where 1=1
and a.type = 'V'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
order by 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3), 
a.tabschema, a.tabname
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('contrôle alias');
-- ----------------------------------------------
select 
substr(a.remarks, position('[', a.remarks, OCTETS), length(a.remarks) + 1 - position('[', a.remarks, OCTETS)) as EVO, 
CHAR(a.tabschema, 10) as schema, 
CHAR(a.tabname, 55) as tabname, type, status,
create_time, alter_time
from syscat.tables a
where 1=1
and a.type = 'V'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
order by 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3), 
a.tabschema, a.tabname
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('contrôle index');
-- ----------------------------------------------
select 
substr(a.remarks, position('[', a.remarks, OCTETS), length(a.remarks) + 1 - position('[', a.remarks, OCTETS)) as EVO, 
CHAR(tabschema, 10) as schema, 
CHAR(tabname,55) as tabname, 
char(INDNAME, 55) as INDNAME, INDEXTYPE,
create_time
from syscat.indexes a
where 1=1
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
ORDER BY 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3), 
A.TABSCHEMA, A.TABNAME, A.INDNAME
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('somme tablespaces tables vues alias index');
-- ----------------------------------------------
select 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) AS EVO, 'TBS' AS TYPE, count(*) AS NB
from syscat.tablespaces a
where 1=1
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
GROUP BY substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3)
UNION
select 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) AS EVO, 'TAB' AS TYPE, count(*) AS NB
from syscat.tables a
where 1=1
and a.type = 'T'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
GROUP BY substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3)
UNION
select 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) AS EVO, 'VUE' AS TYPE, count(*) AS NB
from syscat.tables a
where 1=1
and a.type = 'V'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
GROUP BY substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3)
UNION
select 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) AS EVO, 'ALS' AS TYPE, count(*) AS NB
from syscat.tables a
where 1=1
and a.type = 'A'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
GROUP BY substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3)
UNION
select 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) AS EVO, 'IDX' AS TYPE, count(*) AS NB
from syscat.indexes a
where 1=1
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
GROUP BY substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3)
order by 1, 2
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('somme tous objets par type');
-- ----------------------------------------------
select 
'TBS' AS TYPE, count(*) AS NB 
from syscat.tablespaces a
where 1=1
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
UNION
select 
'TAB' AS TYPE, count(*) AS NB 
from syscat.tables a
where 1=1
and a.type = 'T'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
UNION
select 
'VUE' AS TYPE, count(*) AS NB 
from syscat.tables a
where 1=1
and a.type = 'V'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
UNION
select 
'ALS' AS TYPE, count(*) AS NB
from syscat.tables a
where 1=1
and a.type = 'A'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')
UNION
select 
'IDX' AS TYPE, count(*) AS NB
from syscat.indexes a
where 1=1
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('300' , '319')ORDER BY 1
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('contrôle objets invalides'); 
-- ----------------------------------------------
SELECT 
substr(a.TABSCHEMA, 1, 20) as SCHEMA
,substr(a.TABNAME, 1, 60) as TABNAME
,a.TYPE 
,a.STATUS
,a.CREATE_TIME
,a.ALTER_TIME
,a.INVALIDATE_TIME
--,a.LASTUSED
,a.PARTITION_MODE
FROM SYSCAT.TABLES a
WHERE 1=1 
AND a.STATUS <> 'N' 
ORDER BY a.TABSCHEMA, a.TABNAME 
FOR FETCH ONLY;

-- ----------------------------------------------
-- contrôle F292 FQW 4.8 24/09/12
-- ----------------------------------------------
-- ----------------------------------------------
values('contrôle tablespaces');
-- ----------------------------------------------
select 
substr(a.remarks, position('[', a.remarks, OCTETS), length(a.remarks) + 1 - position('[', a.remarks, OCTETS)) as EVO -- premier '[' jusqu'à fin de commentaire
,CHAR(a.TBSPACE, 30) as TBSPACE 
,a.CREATE_TIME
,a.TBSPACEID		
,a.TBSPACETYPE	
,a.DATATYPE	
,a.PAGESIZE		
,a.DBPGNAME		
,a.BUFFERPOOLID 
from SYSCAT.TABLESPACES A
where 1=1
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
order by 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3), 
a.TBSPACE
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('contrôle tables');
-- ----------------------------------------------
select 
substr(a.remarks, position('[', a.remarks, OCTETS), length(a.remarks) + 1 - position('[', a.remarks, OCTETS)) as EVO,
trim(a.tabschema) as schema, 
trim(a.tabname) as tabname, type, status, card, 
create_time, alter_time,
a.PARTITION_MODE, a.CLUSTERED, a.ACTIVE_BLOCKS, a.colcount 
from syscat.tables a
where 1=1
and a.type = 'T'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
order by 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3), 
a.tabname, a.tabschema 
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('contrôle vues');
-- ----------------------------------------------
select 
substr(a.remarks, position('[', a.remarks, OCTETS), length(a.remarks) + 1 - position('[', a.remarks, OCTETS)) as EVO, 
CHAR(a.tabschema, 10) as schema, 
CHAR(a.tabname, 55) as tabname, type, status,
create_time, alter_time
from syscat.tables a
where 1=1
and a.type = 'V'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
order by 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3), 
a.tabschema, a.tabname
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('contrôle alias');
-- ----------------------------------------------
select 
substr(a.remarks, position('[', a.remarks, OCTETS), length(a.remarks) + 1 - position('[', a.remarks, OCTETS)) as EVO, 
CHAR(a.tabschema, 10) as schema, 
CHAR(a.tabname, 55) as tabname, type, status,
create_time, alter_time
from syscat.tables a
where 1=1
and a.type = 'V'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
order by 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3), 
a.tabschema, a.tabname
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('contrôle index');
-- ----------------------------------------------
select 
substr(a.remarks, position('[', a.remarks, OCTETS), length(a.remarks) + 1 - position('[', a.remarks, OCTETS)) as EVO, 
CHAR(tabschema, 10) as schema, 
CHAR(tabname,55) as tabname, 
char(INDNAME, 55) as INDNAME, INDEXTYPE,
create_time
from syscat.indexes a
where 1=1
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
ORDER BY 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3), 
A.TABSCHEMA, A.TABNAME, A.INDNAME
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('somme tablespaces tables vues alias index');
-- ----------------------------------------------
select 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) AS EVO, 'TBS' AS TYPE, count(*) AS NB
from syscat.tablespaces a
where 1=1
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
GROUP BY substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3)
UNION
select 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) AS EVO, 'TAB' AS TYPE, count(*) AS NB
from syscat.tables a
where 1=1
and a.type = 'T'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
GROUP BY substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3)
UNION
select 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) AS EVO, 'VUE' AS TYPE, count(*) AS NB
from syscat.tables a
where 1=1
and a.type = 'V'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
GROUP BY substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3)
UNION
select 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) AS EVO, 'ALS' AS TYPE, count(*) AS NB
from syscat.tables a
where 1=1
and a.type = 'A'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
GROUP BY substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3)
UNION
select 
substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) AS EVO, 'IDX' AS TYPE, count(*) AS NB
from syscat.indexes a
where 1=1
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
GROUP BY substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3)
order by 1, 2
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('somme tous objets par type');
-- ----------------------------------------------
select 
'TBS' AS TYPE, count(*) AS NB 
from syscat.tablespaces a
where 1=1
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
UNION
select 
'TAB' AS TYPE, count(*) AS NB 
from syscat.tables a
where 1=1
and a.type = 'T'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
UNION
select 
'VUE' AS TYPE, count(*) AS NB 
from syscat.tables a
where 1=1
and a.type = 'V'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
UNION
select 
'ALS' AS TYPE, count(*) AS NB
from syscat.tables a
where 1=1
and a.type = 'A'
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')
UNION
select 
'IDX' AS TYPE, count(*) AS NB
from syscat.indexes a
where 1=1
and substr(a.remarks, position('[', a.remarks, OCTETS) + 1, 3) 
in ('269', '287', '297', '299', '306', '308', '314', '339')ORDER BY 1
WITH UR FOR FETCH ONLY;

-- ----------------------------------------------
values('contrôle objets invalides'); 
-- ----------------------------------------------
SELECT 
substr(a.TABSCHEMA, 1, 20) as SCHEMA
,substr(a.TABNAME, 1, 60) as TABNAME
,a.TYPE 
,a.STATUS
,a.CREATE_TIME
,a.ALTER_TIME
,a.INVALIDATE_TIME
--,a.LASTUSED
,a.PARTITION_MODE
FROM SYSCAT.TABLES a
WHERE 1=1 
AND a.STATUS <> 'N' 
ORDER BY a.TABSCHEMA, a.TABNAME 
FOR FETCH ONLY;


-----------------------
-- vues inopératives dépendantes d'une table (pas récursif)
-----------------------
-- jeu test création vue inopérative  -- Début 
DROP TABLE TEST.TAB01;
CREATE TABLE TEST.TAB01 ( COL1 SMALLINT, COL2 CHAR(1))
IN DBA_TBS;
CREATE VIEW TEST.TAB01V1 AS SELECT COL1 FROM TEST.TAB01;

INSERT INTO TEST.TAB01 VALUES (1, 'A');
DROP TABLE TEST.TAB01;
-- jeu test création vue inopérative  -- Fin
SELECT * FROM TEST.TAB01; 
SELECT * FROM TEST.TAB01V1; 

--------------------------------
SELECT 
a.VIEWSCHEMA as B_VIEWSCHEMA,
b.VIEWSCHEMA as B_VIEWSCHEMA,
a.VIEWNAME,
a.BTYPE,
a.BSCHEMA,
a.BNAME, 
b.VALID
FROM SYSCAT.VIEWDEP a, SYSCAT.VIEWS b 
WHERE 1 = 1 
--and a.VIEWSCHEMA = b.VIEWSCHEMA
and a.VIEWNAME = b.VIEWNAME
--and a.BSCHEMA like 'MONTH%'
--and a.BNAME = 'CMWF_TIERS_STOCK_TIERS_CONSOLIDE'
and b.VALID <> 'Y'
order by a.VIEWSCHEMA, a.VIEWNAME, a.BTYPE, a.BSCHEMA, a.BNAME
FOR FETCH ONLY;

SELECT * FROM SYSCAT.VIEWS b
WHERE 1 = 1 
and b.VALID <> 'Y'
FOR FETCH ONLY; 






