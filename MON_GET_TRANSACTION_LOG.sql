-----------------------------------------------------------------------
-- §120_16_00 MON_GET_TRANSACTION_LOG table function returns information about the transaction logging subsystem for the currently connected database.
-----------------------------------------------------------------------
-- TOTAL_LOG_AVAILABLE	BIGINT	total_log_available - Total Log Available monitor element
-- TOTAL_LOG_USED	BIGINT	total_log_used - Total Log Space Used monitor element
-- SEC_LOG_USED_TOP	BIGINT	sec_log_used_top - Maximum Secondary Log Space Used monitor element
-- TOT_LOG_USED_TOP	BIGINT	tot_log_used_top - Maximum Total Log Space Used monitor element
-- SEC_LOGS_ALLOCATED	BIGINT	sec_logs_allocated - Secondary Logs Allocated Currently monitor element
-- LOG_READS	BIGINT	log_reads - Number of Log Pages Read monitor element
-- LOG_READ_TIME	BIGINT	log_read_time - Log Read Time monitor element
-- LOG_WRITES	BIGINT	log_writes - Number of Log Pages Written monitor element
-- LOG_WRITE_TIME	BIGINT	log_write_time - Log Write Time monitor element
-- NUM_LOG_WRITE_IO	BIGINT	num_log_write_io - Number of Log Writes monitor element
-- NUM_LOG_READ_IO	BIGINT	num_log_read_io - Number of Log Reads monitor element
-- NUM_LOG_PART_PAGE_IO	BIGINT	num_log_part_page_io - Number of Partial Log Page Writes monitor element
-- NUM_LOG_BUFFER_FULL	BIGINT	num_log_buffer_full - Number of times full log buffer caused agents to wait monitor element
-- NUM_LOG_DATA_FOUND_IN_BUFFER	BIGINT	num_log_data_found_in_buffer - Number of Log Data Found In Buffer monitor element
-- APPLID_HOLDING_OLDEST_XACT	BIGINT	Application handle holding the oldest transaction
-- LOG_TO_REDO_FOR_RECOVERY	BIGINT	log_to_redo_for_recovery - Amount of Log to be Redone for Recovery monitor element
-- LOG_HELD_BY_DIRTY_PAGES	BIGINT	log_held_by_dirty_pages - Amount of Log Space Accounted for by Dirty Pages monitor element
-- FIRST_ACTIVE_LOG	BIGINT	first_active_log - First Active Log File Number monitor element
-- LAST_ACTIVE_LOG	BIGINT	last_active_log - Last Active Log File Number monitor element
-- CURRENT_ACTIVE_LOG	BIGINT	current_active_log - Current Active Log File Number monitor element
-- CURRENT_ARCHIVE_LOG	BIGINT	current_archive_log - Current® Archive Log File Number monitor element
-- CUR_COMMIT_DISK_LOG_READS	BIGINT	The number of times the currently committed version of a row was retrieved via a log read from disk (versus log buffer)
-- CUR_COMMIT_TOTAL_LOG_READS	BIGINT	The total number of times the currently committed version of a row was retrieved from the logs (log buffer and disk)
-- CUR_COMMIT_LOG_BUFF_LOG_READS	BIGINT	This is calculated as CUR_COMMIT_TOTAL_LOG_READS - CUR_COMMIT_DISK_LOG_READS
-- ARCHIVE_METHOD1_STATUS	SMALLINT	The result of the most recent log archive attempt. Possible values are 1 for Success or 0 for Failure or Null if not applicable.
-- METHOD1_NEXT_LOG_TO_ARCHIVE	BIGINT	The next log file to be archived.
-- METHOD1_FIRST_FAILURE	BIGINT	The first log file that was unsuccessfully archived.
-- ARCHIVE_METHOD2_STATUS	SMALLINT	The result of the most recent secondary log archive attempt. Possible values are 1 for Success or 0 for Failure or Null if not applicable.
-- METHOD2_NEXT_LOG_TO_ARCHIVE	BIGINT	The next secondary log file to be archived.
-- METHOD2_FIRST_FAILURE	BIGINT	The first secondary log file that was unsuccessfully archived.
-- LOG_CHAIN_ID	BIGINT	The identifier of the log chain number
-- CURRENT_LSO	BIGINT	The current log sequence offset
-- CURRENT_LSN	BIGINT	The current log sequence number
-- OLDEST_TX_LSN	BIGINT	The log sequence number associated with the oldest transaction running.
-- NUM_LOGS_AVAIL_FOR_RENAME	INTEGER	If using log archiving, this is the number of log files maintained in the log path for the purpose of reusing them. Otherwise its value is 0.
-- NUM_INDOUBT_TRANS	BIGINT	num_indoubt_trans - Number of Indoubt Transactions monitor element
-- LOG_HADR_WAIT_TIME	BIGINT	Time spent waiting on HADR processing.
-- LOG_HADR_WAITS_TOTAL	BIGINT	Total number of times the transaction log sub-system waited for HADR processing.
-----------------------------------------------------------------------
SELECT
 A.TOTAL_LOG_AVAILABLE
