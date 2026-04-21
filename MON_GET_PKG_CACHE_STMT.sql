-- 2020-03-31 update in CAT_catalogue_db2.sql
------------------------------------------------------------------
-- §120_40_00 MON_GET_PKG_CACHE_STMT >= 9.7 (version 10.5) table function returns a point-in-time view of both static and dynamic SQL statements in the database package cache.
------------------------------------------------------------------
-- MEMBER	SMALLINT	member- Database member
-- SECTION_TYPE	CHAR(1)	section_type - Section type indicator.
-- INSERT_TIMESTAMP	TIMESTAMP	insert_timestamp - Statement insert timestamp
-- EXECUTABLE_ID	VARCHAR(32) FOR BIT DATA	executable_id - Executable ID.
-- PACKAGE_SCHEMA	VARCHAR(128)	package_schema - Package schema . This output is valid for static SQL statements only. A NULL value is returned if the statement is dynamic.
-- PACKAGE_NAME	VARCHAR(128)	package_name - Package name . This output is valid for static SQL statements only. A NULL value is returned if the statement is dynamic.
-- PACKAGE_VERSION_ID	VARCHAR(64)	package_version_id - Package version. This output is valid for static SQL statements only. A NULL value is returned if the statement is dynamic or if you did not specify the package version for static statement. An empty string will be returned for static statement if the package version identifier was not specified by you when the package was created.
-- SECTION_NUMBER	BIGINT	section_number - Section number. A NULL value is returned if the statement is dynamic.
-- EFFECTIVE_ISOLATION	CHAR(2)	effective_isolation - Effective isolation. This is the isolation value in effect for the section; it can be different from what it was originally requested at compilation time.
-- NUM_EXECUTIONS	BIGINT	num_executions - Statement executions
-- NUM_EXEC_WITH_METRICS	BIGINT	num_exec_with_metrics - Number of executions with metrics collected.
-- PREP_TIME	BIGINT	prep_time - Preparation time Note that PREP_TIME is only valid for dynamic SQL statements. PREP_TIME is reported as 0 for static SQL statements.
-- TOTAL_ACT_TIME	BIGINT	total_act_time - Total activity time
-- TOTAL_ACT_WAIT_TIME	BIGINT	total_act_wait_time - Total activity wait time
-- TOTAL_CPU_TIME	BIGINT	total_cpu_time - Total CPU time
-- POOL_READ_TIME	BIGINT	pool_read_time - Total buffer pool physical read time
-- POOL_WRITE_TIME	BIGINT	pool_write_time - Total buffer pool physical write time
-- DIRECT_READ_TIME	BIGINT	direct_read_time - Direct Read Time
-- DIRECT_WRITE_TIME	BIGINT	direct_write_time - Direct write time
-- LOCK_WAIT_TIME	BIGINT	lock_wait_time - Time waited on locks
-- TOTAL_SECTION_SORT_TIME	BIGINT	total_section_sort_time - Total section sort time
-- TOTAL_SECTION_SORT_PROC_TIME	BIGINT	total_section_sort_proc_time - Total section sort processing time
-- TOTAL_SECTION_SORTS	BIGINT	total_section_sorts - Total section sorts
-- LOCK_ESCALS	BIGINT	lock_escals - Number of lock escalations
-- LOCK_WAITS	BIGINT	lock_waits - Lock waits
-- ROWS_MODIFIED	BIGINT	rows_modified - Rows modified
-- ROWS_READ	BIGINT	rows_read - Rows read
-- ROWS_RETURNED	BIGINT	rows_returned - Rows returned
-- DIRECT_READS	BIGINT	direct_reads - Direct reads from database
-- DIRECT_READ_REQS	BIGINT	direct_read_reqs - Direct read requests
-- DIRECT_WRITES	BIGINT	direct_writes - Direct writes to database
-- DIRECT_WRITE_REQS	BIGINT	direct_write_reqs - Direct write requests
-- POOL_DATA_L_READS	BIGINT	pool_data_l_reads - Buffer pool data logical reads
-- POOL_TEMP_DATA_L_READS	BIGINT	pool_temp_data_l_reads - Buffer pool temporary data logical reads
-- POOL_XDA_L_READS	BIGINT	pool_xda_l_reads - Buffer Pool XDA Data Logical Reads
-- POOL_TEMP_XDA_L_READS	BIGINT	pool_temp_xda_l_reads - Buffer pool temporary XDA data logical reads
-- POOL_INDEX_L_READS	BIGINT	pool_index_l_reads - Buffer pool index logical reads
-- POOL_TEMP_INDEX_L_READS	BIGINT	pool_temp_index_l_reads - Buffer pool temporary index logical reads
-- POOL_DATA_P_READS	BIGINT	pool_data_p_reads - Buffer pool data physical reads
-- POOL_TEMP_DATA_P_READS	BIGINT	pool_temp_data_p_reads - Buffer pool temporary data physical reads
-- POOL_XDA_P_READS	BIGINT	pool_xda_p_reads - Buffer pool XDA data physical reads
-- POOL_TEMP_XDA_P_READS	BIGINT	pool_temp_xda_p_reads - Buffer pool temporary XDA data physical reads
-- POOL_INDEX_P_READS	BIGINT	pool_index_p_reads - Buffer pool index physical reads
-- POOL_TEMP_INDEX_P_READS	BIGINT	pool_temp_index_p_reads - Buffer pool temporary index physical reads
-- POOL_DATA_WRITES	BIGINT	pool_data_writes - Buffer pool data writes
-- POOL_XDA_WRITES	BIGINT	pool_xda_writes - Buffer pool XDA data writes
-- POOL_INDEX_WRITES	BIGINT	pool_index_writes - Buffer pool index writes
-- TOTAL_SORTS	BIGINT	total_sorts - Total Sorts
-- POST_THRESHOLD_SORTS	BIGINT	post_threshold_sorts - Post threshold sorts
-- POST_SHRTHRESHOLD_SORTS	BIGINT	post_shrthreshold_sorts - Post shared threshold sorts
-- SORT_OVERFLOWS	BIGINT	sort_overflows - Sort overflows
-- WLM_QUEUE_TIME_TOTAL	BIGINT	wlm_queue_time_total - Workload manager total queue time
-- WLM_QUEUE_ASSIGNMENTS_TOTAL	BIGINT	wlm_queue_assignments_total - Workload manager total queue assignments
-- DEADLOCKS	BIGINT	deadlocks - Deadlocks detected
-- FCM_RECV_VOLUME	BIGINT	fcm_recv_volume - FCM recv volume
-- FCM_RECVS_TOTAL	BIGINT	fcm_recvs_total - FCM recvs total
-- FCM_SEND_VOLUME	BIGINT	fcm_send_volume - FCM send volume
-- FCM_SENDS_TOTAL	BIGINT	fcm_sends_total - FCM sends total
-- FCM_RECV_WAIT_TIME	BIGINT	fcm_recv_wait_time - FCM recv wait time
-- FCM_SEND_WAIT_TIME	BIGINT	fcm_send_wait_time - FCM send wait time
-- LOCK_TIMEOUTS	BIGINT	lock_timeouts - Number of lock timeouts
-- LOG_BUFFER_WAIT_TIME	BIGINT	log_buffer_wait_time - Log buffer wait time
-- NUM_LOG_BUFFER_FULL	BIGINT	num_log_buffer_full - Number of full log buffers
-- LOG_DISK_WAIT_TIME	BIGINT	log_disk_wait_time - Log disk wait time
-- LOG_DISK_WAITS_TOTAL	BIGINT	log_disk_waits_total - Log disk waits total
-- LAST_METRICS_UPDATE	TIMESTAMP	last_metrics_update - Metrics last update timestamp
-- NUM_COORD_EXEC	BIGINT	num_coord_exec - Number of executions by coordinator agent
-- NUM_COORD_EXEC_WITH_METRICS	BIGINT	num_coord_exec_with_metrics - Number of executions by coordinator agent
-- VALID	CHAR(1)	valid - Section validity indicator.
-- TOTAL_ROUTINE_TIME	BIGINT	total_routine_time - Total routine time
-- TOTAL_ROUTINE_INVOCATIONS	BIGINT	total_routine_invocations - Total routine invocations
-- ROUTINE_ID	BIGINT	routine_id - Routine ID monitor element
-- STMT_TYPE_ID	VARCHAR(32)	stmt_type_id - Statement type identifier
-- QUERY_COST_ESTIMATE	BIGINT	query_cost_estimate - Query cost estimate
-- STMT_PKG_CACHE_ID	BIGINT	stmt_pkgcache_id - Statement package cache identifier
-- COORD_STMT_EXEC_TIME	BIGINT	coord_stmt_exec_time - Execution time for statement by coordinator agent
-- STMT_EXEC_TIME	BIGINT	stmt_exec_time - Statement execution time
-- TOTAL_SECTION_TIME	BIGINT	total_section_time - Total section time
-- TOTAL_SECTION_PROC_TIME	BIGINT	total_section_proc_time - Total section processing time
-- TOTAL_ROUTINE_NON_SECT_TIME	BIGINT	total_routine_non_sect_time - Non-section routine execution time
-- TOTAL_ROUTINE_NON_SECT_PROC_TIME	BIGINT	total_routine_non_sect_proc_time - Non-section processing time
-- LOCK_WAITS_GLOBAL	BIGINT	lock_waits_global - Lock waits global
-- LOCK_WAIT_TIME_GLOBAL	BIGINT	lock_wait_time_global - Lock wait time global
-- LOCK_TIMEOUTS_GLOBAL	BIGINT	lock_timeouts_global - Lock timeouts global
-- LOCK_ESCALS_MAXLOCKS	BIGINT	lock_escals_maxlocks - Number of maxlocks lock escalations
-- LOCK_ESCALS_LOCKLIST	BIGINT	lock_escals_locklist - Number of locklist lock escalations
-- LOCK_ESCALS_GLOBAL	BIGINT	lock_escals_global - Number of global lock escalations
-- RECLAIM_WAIT_TIME	BIGINT	reclaim_wait_time - Reclaim wait time
-- SPACEMAPPAGE_RECLAIM_WAIT_TIME	BIGINT	spacemappage_reclaim_wait_time - Space map page reclaim wait time
-- CF_WAITS	BIGINT	cf_waits - Number of cluster caching facility waits
-- CF_WAIT_TIME	BIGINT	cf_wait_time - cluster caching facility wait time
-- POOL_DATA_GBP_L_READS	BIGINT	pool_data_gbp_l_reads - Group buffer pool data logical reads
-- POOL_DATA_GBP_P_READS	BIGINT	pool_data_gbp_p_reads - Group buffer pool data physical reads
-- POOL_DATA_LBP_PAGES_FOUND	BIGINT	pool_data_lbp_pages_found - Local buffer pool found data pages
-- POOL_DATA_GBP_INVALID_PAGES	BIGINT	pool_data_gbp_invalid_pages - Group buffer pool invalid data pages
-- POOL_INDEX_GBP_L_READS	BIGINT	pool_index_gbp_l_reads - Group buffer pool index logical reads
-- POOL_INDEX_GBP_P_READS	BIGINT	pool_index_gbp_p_reads - Group buffer pool index physical reads
-- POOL_INDEX_LBP_PAGES_FOUND	BIGINT	pool_index_lbp_pages_found - Local buffer pool index pages found
-- POOL_INDEX_GBP_INVALID_PAGES	BIGINT	pool_index_gbp_invalid_pages - Group buffer pool invalid index pages
-- POOL_XDA_GBP_L_READS	BIGINT	pool_xda_gbp_l_reads - Group buffer pool XDA data logical read requests
-- POOL_XDA_GBP_P_READS	BIGINT	pool_xda_gbp_p_reads - Group buffer pool XDA data physical read requests
-- POOL_XDA_LBP_PAGES_FOUND	BIGINT	pool_xda_lbp_pages_found - Local buffer pool XDA data pages found
-- POOL_XDA_GBP_INVALID_PAGES	BIGINT	pool_xda_gbp_invalid_pages - Group buffer pool invalid XDA data pages
-- AUDIT_EVENTS_TOTAL	BIGINT	audit_events_total - Total audit events
-- AUDIT_FILE_WRITES_TOTAL	BIGINT	audit_file_writes_total - Total Audit files written
-- AUDIT_FILE_WRITE_WAIT_TIME	BIGINT	audit_file_write_wait_time - Audit file write wait time
-- AUDIT_SUBSYSTEM_WAITS_TOTAL	BIGINT	audit_subsystem_waits_total - Total audit subsystem waits
-- AUDIT_SUBSYSTEM_WAIT_TIME	BIGINT	audit_subsystem_wait_time - Audit subsystem wait time
-- DIAGLOG_WRITES_TOTAL	BIGINT	diaglog_writes_total - Diag log total writes
-- DIAGLOG_WRITE_WAIT_TIME	BIGINT	diaglog_write_wait_time - Diag log write time
-- FCM_MESSAGE_RECVS_TOTAL	BIGINT	fcm_message_recvs_total - FCM message recvs total
-- FCM_MESSAGE_RECV_VOLUME	BIGINT	fcm_message_recv_volume - FCM message recv volume
-- FCM_MESSAGE_RECV_WAIT_TIME	BIGINT	fcm_message_recv_wait_time - FCM message recv wait time
-- FCM_MESSAGE_SENDS_TOTAL	BIGINT	fcm_message_sends_total - FCM message sends total
-- FCM_MESSAGE_SEND_VOLUME	BIGINT	fcm_message_send_volume - FCM message send volume
-- FCM_MESSAGE_SEND_WAIT_TIME	BIGINT	fcm_message_send_wait_time - FCM message send wait time
-- FCM_TQ_RECVS_TOTAL	BIGINT	fcm_tq_recvs_total - FCM tablequeue recvs total
-- FCM_TQ_RECV_VOLUME	BIGINT	fcm_tq_recv_volume - FCM tablequeue recv volume
-- FCM_TQ_RECV_WAIT_TIME	BIGINT	fcm_tq_recv_wait_time - FCM tablequeue recv wait time
-- FCM_TQ_SENDS_TOTAL	BIGINT	fcm_tq_sends_total - FCM tablequeue send total
-- FCM_TQ_SEND_VOLUME	BIGINT	fcm_tq_send_volume - FCM tablequeue send volume
-- FCM_TQ_SEND_WAIT_TIME	BIGINT	fcm_tq_send_wait_time - FCM tablequeue send wait time
-- NUM_LW_THRESH_EXCEEDED	BIGINT	num_lw_thresh_exceeded - Number of thresholds exceeded
-- THRESH_VIOLATIONS	BIGINT	thresh_violations - Number of threshold violations
-- TOTAL_APP_SECTION_EXECUTIONS	BIGINT	total_app_section_executions - Total section executions
-- TOTAL_ROUTINE_USER_CODE_PROC_TIME	BIGINT	total_routine_user_code_proc_time - Total routine user code processing time
-- TOTAL_ROUTINE_USER_CODE_TIME	BIGINT	total_routine_user_code_time - Total routine user code time
-- TQ_TOT_SEND_SPILLS	BIGINT	tq_tot_send_spills - Total number of table queue buffers overflowed
-- EVMON_WAIT_TIME	BIGINT	evmon_wait_time - Event monitor wait time
-- EVMON_WAITS_TOTAL	BIGINT	evmon_waits_total - Event monitor total waits
-- TOTAL_EXTENDED_LATCH_WAIT_TIME	BIGINT	total_extended_latch_wait_time - Total extended latch wait time
-- TOTAL_EXTENDED_LATCH_WAITS	BIGINT	total_extended_latch_waits - Total extended latch waits
-- MAX_COORD_STMT_EXEC_TIME	BIGINT	max_coord_stmt_exec_time - Maximum coordinator statement execution time
-- MAX_COORD_STMT_EXEC_TIMESTAMP	TIMESTAMP	max_coord_stmt_exec_timestamp - Maximum coordinator statement execution timestamp monitor element
-- TOTAL_DISP_RUN_QUEUE_TIME	BIGINT	total_disp_run_queue_time - Total dispatcher run queue time
-- QUERY_DATA_TAG_LIST	VARCHAR(32)	query_data_tag_list - Query data tag list
-- TOTAL_STATS_FABRICATION_TIME	BIGINT	total_stats_fabrication_time - Total statistics fabrication time
-- TOTAL_STATS_FABRICATIONS	BIGINT	total_stats_fabrications - Total statistics fabrications
-- TOTAL_SYNC_RUNSTATS_TIME	BIGINT	total_sync_runstats_time - Total synchronous RUNSTATS time
-- TOTAL_SYNC_RUNSTATS	BIGINT	total_sync_runstats - Total synchronous RUNSTATS activities
-- TOTAL_PEDS	BIGINT	total_peds - Total partial early distincts
-- DISABLED_PEDS	BIGINT	disabled_peds - Disabled partial early distincts
-- POST_THRESHOLD_PEDS	BIGINT	post_threshold_peds - Partial early distincts threshold
-- TOTAL_PEAS	BIGINT	total_peas - Total partial early aggregations
-- POST_THRESHOLD_PEAS	BIGINT	post_threshold_peas - Partial early aggregation threshold
-- TQ_SORT_HEAP_REQUESTS	BIGINT	tq_sort_heap_requests - Table queue sort heap requests
-- TQ_SORT_HEAP_REJECTIONS	BIGINT	tq_sort_heap_rejections - Table queue sort heap rejections
-- POOL_QUEUED_ASYNC_DATA_REQS	BIGINT	pool_queued_async_data_reqs - Data prefetch requests monitor element
-- POOL_QUEUED_ASYNC_INDEX_REQS	BIGINT	pool_queued_async_index_reqs - Index prefetch requests monitor element
-- POOL_QUEUED_ASYNC_XDA_REQS	BIGINT	pool_queued_async_xda_reqs - XDA prefetch requests monitor element
-- POOL_QUEUED_ASYNC_TEMP_DATA_REQS	BIGINT	pool_queued_async_temp_data_reqs - Data prefetch requests for temporary table spaces monitor element
-- POOL_QUEUED_ASYNC_TEMP_INDEX_REQS	BIGINT	pool_queued_async_temp_index_reqs - Index prefetch requests for temporary table spaces monitor element
-- POOL_QUEUED_ASYNC_TEMP_XDA_REQS	BIGINT	pool_queued_async_temp_xda_reqs - XDA data prefetch requests for temporary table spaces monitor element
-- POOL_QUEUED_ASYNC_OTHER_REQS	BIGINT	pool_queued_async_other_reqs - Non-prefetch requests monitor element
-- POOL_QUEUED_ASYNC_DATA_PAGES	BIGINT	pool_queued_async_data_pages - Data pages prefetch requests monitor element
-- POOL_QUEUED_ASYNC_INDEX_PAGES	BIGINT	pool_queued_async_index_pages - Index pages prefetch requests monitor element
-- POOL_QUEUED_ASYNC_XDA_PAGES	BIGINT	pool_queued_async_xda_pages - XDA pages prefetch requests monitor element
-- POOL_QUEUED_ASYNC_TEMP_DATA_PAGES	BIGINT	pool_queued_async_temp_data_pages - Data pages prefetch requests for temporary table spaces monitor element
-- POOL_QUEUED_ASYNC_TEMP_INDEX_PAGES	BIGINT	pool_queued_async_temp_index_pages - Index pages prefetch requests for temporary table spaces monitor element
-- POOL_QUEUED_ASYNC_TEMP_XDA_PAGES	BIGINT	pool_queued_async_temp_xda_pages - XDA data pages prefetch requests for temporary table spaces monitor element
-- POOL_FAILED_ASYNC_DATA_REQS	BIGINT	pool_failed_async_data_reqs - Failed data prefetch requests monitor element
-- POOL_FAILED_ASYNC_INDEX_REQS	BIGINT	pool_failed_async_index_reqs - Failed index prefetch requests monitor element
-- POOL_FAILED_ASYNC_XDA_REQS	BIGINT	pool_failed_async_xda_reqs - Failed XDA prefetch requests monitor element
-- POOL_FAILED_ASYNC_TEMP_DATA_REQS	BIGINT	pool_failed_async_temp_data_reqs - Failed data prefetch requests for temporary table spaces monitor element
-- POOL_FAILED_ASYNC_TEMP_INDEX_REQS	BIGINT	pool_failed_async_temp_index_reqs - Failed index prefetch requests for temporary table spaces monitor element
-- POOL_FAILED_ASYNC_TEMP_XDA_REQS	BIGINT	pool_failed_async_temp_xda_reqs - Failed XDA prefetch requests for temporary table spaces monitor element
-- POOL_FAILED_ASYNC_OTHER_REQS	BIGINT	pool_failed_async_other_reqs - Failed non-prefetch requests monitor element
-- PREFETCH_WAIT_TIME	BIGINT	prefetch_wait_time - Time waited for prefetch
-- PREFETCH_WAITS	BIGINT	prefetch_waits - Prefetcher wait count monitor element
-- POOL_DATA_GBP_INDEP_PAGES_FOUND_IN_LBP	BIGINT	pool_data_gbp_indep_pages_found_in_lbp - Group buffer pool independent data pages found in local buffer pool monitor element
-- POOL_INDEX_GBP_INDEP_PAGES_FOUND_IN_LBP	BIGINT	pool_index_gbp_indep_pages_found_in_lbp - Group buffer pool independent index pages found in local buffer pool monitor element
-- POOL_XDA_GBP_INDEP_PAGES_FOUND_IN_LBP	BIGINT	pool_xda_gbp_indep_pages_found_in_lbp - Group buffer pool XDA independent pages found in local buffer pool monitor element
-- NUM_WORKING_COPIES	BIGINT	Number of working copies.
-- IDA_SEND_WAIT_TIME	BIGINT	The total amount of time spent waiting to send data to an in-database analytics process.
-- IDA_SENDS_TOTAL	BIGINT	The total number of times data was sent to an in-database analytics process.
-- IDA_SEND_VOLUME	BIGINT	The total volume of data sent from the database server to an in-database analytics process. The value is reported in bytes.
-- IDA_RECV_WAIT_TIME	BIGINT	The total amount of time spent waiting to receive data from an in-database analytics process.
-- IDA_RECVS_TOTAL	BIGINT	The total number of times data was received from an in-database analytics process.
-- IDA_RECV_VOLUME	BIGINT	The total volume of data the database server received from an in-database analytics process. The value is reported in bytes.
-- STMTNO	INTEGER	stmtno - Statement number monitor element
-- NUM_ROUTINES	INTEGER	num_routines - Number of routines
-- ROWS_DELETED	BIGINT	rows_deleted - Rows deleted monitor element
-- ROWS_INSERTED	BIGINT	rows_inserted - Rows inserted monitor element
-- ROWS_UPDATED	BIGINT	rows_updated - Rows updated monitor element
-- TOTAL_HASH_JOINS	BIGINT	total_hash_joins - Total Hash Joins monitor element
-- TOTAL_HASH_LOOPS	BIGINT	total_hash_loops - Total Hash Loops monitor element
-- HASH_JOIN_OVERFLOWS	BIGINT	hash_join_overflows - Hash Join Overflows monitor element
-- HASH_JOIN_SMALL_OVERFLOWS	BIGINT	hash_join_small_overflows - Hash Join Small Overflows monitor element
-- POST_SHRTHRESHOLD_HASH_JOINS	BIGINT	post_shrthreshold_hash_joins - Post threshold hash joins monitor element
-- TOTAL_OLAP_FUNCS	BIGINT	total_olap_funcs - Total OLAP Functions monitor element
-- OLAP_FUNC_OVERFLOWS	BIGINT	olap_func_overflows - OLAP Function Overflows monitor element
-- INT_ROWS_DELETED	BIGINT	int_rows_deleted - Internal Rows Deleted monitor element
-- INT_ROWS_INSERTED	BIGINT	int_rows_inserted - Internal Rows Inserted monitor element
-- INT_ROWS_UPDATED	BIGINT	int_rows_updated - Internal Rows Updated monitor element
-- POOL_COL_L_READS	BIGINT	pool_col_l_reads - Buffer pool column-organized logical reads
-- POOL_TEMP_COL_L_READS	BIGINT	pool_temp_col_l_reads - Buffer pool column-organized temporary logical reads
-- POOL_COL_P_READS	BIGINT	pool_col_p_reads - Buffer pool column-organized physical reads
-- POOL_TEMP_COL_P_READS	BIGINT	pool_temp_col_p_reads - Buffer pool column-organized temporary physical reads
-- POOL_COL_LBP_PAGES_FOUND	BIGINT	pool_col_lbp_pages_found - Buffer pool column-organized LBP pages found
-- POOL_COL_WRITES	BIGINT	pool_col_writes - Buffer pool column-organized writes
-- POOL_COL_GBP_L_READS	BIGINT	pool_col_gbp_l_reads - Buffer pool column-organized GBP logical reads
-- POOL_COL_GBP_P_READS	BIGINT	pool_col_gbp_p_reads - Buffer pool column-organized GBP physical reads
-- POOL_COL_GBP_INVALID_PAGES	BIGINT	pool_col_gbp_invalid_pages - Buffer pool column-organized GBP invalid data pages
-- POOL_COL_GBP_INDEP_PAGES_FOUND_IN_LBP	BIGINT	pool_col_gbp_indep_pages_found_in_lbp - Buffer pool column-organized GBP independent pages found in local buffer pool
-- POOL_QUEUED_ASYNC_COL_REQS	BIGINT	pool_queued_async_col_reqs - Column-organized prefetch requests
-- POOL_QUEUED_ASYNC_TEMP_COL_REQS	BIGINT	pool_queued_async_temp_col_reqs - Column-organized temporary prefetch requests
-- POOL_QUEUED_ASYNC_COL_PAGES	BIGINT	pool_queued_async_col_pages - Column-organized page prefetch requests
-- POOL_QUEUED_ASYNC_TEMP_COL_PAGES	BIGINT	pool_queued_async_temp_col_pages - Column-organized page temporary prefetch requests
-- POOL_FAILED_ASYNC_COL_REQS	BIGINT	pool_failed_async_col_reqs - Failed column-organized prefetch requests
-- POOL_FAILED_ASYNC_TEMP_COL_REQS	BIGINT	pool_failed_async_temp_col_reqs - Failed column-organized temporary prefetch requests
-- TOTAL_COL_TIME	BIGINT	total_col_time - Total column-organized time
-- TOTAL_COL_PROC_TIME	BIGINT	total_col_proc_time - Total column-organized processing time
-- TOTAL_COL_EXECUTIONS	BIGINT	total_col_executions - Total column-organized executions
-- COMM_EXIT_WAIT_TIME	BIGINT	comm_exit_wait_time - Communication buffer exit wait time
-- COMM_EXIT_WAITS	BIGINT	comm_exit_waits - Communication buffer exit number of waits
-- POST_THRESHOLD_HASH_JOINS	BIGINT	post_threshold_hash_joins - Hash Join Threshold monitor element
-- TOTAL_HASH_GRPBYS	BIGINT	total_hash_grpbys - Total hash group by operations
-- HASH_GRPBY_OVERFLOWS	BIGINT	hash_grpby_overflows - Hash group by overflows
-- POST_THRESHOLD_HASH_GRPBYS	BIGINT	post_threshold_hash_grpbys - Hash group by threshold
-- POST_THRESHOLD_OLAP_FUNCS	BIGINT	post_threshold_olap_funcs - OLAP function threshold monitor element
-- SEMANTIC_ENV_ID	BIGINT	semantic_env_id - Query semantic compilation environment ID monitor element
-- STMTID	BIGINT	stmtid - Query statement ID monitor element
-- PLANID	BIGINT	planid - Query plan ID monitor element
-- PREP_WARNING	INTEGER	prep_warning - Prepare warning SQLCODE monitor element
-- PREP_WARNING_REASON	INTEGER	prep_warning_reason - Prepare warning SQLCODE reason identifier monitor element
-- POST_THRESHOLD_COL_VECTOR_CONSUMERS	BIGINT	post_threshold_col_vector_consumers - Post threshold columnar_vector consumers
-- TOTAL_COL_VECTOR_CONSUMERS	BIGINT	total_col_vector_consumers - Total columnar_vector consumers
-- ACTIVE_HASH_GRPBYS_TOP	BIGINT	active_hash_grpbys_top - Active hash Group By operations high watermark
-- ACTIVE_HASH_JOINS_TOP	BIGINT	active_hash_joins_top - Active hash joins operations high watermark
-- ACTIVE_OLAP_FUNCS_TOP	BIGINT	active_olap_funcs_top - Active OLAP functions operations high watermark
-- ACTIVE_PEAS_TOP	BIGINT	active_peas_top - Active partial early aggregations operations high watermark
-- ACTIVE_PEDS_TOP	BIGINT	active_peds_top - Active partial early distinct operations high watermark
-- ACTIVE_SORT_CONSUMERS_TOP	BIGINT	active_sort_consumers_top - Active sort consumers high watermark
-- ACTIVE_SORTS_TOP	BIGINT	active_sorts_top - Active Sorts high watermark
-- ACTIVE_COL_VECTOR_CONSUMERS_TOP	BIGINT	active_col_vector_consumers_top - Active columnar_vector consumers high watermark
-- SORT_CONSUMER_HEAP_TOP	BIGINT	sort_consumer_heap_top - Individual private sort heap consumer high watermark
-- SORT_CONSUMER_SHRHEAP_TOP	BIGINT	sort_consumer_shrheap_top - Individual shared sort heap consumer high watermark
-- SORT_HEAP_TOP	BIGINT	sort_heap_top - Sort private heap high watermark
-- SORT_SHRHEAP_TOP	BIGINT	sort_shrheap_top - Sort share heap high watermark
-- TOTAL_INDEX_BUILD_TIME	BIGINT	total_index_build_time - Total time spent building indexes due to index creation
-- TOTAL_INDEX_BUILD_PROC_TIME	BIGINT	total_index_build_proc_time - Total non-wait time spent building indexes due to index creation
-- TOTAL_INDEXES_BUILT	BIGINT	total_indexes_built - Total number of indexes built
-- STMT_TEXT	CLOB(2M)	stmt_text - SQL statement text
-- COMP_ENV_DESC	BLOB(10K)	comp_env_desc - Compilation environment handle. You can use the existing COMPILATION_ENV table function to get the detailed compilation environment of the specific statement if needed.
-- MAX_COORD_STMT_EXEC_TIME_ARGS	BLOB(10M)	max_coord_stmt_exec_time_args - Maximum coordinator statement execution time arguments
------------------------------------------------------------------
SELECT
 A.MEMBER
