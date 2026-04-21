
select count(*) from PRA1.COMPONENT_EVENT WITH UR;
select count(*) from ISC1.COMPONENT_EVENT WITH UR;
	 
SELECT * FROM SYSCAT.USEROPTIONS;

	
SET PASSTHRU UY01ISC1;
SELECT count(*) FROM syscat.systables;
SET PASSTHRU RESET;

-----------------------
-- §07_10 SYSCAT.SERVERS 
-----------------------
-- WRAPNAME		   	Name of the wrapper.
-- SERVERNAME		 	Uppercase name of the server.
-- SERVERTYPE	  	Type of server.
-- SERVERVERSION	Server version.
-- REMARKS	      User-provided comments
-----------------------
SELECT 
 WRAPNAME
,SERVERNAME
,SERVERTYPE
,SERVERVERSION	
,REMARKS
from SYSCAT.SERVERS  a
where 1 = 1
order by WRAPNAME, SERVERNAME 
FOR FETCH ONLY;

----
-- ALTER SERVER P4DDEV1 VERSION '9.5'


-------------------------------------------------------------
-- §07_11 SYSCAT.USEROPTIONS USER MAPPING
-- Contains user authorization information that you set when you create user mappings 
-- between the federated database and the data source servers.
-------------------------------------------------------------
-- AUTHID	Local authorization ID, in uppercase characters.
-- AUTHIDTYPE	 U = Grantee is an individual user
-- SERVERNAME		Name of the server on which the user is defined.
-- OPTION		 	Name of the user option.
-- SETTING
-- exemple:
-- AUTHID AUTHIDTYPE SERVERNAME OPTION          SETTING
--  ------ ---------- ---------- --------------- --------
--  PRA1   U          UY01PRA1   REMOTE_AUTHID   PRA1
--  PRA1   U          UY01PRA1   REMOTE_PASSWORD ********
-- correspond à 
-- CREATE USER MAPPING FOR PRA1
--    SERVER "UY01PRA1"
--    OPTIONS
--      (REMOTE_AUTHID  'PRA1'
--      ,REMOTE_PASSWORD  'fdfb00'
--      );	
-------------------------------------------------------------
SELECT * FROM SYSCAT.USEROPTIONS
ORDER BY AUTHID, SERVERNAME, OPTION  ;



-----------------------
SELECT
'DROP NICKNAME ' || trim(a.TABSCHEMA) || '.' || trim(a.TABNAME) || ';'
from SYSCAT.NICKNAMES a
where 1 = 1
order by TABSCHEMA,TABNAME 
FOR FETCH ONLY;


--------------------------------
-- test vue sur un nickname
--------------------------------
SELECT
*
from SYSCAT.NICKNAMES a
where 1 = 1
--order by TABSCHEMA,TABNAME
ORDER BY STATS_TIME DESC 
FOR FETCH ONLY;

--PPSSYS    PS_SG_SERV_EDI_F00
CREATE VIEW DBA.PS_SG_SERV_EDI_F00 AS SELECT * FROM PPSSYS.PS_SG_SERV_EDI_F00;


--------------------------------
-- vues qui portent sur un nickname
--------------------------------
SELECT 
a.VIEWSCHEMA,
a.VIEWNAME,
a.DEFINER,
a.BTYPE,
a.BSCHEMA,
a.BNAME,
a.TABAUTH
FROM SYSCAT.VIEWDEP a
WHERE 1 = 1 
and a.BTYPE = 'N'
-- and VIEWNAME = ' '
order by a.VIEWSCHEMA, a.VIEWNAME, a.BTYPE, a.BSCHEMA, a.BNAME
 FOR FETCH ONLY;

