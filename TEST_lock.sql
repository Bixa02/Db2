

--db2 get snapshot for locks on DB | tee DB_snap_locks.log
--db2pd -db TEST01 -wlocks -o db2pd_wlocks.txt  

--------------------------------------------------
-- #100_30_10 vue administrative SYSIBMADM.DBCFG : parametre de config de la base  = GET DB CFG
--------------------------------------------------
SELECT
 S.HOST_NAME
,I.INST_NAME
,current SERVER as DB
,D.NAME
,D.VALUE
,D.VALUE_FLAGS
,D.DEFERRED_VALUE
,D.DEFERRED_VALUE_FLAGS
,D.DATATYPE
,D.DBPARTITIONNUM
FROM SYSIBMADM.DBCFG D,
TABLE(SYSPROC.ENV_GET_SYS_INFO()) S,
SYSIBMADM.ENV_INST_INFO I
WHERE 'A'<>'@exclude@'
and name in ('locktimeout','mon_locktimeout','mon_deadlock','mon_lockwait','mon_lw_thresh','mon_lck_msg_lvl') -- lock monitoring
ORDER BY NAME, DBPARTITIONNUM
FOR READ ONLY WITH UR;


/*
 HOST_NAME              INST_NAME DB     NAME            VALUE        VALUE_FLAGS DEFERRED_VALUE DEFERRED_VALUE_FLAGS DATATYPE    DBPARTITIONNUM
 ---------------------- --------- ------ --------------- ------------ ----------- -------------- -------------------- ----------- --------------
 sfdl-db2-05.lefoyer.lu db2foy    FOYERU locktimeout     20           NONE        20             NONE                 INTEGER                  0
 sfdl-db2-05.lefoyer.lu db2foy    FOYERU mon_deadlock    WITHOUT_HIST NONE        WITHOUT_HIST   NONE                 VARCHAR(16)              0
 sfdl-db2-05.lefoyer.lu db2foy    FOYERU mon_lck_msg_lvl 1            NONE        1              NONE                 INTEGER                  0
 sfdl-db2-05.lefoyer.lu db2foy    FOYERU mon_locktimeout HISTORY      NONE        HISTORY        NONE                 VARCHAR(16)              0
 sfdl-db2-05.lefoyer.lu db2foy    FOYERU mon_lockwait    HISTORY      NONE        HISTORY        NONE                 VARCHAR(16)              0
 sfdl-db2-05.lefoyer.lu db2foy    FOYERU mon_lw_thresh   30000000     NONE        30000000       NONE                 INTEGER                  0

*/


--db2 "update db cfg using locktimeout 60"

-------------------------------------------------------
-- §101_40_10 MON_GET_APPL_LOCKWAIT table function - Get information about locks for which an application is waiting (<= 9.7)
-------------------------------------------------------
SELECT 
*
FROM TABLE (MON_GET_APPL_LOCKWAIT(null, -2));

/*
 LOCK_WAIT_START_TIME       LOCK_NAME                  LOCK_OBJECT_TYPE_ID LOCK_OBJECT_TYPE LOCK_MODE LOCK_CURRENT_MODE LOCK_MODE_REQUESTED LOCK_STATUS LOCK_ESCALATION LOCK_ATTRIBUTES  LOCK_RRIID LOCK_COUNT TBSP_ID TAB_FILE_ID SUBSECTION_NUMBER REQ_APPLICATION_HANDLE REQ_AGENT_TID REQ_MEMBER REQ_EXECUTABLE_ID                                                HLD_APPLICATION_HANDLE HLD_MEMBER IS_SYSTEM_APPL REQ_TENANT_ID REQ_TENANT_NAME
 -------------------------- -------------------------- ------------------- ---------------- --------- ----------------- ------------------- ----------- --------------- ---------------- ---------- ---------- ------- ----------- ----------------- ---------------------- ------------- ---------- ---------------------------------------------------------------- ---------------------- ---------- -------------- ------------- ---------------
 2023-11-28 13:16:56.169259 02000700000000000000000054 0x54                TABLE            X         NULL              IS                  W           N               0000000000000000          0          0       2           7                 0                  17503          3263          0 0100000000000000be9c01000000000000000000020020231128131642973643                  16086          0              0             0 SYSTEM

*/

