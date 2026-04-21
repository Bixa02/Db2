-------------------------------------------------------------------------
-- §105_40_00 SYSIBMADM.TOP_DYNAMIC_SQL administrative view returns the top dynamic SQL statements sortable by number of executions, average execution time, number of sorts, or sorts per statement. 
-- These are the queries that should get focus to ensure they are well tuned.
-------------------------------------------------------------------------
-- SNAPSHOT_TIMESTAMP  Snapshot timestamp monitor element
-- NUM_EXECUTIONS Statement executions
-- AVERAGE_EXECUTION_TIME_S Average execution time (in seconds).
-- STMT_SORTS	 Statement sorts
-- SORTS_PER_EXECUTION		Number of sorts per statement execution.
-- STMT_TEXT  SQL statement text
-- DBPARTITIONNUM  The database partition from which the data was retrieved for this row.
-------------------------------------------------------------------------
SELECT
 A.SNAPSHOT_TIMESTAMP
,A.NUM_EXECUTIONS
,A.AVERAGE_EXECUTION_TIME_S
,A.STMT_SORTS
,A.SORTS_PER_EXECUTION
,A.STMT_TEXT
,A.DBPARTITIONNUM
FROM SYSIBMADM.TOP_DYNAMIC_SQL A 
ORDER BY A.AVERAGE_EXECUTION_TIME_S DESC, A.NUM_EXECUTIONS DESC
;

-------------------------------------------------------------------------
-- §105_40_01 SYSIBMADM.TOP_DYNAMIC_SQL / sort by NUM_EXECUTIONS*AVERAGE_EXECUTION_TIME
-------------------------------------------------------------------------
SELECT
-- A.SNAPSHOT_TIMESTAMP
 A.NUM_EXECUTIONS
,A.AVERAGE_EXECUTION_TIME_S
,A.NUM_EXECUTIONS * A.AVERAGE_EXECUTION_TIME_S AS TOT_EXECUTION_TIME_S 
,A.STMT_SORTS
,A.SORTS_PER_EXECUTION
,A.STMT_TEXT
,A.DBPARTITIONNUM
FROM SYSIBMADM.TOP_DYNAMIC_SQL A 
ORDER BY A.NUM_EXECUTIONS * A.AVERAGE_EXECUTION_TIME_S DESC
FETCH FIRST 10 ROWS ONLY
;