,A.TOTAL_LOG_USED
,A.SEC_LOG_USED_TOP
,A.TOT_LOG_USED_TOP
,A.SEC_LOGS_ALLOCATED
,A.LOG_READS
,A.LOG_READ_TIME
,A.LOG_WRITES
,A.LOG_WRITE_TIME
,A.NUM_LOG_WRITE_IO
,A.NUM_LOG_READ_IO
,A.NUM_LOG_PART_PAGE_IO
,A.NUM_LOG_BUFFER_FULL
,A.NUM_LOG_DATA_FOUND_IN_BUFFER
,A.APPLID_HOLDING_OLDEST_XACT
,A.LOG_TO_REDO_FOR_RECOVERY
,A.LOG_HELD_BY_DIRTY_PAGES
,A.FIRST_ACTIVE_LOG
,A.LAST_ACTIVE_LOG
,A.CURRENT_ACTIVE_LOG
,A.CURRENT_ARCHIVE_LOG
,A.CUR_COMMIT_DISK_LOG_READS
,A.CUR_COMMIT_TOTAL_LOG_READS
,A.CUR_COMMIT_LOG_BUFF_LOG_READS
,A.ARCHIVE_METHOD1_STATUS
,A.METHOD1_NEXT_LOG_TO_ARCHIVE
,A.METHOD1_FIRST_FAILURE
,A.ARCHIVE_METHOD2_STATUS
,A.METHOD2_NEXT_LOG_TO_ARCHIVE
,A.METHOD2_FIRST_FAILURE
,A.LOG_CHAIN_ID
,A.CURRENT_LSO
,A.CURRENT_LSN
,A.OLDEST_TX_LSN
,A.NUM_LOGS_AVAIL_FOR_RENAME
,A.NUM_INDOUBT_TRANS
,A.LOG_HADR_WAIT_TIME
,A.LOG_HADR_WAITS_TOTAL
from table(mon_get_transaction_log(-1)) as A
;

-----------------------------------------------------------------------
-- §120_16_02 MON_GET_TRANSACTION_LOG full event log / find application holding the oldest log
-----------------------------------------------------------------------
SELECT
 A.TOTAL_LOG_AVAILABLE
,A.TOTAL_LOG_USED
,A.SEC_LOG_USED_TOP
,A.TOT_LOG_USED_TOP
,A.SEC_LOGS_ALLOCATED
,A.APPLID_HOLDING_OLDEST_XACT
from table(mon_get_transaction_log(-1)) as A
;

-- db2 "SELECT TOTAL_LOG_AVAILABLE,TOTAL_LOG_USED,APPLID_HOLDING_OLDEST_XACT from table(mon_get_transaction_log(-1))" 
 

-----------------------------------------------------------------------
-- §120_16_01 MON_GET_TRANSACTION_LOG perf log write
-----------------------------------------------------------------------
-- depuis l'activation
-- AVG_LOG_WRITE_MS doit etre < 2 a 5 ms
-- nb WRITE/READ doit etre > 1000
SELECT
 A.LOG_READS
,A.LOG_WRITES
,A.LOG_WRITES/A.LOG_READS as LOG_WRITES_VS_READ
,CAST(decimal(log_write_time) / num_log_write_io AS DECIMAL(5,2)) as AVG_LOG_WRITE_MS
from table(mon_get_transaction_log(-2)) A;
;

-- LOG_READS LOG_WRITES LOG_WRITES_VS_READ AVG_LOG_WRITE_MS
-- --------- ---------- ------------------ ----------------
--     68806  499373869               7257             1.21