-----------------------------------------
-- test LOCK
-----------------------------------------
DROP TABLE DBA.TABLOCK01;
CREATE TABLE DBA.TABLOCK01 ( 
C1 SMALLINT NOT NULL);
INSERT INTO DBA.TABLOCK01 VALUES (1), (2) ;

-- Session 1
lock table DBA.TABLOCK01 in exclusive mode;
SELECT * FROM DBA.TABLOCK01; 

db2 +c "lock table DBA.TABLOCK01 in exclusive mode"
db2 +c "SELECT * FROM DBA.TABLOCK01"

-- Session 2
UPDATE DBA.TABLOCK01
SET C1 =10 
WHERE C1=1; 

db2 +c "SELECT * FROM DBA.TABLOCK01"
-- plante au bout de locktimeout: SQL0911N  Code anomalie "68".

-----------------------------------------
-- test DEAD LOCK
-----------------------------------------
DROP TABLE DBA.TABLOCK01;
CREATE TABLE DBA.TABLOCK01 ( 
C1 SMALLINT NOT NULL);
INSERT INTO DBA.TABLOCK01 VALUES (1), (2) ;

DROP TABLE DBA.TABLOCK02;
CREATE TABLE DBA.TABLOCK02 ( 
C1 SMALLINT NOT NULL);
INSERT INTO DBA.TABLOCK02 VALUES (1), (2) ;

select * from DBA.TABLOCK02; 

-- session 1 ligne 1 tab 1  
db2 +c "SELECT * FROM DBA.TABLOCK01 WHERE C1=1"

-- session 1 MAJ ligne 1 tab 2
db2 +c "UPDATE DBA.TABLOCK02 SET C1=10 WHERE C1=1"

-- session 2 ligne 1 tab 2
db2 +c "SELECT * FROM DBA.TABLOCK02 WHERE C1=1"

-- session 2 MAJ ligne 1 tab 1
db2 +c "UPDATE DBA.TABLOCK01 SET C1=10 WHERE C1=1"

-- => marche pas

-- test exemple internet -------------------
DROP TABLE DBA.TABLOCK01;
CREATE TABLE DBA.TABLOCK01 ( 
C1 SMALLINT NOT NULL);
INSERT INTO DBA.TABLOCK01 VALUES (1), (2) ;

DROP TABLE DBA.TABLOCK02;
CREATE TABLE DBA.TABLOCK02 ( 
C1 SMALLINT NOT NULL);
INSERT INTO DBA.TABLOCK02 VALUES (1), (2) ;

-- session 1
db2 +c "lock table DBA.TABLOCK01 in exclusive mode"

-- session 2
db2 +c "lock table DBA.TABLOCK02 in exclusive mode"

-- session 1
db2 +c "SELECT * FROM DBA.TABLOCK02"

-- session 2
db2 +c "SELECT * FROM DBA.TABLOCK01"
-- ==> session 2 choisie pour rollback car la dernière:
-- SQL0911N   Code anomalie "2".

---- pb lock sur B 2024-01-11 ----------------------------------------------------------


select count(*) from TSI523_DOSCONTRAT;
-- => OK

select * from TSI523_DOSCONTRAT
limit 100;

select * from TSI523_DOSCONTRAT
where SDIDDOSSIN = '2013-10-19-10.13.24.076915';


