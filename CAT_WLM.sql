-------------------------------------------------------
-- #19 WLM WORKLOAD version 2026-01-28
-------------------------------------------------------
-- #19_01 MON_WORKLOAD_SUMMARY - Retrieves metrics for all workloads
-- #19_02 MON_SAMPLE_WORKLOAD_METRICS - Get sample
-- #19_05 SYSCAT.WORKLOADS Each row represents a workload
-- #19_06 ALTER WORKLOADS
-- #19_07 SYSCAT.WORKLOADCONNATTR Each row represents a connection attribute in the definition of a workload.
-- #19_12 SYSCAT.SERVICECLASSES Each row represents service class.
-- #19_13 SYSCAT.THRESHOLDS Each row represents a threshold
-- #19_13_10 SYSCAT.THRESHOLDS Each row represents a threshold / main columns
-- #19_13_12 SYSCAT.THRESHOLDS Each row represents a threshold  (with server, instance, DB)
-- #19_13_20 SYSCAT.THRESHOLDS LOJ SYSCAT.WORKACTIONSETS
-- #19_13_50 ALTER THRESHOLDS 
-- #19_14 SYSCAT.WORKCLASSSETS Each row represents a work class set
-- #19_15 SYSCAT.WORKCLASSES Each row represents a work class defined for a work class set.
-- #19_16 SYSCAT.WORKCLASSATTRIBUTES Each row represents an attribute in the definition of a work class.
-- #19_17 SYSCAT.WORKACTIONSETS Each row represents a work action set
-- #19_17_50 SYSCAT.WORKACTIONSETS ALTER work action set
-- #19_18 SYSCAT.WORKACTION Each row represents a work action that is defined for a work action set.
-- #19_19 SYSCAT.SYSDEFAULTHISTOGRAM
-- #19_20 WLM_GET_SERVICE_CLASS_WORKLOAD_OCCURRENCES function returns the list of all workload occurrences running in a specified service class on a particular member.
-- #19_21 WLM_GET_SERVICE_CLASS_WORKLOAD_OCCURRENCES / Number of LOAD activities on the system
-- #19_22 WLM_GET_SERVICE_CLASS_WORKLOAD_OCCURRENCES * sysibmadm.snapappl / applications consuming CPU resource
-- #19_30 WLM_GET_SERVICE_SUBCLASS_STATS table function - Return statistics of service subclasses
-- #19_40 THRESHOLDVIOLATIONS: (event_thresholdviolations logical data group)
-- #19_40A THRESHOLDVIOLATIONS * syscat.thresholds * SYSCAT.WORKLOADS
-- #19_40B THRESHOLDVIOLATIONS * syscat.thresholds * SYSCAT.WORKLOADS: thresholds violations per days
-- #19_41 THRESHOLDVIOLATIONS * syscat.thresholds * SYSCAT.WORKLOADS * ACTIVITYSTMT
-- #19_45 ACTIVITY LOJ ACTIVITYSTMT LOJ THRESHOLDVIOLATIONS 
-- #19_50 ACTIVITIES monitor tables queries 
-- #19_52 ACTIVITIES monitor tables : ACTIVITY
-- #19_53 ACTIVITIES monitor tables : ACTIVITYSTMT
-- #19_54 ACTIVITIES monitor tables : ACTIVITYMETRICS
-- #19_55 ACTIVITIES monitor tables : ACTIVITYVALS
-- #19_60_2022-04-21 WLM.V_GET_ACTIVITY_STMT
-- #19_60 VLM.V_GET_ACTIVITY_STMT  
-- #19_61 WLM.V_GET_ACTIVITY_STMT: select
-- #19_62 WLM.V_GET_ACTIVITY_STMT: sum activities group by workload, service classe.
-- #19_63 WLM.V_GET_ACTIVITY_STMT: sum activities group by Application, workload, service classe.
-- #19_64 WLM.V_GET_ACTIVITY_STMT: sum activities group by Application, workload, service classe, activity type, schema.
-- #19_65 WLM.V_GET_ACTIVITY_STMT: sum activities group by days
-- #19_70 STATISTICS monitor: WLM_COLLECT_STATS procedure - Collect and reset workload management statistics
-- #19_71 STATISTICS monitor tables queries
-- #19_75 STATISTICS HISTOGRAM: SYSCAT.HISTOGRAMTEMPLATEBINS 
-- #19_95 table size WLM schema
-------------------------------------------------------

-----------------------------------------------------------------------
-- #19_01 MON_WORKLOAD_SUMMARY - Retrieves metrics for all workloads
-----------------------------------------------------------------------
-- WORKLOAD_NAME	VARCHAR(128)	workload_name - Workload name
-- WORKLOAD_ID	INTEGER	workload_id - Workload ID
-- TOTAL_APP_COMMITS	BIGINT	total_app_commits - Total application commits monitor elements
-- TOTAL_APP_ROLLBACKS	BIGINT	total_app_rollbacks - Total application rollbacks monitor element
-- ACT_COMPLETED_TOTAL	BIGINT	act_completed_total - Total completed activities monitor element
-- APP_RQSTS_COMPLETED_TOTAL	BIGINT	Total number of external (application) requests that completed successfully across all members of the database for the specified service subclass
-- AVG_RQST_CPU_TIME	BIGINT	Average amount of CPU time, in microseconds, used by all external requests that completed successfully. It represents the total of both user and system CPU time.
-- ROUTINE_TIME_RQST_PERCENT	DECIMAL(5,2)	The percentage of time the database server spent working on requests that was spent executing user routines.
-- RQST_WAIT_TIME_PERCENT	DECIMAL(5,2)	The percentage of the time spent working on requests that was spent waiting within the database server.
-- ACT_WAIT_TIME_ PERCENT	DECIMAL(5,2)	The percentage of the time spent executing activities that was spent waiting within the database server.
-- IO_WAIT_TIME_PERCENT	DECIMAL(5,2)	The percentage of the time spent waiting within the database server that was due to I/O operations. This includes time spent performing direct reads or direct writes, and time spent reading data and index pages from the table space to the bufferpool or writing them back to disk.
-- LOCK_WAIT_TIME_PERCENT	DECIMAL(5,2)	The percentage of time spent waiting within the database server that was spent waiting on locks.
-- AGENT_WAIT_TIME_PERCENT	DECIMAL(5,2)	The percentage of time spent waiting within the database server that was spent by an application queued to wait for an agent under concentrator configurations.
-- NETWORK_WAIT_TIME_PERCENT	DECIMAL(5,2)	The percentage of time spent waiting within the database server that was spent on client-server communications. This includes time spent sending and receiving data over TCP/IP or using the IPC protocol.
-- SECTION_PROC_TIME_PERCENT	DECIMAL(5,2)	The percentage of time the database server spent actively working on requests that was spent executing sections. This includes the time spent performing sorts.
-- SECTION_SORT_PROC_TIME_PERCENT	DECIMAL(5,2)	The percentage of time the database server spent actively working on requests that was spent performing sorts while executing sections.
-- COMPILE_PROC_TIME_PERCENT	DECIMAL(5,2)	The percentage of time the database server spent actively working on requests that was spent compiling an SQL statement. This includes explicit and implicit compile times.
-- TRANSACT_END_PROC_TIME_PERCENT	DECIMAL(5,2)	The percentage of time the database server spent actively working on requests that was spent performing commit processing or rolling back transactions.
-- UTILS_PROC_TIME_PERCENT	DECIMAL(5,2)	The percentage of time the database server spent actively working on requests that was spent running utilities. This includes performing runstats, reorganization, and load operations.
-- AVG_LOCK_WAITS_PER_ACT	BIGINT	The average number of times that applications or connections waited for locks per coordinator activities (successful and aborted).
-- AVG_LOCK_TIMEOUTS_PER_ACT	BIGINT	The average number of times that a request to lock an object timed out per coordinator activities (successful and aborted).
-- AVG_DEADLOCKS_PER_ACT	BIGINT	The average number of deadlocks per coordinator activities (successful and aborted).
-- AVG_LOCK_ESCALS_PER_ACT	BIGINT	The average number of times that locks have been escalated from several row locks to a table lock per coordinator activities (successful and aborted).
-- ROWS_READ_PER_ROWS_RETURNED	BIGINT	The average number of rows read from the table per rows returned to the application.
-- TOTAL_BP_HIT_RATIO_PERCENT	DECIMAL(5,2)	The percentage of time that the database manager did not need to load a page from disk to service a data request, index page request, or a request to process column-organized table data, including requests for XML storage objects (XDAs). In a Db2® pureScale® environment, this value represents the total hit ratio for the local bufferpool.
-----------------------------------------------------------------------
select 
 substr(SE.HOST_NAME,1,25) as HOSTNAME
,current SERVER as DB
,substr(WORKLOAD_NAME,1,30) as WORKLOAD_NAME 
,WORKLOAD_ID
,TOTAL_APP_COMMITS
,TOTAL_APP_ROLLBACKS
,ACT_COMPLETED_TOTAL
,APP_RQSTS_COMPLETED_TOTAL
,AVG_RQST_CPU_TIME
,ROUTINE_TIME_RQST_PERCENT
,RQST_WAIT_TIME_PERCENT
,ACT_WAIT_TIME_PERCENT
,IO_WAIT_TIME_PERCENT
,LOCK_WAIT_TIME_PERCENT
,AGENT_WAIT_TIME_PERCENT
,NETWORK_WAIT_TIME_PERCENT
,SECTION_PROC_TIME_PERCENT
,SECTION_SORT_PROC_TIME_PERCENT
,COMPILE_PROC_TIME_PERCENT
,TRANSACT_END_PROC_TIME_PERCENT
,UTILS_PROC_TIME_PERCENT
,AVG_LOCK_WAITS_PER_ACT
,AVG_LOCK_TIMEOUTS_PER_ACT
,AVG_DEADLOCKS_PER_ACT
,AVG_LOCK_ESCALS_PER_ACT
,ROWS_READ_PER_ROWS_RETURNED
,TOTAL_BP_HIT_RATIO_PERCENT
from SYSIBMADM.MON_WORKLOAD_SUMMARY
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
--order by WORKLOAD_NAME
order by APP_RQSTS_COMPLETED_TOTAL desc
FOR READ ONLY WITH UR
;

/*
 HOSTNAME                  DB     WORKLOAD_NAME                  WORKLOAD_ID TOTAL_APP_COMMITS TOTAL_APP_ROLLBACKS ACT_COMPLETED_TOTAL APP_RQSTS_COMPLETED_TOTAL AVG_RQST_CPU_TIME ROUTINE_TIME_RQST_PERCENT RQST_WAIT_TIME_PERCENT ACT_WAIT_TIME_PERCENT IO_WAIT_TIME_PERCENT LOCK_WAIT_TIME_PERCENT AGENT_WAIT_TIME_PERCENT NETWORK_WAIT_TIME_PERCENT SECTION_PROC_TIME_PERCENT SECTION_SORT_PROC_TIME_PERCENT COMPILE_PROC_TIME_PERCENT TRANSACT_END_PROC_TIME_PERCENT UTILS_PROC_TIME_PERCENT AVG_LOCK_WAITS_PER_ACT AVG_LOCK_TIMEOUTS_PER_ACT AVG_DEADLOCKS_PER_ACT AVG_LOCK_ESCALS_PER_ACT ROWS_READ_PER_ROWS_RETURNED TOTAL_BP_HIT_RATIO_PERCENT
 ------------------------- ------ ------------------------------ ----------- ----------------- ------------------- ------------------- ------------------------- ----------------- ------------------------- ---------------------- --------------------- -------------------- ---------------------- ----------------------- ------------------------- ------------------------- ------------------------------ ------------------------- ------------------------------ ----------------------- ---------------------- ------------------------- --------------------- ----------------------- --------------------------- --------------------------
 sfdl-db2-05.lefoyer.lu    FOYERU CONSOLE_WORKLOAD                         5            138917                   0              138915                   1373955             10853                      0.00                  73.88                 74.06                99.70                   0.00                    0.00                      0.05                     98.99                           0.52                      0.09                           0.04                    0.00                      0                         0                     0                       0                          38                      71.94
 sfdl-db2-05.lefoyer.lu    FOYERU DB2HEALTHMON                             4                 0                   0                   0                         0              NULL                      NULL                   NULL                  NULL                 NULL                   NULL                    NULL                      NULL                      NULL                           NULL                      NULL                           NULL                    NULL                   NULL                      NULL                  NULL                    NULL                        NULL                       NULL
 sfdl-db2-05.lefoyer.lu    FOYERU SYSDEFAULTADMWORKLOAD                    2                 0                   0                   0                         0              NULL                      NULL                   NULL                  NULL                 NULL                   NULL                    NULL                      NULL                      NULL                           NULL                      NULL                           NULL                    NULL                   NULL                      NULL                  NULL                    NULL                        NULL                       NULL
 sfdl-db2-05.lefoyer.lu    FOYERU SYSDEFAULTUSERWORKLOAD                   1           3124402              113155             7000004                  24230566               426                      0.08                  51.05                 95.83                 1.21                   0.02                    0.00                      0.31                      4.44                           0.16                      0.42                           0.07                    0.00                      0                         0                     0                       0                           4                      99.92

 HOSTNAME                  DB     WORKLOAD_NAME                  WORKLOAD_ID TOTAL_APP_COMMITS TOTAL_APP_ROLLBACKS ACT_COMPLETED_TOTAL APP_RQSTS_COMPLETED_TOTAL AVG_RQST_CPU_TIME ROUTINE_TIME_RQST_PERCENT RQST_WAIT_TIME_PERCENT ACT_WAIT_TIME_PERCENT IO_WAIT_TIME_PERCENT LOCK_WAIT_TIME_PERCENT AGENT_WAIT_TIME_PERCENT NETWORK_WAIT_TIME_PERCENT SECTION_PROC_TIME_PERCENT SECTION_SORT_PROC_TIME_PERCENT COMPILE_PROC_TIME_PERCENT TRANSACT_END_PROC_TIME_PERCENT UTILS_PROC_TIME_PERCENT AVG_LOCK_WAITS_PER_ACT AVG_LOCK_TIMEOUTS_PER_ACT AVG_DEADLOCKS_PER_ACT AVG_LOCK_ESCALS_PER_ACT ROWS_READ_PER_ROWS_RETURNED TOTAL_BP_HIT_RATIO_PERCENT
 ------------------------- ------ ------------------------------ ----------- ----------------- ------------------- ------------------- ------------------------- ----------------- ------------------------- ---------------------- --------------------- -------------------- ---------------------- ----------------------- ------------------------- ------------------------- ------------------------------ ------------------------- ------------------------------ ----------------------- ---------------------- ------------------------- --------------------- ----------------------- --------------------------- --------------------------
 sfpl-db2-05.lefoyer.lu    FOYERP CONSOLE_WORKLOAD                         5           1400171                   0             1400292                  36889168              3617                      0.00                  86.24                 87.23                99.61                   0.12                    0.00                      0.07                     91.63                           0.78                      7.33                           0.04                    0.00                      0                         0                     0                       0                         312                      65.05
 sfpl-db2-05.lefoyer.lu    FOYERP DB2HEALTHMON                             4                 0                   0                   0                         0              NULL                      NULL                   NULL                  NULL                 NULL                   NULL                    NULL                      NULL                      NULL                           NULL                      NULL                           NULL                    NULL                   NULL                      NULL                  NULL                    NULL                        NULL                       NULL
 sfpl-db2-05.lefoyer.lu    FOYERP SYSDEFAULTADMWORKLOAD                    2                 0                   0                   0                         0              NULL                      NULL                   NULL                  NULL                 NULL                   NULL                    NULL                      NULL                      NULL                           NULL                      NULL                           NULL                    NULL                   NULL                      NULL                  NULL                    NULL                        NULL                       NULL
 sfpl-db2-05.lefoyer.lu    FOYERP SYSDEFAULTUSERWORKLOAD                   1        1984340185            91647088         26016212551               60274895862               361                      0.05                  55.88                 65.92                10.37                   0.43                    0.00                      1.22                     62.40                           2.26                      1.67                           0.16                    0.92                      0                         0                     0                       0                          50                      99.89

HOSTNAME        DB                 WORKLOAD_NAME                  WORKLOAD_ID TOTAL_APP_COMMITS    TOTAL_APP_ROLLBACKS  ACT_COMPLETED_TOTAL  APP_RQSTS_COMPLETED_TOTAL AVG_RQST_CPU_TIME    ROUTINE_TIME_RQST_PERCENT RQST_WAIT_TIME_PERCENT ACT_WAIT_TIME_PERCENT IO_WAIT_TIME_PERCENT LOCK_WAIT_TIME_PERCENT AGENT_WAIT_TIME_PERCENT NETWORK_WAIT_TIME_PERCENT SECTION_PROC_TIME_PERCENT SECTION_SORT_PROC_TIME_PERCENT COMPILE_PROC_TIME_PERCENT TRANSACT_END_PROC_TIME_PERCENT UTILS_PROC_TIME_PERCENT AVG_LOCK_WAITS_PER_ACT AVG_LOCK_TIMEOUTS_PER_ACT AVG_DEADLOCKS_PER_ACT AVG_LOCK_ESCALS_PER_ACT ROWS_READ_PER_ROWS_RETURNED TOTAL_BP_HIT_RATIO_PERCENT
--------------- ------------------ ------------------------------ ----------- -------------------- -------------------- -------------------- ------------------------- -------------------- ------------------------- ---------------------- --------------------- -------------------- ---------------------- ----------------------- ------------------------- ------------------------- ------------------------------ ------------------------- ------------------------------ ----------------------- ---------------------- ------------------------- --------------------- ----------------------- --------------------------- --------------------------
GPA0ET03        DBPET_01           SYSDEFAULTUSERWORKLOAD                   1              1161977              1443781             41642715                  54088372                 5728                      0.02                  60.41                 59.61                 3.12                   0.00                    0.00                      0.08                     66.38                           1.81                      0.03                           0.08                   28.08                      0                         0                     0                       0                          12                      99.91
GPA0ET03        DBPET_01           WL_ETL_IFZ                              40                15459                 3580             54845776                  29175765                 1538                      0.22                  27.45                 27.38                 0.44                   0.01                    0.00                      0.05                     65.30                           0.00                      0.00                           0.01                   34.58                      0                         0                     0                       0                          89                      99.90
GPA0ET03        DBPET_01           WL_ETL_IFK                              35               588426                47840           2063814890                  10483929                27611                      0.01                  13.78                 12.84                 1.73                   0.09                    0.00                      0.42                     98.96                           0.53                      0.00                           0.03                    0.29                      0                         0                     0                       0                         183                      99.71
GPA0ET03        DBPET_01           WL_ETL_IF4                              25                 5837                 1431                23603                   3979636                12940                      0.30                  23.22                 23.11                 3.24                   0.00                    0.00                      0.17                     58.54                           0.38                      0.00                           0.07                   41.32                      0                         0                     0                       0                         691                      99.83
GPA0ET03        DBPET_01           WL_ETL_IFW                              37                 9048                 3080             17901296                   2505025                 2008                      0.00                  28.30                 27.71                 2.13                   0.00                    0.00                      0.30                     54.66                           0.12                      0.03                           0.20                   44.56                      0                         0                     0                       0                           4                      97.19
GPA0ET03        DBPET_01           WL_IF2                                   4                  712                 1052                  728                   2012826                17151                      0.00                  43.11                 42.83                 1.56                   0.00                    0.00                      1.07                     99.95                           0.01                      0.02                           0.00                    0.00                      0                         0                     0                       0                         557                      99.33
GPA0ET03        DBPET_01           WL_IFK                                  16                 3114                 1498                 3551                   1714445                14464                      0.00                  20.28                 19.94                 0.91                   0.00                    0.00                      1.80                     99.95                           0.12                      0.02                           0.00                    0.00                      0                         0                     0                       0                         183                      99.24
GPA0ET03        DBPET_01           WL_ETL_IF6                              27                18479                 5534                76116                   1601716                54982                      0.02                  31.04                 30.89                 1.39                   0.02                    0.00                      0.04                     83.46                           0.83                      0.00                           0.11                   16.34                      0                         0                     0                       0                         574                      98.80
GPA0ET03        DBPET_01           WL_ETL_IF3                              24                65771                41934               714702                    851658                30864                      0.00                   8.82                  8.31                22.65                   0.00                    0.00                      0.03                     99.92                           0.00                      0.01                           0.00                    0.00                      0                         0                     0                       0                         205                      99.98
GPA0ET03        DBPET_01           WL_ETL_IF2                              23                 7325                  767                45657                    773759                45599                      0.07                  21.17                 19.97                 5.80                   0.00                    0.00                      0.36                     61.55                           0.00                      0.01                           0.10                   38.07                      0                         0                     0                       0                        1876                      99.27
GPA0ET03        DBPET_01           WL_IF4                                   6                  876                 1207                  876                    705187                11113                      0.00                  51.57                 51.12                 1.03                   0.00                    0.00                      1.58                     99.83                           0.00                      0.07                           0.00                    0.00                      0                         0                     0                       0                         118                      99.52
GPA0ET03        DBPET_01           WL_ETL_IFF                              33                 4464                 1092                21210                    612165               243650                      0.00                  18.12                 17.96                 9.04                   0.01                    0.00                      0.08                     90.17                           0.00                      0.00                           0.04                    9.73                      0                         0                     0                       0                        3800                      98.77
GPA0ET03        DBPET_01           WL_IF5                                   7                 1110                 1617                 1108                    145473                24142                      0.00                  18.01                 17.41                 2.31                   0.00                    0.00                      0.89                     99.53                           0.00                      0.30                           0.00                    0.00                      0                         0                     0                       0                         136                      99.77
GPA0ET03        DBPET_01           WL_IFM                                  17                   81                  152                   81                    100447                22041                      0.00                  18.47                 18.31                 0.23                   0.00                    0.00                      0.63                     99.97                           0.00                      0.00                           0.00                    0.00                      0                         0                     0                       0                         130                      99.59
GPA0ET03        DBPET_01           WL_ETL_IFH                              34                 5396                 1776              2283314                     97118                45338                      0.04                  13.85                 13.17                 5.44                   0.03                    0.00                      0.34                     46.12                           0.00                      0.02                           0.40                   53.08                      0                         0                     0                       0                         288                      99.15
GPA0ET03        DBPET_01           WL_IFF                                  14                  212                  331                  210                     83433               255864                      0.00                  23.11                 23.01                 8.34                   0.00                    0.00                      0.26                     99.96                           0.00                      0.02                           0.00                    0.00                      0                         0                     0                       0                        3877                      98.09
GPA0ET03        DBPET_01           WL_IFB                                  12                  147                  229                  147                     63028                 7018                      0.00                  12.34                 12.00                 0.05                   0.00                    0.00                      1.94                     99.86                           0.00                      0.09                           0.00                    0.00                      0                         0                     0                       0                           6                      98.34
GPA0ET03        DBPET_01           WL_ETL_IFB                              31                 1741                  372                 2080                     62794                16791                      0.00                  12.98                 12.78                 5.95                   0.00                    0.00                      0.93                     18.84                           0.01                      0.00                           0.56                   80.48                      0                         0                     0                       0                         118                      91.00
GPA0ET03        DBPET_01           WL_ETL_IFE                              32                 5255                 1433                 5878                     48000               718936                      0.02                  12.30                 12.08                10.31                   0.04                    0.00                      0.04                     92.52                           0.00                      0.00                           0.05                    7.33                      0                         0                     0                       0                      184557                      99.26
GPA0ET03        DBPET_01           WL_ETL_IF8                              29                 3029                  795               743607                     42679                32436                      0.03                  13.11                 10.57                 8.92                   0.00                    0.00                      0.44                     37.35                           0.00                      0.03                           0.35                   61.67                      0                         0                     0                       0                        1117                      98.26
GPA0ET03        DBPET_01           WL_IFH                                  15                  376                  538                  374                     29085               287598                      0.00                  26.15                 26.14                 3.88                   0.00                    0.00                      0.00                     99.99                           0.01                      0.00                           0.00                    0.00                      0                         0                     0                       0                         432                      99.85
GPA0ET03        DBPET_01           WL_IFE                                  13                   29                   56                   29                     27397               210942                      0.00                  23.30                 23.20                 3.52                   0.00                    0.00                      0.60                     99.92                           0.00                      0.01                           0.00                    0.00                      0                         0                     0                       0                        6103                      99.01
GPA0ET03        DBPET_01           WL_IFZ                                  21                  171                  225                  231                     26873                 3301                      1.11                  33.33                 32.60                 2.59                   0.00                    0.00                      1.35                     98.59                           0.00                      0.31                           0.00                    0.00                      0                         0                     0                       0                           9                      99.02
GPA0ET03        DBPET_01           WL_ETL_IFM                              36                 2862                  895                 5201                     25638                48153                      0.07                   3.72                  3.31                11.59                   0.00                    0.00                      0.87                     10.48                           0.00                      0.04                           0.27                   88.88                      0                         0                     0                       0                         200                      98.74
GPA0ET03        DBPET_01           WL_ETL_IF5                              26                  567                  184               637587                     16087                39837                      0.00                  16.91                 15.56                 3.42                   0.00                    0.00                      0.18                     86.64                           0.00                      0.12                           0.04                   12.78                      0                         0                     0                       0                        1500                      99.31
GPA0ET03        DBPET_01           WL_IF6                                   8                  173                  286                  173                      6204               551457                      0.00                  30.60                 30.42                 5.27                   0.00                    0.00                      0.32                     99.90                           0.19                      0.03                           0.00                    0.00                      0                         0                     0                       0                        5532                      98.67
GPA0ET03        DBPET_01           WL_IF7                                   9                   63                   69                   85                      5998               241085                      0.00                  21.54                 21.45                 1.51                   0.00                    0.00                      0.08                     99.98                           0.20                      0.00                           0.00                    0.00                      0                         0                     0                       0                        1399                      98.65
GPA0ET03        DBPET_01           WL_ETL_IF1                              22                  490                   93                18268                      4626                63252                      0.00                   6.30                  6.19                36.78                   0.00                    0.00                      0.65                     12.30                           0.00                      0.00                           0.67                   86.96                      0                         0                     0                       0                   160355410                      96.15
GPA0ET03        DBPET_01           WL_IF3                                   5                  318                  428                  356                      3224                83262                      0.01                  22.04                 21.15                 2.18                   0.00                    0.00                      0.06                     99.82                           0.03                      0.00                           0.00                    0.00                      0                         0                     0                       0                         320                      99.78
GPA0ET03        DBPET_01           WL_IF8                                  10                  102                  195                  100                      3171               379870                      0.00                  31.77                 31.72                 5.66                   0.00                    0.00                      0.07                     99.87                           0.00                      0.00                           0.00                    0.00                      0                         0                     0                       0                       30135                      99.67
GPA0ET03        DBPET_01           WL_ETL_IF7                              28                  246                   60                   92                      1084             10328234                      0.00                   9.60                  9.78                77.67                   0.00                    0.00                      0.00                     97.71                           0.00                      0.00                           2.28                    0.00                      0                         0                     0                       0                       74109                      99.92
GPA0ET03        DBPET_01           WL_IFW                                  18                  118                  183                  118                       948                21255                      0.00                  16.84                  9.31                 3.75                   0.00                    0.00                      0.84                     99.45                           0.01                      0.05                           0.00                    0.00                      0                         0                     0                       0                         307                      98.57
GPA0ET03        DBPET_01           WL_IFX                                  19                   40                   70                   40                       348                41977                      0.00                  25.35                 12.95                 0.63                   0.00                    0.00                      0.79                     99.18                           0.00                      0.02                           0.00                    0.00                      0                         0                     0                       0                           -                      98.88
GPA0ET03        DBPET_01           WL_ETL_IFX                              38                   50                   30                   30                       290                 4577                      0.00                  20.45                  3.60                 0.82                   0.00                    0.00                      0.02                     99.01                           0.00                      0.15                           0.01                    0.00                      0                         0                     0                       0                      262880                      99.26
GPA0ET03        DBPET_01           CONSOLE_WORKLOAD                        41                    0                    0                    0                         0                    -                         -                      -                     -                    -                      -                       -                         -                         -                              -                         -                              -                       -                      -                         -                     -                       -                           -                          -
GPA0ET03        DBPET_01           SYSDEFAULTADMWORKLOAD                    2                    0                    0                    0                         0                    -                         -                      -                     -                    -                      -                       -                         -                         -                              -                         -                              -                       -                      -                         -                     -                       -                           -                          -
GPA0ET03        DBPET_01           WL_ETL_IF9                              30                    0                    0                    0                         0                    -                         -                      -                     -                    -                      -                       -                         -                         -                              -                         -                              -                       -                      -                         -                     -                       -                           -                          -
GPA0ET03        DBPET_01           WL_ETL_IFY                              39                    0                    0                    0                         0                    -                         -                      -                     -                    -                      -                       -                         -                         -                              -                         -                              -                       -                      -                         -                     -                       -                           -                          -
GPA0ET03        DBPET_01           WL_IF1                                   3                    0                    0                    0                         0                    -                         -                      -                     -                    -                      -                       -                         -                         -                              -                         -                              -                       -                      -                         -                     -                       -                           -                          -
GPA0ET03        DBPET_01           WL_IF9                                  11                    0                    0                    0                         0                    -                         -                      -                     -                    -                      -                       -                         -                         -                              -                         -                              -                       -                      -                         -                     -                       -                           -                          -
GPA0ET03        DBPET_01           WL_IFY                                  20                    0                    0                    0                         0                    -                         -                      -                     -                    -                      -                       -                         -                         -                              -                         -                              -                       -                      -                         -                     -                       -                           -                          -


*/

-- main columns
select 
 substr(SE.HOST_NAME,1,25) as HOSTNAME
,current SERVER as DB
,substr(WORKLOAD_NAME,1,30) as WORKLOAD_NAME 
,APP_RQSTS_COMPLETED_TOTAL 
,TOTAL_APP_COMMITS  
,TOTAL_APP_ROLLBACKS 
,ACT_COMPLETED_TOTAL 
,AVG_RQST_CPU_TIME 
,ROUTINE_TIME_RQST_PERCENT 
,RQST_WAIT_TIME_PERCENT 
,ACT_WAIT_TIME_PERCENT 
,IO_WAIT_TIME_PERCENT 
,LOCK_WAIT_TIME_PERCENT 
,AGENT_WAIT_TIME_PERCENT 
,AVG_LOCK_WAITS_PER_ACT 
,AVG_LOCK_TIMEOUTS_PER_ACT 
,AVG_DEADLOCKS_PER_ACT 
,AVG_LOCK_ESCALS_PER_ACT 
,ROWS_READ_PER_ROWS_RETURNED 
 TOTAL_BP_HIT_RATIO_PERCENT 
 from SYSIBMADM.MON_WORKLOAD_SUMMARY CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
 order by APP_RQSTS_COMPLETED_TOTAL desc
 --order by WORKLOAD_NAME
 FOR READ ONLY WITH UR
 ;

/*
 HOSTNAME                  DB     WORKLOAD_NAME                  TOTAL_APP_COMMITS TOTAL_APP_ROLLBACKS ACT_COMPLETED_TOTAL AVG_RQST_CPU_TIME ROUTINE_TIME_RQST_PERCENT RQST_WAIT_TIME_PERCENT ACT_WAIT_TIME_PERCENT IO_WAIT_TIME_PERCENT LOCK_WAIT_TIME_PERCENT AGENT_WAIT_TIME_PERCENT AVG_LOCK_WAITS_PER_ACT AVG_LOCK_TIMEOUTS_PER_ACT AVG_DEADLOCKS_PER_ACT AVG_LOCK_ESCALS_PER_ACT TOTAL_BP_HIT_RATIO_PERCENT
 ------------------------- ------ ------------------------------ ----------------- ------------------- ------------------- ----------------- ------------------------- ---------------------- --------------------- -------------------- ---------------------- ----------------------- ---------------------- ------------------------- --------------------- ----------------------- --------------------------
 sfdl-db2-05.lefoyer.lu    FOYERU CONSOLE_WORKLOAD                           30829                   0               30829              4217                      0.00                  84.46                 84.81                99.82                   0.00                    0.00                      0                         0                     0                       0                         45
 sfdl-db2-05.lefoyer.lu    FOYERU DB2HEALTHMON                                   0                   0                   0              NULL                      NULL                   NULL                  NULL                 NULL                   NULL                    NULL                   NULL                      NULL                  NULL                    NULL                       NULL
 sfdl-db2-05.lefoyer.lu    FOYERU SYSDEFAULTADMWORKLOAD                          0                   0                   0              NULL                      NULL                   NULL                  NULL                 NULL                   NULL                    NULL                   NULL                      NULL                  NULL                    NULL                       NULL
 sfdl-db2-05.lefoyer.lu    FOYERU SYSDEFAULTUSERWORKLOAD                   1082296               31687            12069577               889                      0.25                  15.67                 37.88                 7.45                   0.00                    0.00                      0                         0                     0                       0                        399

HOSTNAME        DB       WORKLOAD_NAME                  APP_RQSTS_COMPLETED_TOTAL TOTAL_APP_COMMITS    TOTAL_APP_ROLLBACKS  ACT_COMPLETED_TOTAL  AVG_RQST_CPU_TIME    ROUTINE_TIME_RQST_PERCENT RQST_WAIT_TIME_PERCENT ACT_WAIT_TIME_PERCENT IO_WAIT_TIME_PERCENT LOCK_WAIT_TIME_PERCENT AGENT_WAIT_TIME_PERCENT AVG_LOCK_WAITS_PER_ACT AVG_LOCK_TIMEOUTS_PER_ACT AVG_DEADLOCKS_PER_ACT AVG_LOCK_ESCALS_PER_ACT ROWS_READ_PER_ROWS_RETURNED TOTAL_BP_HIT_RATIO_PERCENT
--------------- -------- ------------------------------ ------------------------- -------------------- -------------------- -------------------- -------------------- ------------------------- ---------------------- --------------------- -------------------- ---------------------- ----------------------- ---------------------- ------------------------- --------------------- ----------------------- --------------------------- --------------------------
GPA0ET03        DBPET_01 SYSDEFAULTUSERWORKLOAD                          54262412              1166953              1450474             41670283                 5722                      0.02                  60.39                 59.59                 3.11                   0.00                    0.00                      0                         0                     0                       0                          12                      99.91
GPA0ET03        DBPET_01 WL_ETL_IFZ                                      29208799                15467                 3583             54878649                 1547                      0.22                  27.45                 27.37                 0.44                   0.01                    0.00                      0                         0                     0                       0                          96                      99.90
GPA0ET03        DBPET_01 WL_ETL_IFK                                      10489187               589030                48162           2063822147                27644                      0.01                  13.78                 12.84                 1.73                   0.09                    0.00                      0                         0                     0                       0                         185                      99.71
GPA0ET03        DBPET_01 WL_ETL_IF4                                       3979636                 5837                 1431                23603                12940                      0.30                  23.22                 23.11                 3.24                   0.00                    0.00                      0                         0                     0                       0                         691                      99.83
GPA0ET03        DBPET_01 WL_ETL_IFW                                       2505025                 9048                 3080             17901296                 2008                      0.00                  28.30                 27.71                 2.13                   0.00                    0.00                      0                         0                     0                       0                           4                      97.19
GPA0ET03        DBPET_01 WL_IF2                                           2013334                  737                 1080                  753                17366                      0.00                  43.07                 42.80                 1.57                   0.00                    0.00                      0                         0                     0                       0                         568                      99.33
GPA0ET03        DBPET_01 WL_IFK                                           1722570                 3826                 1509                 4269                14440                      0.00                  20.29                 19.94                 0.94                   0.00                    0.00                      0                         0                     0                       0                         186                      99.23
GPA0ET03        DBPET_01 WL_ETL_IF6                                       1601716                18479                 5534                76116                54982                      0.02                  31.04                 30.89                 1.39                   0.02                    0.00                      0                         0                     0                       0                         574                      98.80
GPA0ET03        DBPET_01 WL_ETL_IF3                                        854808                66132                42206               715019                30935                      0.00                   8.81                  8.30                22.68                   0.00                    0.00                      0                         0                     0                       0                         205                      99.98
GPA0ET03        DBPET_01 WL_ETL_IF2                                        835017                 7336                  770                45669                42512                      0.07                  21.24                 20.06                 5.67                   0.00                    0.00                      0                         0                     0                       0                        1817                      99.27
GPA0ET03        DBPET_01 WL_IF4                                            705193                  876                 1210                  876                11113                      0.00                  51.57                 51.12                 1.03                   0.00                    0.00                      0                         0                     0                       0                         118                      99.52
GPA0ET03        DBPET_01 WL_ETL_IFF                                        612165                 4464                 1092                21210               243650                      0.00                  18.12                 17.96                 9.04                   0.01                    0.00                      0                         0                     0                       0                        3800                      98.77
GPA0ET03        DBPET_01 WL_IF5                                            145562                 1112                 1621                 1110                24133                      0.00                  18.01                 17.41                 2.31                   0.00                    0.00                      0                         0                     0                       0                         136                      99.77
GPA0ET03        DBPET_01 WL_IFM                                            100447                   81                  152                   81                22041                      0.00                  18.47                 18.31                 0.23                   0.00                    0.00                      0                         0                     0                       0                         130                      99.59
GPA0ET03        DBPET_01 WL_ETL_IFH                                         97118                 5396                 1776              2283314                45338                      0.04                  13.85                 13.17                 5.44                   0.03                    0.00                      0                         0                     0                       0                         288                      99.15
GPA0ET03        DBPET_01 WL_IFF                                             83433                  212                  331                  210               255864                      0.00                  23.11                 23.01                 8.34                   0.00                    0.00                      0                         0                     0                       0                        3877                      98.09
GPA0ET03        DBPET_01 WL_IFB                                             63028                  147                  229                  147                 7018                      0.00                  12.34                 12.00                 0.05                   0.00                    0.00                      0                         0                     0                       0                           6                      98.34
GPA0ET03        DBPET_01 WL_ETL_IFB                                         62794                 1741                  372                 2080                16791                      0.00                  12.98                 12.78                 5.95                   0.00                    0.00                      0                         0                     0                       0                         118                      91.00
GPA0ET03        DBPET_01 WL_ETL_IFE                                         48000                 5255                 1433                 5878               718936                      0.02                  12.30                 12.08                10.31                   0.04                    0.00                      0                         0                     0                       0                      184557                      99.26
GPA0ET03        DBPET_01 WL_ETL_IF8                                         42679                 3029                  795               743607                32436                      0.03                  13.11                 10.57                 8.92                   0.00                    0.00                      0                         0                     0                       0                        1117                      98.26
GPA0ET03        DBPET_01 WL_IFZ                                             38318                  178                  237                  238                 2817                      0.70                  28.42                 27.82                 1.93                   0.00                    0.00                      0                         0                     0                       0                          10                      99.04
GPA0ET03        DBPET_01 WL_IFH                                             29085                  376                  538                  374               287598                      0.00                  26.15                 26.14                 3.88                   0.00                    0.00                      0                         0                     0                       0                         432                      99.85
GPA0ET03        DBPET_01 WL_IFE                                             27397                   29                   56                   29               210942                      0.00                  23.30                 23.20                 3.52                   0.00                    0.00                      0                         0                     0                       0                        6103                      99.01
GPA0ET03        DBPET_01 WL_ETL_IFM                                         25638                 2862                  895                 5201                48153                      0.07                   3.72                  3.31                11.59                   0.00                    0.00                      0                         0                     0                       0                         200                      98.74
GPA0ET03        DBPET_01 WL_ETL_IF5                                         16087                  567                  184               637587                39837                      0.00                  16.91                 15.56                 3.42                   0.00                    0.00                      0                         0                     0                       0                        1500                      99.31
GPA0ET03        DBPET_01 WL_IF6                                              6923                  175                  289                  175               499120                      0.00                  30.57                 30.40                 5.28                   0.00                    0.00                      0                         0                     0                       0                        5417                      98.69
GPA0ET03        DBPET_01 WL_IF7                                              5998                   63                   69                   85               241085                      0.00                  21.54                 21.45                 1.51                   0.00                    0.00                      0                         0                     0                       0                        1399                      98.65
GPA0ET03        DBPET_01 WL_ETL_IF1                                          4626                  490                   93                18268                63252                      0.00                   6.30                  6.19                36.78                   0.00                    0.00                      0                         0                     0                       0                   160355410                      96.15
GPA0ET03        DBPET_01 WL_IF3                                              3343                  329                  445                  367                83467                      0.01                  21.81                 20.92                 2.16                   0.00                    0.00                      0                         0                     0                       0                         320                      99.78
GPA0ET03        DBPET_01 WL_IF8                                              3171                  102                  195                  100               379870                      0.00                  31.77                 31.72                 5.66                   0.00                    0.00                      0                         0                     0                       0                       30135                      99.67
GPA0ET03        DBPET_01 WL_IFW                                              1109                  146                  187                  171                19180                      0.03                  16.98                  9.45                 3.71                   0.00                    0.00                      0                         0                     0                       0                         197                      98.92
GPA0ET03        DBPET_01 WL_ETL_IF7                                          1084                  246                   60                   92             10328234                      0.00                   9.60                  9.78                77.67                   0.00                    0.00                      0                         0                     0                       0                       74109                      99.92
GPA0ET03        DBPET_01 WL_IFX                                               368                   42                   74                   42                41555                      0.00                  25.09                 12.86                 0.61                   0.00                    0.00                      0                         0                     0                       0                           -                      98.93
GPA0ET03        DBPET_01 WL_ETL_IFX                                           290                   50                   30                   30                 4577                      0.00                  20.45                  3.60                 0.82                   0.00                    0.00                      0                         0                     0                       0                      262880                      99.26
GPA0ET03        DBPET_01 WL_IF1                                               150                    1                    1                    1                23081                      0.00                  18.39                 18.19                25.27                   0.00                    0.00                      0                         0                     0                       0                        1076                      97.90
GPA0ET03        DBPET_01 CONSOLE_WORKLOAD                                       0                    0                    0                    0                    -                         -                      -                     -                    -                      -                       -                      -                         -                     -                       -                           -                          -
GPA0ET03        DBPET_01 SYSDEFAULTADMWORKLOAD                                  0                    0                    0                    0                    -                         -                      -                     -                    -                      -                       -                      -                         -                     -                       -                           -                          -
GPA0ET03        DBPET_01 WL_ETL_IF9                                             0                    0                    0                    0                    -                         -                      -                     -                    -                      -                       -                      -                         -                     -                       -                           -                          -
GPA0ET03        DBPET_01 WL_ETL_IFY                                             0                    0                    0                    0                    -                         -                      -                     -                    -                      -                       -                      -                         -                     -                       -                           -                          -
GPA0ET03        DBPET_01 WL_IF9                                                 0                    0                    0                    0                    -                         -                      -                     -                    -                      -                       -                      -                         -                     -                       -                           -                          -
GPA0ET03        DBPET_01 WL_IFY                                                 0                    0                    0                    0                    -                         -                      -                     -                    -                      -                       -                      -                         -                     -                       -                           -                          -

*/


------------------------------------------------------
-- #19_02 MON_SAMPLE_WORKLOAD_METRICS - Get sample
-- The MON_SAMPLE_WORKLOAD_METRICS table function reads system metrics 
-- for one or more workloads across one or more databases at two points in time: 
-- at the time the function is called and after a given amount of time has passed.
------------------------------------------------------
-- HOSTNAME	 	 
-- DB_NAME	 	 
-- WORKLOAD_NAME	 	 
-- WORKLOAD_ID	 
-- MEMBER	 	        Database member
-- UOW_THROUGHPUT	 	The completion rate of units of work measured in units of work per second.
-- UOW_LIFETIME_AVG 	The average lifetime of a unit of work. Measured in milliseconds.
-- UOW_COMPLETED_TOTAL	The total number of units of work that completed, either by being committed or rolled back.
-- TOTAL_CPU_TIME	 	total of both user and system CPU time in microseconds.
-- TOTAL_DISP_RUN_QUEUE_TIME The total time that requests, that were run in this service class, spent waiting to access the CPU in microseconds.
-- ACT_THROUGHPUT	 	The rate at which coordinator activities are completed at any nesting level. Measured in coordinator activities per second.
-- ACT_COMPLETED_TOTAL	The total number of coordinator activities at any nesting level that completed successfully.
-- CPU_UTILIZATION    	The total CPU time consumed by the service class or workload on a particular logical partition divided by the amount of CPU time available on the host or the LPAR in a given period of time / percentage
-- CPU_VELOCITY	 	    A measure of the amount of contention for the CPU resources, measured on a scale from 0 to 1, with lower numbers meaning greater contention.
------------------------------------------------------
SELECT 
 char(DB_NAME,8) DB_NAME
,varchar(workload_name,30) AS workload_name
,WORKLOAD_ID
,MEMBER
,decimal(uow_throughput,10,2) AS uow_throughput -- UOW per second
,integer(UOW_LIFETIME_AVG) as UOW_LIFETIME_AVG -- milliseconds.
,UOW_COMPLETED_TOTAL
,TOTAL_CPU_TIME
,TOTAL_DISP_RUN_QUEUE_TIME
,decimal(act_throughput,10,2) AS act_throughput -- activities per second
,ACT_COMPLETED_TOTAL
,decimal(cpu_utilization,5,2) AS cpu_utilization
,decimal(CPU_VELOCITY,5,2) AS CPU_VELOCITY
FROM TABLE(MON_SAMPLE_WORKLOAD_METRICS
      (null, --  all active databases in the instance 
      current server, 
      '', -- all workloads
      30, -- nb sec sampling
      -2 -- all database members
      )) AS t 
--ORDER BY act_throughput desc
ORDER BY TOTAL_CPU_TIME desc	 
--ORDER BY workload_name
FOR READ ONLY WITH UR
;

/*
 DB_NAME  WORKLOAD_NAME          WORKLOAD_ID MEMBER UOW_THROUGHPUT UOW_LIFETIME_AVG UOW_COMPLETED_TOTAL TOTAL_CPU_TIME TOTAL_DISP_RUN_QUEUE_TIME ACT_THROUGHPUT ACT_COMPLETED_TOTAL CPU_UTILIZATION CPU_VELOCITY
 -------- ---------------------- ----------- ------ -------------- ---------------- ------------------- -------------- ------------------------- -------------- ------------------- --------------- ------------
 FOYERP   CONSOLE_WORKLOAD                 5      0           0.00             0.00                   0              0                         0           0.00                   0            0.00          0.0
 FOYERP   DB2HEALTHMON                     4      0           0.00             0.00                   0              0                         0           0.00                   0            0.00          0.0
 FOYERP   SYSDEFAULTADMWORKLOAD            2      0           0.00             0.00                   0              0                         0           0.00                   0            0.00          0.0
 FOYERP   SYSDEFAULTUSERWORKLOAD           1      0         500.94          3717.30               15029       37949764                         0        1309.62               39290            5.27        100.0

DB_NAME  WORKLOAD_NAME                  WORKLOAD_ID MEMBER UOW_THROUGHPUT UOW_LIFETIME_AVG UOW_COMPLETED_TOTAL  TOTAL_CPU_TIME       TOTAL_DISP_RUN_QUEUE_TIME ACT_THROUGHPUT ACT_COMPLETED_TOTAL  CPU_UTILIZATION CPU_VELOCITY
-------- ------------------------------ ----------- ------ -------------- ---------------- -------------------- -------------------- ------------------------- -------------- -------------------- --------------- ------------
DBPET_01 WL_IFF                                  14      0           0.00                0                    0            234916205                   5064619           0.00                    0           13.98        97.88
DBPET_01 SYSDEFAULTUSERWORKLOAD                   1      0          19.06               68                  572            166221855                   7445999          37.79                 1134            9.89        95.71
DBPET_01 WL_IFK                                  16      0           1.26               10                   38            102425392                    707469           1.29                   39            6.09        99.31
DBPET_01 WL_IF4                                   6      0           0.53             1004                   16             38569173                         0           0.26                    8            2.29       100.00
DBPET_01 WL_ETL_IFK                              35      0           3.59              742                  108             37224825                         0         739.35                22183            2.21       100.00
DBPET_01 WL_ETL_IF3                              24      0           0.39              196                   12              4163139                         0           0.16                    5            0.24       100.00
DBPET_01 SYSDEFAULTADMWORKLOAD                    2      0           0.00                0                    0                    0                         0           0.00                    0            0.00         0.00
DBPET_01 WL_IF1                                   3      0           0.00                0                    0                    0                         0           0.00                    0            0.00         0.00
DBPET_01 WL_IF2                                   4      0           0.00                0                    0                    0                         0           0.00                    0            0.00         0.00
DBPET_01 WL_IF3                                   5      0           0.00                0                    0                    0                         0           0.00                    0            0.00         0.00
DBPET_01 WL_IF5                                   7      0           0.00                0                    0                    0                         0           0.00                    0            0.00         0.00
DBPET_01 WL_IF6                                   8      0           0.00                0                    0                    0                         0           0.00                    0            0.00         0.00
DBPET_01 WL_IF7                                   9      0           0.00                0                    0                    0                         0           0.00                    0            0.00         0.00

*/

-- Display the unit of work (UOW) throughput, activity throughput, and average CPU utilization for a 30 second period, for each workload and across all partitions.
SELECT 
 char(DB_NAME,8) DB_NAME
 ,varchar(workload_name,30) AS workload_name
 ,decimal(sum(uow_throughput),10,2) AS uow_throughput
 ,decimal(sum(act_throughput),10,2) AS act_throughput 
 ,decimal(sum(cpu_utilization),5,2) AS cpu_utilization
   FROM TABLE(MON_SAMPLE_WORKLOAD_METRICS
     (null, --  all active databases in the instance 
      current server, 
      '', -- all workloads
      30, -- nb sec sampling
      -2 -- all database members
      )) AS t 

GROUP BY DB_NAME, workload_name
ORDER BY cpu_utilization desc
FOR READ ONLY WITH UR
;
/*
DB_NAME  WORKLOAD_NAME                  UOW_THROUGHPUT ACT_THROUGHPUT CPU_UTILIZATION
-------- ------------------------------ -------------- -------------- ---------------
DBPET_01 WL_IFK                                   0.00           0.00            4.55
DBPET_01 WL_IFF                                   0.00           0.00            1.72
DBPET_01 SYSDEFAULTUSERWORKLOAD                  18.69          35.72            1.42
DBPET_01 WL_ETL_IF3                               0.79           0.33            0.78
DBPET_01 WL_ETL_IFK                               3.49         166.15            0.37
DBPET_01 WL_IF2                                   0.09           0.03            0.15
DBPET_01 CONSOLE_WORKLOAD                         0.00           0.00            0.00
DBPET_01 SYSDEFAULTADMWORKLOAD                    0.00           0.00            0.00
DBPET_01 WL_ETL_IF1                               0.00           0.00            0.00
*/

-----------------------------------------------------------------
-- #19_05 SYSCAT.WORKLOADS Each row represents a workload
-----------------------------------------------------------------
-- WORKLOADID	INTEGER	 	Identifier for the workload.
-- WORKLOADNAME	VARCHAR (128)	 	Name of the workload.
-- EVALUATIONORDER	SMALLINT	 	Evaluation order used for choosing a workload.
-- CREATE_TIME	TIMESTAMP	 	Time at which the workload was created.
-- ALTER_TIME	TIMESTAMP	 	Time at which the workload was last altered.
-- ENABLED	CHAR (1)	 	
--    N = This workload is disabled.
--    Y = This workload is enabled.
-- ALLOWACCESS	CHAR (1)	 	
--    N = A UOW associated with this workload will be rejected.
--    Y = A unit of work (UOW) associated with this workload can access the database.
-- MAXDEGREE	SMALLINT	 	Maximum degree of parallelism for the workload. The valid values are: 1 to 32767, and -1. If MAXIMUM DEGREE is DEFAULT, the value is -1.
-- SERVICECLASSNAME	VARCHAR (128)	 	Name of the service subclass to which a unit of work (associated with this workload) is assigned.
-- PARENTSERVICECLASSNAME	VARCHAR (128)	Y	Name of the service superclass to which a unit of work (associated with this workload) is assigned.
-- COLLECTAGGACTDATA	CHAR (1)		Specifies what aggregate activity data should be captured for the workload by the applicable event monitor.
--    B = Collect base aggregate activity data
--    E = Collect extended aggregate activity data
--    N = None
-- COLLECTACTDATA	CHAR (1)		Specifies what activity data should be collected by the applicable event monitor.
-- D = Activity data with details
--    N = None
--    S = Activity data with details and section environment
--    V = Activity data with details and values. Applies when the COLLECT column is set to 'C'
--    W = Activity data without details
--    X = Activity data with details, section environment, and values
-- COLLECTACTPARTITION	CHAR (1)	 	Specifies where activity data is collected.
--    C = Coordinator member of the activity
--    D = All members
-- COLLECTDEADLOCK	CHAR (1)	 	Specifies that deadlock events should be collect by the applicable event monitor.
--    H = Collect deadlock data with past activities only
--    V = Collect deadlock data with past activities and values
--    W = Collect deadlock data without past activities and values
-- COLLECTLOCKTIMEOUT	CHAR (1)	 	Specifies that lock timeout events should be collect by the applicable event monitor.
--    H = Collect lock timeout data with past activities only
--    N = Do not not collect lock timeout data
--    V = Collect lock timeout data with past activities and values
--    W = Collect lock timeout data without past activities and values
-- COLLECTLOCKWAIT	CHAR (1)	 	Specifies that lock wait events should be collect by the applicable event monitor.
--    H = Collect lock wait data with past activities only
--    N = Do not not collect lock wait data
--    V = Collect lock wait data with past activities and values
--    W = Collect lock wait data without past activities and values
-- LOCKWAITVALUE	INTEGER	 	Specifies the time in milliseconds a lock should wait before a lock event is collected by the applicable event monitor; 0 when COLLECTLOCKWAIT = 'N'
-- COLLECTACTMETRICS	CHAR (1)	 	Specifies the monitoring level for activities submitted by an occurrence of the workload.
--    B = Collect base activity metrics
--    E = Collect extended activity metrics
--    N = None
-- COLLECTUOWDATAOPTIONS	VARCHAR (32)	 	Specifies what unit of work data is collected by the applicable event monitor. The first position in the string represents whether the collection of unit of work data is enabled.
--    B = Enabled and collect base unit of work data
--    N = Not enabled
--    Starting from second position, each position in the string represents a specific extended option:
--    2 = Package Reference List
--    3 = Executable ID list
--    Each position representing an extended option is then set to one of the following values:
--    Y = Extended option is included
--    N = Extended option is not included
-- COLLECTUOWDATA	CHAR (1)	 	Specifies what unit of work data should be collected by the applicable event monitor.
--  B = Collect base unit of work data
--  N = None
--  P = Collect base unit of work data and the package list
--  This column is deprecated. Information for the column is available from COLLECTUOWDATAOPTIONS.
-- EXTERNALNAME	VARCHAR (128)	Y	Reserved for future use.
-- SECTIONACTUALSOPTIONS	VARCHAR (32)	 	Specifies what section actuals are collected during the execution of a section. The first position in the string represents the whether the collection of section actuals is enabled.
--   B = Enabled and collect basic operator cardinality counts and statistics for each object referenced by the section (DML statements only).
--   N = Not enabled.
--   The second position is always 'N' and reserved for for future use.
-- COLLECTAGGUOWDATA	CHAR (1)	 	Specifies what aggregate unit of work data should be captured for the workload by the applicable event monitor.
--   B = Collect base aggregate unit of work data
--   N = None
-- PRIORITY
--    Attention: This property is available to users of Db2 v11.5.5 and later versions.
--    CHAR(8)	N	Specifies the WLM priority for the workload. The priority can be set to one of the following values:
--    CRITICAL
--    HIGH
--    MEDIUM
--    LOW
-- REMARKS	VARCHAR (254)	Y	User-provided comments, or the null value.
-----------------------------------------------------------------
select
 substr(SE.HOST_NAME,1,15) as HOSTNAME
,current SERVER as DB
,WORKLOADID	
,char(WORKLOADNAME,25) WORKLOADNAME	
,EVALUATIONORDER	
,char(date(CREATE_TIME),ISO) CREATE_DATE 	
,char(date(ALTER_TIME),ISO) ALTER_DATE 	
,ENABLED		
,ALLOWACCESS	
,MAXDEGREE	
,char(SERVICECLASSNAME,20) SERVICECLASSNAME	
,char(PARENTSERVICECLASSNAME,20) PARENTSERVICECLASSNAME	
,COLLECTAGGACTDATA	
,COLLECTACTDATA	
,COLLECTACTPARTITION	
,COLLECTDEADLOCK
,COLLECTLOCKTIMEOUT
,COLLECTLOCKWAIT	
,LOCKWAITVALUE	
,COLLECTACTMETRICS	
,COLLECTUOWDATAOPTIONS	
,char(EXTERNALNAME,20) EXTERNALNAME
,substr(SECTIONACTUALSOPTIONS,19) SECTIONACTUALSOPTIONS
,COLLECTAGGUOWDATA
,PRIORITY
,char(REMARKS,30) REMARKS
FROM SYSCAT.WORKLOADS
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
where 1=1
-- and ENABLED <> 'Y'
ORDER BY PARENTSERVICECLASSNAME, SERVICECLASSNAME, WORKLOADNAME
FOR FETCH ONLY WITH UR
;

/*
HOSTNAME        DB                 WORKLOADID  WORKLOADNAME              EVALUATIONORDER CREATE_DATE ALTER_DATE ENABLED ALLOWACCESS MAXDEGREE SERVICECLASSNAME     PARENTSERVICECLASSNAME COLLECTAGGACTDATA COLLECTACTDATA COLLECTACTPARTITION COLLECTDEADLOCK COLLECTLOCKTIMEOUT COLLECTLOCKWAIT LOCKWAITVALUE COLLECTACTMETRICS COLLECTUOWDATAOPTIONS            EXTERNALNAME         SECTIONACTUALSOPTIONS            COLLECTAGGUOWDATA PRIORITY REMARKS    
--------------- ------------------ ----------- ------------------------- --------------- ----------- ---------- ------- ----------- --------- -------------------- ---------------------- ----------------- -------------- ------------------- --------------- ------------------ --------------- ------------- ----------------- -------------------------------- -------------------- -------------------------------- ----------------- -------- ------------------------------
GQA0ET03        DBQET_01                     2 SYSDEFAULTADMWORKLOAD                  42 2018-10-31  2018-10-31 Y       Y                  -1 SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS    N                 N              C                   W               W                  N                           0 N                 NNN                              -                                                     N                 MEDIUM   -          
GQA0ET03        DBQET_01                     1 SYSDEFAULTUSERWORKLOAD                 41 2018-10-31  2018-10-31 Y       Y                  -1 SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS    N                 N              C                   W               W                  N                           0 N                 NNN                              -                                                     N                 MEDIUM   -          
GQA0ET03        DBQET_01                     3 WL_ETL_IF1                              1 2022-03-25  2022-05-11 Y       Y                  -1 SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS    N                 N              C                   W               W                  N                           0 N                 NNN                              -                                                     N                 MEDIUM   -          
GQA0ET03        DBQET_01                     4 WL_ETL_IF2                              2 2022-03-25  2022-05-11 Y       Y                  -1 SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS    N                 N              C                   W               W                  N                           0 N                 NNN                              -                                                     N                 MEDIUM   -          
GQA0ET03        DBQET_01                     5 WL_ETL_IF3                              3 2022-03-25  2022-05-11 Y       Y                  -1 SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS    N                 N              C                   W               W                  N                           0 N                 NNN                              -                                                     N                 MEDIUM   -          

HOSTNAME        DB                 WORKLOADID  WORKLOADNAME              EVALUATIONORDER CREATE_DATE ALTER_DATE ENABLED ALLOWACCESS MAXDEGREE SERVICECLASSNAME     PARENTSERVICECLASSNAME COLLECTAGGACTDATA COLLECTACTDATA COLLECTACTPARTITION COLLECTDEADLOCK COLLECTLOCKTIMEOUT COLLECTLOCKWAIT LOCKWAITVALUE COLLECTACTMETRICS COLLECTUOWDATAOPTIONS            EXTERNALNAME         SECTIONACTUALSOPTIONS            COLLECTAGGUOWDATA PRIORITY REMARKS    
--------------- ------------------ ----------- ------------------------- --------------- ----------- ---------- ------- ----------- --------- -------------------- ---------------------- ----------------- -------------- ------------------- --------------- ------------------ --------------- ------------- ----------------- -------------------------------- -------------------- -------------------------------- ----------------- -------- ------------------------------
GPA0ET03        DBPET_01                    41 CONSOLE_WORKLOAD                       39 2025-10-20  2025-10-20 Y       Y                  -1 SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS    N                 N              C                   W               W                  N                           0 N                 NNN                              -                                                     N                 MEDIUM   -          
GPA0ET03        DBPET_01                     2 SYSDEFAULTADMWORKLOAD                  41 2018-10-31  2025-10-20 Y       Y                  -1 SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS    B                 D              C                   W               W                  N                           0 N                 NNN                              -                                                     N                 MEDIUM   -          
GPA0ET03        DBPET_01                     1 SYSDEFAULTUSERWORKLOAD                 40 2018-10-31  2025-10-20 Y       Y                  -1 SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS    B                 D              C                   W               W                  N                           0 N                 NNN                              -                                                     N                 MEDIUM   -          
GPA0ET03        DBPET_01                    22 WL_ETL_IF1                             20 2021-11-17  2025-10-20 Y       Y                  -1 SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS    B                 D              C                   W               W                  N                           0 N                 NNN                              -                                                     N                 MEDIUM   -          
GPA0ET03        DBPET_01                    23 WL_ETL_IF2                             21 2021-11-17  2025-10-20 Y       Y                  -1 SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS    B                 D              C                   H               W                  N                           0 N                 NNN                              -                                                     N                 MEDIUM   -          


CREATE WORKLOAD "WL_IF1"  APPLNAME                 ('WIReportServer.exe','db2jcc_application') SESSION_USER             ('INFIF100','INFIF101','INFIF102','INFIF103')
POSITION AT 1
COLLECT ACTIVITY DATA 
ON COORDINATOR DATABASE PARTITION 
WITH DETAILS
COLLECT AGGREGATE ACTIVITY DATA BASE
COLLECT ACTIVITY METRICS NONE;


*/

-- deactivate COLLECT ACTIVITY
db2 "
select 'ALTER WORLOAD ' || trim(WORKLOADNAME) ||
' COLLECT ACTIVITY DATA NONE;' CMD
FROM SYSCAT.WORKLOADS 
WHERE 1=1
and COLLECTACTDATA <> 'N'
order by WORKLOADNAME
FOR FETCH ONLY WITH UR
"

-- deactivate COLLECT AGGREGATE ACTIVITY
db2 "
select 'ALTER WORLOAD ' || trim(WORKLOADNAME) ||
' COLLECT AGGREGATE ACTIVITY DATA NONE;' CMD
FROM SYSCAT.WORKLOADS 
WHERE 1=1
and COLLECTAGGACTDATA <> 'N'
order by WORKLOADNAME
FOR FETCH ONLY WITH UR
"

db2 "
select 'ALTER WORLOAD ' || trim(WORKLOADNAME) ||
case when COLLECTACTDATA <> 'N' then
' COLLECT ACTIVITY DATA NONE' 
end ||
case when COLLECTAGGACTDATA <> 'N' then
' COLLECT ACTIVITY DATA NONE' 
end ||
';' CMD
FROM SYSCAT.WORKLOADS 
WHERE 1=1
and (COLLECTACTDATA <> 'N' OR COLLECTAGGACTDATA <> 'N')
order by WORKLOADNAME
FOR FETCH ONLY WITH UR
"


/*

WORKLOADID  WORKLOADNAME                   SERVICECLASSNAME     PARENTSERVICECLASSNAME
----------- ------------------------------ -------------------- ----------------------
         41 CONSOLE_WORKLOAD               SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS
          2 SYSDEFAULTADMWORKLOAD          SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS
          1 SYSDEFAULTUSERWORKLOAD         SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS
         22 WL_ETL_IF1                     SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS
         23 WL_ETL_IF2                     SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS
         24 WL_ETL_IF3                     SYSDEFAULTSUBCLASS   SYSDEFAULTUSERCLASS


*/


-- SQL5193N  The current session user does not have usage privilege on any enabled workloads.  SQLSTATE=42524
--db2 "grant usage on workload SYSDEFAULTUSERWORKLOAD to public"

-----------------------
-- #19_06 ALTER WORKLOADS
-----------------------
-- Activer la collecte de toute activite du workload. par defaut, pas active: 
-- alter workload SYSDEFAULTUSERWORKLOAD COLLECT ACTIVITY DATA on coordinator WITH DETAILS AND VALUES;

-- reset to default
-- alter workload SYSDEFAULTUSERWORKLOAD COLLECT ACTIVITY NONE;

/*
mettre sur tous les workloads
COLLECTAGGACTDATA N 
COLLECTACTDATA    N

db2 -txf alter_workload_collect_20260121_gen.sql | tee alter_workload_collect_20260121_do.ddl  
db2 -tvf alter_workload_collect_20260121_do.ddl  | tee alter_workload_collect_20260121_do.log

alter_workload_collect_20260121_gen.sql
select 'ALTER WORKLOAD ' || trim(WORKLOADNAME) ||
case when COLLECTACTDATA <> 'N' then
' COLLECT ACTIVITY DATA NONE' 
end ||
case when COLLECTAGGACTDATA <> 'N' then
' COLLECT AGGREGATE ACTIVITY DATA NONE' 
end ||
';' CMD
FROM SYSCAT.WORKLOADS 
WHERE 1=1
and (COLLECTACTDATA <> 'N' OR COLLECTAGGACTDATA <> 'N')
order by WORKLOADNAME
FOR FETCH ONLY WITH UR
;

ALTER WORKLOAD WL_IFX COLLECT ACTIVITY DATA NONE COLLECT AGGREGATE ACTIVITY DATA NONE

-- a faire plutot dans l'autre sens
db2 "ALTER WORKLOAD WL_IFA ADD SESSION_USER ('INFIFA00', 'INFIFA01', 'INFIFA02', 'INFIFA03')"
db2 "ALTER WORKLOAD WL_IFA DROP SESSION_USER ('INFIFA* ')"

changer APPLNAME
db2 "ALTER WORKLOAD WL_TEST ADD  APPLNAME ('WIReportServer.exe')"
db2 "ALTER WORKLOAD WL_TEST DROP APPLNAME ('db2bp') "


*/

-----------------------------------------------------------------------
-- #19_07 SYSCAT.WORKLOADCONNATTR Each row represents a connection attribute in the definition of a workload.
-----------------------------------------------------------------------
-- WORKLOADID	INTEGER	 	Identifier for the workload.
-- WORKLOADNAME	VARCHAR (128)	 	Name of the workload.
-- CONNATTRTYPE	VARCHAR (30)	 	Type of the connection attribute.
--   1 = APPLNAME
--   2 = SYSTEM_USER
--   3 = SESSION_USER
--   4 = SESSION_USER GROUP
--   5 = SESSION_USER ROLE
--   6 = CURRENT CLIENT_USERID
--   7 = CURRENT CLIENT_APPLNAME
--   8 = CURRENT CLIENT_WRKSTNNAME
--   9 = CURRENT CLIENT_ACCTNG
--   10 = ADDRESS
-- CONNATTRVALUE	VARCHAR (1000)	 	Value of the connection attribute.
-----------------------------------------------------------------------
select
 substr(SE.HOST_NAME,1,15) as HOSTNAME
,current SERVER as DB
,WORKLOADID	
,char(WORKLOADNAME,25) WORKLOADNAME	
,CONNATTRTYPE
,substr(CONNATTRVALUE,1,50) CONNATTRVALUE
FROM SYSCAT.WORKLOADCONNATTR
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
where 1=1
and (WORKLOADNAME like '%IFA%' OR WORKLOADNAME like '%IFB%')
ORDER BY WORKLOADNAME, CONNATTRTYPE, CONNATTRVALUE    
FOR FETCH ONLY WITH UR
;

/*
HOSTNAME        DB                 WORKLOADID  WORKLOADNAME              CONNATTRTYPE                   CONNATTRVALUE                                
--------------- ------------------ ----------- ------------------------- ------------------------------ --------------------------------------
GQA0ET03        DBQET_01                    50 WL_ETL_IFA                APPLNAME                       WIReportServer.exe                           
GQA0ET03        DBQET_01                    50 WL_ETL_IFA                APPLNAME                       db2jcc_application                           
GQA0ET03        DBQET_01                    50 WL_ETL_IFA                APPLNAME                       db2load                                      
GQA0ET03        DBQET_01                    50 WL_ETL_IFA                SESSION_USER                   INFIFA*                                      
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                APPLNAME                       WIReportServer.exe                           
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                APPLNAME                       db2jcc_application                           
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                APPLNAME                       db2load                                      
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                SESSION_USER                   INFIFB00                                     
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                SESSION_USER                   INFIFB01                                     
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                SESSION_USER                   INFIFB02                                     
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                SESSION_USER                   INFIFB03                                     
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                SESSION_USER                   INFIFB10                                     
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                SESSION_USER                   INFIFB11                                     
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                SESSION_USER                   INFIFB12                                     
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                SESSION_USER                   INFIFB13                                     
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                SESSION_USER                   INFIFB20                                     
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                SESSION_USER                   INFIFB21                                     
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                SESSION_USER                   INFIFB22                                     
GQA0ET03        DBQET_01                    12 WL_ETL_IFB                SESSION_USER                   INFIFB23                                     
*/

-- nombre d'attributs SESSION_USER / workload 
select
 substr(SE.HOST_NAME,1,15) as HOSTNAME
,char(current SERVER,8) as DB
,char(WORKLOADNAME,25) WORKLOADNAME	
,count(*)
FROM SYSCAT.WORKLOADCONNATTR
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
where 1=1
and CONNATTRTYPE = 'SESSION_USER'
and (WORKLOADNAME like '%IF%' )
GROUP BY substr(SE.HOST_NAME,1,15)
ORDER BY WORKLOADNAME, current SERVER, WORKLOADNAME
FOR FETCH ONLY WITH UR
;

/*
HOSTNAME        DB       WORKLOADNAME              NB
--------------- -------- ------------------------- -----------
GPA0ET03        DBPET_01 WL_ETL_IF1                          4   
GPA0ET03        DBPET_01 WL_ETL_IF2                          8   
GPA0ET03        DBPET_01 WL_ETL_IF3                          4   
GPA0ET03        DBPET_01 WL_ETL_IF4                          4   
GPA0ET03        DBPET_01 WL_ETL_IF5                          8   
GPA0ET03        DBPET_01 WL_ETL_IF6                          5   
GPA0ET03        DBPET_01 WL_ETL_IF7                          4   
GPA0ET03        DBPET_01 WL_ETL_IF8                          8   
GPA0ET03        DBPET_01 WL_ETL_IF9                          4   															 
GPA0ET03        DBPET_01 WL_ETL_IFB                         12   
GPA0ET03        DBPET_01 WL_ETL_IFE                          4   
GPA0ET03        DBPET_01 WL_ETL_IFF                          4   
GPA0ET03        DBPET_01 WL_ETL_IFH                          4   
GPA0ET03        DBPET_01 WL_ETL_IFK                          4   
GPA0ET03        DBPET_01 WL_ETL_IFM                          4   
GPA0ET03        DBPET_01 WL_ETL_IFW                          4   
GPA0ET03        DBPET_01 WL_ETL_IFX                          4   
GPA0ET03        DBPET_01 WL_ETL_IFY                          4   
GPA0ET03        DBPET_01 WL_ETL_IFZ                          5   
GPA0ET03        DBPET_01 WL_IF1                              4   
GPA0ET03        DBPET_01 WL_IF2                              8
GPA0ET03        DBPET_01 WL_IF3                              4
GPA0ET03        DBPET_01 WL_IF4                              4
GPA0ET03        DBPET_01 WL_IF5                              8
GPA0ET03        DBPET_01 WL_IF6                              5
GPA0ET03        DBPET_01 WL_IF7                              4
GPA0ET03        DBPET_01 WL_IF8                              8
GPA0ET03        DBPET_01 WL_IF9                              4
GPA0ET03        DBPET_01 WL_IFB                             12
GPA0ET03        DBPET_01 WL_IFE                              4
GPA0ET03        DBPET_01 WL_IFF                              4
GPA0ET03        DBPET_01 WL_IFH                              4
GPA0ET03        DBPET_01 WL_IFK                              4
GPA0ET03        DBPET_01 WL_IFM                              4
GPA0ET03        DBPET_01 WL_IFW                              4
GPA0ET03        DBPET_01 WL_IFX                              4
GPA0ET03        DBPET_01 WL_IFY                              4
GPA0ET03        DBPET_01 WL_IFZ                              5
*/

-----------------------
-- #19_12 SYSCAT.SERVICECLASSES Each row represents service class.
-----------------------
-- Column Name	Description
-- SERVICECLASSNAME	Name of the service class.
-- PARENTSERVICECLASSNAME	Service class name of the parent service superclass.
-- SERVICECLASSID	Identifier for the service class.
-- PARENTID	Identifier for the parent service class for this service class. 0 if this service class is a super service class.
-- CREATE_TIME	Time when the service class was created.
-- ALTER_TIME	Time when the service class was last altered.
-- ENABLED	State of the service class.
-- 	N = Disabled
-- 	Y = Enabled
-- AGENTPRIORITY	This column is no longer used and will be removed in a future release.
-- PREFETCHPRIORITY	Prefetch priority of the agents in the service class.
-- 	H = High
-- 	L = Low
-- 	M = Medium
-- 	Blank = not set
-- MAXDEGREE	Possible values:
-- 	1 - 32767 = Maximum degree of parallelism for the service class
-- 	-1 = MAXIMUM DEGREE NONE was specified for the service class
-- 	-2 = MAXIMUM DEGREE DEFAULT was specified for the service class
-- BUFFERPOOLPRIORITY	Bufferpool priority of the agents in the service class:
-- 	H = High
-- 	L = Low
-- 	M = Medium
-- 	Blank = Not set
-- INBOUNDCORRELATOR	For future use.
-- OUTBOUNDCORRELATOR	String used to associate the service class with an operating system workload manager service class.
-- COLLECTAGGACTDATA	Specifies what aggregate activity data should be captured for the service class by the applicable event monitor.
-- 	B = Collect base aggregate activity data
-- 	E = Collect extended aggregate activity data
-- 	N = None
-- COLLECTAGGREQDATA	Specifies what aggregate request data should be captured for the service class by the applicable event monitor.
-- 	B = Collect base aggregate request data
-- 	N = None
-- COLLECTACTDATA	Specifies what activity data should be collected by the applicable event monitor.
-- 	D = Activity data with details
-- 	N = None
-- 	S = Activity data with details and section environment
-- 	V = Activity data with details and values
-- 	W = Activity data without details
-- 	X = Activity data with details, section environment, and values
-- COLLECTACTPARTITION	Specifies where activity data is collected.
-- 	C = Coordinator member of the activity
-- 	D = All members
-- COLLECTREQMETRICS	Specifies the monitoring level for requests submitted by a connection that is associated with the service superclass.
-- 	B = Collect base request metrics
-- 	E = Collect extended request metrics
-- 	N = None
-- CPUSHARES	The number of CPU shares allocated to this service class.
-- CPUSHARETYPE	Specifies the type of CPU shares.
-- 	S = Soft shares
-- 	H = Hard shares
-- CPULIMIT	The maximum percentage of the CPU resource that can be allocated to the service class; -1 if there is no CPU limit.
-- SORTMEMORYPRIORITY	Reserved for future use.
-- SECTIONACTUALSOPTIONS	Specifies what section actuals are collected during the execution of a section. The first position in the string represents whether the collection of section actuals is enabled.
-- 	B = Enabled and collect basic operator cardinality counts and statistics for each object referenced by the section (DML statements only).
-- 	N = Not enabled.
-- 	The second position is always 'N' and reserved for future use.
-- COLLECTAGGUOWDATA	Specifies what aggregate unit of work data should be captured for the service class by the applicable event monitor.
-- 	B = Collect base aggregate unit of work data
-- 	N = None
-- RESOURCESHARES	Reserved for future use.
-- RESOURCESHARETYPE	Reserved for future use.
-- MINRESOURCESHAREPCT	Reserved for future use.
-- ADMISSIONQUEUEORDER	Reserved for future use.
-- DEGREESCALEBACK	Specifies if query degree for queries running with DEGREE ANY can be scaled back at runtime when the system is under high CPU load.
-- 	D = Degree scaleback value is inherited from the superclass. This is the default for a service subclass.
-- 	Y = Degree scaleback is enabled. This is the default for a service superclass.
-- 	N = Degree scaleback is disabled.
-- WORKLOADTYPE	Reserved for future use.
-- COLLECTHISTORY	Reserved for future use.
-- REMARKS	User-provided comments, or NULL.
-- 
-----------------------
select
* 
FROM SYSCAT.SERVICECLASSES
FOR FETCH ONLY WITH UR;

select
 substr(SE.HOST_NAME,1,15) as HOSTNAME
,char(current SERVER,8) as DB
,char(S.SERVICECLASSNAME,30) SERVICECLASSNAME
,char(S.PARENTSERVICECLASSNAME,30) PARENTSERVICECLASSNAME
,S.SERVICECLASSID
,S.PARENTID
,S.CREATE_TIME
,S.ALTER_TIME
,S.ENABLED
,S.AGENTPRIORITY
,S.PREFETCHPRIORITY
,S.MAXDEGREE
,S.BUFFERPOOLPRIORITY
,char(S.INBOUNDCORRELATOR,30) INBOUNDCORRELATOR
,char(S.OUTBOUNDCORRELATOR,30) OUTBOUNDCORRELATOR
,S.COLLECTAGGACTDATA
,S.COLLECTAGGREQDATA
,S.COLLECTACTDATA
,S.COLLECTACTPARTITION
,S.COLLECTREQMETRICS
,S.CPUSHARES
,S.CPUSHARETYPE
,S.CPULIMIT
,S.SORTMEMORYPRIORITY
,S.SECTIONACTUALSOPTIONS
,S.COLLECTAGGUOWDATA
,S.RESOURCESHARES
,S.RESOURCESHARETYPE
,S.MINRESOURCESHAREPCT
,S.ADMISSIONQUEUEORDER
,S.DEGREESCALEBACK
,S.WORKLOADTYPE
,S.COLLECTHISTORY
,char(S.REMARKS,30) REMARKS
FROM SYSCAT.SERVICECLASSES S
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
WHERE 1=1
ORDER BY S.SERVICECLASSNAME
FOR FETCH ONLY WITH UR

/*
HOSTNAME        DB       SERVICECLASSNAME               PARENTSERVICECLASSNAME         SERVICECLASSID PARENTID CREATE_TIME                ALTER_TIME                 ENABLED AGENTPRIORITY PREFETCHPRIORITY MAXDEGREE BUFFERPOOLPRIORITY INBOUNDCORRELATOR              OUTBOUNDCORRELATOR             COLLECTAGGACTDATA COLLECTAGGREQDATA COLLECTACTDATA COLLECTACTPARTITION COLLECTREQMETRICS CPUSHARES   CPUSHARETYPE CPULIMIT SORTMEMORYPRIORITY SECTIONACTUALSOPTIONS            COLLECTAGGUOWDATA RESOURCESHARES RESOURCESHARETYPE MINRESOURCESHAREPCT ADMISSIONQUEUEORDER DEGREESCALEBACK WORKLOADTYPE COLLECTHISTORY REMARKS
--------------- -------- ------------------------------ ------------------------------ -------------- -------- -------------------------- -------------------------- ------- ------------- ---------------- --------- ------------------ ------------------------------ ------------------------------ ----------------- ----------------- -------------- ------------------- ----------------- ----------- ------------ -------- ------------------ -------------------------------- ----------------- -------------- ----------------- ------------------- ------------------- --------------- ------------ -------------- ------------------------------
GPA0ET03        DBPET_01 SYSDEFAULTMAINTENANCECLASS     -                                           2        0 2018-10-31-18.30.11.908577 2018-10-31-18.30.11.908577 Y              -32768                         -1                    -                              -                              N                 N                 N              C                   N                        1000 H                  -1                    NN                               N                           1000 S                                   0                     Y                          1 N              -
GPA0ET03        DBPET_01 SYSDEFAULTMANAGEDSUBCLASS      SYSDEFAULTUSERCLASS                         4        3 2018-10-31-18.30.11.939591 2018-10-31-18.30.11.939591 Y              -32768                         -2                    -                              -                              N                 N                 N              C                   N                        1000 H                  -1                    NN                               N                           1000 S                                   0 F                   D                          - N              -
GPA0ET03        DBPET_01 SYSDEFAULTSUBCLASS             SYSDEFAULTSYSTEMCLASS                      11        1 2018-10-31-18.30.11.908607 2018-10-31-18.30.11.908607 Y              -32768                         -2                    -                              -                              N                 N                 N              C                   N                        1000 H                  -1                    NN                               N                           1000 S                                   0 F                   D                          - N              -
GPA0ET03        DBPET_01 SYSDEFAULTSUBCLASS             SYSDEFAULTMAINTENANCECLASS                 12        2 2018-10-31-18.30.11.908661 2018-10-31-18.30.11.908661 Y              -32768                         -2                    -                              -                              N                 N                 N              C                   N                        1000 H                  -1                    NN                               N                           1000 S                                   0 F                   D                          - N              -
GPA0ET03        DBPET_01 SYSDEFAULTSUBCLASS             SYSDEFAULTUSERCLASS                        13        3 2018-10-31-18.30.11.908717 2018-10-31-18.30.11.908717 Y              -32768                         -2                    -                              -                              N                 N                 N              C                   N                        1000 H                  -1                    NN                               N                           1000 S                                   0 F                   D                          - N              -
GPA0ET03        DBPET_01 SYSDEFAULTSYSTEMCLASS          -                                           1        0 2018-10-31-18.30.11.900822 2018-10-31-18.30.11.900822 Y              -32768                         -1                    -                              -                              N                 N                 N              C                   N                        1000 H                  -1                    NN                               N                           1000 S                                   0                     Y                          1 N              -
GPA0ET03        DBPET_01 SYSDEFAULTUSERCLASS            -                                           3        0 2018-10-31-18.30.11.908592 2018-10-31-18.30.11.908592 Y              -32768                         -1                    -                              -                              N                 N                 N              C                   N                        1000 H                  -1                    NN                               N                           1000 S                                   0                     Y                          1 N              -
*/

-------------------------------------------------------
-- #19_13 SYSCAT.THRESHOLDS Each row represents a threshold
-------------------------------------------------------
/*
THRESHOLDNAME	VARCHAR (128)	 	Name of the threshold.
THRESHOLDID	INTEGER	 	Identifier for the threshold.
ORIGIN	CHAR (1)	 	Origin of the threshold.
	U = Threshold was created by a user
	W = Threshold was created through a work action set
THRESHOLDCLASS	CHAR (1)	 	Classification of the threshold.
	A = Aggregate threshold
	C = Activity threshold
THRESHOLDPREDICATE	VARCHAR (15)	 	Type of the threshold. Possible values are:
	AGGTEMPSPACE
	CONCDBC
	CONCWCN
	CONCWOC
	CONNIDLETIME
	CPUTIME
	CPUTIMEINSC
	DATATAGINSC
	DATATAGNOTINSC
	DBCONN
	ESTSQLCOST
	ROWSREAD
	ROWSREADINSC
	ROWSRET
	RUNTIME
	RUNTIMEINALLSC
	SCCONN
	SORTSHRHEAPUTIL
	TEMPSPACE
	TOTALTIME
	UOWTOTALTIME
THRESHOLDPREDICATEID	SMALLINT	 	Identifier for the threshold predicate.
DOMAIN	CHAR (2)	 	Domain of the threshold.
	DB = Database
	SB = Service subclass
	SP = Service superclass
	WA = Work action set
	WD = Workload definition
	SQ = SQL statement
DOMAINID	INTEGER	 	Identifier for the object with which the threshold is associated. This can be a service class, work action, workload unique ID, or SQL statement. If this is a database threshold, this value is 0.
ENFORCEMENT	CHAR (1)	 	Scope of enforcement for the threshold.
	D = Database
	P = Member
	W = Workload occurrence
QUEUING	CHAR (1)	 	
	N = The threshold is not queueing
	Y = The threshold is queueing
MAXVALUE	BIGINT	 	Upper bound specified by the threshold. If THRESHOLDPREDICATE is 'DATATAGINSC' or 'DATATAGNOTINSC', this value encodes one or more data tags.
DATATAGLIST	VARCHAR (256)	Y	If THRESHOLDPREDICATE is 'DATATAGINSC' or 'DATATAGNOTINSC', this value represents one or more data tags as a comma separated list. Otherwise, the null value.
QUEUESIZE	INTEGER	 	If QUEUEING is 'Y', the size of the queue. -1 otherwise.
OVERFLOWPERCENT	SMALLINT	 	Reserved for future use.
COLLECTACTDATA	CHAR (1)	 	Specifies what activity data should be collected by the applicable event monitor.
	D = Activity data with details
	N = None
	S = Activity data with details and section environment
	V = Activity data with details and values
	W = Activity data without details
	X = Activity data with details, section environment, and values
COLLECTACTPARTITION	CHAR (1)	 	Specifies where activity data is collected.
	C = Coordinator member of the activity
	D = All members
EXECUTION	CHAR (1)	 	Indicates the execution action taken after a threshold has been exceeded.
	C = Execution continues
	F = Application is forced off the system
	R = Execution is remapped to a different service subclass
	S = Execution stops
REMAPSCID	SMALLINT	 	Target service subclass ID of the REMAP ACTIVITY action.
VIOLATIONRECORDLOGGED	CHAR (1)	 	Indicates whether a record is written to the event monitor upon threshold violation.
	N = No
	Y = Yes
CHECKINTERVAL	INTEGER	 	The interval, in seconds, in which the threshold condition is checked if THRESHOLDPREDICATE is:
	'CPUTIME'
	'CPUTIMEINSC'
	'ROWSREAD'
	'ROWSREADINSC'
	Otherwise, -1.
ENABLED	CHAR (1)	 	
	N = This threshold is disabled.
	Y = This threshold is enabled.
CREATE_TIME	TIMESTAMP	 	Time at which the threshold was created.
ALTER_TIME	TIMESTAMP	 	Time at which the threshold was last altered.
REMARKS	VARCHAR (254)	Y	User-provided comments, or the null value.
*/

-------------------------------------------------------
SELECT 
 T.THRESHOLDNAME 
,T.THRESHOLDID 
,T.ORIGIN 
,T.THRESHOLDCLASS 
,T.THRESHOLDPREDICATE 
,T.THRESHOLDPREDICATEID 
,T.DOMAIN 
,T.DOMAINID 
,T.ENFORCEMENT 
,T.QUEUING 
,T.MAXVALUE 
,T.DATATAGLIST 
,T.QUEUESIZE 
,T.OVERFLOWPERCENT 
,T.COLLECTACTDATA 
,T.COLLECTACTPARTITION 
,T.EXECUTION 
,T.REMAPSCID 
,T.VIOLATIONRECORDLOGGED 
,T.CHECKINTERVAL 
,T.ENABLED 
,T.CREATE_TIME 
,T.ALTER_TIME 
,T.REMARKS 
FROM syscat.thresholds T
ORDER BY THRESHOLDNAME
FOR READ ONLY WITH UR;

 /*
DANONE
 THRESHOLDNAME        THRESHOLDID ORIGIN THRESHOLDCLASS THRESHOLDPREDICATE THRESHOLDPREDICATEID DOMAIN DOMAINID ENFORCEMENT QUEUING MAXVALUE  DATATAGLIST QUEUESIZE OVERFLOWPERCENT COLLECTACTDATA COLLECTACTPARTITION EXECUTION REMAPSCID VIOLATIONRECORDLOGGED CHECKINTERVAL ENABLED CREATE_TIME                ALTER_TIME                 REMARKS
 -------------------- ----------- ------ -------------- ------------------ -------------------- ------ -------- ----------- ------- --------- ----------- --------- --------------- -------------- ------------------- --------- --------- --------------------- ------------- ------- -------------------------- -------------------------- -------
 MXSLT_CPUTIME                  1 U      C              CPUTIME                             120 DB           10 P           N            1800 NULL                0               0 V              C                   C                 0 Y                               600 Y       2014-10-14 12:25:57.987806 2014-10-14 12:25:57.987806 NULL
 BIG_TEMP                       2 U      C              TEMPSPACE                            10 WD            1 P           N       157286400 NULL                0               0 N              C                   S                 0 Y                                -1 Y       2016-08-10 10:47:31.873766 2017-09-21 14:29:41.034802 NULL
 BIG_TEMP_ADM                   3 U      C              TEMPSPACE                            10 WD            2 P           N       104857600 NULL                0               0 N              C                   S                 0 Y                                -1 Y       2016-08-10 10:48:53.44824  2016-08-10 10:48:53.44824  NULL
 SYSDEFAULTCONCURRENT  2147483647 U      A              CONCDBC                              90 SB            4 D           Y              11 NULL               -1              -1 N              C                   S                 0 Y                                 0 N       2015-05-12 10:51:28.169916 2015-05-12 10:51:28.169916 NULL

STET 2022 fx1frcore1
 THRESHOLDNAME        THRESHOLDID ORIGIN THRESHOLDCLASS THRESHOLDPREDICATE THRESHOLDPREDICATEID DOMAIN DOMAINID ENFORCEMENT QUEUING MAXVALUE DATATAGLIST QUEUESIZE OVERFLOWPERCENT COLLECTACTDATA COLLECTACTPARTITION EXECUTION REMAPSCID VIOLATIONRECORDLOGGED CHECKINTERVAL ENABLED CREATE_TIME                ALTER_TIME                 REMARKS
 -------------------- ----------- ------ -------------- ------------------ -------------------- ------ -------- ----------- ------- -------- ----------- --------- --------------- -------------- ------------------- --------- --------- --------------------- ------------- ------- -------------------------- -------------------------- -------
 BIG_TEMP                       9 U      C              TEMPSPACE                            10 DB           10 P           N        1048576 NULL                0               0 V              C                   C                 0 Y                                -1 Y       2021-10-20 15:22:28.316117 2021-10-20 15:22:28.316117 NULL
 HIGH_CPU                      11 U      C              CPUTIME                             120 DB           10 P           N             30 NULL                0               0 V              C                   C                 0 Y                                60 Y       2021-10-20 15:22:28.709832 2021-10-20 15:22:28.709832 NULL
 LONG_ACTIVITY                 10 U      C              TOTALTIME                            30 SP            3 D           N             60 NULL                0               0 V              C                   C                 0 Y                                -1 Y       2021-10-20 15:22:28.440794 2021-10-20 15:22:28.440794 NULL
 SYSDEFAULTCONCURRENT  2147483647 U      A              CONCDBC                              90 SB            4 D           Y             12 NULL               -1              -1 N              C                   S                 0 Y                                 0 N       2021-08-03 11:38:54.576789 2021-08-03 11:39:16.274721 NULL
*/
 
 -------------------------------------------------------
-- #19_13_10 SYSCAT.THRESHOLDS Each row represents a threshold / main columns
-------------------------------------------------------
 SELECT 
 T.THRESHOLDNAME 
,T.ORIGIN 
,T.THRESHOLDCLASS 
,T.THRESHOLDPREDICATE 
,T.ENABLED 
,T.CREATE_TIME 
,T.REMARKS 
FROM syscat.thresholds T
ORDER BY THRESHOLDNAME
FOR READ ONLY WITH UR;
 
 /*
 THRESHOLDNAME        ORIGIN THRESHOLDCLASS THRESHOLDPREDICATE ENABLED CREATE_TIME                REMARKS
 -------------------- ------ -------------- ------------------ ------- -------------------------- ------------------------------------------------------------------------------
 BIG_TEMP             U      C              TEMPSPACE          Y       2023-04-05 10:51:24.394272 TO CAPTURE TRANSACTIONS USING TEMP SPACE (PDA 2020-07-02)
 BIG_TEMP_AGG         U      A              AGGTEMPSPACE       Y       2023-04-05 10:51:24.409941 TO CAPTURE WHEN MANY SMALL TRANSACTIONS USE LOT OF TEMP SPACE (PDA 2020-07-02)
 CONNECTION_IDLE      U      C              CONNIDLETIME       Y       2023-04-05 10:51:24.4596   TO CAPTURE IDLE CONNECTIONS
 HIGH_CPU             U      C              CPUTIME            Y       2023-04-05 10:51:24.441379 TO CAPTURE HIGH CPU
 LONG_ACTIVITY        U      C              TOTALTIME          Y       2023-04-05 10:51:24.42735  TO CAPTURE LONG ACTIVITY
 SYSDEFAULTCONCURRENT U      A              CONCDBC            N       2023-02-14 12:05:43.021711 NULL
 */
 
 SELECT 
 char(THRESHOLDNAME,25) THRESHOLDNAME
,ORIGIN 
,THRESHOLDCLASS 
,THRESHOLDPREDICATE 
,ENABLED 
,char(date(CREATE_TIME),iso) CREATE_DATE
,char(REMARKS,35) REMARKS
FROM SYSCAT.THRESHOLDS
ORDER BY THRESHOLDNAME
FOR READ ONLY WITH UR;
 
 /*
THRESHOLDNAME             ORIGIN THRESHOLDCLASS THRESHOLDPREDICATE ENABLED CREATE_DATE REMARKS
------------------------- ------ -------------- ------------------ ------- ----------- -----------------------------------
ACTIVITYTOTALRUNTIME      U      C              RUNTIME            Y       2026-02-04  Capture long running activities
SQL211117122507990        W      C              TEMPSPACE          Y       2021-11-17  -
SQL211117122508060        W      C              CPUTIME            Y       2021-11-17  -
SQL211117122508070        W      C              SORTSHRHEAPUTIL    Y       2021-11-17  -
SQL211117122508080        W      C              RUNTIME            Y       2021-11-17  -
SQL211117122508210        W      C              TEMPSPACE          Y       2021-11-17  -
SQL211117122508220        W      C              CPUTIME            Y       2021-11-17  -
SQL211117122508230        W      C              SORTSHRHEAPUTIL    Y       2021-11-17  -
 
 */ 
 
-------------------------------------------------------
-- #19_13_12 SYSCAT.THRESHOLDS Each row represents a threshold  (with server, instance, DB)
-- cf rq_WLM_threshold.sql
-- 2020-09-11
-------------------------------------------------------
--@"HOST_NAME";"INST_NAME";"DB";"THRESHOLDNAME";"THRESHOLDID";"ORIGIN";"THRESHOLDCLASS";"THRESHOLDPREDICATE";"THRESHOLDPREDICATEID";"DOMAIN";"DOMAINID";"ENFORCEMENT";"QUEUING";"MAXVALUE";"DATATAGLIST";"QUEUESIZE";"OVERFLOWPERCENT";"COLLECTACTDATA";"COLLECTACTPARTITION";"EXECUTION";"REMAPSCID"
SELECT 
 SE.HOST_NAME
,I.INST_NAME
,current SERVER as DB
,T.THRESHOLDNAME
,T.THRESHOLDID 
,T.ORIGIN 
,T.THRESHOLDCLASS 
,T.THRESHOLDPREDICATE 
,T.THRESHOLDPREDICATEID 
,T.DOMAIN 
,T.DOMAINID 
,T.ENFORCEMENT 
,T.QUEUING 
,T.MAXVALUE 
,T.DATATAGLIST 
,T.QUEUESIZE 
,T.OVERFLOWPERCENT 
,T.COLLECTACTDATA 
,T.COLLECTACTPARTITION 
,T.EXECUTION 
,T.REMAPSCID 
FROM SYSCAT.THRESHOLDS T
,TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
,SYSIBMADM.ENV_INST_INFO I
ORDER BY THRESHOLDNAME
FOR READ ONLY WITH UR;

/*
 HOST_NAME  INST_NAME DB       THRESHOLDNAME        THRESHOLDID ORIGIN THRESHOLDCLASS THRESHOLDPREDICATE THRESHOLDPREDICATEID DOMAIN DOMAINID ENFORCEMENT QUEUING MAXVALUE DATATAGLIST QUEUESIZE OVERFLOWPERCENT COLLECTACTDATA COLLECTACTPARTITION EXECUTION REMAPSCID
 ---------- --------- -------- -------------------- ----------- ------ -------------- ------------------ -------------------- ------ -------- ----------- ------- -------- ----------- --------- --------------- -------------- ------------------- --------- ---------
 fx1frcore2 db2frapc  DBFSILO1 BIG_TEMP                       9 U      C              TEMPSPACE                            10 DB           10 P           N        1048576 NULL                0               0 V              C                   C                 0
 fx1frcore2 db2frapc  DBFSILO1 HIGH_CPU                      11 U      C              CPUTIME                             120 DB           10 P           N             30 NULL                0               0 V              C                   C                 0
 fx1frcore2 db2frapc  DBFSILO1 LONG_ACTIVITY                 10 U      C              TOTALTIME                            30 SP            3 D           N             60 NULL                0               0 V              C                   C                 0
 fx1frcore2 db2frapc  DBFSILO1 SYSDEFAULTCONCURRENT  2147483647 U      A              CONCDBC                              90 SB            4 D           Y             12 NULL               -1              -1 N              C                   S                 0
*/

-----------------------------------------------------------------------
-- #19_13_20 SYSCAT.THRESHOLDS LOJ SYSCAT.WORKACTIONSETS
-----------------------------------------------------------------------
SELECT 
 char(SE.HOST_NAME,15) as HOSTNAME
,char(current server,10) AS DB
,char(T.THRESHOLDNAME,30) THRESHOLDNAME 
,T.THRESHOLDID 
,T.ORIGIN --	U = Threshold was created by a user W = Threshold was created through a work action set
,T.THRESHOLDCLASS -- A = Aggregate threshold C = Activity threshold
,T.THRESHOLDPREDICATE 
,T.DOMAIN -- DB = Database 	SB = Service subclass 	SP = Service superclass 	WA = Work action set 	WD = Workload definition 	SQ = SQL statement
,T.DOMAINID 
,char(WAS.WORKCLASSSETNAME,20) WORKCLASSSETNAME
,char(WAS.ACTIONSETNAME,20) ACTIONSETNAME
,T.ENFORCEMENT 	-- D = Database P = Member	W = Workload occurrence
,T.QUEUING 
,T.MAXVALUE 
,char(T.DATATAGLIST,20) DATATAGLIST
,T.QUEUESIZE 
,T.OVERFLOWPERCENT 
,T.COLLECTACTDATA 
,T.COLLECTACTPARTITION 
,T.EXECUTION 
,T.REMAPSCID 
,T.VIOLATIONRECORDLOGGED 
,T.CHECKINTERVAL 
,T.ENABLED 
,T.CREATE_TIME 
,T.ALTER_TIME 
,char(T.REMARKS,30) REMARKS
FROM SYSCAT.THRESHOLDS T
LEFT OUTER JOIN SYSCAT.WORKACTIONSETS WAS ON (T.DOMAIN ='WA' and T.DOMAINID = WAS.ACTIONSETID)
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
WHERE 1=1
--AND T.DOMAIN <> 'WA'
--AND T.ORIGIN = 'U'  --U = Threshold was created by a user W = Threshold was created through a work action set
ORDER BY THRESHOLDNAME, THRESHOLDCLASS, THRESHOLDPREDICATE
FOR READ ONLY WITH UR
;

/*
HOSTNAME        DB         THRESHOLDNAME                  THRESHOLDID ORIGIN THRESHOLDCLASS THRESHOLDPREDICATE DOMAIN DOMAINID    WORKCLASSSETNAME     ACTIONSETNAME        ENFORCEMENT QUEUING MAXVALUE             DATATAGLIST          QUEUESIZE   OVERFLOWPERCENT COLLECTACTDATA COLLECTACTPARTITION EXECUTION REMAPSCID VIOLATIONRECORDLOGGED CHECKINTERVAL ENABLED CREATE_TIME                ALTER_TIME                 REMARKS
--------------- ---------- ------------------------------ ----------- ------ -------------- ------------------ ------ ----------- -------------------- -------------------- ----------- ------- -------------------- -------------------- ----------- --------------- -------------- ------------------- --------- --------- --------------------- ------------- ------- -------------------------- -------------------------- ------------------------------
GQA0ET03        DBQET_01   SQL220325141501070                       1 W      C              TEMPSPACE          WA               1 WCS_ETL_IF1          WLAS_ETL_IF1         P           N                   78643200 -                              0               0 D              D                   S                 0 Y                                -1 Y       2022-03-25-14.15.01.078919 2022-05-11-16.08.45.345396 -
GQA0ET03        DBQET_01   SQL220325141501080                       2 W      C              SORTSHRHEAPUTIL    WA               2 WCS_ETL_IF2          WLAS_ETL_IF2         P           N                         10 -                              0               0 D              C                   C                 0 Y                                -1 Y       2022-03-25-14.15.01.080648 2022-03-25-14.15.01.080648 -
GQA0ET03        DBQET_01   SQL220325141501090                       3 W      C              RUNTIME            WA               3 WCS_ETL_IF3          WLAS_ETL_IF3         D           N                        300 -                              0               0 D              C                   S                 0 Y                                -1 Y       2022-03-25-14.15.01.090075 2022-03-25-14.15.01.090075 -
GQA0ET03        DBQET_01   SQL220325141501130                       4 W      C              TEMPSPACE          WA               4 WCS_ETL_IF4          WLAS_ETL_IF4         P           N                   78643200 -                              0               0 D              D                   S                 0 Y                                -1 Y       2022-03-25-14.15.01.132194 2022-05-11-16.08.45.359296 -
GQA0ET03        DBQET_01   SQL220325141501140                       5 W      C              SORTSHRHEAPUTIL    WA               5 WCS_ETL_IF5          WLAS_ETL_IF5         P           N                         10 -                              0               0 D              C                   C                 0 Y                                -1 Y       2022-03-25-14.15.01.140218 2022-03-25-14.15.01.140218 -
GQA0ET03        DBQET_01   SQL220325141501150                       6 W      C              RUNTIME            WA               6 WCS_ETL_IF6          WLAS_ETL_IF6         D           N                        300 -                              0               0 D              C                   S                 0 Y                                -1 Y       2022-03-25-14.15.01.150151 2022-03-25-14.15.01.150151 -
GQA0ET03        DBQET_01   SQL220325141501200                       7 W      C              TEMPSPACE          WA               7 WCS_ETL_IF7          WLAS_ETL_IF7         P           N                   78643200 -                              0               0 D              D                   S                 0 Y                                -1 Y       2022-03-25-14.15.01.207687 2022-05-11-16.08.45.352239 -
GQA0ET03        DBQET_01   SQL220325141501210                       8 W      C              SORTSHRHEAPUTIL    WA               8 WCS_ETL_IF8          WLAS_ETL_IF8         P           N                         10 -                              0               0 D              C                   C                 0 Y                                -1 Y       2022-03-25-14.15.01.217211 2022-03-25-14.15.01.217211 -
GQA0ET03        DBQET_01   SQL220325141501220                       9 W      C              RUNTIME            WA               9 WCS_ETL_IF9          WLAS_ETL_IF9         D           N                        300 -                              0               0 D              C                   S                 0 Y                                -1 Y       2022-03-25-14.15.01.220282 2022-03-25-14.15.01.220282 -
GQA0ET03        DBQET_01   SQL220325141501260                      10 W      C              TEMPSPACE          WA              10 WCS_ETL_IFB          WLAS_ETL_IFB         P           N                   78643200 -                              0               0 D              D                   S                 0 Y                                -1 Y       2022-03-25-14.15.01.260192 2022-05-11-16.08.45.315088 -
GQA0ET03        DBQET_01   SQL220325141501270                      11 W      C              SORTSHRHEAPUTIL    WA              11 WCS_ETL_IFE          WLAS_ETL_IFE         P           N                         10 -                              0               0 D              C                   C                 0 Y                                -1 Y       2022-03-25-14.15.01.270259 2022-03-25-14.15.01.270259 -
GQA0ET03        DBQET_01   SQL220325141501280                      12 W      C              RUNTIME            WA              12 WCS_ETL_IFF          WLAS_ETL_IFF         D           N                        300 -                              0               0 D              C                   S                 0 Y                                -1 Y       2022-03-25-14.15.01.280291 2022-03-25-14.15.01.280291 -
GQA0ET03        DBQET_01   SQL260128143433780                     171 W      C              CPUTIME            WA             171 -                    -                    P           N                        600 -                              0               0 D              D                   C                 0 Y                                60 Y       2026-01-28-14.34.33.782497 2026-01-28-14.34.33.782497 -
GQA0ET03        DBQET_01   SYSDEFAULTCONCURRENT            2147483647 U      A              CONCDBC            SB               4 -                    -                    D           Y                         11 -                             -1              -1 N              C                   S                 0 Y                                 0 N       2018-10-31-18.23.07.514931 2018-10-31-18.23.49.662685 -

*/


-----------------------
-- #19_13_50 ALTER THRESHOLDS 
-----------------------
/*
ALTER THRESHOLD "BIG_TEMP" DISABLE;
ALTER THRESHOLD "BIG_TEMP" ENABLE;

ALTER THRESHOLD "BIG_TEMP" 
WHEN SQLTEMPSPACE > 500 G
STOP EXECUTION;
*/

-----------------------------------------------------------------------
-- #19_14 SYSCAT.WORKCLASSSETS Each row represents a work class set
-----------------------------------------------------------------------
-- WORKCLASSSETNAME 	Name of the work class set.
-- WORKCLASSSETID		Identifier for the work class set.
-- CREATE_TIME	 	    Time at which the work class set was created.
-- ALTER_TIME		 	Time at which the work class set was last altered.
-- REMARKS	        	User-provided comments, or the null value.
-----------------------------------------------------------------------
select
 char(SE.HOST_NAME,15) as HOSTNAME
,char(current server,10) AS DB
,char(WORKCLASSSETNAME,20) WORKCLASSSETNAME 
,WORKCLASSSETID	
,char(date(CREATE_TIME),ISO) CREATE_DATE 	
,char(date(ALTER_TIME),ISO) ALTER_DATE 		
,char(REMARKS,30) REMARKS	        
FROM SYSCAT.WORKCLASSSETS
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
where 1=1
and WORKCLASSSETNAME like '%IFA%'
order by WORKCLASSSETID
FOR FETCH ONLY WITH UR
;

/*
HOSTNAME        DB         WORKCLASSSETNAME     WORKCLASSSETID CREATE_DATE ALTER_DATE REMARKS
--------------- ---------- -------------------- -------------- ----------- ---------- ------------------------------
GPA0ET03        DBPET_01   WCS_IF1                           1 2021-11-17  2021-11-17 -
GPA0ET03        DBPET_01   WCS_ELT_IF1                      20 2021-11-17  2021-11-17 -
GPA0ET03        DBPET_01   WCS_ETL_IF1                      21 2021-11-17  2021-11-17 -

HOSTNAME        DB         WORKCLASSSETNAME     WORKCLASSSETID CREATE_DATE ALTER_DATE REMARKS
--------------- ---------- -------------------- -------------- ----------- ---------- ------------------------------
GQA0ET03        DBQET_01   WCS_ETL_IFB                      10 2022-03-25  2022-03-25 -
GQA0ET03        DBQET_01   WCS_NOS_IFB                      29 2022-03-25  2022-03-25 -


*/

-----------------------------------------------------------------------
-- #19_15 SYSCAT.WORKCLASSES Each row represents a work class defined for a work class set.
-----------------------------------------------------------------------
-- WORKCLASSNAME	 	Name of the work class.
-- WORKCLASSSETNAME   	Name of the work class set.
-- WORKCLASSID	 	    Identifier for the work class.                    
-- WORKCLASSSETID	    Identifier for the work class set to which this work class belongs. This column refers to the WORKCLASSSETID column in the SYSCAT.WORKCLASSSETS view.
-- CREATE_TIME	    	Time at which the work class was created.
-- ALTER_TIME	 	    Time at which the work class was last altered.
-- EVALUATIONORDER	    Uniquely identifies the evaluation order used for choosing a work class within a work class set.
-----------------------------------------------------------------------
select
 char(SE.HOST_NAME,15) as HOSTNAME
,char(current server,10) AS DB
,char(WORKCLASSNAME,20) WORKCLASSNAME 	 
,char(WORKCLASSSETNAME,20) WORKCLASSSETNAME  
,WORKCLASSID	 	 
,WORKCLASSSETID	 
,char(date(CREATE_TIME),ISO) CREATE_DATE 	
,char(date(ALTER_TIME),ISO) ALTER_DATE 	 
,EVALUATIONORDER	   
FROM SYSCAT.WORKCLASSES
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
where 1=1
and WORKCLASSSETNAME like '%IF1%'
order by WORKCLASSSETID, WORKCLASSID
FOR FETCH ONLY WITH UR
;

/*
HOSTNAME        DB         WORKCLASSNAME        WORKCLASSSETNAME     WORKCLASSID WORKCLASSSETID CREATE_DATE ALTER_DATE EVALUATIONORDER
--------------- ---------- -------------------- -------------------- ----------- -------------- ----------- ---------- ---------------
GPA0ET03        DBPET_01   WC_IF1               WCS_IF1                        1              1 2021-11-17  2021-11-17               1
GPA0ET03        DBPET_01   WC_ETL_IF1           WCS_ELT_IF1                   20             20 2021-11-17  2021-11-17               1
GPA0ET03        DBPET_01   WC_ETL_IF1           WCS_ETL_IF1                   21             21 2021-11-17  2021-11-17               1
*/

-----------------------------------------------------------------------
-- #19_16 SYSCAT.WORKCLASSATTRIBUTES Each row represents an attribute in the definition of a work class.
-----------------------------------------------------------------------
-- WORKCLASSNAME		Name of the work class.
-- WORKCLASSSETNAME		Name of the work class set.
-- WORKCLASSID	 	    Identifier for the work class.
-- WORKCLASSSETID		Identifier for the work class set.
-- VALUE1	The meaning of this value depends on the value in the TYPE column:
--     TYPE		 	The type of work class attribute
--       WORK TYPE
--       TIMERONCOST
--       CARDINALITY
--       DATA TAG
--       ROUTINE SCHEMA
--       RUNTIME
--     TYPE='WORK TYPE'
--     A number that indicates the type of database activity:
--     1 = ALL
--     2 = READ
--     3 = WRITE
--     4 = CALL
--     5 = DML
--     6 = DDL
--     7 = LOAD
--     TYPE='TIMERONCOST'
--     The low value in the range.
--     TYPE='CARDINALITY'
--     The low value in the range.
--     TYPE='DATA TAG'
--     The tag that the estimated data tag list must contain.
--     TYPE='ROUTINE SCHEMA'
--     The null value.
-- 	
-- VALUE2	The meaning of this value depends on the value in the TYPE column:
--    TYPE='WORK TYPE'
--    The null value.
--    TYPE='TIMERONCOST'
--    The high value in the range. The value -1 indicates that there is no upper bound.
--    TYPE='CARDINALITY'
--    The high value in the range. The value -1 indicates that there is no upper bound.
--    TYPE='DATA TAG'
--    The null value.
--    TYPE='ROUTINE SCHEMA'
--    The null value.
-- VALUE3	The meaning of this value depends on the value in the TYPE column. 
--    If TYPE='ROUTINE SCHEMA', it specifies the schema name of the procedures that are called by the CALL statement. Otherwise, it is the null value.
-----------------------------------------------------------------------
select
 char(SE.HOST_NAME,15) as HOSTNAME
,char(current server,10) AS DB
,char(WORKCLASSNAME,20) WORKCLASSNAME 	 
,char(WORKCLASSSETNAME,20) WORKCLASSSETNAME  
,WORKCLASSID	 	 
,WORKCLASSSETID	 
,VALUE1
,VALUE2
,char(VALUE3,3) VALUE3	   
FROM SYSCAT.WORKCLASSATTRIBUTES
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
where 1=1
and WORKCLASSSETNAME like '%IF1%'
order by WORKCLASSSETID, WORKCLASSID
FOR FETCH ONLY WITH UR
;

/*
HOSTNAME        DB         WORKCLASSNAME        WORKCLASSSETNAME     WORKCLASSID WORKCLASSSETID VALUE1                   VALUE2                   VALUE3
--------------- ---------- -------------------- -------------------- ----------- -------------- ------------------------ ------------------------ ------
GPA0ET03        DBPET_01   WC_IF1               WCS_IF1                        1              1   +1.00000000000000E+000                        - -  
GPA0ET03        DBPET_01   WC_ETL_IF1           WCS_ELT_IF1                   20             20   +1.00000000000000E+000                        - -  
GPA0ET03        DBPET_01   WC_ETL_IF1           WCS_ETL_IF1                   21             21   +1.00000000000000E+000                        - -  
*/


-----------------------------------------------------------------------
-- #19_17 SYSCAT.WORKACTIONSETS Each row represents a work action set
-----------------------------------------------------------------------
-- ACTIONSETNAME	VARCHAR (128)	 	Name of the work action set.
-- ACTIONSETID	INTEGER	 	Identifier for the work action set.
-- WORKCLASSSETNAME	VARCHAR (128)	Y	Name of the work class set.
-- WORKCLASSSETID	INTEGER	 	The identifier of the work class set that is to be mapped to the object specified by the OBJECTID. This column refers to WORKCLASSSETID in the SYSCAT.WORKCLASSSETS view.
-- CREATE_TIME	TIMESTAMP	 	Time at which the work action set was created.
-- ALTER_TIME	TIMESTAMP	 	Time at which the work action set was last altered.
-- ENABLED	CHAR (1)	 	
--   N = This work action set is disabled.
--   Y = This work action set is enabled.
-- OBJECTTYPE	CHAR (1)	 	
--   b = Service superclass
--   w = Workload
--   Blank = Database
-- OBJECTNAME	VARCHAR (128)	Y	Name of the service class or workload.
-- OBJECTID	INTEGER	 	The identifier of the object to which the work class set (specified by the WORKCLASSSETID) is mapped. 
--   If the OBJECTTYPE is 'b', the OBJECTID is the ID of the service superclass. 
--   If the OBJECTTYPE is 'w', the OBJECTID is the ID of the workload. 
--   If the OBJECTTYPE is blank, the OBJECTID is -1.
-- REMARKS	VARCHAR (254)	Y	User-provided comments, or the null value.
-----------------------------------------------------------------------
select
 char(SE.HOST_NAME,15) as HOSTNAME
,char(current server,10) AS DB
,char(ACTIONSETNAME,20) ACTIONSETNAME 	
,ACTIONSETID	
,char(WORKCLASSSETNAME,20) WORKCLASSSETNAME	
,WORKCLASSSETID	
,char(date(CREATE_TIME),ISO) CREATE_DATE 	
,char(date(ALTER_TIME),ISO) ALTER_DATE 	
,ENABLED	
,OBJECTTYPE	
,char(OBJECTNAME,30) OBJECTNAME	
,OBJECTID	
,char(REMARKS,50) REMARKS
FROM SYSCAT.WORKACTIONSETS
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
where 1=1
and WORKCLASSSETNAME like '%IF1%'
order by WORKCLASSSETID, ACTIONSETID
FOR FETCH ONLY WITH UR
;

/*
HOSTNAME        DB         ACTIONSETNAME        ACTIONSETID WORKCLASSSETNAME     WORKCLASSSETID CREATE_DATE ALTER_DATE ENABLED OBJECTTYPE OBJECTNAME                     OBJECTID    REMARKS
--------------- ---------- -------------------- ----------- -------------------- -------------- ----------- ---------- ------- ---------- ------------------------------ ----------- --------------------------------------------------
GPA0ET03        DBPET_01   WLAS_IF1                       1 WCS_IF1                           1 2021-11-17  2022-05-11 Y       w          WL_IF1                                   3 -
GPA0ET03        DBPET_01   WLAS_ETL_IF1                  20 WCS_ETL_IF1                      21 2021-11-17  2022-05-24 Y       w          WL_ETL_IF1                              22 -
*/

-----------------------------------------------------------------------
-- #19_17_50 SYSCAT.WORKACTIONSETS ALTER work action set
-----------------------------------------------------------------------
/*

db2 "
ALTER WORK ACTION SET WLAS_NOS_IF1
ADD
WORK ACTION WA_IF1_CPU ON WORK CLASS WC_NOS_IF1
WHEN CPUTIME > 600 SECONDS CHECKING EVERY 60 SECONDS
COLLECT ACTIVITY DATA 
ON ALL DATABASE PARTITIONS 
WITH DETAILS
CONTINUE"

db2 "
ALTER WORK ACTION SET WLAS_NOS_IF1
drop
WORK ACTION WA_IF1_CPU "

-----------------------------------------------
add CPU work action to existing work action set
-----------------------------------------------
db2 -txf alter_work_action_set_cpu_gen.sql | tee alter_work_action_set_cpu_do.sql
db2 -tvf alter_work_action_set_cpu_do.sql | tee alter_work_action_set_cpu_do.log

alter_work_action_set_cpu_gen.sql
select
'ALTER WORK ACTION SET ' || trim(ACTIONSETNAME) ||
' ADD WORK ACTION WA_' || substr(ACTIONSETNAME, length(ACTIONSETNAME) -2, 3) || '_CPU' ||
' ON WORK CLASS ' || replace(ACTIONSETNAME,'WLAS_','WC_') ||
' WHEN CPUTIME > 600 SECONDS CHECKING EVERY 60 SECONDS COLLECT ACTIVITY DATA ON ALL DATABASE PARTITIONS WITH DETAILS CONTINUE;' as CMD
FROM SYSCAT.WORKACTIONSETS
where 1=1
and WORKCLASSSETNAME like '%IF%'
order by ACTIONSETNAME
FOR FETCH ONLY WITH UR;

ALTER WORK ACTION SET WLAS_NOS_IFX ADD WORK ACTION WA_IFX_CPU ON WORK CLASS WC_NOS_IFX WHEN CPUTIME > 600 SECONDS CHECKING EVERY 60 SECONDS COLLECT ACTIVITY DATA ON ALL DATABASE PARTITIONS WITH DETAILS CONTINUE

*/


-----------------------------------------------------------------------
-- #19_18 SYSCAT.WORKACTION Each row represents a work action that is defined for a work action set.
-----------------------------------------------------------------------
-- ACTIONNAME	VARCHAR (128)	 	Name of the work action.
-- ACTIONID	INTEGER	 	Identifier for the work action.
-- ACTIONSETNAME	VARCHAR (128)	Y	Name of the work action set.
-- ACTIONSETID	INTEGER	 	Identifier of the work action set to which this work action belongs. This column refers to the ACTIONSETID column in the SYSCAT.WORKACTIONSETS view.
-- WORKCLASSNAME	VARCHAR (128)	Y	Name of the work class.
-- WORKCLASSID	INTEGER	 	Identifier of the work class. This column refers to the WORKCLASSID column in the SYSCAT.WORKCLASSES view.
-- CREATE_TIME	TIMESTAMP	 	Time at which the work action was created.
-- ALTER_TIME	TIMESTAMP	 	Time at which the work action was last altered.
-- ENABLED	CHAR (1)	 	
--   N = This work action is disabled.
--   Y = This work action is enabled.
-- ACTIONTYPE	CHAR (1)	 	The type of action performed on each Db2® activity that matches the attributes in the work class within scope.
--   B = Collect basic aggregate activity data, specifiable only for work action sets that apply to service classes or workloads.
--   C = Allow any Db2 activity under the associated work class to execute and increment the work class counter.
--   D = Collect activity data with details at the coordinating member of the activity.
--   E = Collect extended aggregate activity data, specifiable only for work action sets that apply to service classes or workloads.
--   F = Collect activity data with details, section, and values at the coordinating member of the activity.
--   G = Collect activity details and section at the coordinating member of the activity and collect activity data at all members.
--   H = Collect activity details, section, and values at the coordinating member of the activity and collect activity data at all members.
--   M = Map to a service subclass, specifiable only for work action sets that apply to service classes.
--   P = Prevent the execution of any Db2 activity under the work class with which this work action is associated.
--   S = Collect activity data with details and section at the coordinating member of the activity.
--   T = The action represents a threshold, specifiable only for work action sets that are associated with a database or a workload.
--   U = Map all activities with a nesting level of zero and all activities nested under these activities to a service subclass, specifiable only for work action sets that apply to service classes.
--   V = Collect activity data with details and values at the coordinating member.
--   W = Collect activity data without details at the coordinating member.
--   X = Collect activity data with details at the coordinating member and collect activity data at all members.
--   Y = Collect activity data with details and values at the coordinating member and collect activity data at all members.
--   Z = Collect activity data without details at all members.
-- REFOBJECTID	INTEGER	Y	
--     If ACTIONTYPE is 'M' (map) or 'N' (map nested), this value is set to the ID of the service subclass to which the Db2 activity is mapped. 
--     If ACTIONTYPE is 'T' (threshold), this value is set to the ID of the threshold to be used. For all other actions, this value is NULL.
-- REFOBJECTTYPE	VARCHAR (30)	 	
--     If the ACTIONTYPE is 'M' or 'N', this value is set to 'SERVICE CLASS'; 
--     if the ACTIONTYPE is 'T', this value is 'THRESHOLD'; 
--     the null value otherwise.
-- SECTIONACTUALSOPTIONS	VARCHAR (32)	 	Specifies what section actuals are collected during the execution of a section. 
--      The first position in the string represents whether the collection of section actuals is enabled.
--       B = Enabled and collect basic operator cardinality counts and statistics for each object referenced by the section (DML statements only).
--       N = Not enabled.
--      The second position is always 'N' and reserved for for future use.
-----------------------------------------------------------------------
select
 char(SE.HOST_NAME,15) as HOSTNAME
,char(current server,10) AS DB
,char(ACTIONNAME,20) ACTIONNAME	
,ACTIONID	
,char(ACTIONSETNAME,20)	ACTIONSETNAME
,ACTIONSETID	
,char(WORKCLASSNAME,20) WORKCLASSNAME	
,WORKCLASSID	
,char(date(CREATE_TIME),ISO) CREATE_DATE 	
,char(date(ALTER_TIME),ISO) ALTER_DATE	 	
,ENABLED	
,ACTIONTYPE	
,REFOBJECTID	
,REFOBJECTTYPE	
,char(SECTIONACTUALSOPTIONS,2) SECTIONACTUALSOPTIONS	
FROM SYSCAT.WORKACTIONS
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
where 1=1
and WORKCLASSNAME like '%IF1%'
order by WORKCLASSNAME, ACTIONSETNAME, ACTIONNAME 
FOR FETCH ONLY WITH UR
;

/*
HOSTNAME        DB         ACTIONNAME           ACTIONID    ACTIONSETNAME        ACTIONSETID WORKCLASSNAME        WORKCLASSID CREATE_DATE ALTER_DATE ENABLED ACTIONTYPE REFOBJECTID REFOBJECTTYPE                  SECTIONACTUALSOPTIONS
--------------- ---------- -------------------- ----------- -------------------- ----------- -------------------- ----------- ----------- ---------- ------- ---------- ----------- ------------------------------ ---------------------
GPA0ET03        DBPET_01   WA_ETL_IF1_CPU                78 WLAS_ETL_IF1                  20 WC_ETL_IF1                    21 2021-11-17  2022-03-30 Y       T                   78 -                              NN
GPA0ET03        DBPET_01   WA_ETL_IF1_SORT               79 WLAS_ETL_IF1                  20 WC_ETL_IF1                    21 2021-11-17  2022-03-30 Y       T                   79 -                              NN
GPA0ET03        DBPET_01   WA_ETL_IF1_TEMP               77 WLAS_ETL_IF1                  20 WC_ETL_IF1                    21 2021-11-17  2022-05-24 Y       T                   77 -                              NN
GPA0ET03        DBPET_01   WA_ETL_IF1_TOT_TIME           80 WLAS_ETL_IF1                  20 WC_ETL_IF1                    21 2021-11-17  2022-03-30 Y       T                   80 -                              NN
GPA0ET03        DBPET_01   WA_IF1_CPU                     2 WLAS_IF1                       1 WC_IF1                         1 2021-11-17  2022-03-30 Y       T                    2 -                              NN
GPA0ET03        DBPET_01   WA_IF1_RRET                  170 WLAS_IF1                       1 WC_IF1                         1 2022-04-05  2022-05-11 Y       T                  170 -                              NN
GPA0ET03        DBPET_01   WA_IF1_SORT                    3 WLAS_IF1                       1 WC_IF1                         1 2021-11-17  2021-11-17 Y       T                    3 -                              NN
GPA0ET03        DBPET_01   WA_IF1_TEMP                    1 WLAS_IF1                       1 WC_IF1                         1 2021-11-17  2022-03-30 Y       T                    1 -                              NN
GPA0ET03        DBPET_01   WA_IF1_TOT_TIME                4 WLAS_IF1                       1 WC_IF1                         1 2021-11-17  2022-03-30 Y       T                    4 -                              NN
*/


-------------------------------------------------------
-- #19_19 SYSCAT.SYSDEFAULTHISTOGRAM => a voir
-------------------------------------------------------
select
* 
FROM SYSCAT.SYSDEFAULTHISTOGRAM
FOR FETCH ONLY WITH UR;

select
* 
FROM  SYSCAT.HISTOGRAMTEMPLATESUSE 
FOR FETCH ONLY WITH UR;


-- WLM_CANCEL_ACTIVITY procedure - Cancel an activity
-- This procedure cancels a given activity. If the cancel takes place, an error message will be returned to the application that submitted the activity that was cancelled.

-- WLM_CAPTURE_ACTIVITY_IN_PROGRESS procedure - Collect activity information for activities event monitor
-- The WLM_CAPTURE_ACTIVITY_IN_PROGRESS procedure gathers information about a specified activity and writes the information to the active activities event monitor.

-- WLM_ALTER_MEMBER_SUBSET procedure - Alter a member subset object
-- The WLM_ALTER_MEMBER_SUBSET procedure alters an existing member subset database object.

-- WLM_CREATE_MEMBER_SUBSET procedure - Create a member subset object
-- The WLM_CREATE_MEMBER_SUBSET procedure creates a member subset database object.

-- WLM_DROP_MEMBER_SUBSET procedure - Drop a member subset object
-- The WLM_DROP_MEMBER_SUBSET procedure drops an existing member subset database object.

-- WLM_GET_CONN_ENV - get settings for activity data collection for a connection
-- The WLM_GET_CONN_ENV table function returns for a particular connection the values of settings that control collection of activity data and section actuals.

-- WLM_GET_QUEUE_STATS table function - Return threshold queue statistics
-- The WLM_GET_QUEUE_STATS function returns basic statistics for one or more threshold queues on all active members. This function returns one row of statistics for each threshold queue.

-- WLM_GET_SERVICE_CLASS_AGENTS table function - list agents running in a service class
-- The WLM_GET_SERVICE_CLASS_AGENTS function returns the list of agents, fenced mode processes (db2fmp processes), and system entities on a specified member that are running in a specified service class or on behalf of a specified application.

-----------------------
-- #19_20 WLM_GET_SERVICE_CLASS_WORKLOAD_OCCURRENCES function returns the list of all workload occurrences running in a specified service class on a particular member.
-- WLM_GET_SERVICE_CLASS_WORKLOAD_OCCURRENCES ( service_superclass_name, service_subclass_name ,  member )
-----------------------
SELECT 
 *
FROM TABLE(WLM_GET_SERVICE_CLASS_WORKLOAD_OCCURRENCES
      (NULL,NULL, -2))
WHERE 1=1
--AND APPLICATION_NAME = 'pmdtm'  
--and WORKLOAD_OCCURRENCE_STATE <> 'UOWWAIT'       
ORDER BY SERVICE_SUPERCLASS_NAME, SERVICE_SUBCLASS_NAME, MEMBER, APPLICATION_HANDLE, WORKLOAD_NAME, WORKLOAD_OCCURRENCE_ID
FOR FETCH ONLY WITH UR;

/*
STET 2022 fx1frcore1
 SERVICE_SUPERCLASS_NAME SERVICE_SUBCLASS_NAME DBPARTITIONNUM COORD_PARTITION_NUM APPLICATION_HANDLE WORKLOAD_NAME          WORKLOAD_OCCURRENCE_ID UOW_ID WORKLOAD_OCCURRENCE_STATE SYSTEM_AUTH_ID SESSION_AUTH_ID APPLICATION_NAME   CLIENT_WRKSTNNAME CLIENT_ACCTNG CLIENT_USER                  CLIENT_APPLNAME                        COORD_ACT_COMPLETED_TOTAL COORD_ACT_ABORTED_TOTAL COORD_ACT_REJECTED_TOTAL CONCURRENT_ACT_TOP ADDRESS      APPL_ID                         MEMBER COORD_MEMBER
 ----------------------- --------------------- -------------- ------------------- ------------------ ---------------------- ---------------------- ------ ------------------------- -------------- --------------- ------------------ ----------------- ------------- ---------------------------- -------------------------------------- ------------------------- ----------------------- ------------------------ ------------------ ------------ ------------------------------- ------ ------------
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0                 96 SYSDEFAULTUSERWORKLOAD                      3 106053 UOWWAIT                   DB2FRAPC       DB2FRAPC        asncap             NULL              NULL          NULL                         NULL                                                           0                       0                        0                  0 NULL         *LOCAL.db2frapc.220406111437         0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0                 97 SYSDEFAULTUSERWORKLOAD                      4      2 UOWWAIT                   DB2FRAPC       DB2FRAPC        asncap             NULL              NULL          NULL                         NULL                                                           1                       0                        0                  1 NULL         *LOCAL.db2frapc.220406111438         0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0                 98 SYSDEFAULTUSERWORKLOAD                     55   1497 UOWWAIT                   DB2FRAPC       DB2FRAPC        asncap             NULL              NULL          NULL                         NULL                                                           0                       0                        0                  0 NULL         *LOCAL.db2frapc.220406111439         0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0                 99 SYSDEFAULTUSERWORKLOAD                      6  14808 UOWWAIT                   DB2FRAPC       DB2FRAPC        asncap             NULL              NULL          NULL                         NULL                                                           1                       0                        0                  1 NULL         *LOCAL.db2frapc.220406111440         0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0                100 SYSDEFAULTUSERWORKLOAD                      5 105326 UOWWAIT                   DB2FRAPC       DB2FRAPC        asncap             NULL              NULL          NULL                         NULL                                                           2                       0                        0                  1 NULL         *LOCAL.db2frapc.220406111441         0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0                101 SYSDEFAULTUSERWORKLOAD                      7  14573 UOWWAIT                   DB2FRAPC       DB2FRAPC        asncap             NULL              NULL          NULL                         NULL                                                           0                       0                        0                  0 NULL         *LOCAL.db2frapc.220406111442         0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0                169 SYSDEFAULTUSERWORKLOAD                     73      2 UOWWAIT                   WASDB2         WASDB2          db2jcc_application NULL              NULL          NULL                         NULL                                                           0                       0                        0                  0 10.30.14.212 10.30.14.212.44607.220406111913      0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0                176 SYSDEFAULTUSERWORKLOAD                     80      1 UOWWAIT                   WASDB2         WASDB2          db2jcc_application NULL              NULL          NULL                         NULL                                                           0                       0                        0                  0 10.30.14.212 10.30.14.212.44625.220406111931      0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0                226 SYSDEFAULTUSERWORKLOAD                     99      2 UOWWAIT                   WASDB2         WASDB2          db2jcc_application NULL              NULL          NULL                         NULL                                                           0                       0                        0                  0 10.30.14.212 10.30.14.212.44648.220406112040      0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0                834 SYSDEFAULTUSERWORKLOAD                 169041     10 UOWWAIT                   WASDB2         WASDB2          db2jcc_application 10.30.14.211      NULL          QA.TO_ST_00020               jdbc/datasourceST00020                                         0                       0                        0                  0 NULL         *LOCAL.db2frapc.220411142146         0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0                864 SYSDEFAULTUSERWORKLOAD                 169071      2 UOWWAIT                   WASDB2         WASDB2          db2jcc_application 10.30.14.211      NULL          QA.TO_ST_00005               jdbc/datasourceST00005                                         0                       0                        0                  0 NULL         *LOCAL.db2frapc.220411142305         0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0               1407 SYSDEFAULTUSERWORKLOAD                 169509      3 UOWWAIT                   WASDB2         WASDB2          db2jcc_application 10.30.14.211      NULL          QA.TO_ST_00025               jdbc/datasourceST00025                                         0                       0                        0                  0 NULL         *LOCAL.db2frapc.220411144113         0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0               1409 SYSDEFAULTUSERWORKLOAD                 169511     33 UOWWAIT                   WASDB2         WASDB2          db2jcc_application 10.30.14.211      NULL          QA.TO_CRB                    jdbc/datasourceCrb                                             0                       0                        0                  0 NULL         *LOCAL.db2frapc.220411144115         0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0               1688 SYSDEFAULTUSERWORKLOAD                 169737      9 UOWWAIT                   WASDB2         WASDB2          db2jcc_application 10.30.14.211      NULL          QA.TO_ST_00011               jdbc/datasourceST00011                                         0                       0                        0                  0 NULL         *LOCAL.db2frapc.220411145052         0            0
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS                 0                   0               1921 SYSDEFAULTUSERWORKLOAD                 170494      1 UOWWAIT                   WASDB2         WASDB2          db2jcc_application NULL              NULL          NULL                         NULL                                                           0                       0                        0                  0 NULL         *LOCAL.db2frapc.220411152223         0            0
*/

SELECT 
 char(SE.HOST_NAME,15) as HOSTNAME
,char(current server,10) AS DB
,SUBSTR(SERVICE_SUPERCLASS_NAME,1,19) AS SUPERCLASS_NAME
,SUBSTR(SERVICE_SUBCLASS_NAME,1,18) AS SUBCLASS_NAME
--SUBSTR(CHAR(MEMBER),1,4) AS MEMB,
--SUBSTR(CHAR(COORD_MEMBER),1,4) AS COORDMEMB,
,char(SESSION_AUTH_ID,15) SESSION_AUTH_ID
,SUBSTR(CHAR(APPLICATION_HANDLE),1,7) AS APPHNDL
,char(APPLICATION_NAME,20) APPLICATION_NAME
,char(CLIENT_USER,10) CLIENT_USER
,char(CLIENT_APPLNAME,10) CLIENT_APPLNAME
,SUBSTR(WORKLOAD_NAME,1,22) AS WORKLOAD_NAME
,SUBSTR(CHAR(WORKLOAD_OCCURRENCE_ID),1,6) AS WLO_ID
FROM TABLE(WLM_GET_SERVICE_CLASS_WORKLOAD_OCCURRENCES
      (NULL,NULL, -2))
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
WHERE 1=1
--AND APPLICATION_NAME = 'pmdtm'
--AND SESSION_AUTH_ID = 'DABADIPA'
--and WORKLOAD_NAME <> 'SYSDEFAULTUSERWORKLOAD'
ORDER BY SUPERCLASS_NAME, SUBCLASS_NAME, MEMBER, APPHNDL, WORKLOAD_NAME, WLO_ID
FOR FETCH ONLY WITH UR
;

/*
STET 2022 fx1frcore1
 SUPERCLASS_NAME     SUBCLASS_NAME      SESSION_AUTH_ID APPHNDL APPLICATION_NAME   CLIENT_USER                  CLIENT_APPLNAME                        WORKLOAD_NAME          WLO_ID
 ------------------- ------------------ --------------- ------- ------------------ ---------------------------- -------------------------------------- ---------------------- ------
 SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS DB2FRAPC        100     asncap             NULL                         NULL                                   SYSDEFAULTUSERWORKLOAD 5     
 SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS DB2FRAPC        101     asncap             NULL                         NULL                                   SYSDEFAULTUSERWORKLOAD 7     
 SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS WASDB2          1407    db2jcc_application QA.TO_ST_00025               jdbc/datasourceST00025                 SYSDEFAULTUSERWORKLOAD 169509
 SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS WASDB2          1409    db2jcc_application QA.TO_CRB                    jdbc/datasourceCrb                     SYSDEFAULTUSERWORKLOAD 169511

HOSTNAME        DB         SUPERCLASS_NAME     SUBCLASS_NAME      SESSION_AUTH_ID APPHNDL APPLICATION_NAME     CLIENT_USER CLIENT_APPLNAME WORKLOAD_NAME          WLO_ID
--------------- ---------- ------------------- ------------------ --------------- ------- -------------------- ----------- --------------- ---------------------- ------
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS UICLT64         10      db2bp                -           -               SYSDEFAULTUSERWORKLOAD 1
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS INFIFW00        10230   db2jcc_application   -           -               WL_IFW                 106
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS INFIF300        1162    db2jcc_application   -           -               WL_IF3                 237
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS INFIF700        12443   db2jcc_application   -           -               WL_IF7                 29
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS INFIFA00        1249    db2jcc_application   -           -               SYSDEFAULTUSERWORKLOAD 19672
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS INFIF600        13350   db2jcc_application   -           -               WL_IF6                 168
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS INFIF603        13644   db2jcc_application   -           -               WL_IF6                 169
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS INFIF700        13692   db2jcc_application   -           -               WL_IF7                 30
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS PWC_USR_REP_B   13746   pmrepagent           -           -               SYSDEFAULTUSERWORKLOAD 16768
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS PWC_USR_REP_B   13759   pmrepagent           -           -               SYSDEFAULTUSERWORKLOAD 16774
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS PWC_USR_REP_B   1603    pmrepagent           -           -               SYSDEFAULTUSERWORKLOAD 16426
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS PWC_USR_DOM_B   16512   [B@34eb891e          -           -               SYSDEFAULTUSERWORKLOAD 20685
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS SYSDEFAULTSUBCLASS INFIFK00        18817   db2jcc_application   -           -               WL_IFK                 672

*/

--------------------------------------------------
-- #19_21 WLM_GET_SERVICE_CLASS_WORKLOAD_OCCURRENCES / Number of LOAD activities on the system
--------------------------------------------------
select count(*) as load_count from
table(wlm_get_workload_occurrence_activities(cast(NULL as bigint), -1))
where activity_type='LOAD'
FOR FETCH ONLY WITH UR;

--------------------------------------------------
-- #19_22 WLM_GET_SERVICE_CLASS_WORKLOAD_OCCURRENCES * sysibmadm.snapappl / applications consuming CPU resource
--------------------------------------------------
SELECT 
 char(SE.HOST_NAME,15) as HOSTNAME
,char(current server,10) AS DB
,substr(wlm.service_superclass_name,1,25) as superclass_name
,substr(wlm.service_subclass_name,1,25) as subclass_name
,sum(snap.agent_usr_cpu_time_s + snap.agent_sys_cpu_time_s) as cpu_time 
FROM
sysibmadm.snapappl snap
inner join TABLE(WLM_GET_SERVICE_CLASS_WORKLOAD_OCCURRENCES('','',-1)) wlm 
on (snap.agent_id=wlm.application_handle )
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
WHERE 1=1
GROUP BY char(SE.HOST_NAME,15), current server, wlm.service_superclass_name, wlm.service_subclass_name 
ORDER BY cpu_time DESC
FOR FETCH ONLY WITH UR
;

/*
STET 2022 fx1frcore1
 SUPERCLASS_NAME           SUBCLASS_NAME             CPU_TIME
 ------------------------- ------------------------- --------
 SYSDEFAULTUSERCLASS       SYSDEFAULTSUBCLASS             298
 
 
HOSTNAME        DB         SUPERCLASS_NAME           SUBCLASS_NAME             CPU_TIME
--------------- ---------- ------------------------- ------------------------- --------------------
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS       SYSDEFAULTSUBCLASS                       32705

*/

-----------------------
-- #19_30 WLM_GET_SERVICE_SUBCLASS_STATS table function - Return statistics of service subclasses
-- The WLM_GET_SERVICE_SUBCLASS_STATS function returns basic statistics for one or more service subclasses.
-- Example 2-12 Summary statistics at service subclass level
-----------------------
SELECT
 char(SE.HOST_NAME,15) as HOSTNAME
,char(current server,10) AS DB 
,substr(service_superclass_name,1,25) as superclass_name
,substr(service_subclass_name,1,25) as subclass_name
,CONCURRENT_ACT_TOP AS ACT_TOP
,COORD_ACT_ABORTED_TOTAL AS ABORTED
,COORD_ACT_COMPLETED_TOTAL AS COMPLETED
,LAST_RESET
FROM
TABLE(WLM_GET_SERVICE_SUBCLASS_STATS('SYSDEFAULTUSERCLASS','',-2))
CROSS JOIN TABLE(SYSPROC.ENV_GET_SYS_INFO()) SE
order by superclass_name, subclass_name
FOR FETCH ONLY WITH UR
;

/*
 SERVICE_SUPERCLASS_NAME SERVICE_SUBCLASS_NAME     ACT_TOP ABORTED COMPLETED LAST_RESET
 ----------------------- ------------------------- ------- ------- --------- --------------------------
 SYSDEFAULTUSERCLASS     SYSDEFAULTMANAGEDSUBCLASS       2       0         8 2021-09-24 11:38:17.400177
 SYSDEFAULTUSERCLASS     SYSDEFAULTSUBCLASS             98      80   2465018 2021-09-24 11:38:17.397153

HOSTNAME        DB         SUPERCLASS_NAME           SUBCLASS_NAME             ACT_TOP     ABORTED              COMPLETED            LAST_RESET      
--------------- ---------- ------------------------- ------------------------- ----------- -------------------- -------------------- --------------------------
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS       SYSDEFAULTMANAGEDSUBCLASS           2                    0                    2 2026-01-05-18.35.05.629985
GPA0ET03        DBPET_01   SYSDEFAULTUSERCLASS       SYSDEFAULTSUBCLASS                  6                    0              3151106 2026-01-05-18.35.05.629985

*/


-- WLM_GET_SERVICE_SUPERCLASS_STATS table function - Return statistics of service superclasses
-- The WLM_GET_SERVICE_SUPERCLASS_STATS function returns basic statistics for one or more service superclasses.

-- WLM_GET_WORK_ACTION_SET_STATS table function - Return work action set statistics
-- The WLM_GET_WORK_ACTION_SET_STATS function returns the statistics for a work action set.

-- WLM_GET_WORKLOAD_OCCURRENCE_ACTIVITIES table function - Return a list of activities
-- The WLM_GET_WORKLOAD_OCCURRENCE_ACTIVITIES function returns the list of all activities that were submitted by the specified application on the specified member and have not yet been completed.

-- WLM_GET_WORKLOAD_STATS table function - Return workload statistics
-- The WLM_GET_WORKLOAD_STATS function returns one row of workload statistics for every combination of workload name and database member number.

-- WLM_SET_CLIENT_INFO procedure - Set client information
-- The WLM_SET_CLIENT_INFO procedure sets client information associated with the current connection at the database server.

-- WLM_SET_CONN_ENV - enable collection of activity data and measurement of section actuals
-- The WLM_SET_CONN_ENV procedure enables for a particular connection the collection of activity data and measurement of section actuals (runtime statistics measured during section execution).

------------------------------------------------ 
-- #19_40 THRESHOLDVIOLATIONS: (event_thresholdviolations logical data group)
------------------------------------------------ 
-- activate_timestamp - Activate timestamp monitor element
-- activity_collected - Activity collected monitor element
-- activity_id - Activity ID monitor element
-- agent_id - Application handle (agent ID) monitor element
-- appl_id - Application ID monitor element
-- appl_name - Application name monitor element
-- appl_name - Application name monitor element
-- client_acctng - Client accounting string monitor element
-- client_applname - Client application name monitor element
-- client_hostname - The hostname of the machine the client application is connecting from.
-- client_pid - Client process ID monitor element
-- client_platform - Client operating platform monitor element
-- client_port_number - For TCP/IP connections, the port number on the client machine the application is using to communicate with the database server.
-- client_prdid - The product and version that is running on the client. This monitor element is a synonym for the client_product_id monitor element.
-- client_protocol - The product and version that is running on the client. This monitor element is a synonym for the client_product_id monitor element.
-- client_userid - The client user ID generated by a transaction manager and provided to the server, if the sqleseti API is used. The current value of the CLIENT_USERID special register for this connection, unit of work, or activity. 
-- client_wrkstnname - Identifies the client's system or workstation (for example CICSÃ‚Â® EITERMID), if the sqleseti API was issued in this connection. The current value of the CLIENT_WRKSTNNAME special register for this connection, unit of work, or activity.
-- connection_start_time - Connection start time monitor element
-- coord_partition_num - Coordinator partition number monitor element
-- destination_service_class_id - Destination service class ID monitor element
-- partition_key - Partitioning key monitor element
-- partition_number - Partition Number monitor element
-- session_auth_id - Session authorization ID monitor element
-- source_service_class_id - Source service class ID monitor element
-- system_auth_id - System authorization identifier monitor element
-- tenant_id - Tenant identifier monitor element
-- tenant_name - Tenant name monitor element
-- threshold_action - Threshold action monitor element
-- threshold_maxvalue - Threshold maximum value monitor element
-- threshold_predicate - Threshold predicate monitor element
-- threshold_queuesize - Threshold queue size monitor element
-- thresholdid - Threshold ID monitor element
-- time_of_violation - Time of violation monitor element
-- uow_id - Unit of work ID monitor element
-- workload_id - Workload ID monitor element
------------------------------------------------ 
SELECT 
 V.PARTITION_KEY
,V.ACTIVATE_TIMESTAMP 
,V.ACTIVITY_COLLECTED 
,V.ACTIVITY_ID 
,V.AGENT_ID 
,V.APPL_ID 
,V.APPLICATION_NAME 
,V.CLIENT_ACCTNG 
,V.CLIENT_APPLNAME 
,V.CLIENT_HOSTNAME 
,V.CLIENT_PID 
,V.CLIENT_PLATFORM 
,V.CLIENT_PORT_NUMBER 
,V.CLIENT_PRDID 
,V.CLIENT_PROTOCOL 
,V.CLIENT_USERID 
,V.CLIENT_WRKSTNNAME 
,V.CONNECTION_START_TIME 
,V.COORD_PARTITION_NUM 
,V.DESTINATION_SERVICE_CLASS_ID 
,V.PARTITION_KEY 
,V.PARTITION_NUMBER 
,V.SESSION_AUTH_ID 
,V.SOURCE_SERVICE_CLASS_ID 
,V.SYSTEM_AUTH_ID 
--,V.TENANT_ID 
--,V.TENANT_NAME 
,V.THRESHOLD_ACTION 
,V.THRESHOLD_MAXVALUE 
,V.THRESHOLD_PREDICATE 
,V.THRESHOLD_QUEUESIZE 
,V.THRESHOLDID 
,V.TIME_OF_VIOLATION 
,V.UOW_ID 
,V.WORKLOAD_ID 
FROM
WLM.THRESHOLDVIOLATIONS  V 
;

/*
PARTITION_KEY ACTIVATE_TIMESTAMP         ACTIVITY_COLLECTED ACTIVITY_ID AGENT_ID APPL_ID                         APPLICATION_NAME   CLIENT_ACCTNG CLIENT_APPLNAME                                                CLIENT_HOSTNAME CLIENT_PID CLIENT_PLATFORM CLIENT_PORT_NUMBER CLIENT_PRDID CLIENT_PROTOCOL CLIENT_USERID        CLIENT_WRKSTNNAME CONNECTION_START_TIME      COORD_PARTITION_NUM DESTINATION_SERVICE_CLASS_ID PARTITION_KEY PARTITION_NUMBER SESSION_AUTH_ID SOURCE_SERVICE_CLASS_ID SYSTEM_AUTH_ID THRESHOLD_ACTION THRESHOLD_MAXVALUE THRESHOLD_PREDICATE THRESHOLD_QUEUESIZE THRESHOLDID TIME_OF_VIOLATION     UOW_ID WORKLOAD_ID
 ------------- -------------------------- ------------------ ----------- -------- ------------------------------- ------------------ ------------- -------------------------------------------------------------- --------------- ---------- --------------- ------------------ ------------ --------------- -------------------- ----------------- -------------------------- ------------------- ---------------------------- ------------- ---------------- --------------- ----------------------- -------------- ---------------- ------------------ ------------------- ------------------- ----------- --------------------- ------ -----------
             0 2021-09-24 15:04:13.020288 Y                            1     7617 *LOCAL.db2frapc.210924140659    java                                                                                            fx1frcore2        10551322 AIX64                            0 SQL11050     LOCAL                                10.30.14.211      2021-09-24 16:06:40.916277                   0                            0             0                0 DB2FRAPC                              0 DB2FRAPC       Continue                          1 SQLTempSpace                          0           1 2021-09-24 16:06:40.0      2           1
             0 2021-09-24 15:04:13.020288 Y                            6    63090 *LOCAL.db2frapc.210927202003    db2bp                                                                                           fx1frcore2        31850962 AIX64                            0 SQL11050     LOCAL                                                  2021-09-27 22:20:03.658048                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                          1 SQLTempSpace                          0           1 2021-09-27 22:20:07.0     62           1
             0 2021-09-24 15:04:13.020288 Y                            6    63090 *LOCAL.db2frapc.210927202003    db2bp                                                                                           fx1frcore2        31850962 AIX64                            0 SQL11050     LOCAL                                                  2021-09-27 22:20:03.658048                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                          1 SQLTempSpace                          0           1 2021-09-27 22:20:08.0     76           1
             0 2021-09-24 15:04:13.020288 Y                            2    63122 *LOCAL.db2frapc.210927202122    db2bp                                                                                           fx1frcore2        33685632 AIX64                            0 SQL11050     LOCAL                                fx1frcore2        2021-09-27 22:21:22.985958                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                          1 SQLTempSpace                          0           1 2021-09-27 22:21:23.0      1           1
             0 2021-09-24 15:04:13.020288 Y                          582      322 10.30.14.212.47396.210927214543 db2jcc_application                                                                              10.30.14.212             0 DRDA                         47396 JCC04260     TCPIP4                               10.30.14.212      2021-09-27 23:45:23.555614                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                          1 SQLTempSpace                          0           1 2021-09-27 23:45:23.0      1           1
             0 2021-09-24 15:04:13.020288 Y                         2368      322 10.30.14.212.47396.210927214543 db2jcc_application                                                                              10.30.14.212             0 DRDA                         47396 JCC04260     TCPIP4                               10.30.14.212      2021-09-27 23:45:23.555614                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                          1 SQLTempSpace                          0           1 2021-09-27 23:45:24.0      1           1
             0 2021-09-24 15:04:13.020288 Y                           12    20442 *LOCAL.db2frapc.210928100028    db2jcc_application               jdbc/datasourceCompensationECE                                 10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_ECE            10.30.14.211      2021-09-28 12:00:07.947381                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                       1024 SQLTempSpace                          0           4 2021-09-28 14:00:01.0      3           1
             0 2021-09-24 15:04:13.020288 Y                            1    28466 10.30.8.6.53566.210928144904    db2jcc_application                                                                              192.168.241.97           0 DRDA                         53566 JCC04190     TCPIP4                               192.168.241.97    2021-09-28 16:49:02.801325                   0                            0             0                0 PDABADIE                              0 PDABADIE       Continue                       1024 SQLTempSpace                          0           4 2021-09-28 16:49:03.0      1           1
             0 2021-09-24 15:04:13.020288 Y                           12    20442 *LOCAL.db2frapc.210928100028    db2jcc_application               jdbc/datasourceCompensationECE                                 10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_ECE            10.30.14.211      2021-09-28 12:00:07.947381                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                       1024 SQLTempSpace                          0           4 2021-09-28 21:40:00.0      4           1
             0 2021-09-24 15:04:13.020288 Y                            8    36516 *LOCAL.db2frapc.210928194006    db2jcc_application               jdbc/datasourceReleveCompteRLVPOSITION                         10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_RLVCOMQUOTI    10.30.14.211      2021-09-28 21:40:02.621265                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                       1024 SQLTempSpace                          0           4 2021-09-28 21:40:06.0      1           1
             0 2021-09-24 15:04:13.020288 Y                            1    26026 *LOCAL.db2frapc.210928201810    kuddb2             DB2ITMA                                                                      fx1frcore2        33030184 AIX64                            0 SQL11050     LOCAL                                fx1frcore2        2021-09-28 22:18:10.160104                   0                            0             0                0 ITMADMIN                              0 ITMADMIN       Continue                         10 ActivityTotalTime                     0           2 2021-09-28 22:19:08.0      1           1
             0 2021-09-24 15:04:13.020288 Y                           12     2645 *LOCAL.db2frapc.210928202007    db2bp                                                                                           fx1frcore2         6816146 AIX64                            0 SQL11050     LOCAL                                                  2021-09-28 22:20:07.956546                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                          1 CPUTime                               0           3 2021-09-28 22:20:34.0     42           1
             0 2021-09-24 15:04:13.020288 Y                            1    60563 10.30.8.6.62152.210929102902    db2jcc_application                                                                              192.168.241.97           0 DRDA                         62152 JCC04190     TCPIP4                               192.168.241.97    2021-09-29 12:29:01.147205                   0                            0             0                0 PDABADIE                              0 PDABADIE       Continue                       1024 SQLTempSpace                          0           4 2021-09-29 12:29:01.0      1           1
             0 2021-09-24 15:04:13.020288 Y                           12    59785 *LOCAL.db2frapc.210929100037    db2jcc_application               jdbc/datasourceCompensationECE                                 10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_ECE            10.30.14.211      2021-09-29 12:00:09.600357                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                       1024 SQLTempSpace                          0           4 2021-09-29 14:00:00.0      3           1
             0 2021-09-24 15:04:13.020288 Y                            1      442 10.30.8.6.51658.210929132235    db2jcc_application                                                                              192.168.241.97           0 DRDA                         51658 JCC04190     TCPIP4                               192.168.241.97    2021-09-29 15:22:32.704176                   0                            0             0                0 PDABADIE                              0 PDABADIE       Continue                       1024 SQLTempSpace                          0           4 2021-09-29 15:22:33.0      1           1
             0 2021-09-24 15:04:13.020288 Y                           12    59785 *LOCAL.db2frapc.210929100037    db2jcc_application               jdbc/datasourceCompensationECE                                 10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_ECE            10.30.14.211      2021-09-29 12:00:09.600357                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                       1024 SQLTempSpace                          0           4 2021-09-29 21:40:01.0      4           1
             0 2021-09-24 15:04:13.020288 Y                            8    11060 *LOCAL.db2frapc.210929194011    db2jcc_application               jdbc/datasourceReleveCompteRLVPOSITION                         10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_RLVCOMQUOTI    10.30.14.211      2021-09-29 21:40:03.719418                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                       1024 SQLTempSpace                          0           4 2021-09-29 21:40:08.0      1           1
             0 2021-09-24 15:04:13.020288 Y                            1    12047 *LOCAL.db2frapc.210929201814    kuddb2             DB2ITMA                                                                      fx1frcore2        33030184 AIX64                            0 SQL11050     LOCAL                                fx1frcore2        2021-09-29 22:18:14.660655                   0                            0             0                0 ITMADMIN                              0 ITMADMIN       Continue                         10 ActivityTotalTime                     0           2 2021-09-29 22:19:15.0      1           1
             0 2021-09-24 15:04:13.020288 Y                           12    12060 *LOCAL.db2frapc.210929202015    db2bp                                                                                           fx1frcore2        60751996 AIX64                            0 SQL11050     LOCAL                                                  2021-09-29 22:20:15.266895                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                       1024 SQLTempSpace                          0           4 2021-09-29 22:20:15.0      6           1
             0 2021-09-24 15:04:13.020288 Y                            1    33500 10.30.8.6.59752.210930094051    db2jcc_application                                                                              192.168.241.97           0 DRDA                         59752 JCC04190     TCPIP4                               192.168.241.97    2021-09-30 11:40:50.432013                   0                            0             0                0 PDABADIE                              0 PDABADIE       Continue                       1024 SQLTempSpace                          0           4 2021-09-30 11:40:51.0      1           1
             0 2021-09-24 15:04:13.020288 Y                           12    34084 *LOCAL.db2frapc.210930100038    db2jcc_application               jdbc/datasourceCompensationECE                                 10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_ECE            10.30.14.211      2021-09-30 12:00:08.799249                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                       1024 SQLTempSpace                          0           4 2021-09-30 14:00:01.0      3           1
             0 2021-09-24 15:04:13.020288 Y                            1    38405 10.30.8.6.64375.210930124313    db2jcc_application                                                                              192.168.241.97           0 DRDA                         64375 JCC04190     TCPIP4                               192.168.241.97    2021-09-30 14:43:10.095911                   0                            0             0                0 PDABADIE                              0 PDABADIE       Continue                       1024 SQLTempSpace                          0           4 2021-09-30 14:43:10.0      1           1
             0 2021-09-30 17:09:33.62345  Y                            8     7305 *LOCAL.db2frapc.210930194014    db2jcc_application               jdbc/datasourceReleveCompteRLVPOSITION                         10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_RLVCOMQUOTI    10.30.14.211      2021-09-30 21:40:05.153223                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                       1024 SQLTempSpace                          0           4 2021-09-30 21:40:11.0      1           1
             0 2021-09-30 17:09:33.62345  Y                            1     8307 *LOCAL.db2frapc.210930201830    kuddb2             DB2ITMA                                                                      fx1frcore2        22544552 AIX64                            0 SQL11050     LOCAL                                fx1frcore2        2021-09-30 22:18:30.496435                   0                            0             0                0 ITMADMIN                              0 ITMADMIN       Continue                         10 ActivityTotalTime                     0           2 2021-09-30 22:19:24.0      1           1
             0 2021-09-30 17:09:33.62345  Y                           48    23568 *LOCAL.db2frapc.211001060022    db2jcc_application               jdbc/datasourceReleveCompteRLVPOSITION                         10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_RLVSTAT        10.30.14.211      2021-10-01 08:00:03.304433                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                       1024 SQLTempSpace                          0           4 2021-10-01 08:00:08.0      1           1
             0 2021-09-30 17:09:33.62345  Y                           39    23568 *LOCAL.db2frapc.211001060022    db2jcc_application               jdbc/datasourceReleveCompteRLVPOSITION                         10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_RLVSTAT        10.30.14.211      2021-10-01 08:00:03.304433                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                       1024 SQLTempSpace                          0           4 2021-10-01 08:00:54.0      2           1
             0 2021-09-30 17:09:33.62345  Y                           51    23568 *LOCAL.db2frapc.211001060022    db2jcc_application               jdbc/datasourceReleveCompteRLVPOSITION                         10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_RLVSTAT        10.30.14.211      2021-10-01 08:00:03.304433                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                       1024 SQLTempSpace                          0           4 2021-10-01 08:00:55.0      2           1
             0 2021-09-24 15:04:13.020288 Y                            1    17278 *LOCAL.db2frapc.210924200005    db2bp                            CLP /exploit/admindb2/SQL/6-Histo_Trt-RemiseAller.sql_DATE.sql fx1frcore2        50397264 AIX64                            0 SQL11050     LOCAL                                                  2021-09-24 22:00:02.510855                   0                            0             0                0 DB2FRAPC                              0 DB2FRAPC       Continue                          1 SQLTempSpace                          0           1 2021-09-24 22:00:05.0     22           1
             0 2021-09-24 15:04:13.020288 Y                            5     3854 *LOCAL.db2frapc.210924120030    db2jcc_application               jdbc/datasourceReleveCompteRLVPOSITION                         10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_RLVPOSITION    10.30.14.211      2021-09-24 14:00:07.495231                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                          1 SQLTempSpace                          0           1 2021-09-25 11:40:01.0     17           1
             0 2021-09-24 15:04:13.020288 Y                           10      511 *LOCAL.db2frapc.210924100011    db2jcc_application               jdbc/datasourceCompensationECE                                 10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_ECE            10.30.14.211      2021-09-24 12:00:09.709761                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                          1 SQLTempSpace                          0           1 2021-09-25 11:40:01.0      4           1
             0 2021-09-24 15:04:13.020288 Y                           12      511 *LOCAL.db2frapc.210924100011    db2jcc_application               jdbc/datasourceCompensationECE                                 10.30.14.211             0 AIX64                            0 JCC03720     LOCAL           QA.TO_ECE            10.30.14.211      2021-09-24 12:00:09.709761                   0                            0             0                0 WASDB2                                0 WASDB2         Continue                          1 SQLTempSpace                          0           1 2021-09-25 11:40:01.0      4           1
*/

-----------------------
-- #19_40A THRESHOLDVIOLATIONS * syscat.thresholds * SYSCAT.WORKLOADS
----------------------- 
SELECT 
V.* 
,T.THRESHOLDNAME
,W.WORKLOADNAME 
FROM
WLM.THRESHOLDVIOLATIONS  V 
INNER JOIN syscat.thresholds T ON (V.THRESHOLDID = T.THRESHOLDID)
INNER JOIN SYSCAT.WORKLOADS W ON (V.WORKLOAD_ID = W.WORKLOADID)
WHERE 1=1
--and V.THRESHOLD_ACTION <> 'Continue' 
--and T.THRESHOLDNAME in ('BIG_TEMP_AGG')
--and T.THRESHOLDNAME in ('BIG_TEMP' , 'BIG_TEMP_ADM') 
--and V.THRESHOLD_PREDICATE <> 'ActivityTotalTime'
ORDER BY V.TIME_OF_VIOLATION DESC
FOR FETCH ONLY WITH UR;

/*
 PARTITION_KEY ACTIVATE_TIMESTAMP         ACTIVITY_COLLECTED ACTIVITY_ID AGENT_ID APPL_ID                      APPLICATION_NAME CLIENT_ACCTNG CLIENT_APPLNAME CLIENT_HOSTNAME CLIENT_PID CLIENT_PLATFORM CLIENT_PORT_NUMBER CLIENT_PRDID CLIENT_PROTOCOL CLIENT_USERID CLIENT_WRKSTNNAME CONNECTION_START_TIME      COORD_PARTITION_NUM DESTINATION_SERVICE_CLASS_ID PARTITION_NUMBER SESSION_AUTH_ID SOURCE_SERVICE_CLASS_ID SYSTEM_AUTH_ID THRESHOLD_ACTION THRESHOLD_MAXVALUE THRESHOLD_PREDICATE THRESHOLD_QUEUESIZE THRESHOLDID TIME_OF_VIOLATION     UOW_ID WORKLOAD_ID THRESHOLDNAME WORKLOADNAME
 ------------- -------------------------- ------------------ ----------- -------- ---------------------------- ---------------- ------------- --------------- --------------- ---------- --------------- ------------------ ------------ --------------- ------------- ----------------- -------------------------- ------------------- ---------------------------- ---------------- --------------- ----------------------- -------------- ---------------- ------------------ ------------------- ------------------- ----------- --------------------- ------ ----------- ------------- ----------------------
             0 2021-09-24 15:04:13.020288 Y                            1    63077 *LOCAL.db2frapc.210927201811 kuddb2           DB2ITMA                       fx1frcore2        33030184 AIX64                            0 SQL11050     LOCAL                         fx1frcore2        2021-09-27 22:18:11.377963                   0                            0                0 ITMADMIN                              0 ITMADMIN       Continue                         10 ActivityTotalTime                     0           2 2021-09-27 22:19:01.0      1           1 LONG_ACTIVITY SYSDEFAULTUSERWORKLOAD
             0 2021-09-24 15:04:13.020288 Y                            1       97 *LOCAL.db2frapc.210924093946 asncap                                         fx1frcore2        18088182 AIX64                            0 SQL11050     LOCAL                                           2021-09-24 11:38:28.473848                   0                            0                0 DB2FRAPC                              0 DB2FRAPC       Continue                          1 CPUTime                               0           3 2021-09-25 14:36:52.0  23082           1 HIGH_CPU      SYSDEFAULTUSERWORKLOAD
             0 2021-09-24 15:04:13.020288 Y                            1       97 *LOCAL.db2frapc.210924093946 asncap                                         fx1frcore2        18088182 AIX64                            0 SQL11050     LOCAL                                           2021-09-24 11:38:28.473848                   0                            0                0 DB2FRAPC                              0 DB2FRAPC       Continue                          1 CPUTime                               0           3 2021-09-25 14:31:55.0  22739           1 HIGH_CPU      SYSDEFAULTUSERWORKLOAD
             0 2021-09-24 15:04:13.020288 Y                            1    38739 *LOCAL.db2frapc.210925101728 kuddb2           DB2ITMA                       fx1frcore2        33030184 AIX64                            0 SQL11050     LOCAL                         fx1frcore2        2021-09-25 12:17:28.847605                   0                            0                0 ITMADMIN                              0 ITMADMIN       Continue                         10 ActivityTotalTime                     0           2 2021-09-25 12:18:19.0      1           1 LONG_ACTIVITY SYSDEFAULTUSERWORKLOAD
*/

----------------------- 
-- #19_40B THRESHOLDVIOLATIONS * syscat.thresholds * SYSCAT.WORKLOADS: thresholds violations per days
----------------------- 
SELECT 
date(V.TIME_OF_VIOLATION) as DAY
,V.THRESHOLD_ACTION
,V.THRESHOLD_PREDICATE
,T.THRESHOLDNAME
,W.WORKLOADNAME
,count(*) as NB_VIOLATION 
FROM
WLM.THRESHOLDVIOLATIONS V
INNER JOIN syscat.thresholds T ON (V.THRESHOLDID = T.THRESHOLDID)
INNER JOIN SYSCAT.WORKLOADS W ON (V.WORKLOAD_ID = W.WORKLOADID)
WHERE 1=1
and date(V.TIME_OF_VIOLATION) between '2022-04-20' and '2022-04-20'
--and T.THRESHOLDNAME in ('CONNECTION_IDLE' , 'UOW_TOTAL_TIME')
--and T.THRESHOLDNAME in ('BIG_TEMP' , 'BIG_TEMP_ADM') 
--and T.THRESHOLDNAME in ('BIG_TEMP_AGG')
group by date(V.TIME_OF_VIOLATION)
,V.THRESHOLD_ACTION
,V.THRESHOLD_PREDICATE
,T.THRESHOLDNAME
,W.WORKLOADNAME
ORDER BY 
date(V.TIME_OF_VIOLATION) 
,V.THRESHOLD_ACTION
,V.THRESHOLD_PREDICATE
,T.THRESHOLDNAME
,W.WORKLOADNAME
FOR FETCH ONLY WITH UR;

/*
DAY        THRESHOLD_ACTION THRESHOLD_PREDICATE THRESHOLDNAME WORKLOADNAME           NB_VIOLATION
 ---------- ---------------- ------------------- ------------- ---------------------- ------------
 2021-09-27 Continue         ActivityTotalTime   LONG_ACTIVITY SYSDEFAULTUSERWORKLOAD            1
 2021-09-25 Continue         ActivityTotalTime   LONG_ACTIVITY SYSDEFAULTUSERWORKLOAD            1
 2021-09-25 Continue         CPUTime             HIGH_CPU      SYSDEFAULTUSERWORKLOAD            2
*/

--------------------
-- #19_41 THRESHOLDVIOLATIONS * syscat.thresholds * SYSCAT.WORKLOADS * ACTIVITYSTMT
----------------------- 
SELECT 
 V.TIME_OF_VIOLATION
,V.CONNECTION_START_TIME      
,V.ACTIVATE_TIMESTAMP  -- The time when an event monitor was activated.     
,V.ACTIVITY_ID -- Counter which uniquely identifies an activity for an application within a given unit of work.
,V.AGENT_ID -- system-wide unique ID for the application
,V.APPL_ID     --  identifier is generated when the application connects to the database                       
,V.APPLICATION_NAME --  name of the application running at the client    
--,V.CLIENT_ACCTNG -- data passed to the target database for logging and diagnostic purposes
,V.CLIENT_APPLNAME   -- server transaction program performing the transaction              
,V.CLIENT_HOSTNAME    
,V.CLIENT_PLATFORM 
,V.CLIENT_WRKSTNNAME -- client's system or workstation
,V.SESSION_AUTH_ID -- current authorization ID for the session being used by this application. 
,V.SYSTEM_AUTH_ID -- The system authorization id for the connection.
--,V.SOURCE_SERVICE_CLASS_ID -- ID of the service subclass from which an activity was remapped when the threshold violation record to which this element belongs was generated. This element has a value of zero when the threshold action is anything other than a REMAP ACTIVITY action.
,T.THRESHOLDNAME 
,V.THRESHOLD_ACTION 
,V.THRESHOLD_MAXVALUE 
,V.THRESHOLD_PREDICATE 
,V.UOW_ID -- The unit of work ID is unique within an application handle.
--,V.WORKLOAD_ID
,W.WORKLOADNAME 
,STM.EXECUTABLE_ID
,STM.STMT_TEXT
FROM
WLM.THRESHOLDVIOLATIONS V
INNER JOIN syscat.thresholds T ON (V.THRESHOLDID = T.THRESHOLDID)
INNER JOIN SYSCAT.WORKLOADS W ON (V.WORKLOAD_ID = W.WORKLOADID)
INNER JOIN WLM.ACTIVITYSTMT_ACT STM ON (V.APPL_ID = STM.APPL_ID) 
WHERE 1=1
--and V.AGENT_ID = '15123'
--and T.THRESHOLDNAME in ('CONNECTION_IDLE' , 'UOW_TOTAL_TIME')
--and T.THRESHOLDNAME in ('CONNECTION_IDLE')
--and T.THRESHOLDNAME in ('UOW_TOTAL_TIME') 
--and T.THRESHOLDNAME in ('BIG_TEMP' , 'BIG_TEMP_ADM') 
--and T.THRESHOLDNAME in ('BIG_TEMP_AGG')
--and V.THRESHOLD_PREDICATE <> 'ActivityTotalTime'
and TIME_OF_VIOLATION between '2022-04-20 00:00:00.0' and '2022-04-21 00:00:00.0'
ORDER BY TIME_OF_VIOLATION 
--ORDER BY V.APPL_ID                           
--FETCH FIRST 100 ROW ONLY
FOR FETCH ONLY WITH UR;

/*
 TIME_OF_VIOLATION     CONNECTION_START_TIME      ACTIVATE_TIMESTAMP         ACTIVITY_ID AGENT_ID APPL_ID                      APPLICATION_NAME   CLIENT_APPLNAME                CLIENT_HOSTNAME CLIENT_PLATFORM CLIENT_WRKSTNNAME SESSION_AUTH_ID SYSTEM_AUTH_ID THRESHOLDNAME THRESHOLD_ACTION THRESHOLD_MAXVALUE THRESHOLD_PREDICATE UOW_ID WORKLOADNAME           EXECUTABLE_ID                                                    STMT_TEXT
 --------------------- -------------------------- -------------------------- ----------- -------- ---------------------------- ------------------ ------------------------------ --------------- --------------- ----------------- --------------- -------------- ------------- ---------------- ------------------ ------------------- ------ ---------------------- ---------------------------------------------------------------- ----------------------------------------------------------------------------------------------------
 2021-09-28 14:00:01.0 2021-09-28 12:00:07.947381 2021-09-24 15:04:13.020288          12    20442 *LOCAL.db2frapc.210928100028 db2jcc_application jdbc/datasourceCompensationECE 10.30.14.211    AIX64           10.30.14.211      WASDB2          WASDB2         BIG_TEMP      Continue                       1024 SQLTempSpace             3 SYSDEFAULTUSERWORKLOAD 0000000100000000000000000000028700000001000120210924140001922905 INSERT INTO ANNEXESCL (  			    OID,                  TECHUSERNAME,                  TECHCOMPONENTID...
 2021-09-27 22:19:01.0 2021-09-27 22:18:11.377963 2021-09-24 15:04:13.020288           1    63077 *LOCAL.db2frapc.210927201811 kuddb2                                            fx1frcore2      AIX64           fx1frcore2        ITMADMIN        ITMADMIN       LONG_ACTIVITY Continue                         10 ActivityTotalTime        1 SYSDEFAULTUSERWORKLOAD 0000000100000000000000000000009600000000000220210924114620442195 SELECT INSTANCENAME,DBNAME,DBPARTITIONNUM,FACILITY,          (CASE RECTYPE WHEN 'DI' THEN 'D' WHE...
*/

/* 
To examine the access plan for the expensive SELECT statement, pass its executable_id to the EXPLAIN_FROM_SECTION procedure. 
Place the output in the Explain tables in the MYSCHEMA schema. => attention schema en MAJ
db2 "CALL EXPLAIN_FROM_SECTION ( x'0000000100000000000000000000028700000001000120210924140001922905', 'M', NULL, 0, 'DB2FRAPC', ?, ?, ?, ?, ? )"

extraction du plan
db2exfmt -d DBFSILO1 -1 -o reqxx_db2exfmt.log
*/

--------------------
-- #19_45 ACTIVITY LOJ ACTIVITYSTMT LOJ THRESHOLDVIOLATIONS 
-- Script to extract Statement info from Threshold Violation Event Monitor
-- origine JMB
--------------------
SELECT
    VARCHAR(A.APPL_ID, 32) as A_APPL_ID,
    A.UOW_ID,
    A.ACTIVITY_ID,
    A.TIME_STARTED,
    A.TIME_COMPLETED,
    CASE WHEN TIMESTAMPDIFF(2, CAST(A.TIME_COMPLETED-A.TIME_STARTED AS CHAR(22))) > 1000 -- difference timestamp en seconde et milliemes de s, en gerant overflow timestampdiff en microsec
    THEN -- avoid numeric overflow
       TIMESTAMPDIFF(2, CAST(A.TIME_COMPLETED-A.TIME_STARTED AS CHAR(22)))  -- sec
    ELSE
       CAST(CAST (TIMESTAMPDIFF(1, CAST(A.TIME_COMPLETED-A.TIME_STARTED AS CHAR(22))) AS FLOAT)/1E6 AS DECIMAL(18,3))  -- sec avec milliemes
     END AS SEC_MS,
    A.TOTAL_SORT_TIME,
    T.THRESHOLD_PREDICATE,
    VARCHAR(A.APPL_NAME, 20) as APPL_NAME,
    VARCHAR(A.TPMON_CLIENT_APP, 20) AS CLIENT_APP_NAME,
    VARCHAR(A.SESSION_AUTH_ID, 20) as SESSION_AUTH_ID,
    VARCHAR(TPMON_CLIENT_USERID, 32) as TPMON_CLIENT_USERID,
    VARCHAR(A.SERVICE_SUPERCLASS_NAME, 26) as SUPER_CLASS,
    VARCHAR(A.SERVICE_SUBCLASS_NAME, 23) as SUB_CLASS,
    SQLCODE,
 --   S.STMT_FIRST_USE_TIME,
    T.TIME_OF_VIOLATION,
    T.THRESHOLD_MAXVALUE,
    A.ROWS_FETCHED,
    A.ROWS_RETURNED,
    A.ROWS_MODIFIED,
    A.QUERY_COST_ESTIMATE,
    A.QUERY_CARD_ESTIMATE,
    A.POOL_TEMP_INDEX_L_READS,
    A.POOL_DATA_L_READS + A.POOL_INDEX_L_READS lreads,
    A.POOL_TEMP_DATA_L_READS + A.POOL_TEMP_INDEX_L_READS templreads,
    A.POOL_DATA_P_READS + A.POOL_INDEX_P_READS preads,
    A.POOL_TEMP_DATA_P_READS + A.POOL_TEMP_INDEX_P_READS temppreads,
--    A.SYSTEM_CPU_TIME,
    S.EXECUTABLE_ID,
    VARCHAR(S.STMT_TEXT, 6000) AS STMT_TEXT
FROM
     WLM.ACTIVITY_ACT AS A
         left join WLM.ACTIVITYSTMT_ACT AS S
            on A.APPL_ID = S.APPL_ID AND A.ACTIVITY_ID = S.ACTIVITY_ID AND A.UOW_ID = S.UOW_ID
         left join WLM.THRESHOLDVIOLATIONS AS T
            on A.APPL_ID = T.APPL_ID AND A.ACTIVITY_ID = T.ACTIVITY_ID AND A.UOW_ID = T.UOW_ID
WHERE 1=1
and timestampdiff (2, char (timestamp(A.TIME_COMPLETED)-timestamp(A.TIME_STARTED))) > 5 -- n sec
--AND time_started > '2017-02-03-00.00.00.000000'
--order by SEC_MS desc
order by TIME_STARTED desc, THRESHOLD_PREDICATE 
with UR;

-------------------------------------------------------------------
-- #19_50 ACTIVITIES monitor tables queries 
-- description structure tables monitor activity
-- https://www.ibm.com/docs/en/db2/11.1?topic=monitors-information-written-tables-activities-event-monitor
-------------------------------------------------------------------
--------------------
-- #19_51 ACTIVITIES monitor tables : CONTROL
-- EVENT MONITOR ACT FOR ACTIVITIES 
-- CONTROL Event monitor metadata.
--------------------
SELECT 
* 
FROM WLM.CONTROL_ACT
ORDER BY MESSAGE_TIME
FOR FETCH ONLY WITH UR;

/*
PARTITION_KEY EVENT_MONITOR_NAME MESSAGE       MESSAGE_TIME               PARTITION_NUMBER
 ------------- ------------------ ------------- -------------------------- ----------------
             0 ACT                FIRST_CONNECT 2021-09-24 11:38:14.703819                0
             0 ACT                EVMON_START   2021-09-24 15:04:03.954826                0
*/

--------------------
-- #19_52 ACTIVITIES monitor tables : ACTIVITY
-- ACTIVITY Activities that completed executing or were captured in progress.
-- KEY: APPL_ID, UOW_ID, ACTIVITY_ID, ACTIVITY_SECONDARY_ID
--------------------
-- PARTITION_KEY                  
-- ACT_EXEC_TIME                  
-- ACTIVATE_TIMESTAMP             
-- ACTIVE_COL_VECTOR_CONSUMERS_TOP
-- ACTIVE_HASH_GRPBYS_TOP         
-- ACTIVE_HASH_JOINS_TOP          
-- ACTIVE_OLAP_FUNCS_TOP          
-- ACTIVE_PEAS_TOP                
-- ACTIVE_PEDS_TOP                
-- ACTIVE_SORT_CONSUMERS_TOP      
-- ACTIVE_SORTS_TOP               
-- ACTIVITY_ID                    
-- ACTIVITY_SECONDARY_ID          
-- ACTIVITY_TYPE                  
-- ADDRESS                        
-- ADM_BYPASSED                   
-- ADM_RESOURCE_ACTUALS           
-- AGENT_ID                       
-- AGENTS_TOP                     
-- APPL_ID                        
-- APPL_NAME                      
-- ARM_CORRELATOR                 
-- COORD_PARTITION_NUM            
-- DB_WORK_ACTION_SET_ID          
-- DB_WORK_CLASS_ID               
-- DETAILS_XML                    
-- EFFECTIVE_QUERY_DEGREE         
-- ESTIMATED_RUNTIME              
-- ESTIMATED_SORT_CONSUMERS_TOP   
-- ESTIMATED_SORT_SHRHEAP_TOP     
-- MON_INTERVAL_ID                
-- NUM_REMAPS                     
-- PARENT_ACTIVITY_ID             
-- PARENT_UOW_ID                  
-- PARTIAL_RECORD                 
-- PARTITION_NUMBER               
-- POOL_DATA_L_READS              
-- POOL_DATA_P_READS              
-- POOL_INDEX_L_READS             
-- POOL_INDEX_P_READS             
-- POOL_TEMP_DATA_L_READS         
-- POOL_TEMP_DATA_P_READS         
-- POOL_TEMP_INDEX_L_READS        
-- POOL_TEMP_INDEX_P_READS        
-- POOL_TEMP_XDA_L_READS          
-- POOL_TEMP_XDA_P_READS          
-- POOL_XDA_L_READS               
-- POOL_XDA_P_READS               
-- PREP_TIME                      
-- QUERY_ACTUAL_DEGREE            
-- QUERY_CARD_ESTIMATE            
-- QUERY_COST_ESTIMATE            
-- QUERY_DATA_TAG_LIST            
-- ROWS_FETCHED   -- alias of the rows_read monitor element. =  number of rows read from the table.                
-- ROWS_MODIFIED  -- The number of rows inserted, updated, or deleted. It is possible in certain circumstances for its value to be greater than the sum of the monitor elements rows_inserted, rows_updated, and rows_deleted.                
-- ROWS_RETURNED  -- number of rows that have been selected and returned to the application                 
-- SC_WORK_ACTION_SET_ID          
-- SC_WORK_CLASS_ID               
-- SECTION_ACTUALS                
-- SERVICE_SUBCLASS_NAME          
-- SERVICE_SUPERCLASS_NAME        
-- SESSION_AUTH_ID                
-- SORT_CONSUMER_HEAP_TOP         
-- SORT_CONSUMER_SHRHEAP_TOP      
-- SORT_HEAP_TOP                  
-- SORT_OVERFLOWS                 
-- SORT_SHRHEAP_TOP               
-- SQLCABC                        
-- SQLCAID                        
-- SQLCODE                        
-- SQLERRD1                       
-- SQLERRD2                       
-- SQLERRD3                       
-- SQLERRD4                       
-- SQLERRD5                       
-- SQLERRD6                       
-- SQLERRM                        
-- SQLERRP                        
-- SQLSTATE                       
-- SQLWARN                        
-- SYSTEM_CPU_TIME                
-- TIME_COMPLETED                 
-- TIME_CREATED                   
-- TIME_STARTED                   
-- TOTAL_SORT_TIME                
-- TOTAL_SORTS                    
-- TOTAL_STATS_FABRICATION_TIME   
-- TOTAL_STATS_FABRICATIONS       
-- TOTAL_SYNC_RUNSTATS            
-- TOTAL_SYNC_RUNSTATS_TIME       
-- TPMON_ACC_STR                  
-- TPMON_CLIENT_APP               
-- TPMON_CLIENT_USERID            
-- TPMON_CLIENT_WKSTN             
-- UOW_ID                         
-- USER_CPU_TIME                  
-- WL_WORK_ACTION_SET_ID          
-- WL_WORK_CLASS_ID               
-- WORKLOAD_ID                    
-- WORKLOAD_OCCURRENCE_ID 
--------------------
SELECT 
 AA.PARTITION_KEY                  
,AA.ACT_EXEC_TIME                  
,AA.ACTIVATE_TIMESTAMP             
,AA.ACTIVE_COL_VECTOR_CONSUMERS_TOP
,AA.ACTIVE_HASH_GRPBYS_TOP         
,AA.ACTIVE_HASH_JOINS_TOP          
,AA.ACTIVE_OLAP_FUNCS_TOP          
,AA.ACTIVE_PEAS_TOP                
,AA.ACTIVE_PEDS_TOP                
,AA.ACTIVE_SORT_CONSUMERS_TOP      
,AA.ACTIVE_SORTS_TOP               
,AA.ACTIVITY_ID                    
,AA.ACTIVITY_SECONDARY_ID          
,AA.ACTIVITY_TYPE                  
,AA.ADDRESS                        
,AA.ADM_BYPASSED                   
,AA.ADM_RESOURCE_ACTUALS           
,AA.AGENT_ID                       
,AA.AGENTS_TOP                     
,AA.APPL_ID                        
,AA.APPL_NAME                      
,AA.ARM_CORRELATOR                 
,AA.COORD_PARTITION_NUM            
,AA.DB_WORK_ACTION_SET_ID          
,AA.DB_WORK_CLASS_ID               
,AA.DETAILS_XML                    
,AA.EFFECTIVE_QUERY_DEGREE         
,AA.ESTIMATED_RUNTIME              
,AA.ESTIMATED_SORT_CONSUMERS_TOP   
,AA.ESTIMATED_SORT_SHRHEAP_TOP     
,AA.MON_INTERVAL_ID                
,AA.NUM_REMAPS                     
,AA.PARENT_ACTIVITY_ID             
,AA.PARENT_UOW_ID                  
,AA.PARTIAL_RECORD                 
,AA.PARTITION_NUMBER               
,AA.POOL_DATA_L_READS              
,AA.POOL_DATA_P_READS              
,AA.POOL_INDEX_L_READS             
,AA.POOL_INDEX_P_READS             
,AA.POOL_TEMP_DATA_L_READS         
,AA.POOL_TEMP_DATA_P_READS         
,AA.POOL_TEMP_INDEX_L_READS        
,AA.POOL_TEMP_INDEX_P_READS        
,AA.POOL_TEMP_XDA_L_READS          
,AA.POOL_TEMP_XDA_P_READS          
,AA.POOL_XDA_L_READS               
,AA.POOL_XDA_P_READS               
,AA.PREP_TIME                      
,AA.QUERY_ACTUAL_DEGREE            
,AA.QUERY_CARD_ESTIMATE            
,AA.QUERY_COST_ESTIMATE            
,AA.QUERY_DATA_TAG_LIST            
,AA.ROWS_FETCHED                   
,AA.ROWS_MODIFIED                  
,AA.ROWS_RETURNED                  
,AA.SC_WORK_ACTION_SET_ID          
,AA.SC_WORK_CLASS_ID               
,AA.SECTION_ACTUALS                
,AA.SERVICE_SUBCLASS_NAME          
,AA.SERVICE_SUPERCLASS_NAME        
,AA.SESSION_AUTH_ID                
,AA.SORT_CONSUMER_HEAP_TOP         
,AA.SORT_CONSUMER_SHRHEAP_TOP      
,AA.SORT_HEAP_TOP                  
,AA.SORT_OVERFLOWS                 
,AA.SORT_SHRHEAP_TOP               
,AA.SQLCABC                        
,AA.SQLCAID                        
,AA.SQLCODE                        
,AA.SQLERRD1                       
,AA.SQLERRD2                       
,AA.SQLERRD3                       
,AA.SQLERRD4                       
,AA.SQLERRD5                       
,AA.SQLERRD6                       
,AA.SQLERRM                        
,AA.SQLERRP                        
,AA.SQLSTATE                       
,AA.SQLWARN                        
,AA.SYSTEM_CPU_TIME                
,AA.TIME_COMPLETED                 
,AA.TIME_CREATED                   
,AA.TIME_STARTED  
,CASE WHEN TIMESTAMPDIFF(2, CAST(AA.TIME_COMPLETED - AA.TIME_STARTED AS CHAR(22))) > 1000 -- difference timestamp en seconde et milliemes de s, en gerant overflow timestampdiff en microsec
   THEN -- avoid numeric overflow
      TIMESTAMPDIFF(2, CAST(AA.TIME_COMPLETED - AA.TIME_STARTED AS CHAR(22)))  -- sec
   ELSE
      CAST(CAST (TIMESTAMPDIFF(1, CAST(AA.TIME_COMPLETED - AA.TIME_STARTED AS CHAR(22))) AS FLOAT)/1E6 AS DECIMAL(18,3))  -- sec avec milliemes
 END AS SEC_MS
,AA.TOTAL_SORT_TIME                
,AA.TOTAL_SORTS                    
,AA.TOTAL_STATS_FABRICATION_TIME   
,AA.TOTAL_STATS_FABRICATIONS       
,AA.TOTAL_SYNC_RUNSTATS            
,AA.TOTAL_SYNC_RUNSTATS_TIME       
,AA.TPMON_ACC_STR                  
,AA.TPMON_CLIENT_APP               
,AA.TPMON_CLIENT_USERID            
,AA.TPMON_CLIENT_WKSTN             
,AA.UOW_ID                         
,AA.USER_CPU_TIME                  
,AA.WL_WORK_ACTION_SET_ID          
,AA.WL_WORK_CLASS_ID               
,AA.WORKLOAD_ID                    
,AA.WORKLOAD_OCCURRENCE_ID 
FROM WLM.ACTIVITY_ACT AA
WHERE 1=1
--and SQLCODE < 0
ORDER BY TIME_CREATED DESC
fetch first 10 row only
FOR FETCH ONLY WITH UR;

/* 2022-04 STET fx1frcore2
 PARTITION_KEY ACT_EXEC_TIME ACTIVATE_TIMESTAMP         ACTIVE_COL_VECTOR_CONSUMERS_TOP ACTIVE_HASH_GRPBYS_TOP ACTIVE_HASH_JOINS_TOP ACTIVE_OLAP_FUNCS_TOP ACTIVE_PEAS_TOP ACTIVE_PEDS_TOP ACTIVE_SORT_CONSUMERS_TOP ACTIVE_SORTS_TOP ACTIVITY_ID ACTIVITY_SECONDARY_ID ACTIVITY_TYPE ADDRESS ADM_BYPASSED ADM_RESOURCE_ACTUALS AGENT_ID AGENTS_TOP APPL_ID                      APPL_NAME          ARM_CORRELATOR COORD_PARTITION_NUM DB_WORK_ACTION_SET_ID DB_WORK_CLASS_ID DETAILS_XML                                                                                          EFFECTIVE_QUERY_DEGREE ESTIMATED_RUNTIME ESTIMATED_SORT_CONSUMERS_TOP ESTIMATED_SORT_SHRHEAP_TOP MON_INTERVAL_ID NUM_REMAPS PARENT_ACTIVITY_ID PARENT_UOW_ID PARTIAL_RECORD PARTITION_NUMBER POOL_DATA_L_READS POOL_DATA_P_READS POOL_INDEX_L_READS POOL_INDEX_P_READS POOL_TEMP_DATA_L_READS POOL_TEMP_DATA_P_READS POOL_TEMP_INDEX_L_READS POOL_TEMP_INDEX_P_READS POOL_TEMP_XDA_L_READS POOL_TEMP_XDA_P_READS POOL_XDA_L_READS POOL_XDA_P_READS PREP_TIME QUERY_ACTUAL_DEGREE QUERY_CARD_ESTIMATE QUERY_COST_ESTIMATE QUERY_DATA_TAG_LIST ROWS_FETCHED ROWS_MODIFIED ROWS_RETURNED SC_WORK_ACTION_SET_ID SC_WORK_CLASS_ID SECTION_ACTUALS SERVICE_SUBCLASS_NAME SERVICE_SUPERCLASS_NAME SESSION_AUTH_ID SORT_CONSUMER_HEAP_TOP SORT_CONSUMER_SHRHEAP_TOP SORT_HEAP_TOP SORT_OVERFLOWS SORT_SHRHEAP_TOP SQLCABC SQLCAID  SQLCODE SQLERRD1    SQLERRD2 SQLERRD3 SQLERRD4 SQLERRD5 SQLERRD6 SQLERRM                                                             SQLERRP  SQLSTATE SQLWARN     SYSTEM_CPU_TIME TIME_COMPLETED             TIME_CREATED               TIME_STARTED               SEC_MS  TOTAL_SORT_TIME TOTAL_SORTS TOTAL_STATS_FABRICATION_TIME TOTAL_STATS_FABRICATIONS TOTAL_SYNC_RUNSTATS TOTAL_SYNC_RUNSTATS_TIME TPMON_ACC_STR TPMON_CLIENT_APP              TPMON_CLIENT_USERID TPMON_CLIENT_WKSTN UOW_ID USER_CPU_TIME WL_WORK_ACTION_SET_ID WL_WORK_CLASS_ID WORKLOAD_ID WORKLOAD_OCCURRENCE_ID
 ------------- ------------- -------------------------- ------------------------------- ---------------------- --------------------- --------------------- --------------- --------------- ------------------------- ---------------- ----------- --------------------- ------------- ------- ------------ -------------------- -------- ---------- ---------------------------- ------------------ -------------- ------------------- --------------------- ---------------- ---------------------------------------------------------------------------------------------------- ---------------------- ----------------- ---------------------------- -------------------------- --------------- ---------- ------------------ ------------- -------------- ---------------- ----------------- ----------------- ------------------ ------------------ ---------------------- ---------------------- ----------------------- ----------------------- --------------------- --------------------- ---------------- ---------------- --------- ------------------- ------------------- ------------------- ------------------- ------------ ------------- ------------- --------------------- ---------------- --------------- --------------------- ----------------------- --------------- ---------------------- ------------------------- ------------- -------------- ---------------- ------- -------- ------- ----------- -------- -------- -------- -------- -------- ------------------------------------------------------------------- -------- -------- ----------- --------------- -------------------------- -------------------------- -------------------------- ------- --------------- ----------- ---------------------------- ------------------------ ------------------- ------------------------ ------------- ----------------------------- ------------------- ------------------ ------ ------------- --------------------- ---------------- ----------- ----------------------
             0        205165 2022-04-06 13:13:09.975174                               0                      0                     0                     0               0               0                         8                8           1                     0 READ_DML                         1 N                       62858          9 *LOCAL.db2frapc.220411124250 java                                                0                     0                0 3c61637469766974795f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e7...                      8               107                            1                        216               0          0                  0             0              0                0               998                 0               1814                  0                    370                      0                       0                       0                     0                     0                0                0         2                   8               27000                 187                             6559          2807           496                     0                0                 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS     DB2FRAPC                             0                        42             0              7              231     136 SQLCA       -443           0        0        0        0        0        0 EVMON_FORMAT_UE_TO_XMLa¿EVMON_FORMAT_UE_TO_XMLa¿Partial events exist. EVMONUEÃ¯Â¿Â½ 38553                          13803 2022-04-11 14:48:29.877894 2022-04-11 14:42:50.414536 2022-04-11 14:42:50.414556 339.463              23           8                            0                        0                   0                        0                                                                 10.30.14.211            2        104615                     0                0           1                 166653
             0         26388 2022-04-06 13:13:09.975174                               0                      0                     1                     0               0               0                         2                1          20                     0 READ_DML                         1 N                       62776          1 *LOCAL.db2frapc.220411124006 db2jcc_application                                  0                     0                0 3c61637469766974795f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e7...                      1            316998                            2                         36               0          0                  0             0              0                0               708                 0              10393                  0                    574                      0                       0                       0                     0                     0                0                0       226                   1                   1                 112                             1525           420           270                     0                0                 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS     WASDB2                               0                        56             0              1               71     136 SQLCA          0           0        0        0        0        0        0                                                                     SQL11050 00000                            132 2022-04-11 14:43:31.357325 2022-04-11 14:40:02.263086 2022-04-11 14:40:02.263091 209.094              13           1                            0                        0                   0                        0               jdbc/datasourceRemiseretourRR QA.TO_RR            10.30.14.211            2         12432                     0                0           1                 166584
             0         59500 2022-04-06 13:13:09.975174                               0                      0                     1                     0               0               0                         2                1          20                     0 READ_DML                         1 N                       62456          1 *LOCAL.db2frapc.220411123008 db2jcc_application                                  0                     0                0 3c61637469766974795f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e7...                      1            316998                            2                         36               0          0                  0             0              0                0              1302                 0              17285                  0                   1018                      0                       0                       0                     0                     0                0                0       226                   1                   1                 112                             2384           840           410                     0                0                 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS     WASDB2                               0                        81             0              1               96     136 SQLCA          0           0        0        0        0        0        0                                                                     SQL11050 00000                            221 2022-04-11 14:37:22.504712 2022-04-11 14:30:03.404971 2022-04-11 14:30:03.404981 439.099               2           1                            0                        0                   0                        0               jdbc/datasourceRemiseretourRR QA.TO_RR            10.30.14.211            3         20878                     0                0           1                 166333
             0         60334 2022-04-06 13:13:09.975174                               0                      0                     1                     0               0               0                         2                1          20                     0 READ_DML                         1 N                       62143          1 *LOCAL.db2frapc.220411122002 db2jcc_application                                  0                     0                0 3c61637469766974795f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e7...                      1            316998                            2                         36               0          0                  0             0              0                0              1567                 0              21141                  0                   1271                      0                       0                       0                     0                     0                0                0       226                   1                   1                 112                             2874          1080           490                     0                0                 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS     WASDB2                               0                        96             0              1              111     136 SQLCA          0           0        0        0        0        0        0                                                                     SQL11050 00000                            262 2022-04-11 14:24:31.612264 2022-04-11 14:20:02.255521 2022-04-11 14:20:02.255544 269.356               2           1                            0                        0                   0                        0               jdbc/datasourceRemiseretourRR QA.TO_RR            10.30.14.211            2         25589                     0                0           1                 166085
             0         49035 2022-04-06 13:13:09.975174                               0                      0                     1                     0               0               0                         2                1          20                     0 READ_DML                         1 N                       62008          1 *LOCAL.db2frapc.220411121506 db2jcc_application                                  0                     0                0 3c61637469766974795f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e7...                      1            316998                            2                         36               0          0                  0             0              0                0              1025                 0              13716                  0                    892                      0                       0                       0                     0                     0                0                0       226                   1                   1                 112                             2077           720           370                     0                0                 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS     WASDB2                               0                        66             0              1               81     136 SQLCA          0           0        0        0        0        0        0                                                                     SQL11050 00000                            214 2022-04-11 14:23:19.230351 2022-04-11 14:15:03.471605 2022-04-11 14:15:03.471619 495.758               2           1                            0                        0                   0                        0               jdbc/datasourceRemiseretourRR QA.TO_RR            10.30.14.211            3         16678                     0                0           1                 165965
             0         59656 2022-04-06 13:13:09.975174                               0                      0                     1                     0               0               0                         2                1          20                     0 READ_DML                         1 N                       59825          1 *LOCAL.db2frapc.220411110006 db2jcc_application                                  0                     0                0 3c61637469766974795f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e7...                      1            316998                            2                         36               0          0                  0             0              0                0              1753                 0              29231                  0                   1539                      0                       0                       0                     0                     0                0                0       226                   1                   1                 112                             3397          1335           575                     0                0                 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS     WASDB2                               0                       111             0              1              126     136 SQLCA          0           0        0        0        0        0        0                                                                     SQL11050 00000                            273 2022-04-11 13:02:20.836806 2022-04-11 13:00:18.26008  2022-04-11 13:00:18.260083 122.576               2           1                            0                        0                   0                        0               jdbc/datasourceRemiseretourRR QA.TO_RR            10.30.14.211            4         32903                     0                0           1                 164160
             0         64580 2022-04-06 13:13:09.975174                               0                      0                     1                     0               0               0                         2                1          20                     0 READ_DML                         1 N                       59555          1 *LOCAL.db2frapc.220411105008 db2jcc_application                                  0                     0                0 3c61637469766974795f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e7...                      1            316998                            2                         36               0          0                  0             0              0                0              1863                 0              31777                  0                   1539                      0                       0                       0                     0                     0                0                0       226                   1                   1                 112                             3493          1335           575                     0                0                 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS     WASDB2                               0                       121             0              1              136     136 SQLCA          0           0        0        0        0        0        0                                                                     SQL11050 00000                            141 2022-04-11 13:02:14.950164 2022-04-11 13:00:02.197575 2022-04-11 13:00:02.19758  132.752               2           1                            0                        0                   0                        0               jdbc/datasourceRemiseretourRR QA.TO_RR            10.30.14.211            4         35492                     0                0           1                 163931
             0        252540 2022-04-06 13:13:09.975174                               0                      0                     1                     0               0               0                         2                1          20                     0 READ_DML                         1 N                       59346          1 *LOCAL.db2frapc.220411104506 db2jcc_application                                  0                     0                0 3c61637469766974795f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e7...                      1            269999                            2                         36               0          0                  0             0              0                0              4376                 0              63683                  0                   3504                      0                       0                       0                     0                     0                0                0       226                   1                   1                 112                             7394          3192          1194                     0                0                 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS     WASDB2                               0                       231             0              1              246     136 SQLCA          0           0        0        0        0        0        0                                                                     SQL11050 00000                            712 2022-04-11 12:49:47.488296 2022-04-11 12:45:00.246048 2022-04-11 12:45:00.246058 287.242              12           1                            0                        0                   0                        0               jdbc/datasourceRemiseretourRR QA.TO_RR            10.30.14.211            1         72403                     0                0           1                 163802
             0        317173 2022-04-06 13:13:09.975174                               0                      0                     1                     0               0               0                         2                1          20                     0 READ_DML                         1 N                       59102          1 *LOCAL.db2frapc.220411103703 db2jcc_application                                  0                     0                0 3c61637469766974795f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e7...                      1            269999                            2                         36               0          0                  0             0              0                0              3586                 0              53273                  0                   2836                      0                       0                       0                     0                     0                0                0       226                   1                   1                 112                             6134          2562           984                     0                0                 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS     WASDB2                               0                       201             0              1              216     136 SQLCA          0           0        0        0        0        0        0                                                                     SQL11050 00000                            205 2022-04-11 12:48:36.545069 2022-04-11 12:40:22.113272 2022-04-11 12:40:22.113301 494.431              15           1                            0                        0                   0                        0               jdbc/datasourceRemiseretourRR QA.TO_RR            10.30.14.211            4         66435                     0                0           1                 163612
             0      69102831 2022-04-06 13:13:09.975174                               0                      0                     0                     0               0               0                         1                1           1                     0 READ_DML                         1 N                       50437          1 *LOCAL.db2frapc.220409101710 kuddb2                                              0                     0                0 3c61637469766974795f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e7...                      1            120744                            1                        500               0          0                  0             0              0                0                 0                 0                  0                  0                     11                      0                       0                       0                     0                     0                0                0         2                   1                1000                   1                                0             0             8                     0                0                 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS     ITMADMIN                             0                       504             0              0              504     136 SQLCA        100 -2147221503        1        0        0        0        0                                                                     SQLRI01F 02000                           5207 2022-04-09 12:18:16.909232 2022-04-09 12:17:07.805756 2022-04-09 12:17:07.805776  69.103               0           1                            0                        0                   0                        0 DB2ITMA                                                         fx1frcore2              1         51438                     0                0           1                  98601
*/




--------------------
SELECT 
 AA.APPL_ID
,AA.UOW_ID
,AA.ACTIVITY_ID
,AA.ACTIVITY_SECONDARY_ID
-- AA.PARTITION_KEY 
,AA.ACT_EXEC_TIME 
,AA.ACTIVATE_TIMESTAMP    
--,AA.ACTIVE_COL_VECTOR_CONSUMERS_TOP
--,AA.ACTIVE_HASH_GRPBYS_TOP
--,AA.ACTIVE_HASH_JOINS_TOP
--,AA.ACTIVE_OLAP_FUNCS_TOP
--,AA.ACTIVE_PEAS_TOP
--,AA.ACTIVE_PEDS_TOP
,AA.ACTIVE_SORT_CONSUMERS_TOP
,AA.ACTIVE_SORTS_TOP
,AA.ACTIVITY_TYPE
,AA.ADDRESS
--,AA.ADM_BYPASSED
--,AA.ADM_RESOURCE_ACTUALS
,AA.AGENT_ID
,AA.AGENTS_TOP
,AA.APPL_NAME
--,AA.ARM_CORRELATOR
--,AA.COORD_PARTITION_NUM
--,AA.DB_WORK_ACTION_SET_ID
--,AA.DB_WORK_CLASS_ID
--,AA.DETAILS_XML     
FROM WLM.ACTIVITY_ACT AA
WHERE 1=1
--and SQLCODE < 0
  ORDER BY ACT_EXEC_TIME DESC
-- ORDER BY TIME_CREATED DESC
fetch first 10 row only
FOR FETCH ONLY WITH UR;

/*
APPL_ID                      UOW_ID ACTIVITY_ID ACTIVITY_SECONDARY_ID ACT_EXEC_TIME ACTIVATE_TIMESTAMP         ACTIVE_SORT_CONSUMERS_TOP ACTIVE_SORTS_TOP ACTIVITY_TYPE ADDRESS AGENT_ID AGENTS_TOP APPL_NAME
 ---------------------------- ------ ----------- --------------------- ------------- -------------------------- ------------------------- ---------------- ------------- ------- -------- ---------- ------------------
 *LOCAL.db2frapc.210929201814      1           1                     0      60545574 2021-09-24 15:04:03.954826                         1                1 READ_DML                 12047          1 kuddb2
 *LOCAL.db2frapc.210928201810      1           1                     0      57934243 2021-09-24 15:04:03.954826                         1                1 READ_DML                 26026          1 kuddb2
 *LOCAL.db2frapc.210925101728      1           1                     0      50758722 2021-09-24 15:04:03.954826                         1                1 READ_DML                 38739          1 kuddb2
*/


SELECT 
SQLCODE, count(*) as NB 
FROM WLM.ACTIVITY_ACT
WHERE 1=1
GROUP BY SQLCODE
ORDER BY 2 DESC
fetch first 100 row only
FOR FETCH ONLY WITH UR;

--------------------
-- #19_53 ACTIVITIES monitor tables : ACTIVITYSTMT
-- ACTIVITYSTMT Statement information for activities that are statements.
-- KEY: APPL_ID, UOW_ID, ACTIVITY_ID, ACTIVITY_SECONDARY_ID
--------------------
SELECT 
 AS.*
FROM WLM.ACTIVITYSTMT_ACT AS AS
WHERE 1=1
order by AS.APPL_ID DESC, AS.UOW_ID, AS.ACTIVITY_ID, AS.ACTIVITY_SECONDARY_ID 
fetch first 10 row only
FOR FETCH ONLY WITH UR;

SELECT 
-- AS.PARTITION_KEY 
 AS.ACTIVATE_TIMESTAMP
,AS.APPL_ID 
,AS.UOW_ID
,AS.ACTIVITY_ID 
,AS.ACTIVITY_SECONDARY_ID 
--,AS.COMP_ENV_DESC 
--,AS.CREATOR 
--,AS.EFF_STMT_TEXT 
--,AS.EXECUTABLE_ID 
--,AS.NUM_ROUTINES 
--,AS.PACKAGE_NAME 
--,AS.PACKAGE_VERSION_ID 
--,AS.PARTITION_NUMBER -- This element is only used in the target SQL tables by write-to-table event monitors in a partitioned database environment or Db2 pureScale environment.
--,AS.PLANID 
--,AS.ROUTINE_ID 
--,AS.SECTION_ENV 
--,AS.SECTION_NUMBER -- Internal section number in the package for a static SQL statement.
--,AS.SEMANTIC_ENV_ID 
,AS.STMT_FIRST_USE_TIME 
--,AS.STMT_INVOCATION_ID 
,AS.STMT_ISOLATION 
,AS.STMT_LAST_USE_TIME 
--,AS.STMT_LOCK_TIMEOUT 
--,AS.STMT_NEST_LEVEL 
--,AS.STMT_PKGCACHE_ID 
--,AS.STMT_QUERY_ID 
--,AS.STMT_SOURCE_ID 
,AS.STMT_TEXT 
,AS.STMT_TYPE -- 1 Static, 2 Dynamic, 3 No_SQL
--,AS.STMTID 
--,AS.STMTNO 
FROM WLM.ACTIVITYSTMT_ACT AS AS
WHERE 1=1
order by ACTIVATE_TIMESTAMP DESC
fetch first 100 row only
FOR FETCH ONLY WITH UR;

SELECT 
 AS.ACTIVATE_TIMESTAMP
,AS.APPL_ID 
,AS.UOW_ID
,AS.ACTIVITY_ID 
,AS.ACTIVITY_SECONDARY_ID 
,AS.SECTION_NUMBER 
,AS.STMT_FIRST_USE_TIME 
,AS.STMT_ISOLATION 
,AS.STMT_LAST_USE_TIME 
,AS.STMT_TEXT 
,AS.STMT_TYPE 
FROM WLM.ACTIVITYSTMT_ACT AS AS
WHERE 1=1
order by AS.APPL_ID DESC, AS.UOW_ID, AS.ACTIVITY_ID, AS.ACTIVITY_SECONDARY_ID 
fetch first 100 row only
FOR FETCH ONLY WITH UR;

/*
ACTIVATE_TIMESTAMP         APPL_ID                         UOW_ID ACTIVITY_ID ACTIVITY_SECONDARY_ID SECTION_NUMBER STMT_FIRST_USE_TIME        STMT_ISOLATION STMT_LAST_USE_TIME         STMT_TEXT                                                                                            STMT_TYPE
 -------------------------- ------------------------------- ------ ----------- --------------------- -------------- -------------------------- -------------- -------------------------- ---------------------------------------------------------------------------------------------------- ---------
 2021-09-24 15:04:03.954826 10.30.8.6.62152.210929102902         1           1                     0              1 2021-09-29 12:29:01.498262              1 2021-09-29 12:29:01.547304 SELECT   * FROM  WLM.ACTIVITYSTMT_ACT  WHERE 1=1  order by ACTIVATE_TIMESTAMP DESC  fetch first 1...         2
 2021-09-24 15:04:03.954826 10.30.8.6.53566.210928144904         1           1                     0              1 2021-09-28 16:49:02.895636              1 2021-09-28 16:49:02.933474 SELECT   * FROM  WLM.ACTIVITYSTMT_ACT  WHERE 1=1  order by ACTIVATE_TIMESTAMP DESC  fetch first 1...         2
 2021-09-24 15:04:03.954826 10.30.8.6.51658.210929132235         1           1                     0              1 2021-09-29 15:22:32.970242              1 2021-09-29 15:22:33.09461  SELECT    AS.PARTITION_KEY   ,AS.ACTIVATE_TIMESTAMP   ,AS.ACTIVITY_ID   ,AS.ACTIVITY_SECONDARY_ID...         2
 2021-09-24 15:04:03.954826 10.30.14.212.65183.210926214541      1         582                     0             29 2021-09-26 23:45:23.473545              2 2021-09-26 23:45:24.861741 SELECT A.OID, A.TECHUSERNAME, A.TECHCOMPONENTID, A.TECHTIMESTAMP, A.CODE, A.TYPECOMPOSANT, A.OIDD...         2
*/

SELECT 
AS.* 
FROM WLM.ACTIVITYSTMT_ACT AS AS
WHERE 1=1
order by ACTIVATE_TIMESTAMP DESC
fetch first 100 row only
FOR FETCH ONLY WITH UR;

-- PARTITION_KEY ACTIVATE_TIMESTAMP         ACTIVITY_ID ACTIVITY_SECONDARY_ID APPL_ID                      COMP_ENV_DESC                                                                                        CREATOR  EFF_STMT_TEXT EXECUTABLE_ID                                                    NUM_ROUTINES PACKAGE_NAME PACKAGE_VERSION_ID PARTITION_NUMBER PLANID               ROUTINE_ID SECTION_ENV SECTION_NUMBER SEMANTIC_ENV_ID      STMT_FIRST_USE_TIME        STMT_INVOCATION_ID STMT_ISOLATION STMT_LAST_USE_TIME         STMT_LOCK_TIMEOUT STMT_NEST_LEVEL STMT_PKGCACHE_ID STMT_QUERY_ID   STMT_SOURCE_ID STMT_TEXT                                                                                            STMT_TYPE STMTID               STMTNO UOW_ID
-- ------------- -------------------------- ----------- --------------------- ---------------------------- ---------------------------------------------------------------------------------------------------- -------- ------------- ---------------------------------------------------------------- ------------ ------------ ------------------ ---------------- -------------------- ---------- ----------- -------------- -------------------- -------------------------- ------------------ -------------- -------------------------- ----------------- --------------- ---------------- --------------- -------------- ---------------------------------------------------------------------------------------------------- --------- -------------------- ------ ------
--             0 2021-09-24 15:04:03.954826         285                     0 *LOCAL.db2frapc.210927083917 47454e5f434d504c000000010000002000000388000000000000000000000000000000010000000400000220000000000... NULLID                 000000010000000000000000000001c700000086000120210924180138680758            0 DB2L2O1Z                                       0  5276629382000090029          0                        134  6744720554772818669 2021-09-27 10:39:15.066236                  0              1 2021-09-27 10:39:15.06651                300               0                0               0              0 DECLARE SEQ_SYN CURSOR FOR            with iv (seqname, seqschema, base_seqname, base_seqschema, ...         1  2544163461529076934      0      6
--             0 2021-09-24 15:04:03.954826           1                     0 *LOCAL.db2frapc.210924140121 47454e5f434d504c0000000100000021000003a0000000000000000000000000000000010000000400000230000044440... NULLID                 00000001000000000000000000000c4700000000000220210924160123530356           60 SYSSH100                                       0  3931614182816022564          0                          1 -6427881906998419424 2021-09-24 16:01:23.320963                  0              1 2021-09-24 16:01:23.320963               300               0       4302897152               0              0 /* IBM_DSMTOP */ with unicode_fix(x) as (select null from sysibm.sysdummy1),    tot_time_tab(c1,c...         2  6220059956192766108      1     17

--------------------
-- #19_54 ACTIVITIES monitor tables : ACTIVITYMETRICS
-- ACTIVITYMETRICS 	Activities metrics.
-- si colonnes a  partir de PARTITION_NUMBER a  blanc, verifier si pas pb d'affichage data studio, passer en resultat tableau
-- KEY: APPL_ID, UOW_ID, ACTIVITY_ID, ACTIVITY_SECONDARY_ID
--------------------
SELECT 
 --AM.PARTITION_KEY
 AM.ACTIVATE_TIMESTAMP
,AM.ACTIVITY_ID
,AM.ACTIVITY_SECONDARY_ID
,AM.APPL_ID
,AM.PARTITION_NUMBER
,AM.UOW_ID
--,AM.WLM_QUEUE_TIME_TOTAL
--,AM.WLM_QUEUE_ASSIGNMENTS_TOTAL
--,AM.FCM_TQ_RECV_WAIT_TIME
--,AM.FCM_MESSAGE_RECV_WAIT_TIME
--,AM.FCM_TQ_SEND_WAIT_TIME
--,AM.FCM_MESSAGE_SEND_WAIT_TIME
,AM.LOCK_WAIT_TIME  -- ms
,AM.LOCK_WAITS
,AM.DIRECT_READ_TIME
,AM.DIRECT_READ_REQS
,AM.DIRECT_WRITE_TIME
,AM.DIRECT_WRITE_REQS
,AM.LOG_BUFFER_WAIT_TIME
,AM.NUM_LOG_BUFFER_FULL
,AM.LOG_DISK_WAIT_TIME
,AM.LOG_DISK_WAITS_TOTAL
,AM.POOL_WRITE_TIME
,AM.POOL_READ_TIME
--,AM.AUDIT_FILE_WRITE_WAIT_TIME
--,AM.AUDIT_FILE_WRITES_TOTAL
--,AM.AUDIT_SUBSYSTEM_WAIT_TIME
--,AM.AUDIT_SUBSYSTEM_WAITS_TOTAL
--,AM.DIAGLOG_WRITE_WAIT_TIME
--,AM.DIAGLOG_WRITES_TOTAL
--,AM.FCM_SEND_WAIT_TIME
--,AM.FCM_RECV_WAIT_TIME
,AM.TOTAL_ACT_WAIT_TIME
,AM.TOTAL_SECTION_SORT_PROC_TIME
,AM.TOTAL_SECTION_SORTS
,AM.TOTAL_SECTION_SORT_TIME
,AM.TOTAL_ACT_TIME
,AM.ROWS_READ
,AM.ROWS_MODIFIED
,AM.POOL_DATA_L_READS
,AM.POOL_INDEX_L_READS
,AM.POOL_TEMP_DATA_L_READS
,AM.POOL_TEMP_INDEX_L_READS
--,AM.POOL_XDA_L_READS
--,AM.POOL_TEMP_XDA_L_READS
,AM.TOTAL_CPU_TIME
,AM.POOL_DATA_P_READS
,AM.POOL_TEMP_DATA_P_READS
--,AM.POOL_XDA_P_READS
--,AM.POOL_TEMP_XDA_P_READS
,AM.POOL_INDEX_P_READS
,AM.POOL_TEMP_INDEX_P_READS
,AM.POOL_DATA_WRITES
--,AM.POOL_XDA_WRITES
,AM.POOL_INDEX_WRITES
,AM.DIRECT_READS
,AM.DIRECT_WRITES
,AM.ROWS_RETURNED
,AM.DEADLOCKS
,AM.LOCK_TIMEOUTS
,AM.LOCK_ESCALS
--,AM.FCM_SENDS_TOTAL
--,AM.FCM_RECVS_TOTAL
--,AM.FCM_SEND_VOLUME
--,AM.FCM_RECV_VOLUME
--,AM.FCM_MESSAGE_SENDS_TOTAL
--,AM.FCM_MESSAGE_RECVS_TOTAL
--,AM.FCM_MESSAGE_SEND_VOLUME
--,AM.FCM_MESSAGE_RECV_VOLUME
--,AM.FCM_TQ_SENDS_TOTAL
--,AM.FCM_TQ_RECVS_TOTAL
--,AM.FCM_TQ_SEND_VOLUME
--,AM.FCM_TQ_RECV_VOLUME
--,AM.TQ_TOT_SEND_SPILLS
--,AM.POST_THRESHOLD_SORTS
--,AM.POST_SHRTHRESHOLD_SORTS
,AM.SORT_OVERFLOWS
,AM.AUDIT_EVENTS_TOTAL
,AM.TOTAL_SORTS
,AM.STMT_EXEC_TIME
,AM.COORD_STMT_EXEC_TIME
--,AM.TOTAL_ROUTINE_NON_SECT_PROC_TIME
--,AM.TOTAL_ROUTINE_NON_SECT_TIME
--,AM.TOTAL_SECTION_PROC_TIME
--,AM.TOTAL_APP_SECTION_EXECUTIONS
,AM.TOTAL_SECTION_TIME
--,AM.TOTAL_ROUTINE_USER_CODE_PROC_TIME
--,AM.TOTAL_ROUTINE_USER_CODE_TIME
,AM.TOTAL_ROUTINE_TIME
,AM.THRESH_VIOLATIONS
,AM.NUM_LW_THRESH_EXCEEDED
,AM.TOTAL_ROUTINE_INVOCATIONS
,AM.LOCK_WAIT_TIME_GLOBAL
,AM.LOCK_WAITS_GLOBAL
,AM.RECLAIM_WAIT_TIME
--,AM.SPACEMAPPAGE_RECLAIM_WAIT_TIME
,AM.LOCK_TIMEOUTS_GLOBAL
,AM.LOCK_ESCALS_MAXLOCKS
,AM.LOCK_ESCALS_LOCKLIST
,AM.LOCK_ESCALS_GLOBAL
--,AM.CF_WAIT_TIME
--,AM.CF_WAITS
,AM.POOL_DATA_GBP_L_READS
,AM.POOL_DATA_GBP_P_READS
,AM.POOL_DATA_LBP_PAGES_FOUND
,AM.POOL_DATA_GBP_INVALID_PAGES
,AM.POOL_INDEX_GBP_L_READS
,AM.POOL_INDEX_GBP_P_READS
,AM.POOL_INDEX_LBP_PAGES_FOUND
,AM.POOL_INDEX_GBP_INVALID_PAGES
--,AM.POOL_XDA_GBP_L_READS
--,AM.POOL_XDA_GBP_P_READS
--,AM.POOL_XDA_LBP_PAGES_FOUND
--,AM.POOL_XDA_GBP_INVALID_PAGES
,AM.EVMON_WAIT_TIME
,AM.EVMON_WAITS_TOTAL
,AM.TOTAL_EXTENDED_LATCH_WAIT_TIME
,AM.TOTAL_EXTENDED_LATCH_WAITS
,AM.TOTAL_DISP_RUN_QUEUE_TIME
--,AM.POOL_QUEUED_ASYNC_DATA_REQS
--,AM.POOL_QUEUED_ASYNC_INDEX_REQS
--,AM.POOL_QUEUED_ASYNC_XDA_REQS
--,AM.POOL_QUEUED_ASYNC_TEMP_DATA_REQS
--,AM.POOL_QUEUED_ASYNC_TEMP_INDEX_REQS
--,AM.POOL_QUEUED_ASYNC_TEMP_XDA_REQS
--,AM.POOL_QUEUED_ASYNC_OTHER_REQS
--,AM.POOL_QUEUED_ASYNC_DATA_PAGES
--,AM.POOL_QUEUED_ASYNC_INDEX_PAGES
--,AM.POOL_QUEUED_ASYNC_XDA_PAGES
--,AM.POOL_QUEUED_ASYNC_TEMP_DATA_PAGES
--,AM.POOL_QUEUED_ASYNC_TEMP_INDEX_PAGES
--,AM.POOL_QUEUED_ASYNC_TEMP_XDA_PAGES
,AM.POOL_FAILED_ASYNC_DATA_REQS
,AM.POOL_FAILED_ASYNC_INDEX_REQS
,AM.POOL_FAILED_ASYNC_XDA_REQS
,AM.POOL_FAILED_ASYNC_TEMP_DATA_REQS
,AM.POOL_FAILED_ASYNC_TEMP_INDEX_REQS
,AM.POOL_FAILED_ASYNC_TEMP_XDA_REQS
,AM.POOL_FAILED_ASYNC_OTHER_REQS
--,AM.TOTAL_PEDS
--,AM.DISABLED_PEDS
--,AM.POST_THRESHOLD_PEDS
--,AM.TOTAL_PEAS
--,AM.POST_THRESHOLD_PEAS
,AM.TQ_SORT_HEAP_REQUESTS
,AM.TQ_SORT_HEAP_REJECTIONS
,AM.PREFETCH_WAIT_TIME
,AM.PREFETCH_WAITS
,AM.POOL_DATA_GBP_INDEP_PAGES_FOUND_IN_LBP
,AM.POOL_INDEX_GBP_INDEP_PAGES_FOUND_IN_LBP
---,AM.POOL_XDA_GBP_INDEP_PAGES_FOUND_IN_LBP
--,AM.FCM_TQ_RECV_WAITS_TOTAL
--,AM.FCM_MESSAGE_RECV_WAITS_TOTAL
--,AM.FCM_TQ_SEND_WAITS_TOTAL
--,AM.FCM_MESSAGE_SEND_WAITS_TOTAL
--,AM.FCM_SEND_WAITS_TOTAL
--,AM.FCM_RECV_WAITS_TOTAL
--,AM.IDA_SEND_WAIT_TIME
--,AM.IDA_SENDS_TOTAL
--,AM.IDA_SEND_VOLUME
--,AM.IDA_RECV_WAIT_TIME
--,AM.IDA_RECVS_TOTAL
--,AM.IDA_RECV_VOLUME
,AM.ROWS_DELETED
,AM.ROWS_INSERTED
,AM.ROWS_UPDATED
,AM.TOTAL_HASH_JOINS
,AM.TOTAL_HASH_LOOPS
,AM.HASH_JOIN_OVERFLOWS
,AM.HASH_JOIN_SMALL_OVERFLOWS
,AM.POST_SHRTHRESHOLD_HASH_JOINS
,AM.TOTAL_OLAP_FUNCS
,AM.OLAP_FUNC_OVERFLOWS
,AM.INT_ROWS_DELETED
,AM.INT_ROWS_INSERTED
,AM.INT_ROWS_UPDATED
,AM.COMM_EXIT_WAIT_TIME
,AM.COMM_EXIT_WAITS
,AM.POOL_COL_L_READS
,AM.POOL_TEMP_COL_L_READS
,AM.POOL_COL_P_READS
,AM.POOL_TEMP_COL_P_READS
,AM.POOL_COL_LBP_PAGES_FOUND
,AM.POOL_COL_WRITES
,AM.POOL_COL_GBP_L_READS
,AM.POOL_COL_GBP_P_READS
,AM.POOL_COL_GBP_INVALID_PAGES
,AM.POOL_COL_GBP_INDEP_PAGES_FOUND_IN_LBP
--,AM.POOL_QUEUED_ASYNC_COL_REQS
--,AM.POOL_QUEUED_ASYNC_TEMP_COL_REQS
--,AM.POOL_QUEUED_ASYNC_COL_PAGES
--,AM.POOL_QUEUED_ASYNC_TEMP_COL_PAGES
--,AM.POOL_FAILED_ASYNC_COL_REQS
--,AM.POOL_FAILED_ASYNC_TEMP_COL_REQS
,AM.TOTAL_COL_PROC_TIME
,AM.TOTAL_COL_EXECUTIONS
,AM.TOTAL_COL_TIME
,AM.POST_THRESHOLD_HASH_JOINS
--,AM.POOL_CACHING_TIER_PAGE_READ_TIME
--,AM.POOL_CACHING_TIER_PAGE_WRITE_TIME
--,AM.POOL_DATA_CACHING_TIER_L_READS
--,AM.POOL_INDEX_CACHING_TIER_L_READS
--,AM.POOL_XDA_CACHING_TIER_L_READS
--,AM.POOL_COL_CACHING_TIER_L_READS
--,AM.POOL_DATA_CACHING_TIER_PAGE_WRITES
--,AM.POOL_INDEX_CACHING_TIER_PAGE_WRITES
--,AM.POOL_XDA_CACHING_TIER_PAGE_WRITES
--,AM.POOL_COL_CACHING_TIER_PAGE_WRITES
--,AM.POOL_DATA_CACHING_TIER_PAGE_UPDATES
--,AM.POOL_INDEX_CACHING_TIER_PAGE_UPDATES
--,AM.POOL_XDA_CACHING_TIER_PAGE_UPDATES
--,AM.POOL_COL_CACHING_TIER_PAGE_UPDATES
--,AM.POOL_DATA_CACHING_TIER_PAGES_FOUND
--,AM.POOL_INDEX_CACHING_TIER_PAGES_FOUND
--,AM.POOL_XDA_CACHING_TIER_PAGES_FOUND
--,AM.POOL_COL_CACHING_TIER_PAGES_FOUND
--,AM.POOL_DATA_CACHING_TIER_GBP_INVALID_PAGES
--,AM.POOL_INDEX_CACHING_TIER_GBP_INVALID_PAGES
--,AM.POOL_XDA_CACHING_TIER_GBP_INVALID_PAGES
--,AM.POOL_COL_CACHING_TIER_GBP_INVALID_PAGES
--,AM.POOL_DATA_CACHING_TIER_GBP_INDEP_PAGES_FOUND
--,AM.POOL_INDEX_CACHING_TIER_GBP_INDEP_PAGES_FOUND
--,AM.POOL_XDA_CACHING_TIER_GBP_INDEP_PAGES_FOUND
--,AM.POOL_COL_CACHING_TIER_GBP_INDEP_PAGES_FOUND
,AM.TOTAL_HASH_GRPBYS
,AM.HASH_GRPBY_OVERFLOWS
--,AM.POST_THRESHOLD_HASH_GRPBYS
--,AM.POST_THRESHOLD_OLAP_FUNCS
--,AM.POST_THRESHOLD_COL_VECTOR_CONSUMERS
--,AM.TOTAL_COL_VECTOR_CONSUMERS
,AM.TOTAL_INDEX_BUILD_PROC_TIME
,AM.TOTAL_INDEXES_BUILT
,AM.TOTAL_INDEX_BUILD_TIME
--,AM.EXT_TABLE_RECV_WAIT_TIME
--,AM.EXT_TABLE_RECVS_TOTAL
--,AM.EXT_TABLE_RECV_VOLUME
--,AM.EXT_TABLE_READ_VOLUME
--,AM.EXT_TABLE_SEND_WAIT_TIME
--,AM.EXT_TABLE_SENDS_TOTAL
--,AM.EXT_TABLE_SEND_VOLUME
--,AM.EXT_TABLE_WRITE_VOLUME
--,AM.COL_VECTOR_CONSUMER_OVERFLOWS
--,AM.TOTAL_COL_SYNOPSIS_PROC_TIME
--,AM.TOTAL_COL_SYNOPSIS_EXECUTIONS
--,AM.TOTAL_COL_SYNOPSIS_TIME
--,AM.COL_SYNOPSIS_ROWS_INSERTED
--,AM.LOB_PREFETCH_WAIT_TIME
--,AM.LOB_PREFETCH_REQS
--,AM.FED_ROWS_DELETED
--,AM.FED_ROWS_INSERTED
--,AM.FED_ROWS_UPDATED
--,AM.FED_ROWS_READ
--,AM.FED_WAIT_TIME
--,AM.FED_WAITS_TOTAL
,AM.ADM_OVERFLOWS
--,AM.ADM_BYPASS_ACT_TOTAL
FROM WLM.ACTIVITYMETRICS_ACT AM
WHERE 1=1
--and DIRECT_WRITE_REQS is not null
ORDER BY ACTIVATE_TIMESTAMP DESC
--ORDER BY TOTAL_CPU_TIME DESC
fetch first 10 row only
FOR FETCH ONLY WITH UR;

-- colonnes principales
SELECT 
 AM.ACTIVATE_TIMESTAMP
,AM.APPL_ID
,AM.UOW_ID
,AM.ACTIVITY_ID
,AM.ACTIVITY_SECONDARY_ID
,AM.PARTITION_NUMBER
,AM.LOCK_WAIT_TIME
,AM.LOCK_WAITS
,AM.DIRECT_READ_TIME
,AM.DIRECT_READ_REQS
,AM.DIRECT_WRITE_TIME
,AM.DIRECT_WRITE_REQS
,AM.LOG_BUFFER_WAIT_TIME
,AM.NUM_LOG_BUFFER_FULL
,AM.LOG_DISK_WAIT_TIME
,AM.LOG_DISK_WAITS_TOTAL
,AM.POOL_WRITE_TIME
,AM.POOL_READ_TIME
,AM.TOTAL_ACT_WAIT_TIME
,AM.TOTAL_SECTION_SORT_PROC_TIME
,AM.TOTAL_SECTION_SORTS
,AM.TOTAL_SECTION_SORT_TIME
,AM.TOTAL_ACT_TIME
,AM.ROWS_READ
,AM.ROWS_MODIFIED
,AM.POOL_DATA_L_READS
,AM.POOL_INDEX_L_READS
,AM.POOL_TEMP_DATA_L_READS
,AM.POOL_TEMP_INDEX_L_READS
,AM.TOTAL_CPU_TIME
,AM.POOL_DATA_P_READS
,AM.POOL_TEMP_DATA_P_READS
,AM.POOL_INDEX_P_READS
,AM.POOL_TEMP_INDEX_P_READS
,AM.POOL_DATA_WRITES
,AM.POOL_INDEX_WRITES
,AM.DIRECT_READS
,AM.DIRECT_WRITES
,AM.ROWS_RETURNED
,AM.DEADLOCKS
,AM.LOCK_TIMEOUTS
,AM.LOCK_ESCALS
,AM.SORT_OVERFLOWS
,AM.AUDIT_EVENTS_TOTAL
,AM.TOTAL_SORTS
,AM.STMT_EXEC_TIME
,AM.COORD_STMT_EXEC_TIME
,AM.TOTAL_SECTION_TIME
,AM.TOTAL_ROUTINE_TIME
,AM.THRESH_VIOLATIONS
,AM.NUM_LW_THRESH_EXCEEDED
,AM.TOTAL_ROUTINE_INVOCATIONS
,AM.LOCK_WAIT_TIME_GLOBAL
,AM.LOCK_WAITS_GLOBAL
,AM.RECLAIM_WAIT_TIME
,AM.LOCK_TIMEOUTS_GLOBAL
,AM.LOCK_ESCALS_MAXLOCKS
,AM.LOCK_ESCALS_LOCKLIST
,AM.LOCK_ESCALS_GLOBAL
,AM.POOL_DATA_GBP_L_READS
,AM.POOL_DATA_GBP_P_READS
,AM.POOL_DATA_LBP_PAGES_FOUND
,AM.POOL_DATA_GBP_INVALID_PAGES
,AM.POOL_INDEX_GBP_L_READS
,AM.POOL_INDEX_GBP_P_READS
,AM.POOL_INDEX_LBP_PAGES_FOUND
,AM.POOL_INDEX_GBP_INVALID_PAGES
,AM.EVMON_WAIT_TIME
,AM.EVMON_WAITS_TOTAL
,AM.TOTAL_EXTENDED_LATCH_WAIT_TIME
,AM.TOTAL_EXTENDED_LATCH_WAITS
,AM.TOTAL_DISP_RUN_QUEUE_TIME
,AM.POOL_FAILED_ASYNC_DATA_REQS
,AM.POOL_FAILED_ASYNC_INDEX_REQS
,AM.POOL_FAILED_ASYNC_XDA_REQS
,AM.POOL_FAILED_ASYNC_TEMP_DATA_REQS
,AM.POOL_FAILED_ASYNC_TEMP_INDEX_REQS
,AM.POOL_FAILED_ASYNC_TEMP_XDA_REQS
,AM.POOL_FAILED_ASYNC_OTHER_REQS
,AM.TQ_SORT_HEAP_REQUESTS
,AM.TQ_SORT_HEAP_REJECTIONS
,AM.PREFETCH_WAIT_TIME
,AM.PREFETCH_WAITS
,AM.POOL_DATA_GBP_INDEP_PAGES_FOUND_IN_LBP
,AM.POOL_INDEX_GBP_INDEP_PAGES_FOUND_IN_LBP
,AM.ROWS_DELETED
,AM.ROWS_INSERTED
,AM.ROWS_UPDATED
,AM.TOTAL_HASH_JOINS
,AM.TOTAL_HASH_LOOPS
,AM.HASH_JOIN_OVERFLOWS
,AM.HASH_JOIN_SMALL_OVERFLOWS
,AM.POST_SHRTHRESHOLD_HASH_JOINS
,AM.TOTAL_OLAP_FUNCS
,AM.OLAP_FUNC_OVERFLOWS
,AM.INT_ROWS_DELETED
,AM.INT_ROWS_INSERTED
,AM.INT_ROWS_UPDATED
,AM.COMM_EXIT_WAIT_TIME
,AM.COMM_EXIT_WAITS
,AM.POOL_COL_L_READS
,AM.POOL_TEMP_COL_L_READS
,AM.POOL_COL_P_READS
,AM.POOL_TEMP_COL_P_READS
,AM.POOL_COL_LBP_PAGES_FOUND
,AM.POOL_COL_WRITES
,AM.POOL_COL_GBP_L_READS
,AM.POOL_COL_GBP_P_READS
,AM.POOL_COL_GBP_INVALID_PAGES
,AM.POOL_COL_GBP_INDEP_PAGES_FOUND_IN_LBP
,AM.TOTAL_COL_PROC_TIME
,AM.TOTAL_COL_EXECUTIONS
,AM.TOTAL_COL_TIME
,AM.POST_THRESHOLD_HASH_JOINS
,AM.TOTAL_HASH_GRPBYS
,AM.HASH_GRPBY_OVERFLOWS
,AM.TOTAL_INDEX_BUILD_PROC_TIME
,AM.TOTAL_INDEXES_BUILT
,AM.TOTAL_INDEX_BUILD_TIME
,AM.ADM_OVERFLOWS
FROM WLM.ACTIVITYMETRICS_ACT AM
WHERE 1=1
ORDER BY ACTIVATE_TIMESTAMP DESC
fetch first 10 row only
FOR FETCH ONLY WITH UR;

/*
 ACTIVATE_TIMESTAMP         ACTIVITY_ID ACTIVITY_SECONDARY_ID APPL_ID                      PARTITION_NUMBER UOW_ID LOCK_WAIT_TIME LOCK_WAITS DIRECT_READ_TIME DIRECT_READ_REQS DIRECT_WRITE_TIME DIRECT_WRITE_REQS LOG_BUFFER_WAIT_TIME NUM_LOG_BUFFER_FULL LOG_DISK_WAIT_TIME LOG_DISK_WAITS_TOTAL POOL_WRITE_TIME POOL_READ_TIME TOTAL_ACT_WAIT_TIME TOTAL_SECTION_SORT_PROC_TIME TOTAL_SECTION_SORTS TOTAL_SECTION_SORT_TIME TOTAL_ACT_TIME ROWS_READ ROWS_MODIFIED POOL_DATA_L_READS POOL_INDEX_L_READS POOL_TEMP_DATA_L_READS POOL_TEMP_INDEX_L_READS TOTAL_CPU_TIME POOL_DATA_P_READS POOL_TEMP_DATA_P_READS POOL_INDEX_P_READS POOL_TEMP_INDEX_P_READS POOL_DATA_WRITES POOL_INDEX_WRITES DIRECT_READS DIRECT_WRITES ROWS_RETURNED DEADLOCKS LOCK_TIMEOUTS LOCK_ESCALS SORT_OVERFLOWS AUDIT_EVENTS_TOTAL TOTAL_SORTS STMT_EXEC_TIME COORD_STMT_EXEC_TIME TOTAL_SECTION_TIME TOTAL_ROUTINE_TIME THRESH_VIOLATIONS NUM_LW_THRESH_EXCEEDED TOTAL_ROUTINE_INVOCATIONS LOCK_WAIT_TIME_GLOBAL LOCK_WAITS_GLOBAL RECLAIM_WAIT_TIME LOCK_TIMEOUTS_GLOBAL LOCK_ESCALS_MAXLOCKS LOCK_ESCALS_LOCKLIST LOCK_ESCALS_GLOBAL POOL_DATA_GBP_L_READS POOL_DATA_GBP_P_READS POOL_DATA_LBP_PAGES_FOUND POOL_DATA_GBP_INVALID_PAGES POOL_INDEX_GBP_L_READS POOL_INDEX_GBP_P_READS POOL_INDEX_LBP_PAGES_FOUND POOL_INDEX_GBP_INVALID_PAGES EVMON_WAIT_TIME EVMON_WAITS_TOTAL TOTAL_EXTENDED_LATCH_WAIT_TIME TOTAL_EXTENDED_LATCH_WAITS TOTAL_DISP_RUN_QUEUE_TIME POOL_FAILED_ASYNC_DATA_REQS POOL_FAILED_ASYNC_INDEX_REQS POOL_FAILED_ASYNC_XDA_REQS POOL_FAILED_ASYNC_TEMP_DATA_REQS POOL_FAILED_ASYNC_TEMP_INDEX_REQS POOL_FAILED_ASYNC_TEMP_XDA_REQS POOL_FAILED_ASYNC_OTHER_REQS TQ_SORT_HEAP_REQUESTS TQ_SORT_HEAP_REJECTIONS PREFETCH_WAIT_TIME PREFETCH_WAITS POOL_DATA_GBP_INDEP_PAGES_FOUND_IN_LBP POOL_INDEX_GBP_INDEP_PAGES_FOUND_IN_LBP ROWS_DELETED ROWS_INSERTED ROWS_UPDATED TOTAL_HASH_JOINS TOTAL_HASH_LOOPS HASH_JOIN_OVERFLOWS HASH_JOIN_SMALL_OVERFLOWS POST_SHRTHRESHOLD_HASH_JOINS TOTAL_OLAP_FUNCS OLAP_FUNC_OVERFLOWS INT_ROWS_DELETED INT_ROWS_INSERTED INT_ROWS_UPDATED COMM_EXIT_WAIT_TIME COMM_EXIT_WAITS POOL_COL_L_READS POOL_TEMP_COL_L_READS POOL_COL_P_READS POOL_TEMP_COL_P_READS POOL_COL_LBP_PAGES_FOUND POOL_COL_WRITES POOL_COL_GBP_L_READS POOL_COL_GBP_P_READS POOL_COL_GBP_INVALID_PAGES POOL_COL_GBP_INDEP_PAGES_FOUND_IN_LBP TOTAL_COL_PROC_TIME TOTAL_COL_EXECUTIONS TOTAL_COL_TIME POST_THRESHOLD_HASH_JOINS TOTAL_HASH_GRPBYS HASH_GRPBY_OVERFLOWS TOTAL_INDEX_BUILD_PROC_TIME TOTAL_INDEXES_BUILT TOTAL_INDEX_BUILD_TIME ADM_OVERFLOWS
 -------------------------- ----------- --------------------- ---------------------------- ---------------- ------ -------------- ---------- ---------------- ---------------- ----------------- ----------------- -------------------- ------------------- ------------------ -------------------- --------------- -------------- ------------------- ---------------------------- ------------------- ----------------------- -------------- --------- ------------- ----------------- ------------------ ---------------------- ----------------------- -------------- ----------------- ---------------------- ------------------ ----------------------- ---------------- ----------------- ------------ ------------- ------------- --------- ------------- ----------- -------------- ------------------ ----------- -------------- -------------------- ------------------ ------------------ ----------------- ---------------------- ------------------------- --------------------- ----------------- ----------------- -------------------- -------------------- -------------------- ------------------ --------------------- --------------------- ------------------------- --------------------------- ---------------------- ---------------------- -------------------------- ---------------------------- --------------- ----------------- ------------------------------ -------------------------- ------------------------- --------------------------- ---------------------------- -------------------------- -------------------------------- --------------------------------- ------------------------------- ---------------------------- --------------------- ----------------------- ------------------ -------------- -------------------------------------- --------------------------------------- ------------ ------------- ------------ ---------------- ---------------- ------------------- ------------------------- ---------------------------- ---------------- ------------------- ---------------- ----------------- ---------------- ------------------- --------------- ---------------- --------------------- ---------------- --------------------- ------------------------ --------------- -------------------- -------------------- -------------------------- ------------------------------------- ------------------- -------------------- -------------- ------------------------- ----------------- -------------------- --------------------------- ------------------- ---------------------- -------------
 2021-09-24 15:04:03.954826           3                     0 *LOCAL.db2frapc.210927202003                0     14              0          0                0                0                 0                 0                    0                   0                  0                    0               0              0                   0                            0                   1                       0              0         4             1                 1                  2                      4                       0            199                 0                      0                  0                       0                0                 0            0             0             1         0             0           0              0                  0           1              0                    0                  0                  0                 1                      0                         0                     0                 0                 0                    0                    0                    0                  0                     0                     0                         5                           0                      0                      0                          2                            0               0                 0                              0                          0                         0                           0                            0                          0                                0                                 0                               0                            0                     0                       0                  0              0                                      5                                       2            0             0            0                0                0                   0                         0                            0                0                   0                0                 0                0                   0               0                0                     0                0                     0                        0               0                    0                    0                          0                                     0                   0                    0              0                         0                 0                    0                           0                   0                      0             0
 2021-09-24 15:04:03.954826           1                     0 *LOCAL.db2frapc.210924140121                0      6              0          0                0                0                 0                 0                    0                   0                  0                    0               0              0                   0                            0                   2                       0             13         4             2                 0                  0                      6                       0           1921                 0                      0                  0                       0                0                 0            0             0             1         0             0           0              0                  0           2             13                   13                 13                  0                 1                      0                       525                     0                 0                 0                    0                    0                    0                  0                     0                     0                         6                           0                      0                      0                          0                            0               0                 0                              0                          0                         0                           0                            0                          0                                0                                 0                               0                            0                     0                       0                  0              0                                      6                                       0            0             0            0                1                0                   0                         0                            0                0                   0                0                 0                0                   0               0                0                     0                0                     0                        0               0                    0                    0                          0                                     0                   0                    0              0                         0                 0                    0                           0                   0                      0             0
 2021-09-24 15:04:03.954826           3                     0 *LOCAL.db2frapc.210927202003                0     48              0          0                0                0                 0                 0                    0                   0                  0                    0               0              0                   0                            0                   1                       0              0         4             1                 1                  2                      4                       0            199                 0                      0                  0                       0                0                 0            0             0             1         0             0           0              0                  0           1              0                    0                  0                  0                 1                      0                         0                     0                 0                 0                    0                    0                    0                  0                     0                     0                         5                           0                      0                      0                          2                            0               0                 0                              0                          0                         0                           0                            0                          0                                0                                 0                               0                            0                     0                       0                  0              0                                      5                                       2            0             0            0                0                0                   0                         0                            0                0                   0                0                 0                0                   0               0                0                     0                0                     0                        0               0                    0                    0                          0                                     0                   0                    0              0                         0                 0                    0                           0                   0                      0             0
*/

SELECT 
AM.* 
FROM WLM.ACTIVITYMETRICS_ACT AM
WHERE 1=1
--and DIRECT_WRITE_REQS is not null
ORDER BY ACTIVATE_TIMESTAMP DESC
--ORDER BY TOTAL_CPU_TIME DESC
fetch first 100 row only
FOR FETCH ONLY WITH UR;

--------------------
-- #19_55 ACTIVITIES monitor tables : ACTIVITYVALS
-- ACTIVITYVALS 	Activitiesvalues
-- description table : https://www.ibm.com/docs/en/db2/11.5?topic=tables-event-monitor-logical-data-groups-monitor-elements#r0007595__Event_activityvalsLogicalDataGroup
-------------------------------------------
-- activate_timestamp - Activate timestamp monitor element
-- activity_id - Activity ID monitor element
--  Counter which uniquely identifies an activity for an application within a given unit of work.
-- activity_secondary_id - Activity secondary ID monitor element
-- appl_id - Application ID monitor element
-- application_handle - Application handle monitor element
-- coord_time_created - Time of execution on member monitor element
-- event_timestamp - Event timestamp monitor element
-- partition_key - Partitioning key monitor element
-- partition_number - Partition Number monitor element
-- stmt_value_data - Value data monitor element
--    This element contains a string representation of a data value to an SQL statement. LOB, LONG, and structured type parameters appear as empty strings. 
--    Date, time, and timestamp fields are recorded in ISO forma
-- stmt_value_index - Value index monitor element
--    This element represents the position of the input parameter marker or host variable used in the SQL statement.
-- stmt_value_isnull - Value has null value monitor element
-- stmt_value_isreopt - Variable used for statement reoptimization monitor element
-- stmt_value_type - Value type monitor element
-- uow_id - Unit of work ID monitor element
--  The unit of work identifier. The unit of work ID is unique within an application handle.
-------------------------------------------
SELECT 
AV.* 
FROM WLM.ACTIVITYVALS_ACT AV
WHERE 1=1
and AV.APPL_ID = '192.168.200.181.65493.211012020331'
and AV.UOW_ID = 6
and AV.ACTIVITY_ID = 23
ORDER BY APPL_ID desc, AV.UOW_ID, AV.ACTIVITY_ID, ACTIVITY_SECONDARY_ID, STMT_VALUE_INDEX -- tri par host var d'une activite
fetch first 100 row only
FOR FETCH ONLY WITH UR;

/*
PARTITION_KEY ACTIVATE_TIMESTAMP         ACTIVITY_ID ACTIVITY_SECONDARY_ID APPL_ID                      PARTITION_NUMBER STMT_VALUE_DATA                  STMT_VALUE_INDEX STMT_VALUE_ISNULL STMT_VALUE_ISREOPT STMT_VALUE_TYPE  UOW_ID
 ------------- -------------------------- ----------- --------------------- ---------------------------- ---------------- -------------------------------- ---------------- ----------------- ------------------ ---------------- ------
             0 2021-09-24 15:04:03.954826          12                     0 *LOCAL.db2frapc.210929100037                0 wasdb2                                          1                 0                  0 CHAR                  3
             0 2021-09-24 15:04:03.954826          12                     0 *LOCAL.db2frapc.210929100037                0 COREV12:00                                      2                 0                  0 CHAR                  3
             0 2021-09-24 15:04:03.954826          12                     0 *LOCAL.db2frapc.210929100037                0 NET01                                           3                 0                  0 VARCHAR               3
             0 2021-09-24 15:04:03.954826          12                     0 *LOCAL.db2frapc.210929100037                0 2021-09-29                                      4                 0                  0 VARCHAR               3
             0 2021-09-24 15:04:03.954826           1                     0 *LOCAL.db2frapc.210928201810                0 2021-09-28-11.50.07.666641                      1                 0                  0 TIMESTAMP             1
             0 2021-09-24 15:04:03.954826           8                     0 *LOCAL.db2frapc.210928194006                0 1                                               1                 0                  0 INTEGER               1
             0 2021-09-24 15:04:03.954826           8                     0 *LOCAL.db2frapc.210928194006                0 1                                               2                 0                  0 INTEGER               1
             0 2021-09-24 15:04:03.954826           8                     0 *LOCAL.db2frapc.210928194006                0 1                                               3                 0                  0 INTEGER               1
*/

SELECT
 AV.APPL_ID                       
,AV.UOW_ID
,AV.ACTIVITY_ID 
,AV.ACTIVITY_SECONDARY_ID 
,AV.STMT_VALUE_DATA                  
,AV.STMT_VALUE_INDEX 
,AV.STMT_VALUE_TYPE 
FROM WLM.ACTIVITYVALS_ACT AV
WHERE 1=1
and AV.APPL_ID = '192.168.200.181.65493.211012020331'
and AV.UOW_ID = 6
and AV.ACTIVITY_ID = 23
ORDER BY APPL_ID desc, AV.ACTIVITY_ID, ACTIVITY_SECONDARY_ID, STMT_VALUE_INDEX -- tri par host var d'une activite
fetch first 100 row only
FOR FETCH ONLY WITH UR;

/*
 APPL_ID                            UOW_ID ACTIVITY_ID ACTIVITY_SECONDARY_ID STMT_VALUE_DATA STMT_VALUE_INDEX STMT_VALUE_TYPE
 ---------------------------------- ------ ----------- --------------------- --------------- ---------------- ----------------
 192.168.200.181.65493.211012020331      6          23                     0 34                             1 INTEGER         
 192.168.200.181.65493.211012020331      6          23                     0 2021-07-22                     2 VARCHAR           
*/

---------------------------------------------------------
-- #19_60_2022-04-21 WLM.V_GET_ACTIVITY_STMT
-- create view : ACTIVITY * ACTIVITYSTMT * ACTIVITYMETRICS * SYSCAT.WORKLOADS LOJ THRESHOLDVIOLATIONS LOJ SYSCAT.THRESHOLDS + default SCHEMA
-- 2020       Stephane BESMOND Danone
-- 2021-10-13 jointure reecrite LOJ schema
-- 2021-10-20 jointure ajout classe et threshold violation
-- 2022-04-21 ajout colonnes ACTIVITYMETRICS
---------------------------------------------------------
DROP VIEW WLM.V_GET_ACTIVITY_STMT;
CREATE VIEW WLM.V_GET_ACTIVITY_STMT  AS
SELECT 
AA.APPL_ID,
AA.UOW_ID,
AS.ACTIVITY_ID,
AS.ACTIVITY_SECONDARY_ID,
AA.APPL_NAME,
AA.SESSION_AUTH_ID,
V.CLIENT_HOSTNAME,
V.CLIENT_WRKSTNNAME,
V.CLIENT_PLATFORM,  
V.CLIENT_PORT_NUMBER,
V.CLIENT_PRDID,
V.CLIENT_PROTOCOL,
V.CLIENT_USERID,       
AA.TIME_STARTED,
AA.TIME_COMPLETED,
CASE WHEN TIMESTAMPDIFF(2, CAST(AA.TIME_COMPLETED-AA.TIME_STARTED AS CHAR(22))) > 1000 -- difference timestamp en seconde et milliemes de s, en gerant overflow timestampdiff en microsec
THEN -- avoid numeric overflow
   TIMESTAMPDIFF(2, CAST(AA.TIME_COMPLETED-AA.TIME_STARTED AS CHAR(22)))  -- sec
ELSE
   CAST(CAST (TIMESTAMPDIFF(1, CAST(AA.TIME_COMPLETED-AA.TIME_STARTED AS CHAR(22))) AS FLOAT)/1E6 AS DECIMAL(18,3))  -- sec avec milliemes
END AS SEC_MS,
T.THRESHOLDNAME,
V.THRESHOLD_PREDICATE,
V.THRESHOLD_MAXVALUE,
S.WORKLOADNAME,
S.PARENTSERVICECLASSNAME, 
S.SERVICECLASSNAME,
AM.STMT_EXEC_TIME, 
AM.TOTAL_ACT_TIME, 
AM.TOTAL_CPU_TIME, 
AA.QUERY_COST_ESTIMATE,
AA.QUERY_CARD_ESTIMATE,
AA.ROWS_RETURNED,
AM.ROWS_READ,
AM.ROWS_MODIFIED,
AM.ROWS_DELETED,
AM.ROWS_INSERTED,
AM.ROWS_UPDATED,
AM.LOCK_WAIT_TIME AS LOCK_WAIT_TIME_MS,
AM.LOCK_WAITS,
AM.LOCK_ESCALS,
AM.DEADLOCKS,
AM.LOCK_TIMEOUTS,
AA.SORT_OVERFLOWS,
AA.TOTAL_SORT_TIME AS TOTAL_SORT_TIME_MS,
AA.TOTAL_SORTS,
AS.EXECUTABLE_ID,
AA.ACTIVITY_TYPE,
CASE WHEN AS.STMT_ISOLATION = 0 THEN 'NONE'
     WHEN AS.STMT_ISOLATION = 1 THEN 'UR'
     WHEN AS.STMT_ISOLATION = 2 THEN 'CS'
     WHEN AS.STMT_ISOLATION = 3 THEN 'RS'
     WHEN AS.STMT_ISOLATION = 4 THEN 'RR'
     ELSE '??'
END AS ISOLATION, 
AA.SQLCODE,
SC.VALUE AS SCHEMA,
AS.STMT_TEXT
FROM
WLM.ACTIVITY_ACT AA
INNER JOIN SYSCAT.WORKLOADS S ON (AA.WORKLOAD_ID = S.WORKLOADID) 
INNER JOIN WLM.ACTIVITYSTMT_ACT AS AS 
ON (AS.APPL_ID = AA.APPL_ID AND AS.UOW_ID = AA.UOW_ID AND AA.ACTIVITY_ID = AS.ACTIVITY_ID AND AA.ACTIVITY_SECONDARY_ID = AS.ACTIVITY_SECONDARY_ID)
INNER JOIN WLM.ACTIVITYMETRICS_ACT AM ON (AS.APPL_ID = AM.APPL_ID AND AS.UOW_ID = AM.UOW_ID AND AM.ACTIVITY_ID = AS.ACTIVITY_ID) 
LEFT OUTER JOIN WLM.THRESHOLDVIOLATIONS V ON (V.APPL_ID = AA.APPL_ID AND V.UOW_ID = AA.UOW_ID AND V.ACTIVITY_ID = AA.ACTIVITY_ID)
LEFT OUTER JOIN syscat.thresholds T ON (V.THRESHOLDID = T.THRESHOLDID)
LEFT OUTER JOIN TABLE (COMPILATION_ENV( AS.COMP_ENV_DESC )) AS SC ON (SC.NAME='SCHEMA')
;

COMMENT ON TABLE WLM.V_GET_ACTIVITY_STMT IS 'TO EXTRACT ACTIVITIES / PDA 2022-04-21';





----------------------------------------

---------------------------------------------------------
-- #19_61 WLM.V_GET_ACTIVITY_STMT: select
---------------------------------------------------------

select 
*
--TIME_STARTED, SEC_MS  
from WLM.V_GET_ACTIVITY_STMT
where 1=1
and  APPL_NAME not in ('db2look') 
and STMT_TEXT not like '%/* IBM_DSMTOP */%'
--and TIME_STARTED between timestamp('2022-04-20-00.00.00.000000') and timestamp('2022-04-21-00.00.00.000000')
--and THRESHOLDNAME = 'LONG_ACTIVITY'
--and WORKLOADNAME <> 'SYSDEFAULTUSERWORKLOAD'
--and (ROWS_DELETED > 0 or ROWS_INSERTED  > 0 or ROWS_UPDATED  > 0 )
--and STMT_TEXT like '%WITH PARAMETRES ( SERVICEOID, DATE_VERSION )%'
--and STMT_TEXT like '%SELECT A.OID, A.IDREMISECOREDISCRIMINANT AS DISCRIMINANT, A.REFERENCEPRIVATIVEREMISE,%'
--and (LOCK_WAIT_TIME_MS > 0 or LOCK_WAITS > 0 OR LOCK_ESCALS> 0 OR DEADLOCKS > 0 OR LOCK_TIMEOUTS > 0)
--and SQLCODE < 0
--ORDER BY ROWS_READ DESC
--ORDER BY ROWS_INSERTED desc, ROWS_DELETED DESC, ROWS_UPDATED desc
--ORDER BY ROWS_UPDATED desc, ROWS_INSERTED desc, ROWS_DELETED DESC 
--ORDER BY ROWS_DELETED DESC, ROWS_INSERTED desc,  ROWS_UPDATED desc
--ORDER BY ROWS_RETURNED DESC
--ORDER BY QUERY_COST_ESTIMATE DESC
--ORDER BY SEC_MS DESC
--ORDER BY TOTAL_CPU_TIME DESC
--order by TIME_STARTED desc 
fetch first 100 rows only
FOR READ ONLY WITH UR;

/*
 APPL_ID                      UOW_ID ACTIVITY_ID ACTIVITY_SECONDARY_ID APPL_NAME          SESSION_AUTH_ID CLIENT_HOSTNAME CLIENT_WRKSTNNAME CLIENT_PLATFORM CLIENT_PORT_NUMBER CLIENT_PRDID CLIENT_PROTOCOL CLIENT_USERID TIME_STARTED               TIME_COMPLETED             SEC_MS   THRESHOLDNAME THRESHOLD_PREDICATE THRESHOLD_MAXVALUE WORKLOADNAME           PARENTSERVICECLASSNAME SERVICECLASSNAME   STMT_EXEC_TIME TOTAL_ACT_TIME TOTAL_CPU_TIME QUERY_COST_ESTIMATE QUERY_CARD_ESTIMATE ROWS_RETURNED ROWS_READ ROWS_MODIFIED ROWS_DELETED ROWS_INSERTED ROWS_UPDATED LOCK_WAIT_TIME_MS LOCK_WAITS LOCK_ESCALS DEADLOCKS LOCK_TIMEOUTS SORT_OVERFLOWS TOTAL_SORT_TIME_MS TOTAL_SORTS EXECUTABLE_ID                                                    ACTIVITY_TYPE ISOLATION SQLCODE SCHEMA   STMT_TEXT
 ---------------------------- ------ ----------- --------------------- ------------------ --------------- --------------- ----------------- --------------- ------------------ ------------ --------------- ------------- -------------------------- -------------------------- -------- ------------- ------------------- ------------------ ---------------------- ---------------------- ------------------ -------------- -------------- -------------- ------------------- ------------------- ------------- --------- ------------- ------------ ------------- ------------ ----------------- ---------- ----------- --------- ------------- -------------- ------------------ ----------- ---------------------------------------------------------------- ------------- --------- ------- -------- ----------------------------------------------------------------------------------------------------
 *LOCAL.db2frapc.220420111516      2          20                     0 db2jcc_application WASDB2          10.30.14.211    10.30.14.211      AIX64                            0 JCC04260     LOCAL           QA.TO_RR      2022-04-20 13:15:04.570146 2022-04-20 13:31:47.211966 1002.000 LONG_ACTIVITY ActivityTotalTime                   60 SYSDEFAULTUSERWORKLOAD SYSDEFAULTUSERCLASS    SYSDEFAULTSUBCLASS          12091          12091        1657614                 112                   1          5234     71957         15312            0             0            0                 0          0           0         0             0              1                143           1 0000000100000000000000000002c1cc00000000000220220419000118986742 READ_DML      CS              0 SCHM3    SELECT REMISE.IDREMISECORECODECOMMUNAUTE AS CODECOMMUNAUTE, REMISE.CODESERVICETRAITEMENT AS CODES...
 *LOCAL.db2frapc.220420111510      1          20                     0 db2jcc_application WASDB2          10.30.14.211    10.30.14.211      AIX64                            0 JCC04260     LOCAL           QA.TO_RR      2022-04-20 13:15:02.903475 2022-04-20 13:17:03.942448  121.038 LONG_ACTIVITY ActivityTotalTime                   60 SYSDEFAULTUSERWORKLOAD SYSDEFAULTUSERCLASS    SYSDEFAULTSUBCLASS          11578          11578        1622972                 112                   1          1278     56133          3444            0             0            0                 0          0           0         0             0              1                 33           1 0000000100000000000000000002c1cc00000000000220220419000118986742 READ_DML      CS              0 SCHM3    SELECT REMISE.IDREMISECORECODECOMMUNAUTE AS CODECOMMUNAUTE, REMISE.CODESERVICETRAITEMENT AS CODES...
 *LOCAL.db2frapc.220420111514      1          20                     0 db2jcc_application WASDB2          10.30.14.211    10.30.14.211      AIX64                            0 JCC04260     LOCAL           QA.TO_RR      2022-04-20 13:15:03.775129 2022-04-20 13:17:10.479651  126.704 LONG_ACTIVITY ActivityTotalTime                   60 SYSDEFAULTUSERWORKLOAD SYSDEFAULTUSERCLASS    SYSDEFAULTSUBCLASS          11269          11269        1584036                 112                   1          1278     56133          3444            0             0            0                 0          0           0         0             0              1                 33           1 0000000100000000000000000002c1cc00000000000220220419000118986742 READ_DML      CS              0 SCHM3    SELECT REMISE.IDREMISECORECODECOMMUNAUTE AS CODECOMMUNAUTE, REMISE.CODESERVICETRAITEMENT AS CODES...
 *LOCAL.db2frapc.220420110706      1          20                     0 db2jcc_application WASDB2          10.30.14.211    10.30.14.211      AIX64                            0 JCC04260     LOCAL           QA.TO_RR      2022-04-20 13:07:00.473444 2022-04-20 13:15:22.634374  502.160 LONG_ACTIVITY ActivityTotalTime                   60 SYSDEFAULTUSERWORKLOAD SYSDEFAULTUSERCLASS    SYSDEFAULTSUBCLASS          10567          10567        1539771                 112                   1          2878     59262          8244            0             0            0                 0          0           0         0             0              1                 65           1 0000000100000000000000000002c1cc00000000000220220419000118986742 READ_DML      CS              0 SCHM3    SELECT REMISE.IDREMISECORECODECOMMUNAUTE AS CODECOMMUNAUTE, REMISE.CODESERVICETRAITEMENT AS CODES...
 *LOCAL.db2frapc.220420120007      2          20                     0 db2jcc_application WASDB2          10.30.14.211    10.30.14.211      AIX64                            0 JCC04260     LOCAL           QA.TO_RR      2022-04-20 14:00:02.349393 2022-04-20 14:03:44.407865  222.058 LONG_ACTIVITY ActivityTotalTime                   60 SYSDEFAULTUSERWORKLOAD SYSDEFAULTUSERCLASS    SYSDEFAULTSUBCLASS           6331           6331        1509662                 112                   1          2269     61113          6417            0             0            0                 1          1           0         0             0              1                 31           1 0000000100000000000000000002c1cc00000000000220220419000118986742 READ_DML      CS              0 SCHM3    SELECT REMISE.IDREMISECORECODECOMMUNAUTE AS CODECOMMUNAUTE, REMISE.CODESERVICETRAITEMENT AS CODES...
 *LOCAL.db2frapc.220420114511      9          20                     0 db2jcc_application WASDB2          10.30.14.211    10.30.14.211      AIX64                            0 JCC04260     LOCAL           QA.TO_RR      2022-04-20 14:00:03.327292 2022-04-20 14:01:49.548172  106.220 LONG_ACTIVITY ActivityTotalTime                   60 SYSDEFAULTUSERWORKLOAD SYSDEFAULTUSERCLASS    SYSDEFAULTSUBCLASS           6461           6461        1490259                 112                   1          2508     62083          7134            0             0            0                 0          0           0         0             0              1                 31           1 0000000100000000000000000002c1cc00000000000220220419000118986742 READ_DML      CS              0 SCHM3    SELECT REMISE.IDREMISECORECODECOMMUNAUTE AS CODECOMMUNAUTE, REMISE.CODESERVICETRAITEMENT AS CODES...
*/

/*
db2 "select * from WLM.V_GET_ACTIVITY_STMT
order by TIME_STARTED 
fetch first 100 rows only
with UR"
*/ 

-- Statistique sur une requete particuliere
select 
 sum(SEC_MS) as TOT
,cast(avg(SEC_MS) as decimal(8,3)) as AVG
,min(SEC_MS) as MIN
,max(SEC_MS) as MAX
,count(*) as NB
from WLM.V_GET_ACTIVITY_STMT
where 1=1
and  APPL_NAME not in ('db2look') 
and STMT_TEXT not like '%/* IBM_DSMTOP */%'
and STMT_TEXT like 'SELECT REMISE.IDREMISECORECODECOMMUNAUTE AS CODECOMMUNAUTE,%'
and TIME_STARTED between timestamp('2022-04-20-00.00.00.000000') and timestamp('2022-04-21-00.00.00.000000')
--and THRESHOLDNAME = 'LONG_ACTIVITY'
--and WORKLOADNAME <> 'SYSDEFAULTUSERWORKLOAD'
--and (ROWS_DELETED > 0 or ROWS_INSERTED  > 0 or ROWS_UPDATED  > 0 )
--and STMT_TEXT like '%WITH PARAMETRES ( SERVICEOID, DATE_VERSION )%'
--and STMT_TEXT like '%SELECT A.OID, A.IDREMISECOREDISCRIMINANT AS DISCRIMINANT, A.REFERENCEPRIVATIVEREMISE,%'
--and (LOCK_WAIT_TIME_MS > 0 or LOCK_WAITS > 0 OR LOCK_ESCALS> 0 OR DEADLOCKS > 0 OR LOCK_TIMEOUTS > 0)
--and SQLCODE < 0
--ORDER BY ROWS_READ DESC
--ORDER BY ROWS_INSERTED desc, ROWS_DELETED DESC, ROWS_UPDATED desc
--ORDER BY ROWS_UPDATED desc, ROWS_INSERTED desc, ROWS_DELETED DESC 
--ORDER BY ROWS_DELETED DESC, ROWS_INSERTED desc,  ROWS_UPDATED desc
--ORDER BY ROWS_RETURNED DESC
--ORDER BY QUERY_COST_ESTIMATE DESC
--ORDER BY SEC_MS DESC
fetch first 100 rows only
FOR READ ONLY WITH UR;


---------------------------------------------------------
-- #19_60 VLM.V_GET_ACTIVITY_STMT : 
-- create view : ACTIVITY * ACTIVITYSTMT * ACTIVITYMETRICS * SYSCAT.WORKLOADS 
--  + COMPILATION_ENV SCHEMA et ISOLATION
-- prérequis :  moniteur d'actitivé avec collecte ACTIVITYMETRICS
-- 2020       Stephane BESMOND Danone
-- 2021-10-13 jointure reecrite avec schema
-- 2021-10-20 jointure ajout classe
-- 2022-04-21 ajout colonnes ACTIVITYMETRICS
-- 2026-01-30 réécriture syntaxe jointures / simplification recup schéma / ajout isolation
-- TODO ajouter threshold violé, QUERY_OPTIMISATION, DEGREE
---------------------------------------------------------
drop view VLM.V_GET_ACTIVITY_STMT;
CREATE VIEW VLM.V_GET_ACTIVITY_STMT (
 APPL_NAME
,APPL_ID
,SESSION_AUTH_ID
,TIME_STARTED
,TIME_COMPLETED
,DURATION_SEC
,WORKLOADNAME
,ROWS_READ
,ROWS_MODIFIED
,ROWS_RETURNED
,ROWS_DELETED
,ROWS_INSERTED
,ROWS_UPDATED
,TOTAL_HASH_JOINS
,TOTAL_HASH_LOOPS
,HASH_JOIN_OVERFLOWS
,TOTAL_CPU_TIME_S
,LOCK_WAIT_TIME_S
,LOCK_WAITS
,LOCK_ESCALS
,DEADLOCKS
,LOCK_TIMEOUTS
,SORT_OVERFLOWS
,TOTAL_SORT_TIME_S
,TOTAL_SORTS
,THRESH_VIOLATIONS
,SCHEMA
,ISOLATION
,STMT_TEXT
	)
AS
SELECT 
 char(T.APPL_NAME,30) APPL_NAME
,char(T.APPL_ID,40) APPL_ID
,char(T.SESSION_AUTH_ID,20) SESSION_AUTH_ID
,T.TIME_STARTED
,T.TIME_COMPLETED
,TIMESTAMPDIFF(2, T.TIME_COMPLETED - T.TIME_STARTED) DURATION_SEC
,char(W.WORKLOADNAME,40) WORKLOADNAME
,M.ROWS_READ
,T.ROWS_MODIFIED
,T.ROWS_RETURNED
,M.ROWS_DELETED
,M.ROWS_INSERTED
,M.ROWS_UPDATED
,M.TOTAL_HASH_JOINS
,M.TOTAL_HASH_LOOPS
,M.HASH_JOIN_OVERFLOWS
,decimal(M.TOTAL_CPU_TIME/1000.0,18,3) TOTAL_CPU_TIME_S
,decimal(M.LOCK_WAIT_TIME/1000.0,18,3) LOCK_WAIT_TIME_S
,M.LOCK_WAITS
,M.LOCK_ESCALS
,M.DEADLOCKS
,M.LOCK_TIMEOUTS
,T.SORT_OVERFLOWS
,decimal(T.TOTAL_SORT_TIME/1000.0,18,3) TOTAL_SORT_TIME_S
,T.TOTAL_SORTS
,M.THRESH_VIOLATIONS
,char(C1.VALUE,10) SCHEMA
,char(C2.VALUE,2) ISOLATION
,A.STMT_TEXT AS QUERY_TEXT
FROM 
WLM.ACTIVITY_DB2ACTIVITIES T
INNER JOIN WLM.ACTIVITYSTMT_DB2ACTIVITIES A
ON (T.ACTIVITY_ID = A.ACTIVITY_ID AND A.APPL_ID = T.APPL_ID AND A.UOW_ID = T.UOW_ID)
INNER JOIN SYSCAT.WORKLOADS W
ON (T.WORKLOAD_ID = W.WORKLOADID)
INNER JOIN WLM.ACTIVITYMETRICS_DB2ACTIVITIES M
ON ( A.APPL_ID = M.APPL_ID	AND A.UOW_ID = M.UOW_ID AND M.ACTIVITY_ID = A.ACTIVITY_ID)
INNER JOIN TABLE (COMPILATION_ENV((A.COMP_ENV_DESC))) C1 ON (C1.NAME = 'SCHEMA')
INNER JOIN TABLE (COMPILATION_ENV((A.COMP_ENV_DESC))) C2 ON (C2.NAME = 'ISOLATION')
;
comment on table VLM.V_GET_ACTIVITY_STMT is 'Vue sur moniteur d''activite version 2026-01-30 PDA';


---------------------------------------------------------
-- #19_62 WLM.V_GET_ACTIVITY_STMT: sum activities group by workload, service classe.
---------------------------------------------------------
select 
WORKLOADNAME
,PARENTSERVICECLASSNAME 
,SERVICECLASSNAME
,sum(SEC_MS) as SEC_MS
,sum(ROWS_READ) as ROWS_READ 
,sum(ROWS_RETURNED) as ROWS_RETURNED
,sum(ROWS_DELETED) as ROWS_DELETED 
,sum(ROWS_INSERTED) as ROWS_INSERTED 
,sum(ROWS_UPDATED) as ROWS_UPDATED
,sum(LOCK_WAIT_TIME_MS) as LOCK_WAIT_TIME_MS
,sum(LOCK_WAITS) as LOCK_WAITS 
,sum(LOCK_ESCALS) as LOCK_ESCALS 
,sum(DEADLOCKS) as DEADLOCKS 
,sum(LOCK_TIMEOUTS) as LOCK_TIMEOUTS 
,sum(SORT_OVERFLOWS) as SORT_OVERFLOWS 
,sum(TOTAL_SORT_TIME_MS) as TOTAL_SORT_TIME_MS 
,sum(TOTAL_SORTS) as TOTAL_SORTS 
from WLM.V_GET_ACTIVITY_STMT
WHERE 1=1
group by WORKLOADNAME, PARENTSERVICECLASSNAME, SERVICECLASSNAME
order by WORKLOADNAME, PARENTSERVICECLASSNAME, SERVICECLASSNAME
FOR READ ONLY WITH UR;

/*
 WORKLOADNAME           PARENTSERVICECLASSNAME SERVICECLASSNAME   SEC_MS  ROWS_READ ROWS_RETURNED ROWS_DELETED ROWS_INSERTED ROWS_UPDATED LOCK_WAIT_TIME_MS LOCK_WAITS LOCK_ESCALS DEADLOCKS LOCK_TIMEOUTS SORT_OVERFLOWS TOTAL_SORT_TIME_MS TOTAL_SORTS
 ---------------------- ---------------------- ------------------ ------- --------- ------------- ------------ ------------- ------------ ----------------- ---------- ----------- --------- ------------- -------------- ------------------ -----------
 SYSDEFAULTUSERWORKLOAD SYSDEFAULTUSERCLASS    SYSDEFAULTSUBCLASS 453.709    292490         13946            0             0            0                 0          0           0         0             0              8                181          15

*/


---------------------------------------------------------
-- #19_63 WLM.V_GET_ACTIVITY_STMT: sum activities group by Application, workload, service classe.
---------------------------------------------------------
select 
 APPL_NAME
,SESSION_AUTH_ID
,WORKLOADNAME
,PARENTSERVICECLASSNAME 
,SERVICECLASSNAME
,sum(SEC_MS) as SEC_MS
,sum(ROWS_READ) as ROWS_READ 
,sum(ROWS_RETURNED) as ROWS_RETURNED
,sum(ROWS_DELETED) as ROWS_DELETED 
,sum(ROWS_INSERTED) as ROWS_INSERTED 
,sum(ROWS_UPDATED) as ROWS_UPDATED
,sum(LOCK_WAIT_TIME_MS) as LOCK_WAIT_TIME_MS
,sum(LOCK_WAITS) as LOCK_WAITS 
,sum(LOCK_ESCALS) as LOCK_ESCALS 
,sum(DEADLOCKS) as DEADLOCKS 
,sum(LOCK_TIMEOUTS) as LOCK_TIMEOUTS 
,sum(SORT_OVERFLOWS) as SORT_OVERFLOWS 
,sum(TOTAL_SORT_TIME_MS) as TOTAL_SORT_TIME_MS 
,sum(TOTAL_SORTS) as TOTAL_SORTS 
from WLM.V_GET_ACTIVITY_STMT
WHERE 1=1
group by APPL_NAME,SESSION_AUTH_ID, WORKLOADNAME, PARENTSERVICECLASSNAME, SERVICECLASSNAME
order by SEC_MS desc
--order by APPL_NAME,SESSION_AUTH_ID, WORKLOADNAME, PARENTSERVICECLASSNAME, SERVICECLASSNAME
FOR READ ONLY WITH UR;

/*
 APPL_NAME          SESSION_AUTH_ID WORKLOADNAME           PARENTSERVICECLASSNAME SERVICECLASSNAME   SEC_MS  ROWS_READ ROWS_RETURNED ROWS_DELETED ROWS_INSERTED ROWS_UPDATED LOCK_WAIT_TIME_MS LOCK_WAITS LOCK_ESCALS DEADLOCKS LOCK_TIMEOUTS SORT_OVERFLOWS TOTAL_SORT_TIME_MS TOTAL_SORTS
 ------------------ --------------- ---------------------- ---------------------- ------------------ ------- --------- ------------- ------------ ------------- ------------ ----------------- ---------- ----------- --------- ------------- -------------- ------------------ -----------
 db2jcc_application WASDB2          SYSDEFAULTUSERWORKLOAD SYSDEFAULTUSERCLASS    SYSDEFAULTSUBCLASS 453.709    292490         13946            0             0            0                 0          0           0         0             0              8                181          15

*/

---------------------------------------------------------
-- #19_64 WLM.V_GET_ACTIVITY_STMT: sum activities group by Application, workload, service classe, activity type, schema.
---------------------------------------------------------
select 
 APPL_NAME
,SESSION_AUTH_ID
,WORKLOADNAME
,PARENTSERVICECLASSNAME 
,SERVICECLASSNAME
,ACTIVITY_TYPE
,SCHEMA
,sum(SEC_MS) as SEC_MS
,sum(ROWS_READ) as ROWS_READ 
,sum(ROWS_RETURNED) as ROWS_RETURNED
,sum(ROWS_DELETED) as ROWS_DELETED 
,sum(ROWS_INSERTED) as ROWS_INSERTED 
,sum(ROWS_UPDATED) as ROWS_UPDATED
,sum(LOCK_WAIT_TIME_MS) as LOCK_WAIT_TIME_MS
,sum(LOCK_WAITS) as LOCK_WAITS 
,sum(LOCK_ESCALS) as LOCK_ESCALS 
,sum(DEADLOCKS) as DEADLOCKS 
,sum(LOCK_TIMEOUTS) as LOCK_TIMEOUTS 
,sum(SORT_OVERFLOWS) as SORT_OVERFLOWS 
,sum(TOTAL_SORT_TIME_MS) as TOTAL_SORT_TIME_MS 
,sum(TOTAL_SORTS) as TOTAL_SORTS 
from WLM.V_GET_ACTIVITY_STMT
WHERE 1=1
group by APPL_NAME,SESSION_AUTH_ID, WORKLOADNAME, PARENTSERVICECLASSNAME, SERVICECLASSNAME, ACTIVITY_TYPE, SCHEMA
order by SEC_MS desc
--order by APPL_NAME,SESSION_AUTH_ID, WORKLOADNAME, PARENTSERVICECLASSNAME, SERVICECLASSNAME
FOR READ ONLY WITH UR;

/*
 APPL_NAME          SESSION_AUTH_ID WORKLOADNAME           PARENTSERVICECLASSNAME SERVICECLASSNAME   ACTIVITY_TYPE SCHEMA   SEC_MS  ROWS_READ ROWS_RETURNED ROWS_DELETED ROWS_INSERTED ROWS_UPDATED LOCK_WAIT_TIME_MS LOCK_WAITS LOCK_ESCALS DEADLOCKS LOCK_TIMEOUTS SORT_OVERFLOWS TOTAL_SORT_TIME_MS TOTAL_SORTS
 ------------------ --------------- ---------------------- ---------------------- ------------------ ------------- -------- ------- --------- ------------- ------------ ------------- ------------ ----------------- ---------- ----------- --------- ------------- -------------- ------------------ -----------
 db2jcc_application WASDB2          SYSDEFAULTUSERWORKLOAD SYSDEFAULTUSERCLASS    SYSDEFAULTSUBCLASS READ_DML      SCHM3    453.709    292490         13946            0             0            0                 0          0           0         0             0              8                181          15
*/

---------------------------------------------------------
-- #19_65 WLM.V_GET_ACTIVITY_STMT: sum activities group by days
---------------------------------------------------------
select
 substr(TIME_STARTED,1,10) as DT
,DAYOFWEEK_ISO(substr(TIME_STARTED,1,10)) as day_of_week 
,count(*) as NB_ACTIVITIES
,sum(SEC_MS) as SEC_MS
,sum(ROWS_READ) as ROWS_READ 
,sum(ROWS_RETURNED) as ROWS_RETURNED
,sum(ROWS_DELETED) as ROWS_DELETED 
,sum(ROWS_INSERTED) as ROWS_INSERTED 
,sum(ROWS_UPDATED) as ROWS_UPDATED
,sum(LOCK_WAIT_TIME_MS) as LOCK_WAIT_TIME_MS
,sum(LOCK_WAITS) as LOCK_WAITS 
,sum(LOCK_ESCALS) as LOCK_ESCALS 
,sum(DEADLOCKS) as DEADLOCKS 
,sum(LOCK_TIMEOUTS) as LOCK_TIMEOUTS 
,sum(SORT_OVERFLOWS) as SORT_OVERFLOWS 
,sum(TOTAL_SORT_TIME_MS) as TOTAL_SORT_TIME_MS 
,sum(TOTAL_SORTS) as TOTAL_SORTS 
from WLM.V_GET_ACTIVITY_STMT
WHERE 1=1
group by substr(TIME_STARTED,1,10), DAYOFWEEK_ISO(substr(TIME_STARTED,1,10))
order by DT
fetch first 100 rows only
FOR READ ONLY WITH UR;

/*
 DT         DAY_OF_WEEK NB_ACTIVITIES SEC_MS  ROWS_READ ROWS_RETURNED ROWS_DELETED ROWS_INSERTED ROWS_UPDATED LOCK_WAIT_TIME_MS LOCK_WAITS LOCK_ESCALS DEADLOCKS LOCK_TIMEOUTS SORT_OVERFLOWS TOTAL_SORT_TIME_MS TOTAL_SORTS
 ---------- ----------- ------------- ------- --------- ------------- ------------ ------------- ------------ ----------------- ---------- ----------- --------- ------------- -------------- ------------------ -----------
 2023-04-20           4             8 453.709    292490         13946            0             0            0                 0          0           0         0             0              8                181          15

*/



-----------------------
-- #19_70 STATISTICS monitor: WLM_COLLECT_STATS procedure - Collect and reset workload management statistics
-- The WLM_COLLECT_STATS procedure gathers statistics for service classes, workloads, work classes, and threshold queues and writes them to the statistics event monitor.
-----------------------
CALL SYSPROC.WLM_COLLECT_STATS();
-- db2 update db cfg using WLM_COLLECT_INT 1440
-- 1440 min = un jour

SELECT
 A.NAME
,A.VALUE
,A.VALUE_FLAGS
,A.DEFERRED_VALUE
,A.DEFERRED_VALUE_FLAGS
,A.DATATYPE
,A.DBPARTITIONNUM
FROM SYSIBMADM.DBCFG A
WHERE NAME = 'wlm_collect_int'
ORDER BY A.NAME, A.DBPARTITIONNUM 
FOR READ ONLY WITH UR;

/*
 NAME            VALUE VALUE_FLAGS DEFERRED_VALUE DEFERRED_VALUE_FLAGS DATATYPE DBPARTITIONNUM
 --------------- ----- ----------- -------------- -------------------- -------- --------------
 wlm_collect_int 1440  NONE        1440           NONE                 INTEGER               0

*/

-------------------------------------------------------
-- #19_71 STATISTICS monitor tables queries 
-------------------------------------------------------
--   SCSTATS_STATS
--   SCMETRICS_STATS
--   WCSTATS_STATS
--   WLSTATS_STATS
--   WLMETRICS_STATS
--   QSTATS_STATS
--   HISTOGRAMBIN_STATS
--   OSMETRICS_STATS
--   SUPERCLASSMETRICS_STATS
--   SUPERCLASSSTATS_STATS
--   CONTROL_STATS
-------------------------------------------------------
--   SCSTATS_STATS
select * 
from WLM.SCSTATS_STATS
WHERE 1=1
fetch first 100 rows only
FOR READ ONLY WITH UR;
/*
 PARTITION_KEY ACT_CPU_TIME_TOP ACT_REMAPPED_IN ACT_REMAPPED_OUT ACT_ROWS_READ_TOP ACT_THROUGHPUT ACT_TOP ACTIVE_COL_VECTOR_CONSUMERS_TOP ACTIVE_HASH_GRPBYS_TOP ACTIVE_HASH_JOINS_TOP ACTIVE_OLAP_FUNCS_TOP ACTIVE_PEAS_TOP ACTIVE_PEDS_TOP ACTIVE_SORT_CONSUMERS_TOP ACTIVE_SORTS_TOP ACTUAL_PARALLELISM_AVG ACTUAL_PARALLELISM_TOP ADM_BYPASSED_ACT_LOAD ADM_BYPASSED_ACT_TIME ADM_QUEUED_ACT_LOAD ADM_QUEUED_ACT_TIME ADM_RUNNING_ACT_LOAD ADM_RUNNING_ACT_TIME AGENT_LOAD_TRGT_DEMAND_AVG AGENT_LOAD_TRGT_DEMAND_TOP AGENT_LOAD_TRGT_UTILIZATION_AVG AGENT_LOAD_TRGT_UTILIZATION_TOP AGG_TEMP_TABLESPACE_TOP APP_ACT_ABORTED_TOTAL APP_ACT_COMPLETED_TOTAL APP_ACT_REJECTED_TOTAL CONCURRENT_ACT_TOP CONCURRENT_CONNECTION_TOP CONCURRENT_WLO_TOP COORD_ACT_ABORTED_TOTAL COORD_ACT_COMPLETED_TOTAL COORD_ACT_EST_COST_AVG COORD_ACT_EST_COST_STDDEV COORD_ACT_EXEC_TIME_AVG COORD_ACT_EXEC_TIME_STDDEV COORD_ACT_INTERARRIVAL_TIME_AVG COORD_ACT_INTERARRIVAL_TIME_STDDEV COORD_ACT_LIFETIME_AVG COORD_ACT_LIFETIME_STDDEV COORD_ACT_LIFETIME_TOP COORD_ACT_QUEUE_TIME_AVG COORD_ACT_QUEUE_TIME_STDDEV COORD_ACT_REJECTED_TOTAL COST_ESTIMATE_TOP CPU_ENTITLEMENT CPU_SHARE_TYPE CPU_UTILIZATION DETAILS_XML                                                                                          EFF_PARALLELISM_AVG  EFF_PARALLELISM_TOP LAST_WLM_RESET             METRICS                                                                                              MON_INTERVAL_ID PARTITION_NUMBER REQUEST_EXEC_TIME_AVG RESOURCE_ENTITLEMENT RESOURCE_SHARE_TYPE RESOURCE_SHARES ROWS_RETURNED_TOP SERVICE_CLASS_ID SERVICE_SUBCLASS_NAME     SERVICE_SUPERCLASS_NAME    SORT_CONSUMER_HEAP_TOP SORT_CONSUMER_SHRHEAP_TOP SORT_HEAP_TOP SORT_SHRHEAP_AVG SORT_SHRHEAP_DEMAND_AVG SORT_SHRHEAP_DEMAND_TOP SORT_SHRHEAP_TOP SORT_SHRHEAP_UTILIZATION_AVG SORT_SHRHEAP_UTILIZATION_TOP STATISTICS_TIMESTAMP       TEMP_TABLESPACE_TOP TOTAL_CPU_TIME TOTAL_DISP_RUN_QUEUE_TIME UOW_COMPLETED_TOTAL UOW_LIFETIME_AVG UOW_THROUGHPUT UOW_TOTAL_TIME_TOP
 ------------- ---------------- --------------- ---------------- ----------------- -------------- ------- ------------------------------- ---------------------- --------------------- --------------------- --------------- --------------- ------------------------- ---------------- ---------------------- ---------------------- --------------------- --------------------- ------------------- ------------------- -------------------- -------------------- -------------------------- -------------------------- ------------------------------- ------------------------------- ----------------------- --------------------- ----------------------- ---------------------- ------------------ ------------------------- ------------------ ----------------------- ------------------------- ---------------------- ------------------------- ----------------------- -------------------------- ------------------------------- ---------------------------------- ---------------------- ------------------------- ---------------------- ------------------------ --------------------------- ------------------------ ----------------- --------------- -------------- --------------- ---------------------------------------------------------------------------------------------------- -------------------- ------------------- -------------------------- ---------------------------------------------------------------------------------------------------- --------------- ---------------- --------------------- -------------------- ------------------- --------------- ----------------- ---------------- ------------------------- -------------------------- ---------------------- ------------------------- ------------- ---------------- ----------------------- ----------------------- ---------------- ---------------------------- ---------------------------- -------------------------- ------------------- -------------- ------------------------- ------------------- ---------------- -------------- ------------------
             0               -1               0                0                -1              0       0                               0                      0                     0                     0               0               0                         0                0                    0.0                      0                   0.0                     0                -1.0                   0                 -1.0                    0                        0.0                        0.0                             0.0                             0.0                      -1                     0                       0                      0                  0                        81                  0                       0                         0                     -1                      -1.0                      -1                       -1.0                              -1                               -1.0                     -1                      -1.0                     -1                       -1                        -1.0                        0                -1            NULL HARD                         0 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...                  0.0                   0 2021-10-13 10:57:08.054464 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...               0                0                    -1                  0.0 SOFT                           1000                -1               11 SYSDEFAULTSUBCLASS        SYSDEFAULTSYSTEMCLASS                           0                         0             0              0.0                     0.0                     0.0                0                          0.0                          0.0 2021-10-20 16:40:31.575986                  -1              0                         0                   0                0              0                 -1
             0               -1               0                0                -1           1951     275                               0                      0                    10                     1               8               8                        25               25   0.023959636851879993                      8   0.43094756900533304          269512735939                 0.0                   0                  0.0                    0                        0.0                        0.0            0.002957979855115274                             0.0                      -1                   121                 5124075                      0                275                       103                103                     121                   5139057                     -1                      -1.0                      -1                       -1.0                              -1                               -1.0                     -1                      -1.0                     -1                       -1                        -1.0                        0                -1            NULL HARD                        12 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7... 0.023959636826433723                   8 2021-10-13 10:57:08.060286 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...               0                0                    -1                 50.0 SOFT                           1000                -1               13 SYSDEFAULTSUBCLASS        SYSDEFAULTUSERCLASS                             0                     12333             0 8724.88963923465      19.863042780346486      11.459999999999999            22928            4.362444819617325                         11.0 2021-10-20 16:40:31.575986                  -1     2869614434                         0             1223948             6807            464                 -1
             0               -1               0                0                -1              0       0                               0                      0                     0                     0               0               0                         0                0                    0.0                      0                   0.0                     0                 0.0                   0                  0.0                    0                        0.0                        0.0                             0.0                             0.0                      -1                     0                       0                      0                  0                       103                  0                       0                         0                     -1                      -1.0                      -1                       -1.0                              -1                               -1.0                     -1                      -1.0                     -1                       -1                        -1.0                        0                -1            NULL HARD                         0 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...                  0.0                   0 2021-10-13 10:57:08.063116 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...               0                0                    -1                 50.0 SOFT                           1000                -1                4 SYSDEFAULTMANAGEDSUBCLASS SYSDEFAULTUSERCLASS                             0                         0             0              0.0                     0.0                     0.0                0                          0.0                          0.0 2021-10-20 16:40:31.575986                  -1              0                         0                   0                0              0                 -1
             0               -1               0                0                -1              0       0                               0                      0                     0                     0               0               0                         0                0                    0.0                      0                   0.0                     0                -1.0                   0                 -1.0                    0                        0.0                        0.0                             0.0                             0.0                      -1                     0                       0                      0                  0                         1                  0                       0                         0                     -1                      -1.0                      -1                       -1.0                              -1                               -1.0                     -1                      -1.0                     -1                       -1                        -1.0                        0                -1            NULL HARD                         0 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...                  0.0                   0 2021-10-13 10:57:08.057379 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...               0                0                    -1                  0.0 SOFT                           1000                -1               12 SYSDEFAULTSUBCLASS        SYSDEFAULTMAINTENANCECLASS                      0                         0             0              0.0                     0.0                     0.0                0                          0.0                          0.0 2021-10-20 16:40:31.575986                  -1        2678565                         0                2084                2              0                 -1
*/


--   SCMETRICS_STATS
select * 
from WLM.SCMETRICS_STATS
WHERE 1=1
fetch first 100 rows only
FOR READ ONLY WITH UR;
/*
PARTITION_KEY LAST_WLM_RESET             MON_INTERVAL_ID PARTITION_NUMBER SERVICE_CLASS_ID SERVICE_SUBCLASS_NAME     SERVICE_SUPERCLASS_NAME    STATISTICS_TIMESTAMP       WLM_QUEUE_TIME_TOTAL WLM_QUEUE_ASSIGNMENTS_TOTAL FCM_TQ_RECV_WAIT_TIME FCM_MESSAGE_RECV_WAIT_TIME FCM_TQ_SEND_WAIT_TIME FCM_MESSAGE_SEND_WAIT_TIME AGENT_WAIT_TIME AGENT_WAITS_TOTAL LOCK_WAIT_TIME LOCK_WAITS DIRECT_READ_TIME DIRECT_READ_REQS DIRECT_WRITE_TIME DIRECT_WRITE_REQS LOG_BUFFER_WAIT_TIME NUM_LOG_BUFFER_FULL LOG_DISK_WAIT_TIME LOG_DISK_WAITS_TOTAL TCPIP_RECV_WAIT_TIME TCPIP_RECVS_TOTAL CLIENT_IDLE_WAIT_TIME IPC_RECV_WAIT_TIME IPC_RECVS_TOTAL IPC_SEND_WAIT_TIME IPC_SENDS_TOTAL TCPIP_SEND_WAIT_TIME TCPIP_SENDS_TOTAL POOL_WRITE_TIME POOL_READ_TIME AUDIT_FILE_WRITE_WAIT_TIME AUDIT_FILE_WRITES_TOTAL AUDIT_SUBSYSTEM_WAIT_TIME AUDIT_SUBSYSTEM_WAITS_TOTAL DIAGLOG_WRITE_WAIT_TIME DIAGLOG_WRITES_TOTAL FCM_SEND_WAIT_TIME FCM_RECV_WAIT_TIME TOTAL_WAIT_TIME RQSTS_COMPLETED_TOTAL TOTAL_RQST_TIME APP_RQSTS_COMPLETED_TOTAL TOTAL_APP_RQST_TIME TOTAL_SECTION_SORT_PROC_TIME TOTAL_SECTION_SORTS TOTAL_SECTION_SORT_TIME ROWS_READ  ROWS_MODIFIED POOL_DATA_L_READS POOL_INDEX_L_READS POOL_TEMP_DATA_L_READS POOL_TEMP_INDEX_L_READS POOL_XDA_L_READS POOL_TEMP_XDA_L_READS TOTAL_CPU_TIME ACT_COMPLETED_TOTAL POOL_DATA_P_READS POOL_TEMP_DATA_P_READS POOL_XDA_P_READS POOL_TEMP_XDA_P_READS POOL_INDEX_P_READS POOL_TEMP_INDEX_P_READS POOL_DATA_WRITES POOL_XDA_WRITES POOL_INDEX_WRITES DIRECT_READS DIRECT_WRITES ROWS_RETURNED DEADLOCKS LOCK_TIMEOUTS LOCK_ESCALS FCM_SENDS_TOTAL FCM_RECVS_TOTAL FCM_SEND_VOLUME FCM_RECV_VOLUME FCM_MESSAGE_SENDS_TOTAL FCM_MESSAGE_RECVS_TOTAL FCM_MESSAGE_SEND_VOLUME FCM_MESSAGE_RECV_VOLUME FCM_TQ_SENDS_TOTAL FCM_TQ_RECVS_TOTAL FCM_TQ_SEND_VOLUME FCM_TQ_RECV_VOLUME TQ_TOT_SEND_SPILLS TCPIP_SEND_VOLUME TCPIP_RECV_VOLUME IPC_SEND_VOLUME IPC_RECV_VOLUME POST_THRESHOLD_SORTS POST_SHRTHRESHOLD_SORTS SORT_OVERFLOWS AUDIT_EVENTS_TOTAL TOTAL_RQST_MAPPED_IN TOTAL_RQST_MAPPED_OUT ACT_REJECTED_TOTAL ACT_ABORTED_TOTAL TOTAL_SORTS TOTAL_ROUTINE_TIME TOTAL_COMPILE_PROC_TIME TOTAL_COMPILATIONS TOTAL_COMPILE_TIME TOTAL_IMPLICIT_COMPILE_PROC_TIME TOTAL_IMPLICIT_COMPILATIONS TOTAL_IMPLICIT_COMPILE_TIME TOTAL_RUNSTATS_PROC_TIME TOTAL_RUNSTATS TOTAL_RUNSTATS_TIME TOTAL_REORG_PROC_TIME TOTAL_REORGS TOTAL_REORG_TIME TOTAL_LOAD_PROC_TIME TOTAL_LOADS TOTAL_LOAD_TIME TOTAL_SECTION_PROC_TIME TOTAL_APP_SECTION_EXECUTIONS TOTAL_SECTION_TIME TOTAL_COMMIT_PROC_TIME TOTAL_APP_COMMITS TOTAL_COMMIT_TIME TOTAL_ROLLBACK_PROC_TIME TOTAL_APP_ROLLBACKS TOTAL_ROLLBACK_TIME TOTAL_ROUTINE_USER_CODE_PROC_TIME TOTAL_ROUTINE_USER_CODE_TIME THRESH_VIOLATIONS NUM_LW_THRESH_EXCEEDED TOTAL_ROUTINE_INVOCATIONS INT_COMMITS INT_ROLLBACKS CAT_CACHE_INSERTS CAT_CACHE_LOOKUPS PKG_CACHE_INSERTS PKG_CACHE_LOOKUPS ACT_RQSTS_TOTAL TOTAL_ACT_WAIT_TIME TOTAL_ACT_TIME LOCK_WAIT_TIME_GLOBAL LOCK_WAITS_GLOBAL RECLAIM_WAIT_TIME SPACEMAPPAGE_RECLAIM_WAIT_TIME LOCK_TIMEOUTS_GLOBAL LOCK_ESCALS_MAXLOCKS LOCK_ESCALS_LOCKLIST LOCK_ESCALS_GLOBAL CF_WAIT_TIME CF_WAITS POOL_DATA_GBP_L_READS POOL_DATA_GBP_P_READS POOL_DATA_LBP_PAGES_FOUND POOL_DATA_GBP_INVALID_PAGES POOL_INDEX_GBP_L_READS POOL_INDEX_GBP_P_READS POOL_INDEX_LBP_PAGES_FOUND POOL_INDEX_GBP_INVALID_PAGES POOL_XDA_GBP_L_READS POOL_XDA_GBP_P_READS POOL_XDA_LBP_PAGES_FOUND POOL_XDA_GBP_INVALID_PAGES EVMON_WAIT_TIME EVMON_WAITS_TOTAL TOTAL_EXTENDED_LATCH_WAIT_TIME TOTAL_EXTENDED_LATCH_WAITS TOTAL_STATS_FABRICATION_PROC_TIME TOTAL_STATS_FABRICATIONS TOTAL_STATS_FABRICATION_TIME TOTAL_SYNC_RUNSTATS_PROC_TIME TOTAL_SYNC_RUNSTATS TOTAL_SYNC_RUNSTATS_TIME TOTAL_DISP_RUN_QUEUE_TIME POOL_QUEUED_ASYNC_DATA_REQS POOL_QUEUED_ASYNC_INDEX_REQS POOL_QUEUED_ASYNC_XDA_REQS POOL_QUEUED_ASYNC_TEMP_DATA_REQS POOL_QUEUED_ASYNC_TEMP_INDEX_REQS POOL_QUEUED_ASYNC_TEMP_XDA_REQS POOL_QUEUED_ASYNC_OTHER_REQS POOL_QUEUED_ASYNC_DATA_PAGES POOL_QUEUED_ASYNC_INDEX_PAGES POOL_QUEUED_ASYNC_XDA_PAGES POOL_QUEUED_ASYNC_TEMP_DATA_PAGES POOL_QUEUED_ASYNC_TEMP_INDEX_PAGES POOL_QUEUED_ASYNC_TEMP_XDA_PAGES POOL_FAILED_ASYNC_DATA_REQS POOL_FAILED_ASYNC_INDEX_REQS POOL_FAILED_ASYNC_XDA_REQS POOL_FAILED_ASYNC_TEMP_DATA_REQS POOL_FAILED_ASYNC_TEMP_INDEX_REQS POOL_FAILED_ASYNC_TEMP_XDA_REQS POOL_FAILED_ASYNC_OTHER_REQS APP_ACT_COMPLETED_TOTAL APP_ACT_ABORTED_TOTAL APP_ACT_REJECTED_TOTAL TOTAL_PEDS DISABLED_PEDS POST_THRESHOLD_PEDS TOTAL_PEAS POST_THRESHOLD_PEAS TQ_SORT_HEAP_REQUESTS TQ_SORT_HEAP_REJECTIONS TOTAL_CONNECT_REQUEST_PROC_TIME TOTAL_CONNECT_REQUESTS TOTAL_CONNECT_REQUEST_TIME TOTAL_CONNECT_AUTHENTICATION_PROC_TIME TOTAL_CONNECT_AUTHENTICATIONS TOTAL_CONNECT_AUTHENTICATION_TIME PREFETCH_WAIT_TIME PREFETCH_WAITS POOL_DATA_GBP_INDEP_PAGES_FOUND_IN_LBP POOL_INDEX_GBP_INDEP_PAGES_FOUND_IN_LBP POOL_XDA_GBP_INDEP_PAGES_FOUND_IN_LBP COMM_EXIT_WAIT_TIME COMM_EXIT_WAITS FCM_TQ_RECV_WAITS_TOTAL FCM_MESSAGE_RECV_WAITS_TOTAL FCM_TQ_SEND_WAITS_TOTAL FCM_MESSAGE_SEND_WAITS_TOTAL FCM_SEND_WAITS_TOTAL FCM_RECV_WAITS_TOTAL IDA_SEND_WAIT_TIME IDA_SENDS_TOTAL IDA_SEND_VOLUME IDA_RECV_WAIT_TIME IDA_RECVS_TOTAL IDA_RECV_VOLUME ROWS_DELETED ROWS_INSERTED ROWS_UPDATED TOTAL_HASH_JOINS TOTAL_HASH_LOOPS HASH_JOIN_OVERFLOWS HASH_JOIN_SMALL_OVERFLOWS POST_SHRTHRESHOLD_HASH_JOINS TOTAL_OLAP_FUNCS OLAP_FUNC_OVERFLOWS DYNAMIC_SQL_STMTS STATIC_SQL_STMTS FAILED_SQL_STMTS SELECT_SQL_STMTS UID_SQL_STMTS DDL_SQL_STMTS MERGE_SQL_STMTS XQUERY_STMTS IMPLICIT_REBINDS BINDS_PRECOMPILES INT_ROWS_DELETED INT_ROWS_INSERTED INT_ROWS_UPDATED CALL_SQL_STMTS POOL_COL_L_READS POOL_TEMP_COL_L_READS POOL_COL_P_READS POOL_TEMP_COL_P_READS POOL_COL_LBP_PAGES_FOUND POOL_COL_WRITES POOL_COL_GBP_L_READS POOL_COL_GBP_P_READS POOL_COL_GBP_INVALID_PAGES POOL_COL_GBP_INDEP_PAGES_FOUND_IN_LBP POOL_QUEUED_ASYNC_COL_REQS POOL_QUEUED_ASYNC_TEMP_COL_REQS POOL_QUEUED_ASYNC_COL_PAGES POOL_QUEUED_ASYNC_TEMP_COL_PAGES POOL_FAILED_ASYNC_COL_REQS POOL_FAILED_ASYNC_TEMP_COL_REQS TOTAL_COL_PROC_TIME TOTAL_COL_EXECUTIONS TOTAL_COL_TIME POST_THRESHOLD_HASH_JOINS POOL_CACHING_TIER_PAGE_READ_TIME POOL_CACHING_TIER_PAGE_WRITE_TIME POOL_DATA_CACHING_TIER_L_READS POOL_INDEX_CACHING_TIER_L_READS POOL_XDA_CACHING_TIER_L_READS POOL_COL_CACHING_TIER_L_READS POOL_DATA_CACHING_TIER_PAGE_WRITES POOL_INDEX_CACHING_TIER_PAGE_WRITES POOL_XDA_CACHING_TIER_PAGE_WRITES POOL_COL_CACHING_TIER_PAGE_WRITES POOL_DATA_CACHING_TIER_PAGE_UPDATES POOL_INDEX_CACHING_TIER_PAGE_UPDATES POOL_XDA_CACHING_TIER_PAGE_UPDATES POOL_COL_CACHING_TIER_PAGE_UPDATES POOL_DATA_CACHING_TIER_PAGES_FOUND POOL_INDEX_CACHING_TIER_PAGES_FOUND POOL_XDA_CACHING_TIER_PAGES_FOUND POOL_COL_CACHING_TIER_PAGES_FOUND POOL_DATA_CACHING_TIER_GBP_INVALID_PAGES POOL_INDEX_CACHING_TIER_GBP_INVALID_PAGES POOL_XDA_CACHING_TIER_GBP_INVALID_PAGES POOL_COL_CACHING_TIER_GBP_INVALID_PAGES POOL_DATA_CACHING_TIER_GBP_INDEP_PAGES_FOUND POOL_INDEX_CACHING_TIER_GBP_INDEP_PAGES_FOUND POOL_XDA_CACHING_TIER_GBP_INDEP_PAGES_FOUND POOL_COL_CACHING_TIER_GBP_INDEP_PAGES_FOUND TOTAL_HASH_GRPBYS HASH_GRPBY_OVERFLOWS POST_THRESHOLD_HASH_GRPBYS POST_THRESHOLD_OLAP_FUNCS POST_THRESHOLD_COL_VECTOR_CONSUMERS TOTAL_COL_VECTOR_CONSUMERS TOTAL_BACKUP_PROC_TIME TOTAL_BACKUPS TOTAL_BACKUP_TIME TOTAL_INDEX_BUILD_PROC_TIME TOTAL_INDEXES_BUILT TOTAL_INDEX_BUILD_TIME EXT_TABLE_RECV_WAIT_TIME EXT_TABLE_RECVS_TOTAL EXT_TABLE_RECV_VOLUME EXT_TABLE_READ_VOLUME EXT_TABLE_SEND_WAIT_TIME EXT_TABLE_SENDS_TOTAL EXT_TABLE_SEND_VOLUME EXT_TABLE_WRITE_VOLUME COL_VECTOR_CONSUMER_OVERFLOWS TOTAL_COL_SYNOPSIS_PROC_TIME TOTAL_COL_SYNOPSIS_EXECUTIONS TOTAL_COL_SYNOPSIS_TIME COL_SYNOPSIS_ROWS_INSERTED APPL_SECTION_INSERTS APPL_SECTION_LOOKUPS LOB_PREFETCH_WAIT_TIME LOB_PREFETCH_REQS FED_ROWS_DELETED FED_ROWS_INSERTED FED_ROWS_UPDATED FED_ROWS_READ FED_WAIT_TIME FED_WAITS_TOTAL ADM_OVERFLOWS ADM_BYPASS_ACT_TOTAL
 ------------- -------------------------- --------------- ---------------- ---------------- ------------------------- -------------------------- -------------------------- -------------------- --------------------------- --------------------- -------------------------- --------------------- -------------------------- --------------- ----------------- -------------- ---------- ---------------- ---------------- ----------------- ----------------- -------------------- ------------------- ------------------ -------------------- -------------------- ----------------- --------------------- ------------------ --------------- ------------------ --------------- -------------------- ----------------- --------------- -------------- -------------------------- ----------------------- ------------------------- --------------------------- ----------------------- -------------------- ------------------ ------------------ --------------- --------------------- --------------- ------------------------- ------------------- ---------------------------- ------------------- ----------------------- ---------- ------------- ----------------- ------------------ ---------------------- ----------------------- ---------------- --------------------- -------------- ------------------- ----------------- ---------------------- ---------------- --------------------- ------------------ ----------------------- ---------------- --------------- ----------------- ------------ ------------- ------------- --------- ------------- ----------- --------------- --------------- --------------- --------------- ----------------------- ----------------------- ----------------------- ----------------------- ------------------ ------------------ ------------------ ------------------ ------------------ ----------------- ----------------- --------------- --------------- -------------------- ----------------------- -------------- ------------------ -------------------- --------------------- ------------------ ----------------- ----------- ------------------ ----------------------- ------------------ ------------------ -------------------------------- --------------------------- --------------------------- ------------------------ -------------- ------------------- --------------------- ------------ ---------------- -------------------- ----------- --------------- ----------------------- ---------------------------- ------------------ ---------------------- ----------------- ----------------- ------------------------ ------------------- ------------------- --------------------------------- ---------------------------- ----------------- ---------------------- ------------------------- ----------- ------------- ----------------- ----------------- ----------------- ----------------- --------------- ------------------- -------------- --------------------- ----------------- ----------------- ------------------------------ -------------------- -------------------- -------------------- ------------------ ------------ -------- --------------------- --------------------- ------------------------- --------------------------- ---------------------- ---------------------- -------------------------- ---------------------------- -------------------- -------------------- ------------------------ -------------------------- --------------- ----------------- ------------------------------ -------------------------- --------------------------------- ------------------------ ---------------------------- ----------------------------- ------------------- ------------------------ ------------------------- --------------------------- ---------------------------- -------------------------- -------------------------------- --------------------------------- ------------------------------- ---------------------------- ---------------------------- ----------------------------- --------------------------- --------------------------------- ---------------------------------- -------------------------------- --------------------------- ---------------------------- -------------------------- -------------------------------- --------------------------------- ------------------------------- ---------------------------- ----------------------- --------------------- ---------------------- ---------- ------------- ------------------- ---------- ------------------- --------------------- ----------------------- ------------------------------- ---------------------- -------------------------- -------------------------------------- ----------------------------- --------------------------------- ------------------ -------------- -------------------------------------- --------------------------------------- ------------------------------------- ------------------- --------------- ----------------------- ---------------------------- ----------------------- ---------------------------- -------------------- -------------------- ------------------ --------------- --------------- ------------------ --------------- --------------- ------------ ------------- ------------ ---------------- ---------------- ------------------- ------------------------- ---------------------------- ---------------- ------------------- ----------------- ---------------- ---------------- ---------------- ------------- ------------- --------------- ------------ ---------------- ----------------- ---------------- ----------------- ---------------- -------------- ---------------- --------------------- ---------------- --------------------- ------------------------ --------------- -------------------- -------------------- -------------------------- ------------------------------------- -------------------------- ------------------------------- --------------------------- -------------------------------- -------------------------- ------------------------------- ------------------- -------------------- -------------- ------------------------- -------------------------------- --------------------------------- ------------------------------ ------------------------------- ----------------------------- ----------------------------- ---------------------------------- ----------------------------------- --------------------------------- --------------------------------- ----------------------------------- ------------------------------------ ---------------------------------- ---------------------------------- ---------------------------------- ----------------------------------- --------------------------------- --------------------------------- ---------------------------------------- ----------------------------------------- --------------------------------------- --------------------------------------- -------------------------------------------- --------------------------------------------- ------------------------------------------- ------------------------------------------- ----------------- -------------------- -------------------------- ------------------------- ----------------------------------- -------------------------- ---------------------- ------------- ----------------- --------------------------- ------------------- ---------------------- ------------------------ --------------------- --------------------- --------------------- ------------------------ --------------------- --------------------- ---------------------- ----------------------------- ---------------------------- ----------------------------- ----------------------- -------------------------- -------------------- -------------------- ---------------------- ----------------- ---------------- ----------------- ---------------- ------------- ------------- --------------- ------------- --------------------
             0 2021-10-13 10:57:08.054464               0                0               11 SYSDEFAULTSUBCLASS        SYSDEFAULTSYSTEMCLASS      2021-10-20 16:40:31.575986                    0                           0                     0                          0                     0                          0               0                 0              0          0                0                0                 0                 0                    0                   0                  0                    0                    0                 0                     0                  0               0                  0               0                    0                 0               0              0                          0                       0                         0                           0                       0                    0                  0                  0               0                     0               0                         0                   0                            0                   0                       0          0             0                 0                  0                      0                       0                0                     0              0                   0                 0                      0                0                     0                  0                       0                0               0                 0            0             0             0         0             0           0               0               0               0               0                       0                       0                       0                       0                  0                  0                  0                  0                  0                 0                 0               0               0                    0                       0              0                  0                    0                     0                  0                 0           0                  0                       0                  0                  0                                0                           0                           0                        0              0                   0                     0            0                0                    0           0               0                       0                            0                  0                      0                 0                 0                        0                   0                   0                                 0                            0                 0                      0                         0           0             0                 0                 0                 0                 0               0                   0              0                     0                 0                 0                              0                    0                    0                    0                  0            0        0                     0                     0                         0                           0                      0                      0                          0                            0                    0                    0                        0                          0               0                 0                              0                          0                                 0                        0                            0                             0                   0                        0                         0                           0                            0                          0                                0                                 0                               0                            0                            0                             0                           0                                 0                                  0                                0                           0                            0                          0                                0                                 0                               0                            0                       0                     0                      0          0             0                   0          0                   0                     0                       0                               0                      0                          0                                      0                             0                                 0                  0              0                                      0                                       0                                     0                   0               0                       0                            0                       0                            0                    0                    0                  0               0               0                  0               0               0            0             0            0                0                0                   0                         0                            0                0                   0                 0                0                0                0             0             0               0            0                0                 0                0                 0                0              0                0                     0                0                     0                        0               0                    0                    0                          0                                     0                          0                               0                           0                                0                          0                               0                   0                    0              0                         0                                0                                 0                              0                               0                             0                             0                                  0                                   0                                 0                                 0                                   0                                    0                                  0                                  0                                  0                                   0                                 0                                 0                                        0                                         0                                       0                                       0                                            0                                             0                                           0                                           0                 0                    0                          0                         0                                   0                          0                      0             0                 0                           0                   0                      0                        0                     0                     0                     0                        0                     0                     0                      0                             0                            0                             0                       0                          0                    0                    0                      0                 0                0                 0                0             0             0               0             0                    0
             0 2021-10-13 10:57:08.060286               0                0               13 SYSDEFAULTSUBCLASS        SYSDEFAULTUSERCLASS        2021-10-20 16:40:31.575986                    0                           0                563885                         98                 51124                          0               0                 0        4329190       7863            74336           177606            286419            198034                    0                   0            1627362               390924                11769           4126412           48898253981              69783         8207875             172886         8213915               105881           4340314           22447          23601                          1                       1                         2                       20933                     465                  650              51124             563984         7365167              19277333       579041331                  15084173            15042048                        34285              146210                   34285 4762093178      19668944         139115081           64466872               11496888                       0                2                     0     2869614434             5139057             23573                      0                1                     0              13196                       0             6047               0              4636      1728430       5778896      19616756        61             7           0         5544594         5202992      5051849566      4998473809                  337907                     424                52809172                  165184            5206687            5202568         4999040394         4998308625                  0        3641034554         750353376     37488042103     36439807887                    0                       0            622              20934                    0                     0                  0               121      146869               3786                   26256               9861              28088                             1640                        5537                        1640                     9375            137               11909                 39256          133          2272857                    0           0               0                 6099064                      5139178            9372218                 500650           1194880           1574440                     9792               29068                9850                              2544                         2592               149                      0                    884730      234046        237015              2112           4922666            106747           3126088        11960510             3273211        9376004                     0                 0                 0                              0                    0                    0                    0                  0            0        0                     0                     0                 150588396                           0                      0                      0                   64453676                            0                    0                    0                        1                          0               0                 0                              3                       1099                                 0                        0                            0                             0                   0                        0                         0                    14016157                       696876                          0                             1935                                 0                               0                        12347                     56319962                       3285175                           0                             46645                                  0                                0                           0                            0                          0                                0                                 0                               0                            0                 5124075                   121                      0        112             0                   0        274                   0                     0                       0                         1579903                 237000                    1591359                                1397721                        233534                           1409039              25787          56420                              150588396                                64453676                                     1                   0               0                  924683                            5                    9008                            0                 9008               924688                  0               0               0                  0               0               0      1180767       1346816       420538           175050                0                   0                         0                            0              137                   0           5130585          1166756            13730          2094909       2884800           222               6            0                0                 0                0                 0                0            503                0                     0                0                     0                        0               0                    0                    0                          0                                     0                          0                               0                           0                                0                          0                               0                   0                    0              0                         0                                0                                 0                              0                               0                             0                             0                                  0                                   0                                 0                                 0                                   0                                    0                                  0                                  0                                  0                                   0                                 0                                 0                                        0                                         0                                       0                                       0                                            0                                             0                                           0                                           0                 0                    0                          0                         0                                   0                          0                 716431             1            716757                           0                   0                      0                        0                     0                     0                     0                        0                     0                     0                      0                             0                            0                             0                       0                          0              1131593             15397163                    126               229                0                 0                0             0             0               0             0              5139171
             0 2021-10-13 10:57:08.063116               0                0                4 SYSDEFAULTMANAGEDSUBCLASS SYSDEFAULTUSERCLASS        2021-10-20 16:40:31.575986                    0                           0                     0                          0                     0                          0               0                 0              0          0                0                0                 0                 0                    0                   0                  0                    0                    0                 0                     0                  0               0                  0               0                    0                 0               0              0                          0                       0                         0                           0                       0                    0                  0                  0               0                     0               0                         0                   0                            0                   0                       0          0             0                 0                  0                      0                       0                0                     0              0                   0                 0                      0                0                     0                  0                       0                0               0                 0            0             0             0         0             0           0               0               0               0               0                       0                       0                       0                       0                  0                  0                  0                  0                  0                 0                 0               0               0                    0                       0              0                  0                    0                     0                  0                 0           0                  0                       0                  0                  0                                0                           0                           0                        0              0                   0                     0            0                0                    0           0               0                       0                            0                  0                      0                 0                 0                        0                   0                   0                                 0                            0                 0                      0                         0           0             0                 0                 0                 0                 0               0                   0              0                     0                 0                 0                              0                    0                    0                    0                  0            0        0                     0                     0                         0                           0                      0                      0                          0                            0                    0                    0                        0                          0               0                 0                              0                          0                                 0                        0                            0                             0                   0                        0                         0                           0                            0                          0                                0                                 0                               0                            0                            0                             0                           0                                 0                                  0                                0                           0                            0                          0                                0                                 0                               0                            0                       0                     0                      0          0             0                   0          0                   0                     0                       0                               0                      0                          0                                      0                             0                                 0                  0              0                                      0                                       0                                     0                   0               0                       0                            0                       0                            0                    0                    0                  0               0               0                  0               0               0            0             0            0                0                0                   0                         0                            0                0                   0                 0                0                0                0             0             0               0            0                0                 0                0                 0                0              0                0                     0                0                     0                        0               0                    0                    0                          0                                     0                          0                               0                           0                                0                          0                               0                   0                    0              0                         0                                0                                 0                              0                               0                             0                             0                                  0                                   0                                 0                                 0                                   0                                    0                                  0                                  0                                  0                                   0                                 0                                 0                                        0                                         0                                       0                                       0                                            0                                             0                                           0                                           0                 0                    0                          0                         0                                   0                          0                      0             0                 0                           0                   0                      0                        0                     0                     0                     0                        0                     0                     0                      0                             0                            0                             0                       0                          0                    0                    0                      0                 0                0                 0                0             0             0               0             0                    0
             0 2021-10-13 10:57:08.057379               0                0               12 SYSDEFAULTSUBCLASS        SYSDEFAULTMAINTENANCECLASS 2021-10-20 16:40:31.575986                    0                           0                     0                          0                     0                          0               0                 0              0          0                0                0                 0                 0                    0                   0                  0                    0                    0                 0                   366                 14            6004                 69            8330                    0                 0               0              0                          0                       0                         0                           0                       0                    0                  0                  0              84                 10415            5453                     10415                5453                            0                   0                       0        517             0                72                  4                      0                       0                0                     0        2678565                   0                 0                      0                0                     0                  0                       0                0               0                 0            0             0             0         0             0           0               0               0               0               0                       0                       0                       0                       0                  0                  0                  0                  0                  0                 0                 0         1333980          591785                    0                       0              0                  0                    0                     0                  0                 0           0                  0                       0                  0                  0                                0                           0                           0                        0              0                   0                     0            0                0                    0           0               0                       0                            0                  0                    154                 2               154                      176                2082                 176                                 0                            0                 0                      0                         0        2082          2082                 0             58296                 0                 0               0                   0              0                     0                 0                 0                              0                    0                    0                    0                  0            0        0                     0                     0                        72                           0                      0                      0                          4                            0                    0                    0                        0                          0               0                 0                              0                          5                                 0                        0                            0                             0                   0                        0                         0                           3                            0                          0                                0                                 0                               0                            0                           71                             0                           0                                 0                                  0                                0                           0                            0                          0                                0                                 0                               0                            0                       0                     0                      0          0             0                   0          0                   0                     0                       0                            4415                   2082                       4422                                   2846                          2082                              2852                  0              0                                     72                                       4                                     0                   0               0                       0                            0                       0                            0                    0                    0                  0               0               0                  0               0               0            0             0            0                0                0                   0                         0                            0                0                   0                 0             2084                1                0             0             0               0            0                0                 0                0                 0                0              0                0                     0                0                     0                        0               0                    0                    0                          0                                     0                          0                               0                           0                                0                          0                               0                   0                    0              0                         0                                0                                 0                              0                               0                             0                             0                                  0                                   0                                 0                                 0                                   0                                    0                                  0                                  0                                  0                                   0                                 0                                 0                                        0                                         0                                       0                                       0                                            0                                             0                                           0                                           0                 0                    0                          0                         0                                   0                          0                      0             0                 0                           0                   0                      0                        0                     0                     0                     0                        0                     0                     0                      0                             0                            0                             0                       0                          0                    0                    0                      0                 0                0                 0                0             0             0               0             0                    0
*/


--   WCSTATS_STATS
select * 
from WLM.WCSTATS_STATS
WHERE 1=1
fetch first 100 rows only
FOR READ ONLY WITH UR;
/*
PARTITION_KEY ACT_CPU_TIME_TOP ACT_ROWS_READ_TOP ACT_TOTAL COORD_ACT_EST_COST_AVG COORD_ACT_EXEC_TIME_AVG COORD_ACT_INTERARRIVAL_TIME_AVG COORD_ACT_LIFETIME_AVG COORD_ACT_LIFETIME_TOP COORD_ACT_QUEUE_TIME_AVG COST_ESTIMATE_TOP LAST_WLM_RESET             MON_INTERVAL_ID PARTITION_NUMBER ROWS_RETURNED_TOP STATISTICS_TIMESTAMP       TEMP_TABLESPACE_TOP WORK_ACTION_SET_ID WORK_ACTION_SET_NAME WORK_CLASS_ID WORK_CLASS_NAME
 ------------- ---------------- ----------------- --------- ---------------------- ----------------------- ------------------------------- ---------------------- ---------------------- ------------------------ ----------------- -------------------------- --------------- ---------------- ----------------- -------------------------- ------------------- ------------------ -------------------- ------------- -----------------
             0               -1                -1         0                     -1                      -1                              -1                     -1                     -1                       -1                -1 2021-10-13 10:57:08.091149               0                0                -1 2021-10-20 16:40:31.575986                  -1         2147483647 SYSDEFAULTUSERWAS       2147483647 SYSMANAGEDQUERIES
             0               -1                -1   5139178                     -1                      -1                              -1                     -1                     -1                       -1                -1 2021-10-13 10:57:08.091155               0                0                -1 2021-10-20 16:40:31.575986                  -1         2147483647 SYSDEFAULTUSERWAS               -1 *
*/

--   WLSTATS_STATS
select * 
from WLM.WLSTATS_STATS
WHERE 1=1
fetch first 100 rows only
FOR READ ONLY WITH UR;
/*
PARTITION_KEY ACT_CPU_TIME_TOP ACT_ROWS_READ_TOP ACT_THROUGHPUT ACT_TOP ACTIVE_COL_VECTOR_CONSUMERS_TOP ACTIVE_HASH_GRPBYS_TOP ACTIVE_HASH_JOINS_TOP ACTIVE_OLAP_FUNCS_TOP ACTIVE_PEAS_TOP ACTIVE_PEDS_TOP ACTIVE_SORT_CONSUMERS_TOP ACTIVE_SORTS_TOP ACTUAL_PARALLELISM_AVG ACTUAL_PARALLELISM_TOP AGENT_LOAD_TRGT_UTILIZATION_AVG AGENT_LOAD_TRGT_UTILIZATION_TOP APP_ACT_ABORTED_TOTAL APP_ACT_COMPLETED_TOTAL APP_ACT_REJECTED_TOTAL CONCURRENT_ACT_TOP CONCURRENT_WLO_ACT_TOP CONCURRENT_WLO_TOP COORD_ACT_ABORTED_TOTAL COORD_ACT_COMPLETED_TOTAL COORD_ACT_EST_COST_AVG COORD_ACT_EXEC_TIME_AVG COORD_ACT_INTERARRIVAL_TIME_AVG COORD_ACT_LIFETIME_AVG COORD_ACT_LIFETIME_TOP COORD_ACT_QUEUE_TIME_AVG COORD_ACT_REJECTED_TOTAL COST_ESTIMATE_TOP CPU_UTILIZATION DETAILS_XML                                                                                          EFF_PARALLELISM_AVG EFF_PARALLELISM_TOP LAST_WLM_RESET             LOCK_WAIT_TIME_GLOBAL_TOP LOCK_WAIT_TIME_TOP METRICS                                                                                              MON_INTERVAL_ID PARTITION_NUMBER ROWS_RETURNED_TOP SORT_CONSUMER_HEAP_TOP SORT_CONSUMER_SHRHEAP_TOP SORT_HEAP_TOP SORT_SHRHEAP_AVG  SORT_SHRHEAP_TOP SORT_SHRHEAP_UTILIZATION_AVG SORT_SHRHEAP_UTILIZATION_TOP STATISTICS_TIMESTAMP       TEMP_TABLESPACE_TOP TOTAL_CPU_TIME TOTAL_DISP_RUN_QUEUE_TIME UOW_COMPLETED_TOTAL UOW_LIFETIME_AVG UOW_THROUGHPUT UOW_TOTAL_TIME_TOP WLO_COMPLETED_TOTAL WORKLOAD_ID WORKLOAD_NAME
 ------------- ---------------- ----------------- -------------- ------- ------------------------------- ---------------------- --------------------- --------------------- --------------- --------------- ------------------------- ---------------- ---------------------- ---------------------- ------------------------------- ------------------------------- --------------------- ----------------------- ---------------------- ------------------ ---------------------- ------------------ ----------------------- ------------------------- ---------------------- ----------------------- ------------------------------- ---------------------- ---------------------- ------------------------ ------------------------ ----------------- --------------- ---------------------------------------------------------------------------------------------------- ------------------- ------------------- -------------------------- ------------------------- ------------------ ---------------------------------------------------------------------------------------------------- --------------- ---------------- ----------------- ---------------------- ------------------------- ------------- ----------------- ---------------- ---------------------------- ---------------------------- -------------------------- ------------------- -------------- ------------------------- ------------------- ---------------- -------------- ------------------ ------------------- ----------- ----------------------
             0               -1                -1              0       0                               0                      0                     0                     0               0               0                         0                0                    0.0                      0                             0.0                             0.0                     0                       0                      0                  0                      0                  0                       0                         0                     -1                      -1                              -1                     -1                     -1                       -1                        0                -1               0 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...                 0.0                   0 2021-10-13 10:57:08.041799                         0                  0 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...               0                0                -1                      0                         0             0               0.0                0                          0.0                          0.0 2021-10-20 16:40:31.575986                  -1              0                         0                   0                0              0                 -1                   0           2 SYSDEFAULTADMWORKLOAD
             0               -1                -1           1951     275                               0                      0                    10                     1               8               8                        25               25   0.023959637055450057                      8           0.0029579798776216406                             0.0                   121                 5123822                      0                275                     32                103                     121                   5138804                     -1                      -1                              -1                     -1                     -1                       -1                        0                -1              12 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7... 0.02395963700873529                   8 2021-10-13 10:57:08.03409                          0          301886470 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...               0                0                -1                      0                     12333             0 8724.889918922134            48000            4.362444959461067                         24.0 2021-10-20 16:40:31.575986                  -1     2869509892                         0             1223948             6807            464                 -1              236940           1 SYSDEFAULTUSERWORKLOAD
*/

--   WLMETRICS_STATS
select * 
from WLM.WLMETRICS_STATS
WHERE 1=1
fetch first 100 rows only
FOR READ ONLY WITH UR;
/*
PARTITION_KEY LAST_WLM_RESET             MON_INTERVAL_ID PARTITION_NUMBER STATISTICS_TIMESTAMP       WORKLOAD_ID WORKLOAD_NAME          WLM_QUEUE_TIME_TOTAL WLM_QUEUE_ASSIGNMENTS_TOTAL FCM_TQ_RECV_WAIT_TIME FCM_MESSAGE_RECV_WAIT_TIME FCM_TQ_SEND_WAIT_TIME FCM_MESSAGE_SEND_WAIT_TIME AGENT_WAIT_TIME AGENT_WAITS_TOTAL LOCK_WAIT_TIME LOCK_WAITS DIRECT_READ_TIME DIRECT_READ_REQS DIRECT_WRITE_TIME DIRECT_WRITE_REQS LOG_BUFFER_WAIT_TIME NUM_LOG_BUFFER_FULL LOG_DISK_WAIT_TIME LOG_DISK_WAITS_TOTAL TCPIP_RECV_WAIT_TIME TCPIP_RECVS_TOTAL CLIENT_IDLE_WAIT_TIME IPC_RECV_WAIT_TIME IPC_RECVS_TOTAL IPC_SEND_WAIT_TIME IPC_SENDS_TOTAL TCPIP_SEND_WAIT_TIME TCPIP_SENDS_TOTAL POOL_WRITE_TIME POOL_READ_TIME AUDIT_FILE_WRITE_WAIT_TIME AUDIT_FILE_WRITES_TOTAL AUDIT_SUBSYSTEM_WAIT_TIME AUDIT_SUBSYSTEM_WAITS_TOTAL DIAGLOG_WRITE_WAIT_TIME DIAGLOG_WRITES_TOTAL FCM_SEND_WAIT_TIME FCM_RECV_WAIT_TIME TOTAL_WAIT_TIME RQSTS_COMPLETED_TOTAL TOTAL_RQST_TIME APP_RQSTS_COMPLETED_TOTAL TOTAL_APP_RQST_TIME TOTAL_SECTION_SORT_PROC_TIME TOTAL_SECTION_SORTS TOTAL_SECTION_SORT_TIME ROWS_READ  ROWS_MODIFIED POOL_DATA_L_READS POOL_INDEX_L_READS POOL_TEMP_DATA_L_READS POOL_TEMP_INDEX_L_READS POOL_XDA_L_READS POOL_TEMP_XDA_L_READS TOTAL_CPU_TIME ACT_COMPLETED_TOTAL POOL_DATA_P_READS POOL_TEMP_DATA_P_READS POOL_XDA_P_READS POOL_TEMP_XDA_P_READS POOL_INDEX_P_READS POOL_TEMP_INDEX_P_READS POOL_DATA_WRITES POOL_XDA_WRITES POOL_INDEX_WRITES DIRECT_READS DIRECT_WRITES ROWS_RETURNED DEADLOCKS LOCK_TIMEOUTS LOCK_ESCALS FCM_SENDS_TOTAL FCM_RECVS_TOTAL FCM_SEND_VOLUME FCM_RECV_VOLUME FCM_MESSAGE_SENDS_TOTAL FCM_MESSAGE_RECVS_TOTAL FCM_MESSAGE_SEND_VOLUME FCM_MESSAGE_RECV_VOLUME FCM_TQ_SENDS_TOTAL FCM_TQ_RECVS_TOTAL FCM_TQ_SEND_VOLUME FCM_TQ_RECV_VOLUME TQ_TOT_SEND_SPILLS TCPIP_SEND_VOLUME TCPIP_RECV_VOLUME IPC_SEND_VOLUME IPC_RECV_VOLUME POST_THRESHOLD_SORTS POST_SHRTHRESHOLD_SORTS SORT_OVERFLOWS AUDIT_EVENTS_TOTAL ACT_REJECTED_TOTAL ACT_ABORTED_TOTAL TOTAL_SORTS TOTAL_ROUTINE_TIME TOTAL_COMPILE_PROC_TIME TOTAL_COMPILATIONS TOTAL_COMPILE_TIME TOTAL_IMPLICIT_COMPILE_PROC_TIME TOTAL_IMPLICIT_COMPILATIONS TOTAL_IMPLICIT_COMPILE_TIME TOTAL_RUNSTATS_PROC_TIME TOTAL_RUNSTATS TOTAL_RUNSTATS_TIME TOTAL_REORG_PROC_TIME TOTAL_REORGS TOTAL_REORG_TIME TOTAL_LOAD_PROC_TIME TOTAL_LOADS TOTAL_LOAD_TIME TOTAL_SECTION_PROC_TIME TOTAL_APP_SECTION_EXECUTIONS TOTAL_SECTION_TIME TOTAL_COMMIT_PROC_TIME TOTAL_APP_COMMITS TOTAL_COMMIT_TIME TOTAL_ROLLBACK_PROC_TIME TOTAL_APP_ROLLBACKS TOTAL_ROLLBACK_TIME TOTAL_ROUTINE_USER_CODE_PROC_TIME TOTAL_ROUTINE_USER_CODE_TIME THRESH_VIOLATIONS NUM_LW_THRESH_EXCEEDED TOTAL_ROUTINE_INVOCATIONS INT_COMMITS INT_ROLLBACKS CAT_CACHE_INSERTS CAT_CACHE_LOOKUPS PKG_CACHE_INSERTS PKG_CACHE_LOOKUPS ACT_RQSTS_TOTAL TOTAL_ACT_WAIT_TIME TOTAL_ACT_TIME LOCK_WAIT_TIME_GLOBAL LOCK_WAITS_GLOBAL RECLAIM_WAIT_TIME SPACEMAPPAGE_RECLAIM_WAIT_TIME LOCK_TIMEOUTS_GLOBAL LOCK_ESCALS_MAXLOCKS LOCK_ESCALS_LOCKLIST LOCK_ESCALS_GLOBAL CF_WAIT_TIME CF_WAITS POOL_DATA_GBP_L_READS POOL_DATA_GBP_P_READS POOL_DATA_LBP_PAGES_FOUND POOL_DATA_GBP_INVALID_PAGES POOL_INDEX_GBP_L_READS POOL_INDEX_GBP_P_READS POOL_INDEX_LBP_PAGES_FOUND POOL_INDEX_GBP_INVALID_PAGES POOL_XDA_GBP_L_READS POOL_XDA_GBP_P_READS POOL_XDA_LBP_PAGES_FOUND POOL_XDA_GBP_INVALID_PAGES EVMON_WAIT_TIME EVMON_WAITS_TOTAL TOTAL_EXTENDED_LATCH_WAIT_TIME TOTAL_EXTENDED_LATCH_WAITS TOTAL_STATS_FABRICATION_PROC_TIME TOTAL_STATS_FABRICATIONS TOTAL_STATS_FABRICATION_TIME TOTAL_SYNC_RUNSTATS_PROC_TIME TOTAL_SYNC_RUNSTATS TOTAL_SYNC_RUNSTATS_TIME TOTAL_DISP_RUN_QUEUE_TIME POOL_QUEUED_ASYNC_DATA_REQS POOL_QUEUED_ASYNC_INDEX_REQS POOL_QUEUED_ASYNC_XDA_REQS POOL_QUEUED_ASYNC_TEMP_DATA_REQS POOL_QUEUED_ASYNC_TEMP_INDEX_REQS POOL_QUEUED_ASYNC_TEMP_XDA_REQS POOL_QUEUED_ASYNC_OTHER_REQS POOL_QUEUED_ASYNC_DATA_PAGES POOL_QUEUED_ASYNC_INDEX_PAGES POOL_QUEUED_ASYNC_XDA_PAGES POOL_QUEUED_ASYNC_TEMP_DATA_PAGES POOL_QUEUED_ASYNC_TEMP_INDEX_PAGES POOL_QUEUED_ASYNC_TEMP_XDA_PAGES POOL_FAILED_ASYNC_DATA_REQS POOL_FAILED_ASYNC_INDEX_REQS POOL_FAILED_ASYNC_XDA_REQS POOL_FAILED_ASYNC_TEMP_DATA_REQS POOL_FAILED_ASYNC_TEMP_INDEX_REQS POOL_FAILED_ASYNC_TEMP_XDA_REQS POOL_FAILED_ASYNC_OTHER_REQS APP_ACT_COMPLETED_TOTAL APP_ACT_ABORTED_TOTAL APP_ACT_REJECTED_TOTAL TOTAL_PEDS DISABLED_PEDS POST_THRESHOLD_PEDS TOTAL_PEAS POST_THRESHOLD_PEAS TQ_SORT_HEAP_REQUESTS TQ_SORT_HEAP_REJECTIONS TOTAL_CONNECT_REQUEST_PROC_TIME TOTAL_CONNECT_REQUESTS TOTAL_CONNECT_REQUEST_TIME TOTAL_CONNECT_AUTHENTICATION_PROC_TIME TOTAL_CONNECT_AUTHENTICATIONS TOTAL_CONNECT_AUTHENTICATION_TIME PREFETCH_WAIT_TIME PREFETCH_WAITS POOL_DATA_GBP_INDEP_PAGES_FOUND_IN_LBP POOL_INDEX_GBP_INDEP_PAGES_FOUND_IN_LBP POOL_XDA_GBP_INDEP_PAGES_FOUND_IN_LBP COMM_EXIT_WAIT_TIME COMM_EXIT_WAITS FCM_TQ_RECV_WAITS_TOTAL FCM_MESSAGE_RECV_WAITS_TOTAL FCM_TQ_SEND_WAITS_TOTAL FCM_MESSAGE_SEND_WAITS_TOTAL FCM_SEND_WAITS_TOTAL FCM_RECV_WAITS_TOTAL IDA_SEND_WAIT_TIME IDA_SENDS_TOTAL IDA_SEND_VOLUME IDA_RECV_WAIT_TIME IDA_RECVS_TOTAL IDA_RECV_VOLUME ROWS_DELETED ROWS_INSERTED ROWS_UPDATED TOTAL_HASH_JOINS TOTAL_HASH_LOOPS HASH_JOIN_OVERFLOWS HASH_JOIN_SMALL_OVERFLOWS POST_SHRTHRESHOLD_HASH_JOINS TOTAL_OLAP_FUNCS OLAP_FUNC_OVERFLOWS DYNAMIC_SQL_STMTS STATIC_SQL_STMTS FAILED_SQL_STMTS SELECT_SQL_STMTS UID_SQL_STMTS DDL_SQL_STMTS MERGE_SQL_STMTS XQUERY_STMTS IMPLICIT_REBINDS BINDS_PRECOMPILES INT_ROWS_DELETED INT_ROWS_INSERTED INT_ROWS_UPDATED CALL_SQL_STMTS POOL_COL_L_READS POOL_TEMP_COL_L_READS POOL_COL_P_READS POOL_TEMP_COL_P_READS POOL_COL_LBP_PAGES_FOUND POOL_COL_WRITES POOL_COL_GBP_L_READS POOL_COL_GBP_P_READS POOL_COL_GBP_INVALID_PAGES POOL_COL_GBP_INDEP_PAGES_FOUND_IN_LBP POOL_QUEUED_ASYNC_COL_REQS POOL_QUEUED_ASYNC_TEMP_COL_REQS POOL_QUEUED_ASYNC_COL_PAGES POOL_QUEUED_ASYNC_TEMP_COL_PAGES POOL_FAILED_ASYNC_COL_REQS POOL_FAILED_ASYNC_TEMP_COL_REQS TOTAL_COL_PROC_TIME TOTAL_COL_EXECUTIONS TOTAL_COL_TIME POST_THRESHOLD_HASH_JOINS POOL_CACHING_TIER_PAGE_READ_TIME POOL_CACHING_TIER_PAGE_WRITE_TIME POOL_DATA_CACHING_TIER_L_READS POOL_INDEX_CACHING_TIER_L_READS POOL_XDA_CACHING_TIER_L_READS POOL_COL_CACHING_TIER_L_READS POOL_DATA_CACHING_TIER_PAGE_WRITES POOL_INDEX_CACHING_TIER_PAGE_WRITES POOL_XDA_CACHING_TIER_PAGE_WRITES POOL_COL_CACHING_TIER_PAGE_WRITES POOL_DATA_CACHING_TIER_PAGE_UPDATES POOL_INDEX_CACHING_TIER_PAGE_UPDATES POOL_XDA_CACHING_TIER_PAGE_UPDATES POOL_COL_CACHING_TIER_PAGE_UPDATES POOL_DATA_CACHING_TIER_PAGES_FOUND POOL_INDEX_CACHING_TIER_PAGES_FOUND POOL_XDA_CACHING_TIER_PAGES_FOUND POOL_COL_CACHING_TIER_PAGES_FOUND POOL_DATA_CACHING_TIER_GBP_INVALID_PAGES POOL_INDEX_CACHING_TIER_GBP_INVALID_PAGES POOL_XDA_CACHING_TIER_GBP_INVALID_PAGES POOL_COL_CACHING_TIER_GBP_INVALID_PAGES POOL_DATA_CACHING_TIER_GBP_INDEP_PAGES_FOUND POOL_INDEX_CACHING_TIER_GBP_INDEP_PAGES_FOUND POOL_XDA_CACHING_TIER_GBP_INDEP_PAGES_FOUND POOL_COL_CACHING_TIER_GBP_INDEP_PAGES_FOUND TOTAL_HASH_GRPBYS HASH_GRPBY_OVERFLOWS POST_THRESHOLD_HASH_GRPBYS POST_THRESHOLD_OLAP_FUNCS POST_THRESHOLD_COL_VECTOR_CONSUMERS TOTAL_COL_VECTOR_CONSUMERS TOTAL_BACKUP_PROC_TIME TOTAL_BACKUPS TOTAL_BACKUP_TIME TOTAL_INDEX_BUILD_PROC_TIME TOTAL_INDEXES_BUILT TOTAL_INDEX_BUILD_TIME EXT_TABLE_RECV_WAIT_TIME EXT_TABLE_RECVS_TOTAL EXT_TABLE_RECV_VOLUME EXT_TABLE_READ_VOLUME EXT_TABLE_SEND_WAIT_TIME EXT_TABLE_SENDS_TOTAL EXT_TABLE_SEND_VOLUME EXT_TABLE_WRITE_VOLUME COL_VECTOR_CONSUMER_OVERFLOWS TOTAL_COL_SYNOPSIS_PROC_TIME TOTAL_COL_SYNOPSIS_EXECUTIONS TOTAL_COL_SYNOPSIS_TIME COL_SYNOPSIS_ROWS_INSERTED APPL_SECTION_INSERTS APPL_SECTION_LOOKUPS LOB_PREFETCH_WAIT_TIME LOB_PREFETCH_REQS FED_ROWS_DELETED FED_ROWS_INSERTED FED_ROWS_UPDATED FED_ROWS_READ FED_WAIT_TIME FED_WAITS_TOTAL ADM_OVERFLOWS ADM_BYPASS_ACT_TOTAL
 ------------- -------------------------- --------------- ---------------- -------------------------- ----------- ---------------------- -------------------- --------------------------- --------------------- -------------------------- --------------------- -------------------------- --------------- ----------------- -------------- ---------- ---------------- ---------------- ----------------- ----------------- -------------------- ------------------- ------------------ -------------------- -------------------- ----------------- --------------------- ------------------ --------------- ------------------ --------------- -------------------- ----------------- --------------- -------------- -------------------------- ----------------------- ------------------------- --------------------------- ----------------------- -------------------- ------------------ ------------------ --------------- --------------------- --------------- ------------------------- ------------------- ---------------------------- ------------------- ----------------------- ---------- ------------- ----------------- ------------------ ---------------------- ----------------------- ---------------- --------------------- -------------- ------------------- ----------------- ---------------------- ---------------- --------------------- ------------------ ----------------------- ---------------- --------------- ----------------- ------------ ------------- ------------- --------- ------------- ----------- --------------- --------------- --------------- --------------- ----------------------- ----------------------- ----------------------- ----------------------- ------------------ ------------------ ------------------ ------------------ ------------------ ----------------- ----------------- --------------- --------------- -------------------- ----------------------- -------------- ------------------ ------------------ ----------------- ----------- ------------------ ----------------------- ------------------ ------------------ -------------------------------- --------------------------- --------------------------- ------------------------ -------------- ------------------- --------------------- ------------ ---------------- -------------------- ----------- --------------- ----------------------- ---------------------------- ------------------ ---------------------- ----------------- ----------------- ------------------------ ------------------- ------------------- --------------------------------- ---------------------------- ----------------- ---------------------- ------------------------- ----------- ------------- ----------------- ----------------- ----------------- ----------------- --------------- ------------------- -------------- --------------------- ----------------- ----------------- ------------------------------ -------------------- -------------------- -------------------- ------------------ ------------ -------- --------------------- --------------------- ------------------------- --------------------------- ---------------------- ---------------------- -------------------------- ---------------------------- -------------------- -------------------- ------------------------ -------------------------- --------------- ----------------- ------------------------------ -------------------------- --------------------------------- ------------------------ ---------------------------- ----------------------------- ------------------- ------------------------ ------------------------- --------------------------- ---------------------------- -------------------------- -------------------------------- --------------------------------- ------------------------------- ---------------------------- ---------------------------- ----------------------------- --------------------------- --------------------------------- ---------------------------------- -------------------------------- --------------------------- ---------------------------- -------------------------- -------------------------------- --------------------------------- ------------------------------- ---------------------------- ----------------------- --------------------- ---------------------- ---------- ------------- ------------------- ---------- ------------------- --------------------- ----------------------- ------------------------------- ---------------------- -------------------------- -------------------------------------- ----------------------------- --------------------------------- ------------------ -------------- -------------------------------------- --------------------------------------- ------------------------------------- ------------------- --------------- ----------------------- ---------------------------- ----------------------- ---------------------------- -------------------- -------------------- ------------------ --------------- --------------- ------------------ --------------- --------------- ------------ ------------- ------------ ---------------- ---------------- ------------------- ------------------------- ---------------------------- ---------------- ------------------- ----------------- ---------------- ---------------- ---------------- ------------- ------------- --------------- ------------ ---------------- ----------------- ---------------- ----------------- ---------------- -------------- ---------------- --------------------- ---------------- --------------------- ------------------------ --------------- -------------------- -------------------- -------------------------- ------------------------------------- -------------------------- ------------------------------- --------------------------- -------------------------------- -------------------------- ------------------------------- ------------------- -------------------- -------------- ------------------------- -------------------------------- --------------------------------- ------------------------------ ------------------------------- ----------------------------- ----------------------------- ---------------------------------- ----------------------------------- --------------------------------- --------------------------------- ----------------------------------- ------------------------------------ ---------------------------------- ---------------------------------- ---------------------------------- ----------------------------------- --------------------------------- --------------------------------- ---------------------------------------- ----------------------------------------- --------------------------------------- --------------------------------------- -------------------------------------------- --------------------------------------------- ------------------------------------------- ------------------------------------------- ----------------- -------------------- -------------------------- ------------------------- ----------------------------------- -------------------------- ---------------------- ------------- ----------------- --------------------------- ------------------- ---------------------- ------------------------ --------------------- --------------------- --------------------- ------------------------ --------------------- --------------------- ---------------------- ----------------------------- ---------------------------- ----------------------------- ----------------------- -------------------------- -------------------- -------------------- ---------------------- ----------------- ---------------- ----------------- ---------------- ------------- ------------- --------------- ------------- --------------------
             0 2021-10-13 10:57:08.041799               0                0 2021-10-20 16:40:31.575986           2 SYSDEFAULTADMWORKLOAD                     0                           0                     0                          0                     0                          0               0                 0              0          0                0                0                 0                 0                    0                   0                  0                    0                    0                 0                     0                  0               0                  0               0                    0                 0               0              0                          0                       0                         0                           0                       0                    0                  0                  0               0                     0               0                         0                   0                            0                   0                       0          0             0                 0                  0                      0                       0                0                     0              0                   0                 0                      0                0                     0                  0                       0                0               0                 0            0             0             0         0             0           0               0               0               0               0                       0                       0                       0                       0                  0                  0                  0                  0                  0                 0                 0               0               0                    0                       0              0                  0                  0                 0           0                  0                       0                  0                  0                                0                           0                           0                        0              0                   0                     0            0                0                    0           0               0                       0                            0                  0                      0                 0                 0                        0                   0                   0                                 0                            0                 0                      0                         0           0             0                 0                 0                 0                 0               0                   0              0                     0                 0                 0                              0                    0                    0                    0                  0            0        0                     0                     0                         0                           0                      0                      0                          0                            0                    0                    0                        0                          0               0                 0                              0                          0                                 0                        0                            0                             0                   0                        0                         0                           0                            0                          0                                0                                 0                               0                            0                            0                             0                           0                                 0                                  0                                0                           0                            0                          0                                0                                 0                               0                            0                       0                     0                      0          0             0                   0          0                   0                     0                       0                               0                      0                          0                                      0                             0                                 0                  0              0                                      0                                       0                                     0                   0               0                       0                            0                       0                            0                    0                    0                  0               0               0                  0               0               0            0             0            0                0                0                   0                         0                            0                0                   0                 0                0                0                0             0             0               0            0                0                 0                0                 0                0              0                0                     0                0                     0                        0               0                    0                    0                          0                                     0                          0                               0                           0                                0                          0                               0                   0                    0              0                         0                                0                                 0                              0                               0                             0                             0                                  0                                   0                                 0                                 0                                   0                                    0                                  0                                  0                                  0                                   0                                 0                                 0                                        0                                         0                                       0                                       0                                            0                                             0                                           0                                           0                 0                    0                          0                         0                                   0                          0                      0             0                 0                           0                   0                      0                        0                     0                     0                     0                        0                     0                     0                      0                             0                            0                             0                       0                          0                    0                    0                      0                 0                0                 0                0             0             0               0             0                    0
             0 2021-10-13 10:57:08.03409                0                0 2021-10-20 16:40:31.575986           1 SYSDEFAULTUSERWORKLOAD                    0                           0                563885                         98                 51124                          0               0                 0        4329190       7863            74336           177606            286419            198034                    0                   0            1627362               390924                11769           4126412           48898222506              69774         8205793             172886         8213915               105881           4340314           22447          23601                          1                       1                         2                       20933                     465                  650              51124             563984         7365158              19273169       579041172                  15080009            15041889                        34285              146210                   34285 4762093178      19668872         139115009           64466723               11496888                       0                2                     0     2869509892             5138985             23573                      0                1                     0              13196                       0             6047               0              4636      1728430       5778896      19616756        61             7           0         5544594         5202992      5051849566      4998473809                  337907                     424                52809172                  165184            5206687            5202568         4999040394         4998308625                  0        3641034554         750353376     37488042103     36438645722                    0                       0            622              20934                  0               121      146869               3786                   26256               9861              28088                             1640                        5537                        1640                     9375            137               11909                 39256          133          2272857                    0           0               0                 6099063                      5139106            9372217                 500650           1194880           1574440                     9792               29068                9850                              2544                         2592               149                      0                    884730      234046        237015              2112           4922666            106747           3126088        11960438             3273211        9376003                     0                 0                 0                              0                    0                    0                    0                  0            0        0                     0                     0                 150588324                           0                      0                      0                   64453527                            0                    0                    0                        1                          0               0                 0                              3                       1099                                 0                        0                            0                             0                   0                        0                         0                    14016157                       696876                          0                             1935                                 0                               0                        12347                     56319962                       3285175                           0                             46645                                  0                                0                           0                            0                          0                                0                                 0                               0                            0                 5124003                   121                      0        112             0                   0        274                   0                     0                       0                         1579903                 237000                    1591359                                1397721                        233534                           1409039              25787          56420                              150588324                                64453527                                     1                   0               0                  924683                            5                    9008                            0                 9008               924688                  0               0               0                  0               0               0      1180767       1346744       420538           175050                0                   0                         0                            0              137                   0           5130585          1166756            13730          2094909       2884728           222               6            0                0                 0                0                 0                0            503                0                     0                0                     0                        0               0                    0                    0                          0                                     0                          0                               0                           0                                0                          0                               0                   0                    0              0                         0                                0                                 0                              0                               0                             0                             0                                  0                                   0                                 0                                 0                                   0                                    0                                  0                                  0                                  0                                   0                                 0                                 0                                        0                                         0                                       0                                       0                                            0                                             0                                           0                                           0                 0                    0                          0                         0                                   0                          0                 716431             1            716757                           0                   0                      0                        0                     0                     0                     0                        0                     0                     0                      0                             0                            0                             0                       0                          0              1131593             15397163                    126               229                0                 0                0             0             0               0             0              5139099
*/

--   QSTATS_STATS
select * 
from WLM.QSTATS_STATS
WHERE 1=1
fetch first 100 rows only
FOR READ ONLY WITH UR;
/*
 PARTITION_KEY LAST_WLM_RESET             MON_INTERVAL_ID PARTITION_NUMBER QUEUE_ASSIGNMENTS_TOTAL QUEUE_SIZE_TOP QUEUE_TIME_TOTAL SERVICE_SUBCLASS_NAME     SERVICE_SUPERCLASS_NAME STATISTICS_TIMESTAMP       THRESHOLD_DOMAIN THRESHOLD_NAME       THRESHOLD_PREDICATE         THRESHOLDID WORK_ACTION_SET_NAME WORK_CLASS_NAME
 ------------- -------------------------- --------------- ---------------- ----------------------- -------------- ---------------- ------------------------- ----------------------- -------------------------- ---------------- -------------------- --------------------------- ----------- -------------------- ---------------
             0 2021-10-13 10:57:08.091185               0                0                       0              0                0 SYSDEFAULTMANAGEDSUBCLASS SYSDEFAULTUSERCLASS     2021-10-20 16:40:31.575986 Service Subclass SYSDEFAULTCONCURRENT ConcurrentDBCoordActivities  2147483647                      
*/

--   HISTOGRAMBIN_STATS 
-- if empty, check COLLECT AGGREGATE ACTIVITY keyword in default service class
-- The TOP value -1 means infinity. If any activity runs over 21600000 milliseconds, the NUMBER_IN_BIN for the infinite bin would not be 0. 
select * 
from WLM.HISTOGRAMBIN_STATS
WHERE 1=1
fetch first 1000 rows only
FOR READ ONLY WITH UR;
/*
 PARTITION_KEY BIN_ID BOTTOM   HISTOGRAM_TYPE    MON_INTERVAL_ID NUMBER_IN_BIN PARTITION_NUMBER SERVICE_CLASS_ID STATISTICS_TIMESTAMP       TOP      WORK_ACTION_SET_ID WORK_CLASS_ID WORKLOAD_ID
 ------------- ------ -------- ----------------- --------------- ------------- ---------------- ---------------- -------------------------- -------- ------------------ ------------- -----------
             0      1        0 CoordActLifetime                0          1222                0               13 2021-10-20 17:45:40.614045        1                  0             0           0
             0      2        1 CoordActLifetime                0            25                0               13 2021-10-20 17:45:40.614045        2                  0             0           0
             0      3        2 CoordActLifetime                0            24                0               13 2021-10-20 17:45:40.614045        3                  0             0           0
             0      4        3 CoordActLifetime                0            20                0               13 2021-10-20 17:45:40.614045        5                  0             0           0
             0      5        5 CoordActLifetime                0            10                0               13 2021-10-20 17:45:40.614045        8                  0             0           0
             0      6        8 CoordActLifetime                0             2                0               13 2021-10-20 17:45:40.614045       12                  0             0           0
             0      7       12 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045       19                  0             0           0
             0      8       19 CoordActLifetime                0             3                0               13 2021-10-20 17:45:40.614045       29                  0             0           0
             0      9       29 CoordActLifetime                0             3                0               13 2021-10-20 17:45:40.614045       44                  0             0           0
             0     10       44 CoordActLifetime                0            15                0               13 2021-10-20 17:45:40.614045       68                  0             0           0
             0     11       68 CoordActLifetime                0             6                0               13 2021-10-20 17:45:40.614045      103                  0             0           0
             0     12      103 CoordActLifetime                0             8                0               13 2021-10-20 17:45:40.614045      158                  0             0           0
             0     13      158 CoordActLifetime                0             4                0               13 2021-10-20 17:45:40.614045      241                  0             0           0
             0     14      241 CoordActLifetime                0             4                0               13 2021-10-20 17:45:40.614045      369                  0             0           0
             0     15      369 CoordActLifetime                0             8                0               13 2021-10-20 17:45:40.614045      562                  0             0           0
             0     16      562 CoordActLifetime                0            10                0               13 2021-10-20 17:45:40.614045      858                  0             0           0
             0     17      858 CoordActLifetime                0             6                0               13 2021-10-20 17:45:40.614045     1309                  0             0           0
             0     18     1309 CoordActLifetime                0             9                0               13 2021-10-20 17:45:40.614045     1997                  0             0           0
             0     19     1997 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045     3046                  0             0           0
             0     20     3046 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045     4647                  0             0           0
             0     21     4647 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045     7089                  0             0           0
             0     22     7089 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045    10813                  0             0           0
             0     23    10813 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045    16493                  0             0           0
             0     24    16493 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045    25157                  0             0           0
             0     25    25157 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045    38373                  0             0           0
             0     26    38373 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045    58532                  0             0           0
             0     27    58532 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045    89280                  0             0           0
             0     28    89280 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045   136181                  0             0           0
             0     29   136181 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045   207720                  0             0           0
             0     30   207720 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045   316840                  0             0           0
             0     31   316840 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045   483283                  0             0           0
             0     32   483283 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045   737162                  0             0           0
             0     33   737162 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045  1124409                  0             0           0
             0     34  1124409 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045  1715085                  0             0           0
             0     35  1715085 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045  2616055                  0             0           0
             0     36  2616055 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045  3990325                  0             0           0
             0     37  3990325 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045  6086529                  0             0           0
             0     38  6086529 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045  9283913                  0             0           0
             0     39  9283913 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045 14160950                  0             0           0
             0     40 14160950 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045 21600000                  0             0           0
             0     41 21600000 CoordActLifetime                0             0                0               13 2021-10-20 17:45:40.614045       -1                  0             0           0
             0      1        0 CoordActExecTime                0          1301                0               13 2021-10-20 17:45:40.614045        1                  0             0           0
             0      2        1 CoordActExecTime                0            33                0               13 2021-10-20 17:45:40.614045        2                  0             0           0
             0      3        2 CoordActExecTime                0            25                0               13 2021-10-20 17:45:40.614045        3                  0             0           0
             0      4        3 CoordActExecTime                0            10                0               13 2021-10-20 17:45:40.614045        5                  0             0           0
             0      5        5 CoordActExecTime                0             7                0               13 2021-10-20 17:45:40.614045        8                  0             0           0
             0      6        8 CoordActExecTime                0             2                0               13 2021-10-20 17:45:40.614045       12                  0             0           0
             0      7       12 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045       19                  0             0           0
             0      8       19 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045       29                  0             0           0
             0      9       29 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045       44                  0             0           0
             0     10       44 CoordActExecTime                0             1                0               13 2021-10-20 17:45:40.614045       68                  0             0           0
             0     11       68 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045      103                  0             0           0
             0     12      103 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045      158                  0             0           0
             0     13      158 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045      241                  0             0           0
             0     14      241 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045      369                  0             0           0
             0     15      369 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045      562                  0             0           0
             0     16      562 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045      858                  0             0           0
             0     17      858 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045     1309                  0             0           0
             0     18     1309 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045     1997                  0             0           0
             0     19     1997 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045     3046                  0             0           0
             0     20     3046 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045     4647                  0             0           0
             0     21     4647 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045     7089                  0             0           0
             0     22     7089 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045    10813                  0             0           0
             0     23    10813 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045    16493                  0             0           0
             0     24    16493 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045    25157                  0             0           0
             0     25    25157 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045    38373                  0             0           0
             0     26    38373 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045    58532                  0             0           0
             0     27    58532 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045    89280                  0             0           0
             0     28    89280 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045   136181                  0             0           0
             0     29   136181 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045   207720                  0             0           0
             0     30   207720 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045   316840                  0             0           0
             0     31   316840 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045   483283                  0             0           0
             0     32   483283 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045   737162                  0             0           0
             0     33   737162 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045  1124409                  0             0           0
             0     34  1124409 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045  1715085                  0             0           0
             0     35  1715085 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045  2616055                  0             0           0
             0     36  2616055 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045  3990325                  0             0           0
             0     37  3990325 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045  6086529                  0             0           0
             0     38  6086529 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045  9283913                  0             0           0
             0     39  9283913 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045 14160950                  0             0           0
             0     40 14160950 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045 21600000                  0             0           0
             0     41 21600000 CoordActExecTime                0             0                0               13 2021-10-20 17:45:40.614045       -1                  0             0           0
             0      1        0 CoordActQueueTime               0          1379                0               13 2021-10-20 17:45:40.614045        1                  0             0           0
             0      2        1 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045        2                  0             0           0
             0      3        2 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045        3                  0             0           0
             0      4        3 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045        5                  0             0           0
             0      5        5 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045        8                  0             0           0
             0      6        8 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045       12                  0             0           0
             0      7       12 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045       19                  0             0           0
             0      8       19 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045       29                  0             0           0
             0      9       29 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045       44                  0             0           0
             0     10       44 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045       68                  0             0           0
             0     11       68 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045      103                  0             0           0
             0     12      103 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045      158                  0             0           0
             0     13      158 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045      241                  0             0           0
             0     14      241 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045      369                  0             0           0
             0     15      369 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045      562                  0             0           0
             0     16      562 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045      858                  0             0           0
             0     17      858 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045     1309                  0             0           0
             0     18     1309 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045     1997                  0             0           0
             0     19     1997 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045     3046                  0             0           0
             0     20     3046 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045     4647                  0             0           0
             0     21     4647 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045     7089                  0             0           0
             0     22     7089 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045    10813                  0             0           0
             0     23    10813 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045    16493                  0             0           0
             0     24    16493 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045    25157                  0             0           0
             0     25    25157 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045    38373                  0             0           0
             0     26    38373 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045    58532                  0             0           0
             0     27    58532 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045    89280                  0             0           0
             0     28    89280 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045   136181                  0             0           0
             0     29   136181 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045   207720                  0             0           0
             0     30   207720 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045   316840                  0             0           0
             0     31   316840 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045   483283                  0             0           0
             0     32   483283 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045   737162                  0             0           0
             0     33   737162 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045  1124409                  0             0           0
             0     34  1124409 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045  1715085                  0             0           0
             0     35  1715085 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045  2616055                  0             0           0
             0     36  2616055 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045  3990325                  0             0           0
             0     37  3990325 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045  6086529                  0             0           0
             0     38  6086529 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045  9283913                  0             0           0
             0     39  9283913 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045 14160950                  0             0           0
             0     40 14160950 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045 21600000                  0             0           0
             0     41 21600000 CoordActQueueTime               0             0                0               13 2021-10-20 17:45:40.614045       -1                  0             0           0
*/

-- HISTOGRAMBIN * SYSCAT.SERVICECLASSES
DROP VIEW WLM.V_HISTOGRAMS;
CREATE VIEW WLM.V_HISTOGRAMS AS
SELECT DISTINCT 
SUBSTR(HISTOGRAM_TYPE,1,24) AS HISTOGRAM_TYPE, 
SUBSTR(PARENTSERVICECLASSNAME,1,24) AS SERVICE_SUPERCLASS, 
SUBSTR(SERVICECLASSNAME,1,24) AS SERVICE_SUBCLASS, 
TOP AS BIN_TOP, 
SUM(NUMBER_IN_BIN) AS NUMBER_IN_BIN 
FROM WLM.HISTOGRAMBIN_STATS H 
INNER JOIN SYSCAT.SERVICECLASSES S ON (H.SERVICE_CLASS_ID = S.SERVICECLASSID) 
GROUP BY HISTOGRAM_TYPE, PARENTSERVICECLASSNAME, SERVICECLASSNAME, TOP
;

COMMENT ON TABLE WLM.V_HISTOGRAMS IS 'TO EXTRACT HISTOGRAMS / PDA 2021-10-20';

SELECT *
from  WLM.V_HISTOGRAMS
where 1=1
and HISTOGRAM_TYPE = 'CoordActExecTime'
order by HISTOGRAM_TYPE, BIN_TOP
FOR READ ONLY WITH UR;

--   OSMETRICS_STATS
select * 
from WLM.OSMETRICS_STATS
WHERE 1=1
fetch first 100 rows only
FOR READ ONLY WITH UR;
/*
 PARTITION_KEY CPU_CONFIGURED CPU_CORES_PER_SOCKET CPU_HMT_DEGREE CPU_IDLE       CPU_IOWAIT  CPU_LOAD_LONG      CPU_LOAD_MEDIUM    CPU_LOAD_SHORT CPU_ONLINE CPU_SPEED CPU_SYSTEM     CPU_TIMEBASE CPU_TOTAL CPU_USAGE_TOTAL CPU_USER       LAST_WLM_RESET            MEMORY_FREE MEMORY_SWAP_FREE MEMORY_SWAP_TOTAL MEMORY_TOTAL MON_INTERVAL_ID PARTITION_NUMBER STATISTICS_TIMESTAMP       SWAP_PAGE_SIZE SWAP_PAGES_IN SWAP_PAGES_OUT VIRTUAL_MEM_FREE VIRTUAL_MEM_RESERVED VIRTUAL_MEM_TOTAL
 ------------- -------------- -------------------- -------------- -------------- ----------- ------------------ ------------------ -------------- ---------- --------- -------------- ------------ --------- --------------- -------------- ------------------------- ----------- ---------------- ----------------- ------------ --------------- ---------------- -------------------------- -------------- ------------- -------------- ---------------- -------------------- -----------------
             0             96                    8              8 86837054899772 96883291444 10.954071044921875 11.222000122070312   14.017578125         72      4024 54653577041276         NULL        96              54 73560501068308 2021-10-13 10:57:07.99052      107558             7156              7296       183296               0                0 2021-10-20 16:40:31.575986           4096             0              0           114714                 NULL            190592
*/

--   SUPERCLASSMETRICS_STATS
select * 
from WLM.SUPERCLASSMETRICS_STATS
WHERE 1=1
fetch first 100 rows only
FOR READ ONLY WITH UR;
/*
 PARTITION_KEY LAST_WLM_RESET             MON_INTERVAL_ID PARTITION_NUMBER SERVICE_CLASS_ID SERVICE_SUPERCLASS_NAME    STATISTICS_TIMESTAMP       WLM_QUEUE_TIME_TOTAL WLM_QUEUE_ASSIGNMENTS_TOTAL FCM_TQ_RECV_WAIT_TIME FCM_MESSAGE_RECV_WAIT_TIME FCM_TQ_SEND_WAIT_TIME FCM_MESSAGE_SEND_WAIT_TIME AGENT_WAIT_TIME AGENT_WAITS_TOTAL LOCK_WAIT_TIME LOCK_WAITS DIRECT_READ_TIME DIRECT_READ_REQS DIRECT_WRITE_TIME DIRECT_WRITE_REQS LOG_BUFFER_WAIT_TIME NUM_LOG_BUFFER_FULL LOG_DISK_WAIT_TIME LOG_DISK_WAITS_TOTAL TCPIP_RECV_WAIT_TIME TCPIP_RECVS_TOTAL CLIENT_IDLE_WAIT_TIME IPC_RECV_WAIT_TIME IPC_RECVS_TOTAL IPC_SEND_WAIT_TIME IPC_SENDS_TOTAL TCPIP_SEND_WAIT_TIME TCPIP_SENDS_TOTAL POOL_WRITE_TIME POOL_READ_TIME AUDIT_FILE_WRITE_WAIT_TIME AUDIT_FILE_WRITES_TOTAL AUDIT_SUBSYSTEM_WAIT_TIME AUDIT_SUBSYSTEM_WAITS_TOTAL DIAGLOG_WRITE_WAIT_TIME DIAGLOG_WRITES_TOTAL FCM_SEND_WAIT_TIME FCM_RECV_WAIT_TIME TOTAL_WAIT_TIME RQSTS_COMPLETED_TOTAL TOTAL_RQST_TIME APP_RQSTS_COMPLETED_TOTAL TOTAL_APP_RQST_TIME TOTAL_SECTION_SORT_PROC_TIME TOTAL_SECTION_SORTS TOTAL_SECTION_SORT_TIME ROWS_READ  ROWS_MODIFIED POOL_DATA_L_READS POOL_INDEX_L_READS POOL_TEMP_DATA_L_READS POOL_TEMP_INDEX_L_READS POOL_XDA_L_READS POOL_TEMP_XDA_L_READS TOTAL_CPU_TIME ACT_COMPLETED_TOTAL POOL_DATA_P_READS POOL_TEMP_DATA_P_READS POOL_XDA_P_READS POOL_TEMP_XDA_P_READS POOL_INDEX_P_READS POOL_TEMP_INDEX_P_READS POOL_DATA_WRITES POOL_XDA_WRITES POOL_INDEX_WRITES DIRECT_READS DIRECT_WRITES ROWS_RETURNED DEADLOCKS LOCK_TIMEOUTS LOCK_ESCALS FCM_SENDS_TOTAL FCM_RECVS_TOTAL FCM_SEND_VOLUME FCM_RECV_VOLUME FCM_MESSAGE_SENDS_TOTAL FCM_MESSAGE_RECVS_TOTAL FCM_MESSAGE_SEND_VOLUME FCM_MESSAGE_RECV_VOLUME FCM_TQ_SENDS_TOTAL FCM_TQ_RECVS_TOTAL FCM_TQ_SEND_VOLUME FCM_TQ_RECV_VOLUME TQ_TOT_SEND_SPILLS TCPIP_SEND_VOLUME TCPIP_RECV_VOLUME IPC_SEND_VOLUME IPC_RECV_VOLUME POST_THRESHOLD_SORTS POST_SHRTHRESHOLD_SORTS SORT_OVERFLOWS AUDIT_EVENTS_TOTAL TOTAL_RQST_MAPPED_IN TOTAL_RQST_MAPPED_OUT ACT_REJECTED_TOTAL ACT_ABORTED_TOTAL TOTAL_SORTS TOTAL_ROUTINE_TIME TOTAL_COMPILE_PROC_TIME TOTAL_COMPILATIONS TOTAL_COMPILE_TIME TOTAL_IMPLICIT_COMPILE_PROC_TIME TOTAL_IMPLICIT_COMPILATIONS TOTAL_IMPLICIT_COMPILE_TIME TOTAL_RUNSTATS_PROC_TIME TOTAL_RUNSTATS TOTAL_RUNSTATS_TIME TOTAL_REORG_PROC_TIME TOTAL_REORGS TOTAL_REORG_TIME TOTAL_LOAD_PROC_TIME TOTAL_LOADS TOTAL_LOAD_TIME TOTAL_SECTION_PROC_TIME TOTAL_APP_SECTION_EXECUTIONS TOTAL_SECTION_TIME TOTAL_COMMIT_PROC_TIME TOTAL_APP_COMMITS TOTAL_COMMIT_TIME TOTAL_ROLLBACK_PROC_TIME TOTAL_APP_ROLLBACKS TOTAL_ROLLBACK_TIME TOTAL_ROUTINE_USER_CODE_PROC_TIME TOTAL_ROUTINE_USER_CODE_TIME THRESH_VIOLATIONS NUM_LW_THRESH_EXCEEDED TOTAL_ROUTINE_INVOCATIONS INT_COMMITS INT_ROLLBACKS CAT_CACHE_INSERTS CAT_CACHE_LOOKUPS PKG_CACHE_INSERTS PKG_CACHE_LOOKUPS ACT_RQSTS_TOTAL TOTAL_ACT_WAIT_TIME TOTAL_ACT_TIME LOCK_WAIT_TIME_GLOBAL LOCK_WAITS_GLOBAL RECLAIM_WAIT_TIME SPACEMAPPAGE_RECLAIM_WAIT_TIME LOCK_TIMEOUTS_GLOBAL LOCK_ESCALS_MAXLOCKS LOCK_ESCALS_LOCKLIST LOCK_ESCALS_GLOBAL CF_WAIT_TIME CF_WAITS POOL_DATA_GBP_L_READS POOL_DATA_GBP_P_READS POOL_DATA_LBP_PAGES_FOUND POOL_DATA_GBP_INVALID_PAGES POOL_INDEX_GBP_L_READS POOL_INDEX_GBP_P_READS POOL_INDEX_LBP_PAGES_FOUND POOL_INDEX_GBP_INVALID_PAGES POOL_XDA_GBP_L_READS POOL_XDA_GBP_P_READS POOL_XDA_LBP_PAGES_FOUND POOL_XDA_GBP_INVALID_PAGES EVMON_WAIT_TIME EVMON_WAITS_TOTAL TOTAL_EXTENDED_LATCH_WAIT_TIME TOTAL_EXTENDED_LATCH_WAITS TOTAL_STATS_FABRICATION_PROC_TIME TOTAL_STATS_FABRICATIONS TOTAL_STATS_FABRICATION_TIME TOTAL_SYNC_RUNSTATS_PROC_TIME TOTAL_SYNC_RUNSTATS TOTAL_SYNC_RUNSTATS_TIME TOTAL_DISP_RUN_QUEUE_TIME POOL_QUEUED_ASYNC_DATA_REQS POOL_QUEUED_ASYNC_INDEX_REQS POOL_QUEUED_ASYNC_XDA_REQS POOL_QUEUED_ASYNC_TEMP_DATA_REQS POOL_QUEUED_ASYNC_TEMP_INDEX_REQS POOL_QUEUED_ASYNC_TEMP_XDA_REQS POOL_QUEUED_ASYNC_OTHER_REQS POOL_QUEUED_ASYNC_DATA_PAGES POOL_QUEUED_ASYNC_INDEX_PAGES POOL_QUEUED_ASYNC_XDA_PAGES POOL_QUEUED_ASYNC_TEMP_DATA_PAGES POOL_QUEUED_ASYNC_TEMP_INDEX_PAGES POOL_QUEUED_ASYNC_TEMP_XDA_PAGES POOL_FAILED_ASYNC_DATA_REQS POOL_FAILED_ASYNC_INDEX_REQS POOL_FAILED_ASYNC_XDA_REQS POOL_FAILED_ASYNC_TEMP_DATA_REQS POOL_FAILED_ASYNC_TEMP_INDEX_REQS POOL_FAILED_ASYNC_TEMP_XDA_REQS POOL_FAILED_ASYNC_OTHER_REQS APP_ACT_COMPLETED_TOTAL APP_ACT_ABORTED_TOTAL APP_ACT_REJECTED_TOTAL TOTAL_PEDS DISABLED_PEDS POST_THRESHOLD_PEDS TOTAL_PEAS POST_THRESHOLD_PEAS TQ_SORT_HEAP_REQUESTS TQ_SORT_HEAP_REJECTIONS TOTAL_CONNECT_REQUEST_PROC_TIME TOTAL_CONNECT_REQUESTS TOTAL_CONNECT_REQUEST_TIME TOTAL_CONNECT_AUTHENTICATION_PROC_TIME TOTAL_CONNECT_AUTHENTICATIONS TOTAL_CONNECT_AUTHENTICATION_TIME PREFETCH_WAIT_TIME PREFETCH_WAITS POOL_DATA_GBP_INDEP_PAGES_FOUND_IN_LBP POOL_INDEX_GBP_INDEP_PAGES_FOUND_IN_LBP POOL_XDA_GBP_INDEP_PAGES_FOUND_IN_LBP COMM_EXIT_WAIT_TIME COMM_EXIT_WAITS FCM_TQ_RECV_WAITS_TOTAL FCM_MESSAGE_RECV_WAITS_TOTAL FCM_TQ_SEND_WAITS_TOTAL FCM_MESSAGE_SEND_WAITS_TOTAL FCM_SEND_WAITS_TOTAL FCM_RECV_WAITS_TOTAL IDA_SEND_WAIT_TIME IDA_SENDS_TOTAL IDA_SEND_VOLUME IDA_RECV_WAIT_TIME IDA_RECVS_TOTAL IDA_RECV_VOLUME ROWS_DELETED ROWS_INSERTED ROWS_UPDATED TOTAL_HASH_JOINS TOTAL_HASH_LOOPS HASH_JOIN_OVERFLOWS HASH_JOIN_SMALL_OVERFLOWS POST_SHRTHRESHOLD_HASH_JOINS TOTAL_OLAP_FUNCS OLAP_FUNC_OVERFLOWS DYNAMIC_SQL_STMTS STATIC_SQL_STMTS FAILED_SQL_STMTS SELECT_SQL_STMTS UID_SQL_STMTS DDL_SQL_STMTS MERGE_SQL_STMTS XQUERY_STMTS IMPLICIT_REBINDS BINDS_PRECOMPILES INT_ROWS_DELETED INT_ROWS_INSERTED INT_ROWS_UPDATED CALL_SQL_STMTS POOL_COL_L_READS POOL_TEMP_COL_L_READS POOL_COL_P_READS POOL_TEMP_COL_P_READS POOL_COL_LBP_PAGES_FOUND POOL_COL_WRITES POOL_COL_GBP_L_READS POOL_COL_GBP_P_READS POOL_COL_GBP_INVALID_PAGES POOL_COL_GBP_INDEP_PAGES_FOUND_IN_LBP POOL_QUEUED_ASYNC_COL_REQS POOL_QUEUED_ASYNC_TEMP_COL_REQS POOL_QUEUED_ASYNC_COL_PAGES POOL_QUEUED_ASYNC_TEMP_COL_PAGES POOL_FAILED_ASYNC_COL_REQS POOL_FAILED_ASYNC_TEMP_COL_REQS TOTAL_COL_PROC_TIME TOTAL_COL_EXECUTIONS TOTAL_COL_TIME POST_THRESHOLD_HASH_JOINS POOL_CACHING_TIER_PAGE_READ_TIME POOL_CACHING_TIER_PAGE_WRITE_TIME POOL_DATA_CACHING_TIER_L_READS POOL_INDEX_CACHING_TIER_L_READS POOL_XDA_CACHING_TIER_L_READS POOL_COL_CACHING_TIER_L_READS POOL_DATA_CACHING_TIER_PAGE_WRITES POOL_INDEX_CACHING_TIER_PAGE_WRITES POOL_XDA_CACHING_TIER_PAGE_WRITES POOL_COL_CACHING_TIER_PAGE_WRITES POOL_DATA_CACHING_TIER_PAGE_UPDATES POOL_INDEX_CACHING_TIER_PAGE_UPDATES POOL_XDA_CACHING_TIER_PAGE_UPDATES POOL_COL_CACHING_TIER_PAGE_UPDATES POOL_DATA_CACHING_TIER_PAGES_FOUND POOL_INDEX_CACHING_TIER_PAGES_FOUND POOL_XDA_CACHING_TIER_PAGES_FOUND POOL_COL_CACHING_TIER_PAGES_FOUND POOL_DATA_CACHING_TIER_GBP_INVALID_PAGES POOL_INDEX_CACHING_TIER_GBP_INVALID_PAGES POOL_XDA_CACHING_TIER_GBP_INVALID_PAGES POOL_COL_CACHING_TIER_GBP_INVALID_PAGES POOL_DATA_CACHING_TIER_GBP_INDEP_PAGES_FOUND POOL_INDEX_CACHING_TIER_GBP_INDEP_PAGES_FOUND POOL_XDA_CACHING_TIER_GBP_INDEP_PAGES_FOUND POOL_COL_CACHING_TIER_GBP_INDEP_PAGES_FOUND TOTAL_HASH_GRPBYS HASH_GRPBY_OVERFLOWS POST_THRESHOLD_HASH_GRPBYS POST_THRESHOLD_OLAP_FUNCS POST_THRESHOLD_COL_VECTOR_CONSUMERS TOTAL_COL_VECTOR_CONSUMERS TOTAL_BACKUP_PROC_TIME TOTAL_BACKUPS TOTAL_BACKUP_TIME TOTAL_INDEX_BUILD_PROC_TIME TOTAL_INDEXES_BUILT TOTAL_INDEX_BUILD_TIME EXT_TABLE_RECV_WAIT_TIME EXT_TABLE_RECVS_TOTAL EXT_TABLE_RECV_VOLUME EXT_TABLE_READ_VOLUME EXT_TABLE_SEND_WAIT_TIME EXT_TABLE_SENDS_TOTAL EXT_TABLE_SEND_VOLUME EXT_TABLE_WRITE_VOLUME COL_VECTOR_CONSUMER_OVERFLOWS TOTAL_COL_SYNOPSIS_PROC_TIME TOTAL_COL_SYNOPSIS_EXECUTIONS TOTAL_COL_SYNOPSIS_TIME COL_SYNOPSIS_ROWS_INSERTED APPL_SECTION_INSERTS APPL_SECTION_LOOKUPS LOB_PREFETCH_WAIT_TIME LOB_PREFETCH_REQS FED_ROWS_DELETED FED_ROWS_INSERTED FED_ROWS_UPDATED FED_ROWS_READ FED_WAIT_TIME FED_WAITS_TOTAL ADM_OVERFLOWS ADM_BYPASS_ACT_TOTAL
             0 2021-10-13 10:57:08.044671               0                0                1 SYSDEFAULTSYSTEMCLASS      2021-10-20 16:40:31.575986                    0                           0                     0                          0                     0                          0               0                 0              0          0                0                0                 0                 0                    0                   0                  0                    0                    0                 0                     0                  0               0                  0               0                    0                 0               0              0                          0                       0                         0                           0                       0                    0                  0                  0               0                     0               0                         0                   0                            0                   0                       0          0             0                 0                  0                      0                       0                0                     0              0                   0                 0                      0                0                     0                  0                       0                0               0                 0            0             0             0         0             0           0               0               0               0               0                       0                       0                       0                       0                  0                  0                  0                  0                  0                 0                 0               0               0                    0                       0              0                  0                    0                     0                  0                 0           0                  0                       0                  0                  0                                0                           0                           0                        0              0                   0                     0            0                0                    0           0               0                       0                            0                  0                      0                 0                 0                        0                   0                   0                                 0                            0                 0                      0                         0           0             0                 0                 0                 0                 0               0                   0              0                     0                 0                 0                              0                    0                    0                    0                  0            0        0                     0                     0                         0                           0                      0                      0                          0                            0                    0                    0                        0                          0               0                 0                              0                          0                                 0                        0                            0                             0                   0                        0                         0                           0                            0                          0                                0                                 0                               0                            0                            0                             0                           0                                 0                                  0                                0                           0                            0                          0                                0                                 0                               0                            0                       0                     0                      0          0             0                   0          0                   0                     0                       0                               0                      0                          0                                      0                             0                                 0                  0              0                                      0                                       0                                     0                   0               0                       0                            0                       0                            0                    0                    0                  0               0               0                  0               0               0            0             0            0                0                0                   0                         0                            0                0                   0                 0                0                0                0             0             0               0            0                0                 0                0                 0                0              0                0                     0                0                     0                        0               0                    0                    0                          0                                     0                          0                               0                           0                                0                          0                               0                   0                    0              0                         0                                0                                 0                              0                               0                             0                             0                                  0                                   0                                 0                                 0                                   0                                    0                                  0                                  0                                  0                                   0                                 0                                 0                                        0                                         0                                       0                                       0                                            0                                             0                                           0                                           0                 0                    0                          0                         0                                   0                          0                      0             0                 0                           0                   0                      0                        0                     0                     0                     0                        0                     0                     0                      0                             0                            0                             0                       0                          0                    0                    0                      0                 0                0                 0                0             0             0               0             0                    0
             0 2021-10-13 10:57:08.048777               0                0                2 SYSDEFAULTMAINTENANCECLASS 2021-10-20 16:40:31.575986                    0                           0                     0                          0                     0                          0               0                 0              0          0                0                0                 0                 0                    0                   0                  0                    0                    0                 0                   366                 14            6004                 69            8330                    0                 0               0              0                          0                       0                         0                           0                       0                    0                  0                  0              84                 10415            5453                     10415                5453                            0                   0                       0        517             0                72                  4                      0                       0                0                     0        2678565                   0                 0                      0                0                     0                  0                       0                0               0                 0            0             0             0         0             0           0               0               0               0               0                       0                       0                       0                       0                  0                  0                  0                  0                  0                 0                 0         1333980          591785                    0                       0              0                  0                    0                     0                  0                 0           0                  0                       0                  0                  0                                0                           0                           0                        0              0                   0                     0            0                0                    0           0               0                       0                            0                  0                    154                 2               154                      176                2082                 176                                 0                            0                 0                      0                         0        2082          2082                 0             58296                 0                 0               0                   0              0                     0                 0                 0                              0                    0                    0                    0                  0            0        0                     0                     0                        72                           0                      0                      0                          4                            0                    0                    0                        0                          0               0                 0                              0                          5                                 0                        0                            0                             0                   0                        0                         0                           3                            0                          0                                0                                 0                               0                            0                           71                             0                           0                                 0                                  0                                0                           0                            0                          0                                0                                 0                               0                            0                       0                     0                      0          0             0                   0          0                   0                     0                       0                            4415                   2082                       4422                                   2846                          2082                              2852                  0              0                                     72                                       4                                     0                   0               0                       0                            0                       0                            0                    0                    0                  0               0               0                  0               0               0            0             0            0                0                0                   0                         0                            0                0                   0                 0             2084                1                0             0             0               0            0                0                 0                0                 0                0              0                0                     0                0                     0                        0               0                    0                    0                          0                                     0                          0                               0                           0                                0                          0                               0                   0                    0              0                         0                                0                                 0                              0                               0                             0                             0                                  0                                   0                                 0                                 0                                   0                                    0                                  0                                  0                                  0                                   0                                 0                                 0                                        0                                         0                                       0                                       0                                            0                                             0                                           0                                           0                 0                    0                          0                         0                                   0                          0                      0             0                 0                           0                   0                      0                        0                     0                     0                     0                        0                     0                     0                      0                             0                            0                             0                       0                          0                    0                    0                      0                 0                0                 0                0             0             0               0             0                    0
             0 2021-10-13 10:57:08.051606               0                0                3 SYSDEFAULTUSERCLASS        2021-10-20 16:40:31.575986                    0                           0                563885                         98                 51124                          0               0                 0        4329190       7863            74336           177606            286419            198034                    0                   0            1627362               390924                11769           4126412           48898253981              69783         8207875             172886         8213915               105881           4340314           22447          23601                          1                       1                         2                       20933                     465                  650              51124             563984         7365167              19277333       579041331                  15084173            15042048                        34285              146210                   34285 4762093178      19668944         139115081           64466872               11496888                       0                2                     0     2869614434             5139057             23573                      0                1                     0              13196                       0             6047               0              4636      1728430       5778896      19616756        61             7           0         5544594         5202992      5051849566      4998473809                  337907                     424                52809172                  165184            5206687            5202568         4999040394         4998308625                  0        3641034554         750353376     37488042103     36439807887                    0                       0            622              20934                    0                     0                  0               121      146869               3786                   26256               9861              28088                             1640                        5537                        1640                     9375            137               11909                 39256          133          2272857                    0           0               0                 6099064                      5139178            9372218                 500650           1194880           1574440                     9792               29068                9850                              2544                         2592               149                      0                    884730      234046        237015              2112           4922666            106747           3126088        11960510             3273211        9376004                     0                 0                 0                              0                    0                    0                    0                  0            0        0                     0                     0                 150588396                           0                      0                      0                   64453676                            0                    0                    0                        1                          0               0                 0                              3                       1099                                 0                        0                            0                             0                   0                        0                         0                    14016157                       696876                          0                             1935                                 0                               0                        12347                     56319962                       3285175                           0                             46645                                  0                                0                           0                            0                          0                                0                                 0                               0                            0                 5124075                   121                      0        112             0                   0        274                   0                     0                       0                         1579903                 237000                    1591359                                1397721                        233534                           1409039              25787          56420                              150588396                                64453676                                     1                   0               0                  924683                            5                    9008                            0                 9008               924688                  0               0               0                  0               0               0      1180767       1346816       420538           175050                0                   0                         0                            0              137                   0           5130585          1166756            13730          2094909       2884800           222               6            0                0                 0                0                 0                0            503                0                     0                0                     0                        0               0                    0                    0                          0                                     0                          0                               0                           0                                0                          0                               0                   0                    0              0                         0                                0                                 0                              0                               0                             0                             0                                  0                                   0                                 0                                 0                                   0                                    0                                  0                                  0                                  0                                   0                                 0                                 0                                        0                                         0                                       0                                       0                                            0                                             0                                           0                                           0                 0                    0                          0                         0                                   0                          0                 716431             1            716757                           0                   0                      0                        0                     0                     0                     0                        0                     0                     0                      0                             0                            0                             0                       0                          0              1131593             15397163                    126               229                0                 0                0             0             0               0             0              5139171
*/

--   SUPERCLASSSTATS_STATS
select * 
from WLM.SUPERCLASSSTATS_STATS
WHERE 1=1
fetch first 100 rows only
FOR READ ONLY WITH UR;
/*
 PARTITION_KEY ACT_CPU_TIME_TOP ACT_ROWS_READ_TOP ACT_THROUGHPUT ACT_TOP ACTIVE_COL_VECTOR_CONSUMERS_TOP ACTIVE_HASH_GRPBYS_TOP ACTIVE_HASH_JOINS_TOP ACTIVE_OLAP_FUNCS_TOP ACTIVE_PEAS_TOP ACTIVE_PEDS_TOP ACTIVE_SORT_CONSUMERS_TOP ACTIVE_SORTS_TOP ACTUAL_PARALLELISM_AVG ACTUAL_PARALLELISM_TOP ADM_BYPASSED_ACT_LOAD ADM_BYPASSED_ACT_TIME ADM_QUEUED_ACT_LOAD ADM_QUEUED_ACT_TIME ADM_RUNNING_ACT_LOAD ADM_RUNNING_ACT_TIME AGENT_LOAD_TRGT_DEMAND_AVG AGENT_LOAD_TRGT_DEMAND_TOP AGENT_LOAD_TRGT_UTILIZATION_AVG AGENT_LOAD_TRGT_UTILIZATION_TOP AGG_TEMP_TABLESPACE_TOP APP_ACT_ABORTED_TOTAL APP_ACT_COMPLETED_TOTAL APP_ACT_REJECTED_TOTAL CONCURRENT_ACT_TOP CONCURRENT_CONNECTION_TOP CONCURRENT_WLO_TOP COORD_ACT_ABORTED_TOTAL COORD_ACT_COMPLETED_TOTAL COORD_ACT_EST_COST_AVG COORD_ACT_EST_COST_STDDEV COORD_ACT_EXEC_TIME_AVG COORD_ACT_EXEC_TIME_STDDEV COORD_ACT_INTERARRIVAL_TIME_AVG COORD_ACT_INTERARRIVAL_TIME_STDDEV COORD_ACT_LIFETIME_AVG COORD_ACT_LIFETIME_STDDEV COORD_ACT_LIFETIME_TOP COORD_ACT_QUEUE_TIME_AVG COORD_ACT_QUEUE_TIME_STDDEV COORD_ACT_REJECTED_TOTAL COST_ESTIMATE_TOP CPU_ENTITLEMENT CPU_SHARE_TYPE CPU_UTILIZATION DETAILS_XML                                                                                          EFF_PARALLELISM_AVG  EFF_PARALLELISM_TOP LAST_WLM_RESET             METRICS                                                                                              MON_INTERVAL_ID PARTITION_NUMBER RESOURCE_ENTITLEMENT RESOURCE_SHARE_TYPE RESOURCE_SHARES ROWS_RETURNED_TOP SERVICE_CLASS_ID SERVICE_SUPERCLASS_NAME    SORT_CONSUMER_HEAP_TOP SORT_CONSUMER_SHRHEAP_TOP SORT_HEAP_TOP SORT_SHRHEAP_AVG  SORT_SHRHEAP_DEMAND_AVG SORT_SHRHEAP_DEMAND_TOP SORT_SHRHEAP_TOP SORT_SHRHEAP_UTILIZATION_AVG SORT_SHRHEAP_UTILIZATION_TOP STATISTICS_TIMESTAMP       TEMP_TABLESPACE_TOP TOTAL_CPU_TIME TOTAL_DISP_RUN_QUEUE_TIME UOW_COMPLETED_TOTAL UOW_LIFETIME_AVG UOW_THROUGHPUT UOW_TOTAL_TIME_TOP
 ------------- ---------------- ----------------- -------------- ------- ------------------------------- ---------------------- --------------------- --------------------- --------------- --------------- ------------------------- ---------------- ---------------------- ---------------------- --------------------- --------------------- ------------------- ------------------- -------------------- -------------------- -------------------------- -------------------------- ------------------------------- ------------------------------- ----------------------- --------------------- ----------------------- ---------------------- ------------------ ------------------------- ------------------ ----------------------- ------------------------- ---------------------- ------------------------- ----------------------- -------------------------- ------------------------------- ---------------------------------- ---------------------- ------------------------- ---------------------- ------------------------ --------------------------- ------------------------ ----------------- --------------- -------------- --------------- ---------------------------------------------------------------------------------------------------- -------------------- ------------------- -------------------------- ---------------------------------------------------------------------------------------------------- --------------- ---------------- -------------------- ------------------- --------------- ----------------- ---------------- -------------------------- ---------------------- ------------------------- ------------- ----------------- ----------------------- ----------------------- ---------------- ---------------------------- ---------------------------- -------------------------- ------------------- -------------- ------------------------- ------------------- ---------------- -------------- ------------------
             0               -1                -1              0       0                               0                      0                     0                     0               0               0                         0                0                    0.0                      0                   0.0                     0                -1.0                   0                  1.0                    0                        0.0                        0.0                             0.0                             0.0                      -1                     0                       0                      0                  0                        81                  0                       0                         0                     -1                      -1.0                      -1                       -1.0                              -1                               -1.0                     -1                      -1.0                     -1                       -1                        -1.0                        0                -1            NULL HARD                         0 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...                  0.0                   0 2021-10-13 10:57:08.044671 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...               0                0                  0.0 SOFT                           1000                -1                1 SYSDEFAULTSYSTEMCLASS                           0                         0             0               0.0                     0.0                     0.0                0                          0.0                          0.0 2021-10-20 16:40:31.575986                  -1              0                         0                   0                0              0                 -1
             0               -1                -1              0       0                               0                      0                     0                     0               0               0                         0                0                    0.0                      0                   0.0                     0                -1.0                   0                  1.0                    0                        0.0                        0.0                             0.0                             0.0                      -1                     0                       0                      0                  0                         1                  0                       0                         0                     -1                      -1.0                      -1                       -1.0                              -1                               -1.0                     -1                      -1.0                     -1                       -1                        -1.0                        0                -1            NULL HARD                         0 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...                  0.0                   0 2021-10-13 10:57:08.048777 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...               0                0                  0.0 SOFT                           1000                -1                2 SYSDEFAULTMAINTENANCECLASS                      0                         0             0               0.0                     0.0                     0.0                0                          0.0                          0.0 2021-10-20 16:40:31.575986                  -1        2678565                         0                2084                2              0                 -1
             0               -1                -1           1951     275                               0                      0                    10                     1               8               8                        25               25   0.023959630191036845                      8    0.4309475628794129          269512735939                 0.0                   0                  0.0                    0                        0.0                        0.0           0.0029579789858069244                             0.0                      -1                   121                 5124075                      0                275                       103                103                     121                   5139057                     -1                      -1.0                      -1                       -1.0                              -1                               -1.0                     -1                      -1.0                     -1                       -1                        -1.0                        0                -1            NULL HARD                        12 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7... 0.023959629785036088                   8 2021-10-13 10:57:08.051606 3c73797374656d5f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e732f7...               0                0                100.0 SOFT                           1000                -1                3 SYSDEFAULTUSERCLASS                             0                     12333             0 8724.889989167767      19.863042851317875      11.459999999999999            22928            4.362444994583883                         11.0 2021-10-20 16:40:31.575986                  -1     2869614434                         0             1223948             6807            464                 -1
*/

--   CONTROL_STATS
select * 
from WLM.CONTROL_STATS
WHERE 1=1
fetch first 100 rows only
FOR READ ONLY WITH UR;

-------------------------------------------------------
-- #19_75 STATISTICS HISTOGRAM: SYSCAT.HISTOGRAMTEMPLATEBINS 
-------------------------------------------------------
SELECT *
FROM SYSCAT.HISTOGRAMTEMPLATEBINS  
WHERE 1=1
ORDER BY templatename, binuppervalue
FOR READ ONLY WITH UR;


SELECT binid,binuppervalue 
FROM SYSCAT.HISTOGRAMTEMPLATEBINS  
WHERE 1=1
and templatename='SYSDEFAULTHISTOGRAM' 
ORDER BY binuppervalue
FOR READ ONLY WITH UR;

-------------------------------------------------------
-- #19_95 table size WLM schema
-------------------------------------------------------
WITH TI -- Table Info :sum size all data partitions 
(TABSCHEMA, TABNAME, DATA_OBJECT_P_SIZE, LONG_OBJECT_P_SIZE, LOB_OBJECT_P_SIZE, XML_OBJECT_P_SIZE, COL_OBJECT_P_SIZE)
as ( SELECT
TABSCHEMA,
TABNAME, 
SUM(DATA_OBJECT_P_SIZE), 
SUM(LONG_OBJECT_P_SIZE), 
SUM(LOB_OBJECT_P_SIZE), 
SUM(XML_OBJECT_P_SIZE), 
SUM(COL_OBJECT_P_SIZE)
FROM SYSIBMADM.ADMINTABINFO
WHERE
TABSCHEMA = 'WLM'
GROUP BY TABSCHEMA, TABNAME 
)
SELECT
SUBSTR(T.TABSCHEMA,1,10) AS TABSCHEMA,
SUBSTR(T.TABNAME,1,30) AS TABNAME,
T.TABLEORG,
BIGINT(CARD) AS TABLE_CARD,
T.COMPRESSION,
DECIMAL(1/(1-FLOAT(T.PCTPAGESSAVED)/100),5,2) AS COMPR_RTIO,
SUBSTR(T.CREATE_TIME,1,10) AS CREATE_TIME,
T.LASTUSED,
SUBSTR(T.STATS_TIME,1,10) AS STATS_TIME,
T.TBSPACE,
T.INDEX_TBSPACE,
T.LONG_TBSPACE,
DECIMAL(DECIMAL(TI.DATA_OBJECT_P_SIZE + TI.LONG_OBJECT_P_SIZE + TI.LOB_OBJECT_P_SIZE + TI.XML_OBJECT_P_SIZE + TI.COL_OBJECT_P_SIZE,18,0) /(1024*1024),8,3) AS TOT_SIZE_GB
FROM SYSCAT.TABLES T
JOIN TI ON T.TABSCHEMA = TI.TABSCHEMA AND T.TABNAME = TI.TABNAME
WHERE 1=1
ORDER BY
TOT_SIZE_GB DESC nulls last, T.TABSCHEMA, T.TABNAME
FETCH FIRST 300 ROWS ONLY
FOR READ ONLY WITH UR;

/*
 TABSCHEMA  TABNAME                        TABLEORG TABLE_CARD COMPRESSION COMPR_RTIO CREATE_TIME LASTUSED   STATS_TIME TBSPACE INDEX_TBSPACE LONG_TBSPACE TOT_SIZE_GB
 ---------- ------------------------------ -------- ---------- ----------- ---------- ----------- ---------- ---------- ------- ------------- ------------ -----------
 WLM        ACTIVITY_ACT                   R                 7 R                 1.96 2023-04-20  2023-04-20 2023-04-20 WLM     NULL          NULL               0.000
 WLM        ACTIVITYMETRICS_ACT            R                 7 R                 9.09 2023-04-20  2023-04-20 2023-04-20 WLM     NULL          NULL               0.000
 WLM        ACTIVITYSTMT_ACT               R                 7 R                 2.56 2023-04-20  2023-04-20 2023-04-20 WLM     NULL          NULL               0.000
 WLM        ACTIVITYVALS_ACT               R               315 R                 3.33 2023-04-20  2023-04-20 2023-04-20 WLM     NULL          NULL               0.000
 WLM        CONTROL_ACT                    R                 2 N                 1.00 2023-04-20  2023-04-20 2023-04-20 WLM     NULL          NULL               0.000
 WLM        CONTROL_STATS                  R                 2 N                 1.00 2023-04-20  2023-04-20 2023-04-20 WLM     NULL          NULL               0.000
 WLM        CONTROL_THRESHOLDVIOLATIONS    R                 2 N                 1.00 2023-04-20  2023-04-20 2023-04-20 WLM     NULL          NULL               0.000
 WLM        HISTOGRAMBIN_STATS             R                 0 R                 1.00 2023-04-20  0001-01-01 2023-04-20 WLM     NULL          NULL               0.000
 WLM        OSMETRICS_STATS                R                 0 R                 1.00 2023-04-20  0001-01-01 2023-04-20 WLM     NULL          NULL               0.000
 WLM        QSTATS_STATS                   R                 0 R                 1.00 2023-04-20  0001-01-01 2023-04-20 WLM     NULL          NULL               0.000
 WLM        SCMETRICS_STATS                R                 0 R                 1.00 2023-04-20  0001-01-01 2023-04-20 WLM     NULL          NULL               0.000
 WLM        SCSTATS_STATS                  R                 0 R                 1.00 2023-04-20  0001-01-01 2023-04-20 WLM     NULL          NULL               0.000
 WLM        SUPERCLASSMETRICS_STATS        R                 0 R                 1.00 2023-04-20  0001-01-01 2023-04-20 WLM     NULL          NULL               0.000
 WLM        SUPERCLASSSTATS_STATS          R                 0 R                 1.00 2023-04-20  0001-01-01 2023-04-20 WLM     NULL          NULL               0.000
 WLM        THRESHOLDVIOLATIONS            R                 7 R                 5.88 2023-04-20  2023-04-20 2023-04-20 WLM     NULL          NULL               0.000
 WLM        WCSTATS_STATS                  R                 0 R                 1.00 2023-04-20  0001-01-01 2023-04-20 WLM     NULL          NULL               0.000
 WLM        WLMETRICS_STATS                R                 0 R                 1.00 2023-04-20  0001-01-01 2023-04-20 WLM     NULL          NULL               0.000
 WLM        WLSTATS_STATS                  R                 0 R                 1.00 2023-04-20  0001-01-01 2023-04-20 WLM     NULL          NULL               0.000
*/

-------------------------------------------------------
-- #19 WLM WOKLOAD / End   ---------------------
-------------------------------------------------------

-- ACTIVITIES
select count(*)as nb , min(ACTIVATE_TIMESTAMP) as MIN_ACTIVATE_TIMESTAMP, max(ACTIVATE_TIMESTAMP) as MAX_ACTIVATE_TIMESTAMP FROM EVMON.ACTIVITY_DB2ACTIVITIES FOR READ ONLY WITH UR;
;
 --NB     MIN_ACTIVATE_TIMESTAMP     MAX_ACTIVATE_TIMESTAMP
   ------ -------------------------- --------------------------
 --151258 2020-05-26 00:27:14.995685 2020-09-23 00:37:13.615666

select count(*)as nb, min(ACTIVATE_TIMESTAMP) as MIN_ACTIVATE_TIMESTAMP,  max(ACTIVATE_TIMESTAMP) as MAX_ACTIVATE_TIMESTAMP FROM CDSSNO01.ACTIVITY_WLMACTIVITY FOR READ ONLY WITH UR;
;
 --NB    MIN_ACTIVATE_TIMESTAMP     MAX_ACTIVATE_TIMESTAMP
   ----- -------------------------- --------------------------
 --27149 2020-09-04 18:28:40.057739 2020-09-16 14:52:13.498392

-- VIOLATIONS
select count(*)as nb , min(ACTIVATE_TIMESTAMP) as MIN_ACTIVATE_TIMESTAMP, max(ACTIVATE_TIMESTAMP) as MAX_ACTIVATE_TIMESTAMP FROM EVMON.THRESHOLDVIOLATIONS_MXSLT_CPUTIME FOR READ ONLY WITH UR;
;
-- NB  MIN_ACTIVATE_TIMESTAMP     MAX_ACTIVATE_TIMESTAMP
   --- -------------------------- --------------------------
 --414 2020-05-26 00:27:15.404346 2020-09-23 00:37:13.993364

select count(*)as nb , min(ACTIVATE_TIMESTAMP) as MIN_ACTIVATE_TIMESTAMP, max(ACTIVATE_TIMESTAMP) as MAX_ACTIVATE_TIMESTAMP FROM CDSSNO01.THRESHOLDVIOLATIONS_WLMTHRESH FOR READ ONLY WITH UR;
;
-- NB    MIN_ACTIVATE_TIMESTAMP     MAX_ACTIVATE_TIMESTAMP
   ----- -------------------------- --------------------------
 --50319 2017-06-22 10:17:41.570061 2020-09-16 14:52:13.584838

select count(*) as nb , min(ACTIVATE_TIMESTAMP) as MIN_ACTIVATE_TIMESTAMP, max(ACTIVATE_TIMESTAMP) as MAX_ACTIVATE_TIMESTAMP FROM EVMON.THRESHOLDVIOLATIONS_SLT_READ FOR READ ONLY WITH UR;
;
-- NB  MIN_ACTIVATE_TIMESTAMP     MAX_ACTIVATE_TIMESTAMP
   --- -------------------------- --------------------------
-- 414 2020-05-26 00:27:15.815163 2020-09-23 00:37:14.381303

SELECT 
* FROM
EVMON.THRESHOLDVIOLATIONS
WHERE 1=1
and  THRESHOLD_ACTION = 'Stop'
ORDER BY ACTIVATE_TIMESTAMP DESC
fetch first 100 row only
FOR FETCH ONLY WITH UR;
 
SELECT 
* FROM
EVMON.ACTIVITY_DB2ACTIVITIES
WHERE 1=1
ORDER BY TIME_CREATED DESC
fetch first 100 row only
FOR FETCH ONLY WITH UR;
 
ALTER THRESHOLD "BIG_TEMP" DISABLE;
ALTER THRESHOLD "BIG_TEMP" ENABLE;

ALTER THRESHOLD "BIG_TEMP" 
WHEN SQLTEMPSPACE > 500 G
STOP EXECUTION;

-------------------------------------------------------------------
-- create event monitor DANONE
-------------------------------------------------------------------
select
* 
FROM SYSCAT.WORKLOADS
ORDER BY PARENTSERVICECLASSNAME, SERVICECLASSNAME, WORKLOADNAME
FOR FETCH ONLY WITH UR;

select * from syscat.tables
where tabschema = 'WLM'
and TABNAME like '%ACTIVITY%'
ORDER BY TABSCHEMA, TABNAME
FOR FETCH ONLY WITH UR;

------------------
-- db2 set event monitor DB2ACTIVITIES state 0
DROP EVENT MONITOR DB2ACTIVITIES;
DROP TABLE EVMON.ACTIVITYMETRICS_DB2ACTIVITIES;
DROP TABLE EVMON.ACTIVITY_DB2ACTIVITIES;

CREATE EVENT MONITOR "DB2ACTIVITIES" 
FOR ACTIVITIES 
WRITE TO TABLE ACTIVITY (TABLE "EVMON   "."ACTIVITY_DB2ACTIVITIES",
 IN EVMON_TBS ),
ACTIVITYMETRICS (TABLE "EVMON   "."ACTIVITYMETRICS_DB2ACTIVITIES",
 IN EVMON_TBS ),
ACTIVITYSTMT (TABLE "EVMON   "."ACTIVITYSTMT_DB2ACTIVITIES",
 IN EVMON_TBS ),
ACTIVITYVALS (TABLE "EVMON   "."ACTIVITYVALS_DB2ACTIVITIES",
 IN EVMON_TBS ),
CONTROL (TABLE "EVMON   "."CONTROL_DB2ACTIVITIES",
 IN EVMON_TBS )
AUTOSTART;

---------------------

CREATE THRESHOLD "CONNECTION_IDLE" 
FOR SERVICE CLASS "SYSDEFAULTUSERCLASS" ACTIVITIES 
ENFORCEMENT DATABASE
WHEN CONNECTIONIDLETIME > 12 HOURS
COLLECT ACTIVITY DATA 
ON COORDINATOR DATABASE PARTITION 
WITH DETAILS AND VALUES
CONTINUE
--STOP EXECUTION
;

CREATE EVENT MONITOR "THREVIO_CONNECTION_IDLE" 
FOR THRESHOLD VIOLATIONS 
WRITE TO TABLE CONTROL (TABLE "EVMON   "."CONTROL_CONNECTION_IDLE",
 IN EVMON_TBS ,
 PCTDEACTIVATE 99),
THRESHOLDVIOLATIONS (TABLE "EVMON   "."THRESHOLDVIOLATIONS_CONNECTION_IDLE",
 IN EVMON_TBS ,
 PCTDEACTIVATE 99)
AUTOSTART;

SELECT 
*
FROM  
EVMON.CONTROL_CONNECTION_IDLE
FOR FETCH ONLY WITH UR;

SELECT 
*
FROM  
EVMON.THRESHOLDVIOLATIONS_CONNECTION_IDLE
FOR FETCH ONLY WITH UR;

CREATE THRESHOLD "BIG_TEMP_AGG" 
FOR SERVICE CLASS SYSDEFAULTSUBCLASS UNDER "SYSDEFAULTUSERCLASS" ACTIVITIES 
ENFORCEMENT MEMBER
WHEN AGGSQLTEMPSPACE > 400 G -- total fs size 500 G
COLLECT ACTIVITY DATA WITHOUT DETAILS
CONTINUE;
COMMENT ON THRESHOLD "BIG_TEMP_AGG" is 'TO CAPTURE WHEN MANY SMALL TRANSACTIONS USE LOT OF TEMP SPACE (PDA 2020-07-02)';

------------------------------------------------------------------------------
-- FOYER envent monitor en B au 2023-10-12
------------------------------------------------------------------------------
/*
CREATE EVENT MONITOR "COLLECT_ACT_STMT"
FOR ACTIVITIES
WRITE TO TABLE ACTIVITY (TABLE "DB2FOY  "."ACTIVITY_DBACTIVITIES",
 IN DB2MON_ACTIVITIES ),
ACTIVITYMETRICS (TABLE "DB2FOY  "."ACTIVITYMETRICS_DBACTIVITIES",
 IN DB2MON_ACTIVITIES ),
ACTIVITYSTMT (TABLE "DB2FOY  "."ACTIVITYSTMT_DBACTIVITIES",
 IN DB2MON_ACTIVITIES ),
ACTIVITYVALS (TABLE "DB2FOY  "."ACTIVITYVALS_DBACTIVITIES",
 IN DB2MON_ACTIVITIES ),
CONTROL (TABLE "DB2FOY  "."CONTROL_DBACTIVITIES",
 IN DB2MON_ACTIVITIES )
MANUALSTART;

CREATE EVENT MONITOR "RTMON_EVMON_ACTIVITIES"
FOR ACTIVITIES
WRITE TO TABLE ACTIVITY (TABLE "IBM_RTMON"."ACTIVITY",
 IN DSMSPACE ),
ACTIVITYSTMT (TABLE "IBM_RTMON"."ACTIVITY_STMT",
 IN DSMSPACE )
MANUALSTART;
*/


-----------------------
-- #30_00A SYSCAT.EVENTSMONITORS check current event monitor
-----------------------
select EVENT_MON_STATE(EVMONNAME) AS EVENT_MON_STATE, substr(evmonname,1,25) AS EVMONNAME, TARGET_TYPE, substr(TARGET,1,30) as TARGET from syscat.eventmonitors order by EVMONNAME FOR READ ONLY WITH UR;
;

/*
EVENT_MON_STATE EVMONNAME                 TARGET_TYPE TARGET
 --------------- ------------------------- ----------- ------------------------------
               1 BATCHLOCKS                T                                         
               0 COLLECT_ACT_STMT          T                                         
               1 DB2DETAILDEADLOCK         F           db2detaildeadlock             
               0 RTMON_EVMON_ACTIVITIES    T                                         
               1 SQLCODE_EVENTS            T         
*/


-- EVENT MONITOR COLLECT_ACT_STMT -------------------------------

select
*
from DB2FOY.CONTROL_DBACTIVITIES
where 1=1
--order by ACTIVATE_TIMESTAMP desc
limit 1000
FOR READ ONLY WITH UR;


/*
 PARTITION_KEY EVENT_MONITOR_NAME MESSAGE       MESSAGE_TIME               PARTITION_NUMBER
 ------------- ------------------ ------------- -------------------------- ----------------
             0 COLLECT_ACT_STMT   FIRST_CONNECT 2022-12-18 10:12:01.683161                0
             0 COLLECT_ACT_STMT   EVMON_START   2022-12-21 09:54:46.372063                0

*/

-- EVENT MONITOR RTMON_EVMON_ACTIVITIES -------------------------------
select
*
from IBM_RTMON.ACTIVITY
where 1=1
and sqlcode < 0
order by ACTIVATE_TIMESTAMP desc
limit 1000
FOR READ ONLY WITH UR;
/*
==> permet d'identifier la table mais désactivé depuis 2021-02-02
PARTITION_KEY ACT_EXEC_TIME ACTIVATE_TIMESTAMP         ACTIVE_COL_VECTOR_CONSUMERS_TOP ACTIVE_HASH_GRPBYS_TOP ACTIVE_HASH_JOINS_TOP ACTIVE_OLAP_FUNCS_TOP ACTIVE_PEAS_TOP ACTIVE_PEDS_TOP ACTIVE_SORT_CONSUMERS_TOP ACTIVE_SORTS_TOP ACTIVITY_ID ACTIVITY_SECONDARY_ID ACTIVITY_TYPE ADDRESS      ADM_BYPASSED ADM_RESOURCE_ACTUALS AGENT_ID AGENTS_TOP APPL_ID                         APPL_NAME            APPLICATION_HANDLE ARM_CORRELATOR COORD_PARTITION_NUM COORD_TIME_CREATED         DB_WORK_ACTION_SET_ID DB_WORK_CLASS_ID DETAILS_XML                                                                                          EFFECTIVE_QUERY_DEGREE ESTIMATED_RUNTIME ESTIMATED_SORT_CONSUMERS_TOP ESTIMATED_SORT_SHRHEAP_TOP EVENT_TIMESTAMP            MON_INTERVAL_ID NUM_REMAPS PARENT_ACTIVITY_ID PARENT_UOW_ID PARTIAL_RECORD PARTITION_NUMBER POOL_DATA_L_READS POOL_DATA_P_READS POOL_INDEX_L_READS POOL_INDEX_P_READS POOL_TEMP_DATA_L_READS POOL_TEMP_DATA_P_READS POOL_TEMP_INDEX_L_READS POOL_TEMP_INDEX_P_READS POOL_TEMP_XDA_L_READS POOL_TEMP_XDA_P_READS POOL_XDA_L_READS POOL_XDA_P_READS PREP_TIME QUERY_ACTUAL_DEGREE QUERY_CARD_ESTIMATE QUERY_COST_ESTIMATE QUERY_DATA_TAG_LIST ROWS_FETCHED ROWS_MODIFIED ROWS_RETURNED SC_WORK_ACTION_SET_ID SC_WORK_CLASS_ID SECTION_ACTUALS SERVICE_SUBCLASS_NAME SERVICE_SUPERCLASS_NAME SESSION_AUTH_ID SESSION_PRIORITY SORT_CONSUMER_HEAP_TOP SORT_CONSUMER_SHRHEAP_TOP SORT_HEAP_TOP SORT_OVERFLOWS SORT_SHRHEAP_TOP SQLCABC SQLCAID  SQLCODE SQLERRD1    SQLERRD2 SQLERRD3 SQLERRD4 SQLERRD5 SQLERRD6 SQLERRM                   SQLERRP  SQLSTATE SQLWARN     SYSTEM_CPU_TIME TENANT_ID TENANT_NAME TIME_COMPLETED             TIME_CREATED               TIME_STARTED               TOTAL_SORT_TIME TOTAL_SORTS TOTAL_STATS_FABRICATION_TIME TOTAL_STATS_FABRICATIONS TOTAL_SYNC_RUNSTATS TOTAL_SYNC_RUNSTATS_TIME TPMON_ACC_STR TPMON_CLIENT_APP TPMON_CLIENT_USERID TPMON_CLIENT_WKSTN UOW_ID USER_CPU_TIME WL_WORK_ACTION_SET_ID WL_WORK_CLASS_ID WORKLOAD_ID WORKLOAD_OCCURRENCE_ID
 ------------- ------------- -------------------------- ------------------------------- ---------------------- --------------------- --------------------- --------------- --------------- ------------------------- ---------------- ----------- --------------------- ------------- ------------ ------------ -------------------- -------- ---------- ------------------------------- -------------------- ------------------ -------------- ------------------- -------------------------- --------------------- ---------------- ---------------------------------------------------------------------------------------------------- ---------------------- ----------------- ---------------------------- -------------------------- -------------------------- --------------- ---------- ------------------ ------------- -------------- ---------------- ----------------- ----------------- ------------------ ------------------ ---------------------- ---------------------- ----------------------- ----------------------- --------------------- --------------------- ---------------- ---------------- --------- ------------------- ------------------- ------------------- ------------------- ------------ ------------- ------------- --------------------- ---------------- --------------- --------------------- ----------------------- --------------- ---------------- ---------------------- ------------------------- ------------- -------------- ---------------- ------- -------- ------- ----------- -------- -------- -------- -------- -------- ------------------------- -------- -------- ----------- --------------- --------- ----------- -------------------------- -------------------------- -------------------------- --------------- ----------- ---------------------------- ------------------------ ------------------- ------------------------ ------------- ---------------- ------------------- ------------------ ------ ------------- --------------------- ---------------- ----------- ----------------------
             0           210 2021-02-02 12:12:37.955108                               0                      0                     0                     0               0               0                         0                0           7                     0 WRITE_DML     10.133.0.247            1 N                       40089          1 10.133.0.247.60624.210213085327 db2jcc_application                40089                                  0 2021-02-02 12:12:50.397698                     0                0 3c61637469766974795f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e7...                      1              1094                            0                          0 2021-02-02 12:12:50.397922               0          0                  0             0              0                0                 3                 0                  7                  0                      0                      0                       0                       0                     0                     0                0                0         2                   1                   1                  20                                0             0             0                     0                0                 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS     TPMSDB2P        MEDIUM                                0                         0             0              0                0     136 SQLCA       -803 -2146893819        5        0        0    -1282        0 1ÿPD00P.TPD017_RISQGEN    SQLDMISR 23505                              0         0 SYSTEM      2021-02-02 12:12:50.397912 2021-02-02 12:12:50.397698 2021-02-02 12:12:50.397702               0           0                            0                        0                   0                        0                                                    10.133.0.247         3853           234                     0                0           1                 378705
             0           105 2021-02-02 12:12:37.955108                               0                      0                     0                     0               0               0                         0                0          10                     0 WRITE_DML     10.133.0.251            1 N                       17590          1 10.133.0.251.48222.210213083511 db2jcc_application                17590                                  0 2021-02-02 12:12:59.397164                     0                0 3c61637469766974795f6d65747269637320786d6c6e733d22687474703a2f2f7777772e69626d2e636f6d2f786d6c6e7...                      1              1183                            0                          0 2021-02-02 12:12:59.397279               0          0                  0             0              0                0                 3                 0                  4                  0                      0                      0                       0                       0                     0                     0                0                0         2                   1                   1                  20                                0             0             0                     0                0                 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS     TPMSDB2P        MEDIUM                                0                         0             0              0                0     136 SQLCA       -803 -2146893819        5        0        0    -1282        0 1ÿPD00P.TPD037_GARANTIE   SQLDMISR 23505                              0         0 SYSTEM      2021-02-02 12:12:59.397271 2021-02-02 12:12:59.397164 2021-02-02 12:12:59.397166               0           0                            0                        0                   0                        0                                                    10.133.0.251         4118           117                     0                0           1                 378475
 
*/

select
*
from IBM_RTMON.ACTIVITY_STMT
where 1=1
--and sqlcode < 0
order by ACTIVATE_TIMESTAMP desc
limit 1000
FOR READ ONLY WITH UR;

/*
 PARTITION_KEY ACTIVATE_TIMESTAMP         ACTIVITY_ID ACTIVITY_SECONDARY_ID APPL_ID                         APPLICATION_HANDLE COMP_ENV_DESC                                                                                        COORD_TIME_CREATED         CREATOR  EFF_STMT_TEXT EVENT_TIMESTAMP            EXECUTABLE_ID                                                    NUM_ROUTINES PACKAGE_NAME PACKAGE_VERSION_ID PARTITION_NUMBER PLANID               ROUTINE_ID SECTION_ENV SECTION_NUMBER SEMANTIC_ENV_ID      STMT_FIRST_USE_TIME        STMT_INVOCATION_ID STMT_ISOLATION STMT_LAST_USE_TIME         STMT_LOCK_TIMEOUT STMT_NEST_LEVEL STMT_PKGCACHE_ID STMT_QUERY_ID STMT_SOURCE_ID STMT_TEXT                                                                                            STMT_TYPE STMTID               STMTNO UOW_ID
 ------------- -------------------------- ----------- --------------------- ------------------------------- ------------------ ---------------------------------------------------------------------------------------------------- -------------------------- -------- ------------- -------------------------- ---------------------------------------------------------------- ------------ ------------ ------------------ ---------------- -------------------- ---------- ----------- -------------- -------------------- -------------------------- ------------------ -------------- -------------------------- ----------------- --------------- ---------------- ------------- -------------- ---------------------------------------------------------------------------------------------------- --------- -------------------- ------ ------
             0 2021-02-02 12:12:37.955108           1                     0 10.133.0.93.38188.210213102843               18999 47454e5f434d504c010000002000000040030000000000000000000000000000010000000400000020020000000000000... 2021-02-02 12:12:37.954725 NULLID                 2021-02-02 12:12:37.957554 010000000000000055989f000000000000000000020020210202121237954701            0 SYSSH100                                       0                    0          0                         65                    1 2021-02-02 12:12:37.954725                  0              1 2021-02-02 12:12:37.954725                20               0    3547642996569             0              0 /* IBM_DSM */ set event monitor RTMON_EVMON_ACTIVITIES state 1                                               2 -3597318672601129594     -1      8
             0 2021-02-02 12:12:37.955108           1                     0 10.133.0.102.33438.210213101146              57018 47454e5f434d504c0100000022000000b8030000000000000000000000000000010000000400000040020000000000000... 2021-02-02 12:12:37.987639 NULLID                 2021-02-02 12:12:37.988203 010000000000000008619e000000000000000000020020210202114523702983            0 SYSSH100                                       0 -8873759738326838161          0                          1  5471036669176686619 2021-02-02 12:12:37.987639                  0              1 2021-02-02 12:12:37.987639                20               0    3839700769533             0              0 SELECT SDINTERMED,SDCREATDTSOUS,CGRPPROD,CMARCHE,VIDPERSON,FDTSOUSCR 		     FROM TAG010_DTSOUSCR ...         2 -1159743789013140764      1     56

*/

-- EVENT MONITOR SQLCODE_EVENTS -------------------------------
select
*
from DB2FOY.PKGCACHE_SQLCODE_EVENTS
where 1=1
--and sqlcode < 0
order by LAST_METRICS_UPDATE desc
limit 1000
FOR READ ONLY WITH UR;