,A.SECTION_TYPE
,A.INSERT_TIMESTAMP
,A.EXECUTABLE_ID
,A.PACKAGE_SCHEMA
,A.PACKAGE_NAME
,A.PACKAGE_VERSION_ID
,A.SECTION_NUMBER
,A.EFFECTIVE_ISOLATION
,A.NUM_EXECUTIONS
,A.NUM_EXEC_WITH_METRICS
,A.PREP_TIME
,A.TOTAL_ACT_TIME
,A.TOTAL_ACT_WAIT_TIME
,A.TOTAL_CPU_TIME
,A.POOL_READ_TIME
,A.POOL_WRITE_TIME
,A.DIRECT_READ_TIME
,A.DIRECT_WRITE_TIME
,A.LOCK_WAIT_TIME
,A.TOTAL_SECTION_SORT_TIME
,A.TOTAL_SECTION_SORT_PROC_TIME
,A.TOTAL_SECTION_SORTS
,A.LOCK_ESCALS
,A.LOCK_WAITS
,A.ROWS_MODIFIED
,A.ROWS_READ
,A.ROWS_RETURNED
,A.DIRECT_READS
,A.DIRECT_READ_REQS
,A.DIRECT_WRITES
,A.DIRECT_WRITE_REQS
,A.POOL_DATA_L_READS
,A.POOL_TEMP_DATA_L_READS
,A.POOL_XDA_L_READS
,A.POOL_TEMP_XDA_L_READS
,A.POOL_INDEX_L_READS
,A.POOL_TEMP_INDEX_L_READS
,A.POOL_DATA_P_READS
,A.POOL_TEMP_DATA_P_READS
,A.POOL_XDA_P_READS
,A.POOL_TEMP_XDA_P_READS
,A.POOL_INDEX_P_READS
,A.POOL_TEMP_INDEX_P_READS
,A.POOL_DATA_WRITES
,A.POOL_XDA_WRITES
,A.POOL_INDEX_WRITES
,A.TOTAL_SORTS
,A.POST_THRESHOLD_SORTS
,A.POST_SHRTHRESHOLD_SORTS
,A.SORT_OVERFLOWS
,A.WLM_QUEUE_TIME_TOTAL
,A.WLM_QUEUE_ASSIGNMENTS_TOTAL
,A.DEADLOCKS
,A.FCM_RECV_VOLUME
,A.FCM_RECVS_TOTAL
,A.FCM_SEND_VOLUME
,A.FCM_SENDS_TOTAL
,A.FCM_RECV_WAIT_TIME
,A.FCM_SEND_WAIT_TIME
,A.LOCK_TIMEOUTS
,A.LOG_BUFFER_WAIT_TIME
,A.NUM_LOG_BUFFER_FULL
,A.LOG_DISK_WAIT_TIME
,A.LOG_DISK_WAITS_TOTAL
,A.LAST_METRICS_UPDATE
,A.NUM_COORD_EXEC
,A.NUM_COORD_EXEC_WITH_METRICS
,A.VALID
,A.TOTAL_ROUTINE_TIME
,A.TOTAL_ROUTINE_INVOCATIONS
,A.ROUTINE_ID
,A.STMT_TYPE_ID
,A.QUERY_COST_ESTIMATE
,A.STMT_PKG_CACHE_ID
,A.COORD_STMT_EXEC_TIME
,A.STMT_EXEC_TIME
,A.TOTAL_SECTION_TIME
,A.TOTAL_SECTION_PROC_TIME
,A.TOTAL_ROUTINE_NON_SECT_TIME
,A.TOTAL_ROUTINE_NON_SECT_PROC_TIME
,A.LOCK_WAITS_GLOBAL
,A.LOCK_WAIT_TIME_GLOBAL
,A.LOCK_TIMEOUTS_GLOBAL
,A.LOCK_ESCALS_MAXLOCKS
,A.LOCK_ESCALS_LOCKLIST
,A.LOCK_ESCALS_GLOBAL
,A.RECLAIM_WAIT_TIME
,A.SPACEMAPPAGE_RECLAIM_WAIT_TIME
,A.CF_WAITS
,A.CF_WAIT_TIME
,A.POOL_DATA_GBP_L_READS
,A.POOL_DATA_GBP_P_READS
,A.POOL_DATA_LBP_PAGES_FOUND
,A.POOL_DATA_GBP_INVALID_PAGES
,A.POOL_INDEX_GBP_L_READS
,A.POOL_INDEX_GBP_P_READS
,A.POOL_INDEX_LBP_PAGES_FOUND
,A.POOL_INDEX_GBP_INVALID_PAGES
,A.POOL_XDA_GBP_L_READS
,A.POOL_XDA_GBP_P_READS
,A.POOL_XDA_LBP_PAGES_FOUND
,A.POOL_XDA_GBP_INVALID_PAGES
,A.AUDIT_EVENTS_TOTAL
,A.AUDIT_FILE_WRITES_TOTAL
,A.AUDIT_FILE_WRITE_WAIT_TIME
,A.AUDIT_SUBSYSTEM_WAITS_TOTAL
,A.AUDIT_SUBSYSTEM_WAIT_TIME
,A.DIAGLOG_WRITES_TOTAL
,A.DIAGLOG_WRITE_WAIT_TIME
,A.FCM_MESSAGE_RECVS_TOTAL
,A.FCM_MESSAGE_RECV_VOLUME
,A.FCM_MESSAGE_RECV_WAIT_TIME
,A.FCM_MESSAGE_SENDS_TOTAL
,A.FCM_MESSAGE_SEND_VOLUME
,A.FCM_MESSAGE_SEND_WAIT_TIME
,A.FCM_TQ_RECVS_TOTAL
,A.FCM_TQ_RECV_VOLUME
,A.FCM_TQ_RECV_WAIT_TIME
,A.FCM_TQ_SENDS_TOTAL
,A.FCM_TQ_SEND_VOLUME
,A.FCM_TQ_SEND_WAIT_TIME
,A.NUM_LW_THRESH_EXCEEDED
,A.THRESH_VIOLATIONS
,A.TOTAL_APP_SECTION_EXECUTIONS
,A.TOTAL_ROUTINE_USER_CODE_PROC_TIME
,A.TOTAL_ROUTINE_USER_CODE_TIME
,A.TQ_TOT_SEND_SPILLS
,A.EVMON_WAIT_TIME
,A.EVMON_WAITS_TOTAL
,A.TOTAL_EXTENDED_LATCH_WAIT_TIME
,A.TOTAL_EXTENDED_LATCH_WAITS
,A.MAX_COORD_STMT_EXEC_TIME
,A.MAX_COORD_STMT_EXEC_TIMESTAMP
,A.TOTAL_DISP_RUN_QUEUE_TIME
,A.QUERY_DATA_TAG_LIST
,A.TOTAL_STATS_FABRICATION_TIME
,A.TOTAL_STATS_FABRICATIONS
,A.TOTAL_SYNC_RUNSTATS_TIME
,A.TOTAL_SYNC_RUNSTATS
,A.TOTAL_PEDS
,A.DISABLED_PEDS
,A.POST_THRESHOLD_PEDS
,A.TOTAL_PEAS
,A.POST_THRESHOLD_PEAS
,A.TQ_SORT_HEAP_REQUESTS
,A.TQ_SORT_HEAP_REJECTIONS
,A.POOL_QUEUED_ASYNC_DATA_REQS
,A.POOL_QUEUED_ASYNC_INDEX_REQS
,A.POOL_QUEUED_ASYNC_XDA_REQS
,A.POOL_QUEUED_ASYNC_TEMP_DATA_REQS
,A.POOL_QUEUED_ASYNC_TEMP_INDEX_REQS
,A.POOL_QUEUED_ASYNC_TEMP_XDA_REQS
,A.POOL_QUEUED_ASYNC_OTHER_REQS
,A.POOL_QUEUED_ASYNC_DATA_PAGES
,A.POOL_QUEUED_ASYNC_INDEX_PAGES
,A.POOL_QUEUED_ASYNC_XDA_PAGES
,A.POOL_QUEUED_ASYNC_TEMP_DATA_PAGES
,A.POOL_QUEUED_ASYNC_TEMP_INDEX_PAGES
,A.POOL_QUEUED_ASYNC_TEMP_XDA_PAGES
,A.POOL_FAILED_ASYNC_DATA_REQS
,A.POOL_FAILED_ASYNC_INDEX_REQS
,A.POOL_FAILED_ASYNC_XDA_REQS
,A.POOL_FAILED_ASYNC_TEMP_DATA_REQS
,A.POOL_FAILED_ASYNC_TEMP_INDEX_REQS
,A.POOL_FAILED_ASYNC_TEMP_XDA_REQS
,A.POOL_FAILED_ASYNC_OTHER_REQS
,A.PREFETCH_WAIT_TIME
,A.PREFETCH_WAITS
,A.POOL_DATA_GBP_INDEP_PAGES_FOUND_IN_LBP
,A.POOL_INDEX_GBP_INDEP_PAGES_FOUND_IN_LBP
,A.POOL_XDA_GBP_INDEP_PAGES_FOUND_IN_LBP
,A.NUM_WORKING_COPIES
,A.IDA_SEND_WAIT_TIME
,A.IDA_SENDS_TOTAL
,A.IDA_SEND_VOLUME
,A.IDA_RECV_WAIT_TIME
,A.IDA_RECVS_TOTAL
,A.IDA_RECV_VOLUME
,A.STMTNO
,A.NUM_ROUTINES
,A.ROWS_DELETED
,A.ROWS_INSERTED
,A.ROWS_UPDATED
,A.TOTAL_HASH_JOINS
,A.TOTAL_HASH_LOOPS
,A.HASH_JOIN_OVERFLOWS
,A.HASH_JOIN_SMALL_OVERFLOWS
,A.POST_SHRTHRESHOLD_HASH_JOINS
,A.TOTAL_OLAP_FUNCS
,A.OLAP_FUNC_OVERFLOWS
,A.INT_ROWS_DELETED
,A.INT_ROWS_INSERTED
,A.INT_ROWS_UPDATED
,A.POOL_COL_L_READS
,A.POOL_TEMP_COL_L_READS
,A.POOL_COL_P_READS
,A.POOL_TEMP_COL_P_READS
,A.POOL_COL_LBP_PAGES_FOUND
,A.POOL_COL_WRITES
,A.POOL_COL_GBP_L_READS
,A.POOL_COL_GBP_P_READS
,A.POOL_COL_GBP_INVALID_PAGES
,A.POOL_COL_GBP_INDEP_PAGES_FOUND_IN_LBP
,A.POOL_QUEUED_ASYNC_COL_REQS
,A.POOL_QUEUED_ASYNC_TEMP_COL_REQS
,A.POOL_QUEUED_ASYNC_COL_PAGES
,A.POOL_QUEUED_ASYNC_TEMP_COL_PAGES
,A.POOL_FAILED_ASYNC_COL_REQS
,A.POOL_FAILED_ASYNC_TEMP_COL_REQS
,A.TOTAL_COL_TIME
,A.TOTAL_COL_PROC_TIME
,A.TOTAL_COL_EXECUTIONS
,A.COMM_EXIT_WAIT_TIME
,A.COMM_EXIT_WAITS
,A.POST_THRESHOLD_HASH_JOINS
,A.TOTAL_HASH_GRPBYS
,A.HASH_GRPBY_OVERFLOWS
,A.POST_THRESHOLD_HASH_GRPBYS
,A.POST_THRESHOLD_OLAP_FUNCS
,A.SEMANTIC_ENV_ID
,A.STMTID
,A.PLANID
,A.PREP_WARNING
,A.PREP_WARNING_REASON
,A.POST_THRESHOLD_COL_VECTOR_CONSUMERS
,A.TOTAL_COL_VECTOR_CONSUMERS
,A.ACTIVE_HASH_GRPBYS_TOP
,A.ACTIVE_HASH_JOINS_TOP
,A.ACTIVE_OLAP_FUNCS_TOP
,A.ACTIVE_PEAS_TOP
,A.ACTIVE_PEDS_TOP
,A.ACTIVE_SORT_CONSUMERS_TOP
,A.ACTIVE_SORTS_TOP
,A.ACTIVE_COL_VECTOR_CONSUMERS_TOP
,A.SORT_CONSUMER_HEAP_TOP
,A.SORT_CONSUMER_SHRHEAP_TOP
,A.SORT_HEAP_TOP
,A.SORT_SHRHEAP_TOP
,A.TOTAL_INDEX_BUILD_TIME
,A.TOTAL_INDEX_BUILD_PROC_TIME
,A.TOTAL_INDEXES_BUILT
,A.STMT_TEXT
,A.COMP_ENV_DESC
,A.MAX_COORD_STMT_EXEC_TIME_ARGS
FROM 
TABLE(MON_GET_PKG_CACHE_STMT ( 'D', NULL, NULL, -2)) as A -- D Dynamic -2 tous membres 
WHERE 1=1 
AND A.STMT_TEXT like '%S_EVT_ACT%'
-- AND A.SECTION_TYPE	= 'S' -- section_type D: dynamic S: static
--AND A.NUM_EXEC_WITH_METRICS <> 0 
ORDER BY A.NUM_EXEC_WITH_METRICS DESC
FOR FETCH ONLY WITH UR;

