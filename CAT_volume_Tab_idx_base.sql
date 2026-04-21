-- §10_30 GET_DBSIZE_INFO procédure calcul taille d'une base (depuis 8.2)
-- lancer via CLP, mais résultat par affiché
CALL GET_DBSIZE_INFO(?, ?, ?, 0);

-- db2 "CALL GET_DBSIZE_INFO(?, ?, ?, 0)"
--   Value of output parameters
--   --------------------------
--   Parameter Name  : SNAPSHOTTIMESTAMP
--   Parameter Value : 2013-04-19-17.02.30.080103
-- 
--   Parameter Name  : DATABASESIZE
--   Parameter Value : 1985560576 bites = 1 985 560 576 = 1,985 Go
--                                        79 996 014 592
--   Parameter Name  : DATABASECAPACITY
--   Parameter Value : 2251243520
-- 
--   Return Status = 0
-- 

-----------------------------------------------------
-- §04_30 SYSCAT.COLUMNS * SYSCAT.TABLES * SYSCAT.TABLESPACES : calcul occupation/volume d'une table
-----------------------------------------------------
-- FPAGES: nb pages alloués y compris lignes annulées
-- LINLEN: taille d'une ligne en base, en Octets
-- CARD: nb lignes selon stats
-- VOLMINIMUM_GO: volume données actives, en Go
-- VOLACTUAL_GO: volume alloué total, en Go
-- VOLLOGICAL_GO: volume théorique calculé selon taille ligne * nb lignes, en Go
-----------------------------------------------------
WITH TAB (TABSCHEMA, TABNAME) AS
(
SELECT TABSCHEMA, TABNAME
FROM SYSCAT.TABLES
WHERE 1=1
--AND TABSCHEMA = 'SIEBEL'
--AND TABNAME IN ('DM_JOB_S', 'GED_GFI_COURRIERS_CONTRATS_R')
)
SELECT 
   SUBSTR(A.TABSCHEMA, 1, 8) AS SCHEMA 
  ,SUBSTR(A.TABNAME, 1, 30) AS TABLE 
--  ,SUBSTR(B.TBSPACE, 1, 20) AS TBSPACE 
--  ,DATE(A.STATS_TIME) AS STATS_DATE 
--  ,SUBSTR(LTRIM(CHAR(B.PAGESIZE/1024)),1,2) AS PG 
--  ,A.NPAGES
--  ,A.FPAGES
  ,A.CARD
--  ,SMALLINT(SUM(C.AVGCOLLEN)) AS LINLEN
  --  ,DEC(FLOOR(0.5+(A.NPAGES * B.PAGESIZE / (1024 * 1024))),9,0) AS VOLMINIMUM_MO 
  ,DEC(FLOOR(0.5+(A.FPAGES * B.PAGESIZE / (1024 * 1024))),9,0) AS VOLACTUAL_MO 
--  ,DEC(FLOOR(0.5+(A.CARD * SUM(C.AVGCOLLEN) / (1024 * 1024))),9,0) AS VOLLOGICAL_MO 
--  ,DEC(FLOOR(0.5+(A.NPAGES * B.PAGESIZE / (1024 * 1024 * 1024))),9,0) AS VOLMINIMUM_GO 
  ,DEC(FLOOR(0.5+(A.FPAGES * B.PAGESIZE / (1024 * 1024 * 1024))),9,0) AS VOLACTUAL_GO 
--  ,DEC(FLOOR(0.5+(A.CARD * SUM(C.AVGCOLLEN) / (1024 * 1024 * 1024))),9,0) AS VOLLOGICAL_GO 
FROM SYSCAT.TABLES A 
  INNER JOIN SYSCAT.TABLESPACES B 
    ON A.TBSPACE = B.TBSPACE 
  INNER JOIN SYSCAT.COLUMNS C 
    ON  A.TABSCHEMA = C.TABSCHEMA 
    AND A.TABNAME = C.TABNAME 
  INNER JOIN TAB 
    ON  A.TABSCHEMA = TAB.TABSCHEMA
    AND A.TABNAME = TAB.TABNAME
WHERE 1=1   
AND A.CARD < 1000
GROUP BY 
  A.TABSCHEMA, 
  A.TABNAME, 
  B.TBSPACE, 
  A.STATS_TIME, 
  B.PAGESIZE, 
  A.NPAGES, 
  A.FPAGES, 
  A.CARD 
ORDER BY 
--  A.TABSCHEMA, A.TABNAME 
   A.FPAGES * B.PAGESIZE DESC
FETCH FIRST 10 ROW ONLY  
FOR READ ONLY WITH UR
;

---------------------------------
-- §10_40 SYSIBMADM.SNAPTAB vue administrative snapshot sur les tables: toutes les tables accédées au moment du snapshot
-- déprécié en 9.7
-- Beginning in Version 9.7 Fix Pack 5, the SNAPTAB administrative view and SNAP_GET_TAB_V91 table function are deprecated. 
-- You can use the table functions MON_GET_TABLESPACE, MON_GET_BUFFERPOOL, and MON_GET_TABLE, 
-- and the administrative view MON_BP_UTILIZATION to retrieve the information returned by these deprecated interfaces.
---------------------------------
-- SNAPSHOT_TIMESTAMP	The date and time that the snapshot was taken.
-- TABSCHEMA		table_schema - Table schema name
-- TABNAME		table_name - Table name
-- TAB_FILE_ID		table_file_id - Table file identification / sert pas
-- TAB_TYPE		table_type - Table type . This interface returns a text identifier based on defines in sqlmon.h, and is one of:
--   USER_TABLE
--   DROPPED_TABLE
--   TEMP_TABLE
--   CATALOG_TABLE
--   REORG_TABLE
-- DATA_OBJECT_PAGES	data_object_pages - Data object pages
-- INDEX_OBJECT_PAGES		index_object_pages - Index object pages
-- LOB_OBJECT_PAGES		lob_object_pages - LOB object pages
-- LONG_OBJECT_PAGES		long_object_pages - Long object pages
-- XDA_OBJECT_PAGES		xda_object_pages - XDA Object Pages
-- ROWS_READ		rows_read - Rows read
-- ROWS_WRITTEN	rows_written - Rows written
-- OVERFLOW_ACCESSES	overflow_accesses - Accesses to overflowed records
-- PAGE_REORGS		page_reorgs - Page reorganizations
-- DBPARTITIONNUM		The database partition from which the data was retrieved for this row.
-- TBSP_ID		tablespace_id - Table space identification
-- DATA_PARTITION_ID	data_partition_id - Data Partition identifier . For a non-partitioned table, this element will be NULL.
---------------------------------
SELECT
 A.SNAPSHOT_TIMESTAMP
