
-----------------------
-- §01 SYSCAT.TABLES toutes colonnes
-----------------------
-- TABSCHEMA	VARCHAR (128)	 	Schema name of the object.
-- TABNAME	VARCHAR (128)	 	Unqualified name of the object.
-- OWNER	VARCHAR (128)	 	Authorization ID of the owner of the table, view, alias, or nickname.
-- OWNERTYPE	CHAR (1)	 	
-- 	S = The owner is the system
-- 	U = The owner is an individual user
-- TYPE	CHAR (1)	 	Type of object.
-- 	A = Alias
-- 	G = Created temporary table
-- 	H = Hierarchy table
-- 	L = Detached table
-- 	N = Nickname
-- 	S = Materialized query table
-- 	T = Table (untyped)
-- 	U = Typed table
-- 	V = View (untyped)
-- 	W = Typed view
-- STATUS	CHAR (1)	 	Status of the object.
-- 	C = Set integrity pending
-- 	N = Normal
-- 	X = Inoperative
-- BASE_TABSCHEMA	VARCHAR (128)	Y	If TYPE = 'A', contains the schema name of the table, view, alias, or nickname that is referenced by this alias; null value otherwise.
-- BASE_TABNAME	VARCHAR (128)	Y	If TYPE = 'A', contains the unqualified name of the table, view, alias, or nickname that is referenced by this alias; null value otherwise.
-- ROWTYPESCHEMA	VARCHAR (128)	Y	Schema name of the row type for this table, if applicable; null value otherwise.
-- ROWTYPENAME	VARCHAR (128)	Y	Unqualified name of the row type for this table, if applicable; null value otherwise.
-- CREATE_TIME	TIMESTAMP	 	Time at which the object was created.
-- ALTER_TIME	TIMESTAMP	 	Time at which the object was last altered.
-- INVALIDATE_TIME	TIMESTAMP	 	Time at which the object was last invalidated.
-- STATS_TIME	TIMESTAMP	Y	Time at which any change was last made to recorded statistics for this object. The null value if statistics are not collected.
-- COLCOUNT	SMALLINT	 	Number of columns, including inherited columns (if any).
-- TABLEID	SMALLINT	 	Internal logical object identifier.
-- TBSPACEID	SMALLINT	 	Internal logical identifier for the primary table space for this object.
-- CARD	BIGINT	 	Total number of rows in the table; -1 if statistics are not collected.
-- NPAGES	BIGINT	 	Total number of pages on which the rows of the table exist; -1 for a view or alias, or if statistics are not collected; -2 for a subtable or hierarchy table. 
--		(Toutes les pages qui contiennent une ligne de la table)
-- FPAGES	BIGINT	 	Total number of pages; -1 for a view or alias, or if statistics are not collected; -2 for a subtable or hierarchy table.
--		(Toutes les pages allouées pour la table: y compris les lignes annulées FPAGES >= NPAGES) et =  après réorganisation
-- OVERFLOW	BIGINT	 	Total number of overflow records in the table; -1 for a view or alias, or if statistics are not collected; -2 for a subtable or hierarchy table.
-- TBSPACE	VARCHAR (128)	Y	Name of the primary table space for the table. If no other table space is specified, all parts of the table are stored in this table space. The null value for aliases, views, and partitioned tables. 
-- INDEX_TBSPACE	VARCHAR (128)	Y	Name of the table space that holds all indexes created on this table. The null value for aliases, views, and partitioned tables, or if the INDEX IN clause was omitted or specified with the same value as the IN clause of the CREATE TABLE statement.
-- LONG_TBSPACE	VARCHAR (128)	Y	Name of the table space that holds all long data (LONG or LOB column types) for this table. The null value for aliases, views, and partitioned tables, or if the LONG IN clause was omitted or specified with the same value as the IN clause of the CREATE TABLE statement.
-- PARENTS	SMALLINT	Y	Number of parent tables for this object; that is, the number of referential constraints in which this object is a dependent.
-- CHILDREN	SMALLINT	Y	Number of dependent tables for this object; that is, the number of referential constraints in which this object is a parent.
-- SELFREFS	SMALLINT	Y	Number of self-referencing referential constraints for this object; that is, the number of referential constraints in which this object is both a parent and a dependent.
-- KEYCOLUMNS	SMALLINT	Y	Number of columns in the primary key.
-- KEYINDEXID	SMALLINT	Y	Index identifier for the primary key index; 0 or the null value if there is no primary key.
-- KEYUNIQUE	SMALLINT	 	Number of unique key constraints (other than the primary key constraint) defined on this object.
-- CHECKCOUNT	SMALLINT	 	Number of check constraints defined on this object.
-- DATACAPTURE	CHAR (1)	 	
--  L = Table participates in data replication, including replication of LONG VARCHAR and LONG VARGRAPHIC columns
--  N = Table does not participate in data replication
--  Y = Table participates in data replication, excluding replication of LONG VARCHAR and LONG VARGRAPHIC columns
-- CONST_CHECKED	CHAR (32)	 	
--  Byte 1 represents foreign key constraint.
--  Byte 2 represents check constraint.
--  Byte 5 represents materialized query table.
--  Byte 6 represents generated column.
--  Byte 7 represents staging table.
--  Byte 8 represents data partitioning constraint.
--  Other bytes are reserved for future use.
--  Possible values are:
--  F = In byte 5, the materialized query table cannot be refreshed incrementally. In byte 7, the content of the staging table is incomplete and cannot be used for incremental refresh of the associated materialized query table.
--  N = Not checked
--  U = Checked by user
--  W = Was in 'U' state when the table was placed in set integrity pending state
--  Y = Checked by system
-- PMAP_ID	SMALLINT	Y	Identifier for the distribution map that is currently in use by this table (null for aliases or views).
-- PARTITION_MODE	CHAR (1)	 	Indicates how data is distributed among database partitions in a partitioned database system.
-- 	H = Hashing
-- 	R = Replicated across database partitions
-- Blank = No database partitioning
-- PCTFREE	SMALLINT	 	Percentage of each page to be reserved for future inserts.
-- APPEND_MODE	CHAR (1)	 	Controls how rows are inserted into pages.
--  N = New rows are inserted into existing spaces, if available
--  Y = New rows are appended to the end of the data
-- REFRESH	CHAR (1)	 	Refresh mode.
--  D = Deferred
--  I = Immediate
--  O = Once
--  Blank = Not a materialized query table
-- REFRESH_TIME	TIMESTAMP	Y	For REFRESH = 'D' or 'O', time at which the data was last refreshed (REFRESH TABLE statement); null value otherwise.
-- LOCKSIZE	CHAR (1)	 	Indicates the preferred lock granularity for tables that are accessed by data manipulation language (DML) statements. Applies to tables only. Possible values are:
--  I = Block insert
--  R = Row
--  T = Table
--  Blank = Not applicable
-- VOLATILE	CHAR (1)	 	
--  C = Cardinality of the table is volatile
--  Blank = Not applicable
-- ROW_FORMAT	CHAR (1)	 	Not used.
-- PROPERTY	VARCHAR (32)	 	Properties for a table. A single blank indicates that the table has no properties. The following is position within string, value, and meaning:
--  1, Y = User maintained materialized query table
--  2, Y = Staging table
--  3, Y = Propagate immediate
--  11, Y = Nickname that will not be cached
--  13, Y = Statistical view
-- STATISTICS_PROFILE	CLOB (10M)	Y	RUNSTATS command used to register a statistical profile for the object.
-- COMPRESSION	CHAR (1)	 	
--  B = Both value and row compression are activated
--  N = No compression is activated; a row format that does not support compression is used
--  R = Row compression is activated; a row format that supports compression might be used
--  V = Value compression is activated; a row format that supports compression is used
--  Blank = Not applicable
-- ACCESS_MODE	CHAR (1)	 	Access restriction state of the object. These states only apply to objects that are in set integrity pending state or to objects that were processed by a SET INTEGRITY statement. Possible values are:
--  D = No data movement
--  F = Full access
--  N = No access
--  R = Read-only access
-- CLUSTERED	CHAR (1)	Y	
-- 	Y = Table is multidimensionally clustered (even if only by one dimension)
-- Null value = Table is not multidimensionally clustered
-- ACTIVE_BLOCKS	BIGINT	 	Total number of active blocks in the table, or -1. Applies to multidimensional clustering (MDC) tables only.
-- DROPRULE	CHAR (1)	 	
--  N = No rule
--  R = Restrict rule applies on drop
-- MAXFREESPACESEARCH	SMALLINT	 	Reserved for future use.
-- AVGCOMPRESSEDROWSIZE	SMALLINT	 	Average length (in bytes) of compressed rows in this table; -1 if statistics are not collected.
-- AVGROWCOMPRESSIONRATIO	REAL	 	For compressed rows in the table, this is the average compression ratio by row; that is, the average uncompressed row length divided by the average compressed row length; -1 if statistics are not collected.
-- AVGROWSIZE	SMALLINT	 	Average length (in bytes) of both compressed and uncompressed rows in this table; -1 if statistics are not collected.
-- PCTROWSCOMPRESSED	REAL	 	Compressed rows as a percentage of the total number of rows in the table; -1 if statistics are not collected.
-- LOGINDEXBUILD	VARCHAR (3)	Y	Level of logging that is to be performed during create, recreate, or reorganize index operations on the table.
--  OFF = Index build operations on the table will be logged minimally
--  ON = Index build operations on the table will be logged completely
--  Null value = Value of the logindexbuild database configuration parameter will be used to determine whether or not index build operations are to be completely logged
-- CODEPAGE	SMALLINT	 	Code page of the object. This is the default code page used for all character columns, triggers, check constraints, and expression-generated columns.
-- COLLATIONSCHEMA	VARCHAR (128)	 	Schema name of the collation for the table.
-- COLLATIONNAME	VARCHAR (128)	 	Unqualified name of the collation for the table.
-- COLLATIONSCHEMA_ORDERBY	VARCHAR (128)	 	Schema name of the collation for ORDER BY clauses in the table.
-- COLLATIONNAME_ORDERBY	VARCHAR (128)	 	Unqualified name of the collation for ORDER BY clauses in the table.
-- ENCODING_SCHEME	CHAR (1)	 	
--  A = CCSID ASCII was specified
--  U = CCSID UNICODE was specified
--  Blank = CCSID clause was not specified
-- PCTPAGESSAVED	SMALLINT	 	Approximate percentage of pages saved in the table as a result of row compression. This value includes overhead bytes for each user data row in the table, but does not include the space that is consumed by dictionary overhead; -1 if statistics are not collected.
-- LAST_REGEN_TIME	TIMESTAMP	Y	Time at which any views or check constraints on the table were last regenerated.
-- SECPOLICYID	INTEGER	 	Identifier for the security policy protecting the table; 0 for non-protected tables.
-- PROTECTIONGRANULARITY	CHAR (1)	 	
-- B = Both column- and row-level granularity
-- C = Column-level granularity
-- R = Row-level granularity
-- Blank = Non-protected table
-- AUDITPOLICYID	INTEGER	Y	Identifier for the audit policy.
-- AUDITPOLICYNAME	VARCHAR (128)	Y	Name of the audit policy.
-- DEFINER1	VARCHAR (128)	 	Authorization ID under which the table, view, alias, or nickname was created.
-- LASTUSED	DATE	 	Date when the table was last used by any DML statement or the LOAD command. This column is not updated for an alias, created temporary table, nickname, or view. This column is not updated when the table is used on an HADR standby database. The default value is '0001-01-01'. This value is updated asynchronously such that the value might not reflect usage within the last 15 minutes and will not change for 24 hours after an update.
-- REMARKS	VARCHAR (254)	Y	User-provided comments, or the null value.
-----------------------
SELECT  
a.TABSCHEMA, 
a.TABNAME,
a.OWNER,
a.OWNERTYPE,
a.TYPE,
a.STATUS,
a.BASE_TABSCHEMA,
a.BASE_TABNAME,
a.ROWTYPESCHEMA,
a.ROWTYPENAME,
a.CREATE_TIME,
a.ALTER_TIME,
a.INVALIDATE_TIME,
a.STATS_TIME,
a.COLCOUNT,
a.TABLEID,
a.TBSPACEID,
-- a.LASTUSED, -- 9.7
a.CARD,
a.NPAGES,
a.FPAGES,
a.TBSPACE,
a.INDEX_TBSPACE,
a.LONG_TBSPACE,
a.PARENTS,
a.CHILDREN,
a.SELFREFS,
a.KEYCOLUMNS,
a.KEYINDEXID,
a.KEYUNIQUE,
a.CHECKCOUNT,
a.DATACAPTURE,
a.CONST_CHECKED,
a.PMAP_ID	,	
a.PARTITION_MODE,
a.PCTFREE,
a.APPEND_MODE,
a.REFRESH,
a.REFRESH_TIME,
a.LOCKSIZE,
a.VOLATILE,
a.ROW_FORMAT,
a.PROPERTY,
a.STATISTICS_PROFILE,
a.COMPRESSION,
a.ACCESS_MODE,
a.CLUSTERED,
a.ACTIVE_BLOCKS,
a.DROPRULE,
a.MAXFREESPACESEARCH,
a.AVGCOMPRESSEDROWSIZE,
a.AVGROWCOMPRESSIONRATIO,
a.AVGROWSIZE,
a.PCTROWSCOMPRESSED,
a.LOGINDEXBUILD,
a.CODEPAGE,
a.COLLATIONSCHEMA,
a.COLLATIONNAME,
a.COLLATIONSCHEMA_ORDERBY,
a.COLLATIONNAME_ORDERBY,
a.ENCODING_SCHEME,
a.PCTPAGESSAVED,
a.LAST_REGEN_TIME,
a.SECPOLICYID,
a.PROTECTIONGRANULARITY,
a.AUDITPOLICYID,
a.AUDITPOLICYNAME,
a.DEFINER,
a.REMARKS
FROM SYSCAT.TABLES a
WHERE 1=1 
-- AND a.TABSCHEMA = 'CMWSYS' 
-- AND a.TABNAME = 'ORDERS'
-- AND a.ACTIVE_BLOCKS > 0 -- tables avec index MDC
-- and REMARKS LIKE '%[___]%' -- n° livraison SG
and a.type = 'S'
ORDER BY TABNAME
 FOR FETCH ONLY;

