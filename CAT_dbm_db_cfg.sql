
--SELECT INST_NAME, SERVICE_LEVEL FROM SYSIBMADM.ENV_INST_INFO;

--------------------------------------------------
-- §100_30 00 vue administrative SYSIBMADM.DBMCFG : paramètre de config de l'instance  = GET DBM CFG
-- Column name	Data type	Description
-- NAME	VARCHAR(32)	Configuration parameter name.
-- VALUE	VARCHAR(1024)	The current value of the configuration parameter stored in memory.
-- VALUE_FLAGS	VARCHAR(10)	Provides specific information for the configuration parameter current value. Valid values are:
--   NONE - no additional information
--   AUTOMATIC - the configuration parameter has been set to automatic
-- DEFERRED_VALUE	VARCHAR(1024)	The value of the configuration parameter on disk. For some database configuration parameters, changes only take effect when the database is reactivated. In these cases, all applications must first disconnect from the database. (If the database was activated, then it must be deactivated and reactivated.) The changes take effect at the next connection to the database.
-- DEFERRED_VALUE_FLAGS	VARCHAR(10)	Provides specific information for the configuration parameter deferred value. Valid values are:
--   NONE - no additional information
--   AUTOMATIC - the configuration parameter has been set to automatic
-- DATATYPE	VARCHAR(128)	Configuration parameter data type.
--------------------------------------------------
-- AND VALUE <> DEFERRED_VALUE -- recherche si variables en attente d'application
--------------------------------------------------
SELECT
 A.NAME
,A.VALUE
,A.VALUE_FLAGS
,A.DEFERRED_VALUE
,A.DEFERRED_VALUE_FLAGS
,A.DATATYPE
FROM SYSIBMADM.DBMCFG A
WHERE 1=1
--AND VALUE <> DEFERRED_VALUE -- recherche si variables en attente d'application
AND A.NAME = 'dft_mon_lock'
ORDER BY A.NAME
FOR FETCH ONLY
;


--------------------------------------------------
-- §100_30 01 vue administrative SYSIBMADM.DBCFG : paramètre de config de la base  = GET DB CFG
-- Column name	Data type	Description
-- NAME	VARCHAR(32)	Configuration parameter name.
-- VALUE	VARCHAR(1024)	The current value of the configuration parameter stored in memory.
-- VALUE_FLAGS	VARCHAR(10)	Provides specific information for the configuration parameter current value. Valid values are:
--   NONE - no additional information
--   AUTOMATIC - the configuration parameter has been set to automatic
-- DEFERRED_VALUE	VARCHAR(1024)	The value of the configuration parameter on disk. For some database configuration parameters, changes only take effect when the database is reactivated. In these cases, all applications must first disconnect from the database. (If the database was activated, then it must be deactivated and reactivated.) The changes take effect at the next connection to the database.
-- DEFERRED_VALUE_FLAGS	VARCHAR(10)	Provides specific information for the configuration parameter deferred value. Valid values are:
--   NONE - no additional information
--   AUTOMATIC - the configuration parameter has been set to automatic
-- DATATYPE	VARCHAR(128)	Configuration parameter data type.
-- DBPARTITIONNUM	SMALLINT	Database partition number.
--------------------------------------------------
-- AND NAME in ('logpath', 'logprimary', 'logsecond', 'logfilsiz') -- paramètre log active
-- AND NAME LIKE '%tsm%' -- paramètres TSM
-- AND (NAME like ('%lock%') or NAME like ('%lck%')) AND NAME not like ('%block%') -- lock
-- AND NAME IN ('auto_maint', 'auto_db_backup', 'auto_tbl_maint', 'auto_runstats', 'auto_stats_prof', 'auto_stmt_stats', 'auto_prof_upd', 'auto_reorg') -- paramètres maintenance automatique
-- AND DEFERRED_VALUE_FLAGS <> 'AUTOMATIC'
-- AND VALUE <> DEFERRED_VALUE -- recherche si variables en attente d'application
--------------------------------------------------
SELECT
 A.NAME
