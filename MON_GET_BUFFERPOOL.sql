-----------------------------------------------------
-- §110_40 07 PD_GET_DIAG_HIST / recherche dernier redémarrage instance ou activation explicite de base => application des métriques MON_*
-----------------------------------------------------
SELECT 
T.* 
--OBJNAME, TIMESTAMP, IMPACT, SUBSTR(MSG,1, 50) AS MSG 
  FROM TABLE (PD_GET_DIAG_HIST( 'MAIN', 'E', '', NULL, NULL) ) AS T 
WHERE 1=1
AND (T.PROCESS_NAME = 'db2star2' 
     OR FULLREC LIKE '% ACTIVATED%' ) -- recherche si base activée explicitement
ORDER BY TIMESTAMP DESC
FETCH FIRST 100 ROWS ONLY;
----------------------------------------------------------------------------------------------

--------------------------------------------------------------------
-- §120_20 00 MON_GET_BUFFERPOOL:  table function returns monitor metrics for one or more buffer pools.
---------------------------------------------------------------------
-- BP_NAME Buffer pool name
-- MEMBER Database member
-- AUTOMATIC Buffer pool automatic 0 / 1
-- DIRECT_READS Direct reads from database
-- DIRECT_READ_REQS Direct read requests
-- DIRECT_WRITES Direct writes to database
-- DIRECT_WRITE_REQS Direct write requests
-- POOL_DATA_L_READS Buffer pool data logical reads
-- POOL_TEMP_DATA_L_READS Buffer pool temporary data logical reads
-- POOL_XDA_L_READS Buffer pool XDA data logical reads
-- POOL_TEMP_XDA_L_READS Buffer pool temporary XDA data logical reads
-- POOL_INDEX_L_READS Buffer pool index logical reads
-- POOL_TEMP_INDEX_L_READS Buffer pool temporary index logical reads
-- POOL_DATA_P_READS Buffer pool data physical reads
-- POOL_TEMP_DATA_P_READS Buffer pool temporary data physical reads
-- POOL_XDA_P_READS Buffer pool XDA data physical reads
-- POOL_TEMP_XDA_P_READS Buffer pool temporary XDA data physical reads
-- POOL_INDEX_P_READS Buffer pool index physical reads
-- POOL_TEMP_INDEX_P_READS Buffer pool temporary index physical reads
-- POOL_DATA_WRITES Buffer pool data writes
-- POOL_XDA_WRITES Buffer pool XDA data writes
-- POOL_INDEX_WRITES Buffer pool index writes
-- DIRECT_READ_TIME Direct read time
-- DIRECT_WRITE_TIME Direct write time
-- POOL_READ_TIME Total buffer pool physical read time
-- POOL_WRITE_TIME Total buffer pool physical write time
-- POOL_ASYNC_DATA_READS Buffer pool asynchronous data reads
-- POOL_ASYNC_DATA_READ_REQS Buffer pool asynchronous read requests
-- POOL_ASYNC_DATA_WRITES Buffer pool asynchronous data writes
-- POOL_ASYNC_INDEX_READS Buffer pool asynchronous index reads
-- POOL_ASYNC_INDEX_READ_REQS Buffer pool asynchronous index read requests
-- POOL_ASYNC_INDEX_WRITES Buffer pool asynchronous index writes
-- POOL_ASYNC_XDA_READS Buffer pool asynchronous XDA data reads
-- POOL_ASYNC_XDA_READ_REQS Buffer pool asynchronous XDA read requests
-- POOL_ASYNC_XDA_WRITES Buffer pool asynchronous XDA data writes
-- POOL_NO_VICTIM_BUFFER Buffer pool no victim buffers
-- POOL_LSN_GAP_CLNS Buffer pool log space cleaners triggered
-- POOL_DRTY_PG_STEAL_CLNS Buffer pool victim page cleaners triggered
-- POOL_DRTY_PG_THRSH_CLNS Buffer pool threshold cleaners triggered
-- VECTORED_IOS Number of vectored IO requests
-- PAGES_FROM_VECTORED_IOS Total number of pages read by vectored IO
-- BLOCK_IOS Number of block IO requests
-- PAGES_FROM_BLOCK_IOS Total number of pages read by block IO
-- UNREAD_PREFETCH_PAGES Unread prefetch pages
-- FILES_CLOSED Database files closed
-- POOL_ASYNC_READ_TIME Buffer Pool Asynchronous Read Time monitor element
-- POOL_ASYNC_WRITE_TIME Buffer pool asynchronous write time monitor element
-- BP_CUR_BUFFSZ  Current Size of Buffer Pool monitor element
---------------------------------------------------------------------
SELECT
 A.BP_NAME