-- somme cardinalité sur 36 mois
SELECT  
a.TABNAME,
sum(a.CARD),
count(*)
FROM SYSCAT.TABLES a
WHERE 1=1 
and a.type = 'T'
AND a.TABNAME in ('CMWF_PRESTATION_STOCK_PRESTATION', 'CMWF_OPERATION_FLUX_OPERATION') 
GROUP BY TABNAME 
ORDER BY TABNAME
FOR FETCH ONLY;
   
--- recherche tbs
SELECT  
a.TABSCHEMA, 
a.TABNAME,
a.TYPE,
a.card,
a.TBSPACE,
a.INDEX_TBSPACE,
a.PARTITION_MODE,
a.CLUSTERED,
a.ACTIVE_BLOCKS
FROM SYSCAT.TABLES a
WHERE 1=1 
--AND a.TABSCHEMA = 'CMWSYS' -- 'PPSSYS'
AND a.TABNAME like  'CMWT%'
--AND a.TBSPACE ='USERSPACE1' 
 --AND a.TABNAME = 'CMWT_LSVENTE_VENTE_TMP'
--AND a.TABNAME LIKE '%CMWD_ES_ENTITE_STRUCTURE_AGENCE_MSTR_C'
-- and REMARKS LIKE '%[___]%' -- n° livraison SG
and a.type = 'T'
and a.PARTITION_MODE <>  'H'
ORDER BY a.TBSPACE, a.TABSCHEMA, TABNAME
 FOR FETCH ONLY;

