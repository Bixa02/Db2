
-----------------------------------------------------
-- création tablespace système 8k et BP nécessaire pour PD_GET_DIAG_HIST  SQLCODE=-1585
-----------------------------------------------------
--create bufferpool BP8K PAGESIZE 8K; 
--CREATE SYSTEM TEMPORARY TABLESPACE "S08K01" 
--PAGESIZE 8K MANAGED BY SYSTEM
----         USING ('/db2/db2sms1/BPRCIA/db2inst1/NODE0000/SQL00001/S08K01')
--         USING ('/instance_db2udb/urmtnna1/UY01TX01/C001/TEMP/S08K01')
--         PREFETCHSIZE AUTOMATIC
--         BUFFERPOOL BP8K
--     ;
--
--CREATE SYSTEM TEMPORARY TABLESPACE "S08K01" 
--PAGESIZE 8K MANAGED BY AUTOMATIC STORAGE
--BUFFERPOOL BP8K;


-----------------------------------------------------
-- §110_40_00 PD_GET_DIAG_HIST (>= 9.7) log records, event records and notification records
-- The PD_GET_DIAG_HIST table function returns log records, 
-- event records and notification records from a given facility.
-- PD_GET_DIAG_HIST--(--facility--,--rectype--,--impact--,--start_time--,--end_time--)
-----------------------------------------------------
-- facility
-- 	An optional input argument of type VARCHAR(20) that specifies the facility from which records are to be returned. A facility is a logical grouping that records relate to. The possible values are:
-- 		ALL: Returns records from all facilities
-- 		MAIN: Returns records from the DB2® general diagnostic logs. This currently means the db2diag log files, the admin notification log, and the rotating event logs.
-- 		OPTSTATS: Return records related to optimizer statistics
-- 	If this parameter is null or an empty string (''), 'ALL' is the default.
-- rectype
-- 	An optional input argument of type VARCHAR(30) that specifies which record type to return. A combination of types separated by '+' are supported, for example: 'D + EI'. The possible values are:
-- 		'ALL': Return all record types.
-- 		'D': Return all diagnostic records.
-- 		'E': Return all event records.
-- 		'DI': Internal diagnostic records. These are non-translated diagnostic record that are used by IBM support in a diagnostic situation.
-- 		'DX': External diagnostic records. These are translated diagnostic that are of use to the user. These records are the notification records.
-- 		'EI': Internal event record. These are event record that are used by IBM support in a diagnostic situation.
-- 		'EX': External event record. These are diagnostic record that are of use to the user.
-- 		If this parameter is null or an empty string (''), all records are returned.
-- impact
-- 	An optional input argument of type VARCHAR(18) that specifies the minimum customer impact level of the record returned. The possible values are:
-- 		'NONE'
-- 		'UNLIKELY'
-- 		'POTENTIAL'
-- 		'IMMEDIATE'
-- 		'CRITICAL'
-- 	If this parameter is null or an empty string (''), all records are returned.
-----------------------------------------------------
--AND DBNAME = 'UY01ISB1' -- base
--AND TIMESTAMP > current timestamp - 4 hours
--AND TIMESTAMP > '2014-01-15-00.00.00.000000' 
--AND TIMESTAMP > current_timestamp - 2 DAYS
--AND TIMESTAMP > current_timestamp - 2 HOURS
--AND TIMESTAMP between '2013-06-12-00.00.00.000000' and '2013-06-12-01.00.00.000000'
--AND LEVEL NOT IN ('I') -- 'C': Critical 'E': Error 'I': Informational 'S': Severe 'W': Warning
--AND LEVEL NOT IN ('W', 'I') -- 'C': Critical 'E': Error 'I': Informational 'S': Severe 'W': Warning
--AND (T.PROCESS_NAME = 'db2star2' OR T.PROCESS_NAME = 'db2stop2') -- historique arrêt instance
--AND FUNCTION = 'sqlubcka'  -- recherche backup
--AND COMPONENT = 'bsu security' -- erreur de connect autorisation
--AND COMPONENT = 'data management' -- ex reorg
--AND OBJTYPE IN 'DATABASE'
--AND EDUNAME = 'db2logmgr'  -- log manager
--AND MSGNUM = 6019 -- pb bufferpool
--AND MSG like 'ZRC=0x820F0004%' -- code ZRC
--AND FULLREC LIKE '%: ACTIVATED:%' -- evenements activation base implicite ': ACTIVATED: NO' + explicite ': ACTIVATED: YES'
--AND FULLREC LIKE '%: ACTIVATED: YES%' -- evenements activation explicite
--AND FULLREC LIKE '%: DEACTIVATED: YES%' -- evenements desactivation explicite 
--AND FULLREC LIKE '% table %' -- opération sur une table (reorg index (mais pas table)....)
-------------------------------------------

