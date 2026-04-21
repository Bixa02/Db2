
-- démarrage
set event monitor eventMonitorName state 1;
-- arrêt
set event monitor eventMonitorName state 0;

-- supression moniteur
drop event monitor TOTO;

-----------------------
-- $30 01 SYSCAT.EVENTS 
-----------------------
-- Each row represents an event that is being monitored. An event monitor, in general, monitors multiple events.
-- EVMONNAME	VARCHAR (128)	 	Name of the event monitor that is monitoring this event.
-- TYPE	VARCHAR (128)	 	Type of event being monitored. Possible values are:
--   ACTIVITIES
--   CONNECTIONS
--   DATABASE
--   DEADLOCKS
--   DETAILDEADLOCKS
--   STATEMENTS
--   TABLES
--   TABLESPACES
--   THRESHOLD_VIOLATIONS
--   TRANSACTIONS
--   STATISTICS
-- FILTER	CLOB (64K)	Y	Full text of the WHERE clause that applies to this event.
-----------------------
SELECT 
EVMONNAME
,TYPE
,FILTER 
,EVENT_MON_STATE(EVMONNAME) AS EVENT_MON_STATE
FROM SYSCAT.EVENTS 
WHERE 1=1
FOR FETCH ONLY;

-- §30_01 SYSCAT.EVENTS Each row represents an event that is being monitored. An event monitor, in general, monitors multiple events.
SELECT 
EVMONNAME
,TYPE
,FILTER 
FROM SYSCAT.EVENTS 
WHERE 1=1
FOR FETCH ONLY;


-----------------------
-- $30_02 SYSCAT.EVENTMONITORS  Each row represents an event monitor.
-----------------------
--  EVMONNAME	VARCHAR (128)	 	Name of the event monitor.
--  OWNER	VARCHAR (128)	 	Authorization ID under which the event monitor was created.
--  OWNERTYPE	CHAR (1)	 	
--    S = The owner is the system
--    U = The owner is an individual user
--  TARGET_TYPE	CHAR (1)	 	Type of target to which event data is written.
--    F = File
--    P = Pipe
--    T = Table
--  TARGET	VARCHAR (762)	 	Name of the target to which file or pipe event monitor data is written. For files, it can be either an absolute path name or a relative path name (relative to the database path for the database; this can be seen using the LIST ACTIVE DATABASES command). For pipes, it can be an absolute path name.
--  MAXFILES	INTEGER	Y	Maximum number of event files that this event monitor permits in an event path. Null if there is no maximum, or if TARGET_TYPE is not 'F' (file).
--  MAXFILESIZE	INTEGER	Y	Maximum size (in 4K pages) that each event file can attain before the event monitor creates a new file. Null if there is no maximum, or if TARGET_TYPE is not 'F' (file).
--  BUFFERSIZE	INTEGER	Y	Size of the buffer (in 4K pages) that is used by event monitors with file targets; null value otherwise.
--  IO_MODE	CHAR (1)	Y	Mode of file input/output (I/O).
--    B = Blocked
--    N = Not blocked
--  Null = TARGET_TYPE is not 'F' (file) or 'T' (table)
--  WRITE_MODE	CHAR (1)	Y	Indicates how this event monitor handles existing event data when the monitor is activated.
--    A = Append
--    R = Replace
--    Null = TARGET_TYPE is not 'F' (file)
--  AUTOSTART	CHAR (1)	 	Indicates whether this event monitor is to be activated automatically when the database starts.
--    N = No
--    Y = Yes
--  DBPARTITIONNUM	SMALLINT	 	Number of the database partition on which the event monitor runs and logs events.
--  MONSCOPE	CHAR (1)	 	Monitoring scope.
--    G = Global
--    L = Local
--    T = Each database partition on which the table space exists
--    Blank = WRITE TO TABLE event monitor
--  EVMON_ACTIVATES	INTEGER	 	Number of times the event monitor has been activated.
--  NODENUM	SMALLINT	 	Number of the database partition on which the event monitor runs and logs events.
--  DEFINER	VARCHAR (128)	 	Authorization ID under which the event monitor was created.
--  REMARKS	VARCHAR (254)	Y	Reserved for future use.
-----------------------
SELECT
EVENT_MON_STATE(EVMONNAME) AS EVENT_MON_STATE
,EVMONNAME
,OWNER
,OWNERTYPE 
,TARGET_TYPE
,TARGET
,MAXFILES
,MAXFILESIZE
,BUFFERSIZE
,IO_MODE
,WRITE_MODE
,AUTOSTART
,DBPARTITIONNUM
,MONSCOPE
,EVMON_ACTIVATES
,NODENUM
,DEFINER
FROM SYSCAT.EVENTMONITORS 
WHERE 1=1
--AND AUTOSTART = 'Y'
--AND EVENT_MON_STATE(EVMONNAME) = 1
FOR FETCH ONLY;

