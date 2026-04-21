-- §110_06 00 table function 9.7 MON_GET_TABLESPACE: returns monitor metrics for one or more table spaces.
-- §110_06 01 table function 9.7 MON_GET_TABLESPACE: tbs les plus lus 
-- §110_06 02 table function 9.7 MON_GET_TABLESPACE: tbs avec réduction HWM possible par LOWER HIGH WATER MARK 

-------------------------------------------------------
-- §120_06_00 MON_GET_TABLESPACE: returns monitor metrics for one or more table spaces.
-------------------------------------------------------
-- TBSP_NAME	VARCHAR(128)	tablespace_name - Table space name
-- TBSP_ID	BIGINT	tablespace_id - Table space identification
-- MEMBER	SMALLINT	member- Database member
-- TBSP_TYPE	VARCHAR(10)	tablespace_type and is one of: DMS, SMS
-- TBSP_CONTENT_TYPE	VARCHAR(10)	tablespace_content_type - Table space content type. and is one of: ANY, LARGE, SYSTEMP, USRTEMP
-- TBSP_PAGE_SIZE	BIGINT	tablespace_page_size - Table space page size
-- TBSP_EXTENT_SIZE	BIGINT	tablespace_extent_size - Table space extent size
-- TBSP_PREFETCH_SIZE	BIGINT	tablespace_prefetch_size - Table space prefetch size
-- TBSP_CUR_POOL_ID	BIGINT	tablespace_cur_pool_id - Buffer pool currently being used
-- TBSP_NEXT_POOL_ID	BIGINT	tablespace_next_pool_id - Buffer pool that will be used at next startup
-- FS_CACHING	SMALLINT	fs_caching - File system caching
--      0: File system caching was specified. Direct I/O is not requested for tables space files, usually resulting in caching of I/O in the operating system file cache.
--      1: File system caching was not specified. Direct I/O is requested where possible for table space files, usually resulting in bypassing the file system cache. Exceptions are LOB and long field objects in SMS table spaces, where direct I/O is not requested as to allow operating system-level caching of these objects.
--      2 (Default value): Direct I/O usage is determined at runtime based on operating system preferences, file system preferences, table space type, and object type.
-- TBSP_REBALANCER_MODE	VARCHAR(30)	tablespace_rebalancer_mode - Rebalancer mode. one of: NO_REBAL, FWD_REBAL, REV_REBAL, FWD_REBAL_OF_2PASS, REV_REBAL_OF_2PASS
-- TBSP_USING_AUTO_STORAGE	SMALLINT	tablespace_using_auto_storage - Table space enabled for automatic storage
-- TBSP_AUTO_RESIZE_ENABLED	SMALLINT	tablespace_auto_resize_enabled - Table space automatic resizing enabled
-- DIRECT_READS	BIGINT	direct_reads - Direct reads from database
-- DIRECT_READ_REQS	BIGINT	direct_read_reqs - Direct read requests
-- DIRECT_WRITES	BIGINT	direct_writes - Direct writes to database
-- DIRECT_WRITE_REQS	BIGINT	direct_write_reqs - Direct write requests
-- POOL_DATA_L_READS	BIGINT	pool_data_l_reads - Buffer pool data logical reads
-- POOL_TEMP_DATA_L_READS	BIGINT	pool_temp_data_l_reads - Buffer pool temporary data logical reads
-- POOL_XDA_L_READS	BIGINT	pool_xda_l_reads - Buffer pool XDA data logical reads
-- POOL_TEMP_XDA_L_READS	BIGINT	pool_temp_xda_l_reads - Buffer pool temporary XDA data logical reads
-- POOL_INDEX_L_READS	BIGINT	pool_index_l_reads - Buffer pool index logical reads
-- POOL_TEMP_INDEX_L_READS	BIGINT	pool_temp_index_l_reads - Buffer pool temporary index logical reads
-- POOL_DATA_P_READS	BIGINT	pool_data_p_reads - Buffer pool data physical reads
-- POOL_TEMP_DATA_P_READS	BIGINT	pool_temp_data_p_reads - Buffer pool temporary data physical reads
-- POOL_XDA_P_READS	BIGINT	pool_xda_p_reads - Buffer pool XDA data physical reads
-- POOL_TEMP_XDA_P_READS	BIGINT	pool_temp_xda_p_reads - Buffer pool temporary XDA data physical reads
-- POOL_INDEX_P_READS	BIGINT	pool_index_p_reads - Buffer pool index physical reads
-- POOL_TEMP_INDEX_P_READS	BIGINT	pool_temp_index_p_reads - Buffer pool temporary index physical reads
-- POOL_DATA_WRITES	BIGINT	pool_data_writes - Buffer pool data writes
-- POOL_XDA_WRITES	BIGINT	pool_xda_writes - Buffer pool XDA data writes
-- POOL_INDEX_WRITES	BIGINT	pool_index_writes - Buffer pool index writes
-- DIRECT_READ_TIME	BIGINT	direct_read_time - Direct read time
-- DIRECT_WRITE_TIME	BIGINT	direct_write_time - Direct write time
-- POOL_READ_TIME	BIGINT	pool_read_time - Total buffer pool physical read time
-- POOL_WRITE_TIME	BIGINT	pool_write_time - Total buffer pool physical write time
-- POOL_ASYNC_DATA_READS	BIGINT	pool_async_data_reads - Buffer pool asynchronous data reads
-- POOL_ASYNC_DATA_READ_REQS	BIGINT	pool_async_data_read_reqs - Buffer pool asynchronous read requests
-- POOL_ASYNC_DATA_WRITES	BIGINT	pool_async_data_writes - Buffer pool asynchronous data writes
-- POOL_ASYNC_INDEX_READS	BIGINT	pool_async_index_reads - Buffer pool asynchronous index reads
-- POOL_ASYNC_INDEX_READ_REQS	BIGINT	pool_async_index_read_reqs - Buffer pool asynchronous index read requests
-- POOL_ASYNC_INDEX_WRITES	BIGINT	pool_async_index_writes - Buffer pool asynchronous index writes
-- POOL_ASYNC_XDA_READS	BIGINT	pool_async_xda_reads - Buffer pool asynchronous XDA data reads
-- POOL_ASYNC_XDA_READ_REQS	BIGINT	pool_async_xda_read_reqs - Buffer pool asynchronous XDA read requests
-- POOL_ASYNC_XDA_WRITES	BIGINT	pool_async_xda_writes - Buffer pool asynchronous XDA data writes
-- VECTORED_IOS	BIGINT	vectored_ios - Number of vectored IO requests
-- PAGES_FROM_VECTORED_IOS	BIGINT	pages_from_vectored_ios - Total number of pages read by vectored IO
-- BLOCK_IOS	BIGINT	block_ios - Number of block IO requests
-- PAGES_FROM_BLOCK_IOS	BIGINT	pages_from_block_ios - Total number of pages read by block IO
-- UNREAD_PREFETCH_PAGES	BIGINT	unread_prefetch_pages - Unread prefetch pages
-- FILES_CLOSED	BIGINT	files_closed - Database files closed
-- TBSP_STATE	VARCHAR(256)	tablespace_state - Table space state
-- TBSP_USED_PAGES	BIGINT	tablespace_used_pages - Used pages in table space
-- TBSP_FREE_PAGES	BIGINT	tablespace_free_pages - Free pages in table space
-- TBSP_USABLE_PAGES	BIGINT	tablespace_usable_pages - Usable pages in table space
-- TBSP_TOTAL_PAGES	BIGINT	tablespace_total_pages - Total pages in table space
-- TBSP_PENDING_FREE_PAGES	BIGINT	tablespace_pending_free_pages - Pending free pages in table space
-- TBSP_PAGE_TOP	BIGINT	tablespace_page_top - Table space high watermark
-- TBSP_MAX_PAGE_TOP	BIGINT	tbsp_max_page_top - Maximum table space page high watermark
-- RECLAIMABLE_SPACE_ENABLED	SMALLINT	reclaimable_space_enabled - Reclaimable space enabled indicator
-- AUTO_STORAGE_HYBRID	SMALLINT	auto_storage_hybrid - Hybrid automatic storage table space indicator
-- TBSP_PATHS_DROPPED	SMALLINT	tablespace_paths_dropped - Table space using dropped path
-- DBPARTITIONNUM	SMALLINT	In a partitioned database environment, this is the numeric identifier for the database member. For DB2® Enterprise Server Edition and in a DB2 pureScale® environment, this value is 0.
-- POOL_ASYNC_READ_TIME	BIGINT	pool_async_read_time - Buffer pool asynchronous read time .
-- POOL_ASYNC_WRITE_TIME	BIGINT	pool_async_write_time - Buffer pool asynchronous write time .
-- TBSP_TRACKMOD_STATE	VARCHAR(32)	tbsp_trackmod_state - Table space trackmod state one of: CLEAN, DIRTY, ININCREMENTAL, READFULL, READINCREMENTAL, UNAVAILABLE
-------------------------------------------------------
SELECT
 A.TBSP_NAME