-- dernières tables créées ou modifiées
SELECT  
 a.TABSCHEMA 
,a.TABNAME
,a.TYPE
,a.STATUS
,a.CREATE_TIME
,A.alter_time
,a.STATS_TIME
,a.CARD
,a.remarks
FROM SYSCAT.TABLES a
WHERE 1=1 
--AND a.TABSCHEMA = 'PIQSYS'
--and ( date(a.CREATE_TIME) > '2012-04-01'
--or date(a.ALTER_TIME) > '2012-04-01' )
and a.type = 'T'
AND A.TABNAME IN ('TRCOHMD', 'TRCOHMT')
ORDER BY a.CREATE_TIME desc
 FOR FETCH ONLY;

-- pour une liste de tables, cardinalité, partitionnement
-- CTE * LEFT OUTER SYSCAT.TABLES
with CTE1 ( TABSCHEMA, TABNAME ) as ( 
VALUES 
('CMWSYS', 'CMWD_FIDE_COMPTE_POINTS'),
('CMWSYS', 'CMWD_TEMPS_MOIS_DIM1')
)
SELECT 
 CTE1.TABSCHEMA
,CTE1.TABNAME
,T.CARD
,T.CREATE_TIME
,T.TYPE 
,T.PARTITION_MODE
,T.CLUSTERED
FROM CTE1
LEFT OUTER JOIN SYSCAT.TABLES T 
ON ( CTE1.TABSCHEMA = T.TABSCHEMA AND CTE1.TABNAME = T.TABNAME)
WHERE 1=1
FOR FETCH ONLY
;