SELECT * 
  FROM TABLE (
  PD_GET_DIAG_HIST( 'ALL', 'ALL', '', NULL, NULL) ) AS T -- toutes infos, toutes dates
  -- PD_GET_DIAG_HIST( 'ALL', 'ALL', '', '2014-03-22-12.00.00.000000', NULL) ) AS T -- depuis une date
-- PD_GET_DIAG_HIST( 'ALL', 'ALL', '', current timestamp - 2 days , current timestamp - 1 hour) ) AS T -- dans une période 
--PD_GET_DIAG_HIST( 'MAIN', 'D', 'CRITICAL', current timestamp - 1000 day , NULL) ) AS T -- erreurs graves   
WHERE 1=1
AND TIMESTAMP > current_timestamp - 1 DAYS
--AND LEVEL NOT IN ('W', 'I') -- 'C': Critical 'E': Error 'I': Informational 'S': Severe 'W': Warning
AND COMPONENT = 'data management' -- ex reorg

ORDER BY TIMESTAMP --DESC
;

-----------------------------------------------------
-- §110_40 01 PD_GET_DIAG_HIST / toutes colonnes avec liste détaillée
-- tous messages
-----------------------------------------------------
-- FACILITY	VARCHAR(20)	A facility is a logical grouping which records relate to. The possible values are:
-- 	ALL: Returns records from all facilities
-- 	MAIN: Returns records from the DB2 general diagnostic logs. This currently means the db2diag log files, the admin notification log, and the rotating event logs.
-- 	OPTSTATS: Return records related to optimizer statistics
-- RECTYPE	VARCHAR(3)	The type of record. The possible values are:
-- 	'DI': Internal diagnostic record
-- 	'DX': External diagnostic record
-- 	'EI': Internal event record
-- 	'EX': External event record
-- TIMESTAMP	TIMESTAMP	The time that the message was created.
-- TIMEZONE	INTEGER	The time difference (in minutes) from the Universal Coordinated Time (UCT). For example, -300 is EST.
-- INSTANCENAME	VARCHAR(128)	The name of the instance where the message was created.
-- DBPARTITIONNUM	SMALLINT	The partition number where the message was created. For non-partitioned database, 0 is returned.
-- LEVEL	CHAR(1)	The severity level of the record. The possible values are:
-- 	'C': Critical
-- 	'E': Error
-- 	' I': Informational
-- 	'S': Severe
-- 	'W': Warning
-- IMPACT	VARCHAR(18)	Qualifies the impact of this message from a user's perspective. This clarifies the impact of the message on the business process DB2 is part of. The possible values are:
-- 	'CRITICAL'
-- 	'IMMEDIATE'
-- 	'NONE'
-- 	'POTENTIAL'
-- 	'UNLIKELY'
-- DBNAME	VARCHAR(128)	The name of the database being accessed while this message was created.
-- EDU_ID	BIGINT	edu_ID - Engine dispatchable unit ID monitor element
-- EDUNAME	VARCHAR(64)	The name of the engine Dispatched Unit that created this message.
-- PID	BIGINT	The operating system process identifier that created this message.
-- PROCESS_NAME	VARCHAR(255)	The operating system process name that created this message.
-- TID	BIGINT	The thread numeric identifier that created this message.
-- APPLNAME	VARCHAR(255)	The name of the client application that initiated the connection, if it is available.
-- APPL_ID	VARCHAR(64)	appl_id - Application ID monitor element
-- APPLHANDLE	VARCHAR(9)	A system-wide unique identifier for the application that initiated the connection when available. This is synonymous to agent ID. The identifier consists of the coordinating partition number and a 16-bit counter separated by a '-'. The format is as follows: 'nnn-xxxxx'
-- AUTH_ID	VARCHAR(30)	auth_id - Authorization ID monitor element
-- PRODUCT	VARCHAR(50)	The name of the product that created the message. For example 'DB2 Common'.
-- COMPONENT	VARCHAR(255)	The name of the component that created the message.
-- FUNCTION	VARCHAR(255)	The name of the function that generated the message.
-- PROBE	INTEGER	Probe point number used to identify where the message was generated in the function.
-- CALLEDPRODUCT	VARCHAR(50)	The name of the product at the source of the error. This is used when the source of an error is not where the message was created.
-- CALLEDCOMPONENT	VARCHAR(255)	The name of the component at the source of the error. This is used when the source of an error is not where the message was created.
-- CALLEDFUNCTION	VARCHAR(255)	The name of the function at the source of the error. This is used when the source of an error is not where the message was created.
-- OSERR	INTEGER	The operating system error number.
-- RETCODE	INTEGER	The product specific return code.
-- MSGNUM	INTEGER	The numeric message number for the associated message, if it is available. For example, this is the numeric portion of ADM7513W.
-- MSGTYPE	CHAR(3)	The type related to the message identifier, if it is available. For example, ADM is used for administration notification log messages.
-- MSG	CLOB(16KB)	The short description text for this record. This is the translated message text corresponding to the MSGNUM, and MSGTYPE for translated messages. For non-translated messages, this is the short description. For example : 'Bringing down all db2fmp processes as part of db2stop'.
-- OBJTYPE	VARCHAR(64)	The type of object the event applies to, if it is available. The possible values are:
-- 	'APM'
-- 	'CATALOG CACHE ENTRY'
-- 	'CFG'
-- 	'CLI'
-- 	'CLP'
-- 	'CONTAINER'
-- 	'COUNTER'
-- 	'DAS'
-- 	'DB2AGENT'
-- 	'DB PART MAP ID'
-- 	'DB PART NUM'
-- 	'DBA'
-- 	'DBM'
-- 	'DMS'
-- 	'DPS'
-- 	'EDU'
-- 	'EVALUATION'
-- 	'EXTENDER'
-- 	'FCM'
-- 	'HISTOGRAM TEMPLATE'
-- 	'INDEX STATS'
-- 	'INITIAL SAMPLING'
-- 	'REDIST DB PART GROUP'
-- 	'REDIST TABLE'
-- 	'RDS'
-- 	'SAMPLING TEST'
-- 	'SERVICE CLASS'
-- 	'STATS'
-- 	'STATS DAEMON'
-- 	'TABLE'
-- 	'TABLE STATS'
-- 	'TABLE AND INDEX STATS'
-- 	'THRESHOLD'
-- 	'UDF'
-- 	'WORK ACTION SET'
-- 	'WORK CLASS SET'
-- 	'WORKLOAD'
-- OBJNAME	VARCHAR(255)	The name of the object the event relates to, if it is available.
-- OBJNAME_QUALIFIER	VARCHAR(255)	Additional information about the object, if it is available.
-- EVENTTYPE	VARCHAR(24)	The event type is the action or verb associated with this event. The possible values are:
-- 	'ACCEPT'
-- 	'ACCESS'
-- 	'ADD'
-- 	'ALTER'
-- 	'ASSOCIATE'
-- 	'AVAILABLE'
-- 	'BRINGDOWN'
-- 	'CHANGE'
-- 	'CHANGECFG'
-- 	'CLOSE'
-- 	'COLLECT'
-- 	'CONNECT'
-- 	'CREATE'
-- 	'DEPENDENCY'
-- 	'DESTROY'
-- 	'DISASSOCIATE'
-- 	'DISCONNECT'
-- 	'DISPATCH'
-- 	'DROP'
-- 	'FINI'
-- 	'FREE'
-- 	'GET'
-- 	'INIT'
-- 	'INTERRUPT'
-- 	'OPEN','READ'
-- 	'RECV'
-- 	'REPLY'
-- 	'REPORT'
-- 	'REQUEST'
-- 	'RESET'
-- 	'SEND'
-- 	'START'
-- 	'STARTUP'
-- 	'STOP'
-- 	'SWITCH'
-- 	'TERMINATE'
-- 	'TRANSFER'
-- 	'WAIT'
-- 	'WORK'
-- 	'WRITE'
-- EVENTDESC	VARCHAR(256)	A short representation of the key fields for this event.
-- FIRST_EVENTQUALIFIERTYPE	VARCHAR(64)	The type of the first event qualifier. Event qualifiers are used to describe what was affected by the event. The possible values are:
-- 	'AT'
-- 	'BY'
-- 	'CONTEXT'
-- 	'DUE TO'
-- 	'FOR'
-- 	'FROM'
-- 	'ON'
-- 	'TO'
-- 	If facility is OPTSTATS, the only value is 'AT'.
-- FIRST_EVENTQUALIFIER	CLOB(16K)	The first qualifier for the event. If facility is OPTSTATS, this will be a timestamp indicating when the statistics collection occurred.
-- SECOND_EVENTQUALIFIERTYPE	VARCHAR(64)	The type of the second event qualifier. If facility is OPTSTATS, the value is 'BY'.
-- SECOND_EVENTQUALIFIER	CLOB(16K)	The second qualifier for the event. If facility is OPTSTATS, the possible values are:
-- 	Asynchronous
-- 	FABRICATE
-- 	FABRICATE PARTIAL
-- 	SYNCHRONOUS
-- 	SYNCHRONOUS SAMPLED
-- 	USER
-- THIRD_EVENTQUALIFIERTYPE	VARCHAR(64)	The type of the third event qualifier. If facility is OPTSTATS, the value is 'DUE TO'.
-- THIRD_EVENTQUALIFIER	CLOB(16K)	The third qualifier for the event. If facility is OPTSTATS, the possible values are:
-- 	Conflict
-- 	Error
-- 	Object unavailable
-- 	RUNSTATS error
-- 	Timeout
-- EVENTSTATE	VARCHAR(255)	State of the object or action as a result of the event. This can also contain a percentage indicating the progression of the event.
-- EVENTATTRIBUTE	VARCHAR(255)	The event attributes. This is a list of attributes associated with the event. when more than one attribute is used, the list is separated by '+' characters. For example 'CACHED + LOGICAL + AUTO'. The possible values are:
-- 	'ASYNC'
-- 	'AUTO'
-- 	'CACHED'
-- 	'DIRECT'
-- 	'EXTERNAL'
-- 	'INDIRECT'
-- 	'INTERNAL'
-- 	'LOGICAL'
-- 	'PERMANENT'
-- 	'PHYSICAL'
-- 	'SYNC'
-- 	'TEMPORARY'
-- EVENTSTACK	CLOB(16K)	The logical event stack at the point the record was logged when applicable.
-- CALLSTACK	CLOB(16K)	The operating system stack dump for the thread that generated this record when applicable.
-- DUMPFILE	CLOB(5000)	The name of the secondary dump file associated with the log record when applicable. This is a fully qualified path to a file or directory where additional information related to the message can be retrieved.
-- FULLREC	CLOB(16K)	Formatted text version of the entire record. This section also contains additional DATA fields.
-----------------------------------------------------
SELECT
 FACILITY	
