
-----------------------------------------------------------------------------
-- §110_05 00 MON_GET_TABLE 9.7 table function returns monitor metrics for one or more tables. /toutes colonnes
-- Metrics are returned only for tables accessed since the database was activated.
-- Metrics are always enabled. You do not need to turn on any system monitor switches to access table metrics through this function.
-- The MON_GET_TABLE table function returns one row of data per database table and per database member. 
-- If range-partitioned tables are being used, one row is returned for each table partition per database member.
-----------------------------------------------------------------------------
-- TABSCHEMA	VARCHAR(128)	table_schema - Table schema name
-- TABNAME	VARCHAR(128)	table_name - Table name
-- MEMBER	SMALLINT	member- Database member
-- TAB_TYPE	VARCHAR(14)	table_type: USER_TABLE, TEMP_TABLE, CATALOG_TABLE
-- TAB_FILE_ID	BIGINT	table_file_id - Table file ID
-- DATA_PARTITION_ID	INTEGER	data_partition_id - Data partition identifier
-- TBSP_ID	BIGINT	tablespace_id - Table space identification
-- INDEX_TBSP_ID	BIGINT	index_tbsp_id - Index table space ID
-- LONG_TBSP_ID	BIGINT	long_tbsp_id - Long table space ID
-- TABLE_SCANS	BIGINT	 table_scans - Table scans
-- ROWS_READ	BIGINT	rows_read - Rows read
-- ROWS_INSERTED	BIGINT	rows_inserted - Rows inserted
-- ROWS_UPDATED	BIGINT	rows_updated - Rows updated
-- ROWS_DELETED	BIGINT	rows_deleted - Rows deleted
-- OVERFLOW_ACCESSES	BIGINT	overflow_accesses - Accesses to overflowed records
-- OVERFLOW_CREATES	BIGINT	overflow_creates - Overflow creates
-- PAGE_REORGS	BIGINT	page_reorgs - Page reorganizations
-- DATA_OBJECT_L_PAGES	BIGINT	data_object_l_pages - Table data logical pages
-- LOB_OBJECT_L_PAGES	BIGINT	lob_object_l_pages - LOB data logical pages
-- LONG_OBJECT_L_PAGES	BIGINT	long_object_l_pages - Long object data logical pages
-- INDEX_OBJECT_L_PAGES	BIGINT	index_object_l_pages - Index data logical pages
-- XDA_OBJECT_L_PAGES	BIGINT	xda_object_l_pages - XML storage object (XDA) data logical pages
-- DBPARTITIONNUM	SMALLINT	In a partitioned database environment, this is the numeric identifier for the database member. For DB2® Enterprise Server Edition and in a DB2 pureScale® environment, this value is 0.
-- ADDITIONAL_DETAILS	BLOB(100K)	Reserved for future use.
-----------------------------------------------------------------------------
SELECT
 A.TABSCHEMA
,A.TABNAME
,A.MEMBER
,A.TAB_TYPE
,A.TAB_FILE_ID	
,A.DATA_PARTITION_ID
,A.TBSP_ID
,A.INDEX_TBSP_ID
,A.LONG_TBSP_ID
,A.TABLE_SCANS
,A.ROWS_READ
,A.ROWS_INSERTED
,A.ROWS_UPDATED
,A.ROWS_DELETED
,A.OVERFLOW_ACCESSES
,A.OVERFLOW_CREATES
,A.PAGE_REORGS
,A.DATA_OBJECT_L_PAGES
,A.DATA_OBJECT_L_PAGES
,A.LOB_OBJECT_L_PAGES
,A.LONG_OBJECT_L_PAGES
,A.INDEX_OBJECT_L_PAGES
,A.XDA_OBJECT_L_PAGES
,A.DBPARTITIONNUM
FROM TABLE(MON_GET_TABLE('','',-2)) AS A 
WHERE 1=1
AND TAB_TYPE <> 'CATALOG_TABLE' 
AND A.TABSCHEMA = 'SWEBIT'
AND A.TABNAME = 'D_SALES_MONTHLY_BIT'
ORDER BY A.TABSCHEMA, A.TABNAME;


-----------------------------------------------------------------------------
-- §110_05 10 MON_GET_TABLE List the activity on all tables accessed since the database was activated, aggregated across all database members, ordered by highest number of reads.
-----------------------------------------------------------------------------
SELECT varchar(tabschema,20) as tabschema, 
       varchar(tabname,20) as tabname, 
       sum(rows_read) as total_rows_read, 
       sum(rows_inserted) as total_rows_inserted, 
       sum(rows_updated) as total_rows_updated, 
       sum(rows_deleted) as total_rows_deleted 
FROM TABLE(MON_GET_TABLE('','',-2)) AS A 
WHERE 1=1
AND TAB_TYPE <> 'CATALOG_TABLE' 
GROUP BY tabschema, tabname 
ORDER BY total_rows_read DESC;