,A.TBSP_ID
,A.MEMBER
,A.TBSP_TYPE
,A.TBSP_CONTENT_TYPE
,A.TBSP_PAGE_SIZE
,A.TBSP_EXTENT_SIZE	
,A.TBSP_PREFETCH_SIZE
,A.TBSP_CUR_POOL_ID	
,A.TBSP_NEXT_POOL_ID
,A.FS_CACHING
,A.TBSP_REBALANCER_MODE	
,A.TBSP_USING_AUTO_STORAGE	
,A.TBSP_AUTO_RESIZE_ENABLED	
,A.DIRECT_READS	
,A.DIRECT_READ_REQS
,A.DIRECT_WRITES	
,A.DIRECT_WRITE_REQS
,A.POOL_DATA_L_READS
,A.POOL_TEMP_DATA_L_READS
,A.POOL_XDA_L_READS	
,A.POOL_TEMP_XDA_L_READS	
,A.POOL_INDEX_L_READS	
,A.POOL_TEMP_INDEX_L_READS	
,A.POOL_DATA_P_READS	
,A.POOL_TEMP_DATA_P_READS	
,A.POOL_XDA_P_READS
,A.POOL_TEMP_XDA_P_READS
,A.POOL_INDEX_P_READS
,A.POOL_TEMP_INDEX_P_READS
,A.POOL_DATA_WRITES
,A.POOL_XDA_WRITES
,A.POOL_INDEX_WRITES
,A.DIRECT_READ_TIME	
,A.DIRECT_WRITE_TIME
,A.POOL_READ_TIME
,A.POOL_WRITE_TIME
,A.POOL_ASYNC_DATA_READS
,A.POOL_ASYNC_DATA_READ_REQS
,A.POOL_ASYNC_DATA_WRITES
,A.POOL_ASYNC_INDEX_READS
,A.POOL_ASYNC_INDEX_READ_REQS
,A.POOL_ASYNC_INDEX_WRITES
,A.POOL_ASYNC_XDA_READS
,A.POOL_ASYNC_XDA_READ_REQS
,A.POOL_ASYNC_XDA_WRITES
,A.VECTORED_IOS
,A.PAGES_FROM_VECTORED_IOS
,A.BLOCK_IOS
,A.PAGES_FROM_BLOCK_IOS
,A.UNREAD_PREFETCH_PAGES
,A.FILES_CLOSED
,A.TBSP_STATE
,A.TBSP_USED_PAGES
,A.TBSP_FREE_PAGES
,A.TBSP_USABLE_PAGES
,A.TBSP_TOTAL_PAGES
,A.TBSP_PENDING_FREE_PAGES
,A.TBSP_PAGE_TOP
,A.TBSP_MAX_PAGE_TOP
,A.RECLAIMABLE_SPACE_ENABLED
,A.AUTO_STORAGE_HYBRID
,A.TBSP_PATHS_DROPPED
,A.DBPARTITIONNUM
,A.POOL_ASYNC_READ_TIME
,A.POOL_ASYNC_WRITE_TIME
,A.TBSP_TRACKMOD_STATE
FROM TABLE(MON_GET_TABLESPACE('',-2)) AS A
WHERE 1=1
ORDER BY A.pool_data_p_reads DESC
--ORDER BY A.TBSP_NAME, A.MEMBER
;

