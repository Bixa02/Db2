 
-- §110_10_20 SYSIBMADM.DB_HISTORY historique des reorg
-- (TIMESTAMP_FORMAT avec ce format >= 9.7)
SELECT 
--A.*
 START_TIME
,substr(A.TABSCHEMA,1,10) AS SCHEMA
,substr(A.TABNAME,1,20) AS TABNAME
,substr(A.COMMENT,1,20) AS COMMENT
--,substr(A.CMD_TEXT,1,100) AS CMD_TEXT
--,TIMESTAMPDIFF(4, CAST(TIMESTAMP_FORMAT(A.END_TIME,'YYYYMMDDHH24MISS') - TIMESTAMP_FORMAT(A.START_TIME,'YYYYMMDDHH24MISS') AS CHAR(22)))  AS DUREE_MIN
FROM SYSIBMADM.DB_HISTORY A
WHERE 1=1
AND OPERATION = 'G' --  reorG
--AND TABNAME = 'S_ACT_EMP'
ORDER BY START_TIME DESC
WITH UR FOR FETCH ONLY;  
 
-------------------------------------------------------
-- §110_20_10 SYSIBMADM.SNAPTAB_REORG historique des reorg et reorg en cours
-------------------------------------------------------
-- V 9.7
-- SNAPSHOT_TIMESTAMP	TIMESTAMP	snapshot_timestamp - Snapshot timestamp monitor element
-- TABNAME	VARCHAR (128)	table_name - Table name
-- TABSCHEMA	VARCHAR (128)	table_schema - Table schema name
-- PAGE_REORGS	BIGINT	page_reorgs - The number of page reorganizations executed for a table. 
-- REORG_PHASE	VARCHAR (16)	reorg_phase - Table reorganize phase . This interface returns a text identifier based on defines in sqlmon.h and is one of:
--  	BUILD
--  	DICT_SAMPLE
--  	INDEX_RECREATE
--  	REPLACE
--  	SORT
--  	SCAN
--  	DRAIN
--  	RELEASE
-- 	    or SORT+DICT_SAMPLE.
-- REORG_MAX_PHASE	INTEGER	reorg_max_phase - Maximum table reorganize phase
-- REORG_CURRENT_COUNTER BIGINT	reorg_current_counter - amount of reorganization that has been completed
-- REORG_MAX_COUNTER	BIGINT	reorg_max_counter - total amount of work to be done
-- REORG_TYPE	VARCHAR (128)	reorg_type - Table reorganize attributes . This interface returns a text identifier using a combination of the following identifiers separated by '+':
-- 	 Example 1: If a REORG TABLE TEST.EMPLOYEE was run, the following would be displayed:
-- 	 RECLAIM+OFFLINE+ALLOW_READ+DATAONLY
-- 	 +KEEPDICTIONARY  
-- REORG_STATUS	VARCHAR (10)	reorg_status - Table reorganize status . This interface returns a text identifier based on defines in sqlmon.h and is one of:
-- 	 COMPLETED
-- 	 PAUSED
-- 	 STARTED
-- 	 STOPPED
-- 	 TRUNCATE
-- REORG_COMPLETION	VARCHAR (10)	reorg_completion - Table reorganization completion flag . This interface returns a text identifier, based on defines in sqlmon.h and is one of:
-- 	 FAIL
-- 	 SUCCESS
-- REORG_START	TIMESTAMP	reorg_start - Table reorganize start time
-- REORG_END	TIMESTAMP	reorg_end - Table reorganize end time
-- REORG_PHASE_START	TIMESTAMP	reorg_phase_start - Table reorganize phase start time
-- REORG_INDEX_ID	BIGINT	reorg_index_id - Index used to reorganize the table
-- REORG_TBSPC_ID	BIGINT	reorg_tbspc_id - Table space where table is reorganized
-- DBPARTITIONNUM	SMALLINT	The database partition from which the data was retrieved for this row.
-- DATA_PARTITION_ID	INTEGER	data_partition_id - Data Partition identifier . For a non-partitioned table, this element will be NULL.
-- REORG_ROWSCOMPRESSED BIGINT	reorg_rows_compressed - Rows compressed
-- REORG_ROWSREJECTED	BIGINT	reorg_rows_rejected_for_compression - Rows rejected for compression
-- REORG_LONG_TBSPC_ID	BIGINT	reorg_long_tbspc_id - Table space where long objects are reorganized
-------------------------------------------------------
-- toutes colonnes + pct reorg
SELECT
 A.SNAPSHOT_TIMESTAMP
,A.TABNAME
,A.TABSCHEMA
,A.PAGE_REORGS
,A.REORG_PHASE
,A.REORG_MAX_PHASE
,A.REORG_CURRENT_COUNTER
,A.REORG_MAX_COUNTER
,A.REORG_TYPE
,A.REORG_STATUS
,A.REORG_COMPLETION
,A.REORG_START
,A.REORG_END
,A.REORG_PHASE_START
,A.REORG_INDEX_ID
,A.REORG_TBSPC_ID
,A.DBPARTITIONNUM
,A.DATA_PARTITION_ID
,A.REORG_ROWSCOMPRESSED
,A.REORG_ROWSREJECTED
,A.REORG_LONG_TBSPC_ID
from SYSIBMADM.SNAPTAB_REORG A
WHERE 1=1
AND TABNAME = 'S_ACT_EMP'
--AND A.REORG_STATUS <> 'COMPLETED'
ORDER BY A.TABNAME ,A.TABSCHEMA, A.DBPARTITIONNUM
; 