select * from sysibmadm.snaptab;
-- requête all
SELECT
 A.SNAPSHOT_TIMESTAMP
,A.TABSCHEMA
,A.TABNAME
,A.TAB_TYPE
,A.DATA_OBJECT_PAGES
,A.INDEX_OBJECT_PAGES
,A.LOB_OBJECT_PAGES
,A.LONG_OBJECT_PAGES
,A.XDA_OBJECT_PAGES	
,A.ROWS_READ		
,A.ROWS_WRITTEN	
,A.OVERFLOW_ACCESSES	
,A.PAGE_REORGS	
,A.DBPARTITIONNUM
,A.TBSP_ID
,A.DATA_PARTITION_ID
FROM SYSIBMADM.SNAPTAB A
WHERE 1=1
AND A.TAB_TYPE NOT IN ('CATALOG_TABLE')
AND A.TABSCHEMA = 'FQWSYS'
AND A.TABNAME = 'FQW_TECH_REF_VALEUR_S'
-- AND A.TABSCHEMA = 'CMWSYS'
-- AND A.TABNAME = 'CMWD_PRODUIT_PRODUIT_ELEMENTAIRE'
ORDER BY A.TABNAME, A.DBPARTITIONNUM, A.TABSCHEMA 
FOR FETCH ONLY;
--FQWSYS.FQW_TECH_REF_VALEUR_S

-- sysibmadm.snaptab *  SYSCAT.TABLESPACES
-- requête all avec récupération du tablespace réel (ex si table temporaire)
SELECT
 A.SNAPSHOT_TIMESTAMP
,A.TABSCHEMA
,A.TABNAME
,A.TAB_TYPE
,A.DATA_OBJECT_PAGES
,A.INDEX_OBJECT_PAGES
,A.DBPARTITIONNUM
,A.TBSP_ID
,B.TBSPACE
,B.TBSPACETYPE
,B.DATATYPE
,B.PAGESIZE
,B.DBPGNAME
,B.BUFFERPOOLID
,A.DATA_PARTITION_ID
FROM SYSIBMADM.SNAPTAB A
INNER JOIN SYSCAT.TABLESPACES B ON A.TBSP_ID = B.TBSPACEID
WHERE 1=1
AND A.TAB_TYPE NOT IN ('CATALOG_TABLE')
ORDER BY A.TABNAME, A.DBPARTITIONNUM, A.TABSCHEMA 
FOR FETCH ONLY;

SELECT
SNAPSHOT_TIMESTAMP,
AGENT_ID,
TAB_FILE_ID,
LOCK_OBJECT_TYPE,
LOCK_MODE,
LOCK_STATUS,
LOCK_ESCALATION,
TABNAME,
TABSCHEMA,
TBSP_NAME,
LOCK_ATTRIBUTES,
LOCK_COUNT,
LOCK_CURRENT_MODE,
LOCK_HOLD_COUNT,
LOCK_NAME,
LOCK_RELEASE_FLAGS,
DATA_PARTITION_ID,
DBPARTITIONNUM
FROM SYSIBMADM.SNAPLOCK
WHERE 1 = 1
AND LOCK_OBJECT_TYPE not LIKE 'INTERNAL%'
--AND TABNAME in ( 'CMWT_MAP_PRESTATION_TIERS_PRINCIPAL',
--'CMWT_MAP_TIERS_PRESTATION_RELATION_ICP', 
--'CMWT_MAP_TIERS_LIEN_POSITION_TIERS')
;

