
-- faire db2look avant et après opération et comparer.
-- db2look -d netdb -e -l -o db2look_NETDB_01.ddl
-- db2look -d netdb -e -l -o db2look_NETDB_02.ddl
-- diff db2look_NETDB_01.ddl db2look_NETDB_02.ddl | tee db2look_NETDB_diff.txt
-- verifier arret application
-- db2 list application | grep NETDB11

-------------------------------------------------------
-- §110_60_03 SYSIBMADM.ADMINTABINFO tables en reorg pending
-------------------------------------------------------
SELECT 
 A.TABSCHEMA
,A.TABNAME	
FROM SYSIBMADM.ADMINTABINFO A
WHERE 1=1
AND A.REORG_PENDING = 'Y'
ORDER BY A.TABSCHEMA, A.TABNAME
WITH UR FOR FETCH ONLY; 

-------------------------------------------------------
-- §250_21 9.7 objets invalides SYSCAT.INVALIDOBJECTS
-------------------------------------------------------
SELECT count(*) FROM SYSCAT.INVALIDOBJECTS; 

SELECT 
*
FROM SYSCAT.INVALIDOBJECTS
ORDER BY INVALIDATE_TIME DESC
WITH UR FOR FETCH ONLY;


-- Revalidate everything in the current database.
CALL SYSPROC.ADMIN_REVALIDATE_DB_OBJECTS();
-- Revalidate a specific view object.
--CALL SYSPROC.ADMIN_REVALIDATE_DB_OBJECTS('view', 'DBA', 'TAB01V1');

CALL SYSPROC.SYSINSTALLOBJECTS('EXPLAIN', 'D', CAST (NULL AS VARCHAR(128)), 'EKUPERBE');


----------------------------------------
-- §500_40_20 GENERATION REORG tables qui on eu un alter pas de reorg 
-- reorg allow read acces sur tbs temp recherché en table
-- runstat sur les tables et leurs index 
-- version avec datapartition
----------------------------------------
WITH A1 (TABSCHEMA, TABNAME, TBSPACEID, CARD) 
AS (
SELECT A.TABSCHEMA, A.TABNAME, X.TBSPACEID, A.CARD 
FROM SYSCAT.TABLES A
INNER JOIN SYSCAT.DATAPARTITIONS X 
ON (X.TABSCHEMA = A.TABSCHEMA AND X.TABNAME = A.TABNAME AND X.SEQNO = 0)
WHERE  
A.ALTER_TIME > current timestamp - 1 day
and A.TYPE = 'T'
)
select 
-- REORG
'CALL SYSPROC.ADMIN_CMD (''REORG TABLE ' concat rtrim(A1.TABSCHEMA) concat '.' concat rtrim(A1.TABNAME) 
--concat ' ALLOW READ ACCESS ' 
concat ' USE ' concat max(C.TBSPACE) concat ''');'
concat chr(10) concat -- saut de ligne unix
-- RUNSTAT
'CALL SYSPROC.ADMIN_CMD (''runstats on table '
 concat rtrim(A1.TABSCHEMA) concat '.' concat rtrim(A1.TABNAME) 
concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 '');'
-- CARD
concat '-- CARD: ' concat CARD
FROM 
A1 
INNER JOIN SYSCAT.TABLESPACES B ON ( A1.TBSPACEID = B.TBSPACEID) -- tbs table
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE and C.DATATYPE = 'T') -- tbs temporaire même pagsize
WHERE 1=1 
GROUP BY A1.TABSCHEMA, A1.TABNAME, A1.CARD
ORDER BY A1.TABSCHEMA, A1.TABNAME;

CALL SYSPROC.ADMIN_CMD ('REORG TABLE NETDB.TBWEBCE2 USE TEMPSYS_32K');  CALL SYSPROC.ADMIN_CMD ('runstats on table NETDB.TBWEBCE2 with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 ');-- CARD: 1852
CALL SYSPROC.ADMIN_CMD ('REORG TABLE NETDB.TBWEBCL2 USE TEMPSYS_32K');  CALL SYSPROC.ADMIN_CMD ('runstats on table NETDB.TBWEBCL2 with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 ');-- CARD: 76615
CALL SYSPROC.ADMIN_CMD ('REORG TABLE NETDB.TBWEBIDS USE TEMPSYS_32K');  CALL SYSPROC.ADMIN_CMD ('runstats on table NETDB.TBWEBIDS with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 ');-- CARD: 3463
CALL SYSPROC.ADMIN_CMD ('REORG TABLE NETDB.TBWEBRVU USE TEMPSPACE1');  CALL SYSPROC.ADMIN_CMD ('runstats on table NETDB.TBWEBRVU with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 ');-- CARD: 313
 