-- état moniteurs 
SELECT
EVENT_MON_STATE(EVMONNAME) AS EVENT_MON_STATE
,EVMONNAME
FROM SYSCAT.EVENTMONITORS 
FOR FETCH ONLY;

-- §30_03 SYSCAT.EVENTTABLES	tables de réception des moniteurs
SELECT * FROM SYSCAT.EVENTTABLES
WHERE 1=1
AND EVMONNAME = 'BATCHLOCKS'
;

-----------------------
-- EVENT MONITOR FOR LOCK (9.7) 
-----------------------
-- db2 "update db cfg for UU01XYUA using MON_LOCKTIMEOUT WITHOUT_HIST MON_LOCKWAIT WITHOUT_HIST"
-- db2 "update db cfg for UU01XYUA using MON_LOCKTIMEOUT NONE MON_LOCKWAIT NONE"

-- démarrage
set event monitor EVMON_LOCK01 state 1;
-- arrêt
set event monitor EVMON_LOCK01 state 0;

-- suppression ancien envent monitor
-- set event monitor DB2DETAILDEADLOCK state 0;
-- drop event monitor DB2DETAILDEADLOCK;

CREATE EVENT MONITOR EVMON_LOCK01 FOR LOCKING WRITE TO TABLE;
CREATE EVENT MONITOR EVMON_LOCK01 FOR CONNECTIONS, DEADLOCKS WRITE TO TABLE;

-- EVENT MONITOR FOR DEADLOCKS
set event monitor EVMON_LOCK01 state 0;
DROP EVENT MONITOR EVMON_LOCK01; -- ne drope pas les tables générées 
drop table DB2ADMIN.DEADLOCK_EVMON_LOCK01;
drop table DB2ADMIN.DLCONN_EVMON_LOCK01;
drop table DB2ADMIN.CONNHEADER_EVMON_LOCK01;
drop table DB2ADMIN.DLLOCK_EVMON_LOCK01;
drop table DB2ADMIN.CONTROL_EVMON_LOCK01;

--CREATE EVENT MONITOR EVMON_LOCK01 FOR DEADLOCKS WRITE TO TABLE;
CREATE EVENT MONITOR EVMON_LOCK01 FOR DEADLOCKS WITH DETAILS WRITE TO TABLE; -- DETAILS: ordre sql
set event monitor EVMON_LOCK01 state 1;
 
-- ==> créé automatiquement 4 tables de réception cf SYSCAT.EVENTTABLES;
--  EVMONNAME    LOGICAL_GROUP TABSCHEMA TABNAME                 
--  ------------ ------------- --------- ----------------------- 
--  EVMON_LOCK01 DEADLOCK      DB2ADMIN  DEADLOCK_EVMON_LOCK01    
--  EVMON_LOCK01 DLCONN        DB2ADMIN  DLCONN_EVMON_LOCK01      
--  EVMON_LOCK01 CONNHEADER    DB2ADMIN  CONNHEADER_EVMON_LOCK01
--  EVMON_LOCK01 DLLOCK        DB2ADMIN  DLLOCK_EVMON_LOCK01    
--  EVMON_LOCK01 CONTROL       DB2ADMIN  CONTROL_EVMON_LOCK01     


