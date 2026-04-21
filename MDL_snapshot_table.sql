-- Retrieve details on rows read and written for each application for all active databases.
SELECT DB_NAME, AGENT_ID, ROWS_READ, ROWS_WRITTEN 
FROM TABLE (SNAP_GET_APPL_V95(CAST(NULL AS VARCHAR(128)),-1)) AS T
WHERE 1=1
--AND T.DB_MANE = 'BPRC' 
ORDER BY T.ROWS_READ + T.ROWS_WRITTEN DESC 
;
-------------------------------------------------------
-- §120_00 00 SNAP_GET_APPL_V95: table function Retrieve details on rows read and written for each application for all active databases.
-------------------------------------------------------
-- SNAPSHOT_TIMESTAMP Snapshot timestamp monitor element
-- DB_NAME Database name
-- AGENT_ID Application handle (agent ID)
-- UOW_LOG_SPACE_USED Unit of work log space used
-- ROWS_READ Rows read
-- ROWS_WRITTEN Rows written
-- INACT_STMTHIST_SZ Statement history list size
-- POOL_DATA_L_READS Buffer pool data logical reads
-- POOL_DATA_P_READS Buffer pool data physical reads
-- POOL_DATA_WRITES Buffer pool data writes
-- POOL_INDEX_L_READS Buffer pool index logical reads
-- POOL_INDEX_P_READS Buffer pool index physical reads
-- POOL_INDEX_WRITES Buffer pool index writes
-- POOL_TEMP_DATA_L_READS Buffer pool temporary data logical reads
-- POOL_TEMP_DATA_P_READS Buffer pool temporary data physical reads
-- POOL_TEMP_INDEX_L_READS Buffer pool temporary index logical reads
-- POOL_TEMP_INDEX_P_READS Buffer pool temporary index physical reads
-- POOL_TEMP_XDA_L_READS Buffer Pool Temporary XDA Data Logical Reads
-- POOL_TEMP_XDA_P_READS Buffer Pool Temporary XDA Data Physical Reads monitor element
-- POOL_XDA_L_READS Buffer Pool XDA Data Logical Reads
-- POOL_XDA_P_READS Buffer Pool XDA Data Physical Reads
-- POOL_XDA_WRITES Buffer Pool XDA Data Writes
-- POOL_READ_TIME Total buffer pool physical read time
-- POOL_WRITE_TIME Total buffer pool physical write time
-- DIRECT_READS Direct reads from database
-- DIRECT_WRITES Direct writes to database
-- DIRECT_READ_REQS Direct read requests
-- DIRECT_WRITE_REQS Direct write requests
-- DIRECT_READ_TIME Direct read time
-- DIRECT_WRITE_TIME Direct write time
-- UNREAD_PREFETCH_PAGES Unread prefetch pages
-- LOCKS_HELD Locks held
-- LOCK_WAITS Lock waits
-- LOCK_WAIT_TIME Time waited on locks
-- LOCK_ESCALS Number of lock escalations
-- X_LOCK_ESCALS Exclusive lock escalations
-- DEADLOCKS Deadlocks detected
-- TOTAL_SORTS Total sorts
-- TOTAL_SORT_TIME Total sort time
-- SORT_OVERFLOWS Sort overflows
-- COMMIT_SQL_STMTS Commit statements attempted
-- ROLLBACK_SQL_STMTS Rollback statements attempted
-- DYNAMIC_SQL_STMTS Dynamic SQL statements attempted
-- STATIC_SQL_STMTS Static SQL statements attempted
-- FAILED_SQL_STMTS Failed statement operations
-- SELECT_SQL_STMTS Select SQL statements executed
-- DDL_SQL_STMTS Data definition language (DDL) SQL statements
-- UID_SQL_STMTS UPDATE/INSERT/DELETE SQL statements executed
-- INT_AUTO_REBINDS Internal automatic rebinds
-- INT_ROWS_DELETED Internal rows deleted
-- INT_ROWS_UPDATED Internal rows updated
-- INT_COMMITS Internal commits
-- INT_ROLLBACKS Internal rollbacks
-- INT_DEADLOCK_ROLLBACKS Internal rollbacks due to deadlock
-- ROWS_DELETED Rows deleted
-- ROWS_INSERTED Rows inserted
-- ROWS_UPDATED Rows updated
-- ROWS_SELECTED Rows selected
-- BINDS_PRECOMPILES Binds/precompiles attempted
-- OPEN_REM_CURS Open remote cursors
-- OPEN_REM_CURS_BLK Open remote cursors with blocking
-- REJ_CURS_BLK Rejected block cursor requests
-- ACC_CURS_BLK Accepted block cursor requests
-- SQL_REQS_SINCE_COMMIT SQL requests since last commit
-- LOCK_TIMEOUTS Number of lock timeouts
-- INT_ROWS_INSERTED Internal rows inserted
-- OPEN_LOC_CURS Open local cursors
-- OPEN_LOC_CURS_BLK Open local cursors with blocking
-- PKG_CACHE_LOOKUPS Package cache lookups
-- PKG_CACHE_INSERTS Package cache inserts
-- CAT_CACHE_LOOKUPS Catalog cache lookups
-- CAT_CACHE_INSERTS Catalog cache inserts
-- CAT_CACHE_OVERFLOWS Catalog cache overflows
-- NUM_AGENTS Number of agents working on a statement
-- AGENTS_STOLEN Stolen agents
-- ASSOCIATED_AGENTS_TOP Maximum number of associated agents
-- APPL_PRIORITY Application agent priority
-- APPL_PRIORITY_TYPE Application priority type . This interface returns a text identifier, based on defines in sqlmon.h, and is one of:
--    DYNAMIC_PRIORITY
--    FIXED_PRIORITY
-- PREFETCH_WAIT_TIME Time waited for prefetch
-- APPL_SECTION_LOOKUPS Section lookups
-- APPL_SECTION_INSERTS Section inserts
-- LOCKS_WAITING Current agents waiting on locks
-- TOTAL_HASH_JOINS Total hash joins
-- TOTAL_HASH_LOOPS Total hash loops
-- HASH_JOIN_OVERFLOWS Hash join overflows
-- HASH_JOIN_SMALL_OVERFLOWS  Hash join small overflows
-- APPL_IDLE_TIME Application idle time
-- UOW_LOCK_WAIT_TIME Total time unit of work waited on locks
-- UOW_COMP_STATUS Unit of work completion status . This interface returns a text identifier, based on defines in sqlmon.h, and is one of:
--     APPL_END
--     UOWABEND
--     UOWCOMMIT
--     UOWDEADLOCK
--     UOWLOCKTIMEOUT
--     UOWROLLBACK
--     UOWUNKNOWN
-- AGENT_USR_CPU_TIME_S User CPU time used by agent (in seconds)*
-- AGENT_USR_CPU_TIME_MS User CPU time used by agent (fractional, in microseconds)*
-- AGENT_SYS_CPU_TIME_S System CPU time used by agent (in seconds)*
-- AGENT_SYS_CPU_TIME_MS System CPU time used by agent (fractional, in microseconds)*
-- APPL_CON_TIME Connection request start timestamp
-- CONN_COMPLETE_TIME Connection request completion timestamp
-- LAST_RESET Last reset timestamp
-- UOW_START_TIME Unit of work start timestamp
-- UOW_STOP_TIME Unit of work stop timestamp
-- PREV_UOW_STOP_TIME Previous unit of work completion timestamp
-- UOW_ELAPSED_TIME_S Most recent unit of work elapsed time (in seconds)*
-- UOW_ELAPSED_TIME_MS Most recent unit of work elapsed time (fractional, in microseconds)*
-- ELAPSED_EXEC_TIME_S Statement execution elapsed time (in seconds)*
-- ELAPSED_EXEC_TIME_MS Statement execution elapsed time (fractional, in microseconds)*
-- INBOUND_COMM_ADDRESS Inbound communication address
-- LOCK_TIMEOUT_VAL Lock timeout (seconds)
-- PRIV_WORKSPACE_NUM_OVERFLOWS Private workspace overflows
-- PRIV_WORKSPACE_SECTION_INSERTS Private workspace section inserts
-- PRIV_WORKSPACE_SECTION_LOOKUPS Private workspace section lookups
-- PRIV_WORKSPACE_SIZE_TOP Maximum private workspace size
-- SHR_WORKSPACE_NUM_OVERFLOWS Shared workspace overflows
-- SHR_WORKSPACE_SECTION_INSERTS Shared workspace section inserts
-- SHR_WORKSPACE_SECTION_LOOKUPS Shared workspace section lookups
-- SHR_WORKSPACE_SIZE_TOP Maximum shared workspace size
-- DBPARTITIONNUM The database partition from which the data for the row was retrieved.
-- CAT_CACHE_SIZE_TOP Catalog cache high water mark
-- TOTAL_OLAP_FUNCS Total OLAP Functions monitor element
-- OLAP_FUNC_OVERFLOWS OLAP Function Overflows monitor element
-------------------------------------------------------
SELECT 
 T.SNAPSHOT_TIMESTAMP