-- colonnes principales + pct reorg + estimation durée totale reorg en cours
SELECT
 A.SNAPSHOT_TIMESTAMP
,A.TABNAME
,A.TABSCHEMA
,A.PAGE_REORGS
,A.REORG_PHASE
,A.REORG_MAX_PHASE
,A.REORG_CURRENT_COUNTER
,A.REORG_MAX_COUNTER
,case when A.REORG_MAX_COUNTER > 0 then
   100 * A.REORG_CURRENT_COUNTER / A.REORG_MAX_COUNTER
   else 0 
end AS PCT_REORG
,A.REORG_TYPE
,A.REORG_STATUS
,A.REORG_COMPLETION
,A.REORG_START
,coalesce(A.REORG_END,current timestamp) as REORG_END
,TIMESTAMPDIFF(4, CAST(coalesce(A.REORG_END,A.SNAPSHOT_TIMESTAMP) - A.REORG_START AS CHAR(22)))  AS DUREE_MIN -- durée reorg en cours
,TIMESTAMPDIFF(4, CAST(coalesce(A.REORG_END,A.SNAPSHOT_TIMESTAMP) - A.REORG_START AS CHAR(22))) * A.REORG_MAX_COUNTER / A.REORG_CURRENT_COUNTER AS DUREE_MIN_EST -- estimation durée totale reorg en cours 
,A.REORG_END
,A.REORG_PHASE_START
from SYSIBMADM.SNAPTAB_REORG A
WHERE 1=1
AND A.REORG_STATUS <> 'COMPLETED'
ORDER BY A.TABNAME ,A.TABSCHEMA, A.DBPARTITIONNUM
; 

select
A.*
from SYSIBMADM.SNAPTAB_REORG A
order by dbpartitionnum;

select
substr(tabname, 1, 15) as tab_name,
substr(tabschema, 1, 15) as tab_schema,
reorg_phase,
substr(reorg_type, 1, 20) as reorg_type,
reorg_status,
reorg_completion,
dbpartitionnum
,A.REORG_START
,A.REORG_END

from SYSIBMADM.SNAPTAB_REORG A
order by dbpartitionnum;