select * from DB2FOY.CONTROL_BATCHLOCKS  ;   
/*
 PARTITION_KEY EVENT_MONITOR_NAME MESSAGE       MESSAGE_TIME               PARTITION_NUMBER
 ------------- ------------------ ------------- -------------------------- ----------------
             0 BATCHLOCKS         EVMON_START   2024-01-10 17:54:39.248428                0
             0 BATCHLOCKS         FIRST_CONNECT 2024-01-10 18:14:19.733537                0

*/ 
 
select * from DB2FOY.LOCK_BATCHLOCKS

order by EVENT_TIMESTAMP desc;
/*
 PARTITION_KEY DEADLOCK_TYPE DL_CONNS EVENT_ID EVENT_TIMESTAMP            EVENT_TYPE  MEMBER ROLLED_BACK_PARTICIPANT_NO
 ------------- ------------- -------- -------- -------------------------- ----------- ------ --------------------------
             0 NULL              NULL       45 2024-01-11 10:43:37.691452 LOCKTIMEOUT      0                       NULL
             0 NULL              NULL       44 2024-01-11 10:43:36.65137  LOCKWAIT         0                       NULL
             0 NULL              NULL       43 2024-01-11 10:06:56.271432 LOCKTIMEOUT      0                       NULL
             0 NULL              NULL       42 2024-01-11 10:06:55.174374 LOCKWAIT         0                       NULL
             0 NULL              NULL       41 2024-01-11 10:02:16.395433 LOCKTIMEOUT      0                       NULL
   
*/ 
                         
