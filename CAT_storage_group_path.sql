
-- §16 STORAGE ---------------------------------------
-------------------------------------------
-- §16_00 STORAGE GROUP SYSCAT.STOGROUPS v10.1
-------------------------------------------
-- SGNAME	VARCHAR (128)	 	Name of the storage group.
-- SGID	INTEGER	 	Identifier for the storage group.
-- OWNER	VARCHAR (128)	 	Authorization ID of the owner of the storage group.
-- CREATE_TIME	TIMESTAMP	 	Time at which the storage group was created.
-- DEFAULTSG	CHAR (1)	 	Indicates whether the storage group is the default storage group.
-- OVERHEAD	DOUBLE	 	Controller overhead and disk seek and latency time, in milliseconds (average for the storage paths in this storage group)
-- DEVICEREADRATE	DOUBLE	 	Read transfer rate of the device, in megabytes per second (average for the storage paths in this storage group)
-- DATATAG	SMALLINT	 	Tag to identify data stored in this storage group. Valid user-specified range is 1 through 9; 0 indicates no data tag is specified.
-------------------------------------------
SELECT 
 SGNAME
,SGID
,OWNER
,CREATE_TIME
,DEFAULTSG
,OVERHEAD
,DEVICEREADRATE
,DATATAG
from SYSCAT.STOGROUPS
ORDER BY DEFAULTSG, SGNAME;

SELECT 
 substr(SGNAME,1,20) AS SGNAME 
,SGID
,substr(OWNER,1,20) AS OWNER
,CREATE_TIME
,DEFAULTSG
,CAST(OVERHEAD AS DECIMAL (6,3)) AS OVERHEAD 
,CAST(DEVICEREADRATE AS DECIMAL (6,2)) AS DEVICEREADRATE 
,DATATAG
from SYSCAT.STOGROUPS
ORDER BY DEFAULTSG, SGNAME;

-- SGNAME               SGID        OWNER                CREATE_TIME                DEFAULTSG OVERHEAD DEVICEREADRATE DATATAG
-- -------------------- ----------- -------------------- -------------------------- --------- -------- -------------- -------
-- IBMSTOGROUP                    0 SYSIBM               2014-04-28-16.09.19.671988 Y            6.725         100.00       0

-------------------------------------------------------
-- §16_10 STORAGE GROUP SYSCAT.STOGROUPS SYSCAT.TABLESPACES cohérence OVERHEAD TRANSFERRATE niveau SG et TBS
-------------------------------------------------------
SELECT 
 substr(B.SGNAME,1,20) AS SGNAME 
,B.DEVICEREADRATE AS DEVICEREADRATE_SG  
,B.OVERHEAD AS OVERHEAD_SG
,A.TRANSFERRATE AS TRANSFERRATE_TBS  
,A.OVERHEAD AS OVERHEAD_TBS
,count(*) AS NB_TBS
FROM SYSCAT.TABLESPACES A
INNER JOIN SYSCAT.STOGROUPS B ON (A.SGID = B.SGID)
WHERE 1 = 1 
group by 
substr(B.SGNAME,1,20) 
,B.DEVICEREADRATE
,B.OVERHEAD
,A.TRANSFERRATE
,A.OVERHEAD 
order by 1, A.TRANSFERRATE
;

-- SGNAME               DEVICEREADRATE_SG        OVERHEAD_SG              TRANSFERRATE_TBS         OVERHEAD_TBS             NB_TBS
-- -------------------- ------------------------ ------------------------ ------------------------ ------------------------ -----------
-- IBMSTOGROUP            +1.00000000000000E+002   +6.72500000000000E+000   -1.00000000000000E+000   -1.00000000000000E+000           8
-- IBMSTOGROUP            +1.00000000000000E+002   +6.72500000000000E+000   +2.00000000000000E+000   +5.00000000000000E+000           1

-------------------------------------------------------
-- §16_50 STORAGE PATH  SYSIBMADM.SNAPSTORAGE_PATHS (>= V9.7)
-------------------------------------------------------
select
*
from SYSIBMADM.SNAPSTORAGE_PATHS
;

