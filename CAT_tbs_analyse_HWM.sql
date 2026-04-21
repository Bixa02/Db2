

-- requête pour tbs pas en automatic storage
-- calcul nouvelle allocation par container : max de (HWM + 10 %, 250 pages, 10% taille allouée) + 1 extent
-- si taille allouée > 1.5 HWM et nb total de pages > 250 * nb containers
-- Cas tbs reclaimable mais pas en automatic storage 

SELECT
(A.TBSP_TOTAL_PAGES - A.TBSP_USABLE_PAGES) / A.TBSP_NUM_CONTAINERS AS DELTA
 ,max(CAST((A.TBSP_PAGE_TOP / A.TBSP_NUM_CONTAINERS) * 1.1 as BIGINT)
       ,250 / A.TBSP_NUM_CONTAINERS
       ,CAST(A.TBSP_TOTAL_PAGES * 0.1 as BIGINT)) + CAST(A.TBSP_EXTENT_SIZE as BIGINT) AS CAL1 
FROM SYSIBMADM.TBSP_UTILIZATION A
INNER JOIN TABLE(MON_GET_TABLESPACE('',-2)) AS B
ON (A.TBSP_ID = B.TBSP_ID AND B.MEMBER = 0)
WHERE 1 = 1
AND B.RECLAIMABLE_SPACE_ENABLED = 1  -- tbs avec réduction HWM possible par LOWER HIGH WATER MARK
AND A.TBSP_NAME NOT IN ('SYSCATSPACE', 'SYSTOOLSPACE')
AND A.TBSP_TYPE ='DMS'
AND A.TBSP_USING_AUTO_STORAGE = 0  -- pas automatic storage
AND A.TBSP_TOTAL_PAGES > 1.5 * A.TBSP_PAGE_TOP -- taille allouée > 1.5 HWM 
AND A.TBSP_TOTAL_PAGES > (250 * A.TBSP_NUM_CONTAINERS) -- on ne diminue pas les tbs de moins de 250 pages / container
ORDER BY A.TBSP_NAME
FOR FETCH ONLY
; 




SELECT
'ALTER TABLESPACE ' || trim(A.TBSP_NAME) || ' LOWER HIGH WATER MARK;'
concat chr(10) concat -- saut de ligne unix
'ALTER TABLESPACE ' || trim(A.TBSP_NAME) || ' RESIZE (ALL ' 
|| max(CAST(A.TBSP_EXTENT_SIZE + (A.TBSP_PAGE_TOP / A.TBSP_NUM_CONTAINERS) * 1.1 as BIGINT)
       ,A.TBSP_EXTENT_SIZE + (250 / A.TBSP_NUM_CONTAINERS)
       ,CAST(A.TBSP_EXTENT_SIZE + A.TBSP_TOTAL_PAGES * 0.1 as BIGINT)) || ');'
FROM SYSIBMADM.TBSP_UTILIZATION A
INNER JOIN TABLE(MON_GET_TABLESPACE('',-2)) AS B
ON (A.TBSP_ID = B.TBSP_ID AND B.MEMBER = 0)
WHERE 1 = 1
AND B.RECLAIMABLE_SPACE_ENABLED = 1  -- tbs avec réduction HWM possible par LOWER HIGH WATER MARK
AND A.TBSP_NAME NOT IN ('SYSCATSPACE', 'SYSTOOLSPACE')
AND A.TBSP_TYPE ='DMS'
AND A.TBSP_USING_AUTO_STORAGE = 0  -- pas automatic storage
AND A.TBSP_TOTAL_PAGES > 1.5 * A.TBSP_PAGE_TOP -- taille allouée > 1.5 HWM 
AND A.TBSP_TOTAL_PAGES > (250 * A.TBSP_NUM_CONTAINERS) -- on ne diminue pas les tbs de moins de 250 pages / container
ORDER BY A.TBSP_NAME
FOR FETCH ONLY
; 


ALTER TABLESPACE USERSPACE1 LOWER HIGH WATER MARK;
ALTER TABLESPACE USERSPACE1 REDUCE MAX;



