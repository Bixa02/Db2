-- SYSCAT.TABLES tables et tablespaces
SELECT
substr(a.TABSCHEMA, 1 , 15) as SCHEMA, substr(a.TABNAME, 1 , 40) as TABNAME, 
a.type,
a.CARD,
a.TBSPACE,
a.INDEX_TBSPACE,
a.PARTITION_MODE,
a.CLUSTERED,
a.ACTIVE_BLOCKS
FROM SYSCAT.TABLES A
WHERE 1=1 
and a.type = 'T'
--and a.card > 1E3
--and a.card < 1E7
--and a.card > 0
and tabname like '%PNB%'
--AND a.TABSCHEMA in ('PIQSYS', 'CMWSYS', 'FQWSYS', 'FMWSYS')  
--and a.PARTITION_MODE = 'H'
and a.PARTITION_MODE <> 'H'
--and a.TBSPACE = 'CMW_DA16DN01'
--and a.TBSPACE like 'CAMP%' -- '%DP%'
--and a.TBSPACE = 'SGEWBRD'
ORDER BY 
--a.card desc
a.TBSPACE, a.TABSCHEMA, a.TABNAME 
FETCH FIRST 1000 ROWS ONLY
FOR FETCH ONLY;

-- SYSCAT.TABLES tables et tablespaces
SELECT
count(*) NB_TAB, 
a.TBSPACE,
a.INDEX_TBSPACE
FROM SYSCAT.TABLES A
WHERE 1=1 
and a.type = 'T'
--and a.card > 1E5
--and a.card < 1E4
and a.card > 0
--and tabname like '%PAR%'
AND a.TABSCHEMA in ('PIQSYS', 'CMWSYS', 'FQWSYS', 'FMWSYS')  
--and a.PARTITION_MODE = 'H'
--and a.PARTITION_MODE <> 'H'
and a.TBSPACE like '%DP%' -- '%DP%'
GROUP BY 
a.TBSPACE,
a.INDEX_TBSPACE
ORDER BY 
a.TBSPACE 
FETCH FIRST 1000 ROWS ONLY
FOR FETCH ONLY;

-- SYSCAT.TABLESPACES liste tablespace
select 
 CHAR(a.TBSPACE ,20) as TBSPACE
 ,a.OWNER
,a.OWNERTYPE	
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
--AND a.TBSPACE like 'D%'
--AND a.TBSPACE = 'TECH_DA16DN01' 
 --AND a.DATATYPE = 'U' 
--and a.TBSPACETYPE <> 'D'
--and a.TBSPACETYPE = 'D' 
--AND a.DBPGNAME = 'DPG_00_00'
ORDER BY a.TBSPACE
for fetch only;
; 

--  SYSCAT.TABLESPACES
select SUBSTR(b.TBSPACE,1 ,20) as TBSPACE, b.CREATE_TIME , b.TBSPACEID ,  b.TBSPACETYPE , b.DATATYPE
from  SYSIBM.systablespaces b
where 1 = 1
--and b.TBSPACETYPE <> 'D'
and B.DATATYPE = 'U'  
--and b.tbspace like '%FI%'
--and b.tbspace =  'SYSTOOLSTMPSPACE' --'USERSPACE1' 
order by  b.tbspace
FOR FETCH ONLY;

--  SYSCAT.TABLESPACES
select *
from  SYSIBM.systablespaces b
where 1 = 1
--and b.TBSPACETYPE <> 'D'
and B.DATATYPE = 'U'  
--and b.tbspace like '%FI%'
--and b.tbspace =  'SYSTOOLSTMPSPACE' --'USERSPACE1' 
order by  b.tbspace
FOR FETCH ONLY;


-- derniers tablespaces créés
select 
 TBSPACE
,OWNER
,OWNERTYPE	
,CREATE_TIME
,TBSPACETYPE	
,DATATYPE	
,DBPGNAME		
,BUFFERPOOLID
,REMARKS	
FROM SYSCAT.TABLESPACES
WHERE  1 = 1 
ORDER BY CREATE_TIME DESC
fetch first 100 rows only
for fetch only;
;


--  SYSCAT.TABLESPACES
select 
 TBSPACE
,OWNER
,OWNERTYPE	
,CREATE_TIME
,TBSPACEID		
,TBSPACETYPE	
,DATATYPE	
,EXTENTSIZE
,PREFETCHSIZE
,OVERHEAD	 	
,TRANSFERRATE
,PAGESIZE		
,DBPGNAME		
,BUFFERPOOLID
,DROP_RECOVERY
,REMARKS	
FROM SYSCAT.TABLESPACES
WHERE  1 = 1 
--AND DATATYPE =  'D' -- 'U' 
--AND DBPGNAME = 'DPG_00_00'
ORDER BY TBSPACE
for fetch only;
; 


select 
current server as BASE
, TBSPACE
,OWNER
,CREATE_TIME
,TBSPACETYPE	
,DATATYPE	
,PAGESIZE		
,DBPGNAME		
,BUFFERPOOLID
FROM SYSCAT.TABLESPACES
WHERE  1 = 1 
AND DATATYPE = 'U' 
ORDER BY TBSPACE
for fetch only;
 
select 
current server as BASE 
, TBSPACE
,OWNER
,CREATE_TIME
,TBSPACETYPE	
,DATATYPE	
,PAGESIZE		
,DBPGNAME		
,BUFFERPOOLID
FROM SYSCAT.TABLESPACES
WHERE  1 = 1 
AND DATATYPE = 'U' 
ORDER BY TBSPACE
for fetch only;


select 
 TBSPACE
,OWNER
,OWNERTYPE	
,CREATE_TIME
,TBSPACEID		
,TBSPACETYPE	
,DATATYPE	
,EXTENTSIZE
,PREFETCHSIZE
,OVERHEAD	 	
,TRANSFERRATE
,PAGESIZE		
,DBPGNAME		
,BUFFERPOOLID
,DROP_RECOVERY
,REMARKS	
FROM SYSCAT.TABLESPACES
WHERE  1 = 1 

;

-------------------------------------------------------
-- Â§10_20 SYSIBMADM.CONTAINER_UTILIZATION vue administative sur containers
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


-----------------------
-- §10_17 SYSIBMADM.SNAPTBSP_PART tablespaces pas en autoextent
-----------------------
SELECT *
from SYSIBMADM.SNAPTBSP_PART 
WHERE 1 = 1
--AND TBSP_NAME LIKE '%SGE%'
AND TBSP_MAX_SIZE is not null AND TBSP_MAX_SIZE <> -1
order by TBSP_NAME, DBPARTITIONNUM 
for fetch only;

----
ALTER TABLESPACE S04K01 INCREASESIZE 5 PERCENT MAXSIZE NONE;
ALTER TABLESPACE S32K01 INCREASESIZE 5 PERCENT MAXSIZE NONE;