select * from DB2ADMIN.DEADLOCK_EVMON_LOCK01;
-- DEADLOCK_ID DL_CONNS EVMON_ACTIVATES ROLLED_BACK_AGENT_ID ROLLED_BACK_APPL_ID     ROLLED_BACK_PARTICIPANT_NO ROLLED_BACK_SEQUENCE_NO START_TIME
-- ----------- -------- --------------- -------------------- ----------------------- -------------------------- ----------------------- --------------------------
--            6        2               1                  459 *LOCAL.DB2.160419153442                          2 00001                   2016-04-19 17:35:29.425923

select * from DB2ADMIN.DLCONN_EVMON_LOCK01;
-- AGENT_ID APPL_ID                 APPL_ID_HOLDING_LK      BLOCKING_CURSOR CREATOR  CURSOR_NAME DATA_PARTITION_ID DEADLOCK_ID EVMON_ACTIVATES LOCK_ATTRIBUTES LOCK_COUNT LOCK_CURRENT_MODE LOCK_ESCALATION LOCK_HOLD_COUNT LOCK_MODE LOCK_MODE_REQUESTED LOCK_NAME     LOCK_NODE LOCK_OBJECT_NAME LOCK_OBJECT_TYPE LOCK_RELEASE_FLAGS LOCK_WAIT_START_TIME       LOCKS_HELD LOCKS_IN_LIST PACKAGE_NAME PARTICIPANT_NO PARTICIPANT_NO_HOLDING_LK SECTION_NUMBER SEQUENCE_NO SEQUENCE_NO_HOLDING_LK START_TIME                 STMT_OPERATION STMT_TYPE TABLE_NAME TABLE_SCHEMA TABLESPACE_NAME TPMON_ACC_STR TPMON_CLIENT_APP TPMON_CLIENT_USERID TPMON_CLIENT_WKSTN STMT_TEXT
-- -------- ----------------------- ----------------------- --------------- -------- ----------- ----------------- ----------- --------------- --------------- ---------- ----------------- --------------- --------------- --------- ------------------- ------------- --------- ---------------- ---------------- ------------------ -------------------------- ---------- ------------- ------------ -------------- ------------------------- -------------- ----------- ---------------------- -------------------------- -------------- --------- ---------- ------------ --------------- ------------- ---------------- ------------------- ------------------ ---------------------------
--      459 *LOCAL.DB2.160419153442 *LOCAL.DB2.160419153456               0 NULLID   SQLCUR201                   0           6               1               0          0                 0               0               0         5                   1                       0                5                1                  0 2016-04-19 17:35:20.637285          5             5 SQLC2K26                  2                         1            201 00001       00001                  2016-04-19 17:35:29.426019              5         2 TABLOCK01  DBA          USERSPACE1                                                                            SELECT * FROM DBA.TABLOCK01
--      460 *LOCAL.DB2.160419153456 *LOCAL.DB2.160419153442               0 NULLID   SQLCUR201                   0           6               1               0          0                 0               0               0         5                   1                       0                6                1                  0 2016-04-19 17:35:15.381896          5             5 SQLC2K26                  1                         2            201 00001       00001                  2016-04-19 17:35:29.426454              5         2 TABLOCK02  DBA          USERSPACE1                                                                            SELECT * FROM DBA.TABLOCK02