,A.TABSCHEMA
,A.TABNAME
,A.TAB_TYPE
,A.DATA_OBJECT_PAGES
,A.INDEX_OBJECT_PAGES
,A.LOB_OBJECT_PAGES
,A.LONG_OBJECT_PAGES
,A.XDA_OBJECT_PAGES	
,A.ROWS_READ		
,A.ROWS_WRITTEN	
,A.OVERFLOW_ACCESSES	
,A.PAGE_REORGS	
,A.DBPARTITIONNUM
,A.TBSP_ID
,A.DATA_PARTITION_ID
FROM SYSIBMADM.SNAPTAB A
WHERE 1=1
AND A.TAB_TYPE NOT IN ('CATALOG_TABLE')
AND A.TABSCHEMA = 'ENTRALIM'
AND A.TABNAME = 'CONTRATS'
ORDER BY  A.TABSCHEMA, A.TABNAME, A.DBPARTITIONNUM, A.DATA_PARTITION_ID, A.TBSP_ID
FOR FETCH ONLY;


-- §10_42 SYSIBMADM.SNAPTAB * SYSCAT.TABLESPACES : proportion de data / data + index  : niveau table
-- faux car taille tbs index <> data => réécrire via SYSIBMADM.ADMINTABINFO
 SELECT
  A.TABSCHEMA
 ,A.TABNAME
 --,A.DATA_OBJECT_PAGES * B.PAGESIZE AS DATA
 --,A.DATA_OBJECT_PAGES * B.PAGESIZE/(1024*1024) AS DATA_MO
 ,A.DATA_OBJECT_PAGES * B.PAGESIZE/(1024*1024*1024) AS DATA_GO
 --,A.INDEX_OBJECT_PAGES * B.PAGESIZE AS INDEX
 --,A.INDEX_OBJECT_PAGES * B.PAGESIZE/(1024*1024) AS INDEX_MO
 ,A.INDEX_OBJECT_PAGES * B.PAGESIZE/(1024*1024*1024) AS INDEX_GO 
,100 *(A.DATA_OBJECT_PAGES * B.PAGESIZE) / ((A.DATA_OBJECT_PAGES * B.PAGESIZE) + (A.INDEX_OBJECT_PAGES * B.PAGESIZE)) AS DATA_PCT
--,A.DBPARTITIONNUM
--,A.TBSP_ID
--,A.DATA_PARTITION_ID
FROM SYSIBMADM.SNAPTAB A
INNER JOIN SYSCAT.TABLESPACES B ON A.TBSP_ID = B.TBSPACEID
WHERE 1=1
--AND A.TAB_TYPE  = 'USER_TABLE'
AND A.TABSCHEMA = 'SIEBEL'
--AND A.TABNAME = 'EVT'
AND A.TABNAME IN ('S_CONTACT_XM', 'S_ASSET_XM')
ORDER BY
A.DATA_OBJECT_PAGES * B.PAGESIZE DESC 
--A.TABSCHEMA, A.TABNAME
--,A.DBPARTITIONNUM,A.TBSP_ID,A.DATA_PARTITION_ID
FETCH FIRST 100 ROWS ONLY
FOR FETCH ONLY;

-- §10_42_01 SYSIBMADM.SNAPTAB * SYSCAT.TABLESPACES LEFT SYSCAT.DATAPARTITIONS: proportion de data / data + index  : niveau table avec nom tbs et datapartition
-- faux car taille tbs index <> data => réécrire via SYSIBMADM.ADMINTABINFO
 WITH CTE1 ( 
 DATA
,INDEX
,TABSCHEMA 
,TABNAME
,DBPARTITIONNUM
,TBSP_ID
,TBSPACE
,DATA_PARTITION_ID
,DATAPARTITIONNAME
)
 AS
 (
 SELECT
 A.DATA_OBJECT_PAGES * B.PAGESIZE AS DATA
,A.INDEX_OBJECT_PAGES * B.PAGESIZE AS INDEX
,A.TABSCHEMA
,A.TABNAME
,A.DBPARTITIONNUM
,A.TBSP_ID
,B.TBSPACE
,A.DATA_PARTITION_ID
,C.DATAPARTITIONNAME
FROM SYSIBMADM.SNAPTAB A
INNER JOIN SYSCAT.TABLESPACES B ON A.TBSP_ID = B.TBSPACEID
LEFT OUTER JOIN SYSCAT.DATAPARTITIONS C ON (A.DATA_PARTITION_ID = C.DATAPARTITIONID
AND A.TABSCHEMA = C.TABSCHEMA AND A.TABNAME = C.TABNAME)
WHERE 1=1
AND A.TAB_TYPE  = 'USER_TABLE'
AND A.TABSCHEMA = 'ENTRALIM'
AND A.TABNAME = 'CONTRATS'
)
--SELECT * FROM CTE1
SELECT 
 DATA/(1024*1024) AS DATA_MO
,INDEX/(1024*1024) AS INDEX_MO 
,TABSCHEMA
,TABNAME
,DBPARTITIONNUM
,TBSP_ID
,TBSPACE
,DATA_PARTITION_ID
,DATAPARTITIONNAME
FROM CTE1 A
WHERE 1=1
AND A.TABSCHEMA = 'ENTRALIM'
AND A.TABNAME = 'CONTRATS'
 --,A.DATA_OBJECT_PAGES * B.PAGESIZE/(1024*1024) AS DATA_MO
 -- ,A.INDEX_OBJECT_PAGES * B.PAGESIZE/(1024*1024) AS INDEX_MO 
--FETCH FIRST 100 ROWS ONLY
ORDER BY A.TABSCHEMA, A.TABNAME
,A.DBPARTITIONNUM,A.TBSP_ID,A.DATA_PARTITION_ID
FOR FETCH ONLY;