-- 9.5 pour les tablespaces des tables d'un schéma
SELECT
TBSP_NAME,
--TBSP_TOTAL_SIZE_KB,
--TBSP_USABLE_SIZE_KB, 
--TBSP_USED_SIZE_KB,
--TBSP_FREE_SIZE_KB,
TBSP_UTILIZATION_PERCENT,
TBSP_TOTAL_PAGES,
TBSP_USABLE_PAGES,
TBSP_USED_PAGES ,
TBSP_FREE_PAGES,
TBSP_PAGE_TOP
FROM SYSIBMADM.TBSP_UTILIZATION A
WHERE 1 = 1
AND A.TBSP_ID IN ( SELECT B.TBSPACEID 
FROM SYSCAT.TABLES AS B
WHERE B.TABSCHEMA = 'ADMIN')
ORDER BY A.TBSP_NAME
FOR FETCH ONLY
; 

SELECT
A.*
FROM SYSIBMADM.TBSP_UTILIZATION A
WHERE 1 = 1
AND A.TBSP_ID IN ( SELECT B.TBSPACEID 
FROM SYSCAT.TABLES AS B
WHERE B.TABSCHEMA = 'ADMIN')
ORDER BY A.TBSP_NAME
FOR FETCH ONLY
; 



-------------------------------------------------------
-- recherche Hight Water Mark de tablespaces
-------------------------------------------------------
SELECT INST_NAME, SERVICE_LEVEL FROM SYSIBMADM.ENV_INST_INFO; -- vérif niveau db2
--SELECT * FROM SYSIBMADM.ENV_INST_INFO; -- vérif niveau db2

-------------------------------------------------------
-- §10_18 SYSIBMADM.TBSP_UTILIZATION table space configuration and utilization information.
-------------------------------------------------------
--  SNAPSHOT_TIMESTAMP	TIMESTAMP	snapshot_timestamp - Snapshot timestamp monitor element
--  TBSP_ID	BIGINT	tablespace_id - Table space identification
--  TBSP_NAME	VARCHAR(128)	tablespace_name - Table space name
--  TBSP_TYPE	VARCHAR(10)	tablespace_type - Table space type
--                             SMS
--                             DMS
--  TBSP_CONTENT_TYPE	VARCHAR(10)	tablespace_content_type - Table space content type
--                             ANY 
--                             LARGE
--                             SYSTEMP
--                             USRTEMP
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
--  TBSP_MAX_SIZE	BIGINT	tablespace_max_size - Maximum table space size
--  TBSP_INCREASE_SIZE	BIGINT	tablespace_increase_size - Increase size in bytes
--  TBSP_INCREASE_SIZE_PERCENT	SMALLINT	tablespace_increase_size_percent - Increase size by percent
--  TBSP_LAST_RESIZE_TIME	TIMESTAMP	tablespace_last_resize_time - Time of last successful resize
--  TBSP_LAST_RESIZE_FAILED	SMALLINT	tablespace_last_resize_failed - Last resize attempt failed
--  TBSP_USING_AUTO_STORAGE	SMALLINT	tablespace_using_auto_storage - Table space enabled for automatic storage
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
,A.TBSP_PAGE_TOP   -- HMW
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
--AND A.TBSP_TYPE ='DMS'
--AND A.TBSP_INCREASE_SIZE_PERCENT IS NULL
--AND TBSP_NAME = 'TSSOC1DT'
--AND TBSP_NAME = 'IS_GRP_JOIN_GRP'
--AND TBSP_USING_AUTO_STORAGE = 1
--AND (A.TBSP_MAX_SIZE <> -1 -- tbs avec taille limitée
--OR A.TBSP_AUTO_RESIZE_ENABLED <> 1 ) -- tbs pas en autoextent
ORDER BY A.TBSP_NAME, A.DBPARTITIONNUM
FOR FETCH ONLY;


--------------------------------------------------------------------
-- §10_14 SYSIBMADM.SNAPTBSP_PART colonnes utiles / calcul % occupation 
--------------------------------------------------------------------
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
-- §10_20 SYSIBMADM.CONTAINER_UTILIZATION vue administrative sur containers >= 9.5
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
--AND TBSP_NAME like 'PRES_2F%'
ORDER BY A.TBSP_NAME, A.DBPARTITIONNUM, A.CONTAINER_NAME
FOR FETCH ONLY;