,RECTYPE	
,TIMESTAMP
,TIMEZONE
,INSTANCENAME
,DBPARTITIONNUM
,LEVEL	
,IMPACT
,DBNAME
,EDU_ID
,EDUNAME
,PID	
,PROCESS_NAME
,TID	
,APPLNAME
,APPL_ID
,APPLHANDLE
,AUTH_ID
,PRODUCT
,COMPONENT
,FUNCTION
,PROBE	
,CALLEDPRODUCT
,CALLEDCOMPONENT
,CALLEDFUNCTION	
,OSERR	
,RETCODE	
,MSGNUM	
,MSGTYPE	
,MSG	
,OBJTYPE
,OBJNAME
,OBJNAME_QUALIFIER	
,EVENTTYPE	
,EVENTDESC	
,FIRST_EVENTQUALIFIERTYPE	
,FIRST_EVENTQUALIFIER	
,SECOND_EVENTQUALIFIERTYPE
,SECOND_EVENTQUALIFIER	
,THIRD_EVENTQUALIFIERTYPE
,THIRD_EVENTQUALIFIER
,EVENTSTATE	
,EVENTATTRIBUTE	
,EVENTSTACK
,CALLSTACK
,DUMPFILE
,FULLREC
  FROM TABLE (
  PD_GET_DIAG_HIST( 'ALL', 'ALL', '', NULL, NULL) ) AS T 
