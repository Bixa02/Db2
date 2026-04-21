

SELECT 
V.*
FROM  
--EVMON.CONTROL_SLT_READ V
EVMON.THRESHOLDVIOLATIONS V
order by ACTIVATE_TIMESTAMP  DESC
FOR FETCH ONLY WITH UR;



---------------------

-- CONNECTIONIDLETIME This condition defines an upper bound for the amount of time the database manager will allow a connection to remain idle. 
DROP THRESHOLD "CONNECTION_IDLE" ;
CREATE THRESHOLD "CONNECTION_IDLE" 
FOR SERVICE CLASS "SYSDEFAULTUSERCLASS" ACTIVITIES 
ENFORCEMENT DATABASE  
WHEN CONNECTIONIDLETIME > 12 HOURS 
COLLECT ACTIVITY DATA 
ON COORDINATOR DATABASE PARTITION 
WITH DETAILS AND VALUES
--STOP EXECUTION
CONTINUE
;
COMMENT ON THRESHOLD "CONNECTION_IDLE" is 'Test PDAB 2020-08-04';

-- UOWTOTALTIME This condition defines an upper bound for the amount of time the database manager will allow a unit of work to execute. 
DROP THRESHOLD "UOW_TOTAL_TIME" ;
CREATE THRESHOLD "UOW_TOTAL_TIME" 
FOR SERVICE CLASS "SYSDEFAULTUSERCLASS" ACTIVITIES 
ENFORCEMENT DATABASE  
WHEN UOWTOTALTIME > 12 HOURS
COLLECT ACTIVITY DATA 
ON COORDINATOR DATABASE PARTITION 
WITH DETAILS AND VALUES
--STOP EXECUTION
CONTINUE
;
COMMENT ON THRESHOLD "UOW_TOTAL_TIME"  is 'Test PDAB 2020-08-04';

---------------------------------------------------


SELECT 
*
FROM  
EVMON.CONTROL_MXSLT_CPUTIME
FOR FETCH ONLY WITH UR;

-- collecte tous les threshold
SELECT 
V.*
FROM  
EVMON.THRESHOLDVIOLATIONS_MXSLT_CPUTIME V
order by ACTIVATE_TIMESTAMP  DESC
FOR FETCH ONLY WITH UR;


-- violations * syscat.thresholds * SYSCAT.WORKLOADS 
SELECT 
V.* 
,T.THRESHOLDNAME
,W.WORKLOADNAME 
FROM
--EVMON.THRESHOLDVIOLATIONS_SLT_READ V
EVMON.THRESHOLDVIOLATIONS V --  alias 
--EVMON.THRESHOLDVIOLATIONS_MXSLT_CPUTIME V -- CDSSDO00
--EVMON.THRESHOLDVIOLATIONS_MX_CPUTIME V -- CEDWP00 / LNAMP00
--EVMON.THRESHOLDVIOLATIONS_MXSLT_CPUTIME V -- CCBIP00
INNER JOIN syscat.thresholds T ON (V.THRESHOLDID = T.THRESHOLDID)
INNER JOIN SYSCAT.WORKLOADS W ON (V.WORKLOAD_ID = W.WORKLOADID)
WHERE 1=1
--and T.THRESHOLDNAME in ('BIG_TEMP' , 'BIG_TEMP_ADM')
--and T.THRESHOLDNAME in ('CONNECTION_IDLE', 'UOW_TOTAL_TIME') 
ORDER BY V.TIME_OF_VIOLATION DESC
FOR FETCH ONLY WITH UR;


-- nb violations * syscat.thresholds * SYSCAT.WORKLOADS 
SELECT 
 T.THRESHOLDNAME
,W.WORKLOADNAME
,count(*) nb
FROM
EVMON.THRESHOLDVIOLATIONS V
INNER JOIN syscat.thresholds T ON (V.THRESHOLDID = T.THRESHOLDID)
INNER JOIN SYSCAT.WORKLOADS W ON (V.WORKLOAD_ID = W.WORKLOADID)
WHERE 1=1
--and T.THRESHOLDNAME in ('BIG_TEMP' , 'BIG_TEMP_ADM')
--and T.THRESHOLDNAME in ('CONNECTION_IDLE') 
group by T.THRESHOLDNAME,W.WORKLOADNAME
ORDER BY T.THRESHOLDNAME,W.WORKLOADNAME
FOR FETCH ONLY WITH UR;