select * from DB2ADMIN.CONNHEADER_EVMON_LOCK01;
--AGENT_ID APPL_ID                 APPL_NAME AUTH_ID  CLIENT_DB_ALIAS CLIENT_NNAME CLIENT_PID CLIENT_PLATFORM CLIENT_PRDID CLIENT_PROTOCOL CODEPAGE_ID CONN_TIME                  CORR_TOKEN              EXECUTION_ID SEQUENCE_NO TERRITORY_CODE
-- -------- ----------------------- --------- -------- --------------- ------------ ---------- --------------- ------------ --------------- ----------- -------------------------- ----------------------- ------------ ----------- --------------
--      459 *LOCAL.DB2.160419153442 db2bp.exe 301526   TEST01          PARW00146661      10848               5 SQL10055                   6        1252 2016-04-19 17:34:42.316872 *LOCAL.DB2.160419153442 301526       00001                   33
--      460 *LOCAL.DB2.160419153456 db2bp.exe 301526   TEST01          PARW00146661      12128               5 SQL10055                   6        1252 2016-04-19 17:34:56.648423 *LOCAL.DB2.160419153456 301526       00001                   33

select * from DB2ADMIN.DLLOCK_EVMON_LOCK01; 
-- DATA_PARTITION_ID DEADLOCK_ID EVMON_ACTIVATES LOCK_ATTRIBUTES LOCK_COUNT LOCK_CURRENT_MODE LOCK_ESCALATION LOCK_HOLD_COUNT LOCK_MODE LOCK_NAME     LOCK_OBJECT_NAME LOCK_OBJECT_TYPE LOCK_RELEASE_FLAGS LOCK_STATUS PARTICIPANT_NO TABLE_FILE_ID TABLE_NAME TABLE_SCHEMA TABLESPACE_NAME
-- ----------------- ----------- --------------- --------------- ---------- ----------------- --------------- --------------- --------- ------------- ---------------- ---------------- ------------------ ----------- -------------- ------------- ---------- ------------ ---------------
--                -1           6               1               0          1                 0               0               0         3               7                 0                9         1073741824           1              2             0                         
--                -1           6               1               0          2                 0               0               0         3                                0               13         1073741824           1              2             0                         
--                -1           6               1               0          1                 0               0               0         3                          0               13         1073741824           1              2             0                         
--                -1           6               1               0          1                 0               0               0         3                          0                8         1073741824           1              2             0                         
--                 0           6               1               0        255                 0               0               0         5                               6                1         1073741824           1              2             6 TABLOCK02  DBA          USERSPACE1
--                -1           6               1               0          1                 0               0               0         3                          0                9         1073741824           1              1             0                         
--                -1           6               1               0          2                 0               0               0         3                                0               13         1073741824           1              1             0                         
--                -1           6               1               0          1                 0               0               0         3                          0               13         1073741824           1              1             0                         
--                -1           6               1               0          1                 0               0               0         3                          0                8         1073741824           1              1             0                         
--                 0           6               1               0        255                 0               0               0         5                               5                1         1073741824           1              1             5 TABLOCK01  DBA          USERSPACE1

select * from DB2ADMIN.CONTROL_EVMON_LOCK01;
-- EVENT_MONITOR_NAME MESSAGE       MESSAGE_TIME
-- ------------------ ------------- --------------------------
-- EVMON_LOCK01       FIRST_CONNECT 2016-04-19 16:20:43.478353
-- EVMON_LOCK01       EVMON_START   2016-04-19 17:33:40.367051

-------------------------------------------------------
-- §200 change history event monitor 
-------------------------------------------------------
-- activation avec parameter marquer
alter service class sysdefaultsubclass under sysdefaultuserclass collect activity data on all database partitions with details and values; 
-- desactivation
alter service class sysdefaultsubclass under sysdefaultuserclass collect activity data none; 

DROP TABLESPACE DBA;
CREATE LARGE TABLESPACE DBA PAGESIZE 32K
MAXSIZE 1 G
BUFFERPOOL BP_32K
;	

CREATE SCHEMA DBA;	