------------------------------------------------------------------
-- §120_40_00A MON_GET_PKG_CACHE_STMT main columns
------------------------------------------------------------------
SELECT
 A.MEMBER
,A.SECTION_TYPE
,A.INSERT_TIMESTAMP
,A.EXECUTABLE_ID
,A.EFFECTIVE_ISOLATION
,A.NUM_EXECUTIONS
,A.PREP_TIME
,A.TOTAL_ACT_TIME
,A.TOTAL_ACT_WAIT_TIME
,A.TOTAL_CPU_TIME
,A.DIRECT_READ_TIME
,A.DIRECT_WRITE_TIME
,A.LOCK_WAIT_TIME
,A.TOTAL_SECTION_SORT_TIME
,A.TOTAL_SECTION_SORTS
,A.LOCK_ESCALS
,A.LOCK_WAITS
,A.ROWS_MODIFIED
,A.ROWS_READ
,A.ROWS_RETURNED
,A.DIRECT_READS
,A.DIRECT_READ_REQS
,A.DIRECT_WRITES
,A.DIRECT_WRITE_REQS
,A.POOL_DATA_L_READS
,A.POOL_DATA_P_READS
,A.POOL_INDEX_P_READS
,A.POOL_DATA_WRITES
,A.POOL_INDEX_WRITES
,A.TOTAL_SORTS
,A.SORT_OVERFLOWS
,A.DEADLOCKS
,A.FCM_RECV_VOLUME
,A.LOCK_TIMEOUTS
,A.LAST_METRICS_UPDATE
,A.NUM_COORD_EXEC
,A.TOTAL_ROUTINE_TIME
,A.TOTAL_ROUTINE_INVOCATIONS
,A.ROUTINE_ID
,A.STMT_TYPE_ID
,A.QUERY_COST_ESTIMATE
,A.STMT_PKG_CACHE_ID
,A.STMT_EXEC_TIME
,A.TOTAL_SECTION_TIME
,A.TOTAL_SECTION_PROC_TIME
,A.TOTAL_ROUTINE_NON_SECT_TIME
,A.TOTAL_ROUTINE_NON_SECT_PROC_TIME
,A.LOCK_WAITS_GLOBAL
,A.POOL_DATA_LBP_PAGES_FOUND
,A.DIAGLOG_WRITES_TOTAL
,A.FCM_TQ_RECVS_TOTAL
,A.TOTAL_APP_SECTION_EXECUTIONS
,A.TOTAL_ROUTINE_USER_CODE_PROC_TIME
,A.TOTAL_EXTENDED_LATCH_WAITS
,A.MAX_COORD_STMT_EXEC_TIME
,A.MAX_COORD_STMT_EXEC_TIMESTAMP
,A.PREFETCH_WAIT_TIME
,A.POOL_DATA_GBP_INDEP_PAGES_FOUND_IN_LBP
,A.POOL_INDEX_GBP_INDEP_PAGES_FOUND_IN_LBP
,A.NUM_WORKING_COPIES
,A.STMTNO
,A.NUM_ROUTINES
,A.ROWS_DELETED
,A.ROWS_INSERTED
,A.ROWS_UPDATED
,A.TOTAL_HASH_JOINS
,A.SEMANTIC_ENV_ID
,A.STMTID
,A.PLANID
,A.PREP_WARNING
,A.PREP_WARNING_REASON
,A.SORT_CONSUMER_SHRHEAP_TOP
,A.SORT_SHRHEAP_TOP
,A.STMT_TEXT
FROM 
TABLE(MON_GET_PKG_CACHE_STMT ( 'D', NULL, NULL, -2)) as A -- D Dynamic -2 tous membres 
WHERE 1=1 
--AND A.STMT_TEXT like '%TR_SAD_DISCOUNT%'
-- AND A.SECTION_TYPE	= 'S' -- section_type D: dynamic S: static
--AND A.NUM_EXEC_WITH_METRICS <> 0 
ORDER BY A.NUM_EXEC_WITH_METRICS DESC
FETCH FIRST 100 ROW ONLY
FOR FETCH ONLY WITH UR;