/*
 THRESHOLDNAME    WORKLOADNAME           NB
 ---------------- ---------------------- ---
 BIG_TEMP         SYSDEFAULTUSERWORKLOAD  46
 BIG_TEMP_MANAGED SYSDEFAULTUSERWORKLOAD   2
 CONNECTION_IDLE  SYSDEFAULTUSERWORKLOAD  27
 MXSLT_CPUTIME    SYSDEFAULTUSERWORKLOAD 450
 UOW_TOTAL_TIME   SYSDEFAULTUSERWORKLOAD 102
*/


select 
* 
from EVMON.THRESHOLDVIOLATIONS
--order by ACTIVATE_TIMESTAMP desc -- too long
FETCH FIRST 1000 row only
FOR FETCH ONLY WITH UR;
/*
PARTITION_KEY ACTIVATE_TIMESTAMP         ACTIVITY_COLLECTED ACTIVITY_ID AGENT_ID APPL_ID                           APPLICATION_NAME   CLIENT_ACCTNG                    CLIENT_APPLNAME                                  CLIENT_HOSTNAME    CLIENT_PID CLIENT_PLATFORM CLIENT_PORT_NUMBER CLIENT_PRDID CLIENT_PROTOCOL CLIENT_USERID CLIENT_WRKSTNNAME CONNECTION_START_TIME      COORD_PARTITION_NUM DESTINATION_SERVICE_CLASS_ID PARTITION_NUMBER SESSION_AUTH_ID SOURCE_SERVICE_CLASS_ID SYSTEM_AUTH_ID THRESHOLD_ACTION THRESHOLD_MAXVALUE THRESHOLD_PREDICATE THRESHOLD_QUEUESIZE THRESHOLDID TIME_OF_VIOLATION     UOW_ID WORKLOAD_ID
 ------------- -------------------------- ------------------ ----------- -------- --------------------------------- ------------------ -------------------------------- ------------------------------------------------ ------------------ ---------- --------------- ------------------ ------------ --------------- ------------- ----------------- -------------------------- ------------------- ---------------------------- ---------------- --------------- ----------------------- -------------- ---------------- ------------------ ------------------- ------------------- ----------- --------------------- ------ -----------
             0 2020-06-08 00:43:33.32329  Y                            1    62450 10.254.19.177.56728.200608172715  db2jcc_application                                                                                   10.254.21.195               0 DRDA                         56728 JCC04190     TCPIP4                        10.254.21.195     2020-06-08 17:27:15.700631                   0                            0                0 GUNDERAR                              0 GUNDERAR       Continue                       1800 ActivityTotalTime                     0           2 2020-06-08 18:08:13.0     16           1
             0 2020-06-08 00:43:33.32329  Y                            1    62450 10.254.19.177.56728.200608172715  db2jcc_application                                                                                   10.254.21.195               0 DRDA                         56728 JCC04190     TCPIP4                        10.254.21.195     2020-06-08 17:27:15.700631                   0                            0                0 GUNDERAR                              0 GUNDERAR       Stop                       52428800 AggSQLTempSpace                       0           5 2020-06-08 19:02:40.0     16           1
             0 2020-06-09 00:33:25.499379 Y                            2    19770 10.254.9.22.57097.200609083324    pmdtm                                                                                                uedcb022              3408560 AIX64                        57097 SQL11014     TCPIP4                        uedcb022          2020-06-09 08:33:24.502384                   0                            0                0 CEDM                                  0 CEDM           Continue                       1800 ActivityTotalTime                     0           2 2020-06-09 09:03:25.0      1           1
             0 2020-06-09 00:33:25.499379 Y                            2    26314 10.254.9.22.41899.200609112644    pmdtm                                                                                                uedcb022             35586788 AIX64                        41899 SQL11014     TCPIP4                        uedcb022          2020-06-09 11:26:43.823269                   0                            0                0 CEDWOCE                               0 CEDWOCE        Continue                       1800 ActivityTotalTime                     0           2 2020-06-09 11:56:58.0      1           1
             0 2020-06-09 00:33:25.499379 Y                            1     2998 10.254.19.69.51343.200609084310   db2jcc_application                                                                                   10.254.19.69                0 DRDA                         51343 JCC04190     TCPIP4                        10.254.19.69      2020-06-09 08:43:10.209308                   0                            0                0 ROMEROPL                              0 ROMEROPL       Stop                       52428800 AggSQLTempSpace                       0           4 2020-06-09 12:03:49.0      5           1
             0 2020-06-09 00:33:25.499379 Y                            1    30327 10.254.19.177.56613.200609130716  db2jcc_application                                                                                   10.254.21.195               0 DRDA                         56613 JCC04190     TCPIP4                        10.254.21.195     2020-06-09 13:05:08.881889                   0                            0                0 GUNDERAR                              0 GUNDERAR       Continue                       1800 ActivityTotalTime                     0           2 2020-06-09 13:52:49.0    128           1
             0 2020-06-09 00:33:25.499379 Y                            1    30327 10.254.19.177.56613.200609130716  db2jcc_application                                                                                   10.254.21.195               0 DRDA                         56613 JCC04190     TCPIP4                        10.254.21.195     2020-06-09 13:05:08.881889                   0                            0                0 GUNDERAR                              0 GUNDERAR       Stop                       52428800 AggSQLTempSpace                       0           4 2020-06-09 14:17:20.0    128           1
*/