,A.MEMBER
,A.AUTOMATIC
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
,A.POOL_NO_VICTIM_BUFFER
,A.POOL_LSN_GAP_CLNS
,A.POOL_DRTY_PG_STEAL_CLNS
,A.POOL_DRTY_PG_THRSH_CLNS
,A.VECTORED_IOS
,A.PAGES_FROM_VECTORED_IOS
,A.BLOCK_IOS
,A.PAGES_FROM_BLOCK_IOS
,A.UNREAD_PREFETCH_PAGES
,A.FILES_CLOSED
,A.POOL_ASYNC_READ_TIME
,A.POOL_ASYNC_WRITE_TIME
,A.BP_CUR_BUFFSZ
 FROM TABLE(MON_GET_BUFFERPOOL('',-2)) AS A
 WHERE 1=1
 --AND A.AUTOMATIC = 1
 ORDER BY A.BP_NAME
 ;


--db2 "SELECT A.BP_NAME, A.AUTOMATIC FROM TABLE(MON_GET_BUFFERPOOL('',-2)) AS A ORDER BY A.BP_NAME"

---------------------------------------------------------------------
-- §120_20 01 MON_GET_BUFFERPOOL Compute the buffer pool hit ratio.
---------------------------------------------------------------------
WITH CTE1 AS (
    SELECT bp_name,
           pool_data_l_reads + pool_temp_data_l_reads +
           pool_index_l_reads + pool_temp_index_l_reads +
           pool_xda_l_reads + pool_temp_xda_l_reads as logical_reads,
           pool_data_p_reads + pool_temp_data_p_reads +
           pool_index_p_reads + pool_temp_index_p_reads +
           pool_xda_p_reads + pool_temp_xda_p_reads as physical_reads,
           member
    FROM TABLE(MON_GET_BUFFERPOOL('',-2)) AS CTE1)
   SELECT
    VARCHAR(bp_name,20) AS bp_name,
    B.PAGESIZE,
    logical_reads,
    physical_reads,
    CASE WHEN logical_reads > 0
     THEN DEC((1 - (FLOAT(physical_reads) / FLOAT(logical_reads))) * 100,5,2)
     ELSE NULL
    END AS HIT_RATIO,
    member
   FROM CTE1
   INNER JOIN SYSCAT.BUFFERPOOLS B
   ON (CTE1.BP_NAME = B.BPNAME)
   ORDER BY B.PAGESIZE, CTE1.BP_NAME
   ;
   
 ---------------------------------------------------------------------
-- §120_20 20 MON_GET_BUFFERPOOL * SYSCAT.BUFFERPOOLS
---------------------------------------------------------------------
SELECT
 B.BPNAME