-- §10_42_02 SYSIBMADM.SNAPTAB * SYSCAT.TABLESPACES LEFT SYSCAT.DATAPARTITIONS: somme par table
-- faux car taille tbs index <> data => réécrire via SYSIBMADM.ADMINTABINFO
 WITH CTE1 ( 
 DATA
,INDEX
,TABSCHEMA 
,TABNAME
,DBPARTITIONNUM
,TBSP_ID
,TBSPACE
,DATA_PARTITION_ID
,DATAPARTITIONNAME
)
 AS
 (
 SELECT
 A.DATA_OBJECT_PAGES * B.PAGESIZE AS DATA
,A.INDEX_OBJECT_PAGES * B.PAGESIZE AS INDEX
,A.TABSCHEMA
,A.TABNAME
,A.DBPARTITIONNUM
,A.TBSP_ID
,B.TBSPACE
,A.DATA_PARTITION_ID
,C.DATAPARTITIONNAME
FROM SYSIBMADM.SNAPTAB A
INNER JOIN SYSCAT.TABLESPACES B ON A.TBSP_ID = B.TBSPACEID
LEFT OUTER JOIN SYSCAT.DATAPARTITIONS C ON (A.DATA_PARTITION_ID = C.DATAPARTITIONID
AND A.TABSCHEMA = C.TABSCHEMA AND A.TABNAME = C.TABNAME)
WHERE 1=1
AND A.TAB_TYPE  = 'USER_TABLE'
--AND A.TABSCHEMA = 'RETACE'
--AND A.TABNAME = 'EVT'
)
--SELECT * FROM CTE1
SELECT 
 sum(DATA)/(1024*1024) AS DATA_MO
,sum(DATA)/(1024*1024*1024) AS DATA_GO
,sum(INDEX)/(1024*1024) AS INDEX_MO 
,TABSCHEMA
,TABNAME
FROM CTE1 A
WHERE 1=1
AND A.TABSCHEMA = 'ENTRALIM'
AND A.TABNAME = 'CONTRATS'
 --,A.DATA_OBJECT_PAGES * B.PAGESIZE/(1024*1024) AS DATA_MO
 -- ,A.INDEX_OBJECT_PAGES * B.PAGESIZE/(1024*1024) AS INDEX_MO 
--FETCH FIRST 100 ROWS ONLY
GROUP BY A.TABSCHEMA, A.TABNAME
ORDER BY A.TABSCHEMA, A.TABNAME
FOR FETCH ONLY;

-- §10_42_03 SYSIBMADM.SNAPTAB * SYSCAT.TABLESPACES LEFT SYSCAT.DATAPARTITIONS: somme par schema
-- faux car taille tbs index <> data => réécrire via SYSIBMADM.ADMINTABINFO
 WITH CTE1 ( 
 DATA
,INDEX
,TABSCHEMA 
,TABNAME
,DBPARTITIONNUM
,TBSP_ID
,TBSPACE
,DATA_PARTITION_ID
,DATAPARTITIONNAME
)
 AS
 (
 SELECT
 A.DATA_OBJECT_PAGES * B.PAGESIZE AS DATA
,A.INDEX_OBJECT_PAGES * B.PAGESIZE AS INDEX
,A.TABSCHEMA
,A.TABNAME
,A.DBPARTITIONNUM
,A.TBSP_ID
,B.TBSPACE
,A.DATA_PARTITION_ID
,C.DATAPARTITIONNAME
FROM SYSIBMADM.SNAPTAB A
INNER JOIN SYSCAT.TABLESPACES B ON A.TBSP_ID = B.TBSPACEID
LEFT OUTER JOIN SYSCAT.DATAPARTITIONS C ON (A.DATA_PARTITION_ID = C.DATAPARTITIONID
AND A.TABSCHEMA = C.TABSCHEMA AND A.TABNAME = C.TABNAME)
WHERE 1=1
AND A.TAB_TYPE  = 'USER_TABLE'
--AND A.TABSCHEMA = 'RETACE'
--AND A.TABNAME = 'EVT'
)
--SELECT * FROM CTE1
SELECT 
 TABSCHEMA
,sum(DATA)/(1024*1024) AS DATA_MO
,sum(DATA)/(1024*1024*1024) AS DATA_GO
,sum(INDEX)/(1024*1024) AS INDEX_MO 
FROM CTE1 A
WHERE 1=1
--AND A.TABSCHEMA = 'RETACE'
--AND A.TABNAME = 'EVT'
 --,A.DATA_OBJECT_PAGES * B.PAGESIZE/(1024*1024) AS DATA_MO
 -- ,A.INDEX_OBJECT_PAGES * B.PAGESIZE/(1024*1024) AS INDEX_MO 
--FETCH FIRST 100 ROWS ONLY
GROUP BY A.TABSCHEMA
ORDER BY
(DATA_MO + value(INDEX_MO, 0)) DESC 
--A.TABSCHEMA
FOR FETCH ONLY;


-- §10_43 SYSIBMADM.SNAPTAB * SYSCAT.TABLESPACES : proportion de data / data + index  : niveau base 
-- faux car taille tbs index <> data => réécrire via SYSIBMADM.ADMINTABINFO
SELECT
SUM( A.DATA_OBJECT_PAGES * B.PAGESIZE)/(1024*1024*1024) AS DATA_GO
, SUM( A.INDEX_OBJECT_PAGES * B.PAGESIZE)/(1024*1024*1024) AS IDX_GO
,100 *(SUM( A.DATA_OBJECT_PAGES * B.PAGESIZE)) / (SUM( (A.DATA_OBJECT_PAGES * B.PAGESIZE)) + (SUM( A.INDEX_OBJECT_PAGES * B.PAGESIZE))) AS DATA_PCT
FROM SYSIBMADM.SNAPTAB A
INNER JOIN SYSCAT.TABLESPACES B ON A.TBSP_ID = B.TBSPACEID
WHERE 1=1
AND A.TAB_TYPE  = 'USER_TABLE'
FOR FETCH ONLY;

-- RISQUES 95 % 
-- PCMW 87 %
-- PPIQ 65 %
-- PFQW 49 %




-----------------------------------------------------
-- §10_04_12 SYSCAT.TABLES * SYSCAT.TABLESPACES * CTE Taille réelle des tablespaces et taille théorique maximum allouable 
-- la requête ne sort rien pour les tbs temporaires qui ne contiennent pas de tables
-- VOLMIN_GO: volume données actives, en Go"
-- fpages: nb pages alloués y compris lignes annulées"
-- VOLACTUAL_GO: volume alloué total, en Go"
-- PCT_TBS: % occupation réel du tablespace par rapport au max
--
-- TBSPACETYPE	 	Type of table space.
--   D = Database-managed space
--   S = System-managed space
-- DATATYPE	CHAR (1)	 	Type of data that can be stored in this table space.
--   A = All types of permanent data; regular table space
--   L = All types of permanent data; large table space
--   T = System temporary tables only
--   U = Declared temporary tables only
-----------------------------------------------------
-- valeurs pour 9.7
with CTE1 ( TBSPACETYPE, DATATYPE, PAGESIZEK, VOLMAXTBS ) as ( 
VALUES 
('S', 'A', 4, 64),
('S', 'A', 8, 128),
('S', 'A', 16, 256),
('S', 'A', 32, 512),
('D', 'A', 4, 64),
('D', 'A', 8, 128),
('D', 'A', 16, 256),
('D', 'A', 32, 512),
('D', 'L', 4, 8192),
('D', 'L', 8, 16384),
('D', 'L', 16, 32768),
('D', 'L', 32, 65536),
('D', 'T', 4, 8192),
('D', 'T', 8, 16384),
('D', 'T', 16, 32768),
('D', 'T', 32, 65536),
('D', 'U', 4, 8192),
('D', 'U', 8, 16384),
('D', 'U', 16, 32768),
('D', 'U', 32, 65536),
('S', 'T', 4, 8192),
('S', 'T', 8, 16384),
('S', 'T', 16, 32768),
('S', 'T', 32, 65536),
('S', 'U', 4, 8192),
('S', 'U', 8, 16384),
('S', 'U', 16, 32768),
('S', 'U', 32, 65536)
)
SELECT 
 B.Tbspace 
