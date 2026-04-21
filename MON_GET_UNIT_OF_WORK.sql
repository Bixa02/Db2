----------------------------------------------------------------------------------------------------------
-- §120_14 00 MON_GET_UNIT_OF_WORK table function returns metrics for one or more units of work.
------------------------------------------------------------------------------------------------------
-- SERVICE_SUPERCLASS_NAME Service superclass name
-- SERVICE_SUBCLASS_NAME Service subclass name
-- SERVICE_CLASS_ID Service class ID
-- MEMBER Database member
-- COORD_MEMBER Coordinator member
-- APPLICATION_HANDLE Application handle
-- APPLICATION_ID Application ID
-- WORKLOAD_NAME Workload name
-- WORKLOAD_OCCURRENCE_ID Workload occurrence identifier. This ID does not uniquely identify the workload occurrence unless it is coupled with the coordinator member and the workload name.
-- UOW_ID Unit of work ID
-- WORKLOAD_OCCURRENCE_STATE Workload occurrence state
-- CLIENT_WRKSTNNAME CURRENT CLIENT_WRKSTNNAME special register
-- CLIENT_ACCTNG CURRENT CLIENT_ACCTNG special register
-- CLIENT_USERID CURRENT CLIENT_USERID special register
-- CLIENT_APPLNAME CURRENT CLIENT_APPLNAME special register
-- UOW_START_TIME Unit of Work Start Timestamp
-- SESSION_AUTH_ID Session authorization ID
-- ACT_ABORTED_TOTAL Total aborted activities
-- ACT_COMPLETED_TOTAL Total completed activities
-- ACT_REJECTED_TOTAL Total rejected activities
-- AGENT_WAIT_TIME Agent wait time
-- AGENT_WAITS_TOTAL Total agent waits
-- POOL_DATA_L_READS Buffer pool data logical reads
-- POOL_INDEX_L_READS Buffer pool index logical reads
-- POOL_TEMP_DATA_L_READS Buffer pool temporary data logical reads
-- POOL_TEMP_INDEX_L_READS Buffer pool temporary index logical reads
-- POOL_TEMP_XDA_L_READS Buffer pool temporary XDA data logical reads
-- POOL_XDA_L_READS Buffer pool XDA data logical reads
-- POOL_DATA_P_READS Buffer pool data physical reads
-- POOL_INDEX_P_READS Buffer pool index physical reads
-- POOL_TEMP_DATA_P_READS Buffer pool temporary data physical reads
-- POOL_TEMP_INDEX_P_READS Buffer pool temporary index physical reads
-- POOL_TEMP_XDA_P_READS Buffer pool temporary XDA data physical reads
-- POOL_XDA_P_READS Buffer pool XDA data physical reads
-- POOL_DATA_WRITES Buffer pool data writes
-- POOL_INDEX_WRITES Buffer pool index writes
-- POOL_XDA_WRITES Buffer pool XDA data writes
-- POOL_READ_TIME Total buffer pool physical read time
-- POOL_WRITE_TIME Total buffer pool physical write time
-- CLIENT_IDLE_WAIT_TIME Client idle wait time
-- DEADLOCKS Deadlocks detected
-- DIRECT_READS Direct reads from database
-- DIRECT_READ_TIME Direct Read Time
-- DIRECT_WRITES Direct writes to database
-- DIRECT_WRITE_TIME Direct write time
-- DIRECT_READ_REQS Direct read requests
-- DIRECT_WRITE_REQS Direct write requests
-- FCM_RECV_VOLUME FCM recv volume
-- FCM_RECVS_TOTAL FCM recvs total
-- FCM_SEND_VOLUME FCM send volume
-- FCM_SENDS_TOTAL FCM sends total
-- FCM_RECV_WAIT_TIME FCM recv wait time
-- FCM_SEND_WAIT_TIME FCM send wait time
-- IPC_RECV_VOLUME Interprocess communication recv volume
-- IPC_RECV_WAIT_TIME Interprocess communication recv wait time
-- IPC_RECVS_TOTAL Interprocess communication recvs total
-- IPC_SEND_VOLUME Interprocess communication send volume
-- IPC_SEND_WAIT_TIME Interprocess communication send wait time
-- IPC_SENDS_TOTAL Interprocess communication send total
-- LOCK_ESCALS Number of lock escalations
-- LOCK_TIMEOUTS Number of lock timeouts
-- LOCK_WAIT_TIME Time waited on locks
-- LOCK_WAITS Lock waits
-- LOG_BUFFER_WAIT_TIME Log buffer wait time
-- NUM_LOG_BUFFER_FULL Number of full log buffers
-- LOG_DISK_WAIT_TIME Log disk wait time
-- LOG_DISK_WAITS_TOTAL Log disk waits total
-- NUM_LOCKS_HELD Locks held
-- RQSTS_COMPLETED_TOTAL Total requests completed
-- ROWS_MODIFIED Rows modified
-- ROWS_READ Rows read
-- ROWS_RETURNED Rows returned
-- TCPIP_RECV_VOLUME TCP/IP received volume
-- TCPIP_SEND_VOLUME TCP/IP send volume
-- TCPIP_RECV_WAIT_TIME TCP/IP recv wait time
-- TCPIP_RECVS_TOTAL TCP/IP recvs total
-- TCPIP_SEND_WAIT_TIME TCP/IP send wait time
-- TCPIP_SENDS_TOTAL TCP/IP sends total
-- TOTAL_APP_RQST_TIME Total application request time
-- TOTAL_RQST_TIME Total request time
-- WLM_QUEUE_TIME_TOTAL Workload manager total queue time
-- WLM_QUEUE_ASSIGNMENTS_TOTAL Workload manager total queue assignments
-- TOTAL_CPU_TIME Total CPU time
-- TOTAL_WAIT_TIME Total wait time
-- APP_RQSTS_COMPLETED_TOTAL Total application requests completed
-- TOTAL_SECTION_SORT_TIME Total section sort time
-- TOTAL_SECTION_SORT_PROC_TIME Total section sort processing time
-- TOTAL_SECTION_SORTS Total section sorts
-- TOTAL_SORTS Total Sorts
-- POST_THRESHOLD_SORTS Post threshold sorts
-- POST_SHRTHRESHOLD_SORTS Post shared threshold sorts
-- SORT_OVERFLOWS Sort overflows
-- TOTAL_COMPILE_TIME Total compile time
-- TOTAL_COMPILE_PROC_TIME Total compile processing time
-- TOTAL_COMPILATIONS Total compilations
-- TOTAL_IMPLICIT_COMPILE_TIME Total implicit compile time
-- TOTAL_IMPLICIT_COMPILE_PROC_TIME Total implicit compile processing time
-- TOTAL_IMPLICIT_COMPILATIONS Total implicit complications
-- TOTAL_SECTION_TIME Total section time
-- TOTAL_SECTION_PROC_TIME Total section processing time
-- TOTAL_APP_SECTION_EXECUTIONS Total section executions
-- TOTAL_ACT_TIME Total activity time
-- TOTAL_ACT_WAIT_TIME Total activity wait time
-- ACT_RQSTS_TOTAL Total activity requests
-- TOTAL_ROUTINE_TIME Total routine time
-- TOTAL_ROUTINE_INVOCATIONS Total routine invocations
-- TOTAL_COMMIT_TIME Total commit time
-- TOTAL_COMMIT_PROC_TIME Total commits processing time
-- TOTAL_APP_COMMITS Total application commits
-- INT_COMMITS Internal commits
-- TOTAL_ROLLBACK_TIME Total rollback time
-- TOTAL_ROLLBACK_PROC_TIME Total rollback processing time
-- TOTAL_APP_ROLLBACKS Total application rollbacks
-- INT_ROLLBACKS Internal rollbacks
-- TOTAL_RUNSTATS_TIME Total runtime statistics
-- TOTAL_RUNSTATS_PROC_TIME Total runtime statistics processing time
-- TOTAL_RUNSTATS Total runtime statistics
-- TOTAL_REORG_TIME Total reorganization time
-- TOTAL_REORG_PROC_TIME Total reorganization processing time
-- TOTAL_REORGS Total reorganizations
-- TOTAL_LOAD_TIME Total load time
-- TOTAL_LOAD_PROC_TIME Total load processing time
-- TOTAL_LOADS Total loads
-- CAT_CACHE_INSERTS Catalog cache inserts
-- CAT_CACHE_LOOKUPS Catalog cache lookups
-- PKG_CACHE_INSERTS Package cache inserts
-- PKG_CACHE_LOOKUPS Package cache lookups
-- THRESH_VIOLATIONS Number of threshold violations
-- NUM_LW_THRESH_EXCEEDED Number of thresholds exceeded
-- UOW_LOG_SPACE_USED Unit of Work Log Space Used
------------------------------------------------------------------------------------------------------
SELECT
 A.SERVICE_SUPERCLASS_NAME
