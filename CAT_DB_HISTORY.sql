-------------------------------------------------------
-- §100_10 vue administrative ENV_INST_INFO : info release, fixpack, partitionnement... = db2level
-------------------------------------------------------
-- >= 9.7
-- INST_NAME		VARCHAR(128)	Name of the current instance.
-- IS_INST_PARTITIONABLE	SMALLINT	Indicates whether or not the current instance is a partitionable database server instance. Possible return values are 0 if it is not a partitionable database server instance, and 1 if it is a partitionable database server instance.
-- NUM_DBPARTITIONS	INTEGER	Number of database partitions. If it is not a partitioned database environment, returns a value of 1.
-- INST_PTR_SIZE	INTEGER	Bit size of the current instance (32 or 64).
-- RELEASE_NUM	VARCHAR(128)	Internal release number, as returned by the db2level command; for example, 03030106.
-- SERVICE_LEVEL	VARCHAR(128)	Service level, as returned by the db2level command; for example, DB2® v8.1.1.80.
-- BLD_LEVEL	VARCHAR(128)	Build level, as returned by the db2level command; for example, n041021.
-- PTF	VARCHAR(128)	Program temporary fix (PTF) identifier, as returned by the db2level command; for example, U498350.
-- FIXPACK_NUM	INTEGER	Fix Pack number, as returned by the db2level command; for example, 9.
-------------------------------------------------------
SELECT 
INST_NAME,
IS_INST_PARTITIONABLE,
NUM_DBPARTITIONS,
INST_PTR_SIZE,
RELEASE_NUM,
SERVICE_LEVEL,
BLD_LEVEL,
PTF,
FIXPACK_NUM
FROM SYSIBMADM.ENV_INST_INFO;

-------------------------------------------------------
-- §100_15 SYSIBM.SYSVERSIONS : historique installation version db2
-- si difference avec db2level ou ENV_INST_INFO, montre que la base n'est pas au niveau de l'instance 
-- => faire db2 upgrade database <db>
-------------------------------------------------------
select 
*
--VERSIONNUMBER, VERSION_TIMESTAMP, VERSIONBUILDLEVEL 
from SYSIBM.SYSVERSIONS 
order by VERSION_TIMESTAMP;