,T.DB_NAME
,T.AGENT_ID
,T.UOW_LOG_SPACE_USED
,T.ROWS_READ
,T.ROWS_WRITTEN
,T.INACT_STMTHIST_SZ
,T.POOL_DATA_L_READS
,T.POOL_DATA_P_READS
,T.POOL_DATA_WRITES
,T.POOL_INDEX_L_READS
,T.POOL_INDEX_P_READS
,T.POOL_INDEX_WRITES
,T.POOL_TEMP_DATA_L_READS
,T.POOL_TEMP_DATA_P_READS
,T.POOL_TEMP_INDEX_L_READS
,T.POOL_TEMP_INDEX_P_READS
,T.POOL_TEMP_XDA_L_READS
,T.POOL_TEMP_XDA_P_READS
,T.POOL_XDA_L_READS
,T.POOL_XDA_P_READS
,T.POOL_XDA_WRITES
,T.POOL_READ_TIME
,T.POOL_WRITE_TIME
,T.DIRECT_READS
,T.DIRECT_WRITES
,T.DIRECT_READ_REQS
,T.DIRECT_WRITE_REQS
,T.DIRECT_READ_TIME
,T.DIRECT_WRITE_TIME
,T.UNREAD_PREFETCH_PAGES
,T.LOCKS_HELD
,T.LOCK_WAITS
,T.LOCK_WAIT_TIME
,T.LOCK_ESCALS
,T.X_LOCK_ESCALS
,T.DEADLOCKS
,T.TOTAL_SORTS
,T.TOTAL_SORT_TIME
,T.SORT_OVERFLOWS
,T.COMMIT_SQL_STMTS
,T.ROLLBACK_SQL_STMTS
,T.DYNAMIC_SQL_STMTS
,T.STATIC_SQL_STMTS
,T.FAILED_SQL_STMTS
,T.SELECT_SQL_STMTS
,T.DDL_SQL_STMTS
,T.UID_SQL_STMTS
,T.INT_AUTO_REBINDS
,T.INT_ROWS_DELETED
,T.INT_ROWS_UPDATED
,T.INT_COMMITS
,T.INT_ROLLBACKS
,T.INT_DEADLOCK_ROLLBACKS
,T.ROWS_DELETED
,T.ROWS_INSERTED
,T.ROWS_UPDATED
,T.ROWS_SELECTED
,T.BINDS_PRECOMPILES
,T.OPEN_REM_CURS
,T.OPEN_REM_CURS_BLK
,T.REJ_CURS_BLK
,T.ACC_CURS_BLK
,T.SQL_REQS_SINCE_COMMIT
,T.LOCK_TIMEOUTS
,T.INT_ROWS_INSERTED
,T.OPEN_LOC_CURS
,T.OPEN_LOC_CURS_BLK
,T.PKG_CACHE_LOOKUPS
,T.PKG_CACHE_INSERTS
,T.CAT_CACHE_LOOKUPS
,T.CAT_CACHE_INSERTS
,T.CAT_CACHE_OVERFLOWS
,T.NUM_AGENTS
,T.AGENTS_STOLEN
,T.ASSOCIATED_AGENTS_TOP
,T.APPL_PRIORITY
,T.APPL_PRIORITY_TYPE
,T.PREFETCH_WAIT_TIME
,T.APPL_SECTION_LOOKUPS
,T.APPL_SECTION_INSERTS
,T.LOCKS_WAITING
,T.TOTAL_HASH_JOINS
,T.TOTAL_HASH_LOOPS
,T.HASH_JOIN_OVERFLOWS
,T.HASH_JOIN_SMALL_OVERFLOWS
,T.APPL_IDLE_TIME
,T.UOW_LOCK_WAIT_TIME
,T.UOW_COMP_STATUS
,T.AGENT_USR_CPU_TIME_S
,T.AGENT_USR_CPU_TIME_MS
,T.AGENT_SYS_CPU_TIME_S
,T.AGENT_SYS_CPU_TIME_MS
,T.APPL_CON_TIME
,T.CONN_COMPLETE_TIME
,T.LAST_RESET
,T.UOW_START_TIME
,T.UOW_STOP_TIME
,T.PREV_UOW_STOP_TIME
,T.UOW_ELAPSED_TIME_S
,T.UOW_ELAPSED_TIME_MS
,T.ELAPSED_EXEC_TIME_S
,T.ELAPSED_EXEC_TIME_MS
,T.INBOUND_COMM_ADDRESS
,T.LOCK_TIMEOUT_VAL
,T.PRIV_WORKSPACE_NUM_OVERFLOWS
,T.PRIV_WORKSPACE_SECTION_INSERTS
,T.PRIV_WORKSPACE_SECTION_LOOKUPS
,T.PRIV_WORKSPACE_SIZE_TOP
,T.SHR_WORKSPACE_NUM_OVERFLOWS
,T.SHR_WORKSPACE_SECTION_INSERTS
,T.SHR_WORKSPACE_SECTION_LOOKUPS
,T.SHR_WORKSPACE_SIZE_TOP
,T.DBPARTITIONNUM
,T.CAT_CACHE_SIZE_TOP
,T.TOTAL_OLAP_FUNCS
,T.OLAP_FUNC_OVERFLOWS
FROM TABLE (SNAP_GET_APPL_V95(CAST(NULL AS VARCHAR(128)),-1)) AS T
WHERE 1=1
AND T.DB_MANE = 'BPRC' 
ORDER BY T.ROWS_READ + T.ROWS_WRITTEN DESC 
;

