
-- SELECT INST_NAME, SERVICE_LEVEL FROM SYSIBMADM.ENV_INST_INFO;


-----------------------
-- §10 SYSCAT.TABLESPACES / toutes colonnes
----------------------- 
-- TBSPACE	 	Name of the table space.
-- OWNER		 	Authorization ID under which the table space was created.
-- OWNERTYPE	
--   S = The owner is the system
--   U = The owner is an individual user
-- CREATE_TIME		 	Time at which the table space was created.
-- TBSPACEID		 	Identifier for the table space.
-- TBSPACETYPE	 	Type of table space.
--   D = Database-managed space
--   S = System-managed space
-- DATATYPE	CHAR (1)	 	Type of data that can be stored in this table space.
--   A = All types of permanent data; regular table space
--   L = All types of permanent data; large table space
--   T = System temporary tables only
--   U = Declared temporary tables only
-- EXTENTSIZE		 	Size of each extent, in pages of size PAGESIZE. This many pages are written to one container in the table space before switching to the next container.
-- PREFETCHSIZE		 	Number of pages of size PAGESIZE to be read when prefetching is performed; -1 when AUTOMATIC.
-- OVERHEAD	 	Controller overhead and disk seek and latency time, in milliseconds (average for the containers in this table space).
-- TRANSFERRATE		 	Time to read one page of size PAGESIZE into the buffer (average for the containers in this table space).
-- PAGESIZE		 	Size (in bytes) of pages in this table space.
-- DBPGNAME		 	Name of the database partition group that is associated with this table space.
-- BUFFERPOOLID		 	Identifier for the buffer pool that is used by this table space (1 indicates the default buffer pool).
-- DROP_RECOVERY		 	Indicates whether or not tables in this table space can be recovered after a drop table operation.
--   N = Tables are not recoverable
--   Y = Tables are recoverable
-- REMARKS			User-provided comments, or null.
----------------------- 
select 
 a.TBSPACE
,a.OWNER
,a.OWNERTYPE	
,a.PAGESIZE		
,a.CREATE_TIME
,a.TBSPACEID		
,a.TBSPACETYPE	
,a.DATATYPE	
,a.EXTENTSIZE
,a.PREFETCHSIZE
,a.OVERHEAD	 	
,a.TRANSFERRATE
,a.DBPGNAME		
,a.BUFFERPOOLID
,a.DROP_RECOVERY
,a.REMARKS	
FROM SYSCAT.TABLESPACES A
WHERE  1 = 1 
--AND DATATYPE = 'U' 
--AND DBPGNAME = 'DPG_00_00'
-- AND TBSPACE IN ('IX_DOC_QUOTE', 'SIEBEL_TS_DATA_16K', 'SIEBEL_TS_LONG')
and  a.DATATYPE = 'T' -- System temporary tables only
ORDER BY a.TBSPACETYPE, a.TBSPACE
for fetch only;
; 

-- MON_GET_TABLESPACE
SELECT
 A.TBSP_NAME
,A.TBSP_ID
,A.MEMBER
,A.TBSP_TYPE
,A.TBSP_CONTENT_TYPE
,A.TBSP_PAGE_SIZE
,A.TBSP_EXTENT_SIZE	
,A.TBSP_PREFETCH_SIZE
,A.TBSP_STATE
,A.TBSP_USED_PAGES
,A.TBSP_FREE_PAGES
,A.TBSP_USABLE_PAGES
,A.TBSP_TOTAL_PAGES
,A.TBSP_PENDING_FREE_PAGES
,A.TBSP_PAGE_TOP
,A.TBSP_MAX_PAGE_TOP
,A.RECLAIMABLE_SPACE_ENABLED
FROM TABLE(MON_GET_TABLESPACE('',-2)) AS A
WHERE 1=1
--AND A.RECLAIMABLE_SPACE_ENABLED = 0
--AND A.TBSP_STATE <> 'NORMAL'
ORDER BY A.TBSP_CONTENT_TYPE
--ORDER BY A.TBSP_NAME, A.MEMBER
;

