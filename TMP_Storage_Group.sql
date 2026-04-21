
CREATE TEMPORARY TABLESPACE "TSTMPSYSPS321" IN DATABASE PARTITION GROUP IBMTEMPGROUP
         PAGESIZE 32768 MANAGED BY AUTOMATIC STORAGE
         USING STOGROUP "TEMP_SG"
         EXTENTSIZE 8
         PREFETCHSIZE 32
         BUFFERPOOL "BP32TMP"
         OVERHEAD INHERIT
         TRANSFERRATE INHERIT
         FILE SYSTEM CACHING
         DROPPED TABLE RECOVERY OFF;
GRANT USE OF TABLESPACE TSTMPSYSPS321 TO PUBLIC;


select * 
FROM SYSCAT.STOGROUPS
FOR FETCH ONLY WITH UR;

GRANT USE OF TABLESPACE TMPUSR04 TO PUBLIC;
GRANT USE OF TABLESPACE TMPUSR32 TO PUBLIC;
GRANT USE OF TABLESPACE SYSTOOLSTMPSPACE TO PUBLIC;


-------------------------------------------------------
-- §16_11 STORAGE GROUP SYSCAT.STOGROUPS SYSCAT.TABLESPACES : check storage group / tablespace 
-------------------------------------------------------
SELECT 
B.SGNAME 
,a.TBSPACE
,a.TBSPACETYPE
,a.DATATYPE
,a.PAGESIZE
FROM SYSCAT.TABLESPACES A
LEFT OUTER JOIN SYSCAT.STOGROUPS B ON (A.SGID = B.SGID)
WHERE 1=1 
--and B.SGNAME <> 'IBMSTOGROUP'
and a.TBSPACETYPE <> 'D'
--and a.DATATYPE = 'U' 
order by B.SGNAME, a.TBSPACETYPE, a.TBSPACE
FOR FETCH ONLY WITH UR;

------------------------------------------------
CREATE BUFFERPOOL BP16 SIZE AUTOMATIC PAGESIZE 16K;

-------------------------------------------------------
RENAME STOGROUP TEMP_SG TO TEMP_SG1;

CREATE STOGROUP TEMP_SG ON 
'/db2/LMEXP00/temp1',
'/db2/LMEXP00/temp2',
'/db2/LMEXP00/temp3'
;

CREATE BUFFERPOOL "BP16" SIZE AUTOMATIC PAGESIZE 16k;

CREATE TEMPORARY TABLESPACE TMPSYS16 IN DATABASE PARTITION GROUP IBMTEMPGROUP
         PAGESIZE 16k MANAGED BY AUTOMATIC STORAGE
         USING STOGROUP TEMP_SG
         EXTENTSIZE 16
         BUFFERPOOL BP16
         OVERHEAD INHERIT
         TRANSFERRATE INHERIT
         FILE SYSTEM CACHING
         DROPPED TABLE RECOVERY OFF;

CREATE TEMPORARY TABLESPACE TMPSYS32 IN DATABASE PARTITION GROUP IBMTEMPGROUP
         PAGESIZE 32k MANAGED BY AUTOMATIC STORAGE
         USING STOGROUP TEMP_SG
         EXTENTSIZE 4
         BUFFERPOOL BP32
         OVERHEAD INHERIT
         TRANSFERRATE INHERIT
         FILE SYSTEM CACHING
         DROPPED TABLE RECOVERY OFF;

CREATE USER TEMPORARY TABLESPACE TMPUSR32 IN DATABASE PARTITION GROUP IBMDEFAULTGROUP
         PAGESIZE 32k MANAGED BY AUTOMATIC STORAGE
         USING STOGROUP TEMP_SG
         EXTENTSIZE 4
         BUFFERPOOL BP32
         OVERHEAD INHERIT
         TRANSFERRATE INHERIT
         FILE SYSTEM CACHING
         DROPPED TABLE RECOVERY OFF;

DROP TABLESPACE SYSTOOLSTMPSPACE;
CREATE USER TEMPORARY TABLESPACE SYSTOOLSTMPSPACE IN IBMCATGROUP 
  MANAGED BY AUTOMATIC STORAGE USING STOGROUP TEMP_SG
  EXTENTSIZE 4
;

DROP TABLESPACE USERTEMP;
DROP TABLESPACE TEMPSPACE1;
DROP TABLESPACE TEMP32 ;

DROP STOGROUP TEMP_SG1;

-------------------------------------------------------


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
--              For DMS, this element represents the page number of the first free extent following the last allocated extent of a table space. 
--              Note that this is not really a "high watermark", but rather a "current watermark", since the value can decrease. For SMS, this is not applicable.
-- TBSP_MAX_PAGE_TOP	BIGINT	tbsp_max_page_top - Maximum table space page high watermark
--              The highest allocated page number for a DMS table space since the database was activated.
-- RECLAIMABLE_SPACE_ENABLED	SMALLINT	reclaimable_space_enabled - Reclaimable space enabled indicator
-- AUTO_STORAGE_HYBRID	SMALLINT	auto_storage_hybrid - Hybrid automatic storage table space indicator
-- TBSP_PATHS_DROPPED	SMALLINT	tablespace_paths_dropped - Table space using dropped path
-- DBPARTITIONNUM	SMALLINT	In a partitioned database environment, this is the numeric identifier for the database member. For DB2Â® Enterprise Server Edition and in a DB2 pureScaleÂ® environment, this value is 0.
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
-- TBSP_CONTENT_TYPE	VARCHAR(10)	tablespace_content_type - Table space content type. and is one of: ANY, LARGE, SYSTEMP, USRTEMP
AND TBSP_CONTENT_TYPE IN ('SYSTEMP', 'USRTEMP') 
--ORDER BY A.pool_data_p_reads DESC
ORDER BY A.TBSP_NAME, A.MEMBER
FOR FETCH ONLY WITH UR;


