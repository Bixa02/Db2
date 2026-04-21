-------------------------------------------------------
-- §110_30_00 PD_GET_LOG_MSGS table fonction  log messages de notification au niveau instance.
-- The PDLOGMSGS_LAST24HOURS administrative view 
-- and the PD_GET_LOG_MSGS table function return 
-- problem determination log messages that were logged in the notification log.
-- attention: autre date que NULL semble pas marcher dans la fonction
-------------------------------------------------------
-- Information returned by the PDLOGMSGS_LAST24HOURS administrative view and the PD_GET_LOG_MSGS table function
-- TIMESTAMP	TIMESTAMP	The time when the entry was logged.
-- TIMEZONE	INTEGER	Time difference (in minutes) from Universal Coordinated Time (UCT). For example, -300 is EST.
-- INSTANCENAME	VARCHAR(128)	Name of the instance that generated the message.
-- DBPARTITIONNUM	SMALLINT	The database partition that generated the message. For a non partitioned database environment, 0 is returned.
-- DBNAME	VARCHAR(128)	The database on which the error or event occurred.
-- PID	BIGINT	Process ID of the process that generated the message.
-- PROCESSNAME	VARCHAR(255)	Name of process that generated the message.
-- TID	BIGINT	ID of the thread within the process that generated the message.
-- APPL_ID	VARCHAR(64)	ID of the application for which the process is working.
-- COMPONENT	VARCHAR(255)	The name of the DB2 component that wrote the message. For messages written by user applications using the db2AdminMsgWrite API, "User Application" is returned.
-- FUNCTION	VARCHAR(255)	The name of the DB2 function that is providing the message. For messages written by user applications using the db2AdminMsgWrite API, "User Function" is returned.
-- PROBE	INTEGER	Unique internal identifier that allows DB2 Customer Support and Development to locate the point in the DB2 source code that generated the message.
-- MSGNUM	INTEGER	The numeric message number for the error or event.
-- MSGTYPE	CHAR(3)	Indicates the message type: ADM (for messages written to the administration notification log) or NULL if the message type cannot be determined.
-- MSGSEVERITY	CHAR(1)	Message severity: C (critical), E (error), W (warning), I (informational) or NULL (if the message severity could not be determined).
-- MSG	CLOB(16K)	Notification log message text.
-------------------------------------------------------
-- >>-PD_GET_LOG_MSGS--(--oldest_timestamp--)---------------------><
-- renvoie message depuis oldest_timestamp jusqu'à maintenant
-------------------------------------------------------
-- erreurs courantes
-- AND MSGNUM = 1848  -- ADM1848W  Echec de l'archivage du fichier journal 
-- AND MSGNUM = 10502 -- ADM10502W  L'indicateur de santé "Sauvegarde de la base de données requise"
-- and MSGNUM = 5502 -- lock escalation
-- and MSGNUM in (5502, 5503) -- lock escalation OK ou KO
-- AND MSGNUM = 6072 -- ADM6072W  Disk full was encountered when writing out a temporary page from   buffer pool
-- AND MSGNUM = 6017 -- ADM6017E  The table space "TSTMP8K" (ID "8") is full.
-- ADM7513W  Le gestionnaire de la base de données a démarré.
-- ADM7514W  Le gestionnaire de la base de données s'est arrêté. 
-- ADM1531E  Crash recovery has completed successfully.
-- and MSGNUM in (7506, 7507, 7509, 7510) -- QUIESCE UNQUIESCE
--   ADM7506W  A request was made to quiesce a database with the following 
--   ADM7507W  Database quiesce request has completed successfully.
--   ADM7509W  Database unquiesce request has completed successfully.
--   ADM7510W  Database unquiesce  has been requested.
-- and INSTANCENAME = 'hcmwfcmw'
-- and DBNAME = 'FCMW'
-- and MSGSEVERITY in( 'C', 'E') 
-- and MSGSEVERITY not in ('W') 
-- and TIMESTAMP between '2013-04-18-11.00.00.000000' and '2013-04-18-13.00.00.000000'
-- AND COMPONENT <> 'Health Monitor'
-------------------------------------------------------