-- nom de tables par défaut
DROP EVENT MONITOR change_history;
set current schema DBA;
CREATE EVENT MONITOR change_history
FOR CHANGE HISTORY WHERE EVENT IN (ALL)
WRITE TO TABLE 
;

-- nom de tables par défaut avec clause WHERE EVENT
DROP EVENT MONITOR change_history;
set current schema DBA;
CREATE EVENT MONITOR change_history
FOR CHANGE HISTORY WHERE EVENT IN 
(DBCFG, DBMCFG, DBCFGVALUES,
 DBMCFGVALUES,REGVAR,REGVARVALUES, DDLDATA, LOAD)
WRITE TO TABLE 
;

-- nom de tables définis avec tablespace et schéma
DROP EVENT MONITOR change_history;
CREATE EVENT MONITOR change_history
FOR CHANGE HISTORY WHERE EVENT IN 
(DBCFG, DBMCFG, DBCFGVALUES, DBMCFGVALUES,
 REGVAR,REGVARVALUES, 
 DDLDATA
)
WRITE TO TABLE -- choix de table pour chaque logical data group 
 CHANGESUMMARY(table DBA.CHANGESUMMARY_change_history in DBA pctdeactivate 75)
,REGVAR(table DBA.REGVAR_change_history in DBA pctdeactivate 75)
,DBDBMCFG(table DBA.DBDBMCFG_change_history in DBA pctdeactivate 75)
,DDLSTMTEXEC(table DBA.DDLSTMTEXEC_change_history in DBA pctdeactivate 75) 
;

select TABSCHEMA, TABNAME, TBSPACE  
from syscat.tables 
where 1=1 
--AND TABNAME like '%CHANGE_HISTORY%'
--AND TBSPACE = 'DBA'
 and create_time > current timestamp -1 hour
order by TABSCHEMA, TABNAME
;
-- TABSCHEMA TABNAME                      TBSPACE
-- --------- ---------------------------- -------
-- DBA       CONTROL_CHANGE_HISTORY       DBA
-- DBA       CHANGESUMMARY_CHANGE_HISTORY DBA
-- DBA       EVMONSTART_CHANGE_HISTORY    DBA
-- DBA       TXNCOMPLETION_CHANGE_HISTORY DBA
-- DBA       DDLSTMTEXEC_CHANGE_HISTORY   DBA
-- DBA       DBDBMCFG_CHANGE_HISTORY      DBA
-- DBA       REGVAR_CHANGE_HISTORY        DBA
-- DBA       UTILSTART_CHANGE_HISTORY     DBA
-- DBA       UTILSTOP_CHANGE_HISTORY      DBA
-- DBA       UTILPHASE_CHANGE_HISTORY     DBA
-- DBA       UTILLOCATION_CHANGE_HISTORY  DBA

-- a chaque reouverture du moniteur écriture paramètres courants dans tables (avec REGVAR_OLD_VALUE blanc)
set event monitor change_history state 1;
set event monitor change_history state 0;

-- test changements ---------
-- DDL
drop table DBA.TEST01;
create table DBA.TEST01 (c1 char(1)) in DBA;
insert into DBA.TEST01 values ('A');
create index DBA.TEST01_IX01 on DBA.TEST01 (c1 asc);

-- registre => marche pas?
-- db2set DB2_CAPTURE_LOCKTIMEOUT=OFF immediate
-- db2set DB2_CAPTURE_LOCKTIMEOUT=ON immediate
-- db2set DB2_NEW_CORR_SQ_FF=ON immediate
-- db2set DB2_NEW_CORR_SQ_FF=

-- dbm cfg => marche pas ?
-- db2 update dbm cfg using DFT_MON_BUFPOOL OFF
-- db2 update dbm cfg using DFT_MON_BUFPOOL ON
-- db2 update dbm cfg using DIAGSIZE 9 immediate

-- db cfg
-- db2 update db cfg using NUM_IOCLEANERS automatic immediate
-- db2 update db cfg using NUM_IOCLEANERS 10 immediate