-------------------------------------------------------
-- §110_20_11 SYSIBMADM.SNAPTAB_REORG génération reorg STOP sur tables en reorg PAUSE
-- CALL SYSPROC.ADMIN_CMD ('reorg table SIEBEL.S_FIELD_UPROP inplace stop');
-------------------------------------------------------
select 
'CALL SYSPROC.ADMIN_CMD (''reorg table ' 
concat rtrim(a.TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
concat ' inplace stop'');'
from SYSIBMADM.SNAPTAB_REORG A
WHERE 1=1
--AND REORG_PHASE IS NOT NULL 
AND A.REORG_STATUS = 'PAUSED' 
--AND REORG_COMPLETION = 'FAIL'
order by A.TABSCHEMA, A.TABNAME;

-------------------------------------------------------
-- §110_60_03 SYSIBMADM.ADMINTABINFO tables en reorg pending
-------------------------------------------------------
SELECT 
 A.TABSCHEMA
,A.TABNAME	
FROM SYSIBMADM.ADMINTABINFO A
WHERE 1=1
AND A.TABSCHEMA = 'CEDW'
AND A.REORG_PENDING = 'Y'
ORDER BY A.TABSCHEMA, A.TABNAME
WITH UR FOR FETCH ONLY;

-- liste schémas pour procédure SYSPROC.REORGCHK_TB_STATS
select
a.SCHEMANAME
from SYSCAT.SCHEMATA A
WHERE 1=1 
order by a.SCHEMANAME
FOR FETCH ONLY;



--------------------------------------------------------------
-- >>-REORGCHK_TB_STATS--(--scope--,--criteria--)-----------------><
-- scope 
--   'T' Table
--   'S' Schema
--  criteria
--  If scope has a value of 'T', specifies a fully qualified table name, or accepts one of the following values: ALL, USER, or SYSTEM. 
--  If scope has a value of 'S', specifies a schema name.
-- écrit le résultat dans une table session
-- pour une table
--CALL SYSPROC.REORGCHK_TB_STATS ( 'T', 'CMWSYS.CMWD_PRESTATION_PRESTATION');

--  pour un schéma
CALL SYSPROC.REORGCHK_TB_STATS ( 'S', 'PM0A');
--CALL SYSPROC.REORGCHK_TB_STATS ( 'S', 'SYSIBM');


-- faire GRANT USE OF TABLESPACE SYSTOOLSTMPSPACE TO ROLE CMWU
-- faire script avec type + schema en entree, fait tables puis index
-- procèdure REORGCHK_TB_STATS : Retrieve table statistics for reorganization evaluation
-- tables

CALL SYSPROC.REORGCHK_TB_STATS ( 'T', 'URDXX001.CONTROL_BIGBROTHER');
--CALL SYSPROC.REORGCHK_TB_STATS ( 'S', 'CMWSYS');
--CALL SYSPROC.REORGCHK_TB_STATS ( 'S', 'FQWSYS');
--CALL SYSPROC.REORGCHK_TB_STATS ( 'S', 'SYSIBM');
CALL SYSPROC.REORGCHK_TB_STATS ( 'S', 'URDXX001');
CALL SYSPROC.REORGCHK_TB_STATS ( 'T', 'ALL'); -- toutes les tables de tous les schémas

SELECT 
A.*
,A.TSIZE/(1024*1024) AS TSIZE_MO
,A.TSIZE/(1024*1024*1024) AS TSIZE_GO
--count(*)
FROM SESSION.TB_STATS A
WHERE 1=1
AND TABLE_SCHEMA = 'ENTRALIM' 
--AND TABLE_NAME = 'CONTRAT'
--AND REORG LIKE '%*%'
;

-- génération reorg à partir de la table session
-- reorg table ven6expl.orders index ven6expl.orders_idx1 use allow read access
select 'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30'');'
from SYSCAT.TABLES a
where 1 = 1
and type = 'T'
ORDER BY a.TABSCHEMA, a.TABNAME
for fetch only ;

-- reorg avec tbs temp en dur
select 'reorg table ' concat rtrim(a.TABLE_SCHEMA) concat '.' concat rtrim(a.TABLE_NAME) concat ' use tempsys16_00_END;'
FROM SESSION.TB_STATS A
WHERE a.REORG LIKE '%*%'
ORDER BY a.TABLE_SCHEMA, a.TABLE_NAME;

----------------------------------------
-- tables à réorganiser SYSPROC.REORGCHK_TB_STATS
-- reorg allow read acces sur tbs temp recherché en table
-- runstat sur les tables et leurs index 
----------------------------------------
--CALL SYSPROC.REORGCHK_TB_STATS ( 'S', 'USRXLS1');
CALL SYSPROC.REORGCHK_TB_STATS ( 'T', 'ALL'); -- toutes les tables de tous les schémas
select 
-- REORG
'CALL SYSPROC.ADMIN_CMD (''REORG TABLE ' concat rtrim(A0.TABLE_SCHEMA) concat '.' concat rtrim(A0.TABLE_NAME) 
concat ' ALLOW READ ACCESS USE ' concat max(C.TBSPACE) concat ''');'
concat chr(10) concat -- saut de ligne unix
-- RUNSTAT
'CALL SYSPROC.ADMIN_CMD (''runstats on table '
 concat rtrim(A0.TABLE_SCHEMA) concat '.' concat rtrim(A0.TABLE_NAME) 
concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 '');'
FROM SESSION.TB_STATS A0
INNER JOIN SYSCAT.TABLES A1 ON ( A0.TABLE_SCHEMA = A1.TABSCHEMA AND A0.TABLE_NAME = A1.TABNAME)
INNER JOIN SYSCAT.TABLESPACES B ON ( A1.TBSPACE = B.TBSPACE) -- tbs table
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE) -- tbs temporaire même pagsize
WHERE 1=1 
and A0.REORG LIKE '%*%'
and A1.TYPE = 'T'
and C.DATATYPE = 'T'

GROUP BY A0.TABLE_SCHEMA, A0.TABLE_NAME
ORDER BY A0.TABLE_SCHEMA, A0.TABLE_NAME;

-- => résultat
 CALL SYSPROC.ADMIN_CMD ('REORG TABLE SYSTOOLS.HMON_ATM_INFO ALLOW READ ACCESS USE TEMPSPACE1');  CALL SYSPROC.ADMIN_CMD ('runstats on table SYSTOOLS.HMON_ATM_INFO with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 ');

-- runstat sur les tables réorganisées
-- ex: runstats on table USRXU02A.VALEUR_PARAMETRE_KSL with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30
select 'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(A0.TABLE_SCHEMA) concat '.' concat rtrim(A0.TABLE_NAME) 
concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 '');'
FROM SESSION.TB_STATS A0
WHERE A0.REORG LIKE '%*%'
ORDER BY A0.TABLE_SCHEMA, A0.TABLE_NAME;

 
SELECT
A.TABSCHEMA, A.TABNAME, max(C.TBSPACE) AS TEMP_TBSPACE
from SYSCAT.TABLES a
INNER JOIN SYSCAT.TABLESPACES B ON ( A.TBSPACE = B.TBSPACE)
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE)
where 1 = 1
and A.TYPE = 'T'
and C.DATATYPE = 'T'
AND TABNAME = 'TBWEBJMS'
GROUP BY a.TABSCHEMA, a.TABNAME
ORDER BY a.TABSCHEMA, a.TABNAME
for fetch only ;


----------------------------------------
-- tables à réorganiser SYSPROC.REORGCHK_TB_STATS
-- reorg allow read acces sur tbs temp recherché en table 
-- reorg sur l'index supportant la PK s'il existe
-- runstat sur les tables et leurs index 
----------------------------------------
--CALL SYSPROC.REORGCHK_TB_STATS ( 'S', 'USRXLS1');
CALL SYSPROC.REORGCHK_TB_STATS ( 'T', 'ALL'); -- toutes les tables de tous les schémas
select 
-- REORG
'CALL SYSPROC.ADMIN_CMD (''REORG TABLE ' concat rtrim(A0.TABLE_SCHEMA) concat '.' concat rtrim(A0.TABLE_NAME) 
-- insertion reorg sur PK / début
concat 
CASE WHEN I.INDNAME IS NOT NULL
THEN ' INDEX ' concat rtrim(I.INDSCHEMA) concat '.' concat rtrim(I.INDNAME)
ELSE ''
END 
-- insertion reorg sur PK / fin
concat ' ALLOW READ ACCESS USE ' concat max(C.TBSPACE) concat ''');'
concat chr(10) concat -- saut de ligne unix
-- RUNSTAT
'CALL SYSPROC.ADMIN_CMD (''runstats on table '
 concat rtrim(A0.TABLE_SCHEMA) concat '.' concat rtrim(A0.TABLE_NAME) 
concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 '');'
FROM SESSION.TB_STATS A0
INNER JOIN SYSCAT.TABLES A1 ON ( A0.TABLE_SCHEMA = A1.TABSCHEMA AND A0.TABLE_NAME = A1.TABNAME)
INNER JOIN SYSCAT.TABLESPACES B ON ( A1.TBSPACE = B.TBSPACE) -- tbs table
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE) -- tbs temporaire même pagsize
LEFT OUTER JOIN SYSCAT.INDEXES I ON (A0.TABLE_SCHEMA = I.TABSCHEMA AND A0.TABLE_NAME = I.TABNAME AND I.UNIQUERULE = 'P')
WHERE 1=1 
--and A0.REORG LIKE '%*%'
and A1.TYPE = 'T'
and C.DATATYPE = 'T'
GROUP BY I.INDSCHEMA, I.INDNAME,A0.TABLE_SCHEMA, A0.TABLE_NAME
ORDER BY A0.TABLE_SCHEMA, A0.TABLE_NAME;

 CALL SYSPROC.ADMIN_CMD ('REORG TABLE UPRC.GENT_AD_CGES INDEX UPRC.P_GENP_AD_CGES ALLOW READ ACCESS USE TEMPSPACE1');  CALL SYSPROC.ADMIN_CMD ('runstats on table UPRC.GENT_AD_CGES with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 ');


----------------------------------------
-- index à réorganiser SYSPROC.REORGCHK_IX_STATS
-- reorg sur tous les index de chaque table dont un index est à réorganiser
-- runstat sur chaque table et ses index 
----------------------------------------
CALL SYSPROC.REORGCHK_IX_STATS ( 'T', 'ALL');
SELECT count(*)
FROM SESSION.IX_STATS A
WHERE REORG LIKE '%*%';

select 'CALL SYSPROC.ADMIN_CMD (''reorg indexes all for table ' concat rtrim(A0.TABLE_SCHEMA) concat '.' concat rtrim(A0.TABLE_NAME) 
concat ' ALLOW WRITE ACCESS'');'
concat chr(10) concat -- saut de ligne unix
'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(A0.TABLE_SCHEMA) concat '.' concat rtrim(A0.TABLE_NAME) 
concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 '');'

FROM SESSION.IX_STATS A0
WHERE A0.REORG LIKE '%*%'
GROUP BY A0.TABLE_SCHEMA, A0.TABLE_NAME
ORDER BY A0.TABLE_SCHEMA, A0.TABLE_NAME;


---------------
--reorg indexes all for table homer.employee allow write access cleanup only 
-- ko reorg index USRXU02A.PK_ACTIONS_GROUPE  allow write access
-- ko reorg index USRXU02A.PK_ACTIONS_GROUPE for table USRXU02A.ACTIONS_GROUPE allow write access
--  ACTIONS_GROUPE          USRXU02A     PK_ACTIONS_GROUPE    
---------------

-- SYSCAT.TABLES * SYSCAT.TABLESPACES recherche tbs temp associé au tbs d'une table pour reorg
SELECT
A.TABSCHEMA, A.TABNAME, B.TBSPACE,
B.PAGESIZE, C.TBSPACE AS TEMP_TBSPACE
from SYSCAT.TABLES a
INNER JOIN SYSCAT.TABLESPACES B ON ( A.TBSPACE = B.TBSPACE)
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE)
where 1 = 1
and A.TYPE = 'T'
and C.DATATYPE = 'T'
ORDER BY a.TABSCHEMA, a.TABNAME
for fetch only ;

SELECT
A.TABSCHEMA, A.TABNAME, max(C.TBSPACE) AS TEMP_TBSPACE
from SYSCAT.TABLES a
INNER JOIN SYSCAT.TABLESPACES B ON ( A.TBSPACE = B.TBSPACE)
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE)
where 1 = 1
and A.TYPE = 'T'
and C.DATATYPE = 'T'
GROUP BY a.TABSCHEMA, a.TABNAME
ORDER BY a.TABSCHEMA, a.TABNAME
for fetch only ;


SELECT *
from SYSCAT.TABLESPACES
where 1 = 1
AND TBSPACE = 'TEMPSPACE1';