-- PD_GET_LOG_MSGS toutes colonnes 
SELECT 
TIMESTAMP,
--TIMEZONE,
INSTANCENAME,
DBPARTITIONNUM,
DBNAME,
PID,
PROCESSNAME,
TID,
APPL_ID,
COMPONENT,
FUNCTION,
PROBE,
MSGNUM,
MSGTYPE,
MSGSEVERITY,
MSG
FROM TABLE (PD_GET_LOG_MSGS(CURRENT_TIMESTAMP - 2 DAYS)) AS T 
WHERE 1 = 1
--and MSGNUM in (7506, 7507, 7509, 7510) -- QUIESCE UNQUIESCE
--   ADM7506W  A request was made to quiesce a database with the following 
--   ADM7507W  Database quiesce request has completed successfully.
--   ADM7509W  Database unquiesce request has completed successfully.
--   ADM7510W  Database unquiesce  has been requested.
-- and MSGNUM in (5502, 5503) -- lock escalation OK ou KO
-- and MSGSEVERITY not in( 'W') 
-- and MSGSEVERITY in( 'C', 'E') 
--AND COMPONENT <> 'Health Monitor'
--AND TIMESTAMP > '2014-03-01-08.00.00.000000'
--AND TIMESTAMP between '2015-05-06-02.18.00.000000' and '2015-05-06-06.00.00.000000'
and DBPARTITIONNUM = 0
ORDER BY TIMESTAMP DESC;

-- PD_GET_LOG_MSGS colonnes principales 
SELECT 
INSTANCENAME, 
TIMESTAMP, 
DBNAME, 
MSGSEVERITY, 
MSGNUM, 
MSGTYPE, 
MSG 
FROM TABLE (PD_GET_LOG_MSGS(CURRENT_TIMESTAMP - 100 DAYS)) AS T 
WHERE 1 = 1
-- and MSGSEVERITY not in( 'W') 
-- and MSGSEVERITY in( 'C', 'E') 
--AND MSGNUM = 6017 -- ADM6017E  The table space "TSTMP8K" (ID "8") is full.
ORDER BY TIMESTAMP DESC;

-- PDLOGMSGS_LAST24HOURS  Vue sur les dernières 24H
SELECT * FROM SYSIBMADM.PDLOGMSGS_LAST24HOURS 
WHERE 1 = 1
-- and MSGSEVERITY in( 'C', 'E') 
ORDER BY TIMESTAMP DESC;

-- PDLOGMSGS_LAST24HOURS toutes colonnes 
SELECT
TIMESTAMP,
--TIMEZONE,
INSTANCENAME,
DBPARTITIONNUM,
DBNAME,
PID,
SUBSTR(PROCESSNAME, 1, 20) ,
TID,
SUBSTR(APPL_ID, 1, 20) ,
SUBSTR(COMPONENT, 1, 20) ,
SUBSTR(FUNCTION, 1, 20) ,
PROBE,
MSGNUM,
MSGTYPE,
MSGSEVERITY,
MSG
FROM SYSIBMADM.PDLOGMSGS_LAST24HOURS 
WHERE 1 = 1
and MSGSEVERITY not in( 'W')

ORDER BY TIMESTAMP;

-- PD_GET_LOG_MSGS toutes colonnes
SELECT
TIMESTAMP,
INSTANCENAME,
DBPARTITIONNUM,
DBNAME,
PID,
SUBSTR(PROCESSNAME, 1, 20) AS PROCESSNAME, 
TID,
SUBSTR(APPL_ID, 1, 20) AS APPL_ID,
SUBSTR(COMPONENT, 1, 20) AS COMPONENT,
SUBSTR(FUNCTION, 1, 20) AS FUNCTION,
PROBE,
MSGNUM,
MSGTYPE,
MSGSEVERITY,
MSG 
FROM TABLE (PD_GET_LOG_MSGS(
NULL  -- début de la log
--CURRENT_TIMESTAMP - 10 HOUR
--CURRENT_TIMESTAMP - 10 day
)) AS T 
WHERE 1 = 1
ORDER BY TIMESTAMP DESC
;