-------------------------------------------------------
-- §120_06_02 MON_GET_TABLESPACE: tbs avec réduction HWM possible par LOWER HIGH WATER MARK 
-------------------------------------------------------
SELECT varchar(tbsp_name, 30) as tbsp_name, 
                  member, 
                  tbsp_type, 
                  RECLAIMABLE_SPACE_ENABLED 
FROM TABLE(MON_GET_TABLESPACE('',-2)) AS t 
WHERE RECLAIMABLE_SPACE_ENABLED = 1
ORDER BY tbsp_name;

-------------------------------------------------------
-- §500_51_21 GENERATION alter tablespace LOWER HIGH WATER MARK et REDUCE MAX (TBSP_UTILIZATION * MON_GET_TABLESPACE)
--  pour les tbs avec RECLAIMABLE STORAGE et AUTOMATIC STORAGE
-- TODO: prévoir le cas RECLAIMABLE STORAGE et pas AUTOMATIC STORAGE: avec calcul du REDUCE
-- prérequis: réorganiser les tables pour libérer des pages.
-- 1) baisser la HWM         :
--ALTER TABLESPACE USERSPACE1 LOWER HIGH WATER MARK;
-- 2) récupérer l'allocation : 
--ALTER TABLESPACE USERSPACE1 REDUCE MAX;
-------------------------------------------------------
SELECT 
--'ALTER TABLESPACE ' || trim(A.tbsp_name) || ' LOWER HIGH WATER MARK;' -- étape 1
'ALTER TABLESPACE ' || trim(A.tbsp_name) || ' REDUCE MAX;' -- étape 2
FROM TABLE(MON_GET_TABLESPACE('',-2)) AS A 
WHERE RECLAIMABLE_SPACE_ENABLED = 1  -- tbs avec réduction HWM possible par LOWER HIGH WATER MARK
AND TBSP_USING_AUTO_STORAGE  = 1 
AND  A.TBSP_NAME NOT IN ('SYSCATSPACE', 'SYSTOOLSPACE')
ORDER BY A.tbsp_name;

-------------------------------------------------------
-- §120_07_00 MON_GET_EXTENT_MOVEMENT_STATUS: suivi opération LOWER HIGH WATER MARK en cours
-- l'opération "ALTER TABLESPACE <tbspace> LOWER HIGH WATER MARK" est lancée en tâche de fond 
-- The MON_GET_EXTENT_MOVEMENT_STATUS table function returns the status of the extent movement operation
-- si pas de mouvement en cours CURRENT_EXTENT = -1
-------------------------------------------------------
-- TBSP_NAME	VARCHAR(128)	tablespace_name - Table space name
-- TBSP_ID	BIGINT	tablespace_id - Table space identifier
-- MEMBER	SMALLINT	member - Member from which this information was collected.
-- CURRENT_EXTENT	INTEGER	current_extent - Current extent being moved
-- LAST_EXTENT	INTEGER	last_extent - Last extent moved
-- NUM_EXTENTS_MOVED	INTEGER	num_extents_moved - Number of extents moved so far during this extent movement operation
-- NUM_EXTENTS_LEFT	INTEGER	num_extents_left - Number of extents left to move during this extent movement operation
-- TOTAL_MOVE_TIME	BIGINT	total_move_time - Total move time for all extents moved (in milliseconds)
-------------------------------------------------------
SELECT * 
FROM TABLE(SYSPROC.MON_GET_EXTENT_MOVEMENT_STATUS('', -1))
WHERE 1 = 1
--AND TBSP_NAME = 'USERSPACE1'
AND CURRENT_EXTENT <> -1 -- en cours
;

-- TBSP_NAME TBSP_ID MEMBER CURRENT_EXTENT LAST_EXTENT NUM_EXTENTS_MOVED NUM_EXTENTS_LEFT TOTAL_MOVE_TIME ADDITIONAL_DETAILS
--  --------- ------- ------ -------------- ----------- ----------------- ---------------- --------------- ------------------
-- TS_D_TRAV      24      0          62710       62711             27755            18987          243673 NULL              


SELECT count(*)  
FROM TABLE(SYSPROC.MON_GET_EXTENT_MOVEMENT_STATUS('', -1))
WHERE CURRENT_EXTENT <> -1 -- en cours
;

