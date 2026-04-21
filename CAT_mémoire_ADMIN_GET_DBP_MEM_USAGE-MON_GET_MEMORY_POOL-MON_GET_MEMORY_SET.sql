
------------------------------------------------------------------
-- §120_30_00 ADMIN_GET_DBP_MEM_USAGE table function - Get total memory consumption for instance
------------------------------------------------------------------
-- DBPARTITIONNUM		  The database partition number from which memory usage statistics is retrieved.
-- MAX_PARTITION_MEM	  The maximum amount of instance memory (in bytes) allowed to be consumed in the database partition if an instance memory limit is enforced.
-- CURRENT_PARTITION_MEM The amount of instance memory (in bytes) currently consumed in the database partition.
-- PEAK_PARTITION_MEM	  The peak or high watermark consum
------------------------------------------------------------------
-- Retrieve memory usage statistics from all partitions
-- Ko
SELECT  
 T.DBPARTITIONNUM 
,T.MAX_PARTITION_MEM /(1024) as MAX_PARTITION_MEM_KO
,T.CURRENT_PARTITION_MEM /(1024) as CURRENT_PARTITION_MEM_KO
,T.PEAK_PARTITION_MEM /(1024) as PEAK_PARTITION_MEM_KO 
FROM TABLE (SYSPROC.ADMIN_GET_DBP_MEM_USAGE()) AS T;

-- Mo
SELECT  
 T.DBPARTITIONNUM
,T.MAX_PARTITION_MEM/(1024*1024) AS MAX_PARTITION_MEM_MO
,T.CURRENT_PARTITION_MEM/(1024*1024) AS CURRENT_PARTITION_MEM_MO
,T.PEAK_PARTITION_MEM/(1024*1024) AS PEAK_PARTITION_MEM_MO
FROM TABLE (SYSPROC.ADMIN_GET_DBP_MEM_USAGE()) AS T;

-- Go
SELECT  
 T.DBPARTITIONNUM
,T.MAX_PARTITION_MEM/(1024*1024*1024) AS MAX_PARTITION_MEM_GO
,T.CURRENT_PARTITION_MEM/(1024*1024*1024) AS CURRENT_PARTITION_MEM_GO
,T.PEAK_PARTITION_MEM/(1024*1024*1024) AS PEAK_PARTITION_MEM_GO
FROM TABLE (SYSPROC.ADMIN_GET_DBP_MEM_USAGE()) AS T;

------------------------------------------------------------------
-- §120_30_05 MON_GET_MEMORY_SET: allocated memory sets, both at the instance level, and for all active databases within the instance.
------------------------------------------------------------------
-- MON_GET_MEMORY_SET--(--memory_set_type--,--db_name--,--member--)
-- memory_set_type
--   Value	Scope	Description
--   DBMS	Instance	DB2 database manager (DBM) memory set
--   FMP	Instance	Fenced mode process (FMP) memory set
--   PRIVATE	Instance	Private memory set 
--   DATABASE	Database	Database memory set
--   APPLICATION	Database	Application memory set
--   FCM	Host - there is only one FCM memory set allocated per machine for an instance.	Fast communication manager (FCM) memory set
--   NULL	All	All memory sets at the instance and database level
------------------------------------------------------------------
-- colonnes
-- MEMBER		member - Database member
-- HOST_NAME		host_name - Host name
-- DB_NAME	db_name - Database name
-- MEMORY_SET_TYPE	VARCHAR(32)	memory_set_type - Memory set type. See the memory_set_type input parameter for the list of possible types.
-- MEMORY_SET_ID	BIGINT	memory_set_id - Memory set identifier.
-- MEMORY_SET_SIZE	BIGINT	memory_set_size - Memory set size. The value is in KB.
-- MEMORY_SET_COMMITTED	BIGINT	memory_set_committed - Memory currently committed. The value is in KB.
-- MEMORY_SET_USED	BIGINT	memory_set_used - Memory in use by this set. The value is in KB.
-- MEMORY_SET_USED_HWM	BIGINT	memory_set_used_hwm - Memory set high water mark. The value is in KB
------------------------------------------------------------------
SELECT 
 MEMBER