-------------------------------------------------------
-- §110_10_00 SYSIBMADM.DB_HISTORY administrative view - Retrieve history file information / toutes colonnes 9.7
-------------------------------------------------------
-- DBPARTITIONNUM SMALLINT Database partition number. 
-- EID BIGINT Number that uniquely identifies an entry in the history file. 
-- START_TIME VARCHAR(14) start_time - Event Start Time monitor element  
-- SEQNUM SMALLINT Sequence number. 
-- END_TIME VARCHAR(14) Timestamp marking the end of a logged event. 
-- FIRSTLOG VARCHAR(254) Name of the earliest transaction log associated with an event. 
-- LASTLOG VARCHAR(254) Name of the latest transaction log associated with an event. 
-- BACKUP_ID VARCHAR(24) Backup identifier or unique table identifier. 
-- TABSCHEMA VARCHAR(128) table_schema - Table schema name monitor element  
-- TABNAME VARCHAR(128) table_name - Table name monitor element  
-- COMMENT VARCHAR(254) System-generated comment text associated with a logged event. 
-- CMD_TEXT CLOB(2 M) Data definition language associated with a logged event. 
-- NUM_TBSPS INTEGER Number of table spaces associated with a logged event. 
-- TBSPNAMES CLOB(5 M) Names of the table spaces associated with a logged event. 
-- OPERATION CHAR(1) Operation identifier
--  A	Add table space
--  B	Backup
--  C	Load copy
--  D	Dropped table
--  F	Rollforward
--  G	Reorganize table
--  L	Load
--  N	Rename table space
--  O	Drop table space
--  Q	Quiesce
--  R	Restore
--  T	Alter table space
--  U	Unload
--  X	Archive logs
-- OPERATIONTYPE CHAR(1) Action identifier for an operation. See Table 2 for possible values. 
--   pour backup : D = delta offline, E = delta online, F = offline, I = incremental offline, N = online, O = incremental online
-- OBJECTTYPE CHAR(1) Identifier for the target object of an operation. The possible values are: 
--   D for full database, I for index, P for table space, R for range partition table, and T for table.  
-- LOCATION VARCHAR(255) Full path name for files, such as backup images or load input file, that are associated with logged events. 
-- DEVICETYPE CHAR(1) Identifier for the device type associated with a logged event. This field determines how the LOCATION field is interpreted. The possible values are: 
--   A for TSM, C for client, D for disk, F for snapshot backup, K for diskette, L for local, 
--   N (generated internally by DB2), O for other (for other vendor device support), P for pipe, 
--   Q for cursor, R for remote fetch data, S for server, T for tape, U for user exit, and X for X/Open XBSA interface. 
-- ENTRY_STATUS CHAR(1) Identifier for the status of an entry in the history file. The possible values are: 
--   A for active, D for deleted (future use), E for expired, I for inactive, N for not yet committed, Y for committed or active. 
-- SQLCAID VARCHAR(8) An "eye catcher" for storage dumps containing 'SQLCA', as it appears in the SQLCAID field of the SQL communications area (SQLCA). 
-- SQLCABC INTEGER Length of the SQLCA, as it appears in the SQLCABC field of the SQLCA. 
-- SQLCODE INTEGER SQL return code, as it appears in the SQLCODE field of the SQLCA. ==> jamais 0 mais null
-- SQLERRML SMALLINT Length indicator for SQLERRMC, as it appears in the SQLERRML field of the SQLCA. 
-- SQLERRMC VARCHAR(70) Contains one or more tokens, separated by X'FF', as they appear in the SQLERRMC field of the SQLCA. These tokens are substituted for variables in the descriptions of error conditions. 
-- SQLERRP VARCHAR(8) A three-letter identifier indicating the product, followed by five alphanumeric characters indicating the version, release, and modification level of the product, as they appear in the SQLERRP field of the SQLCA. 
-- SQLERRD1 INTEGER See SQLCA (SQL communications area). 
-- SQLERRD2 INTEGER See SQLCA (SQL communications area). 
-- SQLERRD3 INTEGER See SQLCA (SQL communications area). 
-- SQLERRD4 INTEGER See SQLCA (SQL communications area). 
-- SQLERRD5 INTEGER See SQLCA (SQL communications area). 
-- SQLERRD6 INTEGER See SQLCA (SQL communications area). 
-- SQLWARN VARCHAR(11) A set of warning indicators, each containing a blank or 'W'. See SQLCA (SQL communications area). 
-- SQLSTATE VARCHAR(5) A return code that indicates the outcome of the most recently executed SQL statement
-------------------------------------------------------
SELECT
 A.DBPARTITIONNUM
,A.EID
,A.START_TIME
,A.SEQNUM
,A.END_TIME
,TIMESTAMPDIFF(2, CAST(TIMESTAMP_FORMAT(A.END_TIME,'YYYYMMDDHH24MISS') - TIMESTAMP_FORMAT(A.START_TIME,'YYYYMMDDHH24MISS') AS CHAR(22)))  AS DUREE_SEC
,TIMESTAMPDIFF(4, CAST(TIMESTAMP_FORMAT(A.END_TIME,'YYYYMMDDHH24MISS') - TIMESTAMP_FORMAT(A.START_TIME,'YYYYMMDDHH24MISS') AS CHAR(22)))  AS DUREE_MIN
,TIMESTAMPDIFF(8, CAST(TIMESTAMP_FORMAT(A.END_TIME,'YYYYMMDDHH24MISS') - TIMESTAMP_FORMAT(A.START_TIME,'YYYYMMDDHH24MISS') AS CHAR(22)))  AS DUREE_HOUR
,SUBSTR(A.FIRSTLOG,1,12) AS FIRSTLOG
,SUBSTR(A.LASTLOG,1,12) AS LASTLOG
,A.BACKUP_ID
,A.TABSCHEMA
,A.TABNAME
,A.COMMENT
,SUBSTR(A.CMD_TEXT,1,30) AS CMD_TEXT
,A.NUM_TBSPS
,A.TBSPNAMES
,A.OPERATION
,A.OPERATIONTYPE
,A.OBJECTTYPE
,A.LOCATION
,A.DEVICETYPE
,A.ENTRY_STATUS
,A.SQLCAID
,A.SQLCABC
,A.SQLCODE
,A.SQLERRML
,A.SQLERRMC
,A.SQLERRP
,A.SQLERRD1
,A.SQLERRD2
,A.SQLERRD3
,A.SQLERRD4
,A.SQLERRD5
,A.SQLERRD6
,A.SQLWARN
,A.SQLSTATE
FROM SYSIBMADM.DB_HISTORY A
WHERE 1=1
AND A.OPERATION = 'L' 
AND A.START_TIME > current date - 1 day
--AND A.SQLCODE <> 0
ORDER BY START_TIME DESC
WITH UR FOR FETCH ONLY; 