,A.SERVICE_SUBCLASS_NAME
,A.SERVICE_CLASS_ID
,A.MEMBER
,A.COORD_MEMBER
,A.APPLICATION_HANDLE
,A.APPLICATION_ID
,A.WORKLOAD_NAME
,A.WORKLOAD_OCCURRENCE_ID
,A.UOW_ID
,A.WORKLOAD_OCCURRENCE_STATE
,A.CLIENT_WRKSTNNAME
,A.CLIENT_ACCTNG
,A.CLIENT_USERID
,A.CLIENT_APPLNAME
,A.UOW_START_TIME
,A.SESSION_AUTH_ID
,A.ACT_ABORTED_TOTAL
,A.ACT_COMPLETED_TOTAL
,A.ACT_REJECTED_TOTAL
,A.AGENT_WAIT_TIME
,A.AGENT_WAITS_TOTAL
,A.POOL_DATA_L_READS
,A.POOL_INDEX_L_READS
,A.POOL_TEMP_DATA_L_READS
,A.POOL_TEMP_INDEX_L_READS
,A.POOL_TEMP_XDA_L_READS
,A.POOL_XDA_L_READS
,A.POOL_DATA_P_READS
,A.POOL_INDEX_P_READS
,A.POOL_TEMP_DATA_P_READS
,A.POOL_TEMP_INDEX_P_READS
,A.POOL_TEMP_XDA_P_READS
,A.POOL_XDA_P_READS
,A.POOL_DATA_WRITES
,A.POOL_INDEX_WRITES
,A.POOL_XDA_WRITES
,A.POOL_READ_TIME
,A.POOL_WRITE_TIME
,A.CLIENT_IDLE_WAIT_TIME
,A.DEADLOCKS
,A.DIRECT_READS
,A.DIRECT_READ_TIME
,A.DIRECT_WRITES
,A.DIRECT_WRITE_TIME
,A.DIRECT_READ_REQS
,A.DIRECT_WRITE_REQS
,A.FCM_RECV_VOLUME
,A.FCM_RECVS_TOTAL
,A.FCM_SEND_VOLUME
,A.FCM_SENDS_TOTAL
,A.FCM_RECV_WAIT_TIME
,A.FCM_SEND_WAIT_TIME
,A.IPC_RECV_VOLUME
,A.IPC_RECV_WAIT_TIME
,A.IPC_RECVS_TOTAL
,A.IPC_SEND_VOLUME
,A.IPC_SEND_WAIT_TIME
,A.IPC_SENDS_TOTAL
,A.LOCK_ESCALS
,A.LOCK_TIMEOUTS
,A.LOCK_WAIT_TIME
,A.LOCK_WAITS
,A.LOG_BUFFER_WAIT_TIME
,A.NUM_LOG_BUFFER_FULL
,A.LOG_DISK_WAIT_TIME
,A.LOG_DISK_WAITS_TOTAL
,A.NUM_LOCKS_HELD
,A.RQSTS_COMPLETED_TOTAL
,A.ROWS_MODIFIED
,A.ROWS_READ
,A.ROWS_RETURNED
,A.TCPIP_RECV_VOLUME
,A.TCPIP_SEND_VOLUME
,A.TCPIP_RECV_WAIT_TIME
,A.TCPIP_RECVS_TOTAL
,A.TCPIP_SEND_WAIT_TIME
,A.TCPIP_SENDS_TOTAL
,A.TOTAL_APP_RQST_TIME
,A.TOTAL_RQST_TIME
,A.WLM_QUEUE_TIME_TOTAL
,A.WLM_QUEUE_ASSIGNMENTS_TOTAL
,A.TOTAL_CPU_TIME
,A.TOTAL_WAIT_TIME
,A.APP_RQSTS_COMPLETED_TOTAL
,A.TOTAL_SECTION_SORT_TIME
,A.TOTAL_SECTION_SORT_PROC_TIME
,A.TOTAL_SECTION_SORTS
,A.TOTAL_SORTS
,A.POST_THRESHOLD_SORTS
,A.POST_SHRTHRESHOLD_SORTS
,A.SORT_OVERFLOWS
,A.TOTAL_COMPILE_TIME
,A.TOTAL_COMPILE_PROC_TIME
,A.TOTAL_COMPILATIONS
,A.TOTAL_IMPLICIT_COMPILE_TIME
,A.TOTAL_IMPLICIT_COMPILE_PROC_TIME
,A.TOTAL_IMPLICIT_COMPILATIONS
,A.TOTAL_SECTION_TIME
,A.TOTAL_SECTION_PROC_TIME
,A.TOTAL_APP_SECTION_EXECUTIONS
,A.TOTAL_ACT_TIME
,A.TOTAL_ACT_WAIT_TIME
,A.ACT_RQSTS_TOTAL
,A.TOTAL_ROUTINE_TIME
,A.TOTAL_ROUTINE_INVOCATIONS
,A.TOTAL_COMMIT_TIME
,A.TOTAL_COMMIT_PROC_TIME
,A.TOTAL_APP_COMMITS
,A.INT_COMMITS
,A.TOTAL_ROLLBACK_TIME
,A.TOTAL_ROLLBACK_PROC_TIME
,A.TOTAL_APP_ROLLBACKS
,A.INT_ROLLBACKS
,A.TOTAL_RUNSTATS_TIME
,A.TOTAL_RUNSTATS_PROC_TIME
,A.TOTAL_RUNSTATS
,A.TOTAL_REORG_TIME
,A.TOTAL_REORG_PROC_TIME
,A.TOTAL_REORGS
,A.TOTAL_LOAD_TIME
,A.TOTAL_LOAD_PROC_TIME
,A.TOTAL_LOADS
,A.CAT_CACHE_INSERTS
,A.CAT_CACHE_LOOKUPS
,A.PKG_CACHE_INSERTS
,A.PKG_CACHE_LOOKUPS
,A.THRESH_VIOLATIONS
,A.NUM_LW_THRESH_EXCEEDED
,A.UOW_LOG_SPACE_USED
FROM TABLE(MON_GET_UNIT_OF_WORK(NULL,-1)) AS A
WHERE 1=1 
AND A.SESSION_AUTH_ID <> 'DABADIPA'
ORDER BY A.total_cpu_time DESC, A.CLIENT_IDLE_WAIT_TIME DESC
for read only with ur;