--------------- SYSCAT.WORKLOAD existe pas en 9.1
select INFO
from (

select distinct
    ai.AGENT_ID,
    cast(
    rtrim(cast(ai.AGENT_ID as char(10))) || '#1#' || rtrim(ai.PRIMARY_AUTH_ID) || '#' || ai.APPL_NAME || '#' || ai.APPL_ID || '#' || ai.APPL_STATUS || '#' 
    || coalesce(w.WORKLOADNAME,'') || '#' || rtrim(cast(ap.LOCKS_HELD as char(10)))
    || '#RRead=' || coalesce(rtrim(cast(st.ROWS_READ as char(12))),'') || '#RWrit=' || coalesce(rtrim(cast(st.ROWS_WRITTEN as char(10))),'')
    || '#DataLRead=' || coalesce(rtrim(cast(st.POOL_DATA_L_READS as char(10))),'') || '#DataPRead=' || coalesce(rtrim(cast(st.POOL_DATA_P_READS as char(10))),'')
    || '#TempLRead=' || coalesce(rtrim(cast(st.POOL_TEMP_DATA_L_READS+st.POOL_TEMP_INDEX_L_READS as char(10))),'') || '#TempPRead=' || coalesce(rtrim(cast(st.POOL_TEMP_DATA_P_READS+st.POOL_TEMP_INDEX_P_READS as char(10))),'')
    || '#IndxLRead=' || coalesce(rtrim(cast(st.POOL_INDEX_L_READS as char(10))),'') || '#IndxPRead=' || coalesce(rtrim(cast(st.POOL_INDEX_P_READS as char(10))),'')
    || '#TotLRead=' || coalesce(rtrim(cast(st.POOL_DATA_L_READS+st.POOL_INDEX_L_READS+st.POOL_TEMP_DATA_L_READS+st.POOL_TEMP_INDEX_L_READS as char(10))),'') || '#TotPRead=' || coalesce(rtrim(cast(st.POOL_DATA_P_READS+st.POOL_INDEX_P_READS+st.POOL_TEMP_DATA_P_READS+st.POOL_TEMP_INDEX_P_READS as char(10))),'')
    || '#StmtTyp=' || st.stmt_type || '#StmtOp=' || st.stmt_operation || '#StmtTIME=' || 
    rtrim(char(timestampdiff (4, char (timestamp(coalesce(st.stmt_stop,st.snapshot_timestamp))-timestamp(coalesce(st.stmt_start,st.snapshot_timestamp)))))) || ' min ' ||
    rtrim(char(mod (timestampdiff (2, char (timestamp(coalesce(st.stmt_stop,st.snapshot_timestamp))-timestamp(coalesce(st.stmt_start,st.snapshot_timestamp)))), 60))) || ' s'
    || '#UowLwTIME=' || rtrim(cast((ap.UOW_LOCK_WAIT_TIME/1000)/60 as char(10))) || ' min ' || rtrim(cast(MOD(ap.UOW_LOCK_WAIT_TIME/1000,60) as char(10))) || ' s'
    || '#UowTIME=' || 
    rtrim(char(timestampdiff (4, char (timestamp(coalesce(ap.UOW_STOP_TIME,ap.snapshot_timestamp))-timestamp(coalesce(ap.UOW_START_TIME,ap.snapshot_timestamp)))))) || ' min ' ||
    rtrim(char(mod (timestampdiff (2, char (timestamp(coalesce(ap.UOW_STOP_TIME,ap.snapshot_timestamp))-timestamp(coalesce(ap.UOW_START_TIME,ap.snapshot_timestamp)))), 60))) || ' s' || '#'
    || cast(coalesce(substr(st.STMT_TEXT,1,6000),'') as varchar(6000))
    as varchar(8000)) as INFO
from
       sysibmadm.snapappl_info ai
           inner join sysibmadm.snapappl ap on ai.agent_id = ap.agent_id and ai.appl_name not like 'db2fw%' and ai.appl_name not like 'db2evmt%'
           left join sysibmadm.snapstmt st on ai.agent_id = st.agent_id
           left join syscat.workloads w on ai.workload_id = w.workloadid
where 
    substr(coalesce(cast(substr(st.STMT_TEXT,1,4000) as varchar(4000)),''),1,4000) not like '%select rtrim(cast(ai.AGENT_ID as char(10)))%'

UNION ALL

select 
    lw.REQ_APPLICATION_HANDLE,
    rtrim(cast(lw.REQ_APPLICATION_HANDLE as char(10))) || '#2#' || rtrim(cast(lw.HLD_APPLICATION_HANDLE as char(10))) || '#' || t.tbspace || '#' || rtrim(lw.TABSCHEMA) || '.' || lw.TABNAME || '#'
    || lw.LOCK_MODE || '#Req=' || lw.LOCK_MODE_REQUESTED || '#' || replace(lw.LOCK_OBJECT_TYPE,'_LOCK','') as INFO
from 
    sysibmadm.mon_lockwaits lw inner join syscat.tables  t on lw.tabschema = t.tabschema and lw.tabname = t.tabname

UNION ALL

select 
    lh.APPLICATION_HANDLE,
    rtrim(cast(lh.APPLICATION_HANDLE as char(10))) || '#3#' || coalesce(t.TBSPACE,'') || '#' || coalesce(rtrim(t.TABSCHEMA) || '.' || t.TABNAME,'') || '#'
    || lh.LOCK_MODE || '#' || replace(lh.LOCK_OBJECT_TYPE,'_LOCK','') || '#' || cast(count(*) as char(10)) as INFO
from 
    table (mon_get_locks(null, -2)) lh left join syscat.tables t on lh.TBSP_ID = t.TBSPACEID and lh.TAB_FILE_ID = t.TABLEID
group by 
    lh.APPLICATION_HANDLE, lh.LOCK_MODE, lh.LOCK_OBJECT_TYPE, t.TBSPACE, t.TABSCHEMA, t.TABNAME

)
order by AGENT_ID ;

