CREATE ALIAS EVMON.THRESHOLDVIOLATIONS FOR EVMON.THRESHOLDVIOLATIONS_MXSLT_CPUTIME;
CREATE ALIAS EVMON.THRESHOLDVIOLATIONS FOR EVMON.THRESHOLDVIOLATIONS_MX_CPUTIME ;-- CEDWP00 LNAMP00
CREATE ALIAS EVMON.THRESHOLDVIOLATIONS FOR EVMON.THRESHOLDVIOLATIONS_MXSLT_CPUTIME; -- CCBIP00 / CDSSDO00 / CDSSNO01
CREATE ALIAS EVMON.CONTROL_VIOLATION FOR EVMON.CONTROL_MXSLT_CPUTIME; -- CCBIP00 / CDSSDO00 / CDSSNO01
CREATE ALIAS EVMON.CONTROL_VIOLATION FOR EVMON.CONTROL_MX_CPUTIME; -- LNAMP00



---------------------
-- EVENT MONITOR ACTIVITIES
---------------------

-- ACTIVITY_DB2ACTIVITIES
select 
* 
from EVMON.ACTIVITY_DB2ACTIVITIES
FOR FETCH ONLY WITH UR;

/*
 PARTITION_KEY ACT_EXEC_TIME ACTIVATE_TIMESTAMP         ACTIVITY_ID ACTIVITY_SECONDARY_ID ACTIVITY_TYPE ADDRESS        AGENT_ID APPL_ID                           APPL_NAME          ARM_CORRELATOR COORD_PARTITION_NUM DB_WORK_ACTION_SET_ID DB_WORK_CLASS_ID DETAILS_XML NUM_REMAPS PARENT_ACTIVITY_ID PARENT_UOW_ID PARTIAL_RECORD PARTITION_NUMBER POOL_DATA_L_READS POOL_DATA_P_READS POOL_INDEX_L_READS POOL_INDEX_P_READS POOL_TEMP_DATA_L_READS POOL_TEMP_DATA_P_READS POOL_TEMP_INDEX_L_READS POOL_TEMP_INDEX_P_READS POOL_TEMP_XDA_L_READS POOL_TEMP_XDA_P_READS POOL_XDA_L_READS POOL_XDA_P_READS PREP_TIME QUERY_CARD_ESTIMATE QUERY_COST_ESTIMATE ROWS_FETCHED ROWS_MODIFIED ROWS_RETURNED SC_WORK_ACTION_SET_ID SC_WORK_CLASS_ID SECTION_ACTUALS SERVICE_SUBCLASS_NAME     SERVICE_SUPERCLASS_NAME SESSION_AUTH_ID SORT_OVERFLOWS SQLCABC SQLCAID  SQLCODE SQLERRD1    SQLERRD2 SQLERRD3 SQLERRD4  SQLERRD5 SQLERRD6 SQLERRM SQLERRP  SQLSTATE SQLWARN     SYSTEM_CPU_TIME TIME_COMPLETED             TIME_CREATED               TIME_STARTED               TOTAL_SORT_TIME TOTAL_SORTS TPMON_ACC_STR TPMON_CLIENT_APP                                 TPMON_CLIENT_USERID TPMON_CLIENT_WKSTN UOW_ID USER_CPU_TIME WL_WORK_ACTION_SET_ID WL_WORK_CLASS_ID WORKLOAD_ID WORKLOAD_OCCURRENCE_ID
 ------------- ------------- -------------------------- ----------- --------------------- ------------- -------------- -------- --------------------------------- ------------------ -------------- ------------------- --------------------- ---------------- ----------- ---------- ------------------ ------------- -------------- ---------------- ----------------- ----------------- ------------------ ------------------ ---------------------- ---------------------- ----------------------- ----------------------- --------------------- --------------------- ---------------- ---------------- --------- ------------------- ------------------- ------------ ------------- ------------- --------------------- ---------------- --------------- ------------------------- ----------------------- --------------- -------------- ------- -------- ------- ----------- -------- -------- --------- -------- -------- ------- -------- -------- ----------- --------------- -------------------------- -------------------------- -------------------------- --------------- ----------- ------------- ------------------------------------------------ ------------------- ------------------ ------ ------------- --------------------- ---------------- ----------- ----------------------
             0    1824431878 2020-05-06 00:17:09.095699           2                     0 READ_DML      10.254.9.22        2165 10.254.9.22.62993.200506071349    pmdtm                                               0                     0                0                      0                  0             0              0                0          32355311                 0            2157840                  0                      0                      0                       0                       0                     0                     0                0                0      5013                   1                 833   4685703820             0        141127                     0                0                 SYSDEFAULTSUBCLASS        SYSDEFAULTUSERCLASS     CEDM                         0     136 SQLCA          0           0        0        0         0        0        0         SQL11014 00000                       18943521 2020-05-06 07:44:19.217276 2020-05-06 07:13:53.40224  2020-05-06 07:13:53.402259          844212           2                                                                                    uedcb022                1    1615138610                     0                0           1                 903396
             0     151848837 2020-05-06 00:17:09.095699           2                     0 READ_DML      10.254.9.22        3159 10.254.9.22.63901.200506075454    pmdtm                                               0                     0                0                      0                  0             0              0                0         149688748                 3           10213139                 33                      0                      0                       0                       0                     0                     0                0                0      5013                   1                 833  22034239646             0       1181171                     0                0                 SYSDEFAULTSUBCLASS        SYSDEFAULTUSERCLASS     CEDM                         0     136 SQLCA      -1224           0        0        0         0        0        0         SQL11014 55032                       88427719 2020-05-06 10:20:47.667819 2020-05-06 07:54:53.406321 2020-05-06 07:54:53.406332         2863657           2                                                                                    uedcb022                1    3271531110                     0                0           1                 904038
*/ 

