-------------------------------------------------------
-- §11_00 COMPRESSION SYSCAT.TABLES * SYSPROC.ADMIN_GET_TAB_INFO
-------------------------------------------------------
-- SYSCAT.TABLES * SYSPROC.ADMIN_GET_TAB_INFO
-- COMPRESSION	CHAR (1)	 	
--  B = Both value and row compression are activated
--  N = No compression is activated; a row format that does not support compression is used
--  R = Row compression is activated; a row format that supports compression might be used
--  V = Value compression is activated; a row format that supports compression is used
--  Blank = Not applicable
-- AVGCOMPRESSEDROWSIZE	SMALLINT	 	Average length (in bytes) of compressed rows in this table; -1 if statistics are not collected.
-- AVGROWCOMPRESSIONRATIO	REAL	 	For compressed rows in the table, this is the average compression ratio by row; that is, the average uncompressed row length divided by the average compressed row length; -1 if statistics are not collected.
-- AVGROWSIZE	SMALLINT	 	Average length (in bytes) of both compressed and uncompressed rows in this table; -1 if statistics are not collected.
-- PCTROWSCOMPRESSED	REAL	 	Compressed rows as a percentage of the total number of rows in the table; -1 if statistics are not collected.
-- PCTPAGESSAVED	SMALLINT	 	Approximate percentage of pages saved in the table as a result of row compression. 
--                                  This value includes overhead bytes for each user data row in the table, but does not include the space that is consumed by dictionary overhead; 
--                                  -1 if statistics are not collected.
--
-- DATA_OBJECT_L_SIZE	BIGINT	Data object logical size. Amount of disk space logically allocated for the table, reported in kilobytes. 
-- INDEX_OBJECT_L_SIZE	BIGINT	Index object logical size. Amount of disk space logically allocated for the indexes defined on the table, reported in kilobytes. 
-- LONG_OBJECT_L_SIZE	BIGINT	Long object logical size. Amount of disk space logically allocated for long field data in a table, reported in kilobytes. 
-- LOB_OBJECT_L_SIZE	BIGINT	LOB object logical size. Amount of disk space logically allocated for LOB data in a table, reported in kilobytes. 
-- DICTIONARY_SIZE	BIGINT	Size of the table dictionary, in bytes, used for row compression if a row compression dictionary exists for the table. If a historical dictionary exists, this value is the sum of the current and historical dictionary sizes.
--                          => on peut avoir table vide et size dico > 0
-------------------------------------------------------
SELECT 
char(a.TABSCHEMA, 10) as SCHEMA
,char(a.TABNAME, 30) as TABNAME
,substr(A.TBSPACE,1,30) AS TBSPACE
,substr(A.INDEX_TBSPACE,1,30) AS INDEX_TBSPACE
,substr(A.LONG_TBSPACE,1,30) AS LONG_TBSPACE
,b.DATA_PARTITION_ID
,a.TYPE 
,a.card
,a.COMPRESSION
,a.AVGCOMPRESSEDROWSIZE
,a.AVGROWCOMPRESSIONRATIO
,a.PCTROWSCOMPRESSED
,a.AVGROWSIZE
,a.PCTPAGESSAVED
,b.DATA_OBJECT_L_SIZE / 1024 AS DATA_OBJECT_L_SIZE_MO 
,b.INDEX_OBJECT_L_SIZE / 1024 AS INDEX_OBJECT_L_SIZE_MO
,b.LONG_OBJECT_L_SIZE / 1024 AS LONG_OBJECT_L_SIZE_MO
,b.LOB_OBJECT_L_SIZE / 1024 AS LOB_OBJECT_L_SIZE_MO
,b.DICTIONARY_SIZE / 1024 AS DIC_SIZE_KO 
,(b.DATA_OBJECT_L_SIZE + b.INDEX_OBJECT_L_SIZE + b.LOB_OBJECT_L_SIZE + b.DICTIONARY_SIZE/1024)  / (1024*1024)  as TOT_SIZE_GO 
FROM SYSCAT.TABLES a
INNER JOIN 
TABLE(SYSPROC.ADMIN_GET_TAB_INFO(NULL,NULL)) b
--TABLE(SYSPROC.ADMIN_GET_TAB_INFO('NETDB',NULL)) b
on (a.TABSCHEMA = b.TABSCHEMA and a.TABNAME = b.TABNAME)
WHERE 1=1 
AND a.TABSCHEMA not in ('SYSIBM', 'SYSCAT')
--AND a.TABSCHEMA = 'NETDB'
--AND a.TABNAME = 'TBCOLPNT'
--AND a.TABNAME = 'TBWEBALK'
--AND a.TABNAME in ('TBCNPMAN', 'TBCOLPNT')
and A.COMPRESSION <> 'B' -- B = Both value and row compression are activated 
--and A.COMPRESSION <> 'N' -- compression en place 
--and A.COMPRESSION <> 'N' and a.PCTPAGESSAVED >= 0 and  a.PCTPAGESSAVED <= 30 -- mauvaise row compression
--and A.COMPRESSION = 'R' and a.PCTROWSCOMPRESSED < 100 -- compression incomplete ou pas faite
--and A.COMPRESSION = 'R' and b.DICTIONARY_SIZE = 0 -- compression activée mais pas de dico 
--and A.COMPRESSION = 'R' and b.LOB_OBJECT_L_SIZE > 0 and A.LONG_TBSPACE is null -- compression sur table avec LOB mais pas de tbs de LOB
--ORDER BY a.CARD DESC 
--ORDER BY a.TABSCHEMA, a.TABNAME, b.DATA_PARTITION_ID
ORDER BY (b.DATA_OBJECT_L_SIZE + b.INDEX_OBJECT_L_SIZE + b.LOB_OBJECT_L_SIZE) DESC 
FOR FETCH ONLY;