----------------------------------------
-- réorganisation de toute les tables et index d'une base
-- reorg allow read acces sur tbs temp recherché en table
-- runstat sur les tables et leurs index 
----------------------------------------
select 
-- REORG
'CALL SYSPROC.ADMIN_CMD (''REORG TABLE ' concat rtrim(A1.TABSCHEMA) concat '.' concat rtrim(A1.TABNAME) 
-- insertion reorg sur PK
concat 
CASE WHEN A1.TABNAME like '%A%'
THEN ' CCC ' --  à corriger
ELSE ''
END 
concat ' ALLOW READ ACCESS USE ' concat max(C.TBSPACE) concat ''');'
concat chr(10) concat -- saut de ligne unix
-- RUNSTAT
'CALL SYSPROC.ADMIN_CMD (''runstats on table '
 concat rtrim(A1.TABSCHEMA) concat '.' concat rtrim(A1.TABNAME) 
concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 '');'
FROM 
SYSCAT.TABLES A1 
INNER JOIN SYSCAT.TABLESPACES B ON ( A1.TBSPACE = B.TBSPACE) -- tbs table
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE) -- tbs temporaire même pagsize
WHERE 1=1 
and A1.TYPE = 'T'
and C.DATATYPE = 'T' --temporaire 
GROUP BY A1.TABSCHEMA, A1.TABNAME
ORDER BY A1.TABSCHEMA, A1.TABNAME;

--------------------------------------------------------------------------------------------------------------
-- v1.1 nouvelle version reorg table et index
-- note: en 9.7 on ne peut pas réorganiser un index seul
-- on réorganise les tables et tous ces index pour les tables qui suivent ces conditions
--  tables à réorganiser dans REORGCHK_TB_STATS: F1, F2, F3
--  ou un au moins des index est à réorganiser:
--  F4 et index support de la PK, ou F5 F6 F7 F8
-- reorg allow read acces sur tbs temporaire de même taille de page que la table
-- puis runstats sur les tables réorganisées
--------------------------------------------------------------------------------------------------------------
CALL SYSPROC.REORGCHK_TB_STATS ( 'T', 'ALL'); -- toutes les tables de tous les schémas
CALL SYSPROC.REORGCHK_IX_STATS ( 'T', 'ALL'); -- tous les index de tous les schémas
WITH 
-- tables à réorganiser
TAB ( TABSCHEMA, TABNAME ) as ( 
SELECT TABLE_SCHEMA, TABLE_NAME
FROM SESSION.TB_STATS A
WHERE 1=1 
AND A.REORG LIKE '%*%'
-- tables dont un index est à réorganiser
UNION 
SELECT DISTINCT TABLE_SCHEMA, TABLE_NAME
FROM SESSION.IX_STATS A
JOIN SYSCAT.INDEXES B ON 
(A.INDEX_SCHEMA = B.INDSCHEMA AND A.INDEX_NAME = B.INDNAME AND
 A.TABLE_SCHEMA = B.TABSCHEMA AND A.TABLE_NAME = B.TABNAME )
WHERE 1=1 
AND (      SUBSTR(A.REORG,2,4) LIKE '%*%' -- F5 F6 F7 F8
      OR ( SUBSTR(A.REORG,1,1) = '*' AND B.UNIQUERULE = 'P') -- F4 et index support de la PK
    )   
)
SELECT 
-- REORG
'CALL SYSPROC.ADMIN_CMD (''REORG TABLE ' concat rtrim(TAB.TABSCHEMA) concat '.' concat rtrim(TAB.TABNAME) 
concat ' ALLOW READ ACCESS USE ' concat max(C.TBSPACE) concat ''');'
concat chr(10) concat -- saut de ligne unix
-- RUNSTAT
'CALL SYSPROC.ADMIN_CMD (''runstats on table '
concat rtrim(TAB.TABSCHEMA) concat '.' concat rtrim(TAB.TABNAME) 
concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 '');'
FROM TAB
INNER JOIN SYSCAT.TABLES A1 ON ( TAB.TABSCHEMA = A1.TABSCHEMA AND TAB.TABNAME = A1.TABNAME)
INNER JOIN SYSCAT.TABLESPACES B ON ( A1.TBSPACE = B.TBSPACE) -- tbs de la table
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE) -- tbs temporaire même pagsize que table
WHERE 1=1 
and A1.TYPE = 'T' -- Table (untyped)
and C.DATATYPE = 'T' -- T = System temporary tables only
GROUP BY TAB.TABSCHEMA, TAB.TABNAME
ORDER BY TAB.TABSCHEMA, TAB.TABNAME
WITH UR;

--------------------------------------------------------------------------------------------------------------
-- test ONLINE / OFFLINE paramètré depuis code v4
--------------------------------------------------------------------------------------------------------------
CALL SYSPROC.REORGCHK_TB_STATS ( 'T', 'ALL'); -- toutes les tables de tous les schémas