-------------------------------------------------------
-- §10_18 SYSIBMADM.TBSP_UTILIZATION table space configuration and utilization information.
-------------------------------------------------------
--  SNAPSHOT_TIMESTAMP	TIMESTAMP	snapshot_timestamp - Snapshot timestamp monitor element
--  TBSP_ID	BIGINT	tablespace_id - Table space identification
--  TBSP_NAME	VARCHAR(128)	tablespace_name - Table space name
--  TBSP_TYPE	VARCHAR(10)	tablespace_type - Table space type
--  TBSP_CONTENT_TYPE	VARCHAR(10)	tablespace_content_type - Table space content type
--  TBSP_CREATE_TIME	TIMESTAMP	Creation time of the table space.
--  TBSP_STATE	VARCHAR(256)	tablespace_state - Table space state
--  TBSP_TOTAL_SIZE_KB	BIGINT	The total size of the table space in KB, calculated as total_pages*pagesize/1024.
--  TBSP_USABLE_SIZE_KB	BIGINT	The total usable size of the table space in KB, calculated as usable_pages*pagesize/1024.
--  TBSP_USED_SIZE_KB	BIGINT	The total used size of the table space in KB, calculated as used_pages*pagesize/1024.
--  TBSP_FREE_SIZE_KB	BIGINT	The total available size of the table space in KB, calculated as free_pages*pagesize/1024.
--  TBSP_UTILIZATION_PERCENT	BIGINT	The utilization of the table space as a percentage. Calculated as (used_pages/usable_pages)*100, if usable_pages is available. Otherwise, -1 will be displayed.
--  TBSP_TOTAL_PAGES	BIGINT	tablespace_total_pages - Total pages in table space
--  TBSP_USABLE_PAGES	BIGINT	tablespace_usable_pages - Usable pages in table space
--  TBSP_USED_PAGES	BIGINT	tablespace_used_pages - Used pages in table space
--  TBSP_FREE_PAGES	BIGINT	tablespace_free_pages - Free pages in table space
--  TBSP_PAGE_TOP	BIGINT	tablespace_page_top - Table space high water mark
--  TBSP_PAGE_SIZE	INTEGER	tablespace_page_size - Table space page size
--  TBSP_EXTENT_SIZE	INTEGER	tablespace_extent_size - Table space extent size
--  TBSP_PREFETCH_SIZE	BIGINT	tablespace_prefetch_size - Table space prefetch size
--  TBSP_MAX_SIZE	BIGINT	tablespace_max_size - Maximum table space size => -1 si autoexent
--  TBSP_INCREASE_SIZE	BIGINT	tablespace_increase_size - Increase size in bytes
--  TBSP_INCREASE_SIZE_PERCENT	SMALLINT	tablespace_increase_size_percent - Increase size by percent
--  TBSP_LAST_RESIZE_TIME	TIMESTAMP	tablespace_last_resize_time - Time of last successful resize
--  TBSP_LAST_RESIZE_FAILED	SMALLINT	tablespace_last_resize_failed - Last resize attempt failed
--  TBSP_USING_AUTO_STORAGE	SMALLINT	tablespace_using_auto_storage - Table space enabled for automatic storage 0/1
--  TBSP_AUTO_RESIZE_ENABLED	SMALLINT	tablespace_auto_resize_enabled - Table space automatic resizing enabled
--  DBPGNAME	VARCHAR(128)	Name of the database partition group for the table space.
--  TBSP_NUM_CONTAINERS	BIGINT	tablespace_num_containers - Number of containers in table space
--  REMARKS	VARCHAR(254)	User-provided comment.
--  DBPARTITIONNUM	SMALLINT	The database partition from which the data was retrieved for this row.
-------------------------------------------------------
SELECT
 A.TBSP_ID