-------------------------------------------------------
-- §120_06_01 MON_GET_TABLESPACE: tbs les plus lus 
-------------------------------------------------------
SELECT varchar(tbsp_name, 30) as tbsp_name, 
                  member, 
                  tbsp_type, 
                  pool_data_p_reads 
FROM TABLE(MON_GET_TABLESPACE('',-2)) AS A 
ORDER BY A.pool_data_p_reads DESC;

-------------------------------------------------------
-- §120_06_02 MON_GET_TABLESPACE: tbs avec réduction HWM possible par LOWER HIGH WATER MARK 
-------------------------------------------------------
SELECT varchar(tbsp_name, 30) as tbsp_name, 
                  member, 
                  tbsp_type, 
                  RECLAIMABLE_SPACE_ENABLED 
FROM TABLE(MON_GET_TABLESPACE('',-2)) AS t 
WHERE RECLAIMABLE_SPACE_ENABLED = 1
ORDER BY tbsp_name;

-------------------------------------------------------
-- §120_06_03 MON_GET_TABLESPACE: utilisation FILE SYSTEM CACHING
-------------------------------------------------------
SELECT 
  varchar(tbsp_name, 30) as tbsp_name 
 ,tbsp_type 
 ,TBSP_CONTENT_TYPE
 ,FS_CACHING 
