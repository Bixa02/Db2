-- 2022-07-12
-----------------------
-- §01 SYSCAT.TABLES Compression
-----------------------
-- TABSCHEMA	VARCHAR (128)	 	Schema name of the object.
-- TABNAME	VARCHAR (128)	 	Unqualified name of the object.
-- CREATE_TIME	TIMESTAMP	 	Time at which the object was created.
-- ALTER_TIME	TIMESTAMP	 	Time at which the object was last altered.
-- CARD	BIGINT	 	Total number of rows in the table; -1 if statistics are not collected.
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
-----------------------
SELECT  
a.TABSCHEMA, 
a.TABNAME,
a.CREATE_TIME,
a.ALTER_TIME,
a.CARD,
a.COMPRESSION,
a.AVGCOMPRESSEDROWSIZE,
a.AVGROWCOMPRESSIONRATIO,
a.AVGROWSIZE,
a.PCTROWSCOMPRESSED
FROM SYSCAT.TABLES a
WHERE 1=1 
--and a.tabschema = 'DBA'
--and a.type = 'T'
AND TABNAME in ('TEST01', 'EMPLOYEE')
ORDER BY CARD DESC, TABNAME
 FOR FETCH ONLY;
;

-- estimation gain à compression table
SELECT SUBSTR(TABNAME,1 ,10) tabname, OBJECT_TYPE, ROWCOMPMODE,
PCTPAGESSAVED_CURRENT current, PCTPAGESSAVED_STATIC with_static,
PCTPAGESSAVED_ADAPTIVE with_adaptive
FROM TABLE(SYSPROC.ADMIN_GET_TAB_COMPRESS_INFO('ADMIN', NULL)) AS T;

-- estimation gain à compression index
SELECT
* 
--indname,  PCT_PAGES_SAVED, compress_attr, index_compressed
FROM 
--TABLE(SYSPROC.ADMIN_GET_INDEX_COMPRESS_INFO ('T', 'myschema', 'T1', NULL, NULL)) AS T
TABLE(SYSPROC.ADMIN_GET_INDEX_COMPRESS_INFO ('T', NULL, NULL, NULL, NULL)) AS T
;

--- test sur base SAMPLE
DROP TABLE DBA.TEST01 ;
--CREATE TABLE DBA.TEST01 AS (SELECT * FROM SYSCAT.TABLES) WITH NO DATA; -- ne copie pas les données 9.7 option WIH DATA existe pas
CREATE TABLE DBA.TEST01 LIKE ADMIN.EMPLOYEE; -- ne copie pas les données
ALTER TABLE DBA.TEST01 COMPRESS YES;
--DELETE FROM DBA.TEST01 ; 
INSERT INTO DBA.TEST01 (SELECT * FROM ADMIN.EMPLOYEE); 

select * from DBA.TEST01;
CALL SYSPROC.ADMIN_CMD ('reorg table DBA.TEST01'); -- pour appliquer la compression
CALL SYSPROC.ADMIN_CMD ('reorg table DBA.TEST01 resetdictionary'); -- pour appliquer la compression et refaire le dico
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TEST01 with distribution and detailed indexes all'); -- MAJ catalogue


-- TABSCHEMA TABNAME   CREATE_TIME                ALTER_TIME              CARD COMPRESSION AVGCOMPRESSEDROWSIZE AVGROWCOMPRESSIONRATIO AVGROWSIZE PCTROWSCOMPRESSED
 ----------- --------- -------------------------- ----------------------- ---- ----------- -------------------- ---------------------- ---------- -----------------
 --DBA       TEST01    2013-12-12 18:07:33.164001 2013-12-12 18:07:50.34   695 R                            108              4.7243137        113          98.70503
 --SYSIBM    SYSTABLES 2012-11-12 15:36:12.105    2012-11-12 15:36:12.105  692 N                              0                    0.0        512               0.0
 
 SELECT count(*) from DBA.TEST01;