SELECT
 A.DBPARTITIONNUM
,A.START_TIME
,A.END_TIME
,TIMESTAMPDIFF(4, CAST(TIMESTAMP_FORMAT(A.END_TIME,'YYYYMMDDHH24MISS') - TIMESTAMP_FORMAT(A.START_TIME,'YYYYMMDDHH24MISS') AS CHAR(22)))  AS DUREE_MIN
,substr(A.TABSCHEMA,1,10) AS SCHEMA
,substr(A.TABNAME,1,20) AS TABNAME
,substr(A.COMMENT,1,10) AS COMMENT
,substr(A.CMD_TEXT,1,10) AS CMD_TEXT
,A.NUM_TBSPS
,substr(A.TBSPNAMES,1,10) AS TBSPNAMES
,A.OPERATION
,A.OPERATIONTYPE
,A.OBJECTTYPE
,substr(A.LOCATION,1,20)
,A.DEVICETYPE
,A.ENTRY_STATUS
,A.SQLCODE
FROM SYSIBMADM.DB_HISTORY A
WHERE 1=1
AND A.OPERATION = 'L' 
AND A.START_TIME > '20140514000000'
--AND SQLCODE IS NOT NULL  -- en erreur
ORDER BY START_TIME DESC
FETCH FIRST 10 ROWS ONLY
WITH UR FOR FETCH ONLY; 

-- §110_10_01 SYSIBMADM.DB_HISTORY historique des sauvegardes
-- OPERATIONTYPE pour backup : D = delta offline, E = delta online, F = offline, I = incremental offline, N = online, O = incremental online
SELECT
 TIMESTAMPDIFF(4, CAST(TIMESTAMP_FORMAT(A.END_TIME,'YYYYMMDDHH24MISS') - TIMESTAMP_FORMAT(A.START_TIME,'YYYYMMDDHH24MISS') AS CHAR(22)))  AS DUREE_MIN
,TIMESTAMPDIFF(8, CAST(TIMESTAMP_FORMAT(A.END_TIME,'YYYYMMDDHH24MISS') - TIMESTAMP_FORMAT(A.START_TIME,'YYYYMMDDHH24MISS') AS CHAR(22)))  AS DUREE_HOUR
,A.* 
FROM SYSIBMADM.DB_HISTORY A
WHERE 1=1
AND OPERATION = 'R' --  Restore
--AND OPERATION = 'B' --  Backup
--AND OPERATIONTYPE = 'I' --  F Full  I Incrémentale
AND A.DBPARTITIONNUM = 0
AND A.START_TIME > '20181026000000'
ORDER BY A.START_TIME DESC, A.DBPARTITIONNUM
WITH UR FOR FETCH ONLY; 

-- §110_10_02 SYSIBMADM.DB_HISTORY historique des sauvegardes / date dernière sauvegarde full
SELECT max(START_TIME) 
FROM SYSIBMADM.DB_HISTORY
WHERE 1=1
AND OPERATION = 'B' --  Backup
AND OPERATIONTYPE = 'F' -- FULL
WITH UR FOR FETCH ONLY; 

-- date fin dernier backup OK
SELECT 
max(END_TIME)
FROM SYSIBMADM.DB_HISTORY A
WHERE 1=1
AND OPERATION = 'B' --  Backup
AND A.SQLCODE IS NULL
WITH UR FOR FETCH ONLY; 

-- nb backup OK depuis n heures
SELECT 
count(*)
FROM SYSIBMADM.DB_HISTORY A
WHERE 1=1
AND OPERATION = 'B' --  Backup
AND END_TIME > current timestamp - 36 hours
AND A.SQLCODE IS NULL
WITH UR FOR FETCH ONLY; 