,B.TBSPACETYPE	
,B.DATATYPE	
,B.PAGESIZE/1024 AS PAGESIZEK
,SUM(A.npages) as NPAGES
,SUM(A.fpages) as FPAGES 
,SUM(dec(floor(0.5+(A.npages * B.pagesize / (1024 * 1024 *1024))),9,0)) as VOLMIN_GO 
,SUM(dec(floor(0.5+(A.fpages * B.pagesize / (1024 * 1024 *1024))),9,0)) as VOLACTUAL_GO 
,CTE1.VOLMAXTBS
,100 * SUM(dec(floor(0.5+(A.fpages * B.pagesize / (1024 * 1024 *1024))),9,0)) / CTE1.VOLMAXTBS AS PCT_TBS
from syscat.tables A 
  inner join syscat.tablespaces B 
    on A.tbspace = B.tbspace
  LEFT OUTER JOIN CTE1
    ON     B.TBSPACETYPE = CTE1.TBSPACETYPE  
       AND B.DATATYPE = CTE1.DATATYPE
       AND B.PAGESIZE/1024 = CTE1.PAGESIZEK
where 1=1
group by 
   B.tbspace 
  ,B.TBSPACETYPE	
  ,B.DATATYPE	
  ,B.PAGESIZE/1024
  ,CTE1.VOLMAXTBS
order by B.TBSPACETYPE, B.DATATYPE,	B.Tbspace
for read only with ur
;

-----------------------------------------------------
-- §04 31 SYSCAT.COLUMNS * SYSCAT.TABLES calcul occupation n lignes d'une table
-- card: nb lignes selon stats
-- AVGLINLEN: taille d'une ligne en base, en Octets
-- TOTLIGNE_MO: taile de n lignes en Mo
-----------------------------------------------------
WITH CTE1 (TABSCHEMA, TABNAME, AVGLINLEN) AS (
SELECT
A.TABSCHEMA, 
A.TABNAME, 
sum(A.AVGCOLLEN)
FROM syscat.columns A
where 1=1   
--and A.tabschema = 'PRE1'
and A.tabname in (  'TWO504' )
GROUP BY A.TABSCHEMA, A.TABNAME
)
SELECT 
CTE1.*,
CTE1.AVGLINLEN * 1.3E6 / (1024*1024) AS TOTLIGNE_MO 
FROM CTE1 
ORDER BY CTE1.TABSCHEMA, CTE1.TABNAME
;


 -- $10_16 SYSIBMADM.SNAPTAB * SYSCAT.TABLESPACES : taille des données dans la base
 -- => pb: ne semble pas sortir les tbs des index des tables
SELECT
 sum( A.DATA_OBJECT_PAGES * B.PAGESIZE) AS DATA
,sum(A.INDEX_OBJECT_PAGES * B.PAGESIZE) AS INDEX 
FROM SYSIBMADM.SNAPTAB A
INNER JOIN SYSCAT.TABLESPACES B ON A.TBSP_ID = B.TBSPACEID
WHERE 1=1
--AND A.TAB_TYPE  = 'USER_TABLE'
FOR FETCH ONLY;

-- §10_18 SYSIBMADM.SNAPTAB * SYSCAT.TABLESPACES : taille des données par tbs
-- tbs data ( calcul data + index des tables)
-- => snapshot fait que sur les tables sort pas les tablespaces index des tables
SELECT
 B.TBSPACEID
,';' 
,B.TBSPACE
,coalesce(sum( A.DATA_OBJECT_PAGES * B.PAGESIZE), 0) AS DATA
,';'
,coalesce(sum(A.INDEX_OBJECT_PAGES * B.PAGESIZE), 0) AS INDEX
,';'
,coalesce(sum((A.DATA_OBJECT_PAGES + A.INDEX_OBJECT_PAGES) * B.PAGESIZE), 0) AS ALL
,';'
,coalesce(sum((A.DATA_OBJECT_PAGES + A.INDEX_OBJECT_PAGES) * B.PAGESIZE), 0) / (1024 * 1024 * 1024) AS ALL_GO
  
FROM SYSIBMADM.SNAPTAB A
INNER JOIN SYSCAT.TABLESPACES B ON A.TBSP_ID = B.TBSPACEID
WHERE 1=1
AND A.TAB_TYPE  = 'USER_TABLE'
AND B.TBSPACE NOT IN ('DBA_TBS', 'SYSTOOLSPACE') -- outils
GROUP BY B.TBSPACEID, B.TBSPACE
ORDER BY B.TBSPACE
FOR FETCH ONLY;

-----------------------------------------------------
-- SYSCAT.TABLES * SYSCAT.TABLESPACES / calcul taille de la base par TBS
-- VOLMINIMUM: volume données actives
-- VOLACTUAL: volume alloué total"
-----------------------------------------------------
SELECT 
 --'PFQW' as BASE,
  A.TBSPACE,
  sum(A.npages * B.pagesize) / (1024 * 1024) as VOL_MO,
  sum(A.npages * B.pagesize) / (1024 * 1024 * 1024) as VOL_GO
    
from syscat.tables A 
  inner join syscat.tablespaces B 
    on A.tbspace = B.tbspace 
where 1=1  
GROUP BY A.TBSPACE 
ORDER BY A.TBSPACE 
for read only with ur
; 