,B.BUFFERPOOLID
,B.DBPGNAME
,B.NPAGES
,B.PAGESIZE
,B.NUMBLOCKPAGES
,B.BLOCKSIZE
,A.MEMBER
,A.AUTOMATIC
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
,A.POOL_NO_VICTIM_BUFFER
,A.POOL_LSN_GAP_CLNS
,A.POOL_DRTY_PG_STEAL_CLNS
,A.POOL_DRTY_PG_THRSH_CLNS
,A.VECTORED_IOS
,A.PAGES_FROM_VECTORED_IOS
,A.BLOCK_IOS
,A.PAGES_FROM_BLOCK_IOS
,A.UNREAD_PREFETCH_PAGES
,A.FILES_CLOSED
,A.POOL_ASYNC_READ_TIME
,A.POOL_ASYNC_WRITE_TIME
,A.BP_CUR_BUFFSZ
 FROM TABLE(MON_GET_BUFFERPOOL('',-2)) AS A
 INNER JOIN SYSCAT.BUFFERPOOLS B
 ON (A.BP_NAME = B.BPNAME)
 WHERE 1=1
 ORDER BY A.BP_NAME
 ;   

---------------------------------------------------------------------
-- §15_01_00 SYSCAT.BUFFERPOOLS
---------------------------------------------------------------------
-- BPNAME Name of the buffer pool.
-- BUFFERPOOLID  Identifier for the buffer pool.
-- DBPGNAME Name of the database partition group (the null value if the buffer pool exists on all database partitions in the database).
-- NPAGES    Default number of pages in this buffer pool on database partitions in this database partition group.
-- PAGESIZE   Page size for this buffer pool on database partitions in this database partition group.
-- NUMBLOCKPAGES   Number of pages of the buffer pool that are to be in a block-based area. A block-based area of the buffer pool is only used by prefetchers doing a sequential prefetch.
-- BLOCKSIZE   Number of pages in a block.
-- NGNAME Name of the database partition group (the null value if the buffer pool exists on all database partitions in the database).
---------------------------------------------------------------------
SELECT  
 A.BPNAME
,A.BUFFERPOOLID
,A.DBPGNAME
,A.NPAGES
,A.PAGESIZE
,bigint(A.NPAGES) * A.PAGESIZE /(1024*1024) AS SIZE_BP_MO
,A.NUMBLOCKPAGES
,A.BLOCKSIZE
,A.NGNAME
FROM SYSCAT.BUFFERPOOLS A
WHERE 1=1
ORDER BY A.PAGESIZE, A.BPNAME
;

---------------------------------------------------------------------
-- §11_01 05 SYSCAT.BUFFERPOOLS * SYSCAT.TABLESPACES : utilisation des BP dans les TBS
---------------------------------------------------------------------
SELECT  
 A.BPNAME
,A.BUFFERPOOLID
,A.DBPGNAME
,A.NPAGES
,A.PAGESIZE
,A.NUMBLOCKPAGES
,A.BLOCKSIZE
,A.NGNAME
,B.TBSPACE
,B.TBSPACETYPE	
,B.DATATYPE	
,B.PAGESIZE		
FROM SYSCAT.BUFFERPOOLS A
LEFT OUTER JOIN SYSCAT.TABLESPACES B
ON A.BUFFERPOOLID = B.BUFFERPOOLID
WHERE 1=1
--AND B.TBSPACE IS NULL -- BP inutilisés
ORDER BY A.PAGESIZE, A.BPNAME
;

---------------------------------------------------------------------
-- §11_01 07 SYSCAT.BUFFERPOOLS * SYSCAT.TABLESPACES * SYSCAT.TABLES: 
---------------------------------------------------------------------
SELECT  
 A.BPNAME
,A.BUFFERPOOLID
,A.DBPGNAME
,A.NPAGES
,A.PAGESIZE
,A.NUMBLOCKPAGES
,A.BLOCKSIZE
,A.NGNAME
,B.TBSPACE
,B.TBSPACETYPE	
,B.DATATYPE	
,B.PAGESIZE
,C.TABSCHEMA
,C.TABNAME
,C.CARD		
FROM SYSCAT.BUFFERPOOLS A
LEFT OUTER JOIN SYSCAT.TABLESPACES B
ON A.BUFFERPOOLID = B.BUFFERPOOLID
LEFT OUTER JOIN SYSCAT.TABLES C
ON (B.TBSPACE = C.TBSPACE
OR B.TBSPACE = C.INDEX_TBSPACE
OR B.TBSPACE = C.LONG_TBSPACE
)
WHERE 1=1
--AND B.TBSPACE IS NULL -- BP inutilisés
--AND A.BPNAME = 'BP8K'
--AND C.TYPE = 'T'
AND B.DATATYPE = 'T'  -- tbs temp	
ORDER BY A.PAGESIZE, A.BPNAME
;