-- §110_10_03 SYSIBMADM.DB_HISTORY historique des sauvegardes / LIST HISTORY BACKUP
-- OPERATIONTYPE pour backup : D = delta offline, E = delta online, F = offline, I = incremental offline, N = online, O = incremental online
SELECT 
-- A.DBPARTITIONNUM
 A.EID
,A.START_TIME
,A.END_TIME
,A.DAYOFWEEK_ISO(TIMESTAMP_FORMAT(A.START_TIME,'YYYYMMDDHH24MISS')) AS DAY -- jour debut backup (Lundi:1)
,substr(A.START_TIME,9,2) concat 'H' concat substr(A.START_TIME,11,2) AS START_HOUR 
,TIMESTAMPDIFF(4, CAST(TIMESTAMP_FORMAT(A.END_TIME,'YYYYMMDDHH24MISS') - TIMESTAMP_FORMAT(A.START_TIME,'YYYYMMDDHH24MISS') AS CHAR(22)))  AS DUREE_MIN
,TIMESTAMPDIFF(8, CAST(TIMESTAMP_FORMAT(A.END_TIME,'YYYYMMDDHH24MISS') - TIMESTAMP_FORMAT(A.START_TIME,'YYYYMMDDHH24MISS') AS CHAR(22)))  AS DUREE_HOUR
,SUBSTR(A.FIRSTLOG,1,12) AS FIRSTLOG
,SUBSTR(A.LASTLOG,1,12) AS LASTLOG
,A.BACKUP_ID
,SUBSTR(A.COMMENT,1,50) AS COMMENT
,A.OPERATIONTYPE
,A.LOCATION
,A.SQLCAID
,A.SQLCABC
,A.SQLCODE
,A.SQLERRML
,A.SQLSTATE
FROM SYSIBMADM.DB_HISTORY A
WHERE 1=1
AND OPERATION = 'B' --  Backup
--AND OPERATIONTYPE = 'F' -- FULL
ORDER BY A.START_TIME
WITH UR FOR FETCH ONLY; 

-- §110_10_10 SYSIBMADM.DB_HISTORY historique des loads
SELECT 
 TIMESTAMPDIFF(4, CAST(TIMESTAMP_FORMAT(A.END_TIME,'YYYYMMDDHH24MISS') - TIMESTAMP_FORMAT(A.START_TIME,'YYYYMMDDHH24MISS') AS CHAR(22)))  AS DUREE_MIN
 ,A.START_TIME ,A.END_TIME 
 ,A.TABSCHEMA, A.TABNAME
--,A.* 
FROM SYSIBMADM.DB_HISTORY A
WHERE 1=1
AND OPERATION = 'L' --  Load
AND TABschema = 'CBI'
AND TABNAME = 'D_LTF'
--AND A.START_TIME > current date - 1 day
AND START_TIME > '20180619000000'
--AND START_TIME < '20140716060000'
--AND DBPARTITIONNUM = 2
--AND SQLCODE IS NOT NULL  -- en erreur
ORDER BY START_TIME DESC
WITH UR FOR FETCH ONLY; 

-- §100_10_11 SYSIBMADM.DB_HISTORY historique des loads : durée totale des loads sur une période
-- (TIMESTAMP_FORMAT avec ce format >= 9.7)
SELECT 
 sum(TIMESTAMPDIFF(4, CAST(TIMESTAMP_FORMAT(A.END_TIME,'YYYYMMDDHH24MISS') - TIMESTAMP_FORMAT(A.START_TIME,'YYYYMMDDHH24MISS') AS CHAR(22))))  AS DUREE_MIN
FROM SYSIBMADM.DB_HISTORY A
WHERE 1=1
AND OPERATION = 'L' --  Load
AND TABschema = 'ENTRALIM'
AND TABNAME = 'CONTRATS'
AND START_TIME > '20140715190000'
AND START_TIME < '20140716060000'
AND DBPARTITIONNUM = 2
WITH UR FOR FETCH ONLY;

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
--AND TAB_NAME = 'PIQ_BQ_REF_SEUIL_T'
ORDER BY START_TIME DESC
WITH UR FOR FETCH ONLY; 