------------------------------------------------------------------
-- §120_40_01 MON_GET_PKG_CACHE_STMT recherche ordres les plus lents
------------------------------------------------------------------
SELECT A.*, 
A.TOTAL_CPU_TIME / A.NUM_EXEC_WITH_METRICS AS AVG_CPU_TIME
FROM TABLE(MON_GET_PKG_CACHE_STMT ( 'D', NULL, NULL, -2)) as A 
WHERE 1=1 
-- AND A.SECTION_TYPE	= 'S' -- section_type D: dynamic S: static
AND A.NUM_EXEC_WITH_METRICS <> 0 
ORDER BY AVG_CPU_TIME DESC
FOR FETCH ONLY WITH UR;

------------------------------------------------------------------
-- §120_40_02 MON_GET_PKG_CACHE_STMT WLM pourcentage d'ordres de moins de 150000 timerons et de moins de 30 s 
------------------------------------------------------------------
with smallcost as
(
select sum(num_coord_exec) as smallcost from
table(mon_get_pkg_cache_stmt(null,null,null,-2))
where query_cost_estimate < 150000
),
smalltime as
(
select sum(num_coord_exec) as smalltime from
table(mon_get_pkg_cache_stmt(null,null,null,-2))
where (coord_stmt_exec_time / nullif(num_coord_exec,0)) < 30
),
total as
(
select sum(num_coord_exec) as total
from table(mon_get_pkg_cache_stmt(null,null,null,-2))
)
select (smallcost * 100) / total as pctsmallcost,
(smalltime * 100) / total as pctsmalltime
from smallcost, smalltime, total
FOR FETCH ONLY WITH UR; 