,A.VALUE
,A.VALUE_FLAGS
,A.DEFERRED_VALUE
,A.DEFERRED_VALUE_FLAGS
,A.DATATYPE
,A.DBPARTITIONNUM
FROM SYSIBMADM.DBCFG A
WHERE 1=1
-- AND NAME like ('%degree%') 
--AND (NAME like ('%lock%') or NAME like ('%lck%')) AND NAME not like ('%block%') -- lock 
--AND NAME like ('%log%') -- paramètre log 
AND NAME in ('catalogcache_sz', 'appl_memory', 'app_ctl_heap_sz', 'appgroup_mem_sz', 'dbheap', 'pckcachesz', 'sheapthres_shr', 'sortheap', 'stat_heap_sz', 'stmtheap', 'util_heap_sz'   ) -- paramètre memory
--AND NAME in ('logpath', 'logprimary', 'logsecond', 'logfilsiz') -- paramètre log active
--AND VALUE <> DEFERRED_VALUE  -- recherche si variables en attente d'application
ORDER BY A.NAME, A.DBPARTITIONNUM 
FOR FETCH ONLY
;

SELECT
 NAME
,VALUE
FROM SYSIBMADM.DBCFG
WHERE 1=1
AND NAME in ('logpath', 'logprimary', 'logsecond', 'logfilsiz') -- paramètre log active
ORDER BY NAME, DBPARTITIONNUM 
FOR FETCH ONLY
;

-- recherche si variables en attente d'application
SELECT
  NAME
,VALUE
,VALUE_FLAGS
,DEFERRED_VALUE
,DEFERRED_VALUE_FLAGS
,DATATYPE
,DBPARTITIONNUM
FROM SYSIBMADM.DBCFG
WHERE 1=1
AND VALUE <> DEFERRED_VALUE -- recherche si variables en attente d'application
AND DEFERRED_VALUE_FLAGS <> 'AUTOMATIC' -- recherche si variables en attente d'application
ORDER BY NAME, DBPARTITIONNUM 
FOR FETCH ONLY
;

-- paramètres TSM
SELECT
 NAME
,VALUE
,VALUE_FLAGS
,DEFERRED_VALUE
,DEFERRED_VALUE_FLAGS
,DATATYPE
,DBPARTITIONNUM
FROM SYSIBMADM.DBCFG
WHERE 1=1
AND NAME LIKE '%tsm%' -- paramètres TSM
ORDER BY NAME, DBPARTITIONNUM 
FOR FETCH ONLY
;

--------------------------------------------------
-- §100_30 02 vue administrative SYSIBMADM.DBCFG : calcul volume active log
-- LOGFILSIZ 4 * (LOGPRIMARY + LOGSECOND) / 1024 = xx M0
--------------------------------------------------
WITH CTE1 (logprimary) AS 
(SELECT CAST(VALUE AS INTEGER) FROM SYSIBMADM.DBCFG
WHERE NAME = 'logprimary')
,    CTE2 (logsecond) AS 
(SELECT CAST(VALUE AS INTEGER) FROM SYSIBMADM.DBCFG 
WHERE NAME = 'logsecond')
,    CTE3 (logfilsiz) AS 
(SELECT CAST(VALUE AS INTEGER) FROM SYSIBMADM.DBCFG 
WHERE NAME = 'logfilsiz')
 
SELECT 
 LOGPRIMARY, LOGSECOND, LOGFILSIZ
,(LOGPRIMARY + LOGSECOND)* 4 * LOGFILSIZ / 1024 AS TOTLOG_MO
,(LOGPRIMARY + LOGSECOND)* 4 * LOGFILSIZ / (1024 * 1024) AS TOTLOG_GO
FROM CTE1, CTE2, CTE3;


--------------------------------------------------
-- §100_29_00 SYSIBMADM.REG_VARIABLES administrative view returns the DB2 registry settings from all database partitions
--------------------------------------------------
SELECT 
* 
from SYSIBMADM.REG_VARIABLES
ORDER BY LEVEL, REG_VAR_NAME;

--------------------------------------------------
-- §100_29_01 SYSPROC.REG_LIST_VARIABLES table function returns the DB2 registry settings that are currently being used by the database partition 
-- from which the function was invoked.
--------------------------------------------------
SELECT DBPARTITIONNUM,
       SUBSTR(REG_VAR_NAME, 1, 35) AS REG_VAR_NAME,
       SUBSTR(REG_VAR_VALUE, 1, 15) AS REG_VAR_VALUE,
       IS_AGGREGATE,
       SUBSTR(AGGREGATE_NAME, 1, 14) AS AGGREGATE_NAME,
       LEVEL
FROM TABLE(SYSPROC.REG_LIST_VARIABLES()) AS REGISTRYINFO
ORDER BY LEVEL, REG_VAR_NAME;