,A.TBSP_NAME
,A.TBSP_TYPE
,A.TBSP_CONTENT_TYPE
,A.TBSP_CREATE_TIME
,A.TBSP_STATE	
,A.TBSP_TOTAL_SIZE_KB
,A.TBSP_USABLE_SIZE_KB
,A.TBSP_USED_SIZE_KB
,A.TBSP_FREE_SIZE_KB
,A.TBSP_UTILIZATION_PERCENT
,A.TBSP_TOTAL_PAGES
,A.TBSP_USABLE_PAGES
,A.TBSP_USED_PAGES
,A.TBSP_FREE_PAGES
,A.TBSP_PAGE_TOP
,A.TBSP_PAGE_SIZE
,A.TBSP_EXTENT_SIZE
,A.TBSP_PREFETCH_SIZE
,A.TBSP_MAX_SIZE
,A.TBSP_INCREASE_SIZE
,A.TBSP_INCREASE_SIZE_PERCENT
,A.TBSP_LAST_RESIZE_TIME
,A.TBSP_LAST_RESIZE_FAILED
,A.TBSP_USING_AUTO_STORAGE
,A.TBSP_AUTO_RESIZE_ENABLED
,A.DBPGNAME
,A.TBSP_NUM_CONTAINERS
,A.REMARKS
,A.DBPARTITIONNUM
FROM SYSIBMADM.TBSP_UTILIZATION A
WHERE 1 = 1
--AND A.TBSP_NAME like 'PRES_2F%'
--AND A.TBSP_NAME ='DMRO_201311'
AND A.TBSP_TYPE ='DMS'
AND (A.TBSP_MAX_SIZE <> -1 -- tbs avec taille limités
OR A.TBSP_AUTO_RESIZE_ENABLED <> 1 ) -- tbs pas en autoextent
-- AND A.TBSP_INCREASE_SIZE_PERCENT IS NULL
--AND TBSP_USING_AUTO_STORAGE = 1  -- tbs en automatic storage 0/1
ORDER BY A.TBSP_NAME, A.DBPARTITIONNUM
FOR FETCH ONLY;

-- tbs pas en autoextent ou tbs avec taille limitée
SELECT
 A.TBSP_NAME
,A.TBSP_TYPE
,A.TBSP_CONTENT_TYPE
,A.TBSP_TOTAL_SIZE_KB
,A.TBSP_USABLE_SIZE_KB
,A.TBSP_USED_SIZE_KB
,A.TBSP_FREE_SIZE_KB
,A.TBSP_UTILIZATION_PERCENT
,A.TBSP_MAX_SIZE
,A.TBSP_AUTO_RESIZE_ENABLED
FROM SYSIBMADM.TBSP_UTILIZATION A
WHERE 1 = 1
AND A.TBSP_TYPE ='DMS'
AND (A.TBSP_MAX_SIZE <> -1 -- tbs avec taille limitée
OR A.TBSP_AUTO_RESIZE_ENABLED <> 1 
--OR A.TBSP_NAME IN ('SIEBEL_IDX', 'SIEBEL_IDX_3', 'SIEBEL_IDX_BIS2')
) -- tbs pas en autoextent
ORDER BY A.TBSP_NAME, A.DBPARTITIONNUM
FOR FETCH ONLY;


-- $10_13 tablespaces = état des tbs
select 
 *
from SYSIBMADM.SNAPTBSP_PART 
WHERE 1 = 1
AND TBSP_STATE <> 'NORMAL'
order by TBSP_NAME 
for fetch only;

-- $10_14 SYSIBMADM.SNAPTBSP_PART colonnes utiles / calcul % occupation 
SELECT
  TBSP_NAME	 
, TBSP_ID
, DBPARTITIONNUM	 
, TBSP_STATE 
, TBSP_USABLE_PAGES
, TBSP_USED_PAGES	 
, TBSP_FREE_PAGES	 
, TBSP_PENDING_FREE_PAGES
, TBSP_PAGE_TOP
, TBSP_CURRENT_SIZE
, TBSP_NUM_CONTAINERS	
, TBSP_NUM_RANGES	
, TBSP_PREFETCH_SIZE 
, TBSP_INITIAL_SIZE	 
, TBSP_MAX_SIZE	
,CASE WHEN TBSP_USABLE_PAGES = 0 --  % occupé / utilisable
   THEN 100 
   ELSE CAST( (100 * (CAST (TBSP_USED_PAGES AS DECIMAL(18, 2)) / TBSP_USABLE_PAGES)) AS DECIMAL(5,2)) 
 END  AS PCT_USED_USABLE
from SYSIBMADM.SNAPTBSP_PART 
WHERE 1 = 1
--AND TBSP_NAME LIKE 'PRES_2%'
--AND TBSP_NAME = 'S04K01'
--AND TBSP_USABLE_PAGES = 0
--AND CAST( (100 * (CAST (TBSP_USED_PAGES AS DECIMAL(18, 2)) / TBSP_USABLE_PAGES)) AS DECIMAL(5,2)) > 90 
order by
TBSP_NAME, DBPARTITIONNUM, 
CASE WHEN TBSP_USABLE_PAGES = 0 --  % occupé / utilisable
   THEN 100 
   ELSE CAST( (100 * (CAST (TBSP_USED_PAGES AS DECIMAL(18, 2)) / TBSP_USABLE_PAGES)) AS DECIMAL(5,2)) 
 END  desc