WITH CTE1 (DISPO)
--AS (VALUES('ONLINE'))
AS (VALUES('OFFLINE'))
SELECT
------------- REORG de la table
'CALL SYSPROC.ADMIN_CMD (''REORG TABLE ' concat rtrim(A0.TABLE_SCHEMA) concat '.' concat rtrim(A0.TABLE_NAME) 
-- insertion reorg sur PK / début
concat 
CASE WHEN I.INDNAME IS NOT NULL
THEN ' INDEX ' concat rtrim(I.INDSCHEMA) concat '.' concat rtrim(I.INDNAME)
ELSE ''
END 
-- insertion reorg sur PK / fin
-- insertion clause ONLINE / début
concat
CASE WHEN CTE1.DISPO = 'ONLINE'
THEN  ' ALLOW READ ACCESS'
ELSE ''
END 
-- insertion clause ONLINE / fin
concat ' USE ' concat max(C.TBSPACE) concat ''');'
------------- REORG des index de la table
concat chr(10) concat -- saut de ligne unix
'CALL SYSPROC.ADMIN_CMD (''REORG INDEXES ALL FOR TABLE ' concat rtrim(A0.TABLE_SCHEMA) concat '.' concat rtrim(A0.TABLE_NAME) 
-- insertion clause ONLINE / début
concat
CASE WHEN CTE1.DISPO = 'ONLINE'
THEN  ' ALLOW READ ACCESS'
ELSE ''
END 
-- insertion clause ONLINE / fin
concat ''');'
------------- RUNSTATS de la table et des index
concat chr(10) concat -- saut de ligne unix
'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(A0.TABLE_SCHEMA) concat '.' concat rtrim(A0.TABLE_NAME) 
concat ' with distribution and detailed indexes all'
-- insertion clause ONLINE / début
concat
CASE WHEN CTE1.DISPO = 'ONLINE'
THEN   ' ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30'
ELSE ''
END 
-- insertion clause ONLINE / fin
concat ''');'
FROM 
CTE1
INNER JOIN SESSION.TB_STATS A0 ON (1=1)
INNER JOIN SYSCAT.TABLES A1 ON ( A0.TABLE_SCHEMA = A1.TABSCHEMA AND A0.TABLE_NAME = A1.TABNAME)
INNER JOIN SYSCAT.TABLESPACES B ON ( A1.TBSPACE = B.TBSPACE) -- tbs table
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE) -- tbs temporaire systeme
LEFT OUTER JOIN SYSCAT.INDEXES I -- recherche index support de la PK  
ON (A0.TABLE_SCHEMA = I.TABSCHEMA AND A0.TABLE_NAME = I.TABNAME AND I.UNIQUERULE = 'P')
WHERE 1=1 
--and A0.REORG LIKE '%*%'
and A1.TYPE = 'T' -- table
and C.DATATYPE = 'T' -- System temporary tables only
GROUP BY I.INDSCHEMA, I.INDNAME, A0.TABLE_SCHEMA, A0.TABLE_NAME, CTE1.DISPO
ORDER BY A0.TABLE_SCHEMA, A0.TABLE_NAME
FOR FETCH ONLY
;




WITH CTE1 (DISPO)
AS (VALUES('ONLINE'))
--AS (VALUES('OFFLINE'))
SELECT                                                          
'RUNSTATS ON TABLE ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME)
concat ' WITH DISTRIBUTION AND DETAILED INDEXES ALL'
-- insertion clause ONLINE 1
concat
CASE WHEN CTE1.DISPO = 'ONLINE'
  THEN ' ALLOW WRITE ACCESS'
  ELSE ''
END 
-- insertion clause sample
concat
CASE 
 when a.card >= 1E7  -- 10 %                                 
 then
     ' TABLESAMPLE BERNOULLI (10)'
 when a.card >= 1E6 and a.card < 1E7   -- 30 %
 then
     ' TABLESAMPLE BERNOULLI (30)'
 else -- 100 %
     ''
END
-- insertion clause ONLINE 2
concat
CASE WHEN CTE1.DISPO = 'ONLINE'
  THEN ' UTIL_IMPACT_PRIORITY 30'
  ELSE ''
END 
concat ';'  
FROM 
CTE1
INNER JOIN SYSCAT.TABLES A ON (1=1)
where 
A.type = 'T'
AND ( 
    A.STATS_TIME IS NULL 
 OR A.STATS_TIME < current timestamp - 10 days
  )
ORDER BY A.TABSCHEMA, A.TABNAME
for fetch only
;


----------------------------------------
-- tables à partir d'une CTE en entrée
-- 1) reorg sur la table: sur la PK si elle existe, allow read acces, sur tbs temp de même taille de page que la table
-- 2) reorg sur les index de la table, si la table à des index
-- 3) runstat sur les tables et leurs index
----------------------------------------
-- CTE1 tables avec reorg recommandée par REORGCHK_TB_STATS 
CALL SYSPROC.REORGCHK_TB_STATS ( 'T', 'ALL'); -- toutes les tables de tous les schémas
--CALL SYSPROC.REORGCHK_TB_STATS ( 'T', 'EDWMX2'); -- toutes les tables d'un schéma

SELECT 
* 
--TABLE_SCHEMA, TABLE_NAME
FROM SESSION.TB_STATS
WHERE 1=1 
--and REORG LIKE '%*%'
and table_name in ('R_CUS_SAL','R_CUS_SAL_HIE')
order by TABLE_SCHEMA, TABLE_NAME
;

WITH CTE1 (TABSCHEMA, TABNAME)
AS ( SELECT TABLE_SCHEMA, TABLE_NAME
FROM SESSION.TB_STATS
WHERE 1=1 
and REORG LIKE '%*%'
)
;

-- CTE1 tables en reorg pending
WITH CTE1 (TABSCHEMA, TABNAME)
AS ( SELECT 
 A.TABSCHEMA
,A.TABNAME	
FROM SYSIBMADM.ADMINTABINFO A
WHERE 1= 1
AND A.REORG_PENDING = 'Y'
)
;

-- CTE1 tables pour test
WITH CTE1 (TABSCHEMA, TABNAME)
AS ( SELECT 
 A.TABSCHEMA
,A.TABNAME	
FROM SYSCAT.TABLES A
WHERE 1= 1
AND A.TYPE = 'T'
AND A.TABSCHEMA = 'DMADMIN'
)
;

-----------------------------------------------
-- CTE1 tables pour test
WITH CTE1 (TABSCHEMA, TABNAME)
AS ( SELECT 
 A.TABSCHEMA
,A.TABNAME	
FROM SYSCAT.TABLES A
WHERE 1=1
AND A.TYPE = 'T'
AND A.TABSCHEMA = 'DMADMIN'
AND TABNAME IN ('DMI_PACKAGE_S', 'DMI_PACKAGE_R')
)
select 
--I2.TABSCHEMA,
-- REORG TABLE
'CALL SYSPROC.ADMIN_CMD (''REORG TABLE ' concat rtrim(CTE1.TABSCHEMA) concat '.' concat rtrim(CTE1.TABNAME) 
-- insertion reorg sur PK / début
concat 
CASE WHEN I1.INDNAME IS NOT NULL
  THEN ' INDEX ' concat rtrim(I1.INDSCHEMA) concat '.' concat rtrim(I1.INDNAME)
  ELSE ''
END 
-- insertion reorg sur PK / fin
concat ' ALLOW READ ACCESS USE ' concat max(C.TBSPACE) concat ''');'
-- REORG INDEX
concat
CASE WHEN I2.TABSCHEMA IS NOT NULL
  THEN  chr(10) concat -- saut de ligne unix
  'CALL SYSPROC.ADMIN_CMD (''REORG INDEXES ALL FOR TABLE ' 
  concat rtrim(CTE1.TABSCHEMA) concat '.' concat rtrim(CTE1.TABNAME) 
  concat ' ALLOW WRITE ACCESS'');'
  ELSE ''