SELECT 
char(b.TABSCHEMA, 10) as SCHEMA
,char(b.TABNAME, 30) as TABNAME
,b.DATA_PARTITION_ID
,b.DICTIONARY_SIZE
FROM  
--TABLE(SYSPROC.ADMIN_GET_TAB_INFO(NULL,NULL)) b
TABLE(SYSPROC.ADMIN_GET_TAB_INFO('NETDB',NULL)) b
WHERE 1=1 
and b.DICTIONARY_SIZE = 0
FOR FETCH ONLY;

-- SYSCAT.TABLES seul
SELECT 
char(a.TABSCHEMA, 10) as SCHEMA
,char(a.TABNAME, 30) as TABNAME
,a.TYPE 
,a.card
,a.COMPRESSION
,a.AVGCOMPRESSEDROWSIZE
,a.AVGROWCOMPRESSIONRATIO
,a.PCTROWSCOMPRESSED
,a.AVGROWSIZE
,a.PCTPAGESSAVED
FROM SYSCAT.TABLES a
WHERE 1=1 
AND a.TABSCHEMA = 'NETDB'
AND a.TABNAME = 'TBCOLPNT'
--and A.COMPRESSION <> 'N' and a.PCTPAGESSAVED >= 0 and  a.PCTPAGESSAVED <= 30 -- mauvaise row compression 
ORDER BY a.TABSCHEMA, a.TABNAME 
FOR FETCH ONLY;

----------------------------------------------
-- §11_10 The ADMIN_GET_INDEX_COMPRESS_INFO table function returns the potential index compression savings for uncompressed indexes.
----------------------------------------------
-- INDSCHEMA	index_schema
-- INDNAME	index_name -
-- TABSCHEMA	table_schema 
-- TABNAME	table_name 
-- DBPARTITIONNUM	Database partition number
-- IID	 Index identifier
-- DATAPARTITIONID	Data partition ID
-- COMPRESS_ATTR The state of the COMPRESSION attribute on the index.
-- 	"Y" = Index compression is enabled
-- 	"N" = Index compression is not enabled
-- INDEX_COMPRESSED		Physical index format.
-- 	"Y" = Index is in compressed format
-- 	"N" = Index is in uncompressed format
-- 	If the physical index format does not match the compression attribute, an index reorganization is needed to convert index to the defined format 
-- 	If the table or index is in error at the time this function is executed, then this value is NULL.
-- PCT_PAGES_SAVED		If the index is not physically compressed (INDEX_COMPRESSED is "N"), 
-- 					then this value represents the estimated percentage of leaf pages saved, as if the index were actually compressed. 
-- 					If the index is physically compressed (INDEX_COMPRESSED is "Y"), then this value reports the PCTPAGESSAVED value from the system catalog view (either SYSCAT.INDEXES or SYSCAT.INDEXPARTITIONS).
-- NUM_LEAF_PAGES_SAVED If the index is not physically compressed (INDEX_COMPRESSED is "N"), 
-- 					then this value represents the estimated number of leaf pages saved as if the index were actually compressed. 
-- 					If the index is physically compressed (INDEX_COMPRESSED is "Y"), then this value reports the calculated number of leaf pages saved, based on the PCTPAGESSAVED and NLEAF values from the system catalog view (either SYSCAT.INDEXES or SYSCAT.INDEXPARTITIONS). 
-- 					If either PCTPAGESSAVED or NLEAF are invalid values (-1), then this value is set to -1 as well.
----------------------------------------------
SELECT
 b.INDSCHEMA
