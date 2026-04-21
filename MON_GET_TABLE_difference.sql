-- test de calcul des différence dans table mon basé sur db2mon.pl
-- TODO: adapter pour encadrer un traitement particulier: utiliser tables permanentes dans schéma DBA
-- dbmon_Start.sql
-- traitement à suivre
-- dbmon_Stop.sql 

-- création tables DGTT start end diff
drop table session.mon_get_table_start;
drop table session.mon_get_table_end;
declare global temporary table mon_get_table_start as ( select current timestamp ts,member, tabname, tabschema, data_partition_id, tbsp_id, tab_file_id, rows_read, rows_inserted, rows_updated, rows_deleted, overflow_accesses, overflow_creates, page_reorgs from table (mon_get_table( null, null, -2) ) ) with no data on commit preserve rows not logged ;
declare global temporary table mon_get_table_end like session.mon_get_table_start on commit preserve rows not logged ;
drop table session.mon_get_table_diff;
declare global temporary table mon_get_table_diff as ( select cast(null as integer) ts_delta, current timestamp ts,member, tabname, tabschema, data_partition_id, tbsp_id, tab_file_id, rows_read, rows_inserted, rows_updated, rows_deleted, overflow_accesses, overflow_creates, page_reorgs from table (mon_get_table( null, null, -2) ) ) with no data on commit preserve rows not logged ;
create index session.idx_mon_get_table_start on session.mon_get_table_start (member, tabname, tabschema, data_partition_id, tbsp_id, tab_file_id);
create index session.idx_mon_get_table_end on session.mon_get_table_end (member, tabname, tabschema, data_partition_id, tbsp_id, tab_file_id);

-- alimentation tables DGTT start
insert into session.mon_get_table_start select current timestamp,member, tabname, tabschema, data_partition_id, tbsp_id, tab_file_id, rows_read, rows_inserted, rows_updated, rows_deleted, overflow_accesses, overflow_creates, page_reorgs from table (mon_get_table( null, null, -2) );

commit work;

call dbms_alert.sleep(30);

-- alimentation tables DGTT end
insert into session.mon_get_table_end select current timestamp,member, tabname, tabschema, data_partition_id, tbsp_id, tab_file_id, rows_read, rows_inserted, rows_updated, rows_deleted, overflow_accesses, overflow_creates, page_reorgs from table (mon_get_table( null, null, -2) );

-- alimentation tables DGTT diff
insert into session.mon_get_table_diff select (((JULIAN_DAY(e.ts)-JULIAN_DAY(s.ts))*24 + (HOUR(e.ts)-HOUR(s.ts)))*60 + (MINUTE(e.ts)-MINUTE(s.ts)))*60 + (SECOND(e.ts)-SECOND(s.ts)),e.ts,s.member, s.tabname, s.tabschema, s.data_partition_id, s.tbsp_id, s.tab_file_id, e.rows_read - s.rows_read as rows_read, e.rows_inserted - s.rows_inserted as rows_inserted, e.rows_updated - s.rows_updated as rows_updated, e.rows_deleted - s.rows_deleted as rows_deleted, e.overflow_accesses - s.overflow_accesses as overflow_accesses, e.overflow_creates - s.overflow_creates as overflow_creates, e.page_reorgs - s.page_reorgs as page_reorgs from session.mon_get_table_start s, session.mon_get_table_end e where (s.member = e.member or (s.member is NULL and e.member is NULL)) and (s.tabname = e.tabname or (s.tabname is NULL and e.tabname is NULL)) and (s.tabschema = e.tabschema or (s.tabschema is NULL and e.tabschema is NULL)) and (s.data_partition_id = e.data_partition_id or (s.data_partition_id is NULL and e.data_partition_id is NULL)) and (s.tbsp_id = e.tbsp_id or (s.tbsp_id is NULL and e.tbsp_id is NULL)) and (s.tab_file_id = e.tab_file_id or (s.tab_file_id is NULL and e.tab_file_id is NULL)) with UR;
insert into session.mon_get_table_diff select null, e.ts,e.member, e.tabname, e.tabschema, e.data_partition_id, e.tbsp_id, e.tab_file_id, e.rows_read, e.rows_inserted, e.rows_updated, e.rows_deleted, e.overflow_accesses, e.overflow_creates, e.page_reorgs 
from session.mon_get_table_end e where not exists ( select null from session.mon_get_table_start s where (s.member = e.member or (s.member is NULL and e.member is NULL)) and (s.tabname = e.tabname or (s.tabname is NULL and e.tabname is NULL)) and (s.tabschema = e.tabschema or (s.tabschema is NULL and e.tabschema is NULL)) and (s.data_partition_id = e.data_partition_id or (s.data_partition_id is NULL and e.data_partition_id is NULL)) and (s.tbsp_id = e.tbsp_id or (s.tbsp_id is NULL and e.tbsp_id is NULL)) and (s.tab_file_id = e.tab_file_id or (s.tab_file_id is NULL and e.tab_file_id is NULL)) ) with UR;

update session.mon_get_table_diff set ts_delta = (select max(ts_delta) from session.mon_get_table_diff) where ts_delta is null;

create index session.idx_mon_get_table_diff on session.mon_get_table_diff (member, tabname, tabschema, data_partition_id, tbsp_id, tab_file_id);

select * from session.mon_get_table_diff ;
  
  
  