----------------------------------------------
-- §500_51_15 GENERATION alter tablespace: diminution taille allouée (pas automatic storage) au max de:
-- calcul nouvelle allocation par container : max de (HWM + 10 %, 250 pages, 10% taille allouée) 
-- si taille allouée > 1.5 HWM et nb total de pages > 250 * nb containers
-- Cas tbs reclaimable mais pas en automatic storage 
-- ----------------------------------------------
SELECT
'ALTER TABLESPACE ' || trim(A.TBSP_NAME) || ' LOWER HIGH WATER MARK;'
concat chr(10) concat -- saut de ligne unix
'ALTER TABLESPACE ' || trim(A.TBSP_NAME) || ' RESIZE (ALL ' 
|| max(CAST((A.TBSP_PAGE_TOP / A.TBSP_NUM_CONTAINERS) * 1.1 as BIGINT)
       ,250 / A.TBSP_NUM_CONTAINERS
       ,CAST(A.TBSP_TOTAL_PAGES * 0.1 as BIGINT)) || ');' 
FROM SYSIBMADM.TBSP_UTILIZATION A
INNER JOIN TABLE(MON_GET_TABLESPACE('',-2)) AS B
ON (A.TBSP_ID = B.TBSP_ID AND B.MEMBER = 0)
WHERE 1 = 1
AND B.RECLAIMABLE_SPACE_ENABLED = 1  -- tbs avec réduction HWM possible par LOWER HIGH WATER MARK
AND A.TBSP_NAME NOT IN ('SYSCATSPACE', 'SYSTOOLSPACE')
AND A.TBSP_TYPE ='DMS'
AND A.TBSP_USING_AUTO_STORAGE = 0  -- pas automatic storage
AND A.TBSP_TOTAL_PAGES > 1.5 * A.TBSP_PAGE_TOP -- taille allouée > 1.5 HWM 
AND A.TBSP_TOTAL_PAGES > (250 * A.TBSP_NUM_CONTAINERS) -- on ne diminue pas les tbs de moins de 250 pages / container
--ORDER BY A.TBSP_TOTAL_PAGES desc
ORDER BY A.TBSP_NAME, A.DBPARTITIONNUM
FOR FETCH ONLY;



SELECT
A.*
,CAST((A.TBSP_PAGE_TOP / A.TBSP_NUM_CONTAINERS) * 1.1 as BIGINT) AS max1
,250 / A.TBSP_NUM_CONTAINERS as max2
,CAST(A.TBSP_TOTAL_PAGES * 0.1 as BIGINT) AS max3
,max(CAST((A.TBSP_PAGE_TOP / A.TBSP_NUM_CONTAINERS) * 1.1 as BIGINT)
       ,250 / A.TBSP_NUM_CONTAINERS
       ,CAST(A.TBSP_TOTAL_PAGES * 0.1 as BIGINT)) AS MAX 
FROM SYSIBMADM.TBSP_UTILIZATION A
WHERE 1 = 1
AND A.TBSP_NAME NOT IN ('SYSCATSPACE', 'SYSTOOLSPACE')
AND A.TBSP_TYPE ='DMS'
AND TBSP_USING_AUTO_STORAGE = 0  -- pas automatic storage
AND A.TBSP_TOTAL_PAGES > 1.5 * A.TBSP_PAGE_TOP -- taille allouée > 1.5 HWM 
--AND A.TBSP_TOTAL_PAGES > (250 * A.TBSP_NUM_CONTAINERS) -- on ne diminue pas les tbs de mois de 250 pages / container
--AND A.TBSP_NAME = 'TS_T_ISTA_EBICS'
ORDER BY TBSP_TOTAL_PAGES desc
--ORDER BY A.TBSP_NAME, A.DBPARTITIONNUM
FOR FETCH ONLY;
 