for fetch only;

-------------------------------------------------------
-- §10_20 SYSIBMADM.CONTAINER_UTILIZATION vue administative sur containers
-------------------------------------------------------
-- The CONTAINER_UTILIZATION administrative view returns information about table space containers and utilization rates. 
-- The view is an SQL interface for the LIST TABLESPACE CONTAINERS CLP command.
-- 
-- SNAPSHOT_TIMESTAMP		The date and time that the snapshot was taken.
-- TBSP_NAME		tablespace_name - Table space name
-- TBSP_ID		tablespace_id - Table space identification
-- CONTAINER_NAME		container_name - Container name
-- CONTAINER_ID		container_id - Container identification
-- CONTAINER_TYPE		container_type - Container type
--   DISK_EXTENT_TAG
--   DISK_PAGE_TAG
--   FILE_EXTENT_TAG
--   FILE_PAGE_TAG
--   PATH
-- TOTAL_PAGES		container_total_pages - Total pages in container
-- USABLE_PAGES		container_usable_pages - Usable pages in container
-- ACCESSIBLE		container_accessible - Accessibility of container
-- STRIPE_SET		container_stripe_set - Stripe set
-- FS_ID		fs_id - Unique file system identification number
-- FS_TOTAL_SIZE_KB		fs_total_size - Total size of a file system . This interface returns the value in KB.
-- FS_USED_SIZE_KB		fs_used_size - Amount of space used on a file system . This interface returns the value in KB.
-- DBPARTITIONNUM		The database partition from which the data was retrieved for this row.
-------------------------------------------------------
SELECT
 A.SNAPSHOT_TIMESTAMP
,A.TBSP_NAME
,A.TBSP_ID	
,A.CONTAINER_NAME
,A.CONTAINER_ID		
,A.CONTAINER_TYPE	
,A.TOTAL_PAGES
,A.USABLE_PAGES
,A.ACCESSIBLE		
,A.STRIPE_SET		
,A.FS_ID	
,A.FS_TOTAL_SIZE_KB	
,A.FS_USED_SIZE_KB	
,A.DBPARTITIONNUM		
FROM SYSIBMADM.CONTAINER_UTILIZATION A
WHERE 1 = 1
AND TBSP_NAME like 'PRES_2F%'
ORDER BY A.TBSP_NAME, A.DBPARTITIONNUM, A.CONTAINER_NAME
FOR FETCH ONLY;

----------------------------------------------
-- §500_52 GENERATION alter tablespace: homogénéisation paramètres TRANSFERRATE OVERHEAD 
----------------------------------------------
-- recherche si paramètres TRANSFERRATE, OVERHEAD homogènes
SELECT TRANSFERRATE, OVERHEAD, count(*) 
FROM SYSCAT.TABLESPACES WHERE 1 = 1 
group by TRANSFERRATE, OVERHEAD
order by 3
;

--db2 -x "SELECT 'ALTER TABLESPACE ' || TBSPACE || ' TRANSFERRATE 0.18 OVERHEAD 12.67;' FROM SYSCAT.TABLESPACES WHERE TRANSFERRATE <> 0.18 OR OVERHEAD <> 12.67" | tee altertbs.ddl
-- 9.7
--db2 -x "SELECT 'ALTER TABLESPACE ' || TBSPACE || ' TRANSFERRATE 0.06 OVERHEAD 7.5;' FROM SYSCAT.TABLESPACES WHERE TRANSFERRATE <> 0.06 OR OVERHEAD <> 7.5" | tee altertbs.ddl
--db2 -tvf altertbs.ddl

--SELECT 'ALTER TABLESPACE ' || TBSPACE || ' TRANSFERRATE 0.06 OVERHEAD 7.5;' FROM SYSCAT.TABLESPACES WHERE TRANSFERRATE <> 0.06 OR OVERHEAD <> 7.5 ;


