-- 2022-01-04
/*
evmonfmt -d SCORDB -ue EVMON.LOCKS -ftext -hours 4 | tee evmon_SCORDB_allLocks_$(date +'%Y-%m-%d').txt
evmonfmt -d SCORDB -ue EVMON.LOCKS -ftext -type DEADLOCK | tee evmon_SCORDB_DeadLocks_$(date +'%Y-%m-%d').txt
evmonfmt -d SCORDB -ue EVMON.LOCKS -ftext -type Locktimeout -hours 4 | tee evmon_SCORDB_Locktimeout_$(date +'%Y-%m-%d').txt
evmonfmt -d SCORDB -ue EVMON.LOCKS -ftext -type Lockwait -hours 4 | tee evmon_SCORDB_LockWait_$(date +'%Y-%m-%d').txt


lowait généré après 5s
Lock wait event threshold               (MON_LW_THRESH) = 5000000
Lock timeout (sec)                        (LOCKTIMEOUT) = -1


db2pd -db SCORDB -locks wait -o db2pd_lockswait.txt

*/


-------------------------
-- /app/homedir/db2inst2/Work/pda/create_monlock_SCORDB.sql
-- CREATE SCHEMA EVMON;
set event monitor LOCKS state 0;
drop event monitor LOCKS;
drop table EVMON.LOCKS;
drop TABLESPACE EVMON; 

CREATE LARGE TABLESPACE EVMON IN DATABASE PARTITION GROUP IBMCATGROUP 
	 PAGESIZE 32 K MANAGED BY AUTOMATIC STORAGE 
	 USING STOGROUP "IBMSTOGROUP" 
	 AUTORESIZE YES 
	 INITIALSIZE 1 G 
	 MAXSIZE 2 G 
	 EXTENTSIZE 4
	 PREFETCHSIZE AUTOMATIC
	 BUFFERPOOL "BP01_32KB"
	 DATA TAG INHERIT
	 OVERHEAD INHERIT
	 TRANSFERRATE INHERIT 
	 DROPPED TABLE RECOVERY OFF;

CREATE EVENT MONITOR LOCKS for locking 
write to unformatted event table 
(table EVMON.LOCKS in EVMON pctdeactivate 100);

set event monitor LOCKS state 1;
---------------------
select * from EVMON.LOCKS;

----------------------------------
-- purge event monitor table
-- ADM2007W  The event monitor "LOCKS" was deactivated due to PCTDEACTIVE limit
-- 202001 idem ADM2007W  The event monitor "LOCKS" was deactivated due to PCTDEACTIVE limit : mais 5600 lignes! => recréé event monitor

select count(*) from EVMON.LOCKS;
--  32775

select min(EVENT_TIMESTAMP), max(EVENT_TIMESTAMP) from EVMON.LOCKS;
--   2021-02-28 23:00:12.948041 2021-03-05 11:00:12.319162

select count(*) from EVMON.LOCKS
where EVENT_TIMESTAMP < current timestamp - 7 day;

-- EVENT_TIMESTAMP TIMESTAMP NOT NULL, 



SELECT 
 current server as DBNAME
,A.TABSCHEMA
,A.TABNAME
,B.CARD as T_CARD -- table card
,(A.DATA_OBJECT_P_SIZE + A.INDEX_OBJECT_P_SIZE + A.LONG_OBJECT_P_SIZE + A.XML_OBJECT_P_SIZE)/ (1024) AS TOTAL_SIZE_MO
FROM 
TABLE (SYSPROC.ADMIN_GET_TAB_INFO('EVMON', 'LOCKS')) A -- faster to restrict for one table 
INNER JOIN SYSCAT.TABLES B ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME)
INNER JOIN SYSCAT.DATAPARTITIONS P ON (A.TABSCHEMA = P.TABSCHEMA AND A.TABNAME = P.TABNAME AND A.DATA_PARTITION_ID = P.DATAPARTITIONID)
WHERE 1=1
ORDER BY 
A.TABSCHEMA, A.TABNAME, A.DBPARTITIONNUM, A.DATA_PARTITION_ID
FOR READ ONLY WITH UR;

/*
 DBNAME TABSCHEMA TABNAME T_CARD TOTAL_SIZE_MO
 ------ --------- ------- ------ -------------
 SCORDB EVMON     LOCKS    32565             5
*/
-- => devait bloquer à 750 Mo et pas 5 Mo


--------------------------------------------------------------------
-- #10_11 SYSIBMADM.SNAPTBSP_PART calcul volume par tablespace => deprecated see MON_GET_TABLESPACE 
--------------------------------------------------------------------
SELECT
 A.TBSP_ID
,A.TBSP_NAME
,B.PAGESIZE	/ 1024 AS PAGE
,sum(TBSP_USED_PAGES * B.PAGESIZE) / (1024*1024) as USED_SPACE_MO
,sum(A.TBSP_CURRENT_SIZE) / (1024*1024) as CURRENT_SIZE_MO
,sum(A.TBSP_CURRENT_SIZE) / (1024*1024 * 1024) as CURRENT_SIZE_GO  	 
from SYSIBMADM.SNAPTBSP_PART A
INNER JOIN SYSCAT.TABLESPACES B ON (A.TBSP_ID = B.TBSPACEID)
WHERE 1=1
AND TBSP_NAME LIKE 'EVMON%'
group by 
A.TBSP_ID
,A.TBSP_NAME
,B.PAGESIZE	/ 1024
order by TBSP_NAME 
FOR READ ONLY WITH UR;
/*
 TBSP_ID TBSP_NAME PAGE USED_SPACE_MO CURRENT_SIZE_MO CURRENT_SIZE_GO
 ------- --------- ---- ------------- --------------- ---------------
      36 EVMON       32             6               8               0
*/