-- utilities => marche pas?
CALL SYSPROC.ADMIN_CMD ('RUNSTATS ON TABLE DBA.TEST01 WITH DISTRIBUTION AND DETAILED INDEXES ALL');
CALL SYSPROC.ADMIN_CMD ('REORG TABLE DBA.TEST01');

select *  from DBA.CONTROL_CHANGE_HISTORY    
ORDER BY MESSAGE_TIME DESC;

select *  from DBA.CHANGESUMMARY_CHANGE_HISTORY  --Summary of all events captured by the change history event monitor
order by EVENT_TIMESTAMP DESC;

select *  from DBA.EVMONSTART_CHANGE_HISTORY    
order by EVENT_TIMESTAMP DESC;

select *  from DBA.TXNCOMPLETION_CHANGE_HISTORY -- Occurrence of a commit, rollback, or rollback to savepoint
order by EVENT_TIMESTAMP DESC;

select *  from DBA.DDLSTMTEXEC_CHANGE_HISTORY -- DDL (beaucoup d'activité si l'application crée des tables session)
order by EVENT_TIMESTAMP DESC;

select *  from DBA.DBDBMCFG_CHANGE_HISTORY   -- marche bien niveau DB CFG mais pas DBM?
WHERE 1=1 
--AND CFG_VALUE <> CFG_OLD_VALUE
AND EVENT_TYPE not like '%VALUES'
--AND EVENT_TYPE like 'DBM%' 
--AND CFG_NAME = 'LOCKLIST'
order by EVENT_TIMESTAMP DESC;

select *  from DBA.REGVAR_CHANGE_HISTORY  -- REGVAR  Only immediate updates (registry variable changes that use the -immediate flag on the db2set command) generate events.   
-- marche pas si MAJ?
WHERE 1=1 
--AND EVENT_TYPE not like '%VALUES'
order by EVENT_TIMESTAMP DESC;

select *  from DBA.UTILSTART_CHANGE_HISTORY     ;
select *  from DBA.UTILSTOP_CHANGE_HISTORY      ;
select *  from DBA.UTILPHASE_CHANGE_HISTORY     ;
select *  from DBA.UTILLOCATION_CHANGE_HISTORY;

-- supression
set event monitor change_history state 0;
drop EVENT MONITOR change_history;

select 'DROP TABLE ' concat trim(TABSCHEMA) concat '.' concat trim(TABNAME) concat ';'  
from syscat.tables 
where 1=1 
AND TABSCHEMA = 'DBA'
--AND TBSPACE = 'DBA' 
--AND TABNAME = 'DBDBMCFG'
--AND TABNAME like '%CHANGE_HISTORY%'
--and create_time > current timestamp -1 hour
order by TABSCHEMA, TABNAME
;

-------------------------------------------------------
-- #210 statement event monitor 
-- permet de tracer les ordres SQL, par qui, code retour
-- <> avec activities event monitor ?
-------------------------------------------------------
-- nom de tables définis avec tablespace et schéma
DROP EVENT MONITOR statements;
CREATE EVENT MONITOR statements
FOR statements 
WRITE TO TABLE -- choix de table pour chaque logical data group 
 control(table DBA.control_statements in DBA pctdeactivate 75)
,connheader(table DBA.connheader_statements in DBA pctdeactivate 75)
,stmt(table DBA.stmt_statements in DBA pctdeactivate 75)
--,subsection(table DBA.subsection_statements in DBA pctdeactivate 75) -- This logical data group is only generated in partitioned database environments.
;

set event monitor statements state 1;

set event monitor statements state 0;
DROP TABLE DBA.CONNHEADER_STATEMENTS;
DROP TABLE DBA.CONTROL_STATEMENTS;
DROP TABLE DBA.STMT_STATEMENTS;

select * 
from DBA.control_statements
WHERE 1=1
;