-- verif si tbs RECLAMAIBLE
SELECT
A.*, B.RECLAIMABLE_SPACE_ENABLED
,CAST((A.TBSP_PAGE_TOP / A.TBSP_NUM_CONTAINERS) * 1.1 as BIGINT) AS max1
,250 / A.TBSP_NUM_CONTAINERS as max2
,CAST(A.TBSP_TOTAL_PAGES * 0.1 as BIGINT) AS max3
,max(CAST((A.TBSP_PAGE_TOP / A.TBSP_NUM_CONTAINERS) * 1.1 as BIGINT)
       ,250 / A.TBSP_NUM_CONTAINERS
       ,CAST(A.TBSP_TOTAL_PAGES * 0.1 as BIGINT)) AS MAX 
FROM SYSIBMADM.TBSP_UTILIZATION A
INNER JOIN TABLE(MON_GET_TABLESPACE('',-2)) AS B
ON (A.TBSP_ID = B.TBSP_ID AND B.MEMBER = 0)
WHERE 1 = 1
AND A.TBSP_NAME NOT IN ('SYSCATSPACE', 'SYSTOOLSPACE')
AND A.TBSP_TYPE ='DMS'
AND A.TBSP_USING_AUTO_STORAGE = 0  -- pas automatic storage
AND A.TBSP_TOTAL_PAGES > 1.5 * A.TBSP_PAGE_TOP -- taille allouée > 1.5 HWM 
AND A.TBSP_TOTAL_PAGES > (250 * A.TBSP_NUM_CONTAINERS) -- on ne diminue pas les tbs de mois de 250 pages / container
--AND A.TBSP_NAME = 'TS_T_ISTA_EBICS'
ORDER BY A.TBSP_TOTAL_PAGES desc
--ORDER BY A.TBSP_NAME, A.DBPARTITIONNUM
FOR FETCH ONLY;
 


SELECT 
'ALTER TABLESPACE ' || A.TBSPACE || ' RESIZE (ALL 2000);' 
FROM SYSCAT.TABLESPACES A 
WHERE 1 = 1
--AND A.TBSPACE like 'OPE%DA%' 
WITH UR;

SELECT * 
FROM TABLE(SYSPROC.MON_GET_EXTENT_MOVEMENT_STATUS('', -1))
WHERE 1 = 1
AND CURRENT_EXTENT <> -1 -- en cours
--AND TBSP_NAME = 'USERSPACE1'
;

-- verif taille avant et après
select current timestamp as time, DB_SIZE/(1024*1024) AS DB_SIZE_MO, DB_SIZE/(1024*1024*1024) AS DB_SIZE_GO, DB_CAPACITY/(1024*1024) AS DB_CAPACITY_MO, DB_CAPACITY/(1024*1024*1024) AS DB_CAPACITY_GO from systools.STMG_DBSIZE_INFO;
--TIME                       DB_SIZE_MO DB_SIZE_GO DB_CAPACITY_MO DB_CAPACITY_GO
-- -------------------------- ---------- ---------- -------------- --------------
-- 2018-03-09 08:45:58.579466    2151861       2101        2686895           2623
-- 2018-03-09 12:30:57.378525    2151861       2101        2686895           2623


--------------
-- 1 )traitement LOWER HIGH WATER MARK pour tous TBS RECLAIMABLE
SELECT 
'ALTER TABLESPACE ' || trim(tbsp_name) || ' LOWER HIGH WATER MARK;'
FROM TABLE(MON_GET_TABLESPACE('',-2)) AS A 
WHERE RECLAIMABLE_SPACE_ENABLED = 1  -- tbs avec réduction HWM possible par LOWER HIGH WATER MARK
AND  A.TBSP_NAME NOT IN ('SYSCATSPACE', 'SYSTOOLSPACE')
ORDER BY A.tbsp_name
FOR FETCH ONLY
;

--# 2.1) requête pour tbs en automatic storage
SELECT 
'ALTER TABLESPACE ' || trim(tbsp_name) || ' REDUCE MAX;' 
FROM TABLE(MON_GET_TABLESPACE('',-2)) AS A 
WHERE RECLAIMABLE_SPACE_ENABLED = 1  -- tbs avec réduction HWM possible par LOWER HIGH WATER MARK
AND TBSP_USING_AUTO_STORAGE  = 1 
AND  A.TBSP_NAME NOT IN ('SYSCATSPACE', 'SYSTOOLSPACE')
ORDER BY A.tbsp_name
FOR FETCH ONLY
;
-----------------------



select count (*) from SIEBEL.S_APP_VER where '$' > '/';