-------------------------------------------------------
-- §120_00 10 SNAP_GET_APPL_V95: colonnes principales
-------------------------------------------------------
SELECT 
 T.SNAPSHOT_TIMESTAMP
,T.DB_NAME
,T.AGENT_ID
,T.UOW_LOG_SPACE_USED
,T.ROWS_READ
,T.ROWS_WRITTEN
,T.DIRECT_READS
,T.DIRECT_WRITES
,T.DIRECT_READ_REQS
,T.DIRECT_WRITE_REQS
,T.DIRECT_READ_TIME
,T.DIRECT_WRITE_TIME
,T.UNREAD_PREFETCH_PAGES
,T.LOCKS_HELD
,T.LOCK_WAITS
,T.LOCK_WAIT_TIME
,T.LOCK_ESCALS
,T.X_LOCK_ESCALS
,T.DEADLOCKS
,T.TOTAL_SORTS
,T.TOTAL_SORT_TIME
,T.SORT_OVERFLOWS
,T.COMMIT_SQL_STMTS
,T.ROLLBACK_SQL_STMTS
,T.DYNAMIC_SQL_STMTS
,T.STATIC_SQL_STMTS
,T.FAILED_SQL_STMTS
,T.SELECT_SQL_STMTS
,T.DDL_SQL_STMTS
,T.UID_SQL_STMTS
,T.INT_COMMITS
,T.INT_ROLLBACKS
,T.INT_DEADLOCK_ROLLBACKS
,T.ROWS_DELETED
,T.ROWS_INSERTED
,T.ROWS_UPDATED
,T.ROWS_SELECTED
,T.BINDS_PRECOMPILES
,T.OPEN_REM_CURS
,T.OPEN_REM_CURS_BLK
,T.REJ_CURS_BLK
,T.ACC_CURS_BLK
,T.SQL_REQS_SINCE_COMMIT
,T.LOCK_TIMEOUTS
,T.INT_ROWS_INSERTED
,T.OPEN_LOC_CURS
,T.OPEN_LOC_CURS_BLK
,T.PKG_CACHE_LOOKUPS
,T.PKG_CACHE_INSERTS
,T.CAT_CACHE_LOOKUPS
,T.CAT_CACHE_INSERTS
,T.CAT_CACHE_OVERFLOWS
,T.NUM_AGENTS
,T.AGENTS_STOLEN
,T.ASSOCIATED_AGENTS_TOP
,T.APPL_PRIORITY
,T.APPL_PRIORITY_TYPE
,T.PREFETCH_WAIT_TIME
,T.APPL_SECTION_LOOKUPS
,T.APPL_SECTION_INSERTS
,T.LOCKS_WAITING
,T.TOTAL_HASH_JOINS
,T.TOTAL_HASH_LOOPS
,T.HASH_JOIN_OVERFLOWS
,T.HASH_JOIN_SMALL_OVERFLOWS
,T.APPL_IDLE_TIME
,T.UOW_LOCK_WAIT_TIME
,T.UOW_COMP_STATUS
,(T.AGENT_USR_CPU_TIME_S * 1E6 + T.AGENT_USR_CPU_TIME_MS) / 1E6 AS AGENT_USR_CPU_TIME_ALL
,(T.AGENT_SYS_CPU_TIME_S * 1E6 + T.AGENT_SYS_CPU_TIME_MS) / 1E6 AS AGENT_SYS_CPU_TIME_ALL
,T.APPL_CON_TIME
,T.LAST_RESET
,T.UOW_START_TIME
,T.UOW_STOP_TIME
,T.PREV_UOW_STOP_TIME
,(T.UOW_ELAPSED_TIME_S * 1E6 + T.UOW_ELAPSED_TIME_MS) / 1E6 AS UOW_ELAPSED_TIME_ALL
,(T.ELAPSED_EXEC_TIME_S * 1E6 + T.ELAPSED_EXEC_TIME_MS) / 1E6 AS ELAPSED_EXEC_TIME_ALL
,T.INBOUND_COMM_ADDRESS
,T.LOCK_TIMEOUT_VAL
FROM TABLE (SNAP_GET_APPL_V95(CAST(NULL AS VARCHAR(128)),-1)) AS T
WHERE 1=1
AND T.DB_NAME = 'BPRC' 
ORDER BY T.ROWS_READ + T.ROWS_WRITTEN DESC 
;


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
AND A.TABSCHEMA = 'PM0A'
--AND A.TABNAME = 'CMWD_PRODUIT_PRODUIT_ELEMENTAIRE'
ORDER BY A.TABNAME, A.DBPARTITIONNUM, A.TABSCHEMA 
FOR FETCH ONLY;

