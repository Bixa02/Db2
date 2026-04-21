----------------------------------------------------------------------
-- §132_00 00 MON_GET_UTILITY Get utilities running on the database
----------------------------------------------------------------------
-- MEMBER	SMALLINT	member - Database member monitor element
-- COORD_MEMBER	SMALLINT	coord_member - Coordinator member monitor element
-- APPLICATION_HANDLE	BIGINT	application_handle - Application handle monitor element
-- APPLICATION_ID	VARCHAR(128)	appl_id - Application ID monitor element
-- APPLICATION_NAME	VARCHAR(128)	appl_name - Application name monitor element
-- SESSION_AUTH_ID	VARCHAR(128)	session_auth_id - Session authorization ID monitor element
-- CLIENT_WRKSTNNAME	VARCHAR(255)	client_wrkstnname - Client workstation name monitor element
-- CLIENT_ACCTNG	VARCHAR(255)	client_acctng - Client accounting string monitor element
-- CLIENT_USERID	VARCHAR(255)	client_userid - Client user ID monitor element
-- CLIENT_APPLNAME	VARCHAR(255)	client_applname - Client application name monitor element
-- UTILITY_INVOCATION_ID	VARCHAR(32) FOR BIT DATA	utility_invocation_id - Utility invocation ID monitor element
-- UTILITY_ID	INTEGER	utility_id - Utility ID Unique to a database partition.
-- UTILITY_START_TIME	TIMESTAMP	utility_start_time - Utility start time
-- UTILITY_TYPE	VARCHAR(16)	utility_type - Utility type. one of:
-- 	  ASYNC_INDEX_CLEANUP
-- 	  BACKUP
-- 	  CRASH_RECOVERY
-- 	  LOAD
-- 	  REBALANCE
-- 	  REDISTRIBUTE
-- 	  RESTART_RECREATE_INDEX
-- 	  RESTORE
-- 	  ROLLFORWARD_RECOVERY
-- 	  RUNSTATS
-- 	  GROUP_CRASH_RECOVERY
-- 	  MEMBER_CRASH_RECOVERY
-- UTILITY_OPERATION_TYPE	CHAR(1)	utility_operation_type - Utility operation type monitor element
-- UTILITY_INVOKER_TYPE	VARCHAR(4)	utility_invoker_type - Utility invoker type one of:
-- 	  AUTO
-- 	  USER
-- UTILITY_PRIORITY	INTEGER	utility_priority - Utility priority
-- OBJECT_TYPE	VARCHAR(16)	Type of object. One of:
-- 	  DATABASE
-- 	  INDEX
-- 	  PARTITIONGROUP
-- 	  TABLE
-- 	  TABLESPACE
-- 	  VIEW
-- OBJECT_SCHEMA	VARCHAR(128)	object_schema - Object schema monitor element
-- OBJECT_NAME	VARCHAR(128)	object_name - Object name monitor element
-- NUM_TBSPS	INTEGER	num_tbsps - Number of table spaces monitor element
-- TBSP_NAMES	CLOB(5M)	tbsp_names - Table space names monitor element
-- UTILITY_DETAIL	CLOB(2M)	utility_detail - Utility detail monitor element
----------------------------------------------------------------------
SELECT
 A.MEMBER
,A.COORD_MEMBER
,A.APPLICATION_HANDLE
,A.APPLICATION_ID
,A.APPLICATION_NAME
,A.SESSION_AUTH_ID
,A.CLIENT_WRKSTNNAME
,A.CLIENT_ACCTNG
,A.CLIENT_USERID
,A.CLIENT_APPLNAME
,A.UTILITY_INVOCATION_ID
,A.UTILITY_ID
,A.UTILITY_START_TIME
,A.UTILITY_TYPE
,A.UTILITY_OPERATION_TYPE
,A.UTILITY_INVOKER_TYPE
,A.UTILITY_PRIORITY
,A.OBJECT_TYPE
,A.OBJECT_SCHEMA
,A.OBJECT_NAME
,A.NUM_TBSPS
,A.TBSP_NAMES
,A.UTILITY_DETAIL
FROM TABLE(MON_GET_UTILITY(-2)) AS A
ORDER BY A.MEMBER