select * 
from DB2FOY.LOCK_PARTICIPANTS_BATCHLOCKS
where 1=1
and date(LOCK_WAIT_START_TIME) = current date
--and EVENT_ID = 45
and  APPLICATION_HANDLE  = 18578
order by EVENT_TIMESTAMP desc 
;
/*
PARTITION_KEY AGENT_STATUS AGENT_TID APPL_ACTION APPL_ID                        APPL_NAME            APPLICATION_HANDLE AUTH_ID  CLIENT_ACCTNG CLIENT_APPLNAME CLIENT_USERID CLIENT_WRKSTNNAME COORD_AGENT_TID CURRENT_REQUEST DEADLOCK_MEMBER EVENT_ID EVENT_TIMESTAMP            EVENT_TYPE  INTERNAL_DATA                                                                                                                                                                                                                                                                                                                                                                            LOCK_ATTRIBUTES LOCK_COUNT LOCK_CURRENT_MODE LOCK_ESCALATION LOCK_HOLD_COUNT LOCK_MODE LOCK_MODE_REQUESTED LOCK_NAME                        LOCK_OBJECT_TYPE LOCK_OBJECT_TYPE_ID LOCK_RELEASE_FLAGS LOCK_RRIID LOCK_STATUS LOCK_TIMEOUT_VAL LOCK_WAIT_END_TIME         LOCK_WAIT_START_TIME       LOCK_WAIT_VAL MEMBER OBJECT_REQUESTED PARTICIPANT_NO PARTICIPANT_NO_HOLDING_LK PARTICIPANT_TYPE PAST_ACTIVITIES_WRAPPED QUEUE_START_TIME QUEUED_AGENTS SERVICE_CLASS_ID SERVICE_SUBCLASS_NAME SERVICE_SUPERCLASS_NAME TABLE_FILE_ID TABLE_NAME TABLE_SCHEMA TABLESPACE_NAME TENANT_ID TENANT_NAME THRESHOLD_ID THRESHOLD_NAME UTILITY_INVOCATION_ID WORKLOAD_ID WORKLOAD_NAME          XID
 ------------- ------------ --------- ----------- ------------------------------ -------------------- ------------------ -------- ------------- --------------- ------------- ----------------- --------------- --------------- --------------- -------- -------------------------- ----------- ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- --------------- ---------- ----------------- --------------- --------------- --------- ------------------- -------------------------------- ---------------- ------------------- ------------------ ---------- ----------- ---------------- -------------------------- -------------------------- ------------- ------ ---------------- -------------- ------------------------- ---------------- ----------------------- ---------------- ------------- ---------------- --------------------- ----------------------- ------------- ---------- ------------ --------------- --------- ----------- ------------ -------------- --------------------- ----------- ---------------------- ---
             0            9        74 No action   10.134.0.14.56870.240112104144 foyer-sinistres-back              18578 TARGDB2B                                             10.134.0.14                    74 Prepare                       0       63 2024-01-11 15:49:28.37145  LOCKTIMEOUT 3c4c4f434b5f5350454349464943533e524f5749443a3131363438322c756e69717565426974733a45434233413136303c2f4c4f434b5f5350454349464943533e3c54454e5452595f535441544520584d4c5f415454525f49443d2231223e3c2f54454e5452595f53544154453e3c54454e5452595f464c414753313e30303030303030303c2f54454e5452595f464c414753313e3c54454e5452595f464c414753323e30303030303230303c2f54454e5452595f464c414753323e 00000000                 0              NULL NO                            0         5                   3 0000050002C7010060A1B3ECC3       CATALOG          C3                  00000000                    0           2               20 2024-01-11 15:49:28.37145  2024-01-11 15:49:08.297897         19000      0 LOCK                          1                         2 REQUESTER        NO                      NULL                      NULL               13 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS                 0                                                 0 SYSTEM              NULL NULL                                           1 SYSDEFAULTUSERWORKLOAD 
             0            9        74 No action   10.134.0.14.56870.240112104144 foyer-sinistres-back              18578 TARGDB2B                                             10.134.0.14                    74 Prepare                       0       62 2024-01-11 15:49:27.33138  LOCKWAIT    3c4c4f434b5f5350454349464943533e524f5749443a3131363438322c756e69717565426974733a45434233413136303c2f4c4f434b5f5350454349464943533e3c54454e5452595f535441544520584d4c5f415454525f49443d2231223e3c2f54454e5452595f53544154453e3c54454e5452595f464c414753313e30303030303030303c2f54454e5452595f464c414753313e3c54454e5452595f464c414753323e30303030303230303c2f54454e5452595f464c414753323e 00000000                 0              NULL NO                            0         5                   3 0000050002C7010060A1B3ECC3       CATALOG          C3                  00000000                    0           2               20 2024-01-11 15:49:28.371386 2024-01-11 15:49:08.297897         19000      0 LOCK                          1                         2 REQUESTER        NO                      NULL                      NULL               13 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS                 0                                                 0 SYSTEM              NULL NULL                                           1 SYSDEFAULTUSERWORKLOAD 
             0            9        69 No action   10.134.0.14.56870.240112104144 foyer-sinistres-back              18578 TARGDB2B                                             10.134.0.14                    69 Prepare                       0       60 2024-01-11 15:31:45.492457 LOCKTIMEOUT 3c4c4f434b5f5350454349464943533e524f5749443a3131363438322c756e69717565426974733a45434233413136303c2f4c4f434b5f5350454349464943533e3c54454e5452595f535441544520584d4c5f415454525f49443d2231223e3c2f54454e5452595f53544154453e3c54454e5452595f464c414753313e30303030303030303c2f54454e5452595f464c414753313e3c54454e5452595f464c414753323e30303030303230303c2f54454e5452595f464c414753323e 00000000                 0              NULL NO                            0         5                   3 0000050002C7010060A1B3ECC3       CATALOG          C3                  00000000                    0           2               20 2024-01-11 15:31:45.492457 2024-01-11 15:31:25.358294         19000      0 LOCK                          1                         2 REQUESTER        NO                      NULL                      NULL               13 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS                 0                                                 0 SYSTEM              NULL NULL                                           1 SYSDEFAULTUSERWORKLOAD 
             0            9        69 No action   10.134.0.14.56870.240112104144 foyer-sinistres-back              18578 TARGDB2B                                             10.134.0.14                    69 Prepare                       0       59 2024-01-11 15:31:44.387383 LOCKWAIT    3c4c4f434b5f5350454349464943533e524f5749443a3131363438322c756e69717565426974733a45434233413136303c2f4c4f434b5f5350454349464943533e3c54454e5452595f535441544520584d4c5f415454525f49443d2231223e3c2f54454e5452595f53544154453e3c54454e5452595f464c414753313e30303030303030303c2f54454e5452595f464c414753313e3c54454e5452595f464c414753323e30303030303230303c2f54454e5452595f464c414753323e 00000000                 0              NULL NO                            0         5                   3 0000050002C7010060A1B3ECC3       CATALOG          C3                  00000000                    0           2               20 2024-01-11 15:31:45.492386 2024-01-11 15:31:25.358294         19000      0 LOCK                          1                         2 REQUESTER        NO                      NULL                      NULL               13 SYSDEFAULTSUBCLASS    SYSDEFAULTUSERCLASS                 0                                                 0 SYSTEM              NULL NULL                                           1 SYSDEFAULTUSERWORKLOAD 
*/ 
           