END 
-- RUNSTAT
concat chr(10) concat -- saut de ligne unix
'CALL SYSPROC.ADMIN_CMD (''RUNSTATS ON TABLE '
 concat rtrim(CTE1.TABSCHEMA) concat '.' concat rtrim(CTE1.TABNAME) 
concat ' WITH DISTRIBUTION AND DETAILED INDEXES ALL ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 '');'
FROM CTE1
INNER JOIN SYSCAT.TABLES A1 ON ( CTE1.TABSCHEMA = A1.TABSCHEMA AND CTE1.TABNAME = A1.TABNAME)
INNER JOIN SYSCAT.TABLESPACES B ON ( A1.TBSPACE = B.TBSPACE) -- tbs table
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE) -- tbs temporaire même pagsize
LEFT OUTER JOIN SYSCAT.INDEXES I1 ON (CTE1.TABSCHEMA = I1.TABSCHEMA AND CTE1.TABNAME = I1.TABNAME AND I1.UNIQUERULE = 'P') -- recherche si index PK
LEFT OUTER JOIN SYSCAT.INDEXES I2 ON (CTE1.TABSCHEMA = I2.TABSCHEMA AND CTE1.TABNAME = I2.TABNAME AND I2.IID = 1) -- recherche si au moins un index
WHERE 1=1 
and A1.TYPE = 'T'
and C.DATATYPE = 'T'
GROUP BY CTE1.TABSCHEMA, CTE1.TABNAME, I1.INDSCHEMA, I1.INDNAME, I2.TABSCHEMA
ORDER BY CTE1.TABSCHEMA, CTE1.TABNAME
FOR FETCH ONLY;



--------  test reorg index -------------------------------
CALL SYSPROC.REORGCHK_IX_STATS ( 'T', 'ALL'); -- toutes les tables de tous les schémas


--  ou un au moins des index est à réorganiser:
--  F4 et index support de la PK, ou F5 F6 F7 F8
WITH CTE2 (TABLE_SCHEMA, TABLE_NAME)
AS (
  SELECT DISTINCT 
  TABLE_SCHEMA, TABLE_NAME
  FROM SESSION.IX_STATS A0
  JOIN SYSCAT.INDEXES I1 ON
    (A0.INDEX_SCHEMA = I1.INDSCHEMA AND A0.INDEX_NAME = I1.INDNAME AND
     A0.TABLE_SCHEMA = I1.TABSCHEMA AND A0.TABLE_NAME = I1.TABNAME )
     AND (      SUBSTR(A0.REORG,2,4) LIKE '%*%' -- F5 F6 F7 F8
           OR ( SUBSTR(A0.REORG,1,1) = '*' AND I1.UNIQUERULE = 'P') -- F4 et index support de la PK
    )   
)
SELECT * FROM CTE2
;


CALL SYSPROC.REORGCHK_IX_STATS ( 'T', 'ALL'); -- toutes les tables de tous les schémas

WITH CTE1 (DISPO)
AS (VALUES('OFFLINE'))
--AS (VALUES('${DISPO}'))
,
CTE2 (TABLE_SCHEMA, TABLE_NAME)
AS (
  SELECT DISTINCT 
  TABLE_SCHEMA, TABLE_NAME
  FROM SESSION.IX_STATS A0
  JOIN SYSCAT.INDEXES I1 ON
    (A0.INDEX_SCHEMA = I1.INDSCHEMA AND A0.INDEX_NAME = I1.INDNAME AND
     A0.TABLE_SCHEMA = I1.TABSCHEMA AND A0.TABLE_NAME = I1.TABNAME )
     AND (      SUBSTR(A0.REORG,2,4) LIKE '%*%' -- F5 F6 F7 F8
           OR ( SUBSTR(A0.REORG,1,1) = '*' AND I1.UNIQUERULE = 'P') -- F4 et index support de la PK
    )   
)
SELECT
------------- REORG des index de la table
'CALL SYSPROC.ADMIN_CMD (''REORG INDEXES ALL FOR TABLE ' concat rtrim(CTE2.TABLE_SCHEMA) concat '.' concat rtrim(CTE2.TABLE_NAME) 
-- insertion clause ONLINE / début
concat
CASE WHEN CTE1.DISPO = 'ONLINE'
  THEN  ' ALLOW READ ACCESS'
  ELSE ''
END
concat ''');'
------------- RUNSTATS de la table et des index
concat chr(10) concat -- saut de ligne unix
'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(CTE2.TABLE_SCHEMA) concat '.' concat rtrim(CTE2.TABLE_NAME) 
concat ' with distribution and detailed indexes all'
-- insertion clause ONLINE 1
concat
CASE WHEN CTE1.DISPO = 'ONLINE'
  THEN ' ALLOW WRITE ACCESS'
  ELSE ''
END 
-- insertion clause sample
concat
CASE 
 when A1.CARD >= 1E7  -- 10 %                                 
 then
     ' TABLESAMPLE BERNOULLI (10)'
 when A1.CARD >= 1E6 and A1.CARD < 1E7   -- 30 %
 then
     ' TABLESAMPLE BERNOULLI (30)'
 else -- 100 %
     ''
END
-- insertion clause ONLINE 2
concat
CASE WHEN CTE1.DISPO = 'ONLINE'
  THEN ' UTIL_IMPACT_PRIORITY 30'
  ELSE ''
END 
concat ''');'
FROM 
CTE1
INNER JOIN CTE2 ON (1=1)
INNER JOIN SYSCAT.TABLES A1 ON ( CTE2.TABLE_SCHEMA = A1.TABSCHEMA AND CTE2.TABLE_NAME = A1.TABNAME)
INNER JOIN SYSCAT.TABLESPACES B ON ( A1.TBSPACE = B.TBSPACE) -- tbs table
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE) -- tbs temporaire systeme
WHERE 1=1 
and A1.TYPE = 'T' -- table
and C.DATATYPE = 'T' -- System temporary tables only
GROUP BY CTE2.TABLE_SCHEMA, CTE2.TABLE_NAME, CTE1.DISPO, A1.CARD
ORDER BY CTE2.TABLE_SCHEMA, CTE2.TABLE_NAME
FOR FETCH ONLY
;