WHERE 1=1
--AND (T.PROCESS_NAME = 'db2star2' OR T.PROCESS_NAME = 'db2stop2')
--AND DBNAME = 'BPRC'
--AND COMPONENT = 'bsu security' -- erreur de connect autorisation
--AND LEVEL NOT IN ('W', 'I') -- 'C': Critical 'E': Error 'I': Informational 'S': Severe 'W': Warning
--and TIMESTAMP between '2014-01-28-00.00.00.000000' and '2014-01-29-01.00.00.000000'
and TIMESTAMP > current_timestamp - 24 hours
ORDER BY TIMESTAMP 
;

-----------------------------------------------------
-- §110_40_02 PD_GET_DIAG_HIST plus vieilles info
-- -----------------------------------------------------
SELECT min(TIMESTAMP)
  FROM TABLE (
PD_GET_DIAG_HIST
--( 'ALL', 'ALL', '', NULL, NULL) ) AS T -- toutes infos, toutes dates
('optstats', 'EX', 'NONE', NULL, NULL) ) AS T -- stat : issu de fichier db2optstats.nn.log  
;

-----------------------------------------------------
-- §110_40_05 PD_GET_DIAG_HIST / historique arrêt instance
-----------------------------------------------------
SELECT
--T.* 
T.TIMESTAMP, T.FUNCTION 
  FROM TABLE (PD_GET_DIAG_HIST( 'MAIN', 'E', '', NULL, NULL) ) AS T 
WHERE
 (T.PROCESS_NAME = 'db2star2' AND T.FUNCTION = 'DB2StartMain')
 OR 
 (T.PROCESS_NAME = 'db2stop2' AND T.FUNCTION = 'DB2StopMain')
ORDER BY TIMESTAMP DESC
;

-----------------------------------------------------
-- §110_40_06 PD_GET_DIAG_HIST / recherche si base activée explicitement
-----------------------------------------------------
SELECT 
--*
T.DBNAME, T.TIMESTAMP, T.FULLREC 
FROM TABLE (PD_GET_DIAG_HIST( 'MAIN', 'E', '', NULL, NULL) ) AS T 
WHERE 1=1
--AND DBNAME = 'DWH'
--AND FULLREC LIKE '%: ACTIVATED:%' -- evenements activation base implicite ': ACTIVATED: NO' + explicite ': ACTIVATED: YES'
AND FULLREC LIKE '%: ACTIVATED: YES%' -- evenements activation explicite
--and TIMESTAMP > current_timestamp - 2 day
ORDER BY TIMESTAMP DESC
;