----------------------------------
-- §04_35 CTE * SYSCAT.COLUMNS * SYSCAT.TABLES / pour une liste de tables, cardinalité, colonnes PK et partitionnement 
-- 1) CTE1 : liste tables
-- 2) CTE2 : SYSCAT.TABLES LEFT OUTER JOIN SYSCAT.COLUMNS: tables + colonnes PK ou distribution si existent
-- 3) CTE1 LEFT OUTER JOIN CTE2 : 
----------------------------------
with CTE1 ( TABSCHEMA, TABNAME ) as ( 
VALUES 
('CMWSYS', 'CMWT_OPERATION_FLUX_STANDARDISE'),
('CMWSYS', 'CMWT_PNBECART'),
('CMWSYS', 'CMWT_ENCOURS_GEST_COMPTA'),
('CMWSYS', 'CMWT_PNBGEST_CESTA')
)
,
CTE2 AS (
SELECT  
 B.TABSCHEMA
,B.TABNAME
,B.CARD
,B.CREATE_TIME
,B.TYPE 
,B.PARTITION_MODE
,B.CLUSTERED
,A.COLNAME
,A.KEYSEQ
,A.PARTKEYSEQ

FROM SYSCAT.TABLES B  
LEFT OUTER JOIN SYSCAT.COLUMNS A ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME
AND (A.PARTKEYSEQ > 0 OR A.KEYSEQ IS NOT NULL)  
)
WHERE 1 = 1 
)
SELECT 
 CTE1.TABSCHEMA