select * from DB2FOY.LOCK_ACTIVITY_VALUES_BATCHLOCKS
where 1=1
and date(EVENT_TIMESTAMP) = current date
and EVENT_ID = 69
order by EVENT_TIMESTAMP, EVENT_ID, ACTIVITY_ID
; 

/*
 PARTITION_KEY ACTIVITY_ID EVENT_ID EVENT_TIMESTAMP            EVENT_TYPE  MEMBER PARTICIPANT_NO STMT_VALUE_DATA                                    STMT_VALUE_INDEX STMT_VALUE_ISNULL STMT_VALUE_ISREOPT STMT_VALUE_TYPE  UOW_ID
 ------------- ----------- -------- -------------------------- ----------- ------ -------------- -------------------------------------------------- ---------------- ----------------- ------------------ ---------------- ------
             0           1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT      0              2 2024-01-11-16.03.43.270421                                        1                 0                  0 TIMESTAMP           678
             0           1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT      0              2 5313419                                                           2                 0                  0 INTEGER             678
             0           1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT      0              2 O                                                                 3                 0                  0 CHAR                678
             0           1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT      0              2 2024-01-08                                                        4                 0                  0 DATE                678
             0           1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT      0              2                                                                   5                 1                  0 TIME                678
             0           1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT      0              2 1                                                                 6                 0                  0 SMALLINT            678
             0           1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT      0              2 2024                                                              7                 0                  0 SMALLINT            678
             0           1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT      0              2 A                                                                 8                 0                  0 CHAR                678
             0           1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT      0              2 AACIRC                                                            9                 0                  0 CHAR                678
               
*/ 
        
select * 
from DB2FOY.LOCK_PARTICIPANT_ACTIVITIES_BATCHLOCKS
where 1=1
and date(EVENT_TIMESTAMP) = current date
and EVENT_ID = 69
order by EVENT_TIMESTAMP, EVENT_ID, ACTIVITY_ID
;