FROM TABLE(MON_GET_TABLESPACE('',-2)) AS t 
WHERE 1 = 1
ORDER BY TBSP_CONTENT_TYPE, tbsp_name;

-------------------------------------------------------
-- §120_06_04 MON_GET_TABLESPACE: TABLESPACE LONG sans FS CACHING
-------------------------------------------------------
SELECT 
A.TABSCHEMA, A.TABNAME, 
A.TBSPACE, A.INDEX_TBSPACE, A.LONG_TBSPACE,
B.FS_CACHING 
FROM SYSCAT.TABLES A
INNER JOIN TABLE(MON_GET_TABLESPACE('',-2)) B
ON A.LONG_TBSPACE = B.tbsp_name
WHERE LONG_TBSPACE IS NOT NUll
AND B.FS_CACHING <> 0
;

select count(*) from siebel .s_user;
--ALTER TABLESPACE SIEBEL_TS_LONG FILE SYSTEM CACHING;
CALL SYSPROC.ADMIN_MOVE_TABLE('SIEBEL', 'S_USER', 'SIEBEL_TS_DATA_8K', 'SIEBEL_TS_INDX01', 'SIEBEL_TS_DATA_8K', '', '', '', '', '', 'MOVE');

-------------------------------------------------------
-- §120_06_04 MON_GET_TABLESPACE: tablespace state
-------------------------------------------------------
--   BACKUP_IN_PROGRESS
--   BACKUP_PENDING
--   DELETE_PENDING
--   DISABLE_PENDING
--   DROP_PENDING
--   LOAD_IN_PROGRESS
--   LOAD_PENDING
--   MOVE_IN_PROGRESS
--   NORMAL
--   OFFLINE
--   PSTAT_CREATION
--   PSTAT_DELETION
--   QUIESCED_EXCLUSIVE
--   QUIESCED_SHARE
--   QUIESCED_UPDATE
--   REBAL_IN_PROGRESS
--   REDIST_IN_PROGRESS
--   REORG_IN_PROGRESS
--   RESTORE_IN_PROGRESS
--   RESTORE_PENDING
--   ROLLFORWARD_IN_PROGRESS
--   ROLLFORWARD_PENDING
--   STORDEF_ALLOWED
--   STORDEF_CHANGED
--   STORDEF_FINAL_VERSION
--   STORDEF_PENDING
--   SUSPEND_WRITE
-------------------------------------------------------
SELECT 
  varchar(tbsp_name, 30) as tbsp_name 
 ,tbsp_type 
 ,TBSP_CONTENT_TYPE
 ,TBSP_STATE
FROM TABLE(MON_GET_TABLESPACE('',-2)) AS t 
WHERE 1 = 1
and tbsp_name = 'CEDW_REDWSMA1_D' 
--and  TBSP_STATE <> 'NORMAL' -- BACKUP_IN_PROGRESS BACKUP_PENDING
--and  TBSP_STATE not in ( 'NORMAL',  'BACKUP_IN_PROGRESS') 
ORDER BY tbsp_name;