-----------------------------------------------------
-- SYSCAT.TABLES * SYSCAT.TABLESPACES / calcul taille de la base par tablespace
-- VOLMINIMUM: volume données actives
-- VOLACTUAL: volume alloué total"
-- ne marche pas si data partition
-----------------------------------------------------
SELECT 
 --'PFQW' as BASE,
   A.TBSPACE
  ,sum(A.npages * B.pagesize) / (1024 * 1024) as VOL_MO
  ,sum(A.npages * B.pagesize) / (1024 * 1024 * 1024) as VOL_GO
 -- ,sum(A.npages * B.pagesize) / (1024 * 1024 * 1024 * 1024) as VOL_TO
    
from syscat.tables A 
  inner join syscat.tablespaces B 
    on A.tbspace = B.tbspace 
where 1=1  
GROUP BY A.TBSPACE 
ORDER BY A.TBSPACE 
for read only with ur
; 
 
-----------------------------------------------------
-- SYSCAT.TABLES * SYSCAT.TABLESPACES / calcul taille de la base
-- VOLMINIMUM: volume données actives
-- VOLACTUAL: volume alloué total"
-----------------------------------------------------
SELECT 
 --'PFQW' as BASE,
--  sum(A.npages * B.pagesize) / (1024 * 1024) as VOLMINIMUM_MO,
--  sum(A.npages * B.pagesize) / (1024 * 1024) as VOLMINIMUM_MO1,
--  sum(A.npages * B.pagesize) /( 1024 * 1024 * 1024) as VOLMINIMUM_GO,
--  sum(A.fpages * B.pagesize) as VOLACTUAL_O,
--  sum(A.fpages * B.pagesize) / (1024 * 1024) as VOLACTUAL_MO,
--  sum(A.fpages * B.pagesize / (1024 * 1024 * 1024)) as VOLACTUAL_GO 
  sum((dec(A.npages)  / (1024 * 1024 * 1024)) * B.pagesize) VOLMINIMUM_GO1, -- si overflow
  sum((dec(A.fpages)  / (1024 * 1024 * 1024)) * B.pagesize) VOLACTUAL_GO1 -- si overflow
    
from syscat.tables A 
  inner join syscat.tablespaces B 
    on A.tbspace = B.tbspace 
where 1=1   
for read only with ur
; 

WITH CTE AS (
SELECT
--A.npages * B.pagesize AS cal1
--dec(A.npages * B.pagesize) AS cal1
( (A.npages  / (1024 * 1024 * 1024)) * B.pagesize  ) AS cal1,
( (dec(A.npages)  / (1024 * 1024 * 1024)) * B.pagesize  ) AS cal2,
 dec(A.npages) * B.pagesize / (1024 * 1024 * 1024)  AS cal3
from syscat.tables A 
  inner join syscat.tablespaces B 
    on A.tbspace = B.tbspace 
where 1=1   
)
SELECT 
sum(cal2),
sum(cal3)
 FROM CTE 
where 1=1   
for read only with ur
;  
 
 SELECT
 sum(A.TBSP_TOTAL_SIZE_KB)/(1024*1024) AS TBSP_TOTAL_SIZE_GO  
,sum(A.TBSP_USABLE_SIZE_KB)/(1024*1024) AS TBSP_USABLE_SIZE_GO
,sum(A.TBSP_USED_SIZE_KB)/(1024*1024) AS TBSP_USED_SIZE_GO
,sum(A.TBSP_FREE_SIZE_KB)/(1024*1024) AS TBSP_FREE_SIZE_GO
FROM SYSIBMADM.TBSP_UTILIZATION A
WHERE 1 = 1
AND A.TBSP_NAME like 'PERT!_%' escape '!'
--AND A.TBSP_NAME ='DMRO_201311'
AND A.TBSP_TYPE ='DMS'
FOR FETCH ONLY;
 
  
 SELECT
  SNAPSHOT_TIMESTAMP
, TBSP_NAME	 
, TBSP_ID	 
, TBSP_STATE 
, TBSP_PREFETCH_SIZE	
, TBSP_NUM_QUIESCERS	
, TBSP_STATE_CHANGE_OBJECT_ID 
, TBSP_STATE_CHANGE_TBSP_ID  
, TBSP_MIN_RECOVERY_TIME 
-- , TBSP_TOTAL_PAGE -- 9.7
, TBSP_USABLE_PAGES
, TBSP_USED_PAGES	 
, TBSP_FREE_PAGES	 
, TBSP_PENDING_FREE_PAGES
, TBSP_PAGE_TOP	
, REBALANCER_MODE	
, REBALANCER_EXTENTS_REMAINING
, REBALANCER_EXTENTS_PROCESSED
, REBALANCER_PRIORITY	 
, REBALANCER_START_TIME
, REBALANCER_RESTART_TIME 
, REBALANCER_LAST_EXTENT_MOVED
, TBSP_NUM_RANGES	
, TBSP_NUM_CONTAINERS 
, TBSP_INITIAL_SIZE	 
, TBSP_CURRENT_SIZE	 
, TBSP_MAX_SIZE
, TBSP_INCREASE_SIZE	 
, TBSP_INCREASE_SIZE_PERCENT 
, TBSP_LAST_RESIZE_TIME	
, TBSP_LAST_RESIZE_FAILED 
, DBPARTITIONNUM 
from SYSIBMADM.SNAPTBSP_PART 
WHERE 1 = 1
--AND TBSP_NAME LIKE '%SGE%'
order by TBSP_NAME, DBPARTITIONNUM 
for fetch only;
 
 
--------------------------------------------------------------------
-- §10_11 SYSIBMADM.SNAPTBSP_PART calcul volume par tablespace
--------------------------------------------------------------------
SELECT
-- A.TBSP_ID
A.TBSP_NAME
,B.PAGESIZE	/ 1024 AS PAGE
,sum(TBSP_USED_PAGES * B.PAGESIZE) / (1024 * 1024) as USED_SPACE_MO
,sum(A.TBSP_CURRENT_SIZE) / (1024 * 1024) as CURRENT_SIZE_MO
--,sum(A.TBSP_CURRENT_SIZE) / (1024 * 1024 * 1024) as CURRENT_SIZE_GO  	 
from SYSIBMADM.SNAPTBSP_PART A
INNER JOIN SYSCAT.TABLESPACES B ON (A.TBSP_ID = B.TBSPACEID)
WHERE 1 = 1
--AND TBSP_NAME LIKE 'GRRALM%'
group by 
--A.TBSP_ID
A.TBSP_NAME
,B.PAGESIZE	/ 1024
order by 
--TBSP_NAME
3 desc 
for fetch only;
 
--------------------------------------------------------------------
-- §10_11_01 SYSIBMADM.SNAPTBSP_PART calcul volume par ensemble de tablespaces
--------------------------------------------------------------------
SELECT
 sum(TBSP_USED_PAGES * B.PAGESIZE) / (1024 * 1024) as USED_SPACE_MO