------------------------------------------------------------------
-- §120_40_03 MON_GET_PKG_CACHE_STMT recherche ordres de MAJ sur une table
------------------------------------------------------------------
SELECT
A.STMT_TEXT  
--A.*
FROM 
TABLE(MON_GET_PKG_CACHE_STMT ( 'D', NULL, NULL, -2)) as A -- D Dynamic -2 tous membres 
WHERE 1=1 
AND A.STMT_TEXT like '%UPDATE SIEBEL.S_EVT_ACT %'
AND A.STMT_TYPE_ID = 'DML, Insert/Update/Delete'
ORDER BY A.NUM_EXEC_WITH_METRICS DESC
FOR FETCH ONLY WITH UR;
 
 ------------------------------------------------------------------
-- §120_40_04 MON_GET_PKG_CACHE_STMT recherche niveau isolation des ordres
-- EFFECTIVE_ISOLATION	CHAR(2)	effective_isolation - Effective isolation. This is the isolation value in effect for the section; it can be different from what it was originally requested at compilation time.
------------------------------------------------------------------
SELECT 
 A.STMT_TYPE_ID
,A.EFFECTIVE_ISOLATION
,A.NUM_EXECUTIONS
,A.STMT_TEXT
FROM TABLE(MON_GET_PKG_CACHE_STMT ( 'D', NULL, NULL, -2)) as A 
WHERE 1=1 
-- AND A.SECTION_TYPE	= 'S' -- section_type D: dynamic S: static
--ORDER BY A.EFFECTIVE_ISOLATION
FOR FETCH ONLY WITH UR;