----------------------------------------------
-- §500_53 GENERATION alter tablespace: mettre en autoresize les tbs pas déjà en AUTORESIZE via SYSIBMADM.TBSP_UTILIZATION 
----------------------------------------------
SELECT
'ALTER TABLESPACE ' || A.TBSP_NAME || ' AUTORESIZE YES INCREASESIZE 5 PERCENT;'
FROM SYSIBMADM.TBSP_UTILIZATION A
WHERE 1 = 1
--AND A.TBSP_NAME like 'TS%'
AND A.TBSP_TYPE ='DMS'
AND A.TBSP_AUTO_RESIZE_ENABLED = 0
AND A.TBSP_INCREASE_SIZE_PERCENT IS NULL
ORDER BY A.TBSP_NAME, A.DBPARTITIONNUM
FOR FETCH ONLY;

----------------------------------------------
-- §500_54 GENERATION alter tablespace DPF: diminution taille allouée à HWM + 10 %, avec un minimum de 250 pages 
-- si taille allouée > 1.5 HWW
----------------------------------------------
SELECT 
'ALTER TABLESPACE ' || A.TBSP_NAME || ' RESIZE (ALL ' 
|| DIGITS(max(250, CAST((A.TBSP_PAGE_TOP / A.TBSP_NUM_CONTAINERS) * 1.1 as BIGINT))) 
|| ') ON DBPARTITIONNUMS (' || DIGITS(A.DBPARTITIONNUM) || ');'
|| '-- TBSP_TOTAL_PAGES: ' || DIGITS(A.TBSP_TOTAL_PAGES)
FROM SYSIBMADM.TBSP_UTILIZATION A
WHERE 1 = 1
AND A.TBSP_NAME ='DMRO_201311'
AND A.TBSP_NAME NOT IN ('SYSCATSPACE', 'SYSTOOLSPACE')
AND A.TBSP_TYPE ='DMS'
AND TBSP_USING_AUTO_STORAGE = 0  
AND A.TBSP_TOTAL_PAGES > 1.5 * A.TBSP_PAGE_TOP
AND (TBSP_LAST_RESIZE_TIME < current timestamp - 1 day OR  A.TBSP_TOTAL_PAGES <> 250) -- ne pas rejouer si déjà traité avec valeur max 
ORDER BY A.TBSP_NAME, A.DBPARTITIONNUM
FOR FETCH ONLY;

--ALTER TABLESPACE DMREG_DATA RESIZE (ALL 0000000000000000250) ON DBPARTITIONNUMS (00001);

----------------------------------------------
-- §500_51_20 GENERATION alter tablespace: mettre en AUTOMATIC STORAGE 
----------------------------------------------
SELECT
'ALTER TABLESPACE ' || A.TBSP_NAME || ' MANAGED BY AUTOMATIC STORAGE;'
FROM SYSIBMADM.TBSP_UTILIZATION A
WHERE 1 = 1
--AND A.TBSP_NAME like 'TS%'
AND A.TBSP_TYPE ='DMS'
AND A.TBSP_USING_AUTO_STORAGE = 0  -- tbs en automatic storage 0/1
and A.TBSP_CONTENT_TYPE in ('ANY', 'LARGE')
ORDER BY A.TBSP_NAME, A.DBPARTITIONNUM
FOR FETCH ONLY;