,CTE1.TABNAME
,CTE2.CARD
,CTE2.CREATE_TIME
,CTE2.TYPE 
,CTE2.PARTITION_MODE
,CTE2.CLUSTERED
,CTE2.COLNAME
,CTE2.KEYSEQ
,CTE2.PARTKEYSEQ
FROM CTE1
LEFT OUTER JOIN CTE2 
ON ( CTE1.TABSCHEMA = CTE2.TABSCHEMA AND CTE1.TABNAME = CTE2.TABNAME)
WHERE 1=1
ORDER BY  CTE1.TABSCHEMA, CTE1.TABNAME, CTE2.KEYSEQ, CTE2.PARTKEYSEQ
FOR FETCH ONLY
;

---
SELECT  
count(*)
FROM SYSCAT.TABLES a
WHERE 1=1 
and a.type = 'T'
AND a.tbspace in
('AAINFOR', 'ABAPP', 'ABLARGE', 'ABWORK', 'AFAPP', 'AFLARGE ', 'AFWORK', 'ALAPP', 'ALLARGE', 'ALWORK', 'BCAPP', 'BCLARGE', 'BCWORK', 'BPAPP', 'BPLARGE', 'BPWORK ', 'CBAPP', 'CBLARGE', 'CBWORK', 'CRLARGE', 'DSWORK ', 'EOAPP', 'EOLARGE', 'EWLARGE ', 'FILARGE', 'FNLARGE', 'FPAPP', 'FPLARGE', 'FPWORK', 'FSLARGE', 'HRAPP', 'HRLARGE', 'HRWORK', 'PFLARGE', 'PLAPP', 'PLLARGE', 'PLWORK', 'RWAPP', 'RWLARGE', 'RWWORK', 'SCAPP', 'SCLARGE', 'SCWORK', 'WAAPP', 'WALARGE', 'WAWORK')
 FOR FETCH ONLY;  

 
-----------------------
-- §04_25_00 SYSCAT.COLUMNS * SYSCAT.TABLES / tables avec 1er colonne de la clé de distribution
-----------------------
SELECT  
 substr(B.TABSCHEMA, 1, 20) as SCHEMA
,substr(B.TABNAME, 1, 40) as TABNAME
,B.TYPE 
,B.CREATE_TIME
,substr(A.COLNAME, 1, 15) as COLNAME
,A.PARTKEYSEQ
FROM SYSCAT.COLUMNS A 
INNER JOIN SYSCAT.TABLES B ON A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME
WHERE 1 = 1 
AND A.PARTKEYSEQ > 0
-- AND B.TABNAME = 'CMWF_TEL_APPEL_TELEPHONIQUE'
AND B.TBSPACE = 'CAMP_DA16DP01'
ORDER BY B.TABSCHEMA, B.TABNAME, A.PARTKEYSEQ
FOR FETCH ONLY;

-----------------------
-- §04_01 SYSCAT.COLUMNS colonnes principales / cardinalité colonnes
-----------------------
SELECT
 substr(a.TABSCHEMA, 1, 15) as TABSCHEMA
,substr(a.TABNAME, 1, 30) as TABNAME
,substr(a.COLNAME, 1, 15) as COLNAME
,A.COLNO		
,A.COLCARD		
from SYSCAT.COLUMNS A
where 1 = 1 
and a.TABSCHEMA = 'RETACE'
and A.TABNAME IN ('PART_PD', 'EVT')
AND COLNAME IN ('DAT_SITU', 'CLASS_PD_N3', 'NOM_FIC_ENTR_MOTEUR', 'COD_EVT', 'OP_EVT_INCID')
ORDER by a.TABSCHEMA, a.TABNAME, a.COLNAME
FOR FETCH ONLY;
 
 --- schemas non standards
SELECT  
a.TABSCHEMA, 
a.TABNAME,
a.TYPE, a.OWNER,
a.TBSPACE,
a.INDEX_TBSPACE
FROM SYSCAT.TABLES a
WHERE 1=1 
----- CMW
AND a.TABSCHEMA NOT IN ('CMWSYS', 'DBA', 'IBMPDQ', 'PIQSYS', 'PPSSYS', 'MSTR', 'SYSIBM', 'SYSTOOLS')
AND a.TABSCHEMA NOT LIKE 'MONTH%'
AND a.TABSCHEMA NOT LIKE 'CMW%ADM' 
--and a.type = 'T'
ORDER BY a.TABSCHEMA, TABNAME
 FOR FETCH ONLY;
 