-- SNAPSHOT_TIMESTAMP         DB_NAME  DB_STORAGE_PATH            DB_STORAGE_PATH_WITH_DPE DBPARTITIONNUM DB_STORAGE_PATH_STATE FS_ID               FS_TOTAL_SIZE FS_USED_SIZE STO_PATH_FREE_SIZE
-- -------------------------- -------- -------------------------- ------------------------ -------------- --------------------- ------------------- ------------- ------------ ------------------
-- 2017-01-06 13:47:48.247742 NETDB    /db2datrec/data/inet/netdb NULL                                  0 IN_USE                9223372191473598465    5368709120   2016993280         3284606976


-------------------------------------------------------
-- §16_51 STORAGE PATH ADMIN_GET_STORAGE_PATHS list of automatic storage paths for each database storage group (>= V10)
-------------------------------------------------------
-- The ADMIN_GET_STORAGE_PATHS table function returns a list of automatic storage paths for each database storage group, 
-- including file system information for each storage path.
-- STORAGE_GROUP_NAME	VARCHAR(128)	storage_group_name - Storage group name
-- STORAGE_GROUP_ID	INTEGER	storage_group_id - Storage group identifier
-- DBPARTITIONNUM	SMALLINT	dbpartitionnum - Database partition number
-- DB_STORAGE_PATH	VARCHAR(256)	db_storage_path - Automatic storage path
-- DB_STORAGE_PATH_WITH_DPE	VARCHAR(256)	db_storage_path_with_dpe - Database storage path with database partition expression
-- DB_STORAGE_PATH_STATE	VARCHAR(16)	db_storage_path_state - Storage path state
-- 	IN_USE
-- 	NOT_IN_USE
-- 	DROP_PENDING
-- DB_STORAGE_PATH_ID	BIGINT	db_storage_path_id - Storage path identifier
-- FS_ID	VARCHAR(22)	fs_id - Unique file system identification number
-- FS_TOTAL_SIZE	BIGINT	fs_total_size - Total size of a file system
-- FS_USED_SIZE	BIGINT	fs_used_size - Amount of space used on a file system
-- STO_PATH_FREE_SIZE	BIGINT	sto_path_free_size - Automatic Storage path free space
-------------------------------------------------------
SELECT 
 STORAGE_GROUP_NAME
,STORAGE_GROUP_ID
,DBPARTITIONNUM
,DB_STORAGE_PATH
,DB_STORAGE_PATH_WITH_DPE
,DB_STORAGE_PATH_STATE
,DB_STORAGE_PATH_ID
,FS_ID
,FS_TOTAL_SIZE/(1024*1024) AS FS_TOT_SIZE_MO
,FS_TOTAL_SIZE/(1024*1024*1024) AS FS_TOTAL_SIZE_GO
,FS_USED_SIZE/(1024*1024) AS FS_USED_SIZE_MO
,FS_USED_SIZE/(1024*1024*1024) AS FS_USED_SIZE_GO
,STO_PATH_FREE_SIZE/(1024*1024) AS STO_PATH_FREE_SIZE_MO
,STO_PATH_FREE_SIZE/(1024*1024*1024) AS STO_PATH_FREE_SIZE_GO
FROM TABLE(ADMIN_GET_STORAGE_PATHS('',-1))
WHERE 1=1
ORDER BY STORAGE_GROUP_NAME;

-- pour affichage avec colonnes réduites
SELECT 
 SUBSTR(STORAGE_GROUP_NAME, 1, 30) AS STORAGE_GROUP_NAME
,DBPARTITIONNUM
,SUBSTR(DB_STORAGE_PATH, 1, 50) AS DB_STORAGE_PATH
,DB_STORAGE_PATH_STATE AS STATE
,CAST(FS_TOTAL_SIZE/(1024*1024*1024) AS SMALLINT) AS FS_TOTAL_GO
,CAST(FS_USED_SIZE/(1024*1024*1024) AS SMALLINT) AS FS_USED_GO
,CAST(STO_PATH_FREE_SIZE/(1024*1024*1024) AS SMALLINT) AS STO_PATH_FREE_GO
FROM TABLE(ADMIN_GET_STORAGE_PATHS('',-1))
WHERE 1=1
ORDER BY STORAGE_GROUP_NAME;