,sum(TBSP_USED_PAGES * B.PAGESIZE) / (1024 * 1024 * 1024) as USED_SPACE_GO
,sum(A.TBSP_CURRENT_SIZE) / (1024 * 1024) as CURRENT_SIZE_MO
,sum(A.TBSP_CURRENT_SIZE) / (1024 * 1024 * 1024) as CURRENT_SIZE_GO  	 
from SYSIBMADM.SNAPTBSP_PART A
INNER JOIN SYSCAT.TABLESPACES B ON (A.TBSP_ID = B.TBSPACEID)
WHERE 1 = 1
AND TBSP_NAME LIKE 'GRRALM%'
for fetch only;
 
 
-------------------------------------------------------
-- §04_30_03 SYSIBMADM.ADMINTABINFO * SYSCAT.TABLES calcul volume taille objets table index LOB, format LARGE
-------------------------------------------------------
SELECT 
 A.TABSCHEMA
,A.TABNAME	
,B.CARD
,B.TBSPACE
,B.INDEX_TBSPACE
,B.LONG_TBSPACE
--,A.TABTYPE
--,A-.DBPARTITIONNUM
--,A.DATA_PARTITION_ID
--,A.DATA_OBJECT_L_SIZE
--,A.DATA_OBJECT_P_SIZE
,A.DATA_OBJECT_P_SIZE / (1024) AS DATA_OBJECT_P_SIZE_MO
--,A.DATA_OBJECT_P_SIZE / (1024 * 1024) AS DATA_OBJECT_P_SIZE_GO
--,A.INDEX_OBJECT_L_SIZE
--,A.INDEX_OBJECT_P_SIZE
,A.INDEX_OBJECT_P_SIZE / (1024) AS INDEX_OBJECT_P_SIZE_MO
--,A.INDEX_OBJECT_P_SIZE / (1024 * 1024) AS INDEX_OBJECT_P_SIZE_GO
--,A.LONG_OBJECT_L_SIZE	
--,A.LONG_OBJECT_P_SIZE	
,A.LONG_OBJECT_P_SIZE / (1024) AS LONG_OBJECT_P_SIZE_MO
--,A.LOB_OBJECT_L_SIZE	
--,A.LOB_OBJECT_P_SIZE	
,A.LOB_OBJECT_P_SIZE / (1024) AS LOB_OBJECT_P_SIZE_MO	
--,A.XML_OBJECT_L_SIZE	
--,A.XML_OBJECT_P_SIZE	
,A.XML_OBJECT_P_SIZE / (1024) AS XML_OBJECT_P_SIZE_MO
,(A.DATA_OBJECT_P_SIZE + A.INDEX_OBJECT_P_SIZE + A.LONG_OBJECT_P_SIZE + A.LOB_OBJECT_P_SIZE + A.XML_OBJECT_P_SIZE) / (1024*1024) AS TOT_P_SIZE_GO
--,A.LARGE_RIDS	
--,A.LARGE_SLOTS
FROM SYSIBMADM.ADMINTABINFO A
INNER JOIN SYSCAT.TABLES B ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME)
WHERE 1= 1
--AND A.TABSCHEMA = 'DB2OBI'
--AND A.TABNAME= 'S_AUDIT_ITEM'
--AND A.TABNAME IN ('S_CONTACT_XM', 'S_ASSET_XM')
ORDER BY 
(A.DATA_OBJECT_P_SIZE + A.INDEX_OBJECT_P_SIZE + A.LONG_OBJECT_P_SIZE + A.LOB_OBJECT_P_SIZE + A.XML_OBJECT_P_SIZE) DESC
--A.TABSCHEMA, A.TABNAME, A.DBPARTITIONNUM
FETCH FIRST 20 ROWS ONLY
WITH UR FOR FETCH ONLY;  
 
 
-------------------------------------------------------
-- §04_30_04 SYSIBMADM.ADMINTABINFO * SYSCAT.TABLES * SYSCAT.TABLESPACE calcul volume taille objets table index LOB, taille tbs
------------------------------------------------------- 
 SELECT 
 A.TABSCHEMA
,A.TABNAME	
,B.CARD
,B.TBSPACE
,C.PAGESIZE/1024 AS PAGESIZE_D 
,B.INDEX_TBSPACE
,D.PAGESIZE/1024 AS PAGESIZE_I 
,B.LONG_TBSPACE
,E.PAGESIZE/1024 AS PAGESIZE_L 
--,A.TABTYPE
--,A-.DBPARTITIONNUM
--,A.DATA_PARTITION_ID
--,A.DATA_OBJECT_L_SIZE
--,A.DATA_OBJECT_P_SIZE
,A.DATA_OBJECT_P_SIZE / (1024) AS DATA_OBJECT_P_SIZE_MO
--,A.DATA_OBJECT_P_SIZE / (1024 * 1024) AS DATA_OBJECT_P_SIZE_GO
--,A.INDEX_OBJECT_L_SIZE
--,A.INDEX_OBJECT_P_SIZE
,A.INDEX_OBJECT_P_SIZE / (1024) AS INDEX_OBJECT_P_SIZE_MO
--,A.INDEX_OBJECT_P_SIZE / (1024 * 1024) AS INDEX_OBJECT_P_SIZE_GO
--,A.LONG_OBJECT_L_SIZE	
--,A.LONG_OBJECT_P_SIZE	
,A.LONG_OBJECT_P_SIZE / (1024) AS LONG_OBJECT_P_SIZE_MO
--,A.LOB_OBJECT_L_SIZE	
--,A.LOB_OBJECT_P_SIZE	
,A.LOB_OBJECT_P_SIZE / (1024) AS LOB_OBJECT_P_SIZE_MO	
--,A.XML_OBJECT_L_SIZE	
--,A.XML_OBJECT_P_SIZE	
,A.XML_OBJECT_P_SIZE / (1024) AS XML_OBJECT_P_SIZE_MO
,(A.DATA_OBJECT_P_SIZE + A.INDEX_OBJECT_P_SIZE + A.LONG_OBJECT_P_SIZE + A.LOB_OBJECT_P_SIZE + A.XML_OBJECT_P_SIZE) / (1024*1024) AS TOT_P_SIZE_GO
--,A.LARGE_RIDS	
--,A.LARGE_SLOTS
FROM SYSIBMADM.ADMINTABINFO A
INNER JOIN SYSCAT.TABLES B ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME)
INNER JOIN SYSCAT.TABLESPACES C ON (B.TBSPACE = C.TBSPACE)
LEFT OUTER JOIN SYSCAT.TABLESPACES D ON (B.INDEX_TBSPACE = D.TBSPACE)
LEFT OUTER JOIN SYSCAT.TABLESPACES E ON (B.LONG_TBSPACE = E.TBSPACE)
WHERE 1= 1
--AND A.TABSCHEMA = 'DB2OBI'
--AND A.TABNAME= 'S_AUDIT_ITEM'
--AND A.TABNAME IN ('S_CONTACT_XM', 'S_ASSET_XM')
ORDER BY 
(A.DATA_OBJECT_P_SIZE + A.INDEX_OBJECT_P_SIZE + A.LONG_OBJECT_P_SIZE + A.LOB_OBJECT_P_SIZE + A.XML_OBJECT_P_SIZE) DESC
--A.TABSCHEMA, A.TABNAME, A.DBPARTITIONNUM
FETCH FIRST 20 ROWS ONLY
WITH UR FOR FETCH ONLY;  
 
