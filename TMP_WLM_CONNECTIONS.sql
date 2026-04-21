
-------------------------------------------------------
-- danone: nom de tables pas standard et include collumns
-------------------------------------------------------
-- Specifies that the event monitor records a connection event when an application disconnects from the database.
SELECT
 H.APPL_ID                          
,H.APPL_NAME            
,H.AUTH_ID  
,H.CLIENT_NNAME       
,H.CONN_TIME
FROM EVMON.CONNHEADER H
WHERE 1=1
and H.AUTH_ID = 'CBIREAD'
order by H.CONN_TIME desc
FOR FETCH ONLY WITH UR;

/*
APPL_ID                          APPL_NAME            AUTH_ID  CLIENT_NNAME       CONN_TIME
 -------------------------------- -------------------- -------- ------------------ --------------------------
 10.216.2.219.62256.200804151147  db2jcc_application   DABADIPA 10.216.2.219       2020-08-04 15:11:47.259181
 10.216.2.219.62255.200804151146  db2jcc_application   DABADIPA 10.216.2.219       2020-08-04 15:11:46.744817
 10.254.9.22.60202.200804151144   pmdtm                BIF0000T uedcb022           2020-08-04 15:11:40.518203
 10.254.9.22.60201.200804151143   pmdtm                BIF0000T uedcb022           2020-08-04 15:11:40.489749
 */

SELECT
C.*
FROM EVMON.CONNECTIONS C
WHERE 1=1
order by C.DISCONN_TIME desc
FOR FETCH ONLY WITH UR;

/*
 ACC_CURS_BLK AGENT_ID APPL_ID                          APPL_PRIORITY APPL_PRIORITY_TYPE APPL_SECTION_INSERTS APPL_SECTION_LOOKUPS APPL_STATUS AUTHORITY_BITMAP       AUTHORITY_LVL BINDS_PRECOMPILES CAT_CACHE_HEAP_FULL CAT_CACHE_INSERTS CAT_CACHE_LOOKUPS CAT_CACHE_OVERFLOWS CAT_CACHE_SIZE_TOP COMMIT_SQL_STMTS COORD_NODE DDL_SQL_STMTS DEADLOCKS DIRECT_READ_REQS DIRECT_READ_TIME DIRECT_READS DIRECT_WRITE_REQS DIRECT_WRITE_TIME DIRECT_WRITES DISCONN_TIME               DYNAMIC_SQL_STMTS ELAPSED_EXEC_TIME EVMON_FLUSHES FAILED_SQL_STMTS HASH_JOIN_OVERFLOWS HASH_JOIN_SMALL_OVERFLOWS INT_AUTO_REBINDS INT_COMMITS INT_DEADLOCK_ROLLBACKS INT_ROLLBACKS INT_ROWS_DELETED INT_ROWS_INSERTED INT_ROWS_UPDATED LOCK_ESCALS LOCK_TIMEOUTS LOCK_WAIT_TIME LOCK_WAITS OLAP_FUNC_OVERFLOWS PARTIAL_RECORD PKG_CACHE_INSERTS PKG_CACHE_LOOKUPS POOL_DATA_L_READS POOL_DATA_P_READS POOL_DATA_WRITES POOL_INDEX_L_READS POOL_INDEX_P_READS POOL_INDEX_WRITES POOL_READ_TIME POOL_TEMP_DATA_L_READS POOL_TEMP_DATA_P_READS POOL_TEMP_INDEX_L_READS POOL_TEMP_INDEX_P_READS POOL_TEMP_XDA_L_READS POOL_TEMP_XDA_P_READS POOL_WRITE_TIME POOL_XDA_L_READS POOL_XDA_P_READS POOL_XDA_WRITES PREFETCH_WAIT_TIME REJ_CURS_BLK ROLLBACK_SQL_STMTS ROWS_DELETED ROWS_INSERTED ROWS_READ ROWS_SELECTED ROWS_UPDATED ROWS_WRITTEN SELECT_SQL_STMTS SEQUENCE_NO SORT_OVERFLOWS STATIC_SQL_STMTS SYSTEM_CPU_TIME TOTAL_HASH_JOINS TOTAL_HASH_LOOPS TOTAL_OLAP_FUNCS TOTAL_SORT_TIME TOTAL_SORTS UID_SQL_STMTS UNREAD_PREFETCH_PAGES USER_CPU_TIME X_LOCK_ESCALS XQUERY_STMTS
 ------------ -------- -------------------------------- ------------- ------------------ -------------------- -------------------- ----------- ---------------------- ------------- ----------------- ------------------- ----------------- ----------------- ------------------- ------------------ ---------------- ---------- ------------- --------- ---------------- ---------------- ------------ ----------------- ----------------- ------------- -------------------------- ----------------- ----------------- ------------- ---------------- ------------------- ------------------------- ---------------- ----------- ---------------------- ------------- ---------------- ----------------- ---------------- ----------- ------------- -------------- ---------- ------------------- -------------- ----------------- ----------------- ----------------- ----------------- ---------------- ------------------ ------------------ ----------------- -------------- ---------------------- ---------------------- ----------------------- ----------------------- --------------------- --------------------- --------------- ---------------- ---------------- --------------- ------------------ ------------ ------------------ ------------ ------------- --------- ------------- ------------ ------------ ---------------- ----------- -------------- ---------------- --------------- ---------------- ---------------- ---------------- --------------- ----------- ------------- --------------------- ------------- ------------- ------------
            1    22220 10.254.9.22.60390.200804151251               0              65536                    2                    3           4 zzzezezezeeeee         131096                 0                   0                 0                13                   0                  0                1          0             0         0                0                0            0                 0                 0             0 2020-08-04 15:12:51.259396                 2               801             0                0                   0                         0                0           1                      0             1                0                 0                0           0             0              0          0                   0              0                 0                 2                 1                 0                0                  9                  0                 0              0                      0                      0                       0                       0                     0                     0               0                0                0               0                  0            0                  1            0             0         1             1            0            0                1 00004                    0                2             105                0                0                0               0           0             0                     0           273             0            0
            0    22933 10.254.9.22.60197.200804151141               0              65536                    2                 3333           4 zzzezezezeeeee         131088                 0                   0                 0                12                   0                  0                3          0             0         0                0                0            0                 0                 0             0 2020-08-04 15:12:50.573734              3331            362963             0                0                   0                         0                0           1                      0             1                0                 0                0           0             0              0          0                   0              0                 0                 2             11673                 0                0               6715                  0                 0              0                      0                      0                       0                       0                     0                     0               0                0                0               0                  0            0                  1            0            59      3214             0         3213         3272                0 00006                    0                4           25413                0                0                0               0           0          3331                     0         77985             0            0
            0    22305 10.254.9.22.60351.200804151244               0              65536                    1                  129           4 zzzezezezeeeee         131096                 0                   0                 1                25                   0                  0                4          0             0         0                2                0          276                 0                 0             0 2020-08-04 15:12:49.022348               128           2846214             0                0                   0                         0                0           1                      0             1                0                 0                0           0             0              0          0                   0              0                 1                 3             13892                 0                0              25047                  1                 0              1                      0                      0                       0                       0                     0                     0               0                0                0               0                  0            0                  1            0         12602         6             0            0        12602                0 00007                    0                5           16530                0                0                0               0           0         12602                     0        462442             0            0
            1    22141 10.254.9.22.60348.200804151243               0              65536                    3                  131           4 zzzezezezeeeee         131088                 0                   0                 9                35                   0                  0                1          0             0         0                5                7          360                 0                 0             0 2020-08-04 15:12:48.442659                 2           5167239             0                0                   0                         0                0           1                      0             1                0                 0                0           0             0              0          0                   0              0                 1                 2               328                 9                0                946                 75                 0            213                     39                      0                       0                       0                     0                     0               0                0                0               0                272            0                  1            0             0     25212         12602            0        12604                1 00004                    2                2           11020                0                0                0              69           2             0                     0        188058             0            0
            0    40537 10.254.9.22.60349.200804151244               0              65536                    1                   80           4 zzzezezezeeeee         131096                 0                   0                 0                24                   0                  0                3          0             0         0                0                0            0                 0                 0             0 2020-08-04 15:12:44.858752                79            774762             0                0                   0                         0                0           1                      0             1                0                 0                0           0             0              0          0                   0              0                 1                 2              8709                 0                0              16562                  1                 0              0                      0                      0                       0                       0                     0                     0               0                0                0               0                  0            0                  1            0          8400         5             0            0         8400                0 00006                    0                4            8001                0                0                0               0           0          8400                     0        125379             0            0
*/ 