-----------------------------------------------------
-- §110_30_10 PD_GET_LOG_MSGS / fréquence tous messages par heure
-----------------------------------------------------
WITH CTE1 (TIMESTAMP) AS
(
SELECT
TIMESTAMP 
FROM TABLE (PD_GET_LOG_MSGS(CURRENT_TIMESTAMP - 100 DAYS)) AS T 
WHERE 1 = 1
-- and MSGSEVERITY not in( 'W') 
-- and MSGSEVERITY in( 'C', 'E') 
--AND MSGNUM = 6017 -- ADM6017E  The table space "TSTMP8K" (ID "8") is full.
AND MSGNUM not in (5530)
)
SELECT
 current server AS DATABASE 
,DAYOFWEEK_ISO(TIMESTAMP) AS DAYOFWEEK_ISO
,SUBSTR(TIMESTAMP,1,10) AS DAY
,SUBSTR(TIMESTAMP,12,2) AS HOUR
,count(*) AS NB_PER_HOUR
FROM CTE1
GROUP BY
DAYOFWEEK_ISO(TIMESTAMP)
,SUBSTR(TIMESTAMP,1,10) 
,SUBSTR(TIMESTAMP,12,2) 
ORDER BY 
 SUBSTR(TIMESTAMP,1,10) 
,SUBSTR(TIMESTAMP,12,2) 
;

-----------------------------------------------------
-- §110_30_12 PD_GET_LOG_MSGS / fréquence par message et par heure
-----------------------------------------------------
WITH CTE1 (MSGNUM, TIMESTAMP) AS
(
SELECT 
MSGNUM
,TIMESTAMP 
FROM TABLE (PD_GET_LOG_MSGS(CURRENT_TIMESTAMP - 100 DAYS)) AS T 
WHERE 1 = 1
-- and MSGSEVERITY not in( 'W') 
-- and MSGSEVERITY in( 'C', 'E') 
--AND MSGNUM = 6017 -- ADM6017E  The table space "TSTMP8K" (ID "8") is full.
--AND MSGNUM not in (5530)
)
SELECT
 current server AS DATABASE 
,DAYOFWEEK_ISO(TIMESTAMP) AS DAYOFWEEK_ISO
,SUBSTR(TIMESTAMP,1,10) AS DAY
,SUBSTR(TIMESTAMP,12,2) AS HOUR
,MSGNUM
,count(*) AS NB_PER_HOUR
FROM CTE1
GROUP BY
MSGNUM
,DAYOFWEEK_ISO(TIMESTAMP)
,SUBSTR(TIMESTAMP,1,10) 
,SUBSTR(TIMESTAMP,12,2) 
ORDER BY 
 SUBSTR(TIMESTAMP,1,10) 
,SUBSTR(TIMESTAMP,12,2)
,MSGNUM 
;

-----------------------------------------------------
-- §110_30_14 PD_GET_LOG_MSGS / fréquence par message et par jour
-----------------------------------------------------
WITH CTE1 (MSGNUM, TIMESTAMP) AS
(
SELECT 
MSGNUM
,TIMESTAMP 
FROM TABLE (PD_GET_LOG_MSGS(CURRENT_TIMESTAMP - 100 DAYS)) AS T 
WHERE 1 = 1
-- and MSGSEVERITY not in( 'W') 
-- and MSGSEVERITY in( 'C', 'E') 
--AND MSGNUM = 6017 -- ADM6017E  The table space "TSTMP8K" (ID "8") is full.
AND MSGNUM not in (5530)
)
SELECT
 current server AS DATABASE 
,DAYOFWEEK_ISO(TIMESTAMP) AS DAYOFWEEK_ISO
,SUBSTR(TIMESTAMP,1,10) AS DAY
,MSGNUM
,count(*) AS NB_PER_HOUR
FROM CTE1
GROUP BY
MSGNUM
,DAYOFWEEK_ISO(TIMESTAMP)
,SUBSTR(TIMESTAMP,1,10) 
ORDER BY 
 SUBSTR(TIMESTAMP,1,10) 
,MSGNUM 
;


select 
*
--count(*) 
from 
TABLE (PD_GET_LOG_MSGS(CURRENT_TIMESTAMP - 1000 DAYS)) AS T 
--SYSIBMADM.PDLOGMSGS_LAST24HOURS 
where 1 =1 
--and timestamp > current_timestamp - 10 minutes 
and MSGSEVERITY in ('C','E')
;