--- plus grosses tables ( > 10 millions lignes) non partitionnées 
SELECT  
a.TABSCHEMA, 
a.TABNAME,
-- a.TYPE,
a.CARD,
a.CREATE_TIME,
a.STATS_TIME,
a.NPAGES,
a.TBSPACE,
a.PARTITION_MODE,
a.CLUSTERED,
a.ACTIVE_BLOCKS
--a.REMARKS
FROM SYSCAT.TABLES a
WHERE 1=1 
--AND a.TABSCHEMA = 'VEN6EXPL' 
-- AND a.TABNAME = 'PIQ_BQ_VALIDATION_THEME'
--AND a.TABNAME LIKE '%CMWD_ES_ENTITE_STRUCTURE_AGENCE_MSTR_C'
and a.type = 'T'
and a.PARTITION_MODE = ' '
and a.card > 1E7
ORDER BY a.PARTITION_MODE, a.card desc
 FOR FETCH ONLY;
  
-- stat  
SELECT  
a.TABSCHEMA, 
a.TABNAME,
a.TYPE,
a.STATUS,
a.NPAGES,
a.FPAGES,
a.CREATE_TIME,
a.STATS_TIME,
a.CARD
FROM SYSCAT.TABLES a
WHERE 1=1 
and a.type = 'T'
AND a.TABNAME in ( 
'CMWD_ES_ENTITE_STRUCTURE_AGENCE',
'CMWD_ES_ENTITE_STRUCTURE_NIVEAU_6',
'CMWD_POSITION_POSITION',
'CMWD_PRODUIT_PRODUIT_ELEMENTAIRE',
'CMWD_REF_MARCHE_SOUS_COMPART',
'CMWF_PRESTATION_STOCK_PRESTATION',
'CMWF_TIERS_STOCK_LIEN_TIERS_RELATION_BANCAIRE',
'CMWF_TIERS_STOCK_TIERS_CONSOLIDE',
'CMWF_TIERS_STOCK_TIERS_POSITIONS'
)
ORDER BY TABNAME ,a.TABSCHEMA
 FOR FETCH ONLY;


 --- schemas non standards
SELECT  
a.TABSCHEMA, 
a.TABNAME,
a.TYPE, a.OWNER,
a.CREATE_TIME,
a.TBSPACE,
a.INDEX_TBSPACE,
b.TEXT
FROM SYSCAT.TABLES a
INNER JOIN SYSCAT.VIEWS b
ON ( a.TABSCHEMA =  b.VIEWSCHEMA
AND a.TABNAME = b.VIEWNAME)
WHERE 1=1 
 AND a.TABSCHEMA like ('_FQW_FQW')
ORDER BY TABNAME
 FOR FETCH ONLY;
 
  
SELECT  
a.TABSCHEMA, 
a.TABNAME,
a.TYPE, a.OWNER,
a.TBSPACE,
a.INDEX_TBSPACE
FROM SYSCAT.TABLES a
WHERE 1=1 
AND a.TABSCHEMA like ('_FQW_FQW')
--and a.type = 'T'
ORDER BY a.TABSCHEMA, TABNAME
 FOR FETCH ONLY;
 
-- RUNSTATS --- 
 select 'runstats on table ' concat trim(TABSCHEMA) concat '.' concat trim(a.TABNAME) concat ' with distribution and detailed indexes all;'
from SYSCAT.TABLES a
where 1 = 1
and type = 'T'
AND a.TABNAME in ( 
'CMWD_ES_ENTITE_STRUCTURE_AGENCE',
'CMWD_ES_ENTITE_STRUCTURE_NIVEAU_6',
'CMWD_POSITION_POSITION',
'CMWD_PRODUIT_PRODUIT_ELEMENTAIRE',
'CMWD_REF_MARCHE_SOUS_COMPART',
'CMWD_REF_MARCHE_SOUS_COMPART',
'CMWF_PRESTATION_STOCK_PRESTATION',
'CMWF_TIERS_STOCK_LIEN_TIERS_RELATION_BANCAIRE',
'CMWF_TIERS_STOCK_TIERS_CONSOLIDE',
'CMWF_TIERS_STOCK_TIERS_POSITIONS'
)
--and A.remarks like '%242%'
ORDER BY TABNAME
 FOR FETCH ONLY;
 
 
 -- ajout col TOP_COND_CTRLM_EMIS a PIQ_BQ_VALIDATION_THEME 
 SELECT
 substr(a.TABSCHEMA, 1, 15) as TABSCHEMA
,substr(a.TABNAME, 1, 30) as TABNAME
,substr(a.COLNAME, 1, 15) as COLNAME
,A.COLNO		
from SYSCAT.COLUMNS A
where 1 = 1 
-- and a.TABSCHEMA = 
-- and A.TABNAME = 'CMWT_SUIVI_FILIERES'
and A.COLNAME = 'TOP_COND_CTRLM_EMIS'
ORDER by a.TABSCHEMA, a.TABNAME, a.COLNO
FOR FETCH ONLY;
 