SELECT
*
FROM EVMON.CONNMEMUSE
WHERE 1=1
FOR FETCH ONLY WITH UR;
/*
 APPL_ID                          EVMON_FLUSHES POOL_CUR_SIZE POOL_ID POOL_LIST_ID POOL_MAX_SIZE POOL_WATERMARK
 -------------------------------- ------------- ------------- ------- ------------ ------------- --------------
 *LOCAL.cdssdo00.200520013300                 0      99155968      15            1   49392123904      161611776
 *LOCAL.cdssdo00.200520013302                 0         65536       1            0        524288         196608
 *LOCAL.cdssdo00.200520013302                 0        327680      15            1   49392123904       11075584
 10.254.33.60.55236.170521002847              0         65536       1            0        524288         131072
 10.254.33.60.55236.170521002847              0        196608      15            1   48318382080         327680
*/


------------------------
SELECT
 H.APPL_ID                          
,H.APPL_NAME            
,H.AUTH_ID  
,H.CLIENT_NNAME       
,H.CONN_TIME
,C.DISCONN_TIME
,TIMESTAMPDIFF(4, C.DISCONN_TIME - H.CONN_TIME) NB_MIN
,C.COMMIT_SQL_STMTS
,C.DDL_SQL_STMTS 
,C.DIRECT_READ_REQS 
,C.DIRECT_READ_TIME 
,C.DIRECT_READS 
,C.DIRECT_WRITE_REQS 
,C.DIRECT_WRITE_TIME 
,C.DIRECT_WRITES
,C.DYNAMIC_SQL_STMTS 
,C.ELAPSED_EXEC_TIME
,C.ROWS_DELETED 
,C.ROWS_INSERTED 
,C.ROWS_READ 
,C.ROWS_SELECTED 
,C.ROWS_UPDATED 
,C.ROWS_WRITTEN
,C.SYSTEM_CPU_TIME
,C.USER_CPU_TIME
FROM EVMON.CONNHEADER H
INNER JOIN EVMON.CONNECTIONS C
--LEFT OUTER JOIN EVMON.CONNECTIONS C
ON (H.APPL_ID = C.APPL_ID)
WHERE 1=1
and H.AUTH_ID = 'CBIREAD'
order by H.CONN_TIME desc
FOR FETCH ONLY WITH UR;