--------------------------------------------------------------------------
-- §01_60 9.7 SYSCAT.TABLES * SYSIBMADM.DB_HISTORY recherche de load ou reorg non suivi de runstat
--        en ne gardant que la dernière opération postérieure aux stats
--------------------------------------------------------------------------                
SELECT  
 a.TABSCHEMA 
,a.TABNAME
,B.OPERATION
,a.STATS_TIME
,substr(a.STATS_TIME,1,4) || substr(a.STATS_TIME,6,2)  || substr(a.STATS_TIME,9,2)  || substr(a.STATS_TIME,12,2) || substr(a.STATS_TIME,15,2)  || substr(a.STATS_TIME,18,2) AS STATS_TIME_C14 
,B.START_TIME
,B.END_TIME
,a.LASTUSED -- 9.7
,a.CARD
FROM SYSCAT.TABLES a
INNER JOIN SYSIBMADM.DB_HISTORY B ON 
A.TABSCHEMA = B.TABSCHEMA
AND A.TABNAME =  B.TABNAME 
WHERE 1=1 
and a.type = 'T'
AND B.OPERATION in ('L', 'G') --  'L' Load 'G' Reorganize table
--AND a.TABSCHEMA in ('MONTH07', 'MONTH08') 
--AND a.TABNAME like  '%PNB%'
-- fin load/reorg > stat
AND B.END_TIME > substr(a.STATS_TIME,1,4) || substr(a.STATS_TIME,6,2)  || substr(a.STATS_TIME,9,2)  || substr(a.STATS_TIME,12,2) || substr(a.STATS_TIME,15,2)  || substr(a.STATS_TIME,18,2)
--        en ne gardant que la dernière opération postérieure aux stats
AND B.END_TIME = ( SELECT max(C.END_TIME)
  FROM SYSIBMADM.DB_HISTORY C
  WHERE
    B.TABSCHEMA = C.TABSCHEMA
   AND B.TABNAME = C.TABNAME
   AND B.OPERATION = C.OPERATION)
ORDER BY  
a.TABSCHEMA, a.TABNAME
FOR FETCH ONLY;

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-------------------------------------------------------
-- §04_30_03 SYSIBMADM.ADMINTABINFO * SYSCAT.TABLES calcul volume taille objets table index LOB, format LARGE / table size
-------------------------------------------------------
SELECT 
 A.TABSCHEMA
,A.TABNAME	
,B.CARD
,A.TABTYPE
,A.DBPARTITIONNUM
,A.DATA_PARTITION_ID
--,A.DATA_OBJECT_L_SIZE
--,A.DATA_OBJECT_P_SIZE
,A.DATA_OBJECT_P_SIZE / (1024) AS DATA_OBJECT_P_SIZE_MO
--,A.DATA_OBJECT_P_SIZE / (1024 * 1024) AS DATA_OBJECT_P_SIZE_GO
--,A.INDEX_OBJECT_L_SIZE
--,A.INDEX_OBJECT_P_SIZE
,A.INDEX_OBJECT_P_SIZE / (1024) AS INDEX_OBJECT_P_SIZE_MO
--,A.INDEX_OBJECT_P_SIZE / (1024 * 1024) AS INDEX_OBJECT_P_SIZE_GO
,(A.DATA_OBJECT_P_SIZE + A.INDEX_OBJECT_P_SIZE + A.LONG_OBJECT_P_SIZE + A.XML_OBJECT_P_SIZE)/ (1024) AS TOTAL_SIZE_MO
--,A.LONG_OBJECT_L_SIZE	
--,A.LONG_OBJECT_P_SIZE	
--,A.LOB_OBJECT_L_SIZE	
--,A.LOB_OBJECT_P_SIZE	
--,A.XML_OBJECT_L_SIZE	
--,A.XML_OBJECT_P_SIZE	
--,A.LARGE_RIDS	
--,A.LARGE_SLOTS
FROM SYSIBMADM.ADMINTABINFO A
INNER JOIN SYSCAT.TABLES B ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME)
WHERE 1= 1
AND A.TABSCHEMA = 'CEDM'
--AND TABNAME LIKE 'CMWD_ACTEUR%'
--AND A.TABNAME IN ('R_CUS_SAL')
AND A.TABNAME IN (
'R_TGK_ALT_CUS_ELM_NOD_LNK'
,'R_TGK_ALT_CUS_NOD_HIE'
,'R_TGK_ALT_ITN_ORD_ELM_NOD_LNK'
,'R_TGK_ALT_ITN_ORD_NOD_HIE'
,'R_TGK_ALT_PDT_ELM_NOD_LNK'
,'R_TGK_ALT_PDT_NOD_HIE'
)
ORDER BY 
A.TABSCHEMA, A.TABNAME, A.DBPARTITIONNUM, A.DATA_PARTITION_ID
--A.DATA_OBJECT_P_SIZE desc
FOR FETCH ONLY WITH UR;  



 