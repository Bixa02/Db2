-----------------------------------------------------------------------------
-- §110_08 00 table function 9.7 MON_GET_CONTAINER: returns monitor metrics for one or more table space containers.
-----------------------------------------------------------------------------
-- TBSP_NAME	Table space name
-- TBSP_ID	 Table space identification
-- CONTAINER_NAME	 Container name
-- CONTAINER_ID Container identification
-- MEMBER	Database member
-- CONTAINER_TYPE	 Container type This is a text identifier based on the defines in sqlutil.h and is one of:
-- 	DISK_EXTENT_TAG
-- 	DISK_PAGE_TAG
-- 	FILE_EXTENT_TAG
-- 	FILE_PAGE_TAG
-- 	PATH
-- STRIPE_SET	 The stripe set that a container belongs to.
-- DIRECT_READS	 Direct reads from database : The number of read operations that do not use the buffer pool.
-- DIRECT_WRITES	Direct writes to database: The number of write operations that do not use the buffer pool.
-- DIRECT_READ_TIME	Direct read time: The elapsed time required to perform the direct reads. This value is given in milliseconds.
-- DIRECT_WRITE_TIME	 Direct write time 
-- PAGES_READ	Number of pages read
-- PAGES_WRITTEN	 Number of pages written
-- VECTORED_IOS	 Number of vectored IO requests: The number of vectored I/O requests. More specifically, the number of times DB2® performs sequential prefetching of pages into the page area of the buffer pool.
-- PAGES_FROM_VECTORED_IOS		Total number of pages read by vectored IO
-- BLOCK_IOS		 Number of block IO requests: The number of block I/O requests. More specifically, the number of times DB2® performs sequential prefetching of pages into the block area of the buffer pool.
-- PAGES_FROM_BLOCK_IOS	 Total number of pages read by block IO
-- POOL_READ_TIME	 Total buffer pool physical read time:Indicates the total amount of time spent reading in data and index pages from the table space containers (physical) for all types of table spaces. This value is given in milliseconds.
-- POOL_WRITE_TIME	 Total buffer pool physical write time
-- TOTAL_PAGES	 Total pages in container
-- USABLE_PAGES	 Usable pages in container
-- ACCESSIBLE		Accessibility of container
-- FS_ID	 Unique file system identification number: unique identification number provided by the operating system for a file system 
-- FS_TOTAL_SIZE	Total size of a file system
-- FS_USED_SIZE	Amount of space used on a file system
-----------------------------------------------------------------------------
SELECT
 A.TBSP_NAME
,A.TBSP_ID
,A.CONTAINER_NAME
,A.CONTAINER_ID
,A.MEMBER
,A.CONTAINER_TYPE
,A.STRIPE_SET
,A.DIRECT_READS
,A.DIRECT_WRITES
,A.DIRECT_READ_TIME
,A.DIRECT_WRITE_TIME
,A.PAGES_READ
,A.PAGES_WRITTEN
,A.VECTORED_IOS
,A.PAGES_FROM_VECTORED_IOS
,A.BLOCK_IOS
,A.PAGES_FROM_BLOCK_IOS
,A.POOL_READ_TIME
,A.POOL_WRITE_TIME
,A.TOTAL_PAGES
,A.USABLE_PAGES
,A.ACCESSIBLE
,A.FS_ID
,A.FS_TOTAL_SIZE
,A.FS_USED_SIZE
,CASE WHEN fs_total_size > 0 
            THEN DEC(100*(FLOAT(fs_used_size)/FLOAT(fs_total_size)),5,2) 
            ELSE DEC(-1,5,2) 
      END as utilization 
FROM TABLE(MON_GET_CONTAINER('',-2)) AS A 
WHERE 1=1
--AND A.ACCESSIBLE = 0 -- container non accessible
ORDER BY TBSP_NAME
;