SELECT 
a.VIEWSCHEMA,
a.VIEWNAME,
a.BTYPE,
a.BSCHEMA,
a.BNAME
FROM SYSCAT.VIEWDEP a
WHERE 1 = 1 
--and a.BSCHEMA = 'TEST'
and a.BNAME = 'PIQ_BQ_VALIDATION_THEME'
order by a.VIEWSCHEMA, a.VIEWNAME, a.BTYPE, a.BSCHEMA, a.BNAME
FOR FETCH ONLY; 


-- nickname
SELECT  
a.TABSCHEMA, 
a.TABNAME,
a.OWNER,
a.OWNERTYPE,
a.TYPE,
a.STATUS,
a.CREATE_TIME,
a.ALTER_TIME,
a.INVALIDATE_TIME,
a.STATS_TIME,
-- a.LASTUSED, -- 9.7
a.CARD,
a.NPAGES,
a.FPAGES,
a.TBSPACE,
a.INDEX_TBSPACE,
a.LONG_TBSPACE,
a.PARENTS,
a.CHILDREN,
a.SELFREFS,
a.KEYCOLUMNS,
a.KEYINDEXID,
a.KEYUNIQUE,
a.CHECKCOUNT,
a.PARTITION_MODE,
a.PCTFREE,
a.CLUSTERED,
a.ACTIVE_BLOCKS,
a.REMARKS
FROM SYSCAT.TABLES a
WHERE 1=1 
--AND a.TABSCHEMA = 'CMWSYS' --'MSTR' -- 
--AND a.TABNAME like  '%PNB%'
--AND a.TBSPACE ='USERSPACE1' 
AND A.TABNAME IN ( 'PS_SG_SRV_PACK_F00')
--AND a.TABNAME = 'CMWD_TIERS_TIERS_MSTR_M'
-- and REMARKS LIKE '%[___]%' -- n° livraison SG
and a.type = 'N'
ORDER BY a.CREATE_TIME desc, TABNAME
 FOR FETCH ONLY;
 
 
-----------------------------------------------------
-- §04_30 SYSCAT.COLUMNS * SYSCAT.TABLES * SYSCAT.TABLESPACES : calcul occupation/volume d'une table
-----------------------------------------------------
-- FPAGES: nb pages alloués y compris lignes annulées
-- LINLEN: taille d'une ligne en base, en Octets
-- CARD: nb lignes selon stats
-- VOLMINIMUM_GO: volume données actives, en Go
-- VOLACTUAL_GO: volume alloué total, en Go
-- VOLLOGICAL_GO: volume théorique calculé selon taille ligne * nb lignes, en Go
-----------------------------------------------------
WITH TAB (TABSCHEMA, TABNAME) AS
(
SELECT TABSCHEMA, TABNAME
FROM SYSCAT.TABLES
WHERE 1=1
AND TABSCHEMA = 'CBI'
AND TABNAME = 'D_LTF'
)
SELECT 
   SUBSTR(A.TABSCHEMA, 1, 8) AS SCHEMA 
  ,SUBSTR(A.TABNAME, 1, 40) AS TABLE 
--  ,SUBSTR(B.TBSPACE, 1, 20) AS TBSPACE 
--  ,DATE(A.STATS_TIME) AS STATS_DATE 
--  ,SUBSTR(LTRIM(CHAR(B.PAGESIZE/1024)),1,2) AS PG 
--  ,A.NPAGES
--  ,A.FPAGES
  ,A.CARD
  ,SMALLINT(SUM(C.AVGCOLLEN)) AS LINLEN 
--  ,DEC(FLOOR(0.5+(A.NPAGES * B.PAGESIZE / (1024*1024 * 1024))),9,0) AS VOLMINIMUM_GO 
  ,DEC(FLOOR(0.5+(A.FPAGES * B.PAGESIZE / (1024*1024 * 1024))),9,0) AS VOLACTUAL_GO 
--  ,DEC(FLOOR(0.5+(A.CARD * SUM(C.AVGCOLLEN) / (1024*1024 * 1024))),9,0) AS VOLLOGICAL_GO 
FROM SYSCAT.TABLES A 
  INNER JOIN SYSCAT.TABLESPACES B 
    ON A.TBSPACE = B.TBSPACE 
  INNER JOIN SYSCAT.COLUMNS C 
    ON  A.TABSCHEMA = C.TABSCHEMA 
    AND A.TABNAME = C.TABNAME 
  INNER JOIN TAB 
    ON  A.TABSCHEMA = TAB.TABSCHEMA
    AND A.TABNAME = TAB.TABNAME
WHERE 1=1   
--AND B.TBSPACE= 'SIEBEL_4K'
GROUP BY 
  A.TABSCHEMA, 
  A.TABNAME, 
  B.TBSPACE, 
  A.STATS_TIME, 
  B.PAGESIZE, 
  A.NPAGES, 
  A.FPAGES, 
  A.CARD 
ORDER BY 
--  A.TABSCHEMA, A.TABNAME 
   A.FPAGES * B.PAGESIZE DESC