/*
PARTITION_KEY ACTIVITY_ID ACTIVITY_TYPE CONSISTENCY_TOKEN EFFECTIVE_ISOLATION EFFECTIVE_QUERY_DEGREE EVENT_ID EVENT_TIMESTAMP            EVENT_TYPE  INCREMENTAL_BIND MEMBER PACKAGE_NAME PACKAGE_SCHEMA PACKAGE_VERSION_ID PARTICIPANT_NO QUERY_ACTUAL_DEGREE REOPT SECTION_NUMBER STMT_FIRST_USE_TIME        STMT_INVOCATION_ID STMT_LAST_USE_TIME         STMT_LOCK_TIMEOUT STMT_NEST_LEVEL STMT_OPERATION            STMT_PKGCACHE_ID STMT_QUERY_ID STMT_SOURCE_ID STMT_TEXT                                                                                            STMT_TYPE STMT_UNICODE STMTNO UOW_ID
 ------------- ----------- ------------- ----------------- ------------------- ---------------------- -------- -------------------------- ----------- ---------------- ------ ------------ -------------- ------------------ -------------- ------------------- ----- -------------- -------------------------- ------------------ -------------------------- ----------------- --------------- ------------------------- ---------------- ------------- -------------- ---------------------------------------------------------------------------------------------------- --------- ------------ ------ ------
             0           0 CURRENT       SYSLVL01          N                                        0       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         1                   0 NONE               1 NULL                                        0 NULL                                      -2               0 Statement not prepared                   0             0              0 select SDIDDOSSIN,SDINTERMED,CSOCIETE,VIDPERSON,VPOLICE,VAVTCLI,VAVTINT,VIDAGENT,SDCONTRAT,MNUMID...         2 NO               -1   1390
             0           1 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.303844                  0 2024-01-11 16:03:43.303844                20               0 DML, Insert/Update/Delete    3431678869569             0              0 insert into TSI510_DOSSINISTR(SDIDDOSSIN, VIDNODOSSIN, CDOSSIN, FDSURVSIN, HSURVSIN, VMOISSURV, V...         2 NO                1    678
             0           2 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.306034                  0 2024-01-11 16:03:43.306034                20               0 DML, Insert/Update/Delete    3938485010499             0              0 UPDATE TSI550_DCLASIN  		     SET SDIDDOSSIN='2024-01-11 16:03:43.270421'  		   WHERE SDIDDCLARSIN=...         2 NO                1    678
             0           4 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.310198                  0 2024-01-11 16:03:43.310198                20               0 DML, Insert/Update/Delete    3822520893514             0              0 insert into TSI519_DOSNATDOM(SDIDDOSSIN, SDIDNATDOM, CIDNATDOMMAGEDOS, FDEXPIR) values(?,?,?,?)              2 NO                1    678
             0           5 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.310732                  0 2024-01-11 16:03:43.310732                20               0 DML, Insert/Update/Delete    3182570766414             0              0 insert into TSI511_DOSCIRC(SDIDDOSSIN, CCIRCCSIN, SDIDCIRCDOS, FDEXPIR, VCIRCTXLIB) values(?,?,?,...         2 NO                1    678
             0           6 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.311282                  0 2024-01-11 16:03:43.311282                20               0 DML, Insert/Update/Delete    2340757176369             0              0 insert into TSI526_DOSLIEUSUR(SDIDDOSSIN, SDIDLIEUSURVDOS, CTYPLIEU, VNORUESURV, VRUESURV, CPAYSS...         2 NO                1    678
             0           9 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.314685                  0 2024-01-11 16:03:43.314685                20               0 DML, Insert/Update/Delete    3388729196600             0              0 insert into TSI524_DOSHISTOR(SDIDDOSSIN, SDHISTORDOS, CDOMAINEAPPL, CPROCESS, CACTIVPROCESS, COPE...         2 NO                1    678
             0          10 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.483179                  0 2024-01-11 16:03:43.483179                20               0 DML, Insert/Update/Delete    4140348473405             0              0 insert into TSI523_DOSCONTRAT(SDIDDOSSIN, SDINTERMED, CSOCIETE, VIDPERSON, VPOLICE, VAVTCLI, VAVT...         2 NO                7    678
             0          11 PAST          lArDQLBo          CS                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 P1787316132  DBLOG                                          2                   1 NONE               1 2024-01-11 16:03:43.484417                  1 2024-01-11 16:03:43.484417                20               1 Top-level SET, no SQL                    0    4294967297              0 set DBLOG.UNIQUE_ID = GENERATE_UNIQUE()                                                                      1 NO                6    678
             0          12 PAST          lArDQLBo          CS                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 P1787316132  DBLOG                                          2                   1 NONE               2 2024-01-11 16:03:43.485238                  1 2024-01-11 16:03:43.485238                20               1 DML, Insert/Update/Delete                0    4294967297              0 insert into DBLOG.STATEMENT_TRAN_LOGGING (  TAB_SCHEMA ,  TAB_NAME ,  EVENT_ID ,  COLLECTION_TIMESTAM...         1 NO                7    678
             0          13 PAST          EABsLKDl          CS                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 P214007950   DBLOG                                          2                   1 NONE               2 2024-01-11 16:03:43.522154                  2 2024-01-11 16:03:43.522154                20               1 DML, Insert/Update/Delete                0    8589934593              0 insert into SI00P.TSI523_DOSCONTRAT_LOGGING (  SDIDDOSSIN,  SDINTERMED,  CSOCIETE,  VIDPERSON,  VPOLIC...         1 NO                0    678
             0          22 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.547484                  0 2024-01-11 16:03:43.547484                20               0 DML, Insert/Update/Delete    2104533975097             0              0 insert into TSI524_DOSHISTOR(SDIDDOSSIN, SDHISTORDOS, CDOMAINEAPPL, CPROCESS, CACTIVPROCESS, COPE...         2 NO                1    678
             0          23 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.548578                  0 2024-01-11 16:03:43.548578                20               0 DML, Insert/Update/Delete    3023656976455             0              0 insert into TSI515_DOSINTERV(SDIDDOSSIN, VIDDOSINTERV, SDIDDOSINTERV, SDIDDCLARSIN, VIDDCLINTERVE...         2 NO                1    678
             0          24 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.550605                  0 2024-01-11 16:03:43.550605                20               0 DML, Insert/Update/Delete    4346506903612             0              0 insert into TSI582_INTGESDOMM(SDIDDOSSIN, VIDDOSINTERV, SDIDDOSINTERV, CETATAVDOM, SDAVDOM, CRESP...         2 NO                1    678
             0          25 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.551081                  0 2024-01-11 16:03:43.551081                20               0 DML, Insert/Update/Delete     794568949818             0              0 INSERT INTO TSI531_DOSCOMM(SDIDDOSSIN, VIDDOSINTERV, SDIDDOSINTERV, CMODCOMM, SDMODCOMM, FDEXPIR)...         2 NO                1    678
             0          26 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.553083                  0 2024-01-11 16:03:43.553083                20               0 DML, Insert/Update/Delete     854698491966             0              0 insert into TSI530_DOSDOMMAGE(SDIDDOSSIN, VIDDOSINTERV, SDIDDOSINTERV, SDDESCDOMMAGE, CDESCDOMMAG...         2 NO                1    678
             0          27 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.553725                  0 2024-01-11 16:03:43.553725                20               0 DML, Insert/Update/Delete    2186138353732             0              0 insert into TSI808_DOSLOCDOMM(SDIDDOSSIN, VIDDOSINTERV, SDIDDOSINTERV, CLOCDOM, SDLOCDOM, FDEXPIR...         2 NO                1    678
             0          29 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.555269                  0 2024-01-11 16:03:43.555269                20               0 DML, Insert/Update/Delete     738734374953             0              0 insert into TSI806_DOSCARRISQ(SDIDDOSSIN, VIDDOSINTERV, SDIDDOSINTERV, VIDCARARISQ, SDCARARISQ, Y...         2 NO                1    678
             0          31 PAST          SYSLVL01          UR                                       1       69 2024-01-11 16:04:03.867453 LOCKTIMEOUT NO                    0 SYSSH100     NULLID                                         2                   1 NONE               1 2024-01-11 16:03:43.560504                  0 2024-01-11 16:03:43.560504                20               0 DML, Insert/Update/Delete     738734374954             0              0 insert into TSI829_DOSRELVEHC(SDIDDOSSINVEHICULE, VIDDOSINTERVVEHICULE, SDIDDOSINTERVVEHICULE, SD...         2 NO                1    678

*/ 
 