-- ACTIVITYMETRICS_DB2ACTIVITIES
select 
* 
from EVMON.ACTIVITYMETRICS_DB2ACTIVITIES
FOR FETCH ONLY WITH UR;
-- not collected


-- ACTIVITYSTMT_DB2ACTIVITIES
select 
* 
from EVMON.ACTIVITYSTMT_DB2ACTIVITIES
FOR FETCH ONLY WITH UR;

/*
PARTITION_KEY ACTIVATE_TIMESTAMP         ACTIVITY_ID ACTIVITY_SECONDARY_ID APPL_ID                           COMP_ENV_DESC                                                                                        CREATOR  EXECUTABLE_ID                                                    PACKAGE_NAME PACKAGE_VERSION_ID PARTITION_NUMBER ROUTINE_ID SECTION_ENV SECTION_NUMBER STMT_FIRST_USE_TIME        STMT_INVOCATION_ID STMT_ISOLATION STMT_LAST_USE_TIME         STMT_LOCK_TIMEOUT STMT_NEST_LEVEL STMT_PKGCACHE_ID STMT_QUERY_ID   STMT_SOURCE_ID STMT_TYPE UOW_ID STMT_TEXT                                                                                            EFF_STMT_TEXT
 ------------- -------------------------- ----------- --------------------- --------------------------------- ---------------------------------------------------------------------------------------------------- -------- ---------------------------------------------------------------- ------------ ------------------ ---------------- ---------- ----------- -------------- -------------------------- ------------------ -------------- -------------------------- ----------------- --------------- ---------------- --------------- -------------- --------- ------ ---------------------------------------------------------------------------------------------------- -------------
             0 2020-07-06 00:18:10.317997           2                     0 10.254.9.22.38181.200706062443    47454e5f434d504c0000000100000021000003a0000000000000000000000000000000010000000400000230000082000... NULLID   00000001000000000000000000d3ae5700000000000220200706062443127744 SYSSH200                                       0          0                          4 2020-07-06 06:24:42.524981                  0              2 2020-07-06 07:32:13.634126              1800               0   21702498713600               0              0         2      1 SELECT   TW_FNC_HIE_GEN.SRC_SYS_COD , TW_FNC_HIE_GEN.HIE_CAT_COD , TW_FNC_HIE_GEN.ORG_UNT_COD , T...              
             0 2020-07-06 00:18:10.317997           2                     0 10.254.9.22.38370.200706062506    47454e5f434d504c0000000100000021000003a000000000000000000000000000000001000000040000023000007f100... NULLID   00000001000000000000000000d3ae7100000000000220200706062506178609 SYSSH200                                       0          0                          4 2020-07-06 06:25:05.576212                  0              2 2020-07-06 07:32:21.704547              1800               0   21702498713600               0              0         2      1 SELECT   TW_FNC_HIE_GEN.SRC_SYS_COD , TW_FNC_HIE_GEN.HIE_CAT_COD , TW_FNC_HIE_GEN.ORG_UNT_COD , T...              

*/