-------------------------------------------------------------
-- vues dépendantes de nicknames
-------------------------------------------------------------
-- tables dont on extrait les vues
with OBJLST ( TABSCHEMA, TABNAME ) as ( 
SELECT  
a.TABSCHEMA ,
a.TABNAME
FROM SYSCAT.TABLES a
WHERE 1=1 
and a.type = 'N'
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
-- §07_20 MAJ statistiques NICKNAME via SYSPROC.NNSTAT
-------------------------------------------------------------
-- CALL SYSPROC.NNSTAT(
--  SERVER           VARCHAR(128)
--  SCHEMA           VARCHAR(128)
--  NICKNAME         VARCHAR(128)
--  COLNAMES         CLOB(2M)
--  INDEXNAMES       CLOB(2M)
--  METHOD           SMALLINT
--  LOG_FILE_PATH    VARCHAR(1000)
--  OUT_TRACE        VARCHAR(2000)
--                   )
-------------------------------------------------------------
-- MAJ stat pour tous les nicknames portant sur le serveur distant
-- si rien trouvé dans fichier de log, vérifier droits d'écriture
CALL SYSPROC.NNSTAT('UY01PRA1',NULL,NULL,NULL,NULL,0,NULL,?);
CALL SYSPROC.NNSTAT('UY01ISC1',NULL,NULL,NULL,NULL,0,NULL,?);
-- db2 "CALL SYSPROC.NNSTAT('P4DDEV1',NULL,NULL,NULL,NULL,0,'/home/x108810/tmp/NNSTAT.log',?)"

-------------------------------------------------------------
-- §07_25 SYSPROC.FED_STATS : état des statistiques sur les nicknames / log de la procédure SYSPROC.NNSTAT 
-------------------------------------------------------------
select * from SYSPROC.FED_STATS
WHERE 1=1
WITH UR;

------------------------------------------------
-- GRANT CONTROL sur tous les nicknames
------------------------------------------------
-- GRANT CONTROL ON TABLE ISC1.WMDOCUMENT TO USER URDPU1Z1;
SELECT
'GRANT CONTROL ON TABLE ' 
|| trim(a.TABSCHEMA) || '.' || trim(a.TABNAME)
|| ' TO USER URDPU1Z1;'    
FROM SYSCAT.TABLES a
WHERE 1=1 
and a.type = 'N'
ORDER BY a.TABSCHEMA, a.TABNAME
; 

------------------------------------------------
-- GRANT SELECT sur tous les nicknames
------------------------------------------------
-- GRANT SELECT ON TABLE ISC1.WMDOCUMENT TO PUBLIC;
SELECT
'GRANT SELECT ON TABLE ' 
|| trim(a.TABSCHEMA) || '.' || trim(a.TABNAME)
|| ' TO PUBLIC;'    
FROM SYSCAT.TABLES a
WHERE 1=1 
and a.type = 'N'
ORDER BY a.TABSCHEMA, a.TABNAME
; 

 -- autoriser user instance à stat sur base distante 
DROP USER MAPPING FOR urdpu1z1 SERVER UY01ISC1; 	 
CREATE USER MAPPING FOR urdpu1z1
   SERVER "UY01ISC1"
   OPTIONS
     (REMOTE_AUTHID  'urdpu1z1'
     ,REMOTE_PASSWORD  'vica01vica02'
     );

DROP USER MAPPING FOR urdpu1z1 SERVER UY01PRA1; 	 
CREATE USER MAPPING FOR urdpu1z1
   SERVER "UY01PRA1"
   OPTIONS
     (REMOTE_AUTHID  'urdpu1z1'
     ,REMOTE_PASSWORD  'vica01vica02'
     );

 -- autoriser user instance à stat sur base distante 
DROP USER MAPPING FOR urdxq001 SERVER UY01ISC1; 	 
DROP USER MAPPING FOR urdxq001 SERVER UY01PRA1; 	 
CREATE USER MAPPING FOR urdxq001
   SERVER "UY01ISC1"
   OPTIONS
     (REMOTE_AUTHID  'urdxq001'
     ,REMOTE_PASSWORD  'vica01vica02'
     );

CREATE USER MAPPING FOR urdxq001
   SERVER "UY01PRA1"
   OPTIONS
     (REMOTE_AUTHID  'urdxq001'
     ,REMOTE_PASSWORD  'vica01vica02'
     );

--db2 connect to UY01ISC1 user urdxq001 using P234"dfzafgt
 -- autoriser user instance à stat sur base distante 
DROP USER MAPPING FOR u71e558 SERVER UY01ISC1; 	 
CREATE USER MAPPING FOR u71e558
   SERVER "UY01ISC1"
   OPTIONS
     (REMOTE_AUTHID  'u71e558'
     ,REMOTE_PASSWORD  'riccia01'
     );

DROP USER MAPPING FOR u71e558 SERVER UY01PRA1; 	 
CREATE USER MAPPING FOR u71e558
   SERVER "UY01PRA1"
   OPTIONS
     (REMOTE_AUTHID  'u71e558'
     ,REMOTE_PASSWORD  'riccia01'
     );

----------------------
-- Prex APICIL
DROP USER MAPPING FOR urdxx001 SERVER UY01ISC1; 	 
CREATE USER MAPPING FOR urdxx001
   SERVER "UY01ISC1"
   OPTIONS
     (REMOTE_AUTHID  'urdxx001'
     ,REMOTE_PASSWORD  '@LVEv28!:Wrh'
     );

DROP USER MAPPING FOR urdxx001 SERVER UY01PRA1; 	 
CREATE USER MAPPING FOR urdxx001
   SERVER "UY01PRA1"
   OPTIONS
     (REMOTE_AUTHID  'urdxx001'
     ,REMOTE_PASSWORD  '@LVEv28!:Wrh'
     );

------------------------------
-- création user maping instance Prod IRCEM
------------------------------
DROP USER MAPPING FOR urdpq001 SERVER UY01ISC1; 	 
CREATE USER MAPPING FOR urdpq001
   SERVER "UY01ISC1"
   OPTIONS
     (REMOTE_AUTHID  'urdpq001'
     ,REMOTE_PASSWORD  'vica01vica02'
     );

DROP USER MAPPING FOR urdpq001 SERVER UY01PRA1; 	 
CREATE USER MAPPING FOR urdpq001
   SERVER "UY01PRA1"
   OPTIONS
     (REMOTE_AUTHID  'urdpq001'
     ,REMOTE_PASSWORD  'vica01vica02'
     );

------------------------------
-- création user maping instance Prod IRCEM
------------------------------
DROP USER MAPPING FOR urdeu101 SERVER UY01ISC1; 	 
CREATE USER MAPPING FOR urdeu101
   SERVER "UY01ISC1"
   OPTIONS
     (REMOTE_AUTHID  'urdeu101'
     ,REMOTE_PASSWORD  '21ERpoplkrd'
     );

DROP USER MAPPING FOR urdeu101 SERVER UY01PRA1; 	 
CREATE USER MAPPING FOR urdeu101
   SERVER "UY01PRA1"
   OPTIONS
     (REMOTE_AUTHID  'urdeu101'
     ,REMOTE_PASSWORD  '21ERpoplkrd'
     );


------------------------------
-- création user maping instance Prod APICIL
------------------------------
DROP USER MAPPING FOR urdpx001 SERVER UY01ISC1; 	 
CREATE USER MAPPING FOR urdpx001
   SERVER "UY01ISC1"
   OPTIONS
     (REMOTE_AUTHID  'urdpx001'
     ,REMOTE_PASSWORD  'aOpDT_l}yemW'
     );

DROP USER MAPPING FOR urdpx001 SERVER UY01PRA1; 	 
CREATE USER MAPPING FOR urdpx001
   SERVER "UY01PRA1"
   OPTIONS
     (REMOTE_AUTHID  'urdpx001'
     ,REMOTE_PASSWORD  'aOpDT_l}yemW'
     );

 

select count(*) from PRA1.COMPONENT_EVENT WITH UR;
select count(*) from ISC1.COMPONENT_EVENT WITH UR;
	 