,VARCHAR(DB_NAME, 20) AS DBNAME
,VARCHAR(MEMORY_SET_TYPE, 20) AS SET_TYPE
,MEMORY_SET_ID
,MEMORY_SET_SIZE/(1024) AS MEMORY_SET_SIZE_MO
,MEMORY_SET_SIZE/(1024*1024) AS MEMORY_SET_SIZE_GO
,MEMORY_SET_COMMITTED/(1024) AS MEMORY_SET_COMMITTED_MO
,MEMORY_SET_COMMITTED/(1024*1024) AS MEMORY_SET_COMMITTED_GO	
,MEMORY_SET_USED/(1024) AS MEMORY_SET_USED_MO
,MEMORY_SET_USED/(1024*1024) AS MEMORY_SET_USED_GO 
,MEMORY_SET_USED_HWM /(1024) AS MEMORY_SET_USED_HWM_MO
,MEMORY_SET_USED_HWM /(1024*1024) AS MEMORY_SET_USED_HWM_GO 
FROM TABLE (MON_GET_MEMORY_SET(NULL, CURRENT_SERVER, -2)); 

------------------------------------------------------------------
-- §120_30_10 MON_GET_MEMORY_POOL: memory pools contained within a memory set
------------------------------------------------------------------
-- memory set type
--  Value	Scope	Description
--  DBMS	Instance	DB2 database manager (DBM) memory set
--  FMP	Instance	Fenced mode process (FMP) memory set
--  PRIVATE	Instance	Private memory set
--  DATABASE	Database	Database memory set
--  APPLICATION	Database	Application memory set
--  FCM	Host - there is only one FCM memory set allocated per machine for an instance.	Fast communication manager (FCM) memory set
--  NULL	All	All memory sets at the instance and database level
------------------------------------------------------------------
-- colonnes
-- MEMBER		member - Database member
-- HOST_NAME		host_name - Host name
-- DB_NAME	db_name - Database name
-- MEMORY_SET_TYPE	VA	memory_set_type - Memory set type. See the memory_set_type input parameter for the list of possible types.
-- MEMORY_POOL_TYPE	memory_pool_type - Memory pool type.
-- MEMORY_POOL_ID		memory_pool_id - Memory pool identifier
-- APPLICATION_HANDLE		application_handle - Application handle. Only applicable to APPLICATION, STATISTICS, STATEMENT, and SORT_PRIVATE memory pool types. Otherwise, the value is NULL.
-- EDU_ID	edu_id - Engine dispatchable unit identifier. Only applicable for memory pools allocated from the PRIVATE memory set type. Otherwise, the value is NULL.
-- MEMORY_POOL_USED		memory_pool_used - Amount of memory pool in use
-- MEMORY_POOL_USED_HWM		memory_pool_used_hwm - Memory pool high water mark
------------------------------------------------------------------
SELECT
 A.MEMBER		
,A.HOST_NAME
,A.DB_NAME	
,A.MEMORY_SET_TYPE	
,A.MEMORY_POOL_TYPE	
,A.MEMORY_POOL_ID	
,A.APPLICATION_HANDLE	
,A.EDU_ID	
,A.MEMORY_POOL_USED	
,A.MEMORY_POOL_USED/(1024) AS MEMORY_POOL_USED_MO	
,A.MEMORY_POOL_USED_HWM	
,A.MEMORY_POOL_USED_HWM/(1024) AS MEMORY_POOL_USED_HWM_MO
FROM TABLE( 
       MON_GET_MEMORY_POOL(NULL, CURRENT_SERVER, -2)) A
WHERE 1 =1
AND A.MEMORY_POOL_USED > 1024
;

-- Example 1: Retrieve memory set metrics for the current instance and the currently connected database.
SELECT varchar(memory_set_type, 20) AS set_type,
       varchar(memory_pool_type,20) AS pool_type,
       varchar(db_name, 20) AS dbname,
       memory_pool_used,
       memory_pool_used_hwm
FROM TABLE( 
       MON_GET_MEMORY_POOL(NULL, CURRENT_SERVER, -2)) A
WHERE 1 =1
AND A.MEMORY_POOL_USED > 1024
ORDER BY A.MEMORY_POOL_USED DESC
;