,b.INDNAME	
,b.TABSCHEMA
,b.TABNAME	
--,b.DBPARTITIONNUM	
--,b.IID	 
,b.DATAPARTITIONID	
,b.COMPRESS_ATTR 
,b.INDEX_COMPRESSED
,b.PCT_PAGES_SAVED		
,b.NUM_LEAF_PAGES_SAVED
FROM TABLE(sysproc.admin_get_index_compress_info('', 'NETDB', null, null, null)) AS b -- NETDP TVP revient pas 1H --> log full
--FROM TABLE(sysproc.admin_get_index_compress_info('', 'NETDB', 'TBCOLPNT', null, null)) AS b 
WHERE 1=1
AND (b.COMPRESS_ATTR = 'N' or b.INDEX_COMPRESSED = 'N')
-- AND b.pct_pages_saved > 60
;

----------------------------------------------
-- §11_20 The ADMIN_GET_TAB_COMPRESS_INFO table function estimates the compression savings that can be gained for the table, 
--        assuming a REORG with RESETDICTIONARY option will be performed.
--        (< 10.5 cf ADMIN_GET_TAB_DICTIONARY_INFO si >= 10.5)
----------------------------------------------
-- version 9.7
SELECT
 b.TABSCHEMA 
,b.TABNAME    
,a.CARD                 
--,b.DBPARTITIONNUM 
,b.DATA_PARTITION_ID 
,b.COMPRESS_ATTR 
,b.DICT_BUILDER 
,b.DICT_BUILD_TIMESTAMP  
,b.COMPRESS_DICT_SIZE 
,b.EXPAND_DICT_SIZE 
,b.ROWS_SAMPLED 
,b.PAGES_SAVED_PERCENT 
,b.BYTES_SAVED_PERCENT 
,b.AVG_COMPRESS_REC_LENGTH 
,b.OBJECT_TYPE
--FROM TABLE(SYSPROC.ADMIN_GET_TAB_COMPRESS_INFO('NETDB', 'TBCOLPNT', null)) b
FROM SYSIBMADM.ADMINTABCOMPRESSINFO b
INNER JOIN SYSCAT.TABLES a ON ( a.tabschema = b.tabschema and a.tabname = b.tabname)
WHERE 1=1
AND b.TABSCHEMA = 'NETDB'
and b.TABNAME = 'TBEXPCEN'
--AND b.DICT_BUILD_TIMESTAMP IS NOT NULL AND b.DICT_BUILD_TIMESTAMP <  (current timestamp - 1 year) -- vieux dico
--AND b.COMPRESS_ATTR <> 'Y'  
;

-- version 10.5
SELECT SUBSTR(TABSCHEMA, 1, 10) AS TABSCHEMA, SUBSTR(TABNAME, 1, 10) AS TABNAME, 
       DBPARTITIONNUM, DATAPARTITIONID, OBJECT_TYPE, ROWCOMPMODE, 
       PCTPAGESSAVED_CURRENT, AVGROWSIZE_CURRENT, 
       PCTPAGESSAVED_STATIC, AVGROWSIZE_STATIC 
       PCTPAGESSAVED_ADAPTIVE, AVGROWSIZE_ADAPTIVE 
FROM TABLE(SYSPROC.ADMIN_GET_TAB_COMPRESS_INFO('NETDB', 'TBCOLPNT'))
;

----------------------------------------------
-- §11_30 The ADMIN_GET_TAB_DICTIONARY_INFO table function reports the dictionary information of classic row compression 
--        for a specified schema and table when the table dictionary was created.
----------------------------------------------
-- V10.5
SELECT 
SUBSTR(TABSCHEMA, 1, 10) AS TABSCHEMA, 
SUBSTR(TABNAME, 1, 10) AS TABNAME, 
DBPARTITIONNUM, DATAPARTITIONID, OBJECT_TYPE, ROWCOMPMODE, BUILDER, 
BUILD_TIMESTAMP, SIZE, HISTORICAL_DICTIONARY, ROWS_SAMPLED, 
PCTPAGESSAVED, AVGCOMPRESSEDROWSIZE 
FROM 
-- TABLE( SYSPROC.ADMIN_GET_TAB_DICTIONARY_INFO( 'NETDB', 'TBCOLPNT' ))
TABLE( SYSPROC.ADMIN_GET_TAB_DICTIONARY_INFO( null, null ))
;

-----------------------
-- §11_40 SYSCAT.COLUMNS tables organisées en colonnes (>=10.5) avec mauvaise compression
-----------------------
SELECT substr(a.TABSCHEMA, 1 , 20) as SCHEMA, substr(a.TABNAME, 1 , 40) as TABNAME 
,A.COLNAME, a.PCTENCODED 
FROM SYSCAT.COLUMNS a
WHERE 1 = 1
and a.PCTENCODED >= 0
and a.PCTENCODED < 30
ORDER BY SCHEMA, TABNAME
for read only with ur;
