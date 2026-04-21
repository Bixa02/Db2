
-------------------------------------------------------
-- §250_21 9.7 objets invalides SYSCAT.INVALIDOBJECTS
-------------------------------------------------------
SELECT * FROM SYSCAT.INVALIDOBJECTS
WITH UR FOR FETCH ONLY;
--db2 "SELECT * FROM SYSCAT.INVALIDOBJECTS"


-------------------------------------------------------
-- §250_20 9.7 procédure revalidation SYSPROC.ADMIN_REVALIDATE_DB_OBJECTS,
-------------------------------------------------------
-- db2 get db cfg | grep  AUTO_REVAL
--  Auto-Revalidation                          (AUTO_REVAL) = DISABLED

-- Revalidate everything in the current database.
CALL SYSPROC.ADMIN_REVALIDATE_DB_OBJECTS(NULL, NULL, NULL);
-- ou
CALL SYSPROC.ADMIN_REVALIDATE_DB_OBJECTS();



-------------------------------------------------
-- §01 21 tables/vues en état invalide
-- STATUS	CHAR (1)	 	Status of the object.
-- 	C = Set integrity pending
-- 	N = Normal
-- 	X = Inoperative
-------------------------------------------------
-- 8.2
SELECT 
char(a.TABSCHEMA, 10) as SCHEMA
,char(a.TABNAME, 50) as TABNAME
,a.TYPE 
,a.STATUS
,a.CONST_CHECKED
,a.CREATE_TIME
,a.STATS_TIME
,a.PARTITION_MODE
FROM SYSCAT.TABLES a
WHERE 1=1 
AND a.STATUS <> 'N' 
ORDER BY a.TABSCHEMA, a.TABNAME 
FOR FETCH ONLY;

-- 9.7
SELECT 
char(a.TABSCHEMA, 10) as SCHEMA
,char(a.TABNAME, 50) as TABNAME
,a.TYPE 
,a.STATUS
,a.CONST_CHECKED
,a.CREATE_TIME
,a.ALTER_TIME -- 9.7
,a.INVALIDATE_TIME -- 9.7
,a.STATS_TIME
,a.LASTUSED  -- 9.7
,a.PARTITION_MODE
FROM SYSCAT.TABLES a
WHERE 1=1 
AND a.STATUS <> 'N' 
--AND a.TABNAME like 'T46%' --T4635
ORDER BY a.TABSCHEMA, a.TABNAME 
FOR FETCH ONLY;


select TABSCHEMA, TABNAME 
from SYSCAT.TABLES a
where type = 'T'
and a.STATUS = 'C' 
ORDER BY a.TABSCHEMA, a.TABNAME
for fetch only ;


----------------------------------------------
-- §500_60_10 GENERATION SET INTEGRITY table en check pending 
-- ex: db2 set integrity for XX01.TACPCOP immediate checked;
----------------------------------------------
select 'set integrity for ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
concat ' immediate checked;'
from SYSCAT.TABLES a
where 1 = 1
and type = 'T'
and a.STATUS = 'C' 
ORDER BY a.TABSCHEMA, a.TABNAME
for fetch only ;

 -------------------------------------------------------
-- §110_60_03 SYSIBMADM.ADMINTABINFO tables en reorg pending
-------------------------------------------------------
SELECT 
 A.TABSCHEMA
,A.TABNAME	
FROM SYSIBMADM.ADMINTABINFO A
WHERE 1= 1
AND A.REORG_PENDING = 'Y'
ORDER BY A.TABSCHEMA, A.TABNAME
WITH UR FOR FETCH ONLY; 

 
-------------------------------------------------------
-- §110_60_01 SYSIBMADM.ADMINTABINFO tables état invalide et état de load, reorg pending
-- équivalent de LOAD QUERY TABLE pour plusieurs tables
-------------------------------------------------------
SELECT 
 A.TABSCHEMA
,A.TABNAME	
,A.TABTYPE
,A.DBPARTITIONNUM
,A.DATA_PARTITION_ID
,A.AVAILABLE
,A.REORG_PENDING	
,A.INPLACE_REORG_STATUS	
,A.READ_ACCESS_ONLY
,A.LOAD_STATUS
,A.NO_LOAD_RESTART	
FROM SYSIBMADM.ADMINTABINFO A
WHERE 1= 1
AND A.TABSCHEMA = 'SIEBEL'
AND TABNAME = 'S_CONTACT'
AND (
A.LOAD_STATUS <> 'N'
OR A.AVAILABLE <> 'Y'
OR A.INPLACE_REORG_STATUS <> 'NULL'	
OR A.REORG_PENDING = 'Y'
OR A.READ_ACCESS_ONLY <> 'N'
)
ORDER BY A.TABSCHEMA, A.TABNAME, A.DBPARTITIONNUM 
WITH UR FOR FETCH ONLY; 

-------------------------------------------------------
-- §110_60_02 SYSIBMADM.ADMINTABINFO tables état de load pending => génération load terminate
-- ex: CALL SYSPROC.ADMIN_CMD ('load from /dev/null of del terminate into XR0A.TPPAETR');
-------------------------------------------------------
SELECT 
'CALL SYSPROC.ADMIN_CMD (''load from /dev/null of del terminate into ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME)
concat ''');' 
FROM SYSIBMADM.ADMINTABINFO A
WHERE 1=1
AND A.LOAD_STATUS <> 'N'
ORDER BY A.TABSCHEMA, A.TABNAME 
WITH UR FOR FETCH ONLY; 




-------------------------------------------------------
SELECT 
 a.TABSCHEMA
,a.TABNAME
,a.TYPE 
,a.STATUS
,a.CONST_CHECKED
,a.CREATE_TIME
,a.ALTER_TIME
,a.INVALIDATE_TIME
FROM SYSCAT.TABLES a
WHERE  1=1
--and a.STATUS <> 'N' -- NORMAL
AND a.TABNAME = 'S_CONTACT'
ORDER BY a.TABSCHEMA, a.TABNAME 
FOR FETCH ONLY;


  ---------- supprimer -------------
WITH A1 (TABSCHEMA, TABNAME, TBSPACEID) 
AS (
SELECT A.TABSCHEMA, A.TABNAME, X.TBSPACEID 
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
FROM 
A1 
INNER JOIN SYSCAT.TABLESPACES B ON ( A1.TBSPACEID = B.TBSPACEID) -- tbs table
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE and C.DATATYPE = 'T') -- tbs temporaire même pagsize
WHERE 1=1 
GROUP BY A1.TABSCHEMA, A1.TABNAME
ORDER BY A1.TABSCHEMA, A1.TABNAME;

 CALL SYSPROC.ADMIN_CMD ('REORG TABLE SIEBEL.S_CONTACT USE TEMP_16K');  
 CALL SYSPROC.ADMIN_CMD ('runstats on table SIEBEL.S_CONTACT with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30 ');
 
 
 ----------------
 select count(*) from SIEBEL.S_CONTACT WITH;
 
 
 
 