------------------------------------------------------------------
-- §120_40_05 MON_GET_PKG_CACHE_STMT proportions niveaux d'isolation
------------------------------------------------------------------
SELECT 
 A.STMT_TYPE_ID
,A.EFFECTIVE_ISOLATION
,sum(A.NUM_EXECUTIONS) AS SUM_NUM_EXECUTIONS 
FROM TABLE(MON_GET_PKG_CACHE_STMT ( 'D', NULL, NULL, -2)) as A 
WHERE 1=1
GROUP BY A.STMT_TYPE_ID, A.EFFECTIVE_ISOLATION
-- AND A.SECTION_TYPE	= 'S' -- section_type D: dynamic S: static
--ORDER BY A.EFFECTIVE_ISOLATION
FOR FETCH ONLY WITH UR;

-- en comptant le nb d'appel des requetes
WITH B (NB_TOT) AS (
SELECT 
sum(NUM_EXECUTIONS) 
FROM TABLE(MON_GET_PKG_CACHE_STMT ( 'D', NULL, NULL, -2)) 
)
SELECT 
 A.EFFECTIVE_ISOLATION
,100 * sum(A.NUM_EXECUTIONS) / B.NB_TOT  AS PCT_EXECUTIONS 
FROM TABLE(MON_GET_PKG_CACHE_STMT ( 'D', NULL, NULL, -2)) as A
, B 
WHERE 1=1
GROUP BY A.EFFECTIVE_ISOLATION,B.NB_TOT
FOR FETCH ONLY WITH UR;
 
 -- This example shows how to identify and analyze a particularly expensive statement in the package cache by looking at the monitoring metrics available per section. 