-----------------------------------------------------
-- §110_40_07A PD_GET_DIAG_HIST / fréquence activation implicite bases par heure
-----------------------------------------------------
WITH CTE1 (DBNAME, TIMESTAMP) AS
(
SELECT
 DBNAME
,TIMESTAMP 
FROM TABLE (PD_GET_DIAG_HIST( 'MAIN', 'E', '', NULL, NULL) ) AS T 
WHERE 1=1
AND FULLREC LIKE '%: ACTIVATED: NO%'
--AND SUBSTR(TIMESTAMP,1,10) > SUBSTR(current TIMESTAMP - 10 day ,1,10) -- n jour entiers
--AND SUBSTR(TIMESTAMP,1,10) < SUBSTR(current TIMESTAMP ,1,10) -- sauf jour courant
)
SELECT
 DBNAME 
,DAYOFWEEK_ISO(TIMESTAMP) AS DAYOFWEEK_ISO
,SUBSTR(TIMESTAMP,1,10) AS DAY
,SUBSTR(TIMESTAMP,12,2) AS HOUR
,count(*) AS ACTIVATION_PER_HOUR
FROM CTE1
GROUP BY
 DBNAME
,DAYOFWEEK_ISO(TIMESTAMP)
,SUBSTR(TIMESTAMP,1,10) 
,SUBSTR(TIMESTAMP,12,2) 
ORDER BY
 DBNAME 
,SUBSTR(TIMESTAMP,1,10) 
,SUBSTR(TIMESTAMP,12,2) 
;

-----------------------------------------------------
-- §110_40_07B PD_GET_DIAG_HIST / fréquence activation implicite bases par jour
-----------------------------------------------------
WITH CTE1 (DBNAME, TIMESTAMP) AS
(
SELECT
 DBNAME
,TIMESTAMP 
FROM TABLE (PD_GET_DIAG_HIST( 'MAIN', 'E', '', NULL, NULL) ) AS T 
WHERE 1=1
AND FULLREC LIKE '%: ACTIVATED: NO%'
AND SUBSTR(TIMESTAMP,1,10) > SUBSTR(current TIMESTAMP - 8 day ,1,10) -- n jour entiers
AND SUBSTR(TIMESTAMP,1,10) < SUBSTR(current TIMESTAMP ,1,10) -- sauf jour courant
)
SELECT
 DBNAME 
,DAYOFWEEK_ISO(TIMESTAMP) AS DAYOFWEEK_ISO
,SUBSTR(TIMESTAMP,1,10) AS DAY
,count(*) AS ACTIVATION_PER_DAY
FROM CTE1
GROUP BY
 DBNAME
,DAYOFWEEK_ISO(TIMESTAMP)
,SUBSTR(TIMESTAMP,1,10) 
ORDER BY
 DBNAME 
,SUBSTR(TIMESTAMP,1,10) 
;


-----------------------------------------------------
-- §110_40_08 PD_GET_DIAG_HIST / fréquence code ZRC
-----------------------------------------------------
WITH CTE1 (TIMESTAMP, DBNAME) AS
(
SELECT
 DBNAME
,TIMESTAMP 
FROM TABLE (PD_GET_DIAG_HIST( 'MAIN', 'ALL', '', NULL, NULL) ) AS T 
WHERE 1=1
AND MSG like 'ZRC=0x820F0004%' -- code ZRC
)
SELECT
 DBNAME 
,DAYOFWEEK_ISO(TIMESTAMP) AS DAYOFWEEK_ISO
,SUBSTR(TIMESTAMP,1,10) AS DAY
,SUBSTR(TIMESTAMP,12,2) AS HOUR
,count(*) AS PER_HOUR
FROM CTE1
GROUP BY
 DBNAME
,DAYOFWEEK_ISO(TIMESTAMP)
,SUBSTR(TIMESTAMP,1,10) 
,SUBSTR(TIMESTAMP,12,2) 
ORDER BY 
 SUBSTR(TIMESTAMP,1,10) 
,SUBSTR(TIMESTAMP,12,2) 
;


--AND MSG like 'ZRC=0x820F0004%' -- code ZRC


-----------------------------------------------------
-- §110_40_09 PD_GET_DIAG_HIST / recherche dernier redémarrage instance ou activation de base => application des métriques MON_*
-----------------------------------------------------
SELECT FACILITY, RECTYPE, TIMESTAMP, IMPACT, SUBSTR(MSG,1, 50) AS MSG 
  FROM TABLE (PD_GET_DIAG_HIST( 'MAIN', 'E', '', NULL, NULL) ) AS T 
WHERE 1=1
AND (T.PROCESS_NAME = 'db2star2' 
     OR FULLREC LIKE '%: ACTIVATED:%' ) -- recherche si base activée 
