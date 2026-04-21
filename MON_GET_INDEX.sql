
---------------------------------------------------------------------------------
-- §110_09 00 table function 9.7 MON_GET_INDEX: returns metrics for indexes.
-- ex recherche indexs les plus utilisés ou inutilisés (depuis la dernière activation)
---------------------------------------------------------------------------------
-- TABSCHEMA Table schema name
-- TABNAME Table name
-- IID SMALLINT Index identifier
-- MEMBER Database member
-- DATA_PARTITION_ID Data partition identifier. If index is not partitioned, NULL is returned.
-- NLEAF Number of leaf pages
-- NLEVELS Number of index levels
-- INDEX_SCANS Index scans
-- INDEX_ONLY_SCANS Index-only scans: Index-only scans occur when the results of scan was satisfied by access to the index only.
-- KEY_UPDATES BIGINT Key updates
-- INCLUDE_COL_UPDATES Include column updates
-- PSEUDO_DELETES Pseudo deletes: The number of keys that have been marked pseudo deleted.
-- DEL_KEYS_CLEANED Pseudo deleted keys cleaned: Number of pseudo deleted keys that have been cleaned.
-- ROOT_NODE_SPLITS Root node splits: Number of times the root node of the index was split during an insert operation.
-- INT_NODE_SPLITS BIGINT Intermediate node splits
-- BOUNDARY_LEAF_NODE_SPLITS Boundary leaf node splits
-- NONBOUNDARY_LEAF_NODE_SPLITS Non-boundary leaf node splits
-- PAGE_ALLOCATIONS Page allocations
-- PSEUDO_EMPTY_PAGES Pseudo empty pages: The number of pages that have been identified as pseudo empty. Pseudo empty pages are pages where all the keys have been pseudo deleted.
-- EMPTY_PAGES_REUSED Empty pages reused
-- EMPTY_PAGES_DELETED Empty pages deleted
-- PAGES_MERGED Pages merged: Number of index pages that have been merged.
---------------------------------------------------------------------------------
-- Identify the most frequently used indexes on a table, since the last database activation:
SELECT
 A.TABSCHEMA
,A.TABNAME
,I.INDSCHEMA 
,I.INDNAME 
,trim(I.COLNAMES) AS COLNAMES
,I.UNIQUERULE	
,I.COLCOUNT	
,A.IID
,A.MEMBER
,A.DATA_PARTITION_ID
,A.NLEAF
,A.NLEVELS
,A.INDEX_SCANS
,A.INDEX_ONLY_SCANS
,A.KEY_UPDATES
,A.INCLUDE_COL_UPDATES
,A.PSEUDO_DELETES
,A.DEL_KEYS_CLEANED
,A.ROOT_NODE_SPLITS
,A.INT_NODE_SPLITS
,A.BOUNDARY_LEAF_NODE_SPLITS
,A.NONBOUNDARY_LEAF_NODE_SPLITS
,A.PAGE_ALLOCATIONS
,A.PSEUDO_EMPTY_PAGES
,A.EMPTY_PAGES_REUSED
,A.EMPTY_PAGES_DELETED
,A.PAGES_MERGED
FROM TABLE(MON_GET_INDEX(NULL,NULL, -2)) as A
  INNER JOIN SYSCAT.INDEXES AS I 
  ON (A.TABSCHEMA = I.TABSCHEMA AND 
    A.TABNAME = I.TABNAME AND 
    A.IID = I.IID) 
WHERE 1=1  
AND A.TABSCHEMA NOT IN ('SYSIBM', 'SYSTOOLS')  
ORDER BY A.TABSCHEMA, A.TABNAME, I.INDNAME;

       
SELECT  
    T.* 
      FROM TABLE(MON_GET_INDEX('ARC1','OPERATION_LOG', -2)) as T 
  WHERE 1=1 
  --ORDER BY INDEX_SCANS DESC
  ;        
  
   SELECT  
    T.* 
      FROM TABLE(MON_GET_INDEX('ARC1','WMPROCESS', -2)) as T 
  WHERE 1=1 
  --ORDER BY INDEX_SCANS DESC
  ;        