-------------------------------------------------------
-- §04_30_05 SYSIBMADM.ADMINTABINFO * SYSCAT.TABLES * SYSCAT.TABLESPACE * MON_GET_TABLESPACE tables volume dat idx lob et des tbs correspondants
-- dure plusieurs minutes...
------------------------------------------------------- 
 SELECT 
 A.TABSCHEMA
,A.TABNAME	
,B.CARD
,B.TBSPACE
,F.TBSP_USED_PAGES * C.PAGESIZE / (1024*1024*1024) AS TBS_DAT_SIZE_GO
,C.PAGESIZE/1024 AS PAGESIZE_D 
,B.INDEX_TBSPACE
,coalesce(G.TBSP_USED_PAGES,F.TBSP_USED_PAGES) * coalesce(D.PAGESIZE,C.PAGESIZE) / (1024*1024*1024) AS TBS_I_SIZE_GO -- a défaut tbs dat
,D.PAGESIZE/1024 AS PAGESIZE_I 
,B.LONG_TBSPACE
,coalesce(H.TBSP_USED_PAGES,F.TBSP_USED_PAGES) * coalesce(E.PAGESIZE,C.PAGESIZE) / (1024*1024*1024) AS TBS_L_SIZE_GO -- a défaut tbs dat
,E.PAGESIZE/1024 AS PAGESIZE_L 
,A.DATA_OBJECT_P_SIZE / (1024) AS DATA_OBJECT_P_SIZE_MO
--,A.DATA_OBJECT_P_SIZE / (1024 * 1024) AS DATA_OBJECT_P_SIZE_GO
--,A.INDEX_OBJECT_L_SIZE
--,A.INDEX_OBJECT_P_SIZE
,A.INDEX_OBJECT_P_SIZE / (1024) AS INDEX_OBJECT_P_SIZE_MO
--,A.INDEX_OBJECT_P_SIZE / (1024 * 1024) AS INDEX_OBJECT_P_SIZE_GO
--,A.LONG_OBJECT_L_SIZE	
--,A.LONG_OBJECT_P_SIZE	
,A.LONG_OBJECT_P_SIZE / (1024) AS LONG_OBJECT_P_SIZE_MO
--,A.LOB_OBJECT_L_SIZE	
--,A.LOB_OBJECT_P_SIZE	
,A.LOB_OBJECT_P_SIZE / (1024) AS LOB_OBJECT_P_SIZE_MO	
--,A.XML_OBJECT_L_SIZE	
--,A.XML_OBJECT_P_SIZE	
,A.XML_OBJECT_P_SIZE / (1024) AS XML_OBJECT_P_SIZE_MO
,(A.LONG_OBJECT_P_SIZE + A.LOB_OBJECT_P_SIZE + A.XML_OBJECT_P_SIZE) / (1024*1024) AS TOT_LOB_SIZE_GO
,(A.DATA_OBJECT_P_SIZE + A.INDEX_OBJECT_P_SIZE + A.LONG_OBJECT_P_SIZE + A.LOB_OBJECT_P_SIZE + A.XML_OBJECT_P_SIZE) / (1024*1024) AS TOT_P_SIZE_GO
--,A.LARGE_RIDS	
--,A.LARGE_SLOTS
FROM SYSIBMADM.ADMINTABINFO A
INNER JOIN SYSCAT.TABLES B ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME)
INNER JOIN SYSCAT.TABLESPACES C ON (B.TBSPACE = C.TBSPACE)
INNER JOIN TABLE(MON_GET_TABLESPACE('',-2)) F ON (B.TBSPACE = F.TBSP_NAME)
LEFT JOIN TABLE(MON_GET_TABLESPACE('',-2)) G ON (B.INDEX_TBSPACE = G.TBSP_NAME)
LEFT JOIN TABLE(MON_GET_TABLESPACE('',-2)) H ON (B.LONG_TBSPACE = h.TBSP_NAME)
LEFT OUTER JOIN SYSCAT.TABLESPACES D ON (B.INDEX_TBSPACE = D.TBSPACE)
LEFT OUTER JOIN SYSCAT.TABLESPACES E ON (B.LONG_TBSPACE = E.TBSPACE)
WHERE 1= 1
AND (A.LONG_OBJECT_P_SIZE + A.LOB_OBJECT_P_SIZE + A.XML_OBJECT_P_SIZE) > 0  
AND A.TABSCHEMA not in ('SYSIBM')
--AND A.TABNAME= 'S_AUDIT_ITEM'
--AND A.TABNAME IN ('S_CONTACT_XM', 'S_ASSET_XM')
ORDER BY 
-- (A.DATA_OBJECT_P_SIZE + A.INDEX_OBJECT_P_SIZE + A.LONG_OBJECT_P_SIZE + A.LOB_OBJECT_P_SIZE + A.XML_OBJECT_P_SIZE) DESC
(A.LONG_OBJECT_P_SIZE + A.LOB_OBJECT_P_SIZE + A.XML_OBJECT_P_SIZE) DESC
--A.TABSCHEMA, A.TABNAME, A.DBPARTITIONNUM
FETCH FIRST 20 ROWS ONLY
WITH UR FOR FETCH ONLY;  
  
 
 
-------------------------------------------------------
-- §110_60 1x SYSIBMADM.ADMINTABINFO calcul volume taille objets table index LOB, format LARGE
-- taille totale objets table
-------------------------------------------------------
SELECT 
 A.TABSCHEMA