ORDER BY TIMESTAMP DESC
FETCH FIRST 10 ROWS ONLY;

-----------------------------------------------------
-- §110_40_11 PD_GET_DIAG_HIST / historique runstat toutes colonnes
-----------------------------------------------------
SELECT * 
from table(sysproc.pd_get_diag_hist
       ('optstats', 'EX', 'NONE', NULL, NULL) ) AS T 
WHERE 1=1
AND T.TIMESTAMP > current_timestamp - 2 DAYS
ORDER BY T.TIMESTAMP DESC
; 


-----------------------------------------------------
-- §110_40_16 PD_GET_DIAG_HIST / historique runstat par table / durée des stat avec cardinalité table
-- CTE PD_GET_DIAG_HIST début * PD_GET_DIAG_HIST fin  jointure sur APPL_ID * SYSYCAT.TABLE
-- ne marche que pour la base courante 
-- v 2017-09-29
-----------------------------------------------------
WITH 
D --- début de runstat
(
 DBNAME
,OBJNAME_QUALIFIER	
,OBJNAME
,TIMESTAMP 
,APPL_ID 
,LIG
) AS 
(
SELECT
 DBNAME
,OBJNAME_QUALIFIER	
,OBJNAME
,TIMESTAMP 
,APPL_ID 
,ROW_NUMBER() OVER ()  -- on numerote les début et fin pour jointure si plusieurs runstats sur même table
from table(sysproc.pd_get_diag_hist
       ('optstats', 'EX', 'NONE', NULL, NULL) )  
WHERE 1=1
AND EVENTTYPE = 'COLLECT'
AND PROBE = 10 -- start
AND TIMESTAMP > current_timestamp - 100 DAYS
)
,
F --- fin de runstat
(
 DBNAME
,OBJNAME_QUALIFIER	
,OBJNAME
,TIMESTAMP 
,APPL_ID 
,LIG
) AS 
(
SELECT
 DBNAME
,OBJNAME_QUALIFIER	
,OBJNAME
,TIMESTAMP 
,APPL_ID 
,ROW_NUMBER() OVER ()  -- on numerote les début et fin pour jointure si plusieurs runstats sur même table
from table(sysproc.pd_get_diag_hist
       ('optstats', 'EX', 'NONE', NULL, NULL) )  
WHERE 1=1
AND EVENTTYPE = 'COLLECT'
AND PROBE = 220 -- fin
AND TIMESTAMP > current_timestamp - 100 DAYS
)
--------- jointure D * F 
SELECT 
 D.DBNAME
,D.OBJNAME_QUALIFIER	
,D.OBJNAME
,T.CARD
,TIMESTAMPDIFF(2, CAST(F.TIMESTAMP - D.TIMESTAMP AS CHAR(22)))  AS DUREE_sec
,D.TIMESTAMP AS DEB
,F.TIMESTAMP AS FIN 
FROM D
LEFT OUTER JOIN F ON (
        D.APPL_ID = F.APPL_ID
    AND D.LIG = F.LIG     
    AND D.DBNAME = F.DBNAME
    AND D.OBJNAME_QUALIFIER = F.OBJNAME_QUALIFIER
    AND D.OBJNAME = F.OBJNAME
)
INNER JOIN SYSCAT.TABLES T ON (
        D.OBJNAME_QUALIFIER = T.TABSCHEMA	
    AND D.OBJNAME = T.TABNAME
) 
WHERE 1=1
AND D.OBJNAME_QUALIFIER NOT IN ('SYSIBM', 'SYSTOOLS')
AND D.DBNAME = 'SIEBEL'
--AND D.OBJNAME_QUALIFIER	= 'UPRCIA'
--AND D.OBJNAME = 'IPRT_PJ_IRCA'
ORDER BY 
 D.DBNAME
,D.OBJNAME_QUALIFIER	
,D.OBJNAME
,D.TIMESTAMP DESC
;

-----------------------------------------------------
-- §110_40_17 PD_GET_DIAG_HIST durée totale des runstats par jour 
-- v 2017-09-29
-----------------------------------------------------
WITH 
D --- début de runstat
(
 DBNAME
,OBJNAME_QUALIFIER	
,OBJNAME
,TIMESTAMP 
,APPL_ID 
,LIG
) AS 
(
SELECT
 DBNAME
,OBJNAME_QUALIFIER	
,OBJNAME
,TIMESTAMP 
,APPL_ID 
,ROW_NUMBER() OVER ()  -- on numerote les début et fin pour jointure si plusieurs runstats sur même table
from table(sysproc.pd_get_diag_hist
       ('optstats', 'EX', 'NONE', NULL, NULL) )  
WHERE 1=1
AND EVENTTYPE = 'COLLECT'
AND PROBE = 10 -- start
AND TIMESTAMP > current_timestamp - 100 DAYS
)
,
F --- fin de runstat
(
 DBNAME
,OBJNAME_QUALIFIER	
,OBJNAME
,TIMESTAMP 
,APPL_ID 
,LIG
) AS 
(
SELECT
 DBNAME
,OBJNAME_QUALIFIER	
,OBJNAME
,TIMESTAMP 
,APPL_ID 
,ROW_NUMBER() OVER ()
from table(sysproc.pd_get_diag_hist
       ('optstats', 'EX', 'NONE', NULL, NULL) )  
WHERE 1=1
AND EVENTTYPE = 'COLLECT'
AND PROBE = 220 -- fin
AND TIMESTAMP > current_timestamp - 100 DAYS
)
--------- jointure D * F 
SELECT 
 substr(D.TIMESTAMP,1,10) AS DAY