---------------------------------------------------------------------
-- supression des TBS inutilisés
---------------------------------------------------------------------
SELECT  
'DROP TABLESPACE ' ||  A.TBSPACE || ';'
FROM SYSCAT.TABLESPACES A
LEFT OUTER JOIN SYSCAT.TABLES B
ON (A.TBSPACE = B.TBSPACE
OR A.TBSPACE = B.INDEX_TBSPACE
OR A.TBSPACE = B.LONG_TBSPACE
)
WHERE 1=1
AND A.DATATYPE IN ('A', 'L')
AND B.TABNAME IS NULL
ORDER BY A.TBSPACE;

---------------------------------------------------------------------
-- supression des BP inutilisés
---------------------------------------------------------------------
SELECT  
'DROP BUFFERPOOL ' ||  A.BPNAME || ';'
FROM SYSCAT.BUFFERPOOLS A
LEFT OUTER JOIN SYSCAT.TABLESPACES B
ON A.BUFFERPOOLID = B.BUFFERPOOLID
WHERE 1=1
AND B.TBSPACE IS NULL -- BP inutilisés
ORDER BY A.BPNAME;

---------------------------------------------------------------------
-- Mise en automatic des BP 
---------------------------------------------------------------------
SELECT
'ALTER BUFFERPOOL ' ||  A.BP_NAME || ' SIZE AUTOMATIC;'
 FROM TABLE(MON_GET_BUFFERPOOL('',-2)) AS A
 WHERE 1=1
 AND A.BP_NAME NOT LIKE 'IBMSYSTEMBP%'
 AND A.AUTOMATIC = 0;

-- liste des BP 
select substr(b.bpname, 1, 30), b.bufferpoolid, b.pagesize
from SYSCAT.BUFFERPOOLS b
where 1 = 1
-- and b.bpname like 'CMWD_REF%'
ORDER BY b.bpname
FOR FETCH ONLY;
 
-- liste des BP par tablespaces
select 
 a.TBSPACE
--,a.OWNER
--,a.OWNERTYPE	
--,a.CREATE_TIME
--,a.TBSPACEID		
,a.TBSPACETYPE	
,a.DATATYPE	
--,a.EXTENTSIZE
--,a.PREFETCHSIZE
--,a.OVERHEAD	 	
--,a.TRANSFERRATE
,a.PAGESIZE		
,a.DBPGNAME		
,b.BPNAME
--,a.DROP_RECOVERY
--,a.REMARKS	
FROM SYSCAT.TABLESPACES A
INNER JOIN SYSCAT.BUFFERPOOLS B
ON (a.bufferpoolid = b.bufferpoolid)
WHERE  1 = 1 
--AND DATATYPE = 'U' 
AND b.BPNAME = 'IBMDEFAULTBP'
ORDER BY TBSPACE
for fetch only;
; 

-- Répartition des tbs dans les BP avec partitions
select
count(*) as nb_tbs
 --a.TBSPACE
,a.TBSPACETYPE	
,a.DATATYPE	
,a.DBPGNAME		
,b.BPNAME
FROM SYSCAT.TABLESPACES A
INNER JOIN SYSCAT.BUFFERPOOLS B
ON (a.bufferpoolid = b.bufferpoolid)
WHERE  1 = 1 
--AND DATATYPE = 'U' 
--AND DBPGNAME = 'DPG_00_00'
GROUP BY b.BPNAME, a.TBSPACETYPE, a.DATATYPE, a.DBPGNAME	
ORDER BY b.BPNAME, a.TBSPACETYPE, a.DATATYPE, a.DBPGNAME	 
for fetch only;
; 
 