,A.TABNAME	
,(A.DATA_OBJECT_P_SIZE + A.INDEX_OBJECT_P_SIZE)/ (1024) AS TAB_SIZE_MO
FROM SYSIBMADM.ADMINTABINFO A
WHERE 1= 1
ORDER BY 
A.DATA_OBJECT_P_SIZE desc
WITH UR FOR FETCH ONLY;  
 
  
-------------------------------------------------------
-- §110_60 10 SYSIBMADM.ADMINTABINFO calcul volume taille objets somme par tablespace, RID et SLOT
-- LARGE_RID Y: tbs large et index convertis
-- LARGE_SLOT Y: tbs large et tables converties 
-------------------------------------------------------
SELECT 
 B.TBSPACE
,sum(A.DATA_OBJECT_P_SIZE) / (1024 * 1024) AS DATA_OBJECT_P_SIZE_GO
,sum(A.INDEX_OBJECT_P_SIZE) / (1024 * 1024) AS INDEX_OBJECT_P_SIZE_GO
,A.LARGE_RIDS	
,A.LARGE_SLOTS
,count(*) AS NB_TAB	
FROM SYSIBMADM.ADMINTABINFO A
INNER JOIN SYSCAT.TABLES B
   ON A.TABSCHEMA = B.TABSCHEMA
      AND A.TABNAME = B.TABNAME
WHERE 1= 1
--AND A.TABSCHEMA = 'SIEBEL'
GROUP BY 
B.TBSPACE
,A.LARGE_RIDS	
,A.LARGE_SLOTS
--ORDER BY 
--A.TABSCHEMA, A.TABNAME, A.DBPARTITIONNUM
--A.DATA_OBJECT_P_SIZE desc
WITH UR FOR FETCH ONLY;   
 
 
-------------------------------------------------------
-- §110_60 11 SYSIBMADM.ADMINTABINFO * SYSCAT.TABLES * SYSIBMADM.SNAPTBSP_PART
--   Calcul volume taille table et index somme par tablespace, RID et SLOT
-- LARGE_RID Y: tbs large et index convertis
-- LARGE_SLOT Y: tbs large et tables converties 
-------------------------------------------------------
SELECT
current date 
,B.TBSPACE 
,C.TBSP_TOTAL_PAGES
,C.TBSP_USED_PAGES	
,sum(A.DATA_OBJECT_P_SIZE) / (1024 * 1024) AS DATA_OBJECT_P_SIZE_GO
,sum(A.INDEX_OBJECT_P_SIZE) / (1024 * 1024) AS INDEX_OBJECT_P_SIZE_GO
,A.LARGE_RIDS	
,A.LARGE_SLOTS
,count(*) AS NB_TAB	
FROM SYSIBMADM.ADMINTABINFO A
INNER JOIN SYSCAT.TABLES B
   ON A.TABSCHEMA = B.TABSCHEMA
      AND A.TABNAME = B.TABNAME
INNER JOIN SYSIBMADM.SNAPTBSP_PART C  
   ON B.TBSPACEID = C.TBSP_ID
WHERE 1=1
--AND A.TABSCHEMA = 'SIEBEL'
GROUP BY
1 
,B.TBSPACE
,C.TBSP_TOTAL_PAGES
,C.TBSP_USED_PAGES
,A.LARGE_RIDS	
,A.LARGE_SLOTS
ORDER BY 
B.TBSPACE
,A.LARGE_RIDS	
,A.LARGE_SLOTS
WITH UR FOR FETCH ONLY;   
 
   SELECT *
 FROM SYSIBMADM.SNAPTBSP_PART 
 fetch first 10 rows only
 ;
 
 select * from SYSCAT.TABLES 
 WHERE TBSPACE = 'SIEBEL_4K_BIS2';

----------------------- 
-- §04_13_01 SYSCAT.COLUMNS calcul taille réelle d'une ligne de table pour calculer dans quelle taille de page elle tient 
-----------------------
with col (tabschema, tabname, rowsize) as ( 
   select
      tabschema
     ,tabname 
     ,sum( 
      case when typename = 'BIGINT'    then 8 
         when typename = 'CHARACTER' then length 
         when typename = 'DECIMAL'   then (length+scale)/2 
         when typename = 'DOUBLE'    then 8 
         when typename = 'INTEGER'   then 4 
         when typename = 'SMALLINT'  then 2 
         when typename = 'TIMESTAMP' then 10 
         when typename = 'VARCHAR'   then length 
         when typename = 'VARGRAPHIC' then 2 * length -- vérifer
         when typename in ('BLOB','CLOB') and length > 2147483647 then 312 
         when typename in ('BLOB','CLOB') and length > 1470000000 then 276 
         when typename in ('BLOB','CLOB') and length > 1070000000 then 252 
         when typename in ('BLOB','CLOB') and length >  536000000 then 220 
         when typename in ('BLOB','CLOB') and length >  134000000 then 196 
         when typename in ('BLOB','CLOB') and length >    4190000 then 164 
         when typename in ('BLOB','CLOB') and length >     524000 then 140 
         when typename in ('BLOB','CLOB') and length >      65536 then 116 
         when typename in ('BLOB','CLOB') and length >       8192 then  92 
         when typename in ('BLOB','CLOB') then 68 
      end ) as rowsize 
   from syscat.columns c 
   where 1=1
   group by tabschema, tabname ) 
,c2 (tabschema, tabname, card, size_mb, avgrowsize, rowsize, tbs, pagesize, pagesize_min ) as (   
select 
   char(t.tabschema,20) as schema
  ,char(t.tabname,40) as tab 
  ,int(t.card) as card 
  ,decimal(t.fpages*(ts.pagesize/1024.)/1024,7,1) size_mb 
  ,t.avgrowsize 
  ,col.rowsize 
  ,char(t.tbspace,20) tbs 
  ,ts.pagesize/1024 pagesize
  ,case when col.rowsize < 4*1024 then 4
        when col.rowsize < 8*1024 then 8
        when col.rowsize < 16*1024 then 16
        else 32
   end as pagesize_min -- taille de page min pour la table
from syscat.tables t 
  inner join syscat.tablespaces ts on (ts.tbspaceid = t.tbspaceid) 
  inner join col on (col.tabschema = t.tabschema and col.tabname = t.tabname) 
where 
t.type='T' 
and t.tabschema not in ('SYSCAT', 'SYSIBM', 'SYSTOOLS') 
and t.tabname not like 'EXPLAIN%' and t.tabname not like 'ADVISE%'
--AND col.rowsize > 16*1024  -- tables qui doivent être en 32 K
)
select * from c2
order by c2.rowsize desc, c2.tabschema, c2.tabname
;





 