select * from DBA.connheader_statements 
;

select * from DBA.stmt_statements
WHERE 1=1
and STMT_TEXT <> ' '
and SQLCODE < 0
order by START_TIME DESC  
;
 
-------------------------------------------------------
-- #220 activities event monitor 
-- Using an Event Monitor to Capture Statements with Values for Parameter Markers
-- http://db2commerce.com/2013/12/03/using-an-event-monitor-to-capture-statements-with-values-for-parameter-markers/
-- tables
-- ACTIVITY
-- ACTIVITYMETRICS
-- ACTIVITYSTMT
-- ACTIVITYVALS
-- CONTROL
-------------------------------------------------------
---- 01 création
-- activation avec parameter marquer
alter service class sysdefaultsubclass under sysdefaultuserclass collect activity data on all database partitions with details and values; 

-- nom de tables définis avec tablespace et schéma
CREATE EVENT MONITOR activities
FOR activities 
WRITE TO TABLE -- choix de table pour chaque logical data group 
 control(table DBA.control_activities in DBA pctdeactivate 75)
,ACTIVITY(table DBA.ACTIVITY_activities in DBA pctdeactivate 75)
,ACTIVITYMETRICS(table DBA.ACTIVITYMETRICS_activities in DBA pctdeactivate 75)
,ACTIVITYSTMT(table DBA.ACTIVITYSTMT_activities in DBA pctdeactivate 75)
,ACTIVITYVALS(table DBA.ACTIVITYVALS_activities in DBA pctdeactivate 75)
;

set event monitor activities state 1;

---- 02 jeu test

set event monitor activities state 0;
---- 03 restitution

Select * 
from DBA.control_activities
where 1=1
;

Select * 
from DBA.ACTIVITY_activities
where 1=1
and SESSION_AUTH_ID = 'NETDB19'
;

--- => rien ?
Select * 
from DBA.ACTIVITYMETRICS_activities
where 1=1
;

Select * 
from DBA.ACTIVITYSTMT_activities
where 1=1
;

Select * 
from DBA.ACTIVITYVALS_activities av
where 1=1
order BY av.uow_id 
;

-- jointure ordre sql ACTIVITYSTMT et valeurs variables ACTIVITYVALS mise dans une col via listagg()
with vars as (
	select 	substr(av.APPL_ID,1,35) appl_id
		, av.uow_id
		, av.activity_id
		, as.EXECUTABLE_ID
		, listagg(substr(av.stmt_value_data,1,15),', ') vals 
	from DBA.ACTIVITYSTMT_activities as as 
		left outer join DBA.ACTIVITYVALS_activities av 
		on as.appl_id=av.appl_id 
			and as.uow_id=av.uow_id 
			and as.activity_id=av.activity_id 
	where 1=1 
	--and as.UOW_ID=27 
	group by 	av.appl_id
			, av.uow_id
			, av.ACTIVITY_ID
			, as.executable_id 
	order by 	5, 
			av.appl_id, 
			av.uow_id, 
			av.ACTIVITY_ID, 
			as.executable_id 
)
select 
as1.STMT_FIRST_USE_TIME, 
substr(as1.stmt_text,1,2000) as stmt_text, 
vars.vals
from DBA.ACTIVITYSTMT_activities as as1 
join vars on as1.uow_id=vars.uow_id and as1.appl_id=vars.appl_id and as1.activity_id=vars.activity_id
fetch first 5 rows only with ur;

---- 04 suppression
-- desactivation
alter service class sysdefaultsubclass under sysdefaultuserclass collect activity data none; 
set event monitor activities state 0;
DROP EVENT MONITOR activities;
drop table DBA.control_activities;
drop table DBA.ACTIVITY_activities;
drop table DBA.ACTIVITYMETRICS_activities;
drop table DBA.ACTIVITYSTMT_activities;
drop table DBA.ACTIVITYVALS_activities;