,DAYOFWEEK_ISO(D.TIMESTAMP) AS DAYOFWEEK
,sum(TIMESTAMPDIFF(2, CAST(F.TIMESTAMP - D.TIMESTAMP AS CHAR(22))))  AS "DUREE_sec"

FROM D
LEFT OUTER JOIN F ON (
        D.APPL_ID = F.APPL_ID
    AND D.LIG = F.LIG    
    AND D.DBNAME = F.DBNAME
    AND D.OBJNAME_QUALIFIER = F.OBJNAME_QUALIFIER
    AND D.OBJNAME = F.OBJNAME
)
INNER JOIN SYSCAT.TABLES T ON (
        D.OBJNAME_QUALIFIER = T.TABSCHEMA	
    AND D.OBJNAME = T.TABNAME
) 
WHERE 1=1
AND D.OBJNAME_QUALIFIER NOT IN ('SYSIBM', 'SYSTOOLS')
AND D.DBNAME = 'SIEBEL'
AND D.OBJNAME_QUALIFIER	=  'SIEBEL'
--AND D.OBJNAME = 'IPRT_PJ_IRCA'
--AND D.OBJNAME = 'WKF_STATUT_PRESTA'
--and substr(D.TIMESTAMP,1,10) = '2017-08-30'
GROUP BY substr(D.TIMESTAMP,1,10), DAYOFWEEK_ISO(D.TIMESTAMP)
ORDER BY 1 
;


-----------------------------------------------------
-- §110_40_20 PD_GET_DIAG_HIST / erreur de connect autorisation
-- ex erreur de logon 
---2013-06-14-16.30.25.414762+120 I1361730A437       LEVEL: Warning  PID     : 15794416             TID  : 8520        PROC : db2sysc  INSTANCE: ummrku01             NODE : 000         DB   : UU01RKU0  APPHDL  : 0-589  EDUID   : 8520                 EDUNAME: db2agent (UU01RKU0)  FUNCTION: DB2 UDB, bsu security, sqlexLogPluginMessage, probe:20  DATA #1 : String with size, 63 bytes  Password validation for user klkl failed with rc = -2146500502  
-----------------------------------------------------
SELECT * 
  FROM TABLE (
  PD_GET_DIAG_HIST( 'ALL', 'ALL', '', NULL, NULL) ) AS T 
WHERE 1=1
AND ( COMPONENT = 'bsu security' -- erreur de connect autorisation
OR FULLREC LIKE '%uskru01a%') 
--AND DBNAME = 'UU01RKU0'
--and TIMESTAMP between '2013-06-12-00.00.00.000000' and '2013-06-12-01.00.00.000000'
--and TIMESTAMP > current_timestamp - 2 day
ORDER BY TIMESTAMP DESC
;

-----------------------------------------------------
-- §110_40_21 PD_GET_DIAG_HIST / recherche archive log
-----------------------------------------------------
SELECT T.* 
  FROM TABLE (
  PD_GET_DIAG_HIST( 'ALL', 'ALL', '', NULL, NULL) ) AS T 
WHERE 1=1
AND FULLREC LIKE '%PR1SEOB%' -- DBNAME pas renseigné ici
--AND FULLREC LIKE '%S0001353.LOG%' -- fichier de log
AND EDUNAME = 'db2logmgr'  -- log manager
--and TIMESTAMP between '2013-06-12-00.00.00.000000' and '2013-06-12-01.00.00.000000'
and TIMESTAMP > current_timestamp - 2 day
ORDER BY TIMESTAMP DESC
;

-----------------------------------------------------
-- requête pour script de contrôle NAGIOS
-----------------------------------------------------
SELECT
TIMESTAMP
,DBNAME
,PROCESS_NAME
,COMPONENT
,FUNCTION
,PROBE	
,MSGNUM	
,MSGTYPE	
,MSG	
,FULLREC
  FROM TABLE (
  --PD_GET_DIAG_HIST( 'MAIN', 'D', 'CRITICAL', current timestamp - 1 day , NULL) ) AS T -- erreurs graves
PD_GET_DIAG_HIST( 'MAIN', 'D', 'CRITICAL', current timestamp - 1 day , current timestamp) ) AS T -- erreurs graves 
ORDER BY TIMESTAMP 
;