-- Répartition des tbs dans les BP sans partition
select
count(*) as nb_tbs
 ,a.TBSPACETYPE	
,a.DATATYPE	
,b.BPNAME
FROM SYSCAT.TABLESPACES A
INNER JOIN SYSCAT.BUFFERPOOLS B
ON (a.bufferpoolid = b.bufferpoolid)
WHERE  1 = 1 
--AND DATATYPE = 'U' 
--AND DBPGNAME = 'DPG_00_00'
GROUP BY a.TBSPACETYPE, a.DATATYPE, b.BPNAME	
ORDER BY a.TBSPACETYPE, a.DATATYPE, b.BPNAME	 
for fetch only;
; 
  
-- Répartition des tbs dans les BP par datatype
select
count(*) as nb_tbs
,a.DATATYPE	
,b.BPNAME
,b.PAGESIZE		
FROM SYSCAT.TABLESPACES A
INNER JOIN SYSCAT.BUFFERPOOLS B
ON (a.bufferpoolid = b.bufferpoolid)
WHERE  1 = 1 
--AND DATATYPE = 'U' 
--AND DBPGNAME = 'DPG_00_00'
GROUP BY a.DATATYPE, b.BPNAME, b.PAGESIZE		
ORDER BY a.DATATYPE, b.BPNAME	 
for fetch only;
;  
 
---------------------------------------------------------
-- les vues administratives SYSIBMADM capturent les données des moniteurs => remettre à 0
-- db2 get monitor switches
-- db2 update monitor switches using BUFFERPOOL OFF
-- db2 reset monitor ALL
-- db2 update monitor switches using BUFFERPOOL ON
---------------------------------------------------------
-- §11_10 20 BUFFERPOOL: vue administrative SYSIBMADM.BP_READ_IO performances BP
---------------------------------------------------------
-- SNAPSHOT_TIMESTAMP	snapshot_timestamp - Snapshot timestamp monitor element
-- BP_NAME		bp_name - Buffer pool name
-- TOTAL_PHYSICAL_READS		Total physical reads.
-- AVERAGE_READ_TIME_MS	Average read time in milliseconds.
-- TOTAL_ASYNC_READS		Total asynchronous reads.
-- AVERAGE_ASYNC_READ_TIME_MS		Average asynchronous read time in milliseconds.
-- TOTAL_SYNC_READS		Total synchronous reads.
-- AVERAGE_SYNC_READ_TIME_MS		Average synchronous read time in milliseconds.
-- PERCENT_SYNC_READS		Percentage of pages read synchronously without prefetching. 
-- 	If many of the applications are reading data synchronously without prefetching then the system might not be tuned optimally.
-- ASYNC_NOT_READ_PERCENT		Percentage of pages read asynchronously from disk, but never accessed by a query. 
-- 	If too many pages are read asynchronously from disk into the bufferpool, 
-- 	but no query ever accesses those pages, then the prefetching might degrade performance.
-- DBPARTITIONNUM		The database partition from which the data was retrieved for this row.
---------------------------------------------------------
SELECT 
 A.SNAPSHOT_TIMESTAMP
,A.BP_NAME
,A.TOTAL_PHYSICAL_READS
,A.AVERAGE_READ_TIME_MS
,A.TOTAL_ASYNC_READS
,A.AVERAGE_ASYNC_READ_TIME_MS
,A.TOTAL_SYNC_READS
,A.AVERAGE_SYNC_READ_TIME_MS
,A.PERCENT_SYNC_READS
,A.ASYNC_NOT_READ_PERCENT
,A.DBPARTITIONNUM
FROM SYSIBMADM.BP_READ_IO A
ORDER BY DBPARTITIONNUM, A.BP_NAME;
 
 
 
 







   