--db2 "SELECT START_TIME, substr(A.TABSCHEMA,1,15) AS SCHEMA, substr(A.TABNAME,1,30) AS TABNAME, substr(A.COMMENT,1,20) AS COMMENT, substr(A.CMD_TEXT,1,100) AS CMD_TEXT FROM SYSIBMADM.DB_HISTORY A WHERE OPERATION='G' AND TABNAME='AIX_USER_AUTHMETH_V2' ORDER BY START_TIME DESC"  

-- §110_10_30 SYSIBMADM.DB_HISTORY historique archive log
SELECT * 
FROM SYSIBMADM.DB_HISTORY
WHERE 1=1
AND OPERATION = 'X' -- Archive logs
AND START_TIME > '20130604111819'
ORDER BY START_TIME DESC
WITH UR FOR FETCH ONLY; 

-- §110_10_31 SYSIBMADM.DB_HISTORY historique archive log / nb de log par jour
SELECT 
 SUBSTR(A.START_TIME,1,8) AS DAY
,count(*) 
FROM SYSIBMADM.DB_HISTORY A
WHERE 1=1
AND A.OPERATION = 'X' -- Archive logs
AND A.START_TIME < '20170410000000'
AND A.START_TIME > '20170110000000'
GROUP BY 
SUBSTR(A.START_TIME,1,8) 
ORDER BY SUBSTR(A.START_TIME,1,8) DESC
WITH UR FOR FETCH ONLY; 

-- §110_10_32 SYSIBMADM.DB_HISTORY historique archive log / nb moyen de log par jour
WITH T1(DAY, NB) AS 
( 
SELECT 
 SUBSTR(A.START_TIME,1,8) AS DAY
,count(*) 
FROM SYSIBMADM.DB_HISTORY A
WHERE 1=1
AND A.OPERATION = 'X' -- Archive logs
AND A.START_TIME < '20170410000000'
AND A.START_TIME > '20170110000000'
GROUP BY 
SUBSTR(A.START_TIME,1,8)
)
SELECT AVG(NB) 
FROM T1 
; 

-- §110_10_33 SYSIBMADM.DB_HISTORY * SYSIBMADM.DBCFG historique archive log / volume de log par jour
WITH T1(DAY, NB) AS 
( 
SELECT 
 SUBSTR(A.START_TIME,1,8) AS DAY
,count(*) 
FROM SYSIBMADM.DB_HISTORY A
WHERE 1=1
AND A.OPERATION = 'X' -- Archive logs
AND A.START_TIME > '20171000000000'
AND A.START_TIME < '20171130000000'
GROUP BY 
SUBSTR(A.START_TIME,1,8)
)
, 
T2 (FILESIZE_MO) AS (
SELECT
 B.VALUE * 4/1024 FROM SYSIBMADM.DBCFG B
WHERE B.NAME ='logfilsiz'
)
SELECT
 T1.DAY 
,T1.NB
,T2.FILESIZE_MO
,CAST((T1.NB * T2.FILESIZE_MO)/1024 AS DECIMAL (9,2)) AS TOT_LOG_DAY_GO
FROM T1, T2
; 


WITH T1(DAY, NB) AS 
( 
SELECT 
 SUBSTR(A.START_TIME,1,8) AS DAY
,count(*) 
FROM SYSIBMADM.DB_HISTORY A
WHERE 1=1
AND A.OPERATION = 'X' -- Archive logs
AND A.START_TIME > '20170409000000'
AND A.START_TIME < '20170510000000'
GROUP BY 
SUBSTR(A.START_TIME,1,8)
)
SELECT 
* FROM T1
;

SELECT
 B.NAME
,B.VALUE
,B.VALUE * 4/1024 AS FILESIZE_MO
FROM SYSIBMADM.DBCFG B
WHERE 1=1
AND B.NAME ='logfilsiz'
ORDER BY B.NAME, B.DBPARTITIONNUM 
FOR FETCH ONLY
;

-- §110_10_40 SYSIBMADM.DB_HISTORY historique Drop tablespace
SELECT 
 DBPARTITIONNUM
,START_TIME
,END_TIME 
,SUBSTR(TBSPNAMES,1,30) AS TBSPACE
,SQLCODE
FROM SYSIBMADM.DB_HISTORY
WHERE 1=1
AND OPERATION = 'O' --  O	Drop tablespace
AND START_TIME > current timestamp - 1 day
ORDER BY START_TIME DESC
WITH UR FOR FETCH ONLY; 