-- erreur critiques sur l'instance dans les 100 derniers jours
SELECT
 TIMESTAMP
,substr(DBNAME,1,10) AS DBNAME  
,substr(PROCESS_NAME,1,15) AS PROCESS_NAME 
,substr(COMPONENT,1,15) AS COMPONENT 
,substr(FUNCTION,1,15) AS FUNCTION 
,LEVEL
,PROBE	
,MSGNUM	
,MSGTYPE	
,substr(MSG,1,50) AS MSG	
FROM TABLE ( PD_GET_DIAG_HIST( 'MAIN', 'D', 'CRITICAL', current timestamp - 100 day , current timestamp) )
ORDER BY TIMESTAMP 
;

-- erreur graves sur l'instance dans les n derniers jours
SELECT
 TIMESTAMP
,substr(DBNAME,1,10) AS DBNAME  
,substr(PROCESS_NAME,1,15) AS PROCESS_NAME 
,substr(COMPONENT,1,15) AS COMPONENT 
,substr(FUNCTION,1,15) AS FUNCTION 
,LEVEL
,PROBE	
,MSGNUM	
,MSGTYPE	
--,substr(MSG,1,50) AS MSG
,MSG	
FROM TABLE ( PD_GET_DIAG_HIST( 'ALL', 'ALL', '', current timestamp - 1 day , current timestamp) ) 
 WHERE 1=1 
 --AND LEVEL NOT IN ('W', 'I') -- 'C': Critical 'E': Error 'I': Informational 'S': Severe 'W': Warning
 AND LEVEL IS NOT NULL
 AND LEVEL NOT IN ('I') -- 'C': Critical 'E': Error 'I': Informational 'S': Severe 'W': Warning
 ORDER BY TIMESTAMP 
;


--------------------------
SELECT 
*
-- FULLREC 
  FROM TABLE (
  PD_GET_DIAG_HIST( 'ALL', 'ALL', '', NULL, NULL) ) AS T 
WHERE 1=1
--AND DBNAME = 'UU01RKU0'
--AND FULLREC LIKE '%ACTIVATED%' 
--AND FULLREC LIKE '%ACTIVATED: YES%' -- recherche si base activée explicitement
--AND (PROCESS_NAME='db2start.exe' AND RECTYPE='DI')
--AND FULLREC like 'ZRC=0x820F0004%'
--and TIMESTAMP > current_timestamp - 1 hour
AND LEVEL IS NOT NULL
AND LEVEL NOT IN ('I', 'W') -- 'C': Critical 'E': Error 'I': Informational 'S': Severe 'W': Warning
ORDER BY TIMESTAMP DESC
;

-----------------------------------------------------
-- extraction erreur sécurité
-----------------------------------------------------
SELECT
TIMESTAMP
,APPLHANDLE
,PROBE	
,MSG
,substr(MSG,1,200) AS MSG1	
--,FULLREC
,substr(FULLREC,1,200) AS FULLREC1
  FROM TABLE (
  PD_GET_DIAG_HIST( 'ALL', 'ALL', '', NULL, NULL) ) AS T 
WHERE 1=1
AND COMPONENT = 'bsu security' -- erreur de connect autorisation
AND FULLREC LIKE '%Password validation%' 
--and TIMESTAMP between '2014-01-28-00.00.00.000000' and '2014-01-29-01.00.00.000000'
and TIMESTAMP > current_timestamp - 24 hours
ORDER BY TIMESTAMP 
;

-----------------------------------------------------
-- niveau base et instance
-----------------------------------------------------
SELECT
DBNAME, count(*)
  FROM TABLE (
  PD_GET_DIAG_HIST( 'ALL', 'ALL', '', NULL, NULL) ) AS T
WHERE 1=1
AND LEVEL IS NOT NULL
AND LEVEL NOT IN ('I', 'W') -- 'C': Critical 'E': Error 'I': Informational 'S': Severe 'W': Warning
GROUP BY DBNAME
;


SELECT
*
  FROM TABLE (
  PD_GET_DIAG_HIST( 'ALL', 'ALL', '', NULL, NULL) ) AS T
WHERE 1=1
AND LEVEL IS NOT NULL
AND LEVEL NOT IN ('I', 'W') -- 'C': Critical 'E': Error 'I': Informational 'S': Severe 'W': Warning
AND DBNAME = 'BERNIS'
;

SELECT
*
  FROM TABLE (
  PD_GET_DIAG_HIST( 'ALL', 'ALL', '', NULL, NULL) ) AS T
WHERE 1=1
AND LEVEL IS NOT NULL
AND LEVEL NOT IN ('I', 'W') -- 'C': Critical 'E': Error 'I': Informational 'S': Severe 'W': Warning
AND (DBNAME NOT IN ('DWH', 'ODS', 'REFBI') OR DBNAME IS NULL)
;