-- SYSIBMADM.LONG_RUNNING_SQL
SELECT SUBSTR(STMT_TEXT, 1, 50) AS STMT_TEXT, AGENT_ID, 
   ELAPSED_TIME_MIN, APPL_STATUS, DBPARTITIONNUM 
FROM SYSIBMADM.LONG_RUNNING_SQL 
ORDER BY DBPARTITIONNUM;

-- SYSIBMADM.LOCKS_HELD
SELECT * 
   FROM SYSIBMADM.LOCKS_HELD 
WHERE 1=1 
--AND DB_NAME = 'SAMPLE' 
ORDER BY TABSCHEMA, TABNAME;

SELECT TABSCHEMA, TABNAME, COUNT(*) AS NUMBER_OF_LOCKS_HELD 
   FROM SYSIBMADM.LOCKS_HELD 
WHERE 1=1 
--AND DB_NAME = 'SAMPLE' 
GROUP BY DBPARTITIONNUM, TABSCHEMA, TABNAME
;

-- Use the WLM_GET_SERVICE_CLASS_WORKLOAD_OCCURRENCES_V97 table function to look up the application handle 
-- for all connections with the SESSION_USER value of USER1:
SELECT COORD_PARTITION_NUM, 
	    APPLICATION_HANDLE 
FROM TABLE(WLM_GET_SERVICE_CLASS_WORKLOAD_OCCURRENCES_V97('','',-2)) 
WHERE 1=1 
--AND SESSION_USER = 'USER1'
;

-- MON_GET_APPL_LOCKWAIT
SELECT 
*
FROM 
TABLE (MON_GET_APPL_LOCKWAIT(NULL, -2))
;


SELECT 
lock_name, 
hld_member, 
lock_status,
hld_application_handle 
FROM 
TABLE (MON_GET_APPL_LOCKWAIT(NULL, -2))
;