-- ACTIVITYVALS_DB2ACTIVITIES
select 
* 
from EVMON.ACTIVITYVALS_DB2ACTIVITIES
FOR FETCH ONLY WITH UR;

/*
PARTITION_KEY ACTIVATE_TIMESTAMP         ACTIVITY_ID ACTIVITY_SECONDARY_ID APPL_ID                          PARTITION_NUMBER STMT_VALUE_INDEX STMT_VALUE_ISNULL STMT_VALUE_ISREOPT STMT_VALUE_TYPE  UOW_ID STMT_VALUE_DATA
 ------------- -------------------------- ----------- --------------------- -------------------------------- ---------------- ---------------- ----------------- ------------------ ---------------- ------ -----------------
             0 2020-06-22 00:34:48.672625          64                     0 10.254.19.177.60919.200622145251                0                1                 0                  0 SMALLINT             58 1                
             0 2020-07-07 00:17:36.663928           1                     0 10.254.19.69.53098.200707065333                 0                1                 0                  0 VARCHAR              19 F_FNC_AR1_ACT_FUL
*/


-- CONTROL_DB2ACTIVITIES
select 
* 
from EVMON.CONTROL_DB2ACTIVITIES
order by MESSAGE_TIME
FOR FETCH ONLY WITH UR;

/*
PARTITION_KEY EVENT_MONITOR_NAME MESSAGE                                MESSAGE_TIME               PARTITION_NUMBER
 ------------- ------------------ -------------------------------------- -------------------------- ----------------
             0 DB2ACTIVITIES      EVMON_START                            2020-04-02 00:23:07.367145                0
             0 DB2ACTIVITIES      TABLE_MISSING_COLUMNS: ACTIVITY        2020-04-02 00:23:07.367145                0
             0 DB2ACTIVITIES      TABLE_MISSING_COLUMNS: ACTIVITYSTMT    2020-04-02 00:23:07.367145                0
             0 DB2ACTIVITIES      TABLE_MISSING_COLUMNS: ACTIVITYMETRICS 2020-04-02 00:23:07.367145                0
             0 DB2ACTIVITIES      FIRST_CONNECT                          2020-04-02 16:29:58.954689                0
*/