-- First, issue a query similar to the following SELECT statement to determine the CPU time usage of sections.
SELECT executable_id,
       Total_cpu_time,
       Varchar(stmt_text, 100) as stmt_text
FROM TABLE(MON_GET_PKG_CACHE_STMT (NULL, NULL,NULL, -1)) AS T
order by Total_cpu_time desc
FETCH FIRST 10 ROW ONLY
FOR FETCH ONLY WITH UR;


--EXECUTABLE_ID                                                    TOTAL_CPU_TIME STMT_TEXT
-- ---------------------------------------------------------------- -------------- ----------------------------------------------------------------------------------------------------
-- 0000000100000000000000000000d27500000000000220171109030037678772          20222 CALL SIEBTRUN ('SIEBEL.S_ETL_D_IMG_18' )
-- 0000000100000000000000000000db2400000000000220171109091019687388             86 INSERT INTO siebel.GEO_SUPERVISION_CONNECTION_TRACKING(CONNECTION, USER_DISTINCT, ALL_SESSION, USER_

-- To examine the access plan for the expensive SELECT statement, pass its executable_id to the EXPLAIN_FROM_SECTION procedure. 
-- Place the output in the Explain tables in the MYSCHEMA schema. => attention schema en MAJ
CALL EXPLAIN_FROM_SECTION ( x'0000000100000000000000000000d27500000000000220171109030037678772', 'M', NULL, 0, 'DB2CRM', ?, ?, ?, ?, ? );
CALL EXPLAIN_FROM_SECTION ( x'00000001000000000000000000f4a1fb00000000000220200331123632490605', 'M', NULL, 0, 'DABADIPA', ?, ?, ?, ?, ? );


-- extraction du plan
--db2exfmt -d SIEBEL -1 -o req01_db2exfmt.log