FETCH FIRST 10 ROW ONLY  
FOR READ ONLY WITH UR;
 
SELECT
A.TABSCHEMA, A.TABNAME, A.CARD
FROM SYSCAT.TABLES A 
  INNER JOIN SYSCAT.TABLESPACES B 
    ON A.TBSPACE = B.TBSPACE  
WHERE B.TBSPACE = 'SIEBEL_4K' 
AND A.TABSCHEMA = 'SIEBEL'
ORDER BY CARD DESC
; 
-- REORG seul 
SELECT
'REORG INDEXES ALL FOR TABLE ' 
concat trim(A.TABSCHEMA) concat '.' concat
trim(A.TABNAME) concat ' ALLOW NO ACCESS;'
--A.TABSCHEMA, A.TABNAME, A.CARD
FROM SYSCAT.TABLES A 
  INNER JOIN SYSCAT.TABLESPACES B 
    ON A.TBSPACE = B.TBSPACE  
WHERE B.TBSPACE = 'SIEBEL_4K' 
--AND A.TABSCHEMA = 'SIEBEL'
ORDER BY CARD DESC
; 
 
 
------------------------------------------------------
-- §01_17_00 SYSCAT.TABLES Tables et vues avec profil statistique RUNSTAT
------------------------------------------------------
SELECT  
 a.TABSCHEMA 
,a.TABNAME
,a.TYPE
,a.STATUS
,a.STATS_TIME
,a.CARD
,substr(a.STATISTICS_PROFILE,1 ,150) AS STATISTICS_PROFILE 
FROM SYSCAT.TABLES a
WHERE 1=1 
and a.STATISTICS_PROFILE IS NOT NULL
--AND a.TABSCHEMA = 'PIQSYS'
ORDER BY a.TABSCHEMA, a.TABNAME 
FETCH FIRST 100 ROWS ONLY; 

------------------------------------------------------
-- §01_17_01 SYSCAT.TABLES nb Tables et vues avec profil statistique par schéma
------------------------------------------------------
WITH A AS ( 
SELECT  
 TABSCHEMA 
,TYPE
,CASE WHEN STATISTICS_PROFILE IS NOT NULL THEN
  'Y'
ELSE
  'N'
END AS PROFILE
FROM SYSCAT.TABLES
) 
SELECT 
 A.TABSCHEMA 
,A.TYPE
,A.PROFILE
,Count(*)
FROM A
WHERE A.TABSCHEMA NOT LIKE 'SYS%'
GROUP BY a.TABSCHEMA, a.TYPE, PROFILE
ORDER BY a.TABSCHEMA, a.TYPE  
;

SELECT  
 a.TABSCHEMA 
,a.TABNAME
,a.TYPE
FROM SYSCAT.TABLES a
WHERE 1=1 
AND substr(a.PROPERTY, 13, 1) = 'Y' -- vue statistique
ORDER BY TABNAME
 FOR FETCH ONLY;
 
SELECT --@exclude@
 a.TABSCHEMA, a.TABNAME 
,a.PROPERTY 
,substr(a.PROPERTY, 1, 1) AS MQT
,substr(a.PROPERTY, 10, 1) AS NICKNAME
,substr(a.PROPERTY, 13, 1) AS STAT_VIEW 
,a.TYPE
FROM SYSCAT.TABLES a
WHERE 1=1 
AND ( substr(a.PROPERTY, 1, 1) = 'Y'
   OR substr(a.PROPERTY, 10, 1) = 'Y'
   OR substr(a.PROPERTY, 13, 1) = 'Y' )
ORDER BY  a.TABSCHEMA, a.TABNAME 
FOR FETCH ONLY	 
; 
 
-----------------------------------------------------------------------
-- §04_45 SYSCAT.COLUMNS * SYSCAT.TABLES LISTAGG() recherche chaine caractere toutes colonnes car d'une base
-----------------------------------------------------------------------
-- Génération des requêtes pour toutes les tables 
-- en recherchant la chaîne « pwp900210 » 
-- pour les colonnes contenant du VARCHAR, CHARACTEUR et CLOB
-- cf script find_db2_all_db.ksh
-----------------------------------------------------------------------
select 
'select '|| 
rtrim(LISTAGG(C.COLNAME, ', '))||
' from '||
rtrim(C.tabschema)||
'.'||
rtrim(C.tabname)||
' where '||
rtrim(LISTAGG(C.COLNAME||
' like ''%900210%'' ', ' or '))
||';' 
from syscat.columns C
INNER JOIN SYSCAT.TABLES A ON (A.TABSCHEMA = C.TABSCHEMA and A.TABNAME = C.TABNAME) 
where C.typename in ('VARCHAR','CHARACTER','CLOB')
AND A.TYPE = 'T'
and C.tabschema not like 'SYS%' 
group by C.tabschema, C.TABNAME; 
 