----------------------------------------------
-- §10_04_B SYSCAT.TABLES, SYSCAT.TABLESPACES, SYSCAT.BUFFERPOOLS 
-- recherche cohérence des tablespaces permanents, temporaires user, système, bufferpool 
-- Pour chaque taille de page de table il faut:
--  un tablespace temporaire système pour les tris et reorg
--  au moins un bufferpool
-- Il faut au moins un tablespace temporaire USER pour les tables session (pas nécessaire d'en avoir un par taille de page)  
----------------------------------------------
-- <> tailles de pages utilisé par des tables
WITH CTE1 (TYPE, PAGESIZE, TBSPACE) AS
(
SELECT DISTINCT 'TBS PERMANENT', B.PAGESIZE, B.TBSPACE
FROM SYSCAT.TABLES A
INNER JOIN SYSCAT.TABLESPACES B ON (A.TBSPACE = B.TBSPACE)
)
,CTE2 (TYPE, PAGESIZE, TBSPACE) AS
(
SELECT 'TBS SYSTEM TEMP', A.PAGESIZE, A.TBSPACE
FROM SYSCAT.TABLESPACES A
WHERE A.DATATYPE = 'T'
)
,CTE3 (TYPE, PAGESIZE, TBSPACE) AS
(
SELECT 'TBS USER TEMP', A.PAGESIZE, A.TBSPACE
FROM SYSCAT.TABLESPACES A
WHERE A.DATATYPE = 'U'
)
,CTE4 (TYPE, PAGESIZE, BPNAME) AS
(
SELECT 'BP', A.PAGESIZE, A.BPNAME
FROM SYSCAT.BUFFERPOOLS A
)
SELECT * FROM CTE1
UNION
SELECT * FROM CTE2
UNION
SELECT * FROM CTE3
UNION
SELECT * FROM CTE4
ORDER BY  2,1,3
;

select b.bpname, b.pagesize
from SYSCAT.BUFFERPOOLS b
where 1 = 1
-- and b.bpname like 'CMWD_REF%'
order by b.bpname, b.pagesize
 FOR FETCH ONLY;

---------------------------------------------
-- §10_04_10 SYSCAT.TABLES * SYSCAT.TABLESPACES tablespaces réellement utilisés par des tables, index et LOB + ceux pas utilisés
---------------------------------------------
WITH 
CTE1 (TYPE, TBSPACE, NB) -- tbs utilisés par tables, index et LOB 
AS (
SELECT 
'T', TBSPACE, COUNT(*)
FROM SYSCAT.TABLES
WHERE TYPE = 'T'
GROUP BY TBSPACE
UNION
SELECT 
'I', INDEX_TBSPACE, COUNT(*)
FROM SYSCAT.TABLES
WHERE TYPE = 'T' 
AND INDEX_TBSPACE IS NOT NULL
GROUP BY INDEX_TBSPACE
UNION
SELECT 
'L', LONG_TBSPACE, COUNT(*) 
FROM SYSCAT.TABLES
WHERE TYPE = 'T'
AND LONG_TBSPACE IS NOT NULL
GROUP BY LONG_TBSPACE
)
,
CTE2 (TYPE, TBSPACE, NB) -- CTE1 + tbs pas utilisés  
AS (
SELECT CTE1.TYPE, CTE1.TBSPACE, CTE1.NB  
FROM CTE1
UNION
SELECT -- tbs inutilisés
'NULL', B.TBSPACE, 0
FROM SYSCAT.TABLESPACES B
WHERE
B.DATATYPE IN ('A', 'L')
AND NOT EXISTS ( SELECT 1 FROM CTE1
WHERE CTE1.TBSPACE = B.TBSPACE) 
) 
-- jointure CTE2 *  SYSCAT.TABLESPACES
SELECT CTE2.*, B.* 
FROM CTE2
INNER JOIN SYSCAT.TABLESPACES B ON (CTE2.TBSPACE = B.TBSPACE)
ORDER BY 1,2
 ;
 
  
----------------------------------------------
-- §10_04_15 SYSCAT.TABLES * SYSCAT.COLUMNS recherche si colonnes LOB sur des tables sans tablespace de LOB / détail par colonne
----------------------------------------------
SELECT --@exclude@
 substr(A.TABSCHEMA,1,20) AS TABSCHEMA
,substr(A.TABNAME,1,30) AS TABNAME
,substr(A.TBSPACE,1,30) AS TBSPACE
,substr(A.INDEX_TBSPACE,1,30) AS INDEX_TBSPACE
,substr(A.LONG_TBSPACE,1,30) AS LONG_TBSPACE
,substr(C.TYPENAME,1,10) AS TYPENAME 
,substr(C.COLNAME,1,30) AS COLNAME 
,A.CARD
FROM SYSCAT.COLUMNS C
INNER JOIN SYSCAT.TABLES A
ON (A.TABSCHEMA = C.TABSCHEMA AND A.TABNAME = C.TABNAME) 
WHERE 1 = 1
AND A.LONG_TBSPACE is NULL
AND A.TYPE = 'T'
AND C.TYPENAME IN ('BLOB', 'CLOB', 'DBCLOB', 'XML')
AND A.TABSCHEMA NOT IN ('SYSIBMADM', 'SYSIBM', 'SYSTOOLS', 'SYSCAT')
AND A.TABNAME NOT LIKE 'ADVISE!_%' escape '!'
AND A.TABNAME NOT LIKE 'EXPLAIN!_%' escape '!'
ORDER BY A.TABSCHEMA, A.TABNAME, C.COLNAME 
for read only with ur;

-------------------------------------------------------
-- §10_04_16 SYSCAT.TABLES * SYSCAT.COLUMNS recherche si colonnes LOB sur des tables sans tablespace de LOB
-------------------------------------------------------
SELECT --@exclude@
 substr(A.TABSCHEMA,1,20) AS TABSCHEMA
,substr(A.TABNAME,1,30) AS TABNAME
,substr(A.TBSPACE,1,30) AS TBSPACE
,substr(A.INDEX_TBSPACE,1,30) AS INDEX_TBSPACE
,A.CARD
FROM SYSCAT.TABLES A
WHERE 1 = 1
AND A.LONG_TBSPACE is NULL
AND A.TYPE = 'T'
AND A.TABSCHEMA NOT IN ('SYSIBMADM', 'SYSIBM', 'SYSTOOLS', 'SYSCAT')
AND A.TABNAME NOT LIKE 'ADVISE!_%' escape '!'
AND A.TABNAME NOT LIKE 'EXPLAIN!_%' escape '!'
AND EXISTS ( SELECT 1 FROM SYSCAT.COLUMNS C
WHERE
A.TABSCHEMA = C.TABSCHEMA AND A.TABNAME = C.TABNAME
AND C.TYPENAME IN ('BLOB', 'CLOB', 'DBCLOB', 'XML')
)
ORDER BY A.TABSCHEMA, A.TABNAME 
for read only with ur;

-- tables et tablespace associés
SELECT
 A.TABSCHEMA
,A.TABNAME
,A.TBSPACE
,A.INDEX_TBSPACE
,A.LONG_TBSPACE
FROM SYSCAT.TABLES A
WHERE 1=1
AND A.TYPE = 'T'
AND A.TABSCHEMA NOT IN ('SYSIBMADM', 'SYSIBM', 'SYSTOOLS', 'SYSCAT')
AND A.TABNAME NOT LIKE 'ADVISE!_%' escape '!'
AND A.TABNAME NOT LIKE 'EXPLAIN!_%' escape '!'
ORDER BY A.TABSCHEMA, A.TABNAME;

-- nb tables par schéma et tbspace data sans tablespace d'index
SELECT
 count(*) AS NB_TAB
,A.TABSCHEMA
,A.TBSPACE
FROM SYSCAT.TABLES A
WHERE 1=1
AND A.TYPE = 'T'
AND A.TABSCHEMA NOT IN ('SYSIBMADM', 'SYSIBM', 'SYSTOOLS', 'SYSCAT')
AND A.TABNAME NOT LIKE 'ADVISE!_%' escape '!'
AND A.TABNAME NOT LIKE 'EXPLAIN!_%' escape '!'
AND A.INDEX_TBSPACE IS NULL
GROUP BY A.TABSCHEMA, A.TBSPACE
ORDER BY A.TABSCHEMA, A.TBSPACE;

-----------------------------------------------
-- différents tbs par type
-- TBSPACETYPE	 	Type of table space.
--   D = Database-managed space
--   S = System-managed space
-- DATATYPE	CHAR (1)	 	Type of data that can be stored in this table space.
--   A = All types of permanent data; regular table space
--   L = All types of permanent data; large table space
--   T = System temporary tables only
--   U = Declared temporary tables only
-----------------------------------------------
select 
 a.TBSPACE
,a.CREATE_TIME
,a.TBSPACEID		
,a.TBSPACETYPE	
,a.DATATYPE	
,a.EXTENTSIZE
,a.PREFETCHSIZE
,a.OVERHEAD	 	
,a.TRANSFERRATE
,a.PAGESIZE		
,a.DBPGNAME		
,a.BUFFERPOOLID
,a.DROP_RECOVERY
,a.REMARKS	
FROM SYSCAT.TABLESPACES A
WHERE  1 = 1 
AND DATATYPE = 'T' 
AND A.PAGESIZE = 8192	
--AND DBPGNAME = 'DPG_00_00'
ORDER BY a.TBSPACETYPE, a.DATATYPE, a.TBSPACE
for fetch only;
; 




