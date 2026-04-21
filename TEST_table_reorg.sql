--- créer sous SAMPLE

-----------------------------------
-- jeux de test 
-- TAB01 index cluster + une PK
-- TAB02 une PK + un index unique
-- TAB03 un index unique
-- TAB04 2 index uniques 
-- TAB05 un index pas unique
-----------------------------------
CREATE LARGE TABLESPACE DBA_D IN DATABASE PARTITION GROUP IBMDEFAULTGROUP 
	 PAGESIZE 4096 MANAGED BY AUTOMATIC STORAGE 
	 USING STOGROUP "IBMSTOGROUP" 
	 AUTORESIZE YES 
	 INITIALSIZE 32 M 
	 MAXSIZE NONE 
	 EXTENTSIZE 32
	 PREFETCHSIZE AUTOMATIC
	 BUFFERPOOL "IBMDEFAULTBP"
	 DATA TAG INHERIT
	 OVERHEAD INHERIT
	 TRANSFERRATE INHERIT 
	 DROPPED TABLE RECOVERY ON;

CREATE LARGE TABLESPACE DBA_I IN DATABASE PARTITION GROUP IBMDEFAULTGROUP 
	 PAGESIZE 4096 MANAGED BY AUTOMATIC STORAGE 
	 USING STOGROUP "IBMSTOGROUP" 
	 AUTORESIZE YES 
	 INITIALSIZE 32 M 
	 MAXSIZE NONE 
	 EXTENTSIZE 32
	 PREFETCHSIZE AUTOMATIC
	 BUFFERPOOL "IBMDEFAULTBP"
	 DATA TAG INHERIT
	 OVERHEAD INHERIT
	 TRANSFERRATE INHERIT 
	 DROPPED TABLE RECOVERY ON;


DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 ( C1 INTEGER NOT NULL, C2 INTEGER)
in DBA_D;
CREATE UNIQUE INDEX DBA.TAB01I01 
ON DBA.TAB01 (C1);
COMMENT ON INDEX DBA.TAB01I01 IS 'Index porteur de la PK';
ALTER TABLE DBA.TAB01
ADD CONSTRAINT PK PRIMARY KEY (C1);
CREATE INDEX DBA.TAB01I02 
ON DBA.TAB01 (C2)
CLUSTER;
COMMENT ON INDEX DBA.TAB01I02 IS 'Index clusteur';

DROP TABLE DBA.TAB02;
CREATE TABLE DBA.TAB02 ( C1 INTEGER NOT NULL, C2 INTEGER)
in DBA_D;
CREATE UNIQUE INDEX DBA.TAB02I01 
ON DBA.TAB02 (C1);
COMMENT ON INDEX DBA.TAB02I01 IS 'Index porteur de la PK';
ALTER TABLE DBA.TAB02
ADD CONSTRAINT PK PRIMARY KEY (C1);
CREATE UNIQUE INDEX DBA.TAB02I02 
ON DBA.TAB02 (C2);
COMMENT ON INDEX DBA.TAB02I02 IS 'Index unique';

DROP TABLE DBA.TAB03;
CREATE TABLE DBA.TAB03 ( C1 INTEGER NOT NULL, C2 INTEGER)
in DBA_D index in DBA_I;
CREATE UNIQUE INDEX DBA.TAB03I01 
ON DBA.TAB03 (C1);
COMMENT ON INDEX DBA.TAB03I01 IS 'Index unique';

DROP TABLE DBA.TAB04;
CREATE TABLE DBA.TAB04 ( C1 INTEGER NOT NULL, C2 INTEGER)
in DBA_D index in DBA_I;
CREATE UNIQUE INDEX DBA.TAB04I01 
ON DBA.TAB04 (C1);
COMMENT ON INDEX DBA.TAB04I01 IS 'Index unique';
CREATE UNIQUE INDEX DBA.TAB04I02 
ON DBA.TAB04 (C2);
COMMENT ON INDEX DBA.TAB04I02 IS 'Index unique';

DROP TABLE DBA.TAB05;
CREATE TABLE DBA.TAB05 ( C1 INTEGER NOT NULL, C2 INTEGER)
in DBA_D index in DBA_I;
CREATE  INDEX DBA.TAB05I01 
ON DBA.TAB05 (C1);
COMMENT ON INDEX DBA.TAB05I01 IS 'Index unique';


----------------------------------------
-- création table désorganisée
-- table avec PK et index CLUSTER
----------------------------------------
DROP TABLE DBA.TAB01;

CREATE TABLE DBA.TAB01 ( C1 INTEGER NOT NULL, C2 INTEGER);

CREATE UNIQUE INDEX DBA.I01 
ON DBA.TAB01 (C1);
COMMENT ON INDEX DBA.I01 IS 'Index porteur de la PK';

ALTER TABLE DBA.TAB01
ADD CONSTRAINT PK PRIMARY KEY (C1);

CREATE INDEX DBA.I02 
ON DBA.TAB01 (C2)
CLUSTER;
COMMENT ON INDEX DBA.I02 IS 'Index clusteur';


values( 32000 * rand() );
values( CAST(32000 * rand() AS INTEGER) );

-- sous unix
-- db2 "begin atomic declare i integer; set i = 0; while ( i < 10 ) do set i = i + 1; insert into DBA.TAB01 values(i, i); end while; end"

truncate table DBA.TAB01 immediate;
-- chargement d'un table par boucle
--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 1E6) do set i = i + 1; 
insert into DBA.TAB01 values(i, CAST(2147483647 * rand() AS INTEGER)); 
end while; 
end@
--#SET TERMINATOR ;

SELECT * FROM DBA.TAB01 WITH UR;

CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB01 with distribution and detailed indexes all');
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB02 with distribution and detailed indexes all');
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB03 with distribution and detailed indexes all');
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB04 with distribution and detailed indexes all');
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB05 with distribution and detailed indexes all');


--- organisation de la table
CALL SYSPROC.REORGCHK_TB_STATS ( 'T', 'DBA.TAB01');
SELECT *
FROM SESSION.TB_STATS A
WHERE 1=1 
--AND REORG LIKE '%*%'
;

-- > la table est bien organisée: créé en une seule fois
--TABLE_SCHEMA TABLE_NAME DATAPARTITIONNAME CARD  OVERFLOW NPAGES FPAGES ACTIVE_BLOCKS TSIZE  F1 F2  F3  REORG
-- ------------ ---------- ----------------- ----- -------- ------ ------ ------------- ------ -- --- --- -----
-- DBA          TAB01                        10000        0     19     19            -1 150000  0 100 100 ---


--- organisation des index
CALL SYSPROC.REORGCHK_IX_STATS ( 'T', 'DBA.TAB01');
SELECT *
FROM SESSION.IX_STATS A;

-- index cluster avec mauvais cluster ratio F4 16 devrait être > 80
--TABLE_SCHEMA TABLE_NAME INDEX_SCHEMA INDEX_NAME DATAPARTITIONNAME INDCARD NLEAF NUM_EMPTY_LEAFS NLEVELS NUMRIDS_DELETED FULLKEYCARD LEAF_RECSIZE NONLEAF_RECSIZE LEAF_PAGE_OVERHEAD NONLEAF_PAGE_OVERHEAD PCT_PAGES_SAVED F4  F5  F6 F7 F8 REORG
-- ------------ ---------- ------------ ---------- ----------------- ------- ----- --------------- ------- --------------- ----------- ------------ --------------- ------------------ --------------------- --------------- --- --- -- -- -- -----
-- DBA          TAB01      DBA          I01                            10000    18               0       2               0       10000            2               2               1894                  1894               0 100 102 -1  0  0 -----
-- DBA          TAB01      DBA          I02                            10000    25               0       2               0        8546            2               2               1894                  1894               0  16  68 -1  0  0 *----

-- Construction tables des index a utiser pour la reorg d'une table / Début -----------------------
-- recherche de l'index sur lequel réorganiser une table 
-- sur l'index cluster s'il existe
-- sinon sur l'index de la PK s'il existe
-- sinon sur l'index unique sans PK, si un seul index unique sur la table
-- sinon sur aucun index
-----------------------------------
WITH
-- CTE1: index cluster
CTE1 (PRIORITY, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME)
AS (SELECT 1, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME 
FROM SYSCAT.INDEXES
WHERE INDEXTYPE = 'CLUS' -- index CLUSTER
)
,
-- CTE2: index porteur de la PK
CTE2 (PRIORITY, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME)
AS (SELECT 2, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME 
FROM SYSCAT.INDEXES
WHERE UNIQUERULE = 'P' -- index porteur de la PK
)
,
-- CTE3: -- index unique non porteur de PK (si un seul index unique sur la table)
CTE3 (PRIORITY, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME)
AS (SELECT 3, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME 
FROM SYSCAT.INDEXES A
WHERE UNIQUERULE = 'U' -- index unique non porteur de PK
AND NOT EXISTS ( SELECT 1 FROM SYSCAT.INDEXES B
                 WHERE A.TABSCHEMA = B.TABSCHEMA
                 AND A.TABNAME = B.TABNAME
                 AND ( A.INDSCHEMA <> B.INDSCHEMA
                    OR A.INDNAME <> B.INDNAME  )
                 )
)
,
-- CTE_INDEX union CTE1 CTE2 CTE3 
CTE_INDEX (PRIORITY, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME)
AS (
SELECT  * FROM CTE1
UNION
SELECT * FROM CTE2 -- CTE2 si pas dans CTE1
WHERE 
   NOT EXISTS ( 
   SELECT 1 FROM CTE1
   WHERE CTE2.TABSCHEMA = CTE1.TABSCHEMA
     AND CTE2.TABNAME = CTE1.TABNAME)
UNION
SELECT  * FROM CTE3 -- CTE2 si pas dans CTE1 et CTE2
WHERE 
   NOT EXISTS ( 
      SELECT 1 FROM CTE1
      WHERE CTE3.TABSCHEMA = CTE1.TABSCHEMA
        AND CTE3.TABNAME = CTE1.TABNAME)
   AND NOT EXISTS ( 
      SELECT 1 FROM CTE2
      WHERE CTE3.TABSCHEMA = CTE2.TABSCHEMA
        AND CTE3.TABNAME = CTE2.TABNAME)
)
-- Construction tables des index a utiser pour la reorg d'une table / Fin --------------------
SELECT * FROM CTE_INDEX        
ORDER BY TABSCHEMA, TABNAME
;

CALL SYSPROC.REORGCHK_TB_STATS ( 'T', 'ALL'); -- toutes les tables de tous les schémas
------------ intégration dans requête db2_reorg_runstat_p.sh V1.12
WITH
CTE0 (DISPO)
AS (VALUES('OFFLINE')) -- pour test mise au point dans éditeur
-- (VALUES('${DISPO}'))  -- pour script
,
-- Construction tables des index a utiser pour la reorg d'une table / Début -----------------------
-----------------------------------
-- Recherche de l'index sur lequel réorganiser une table:
-- sur l'index cluster s'il existe
-- sinon sur l'index de la PK s'il existe
-- sinon sur l'index unique sans PK, si un seul index unique sur la table
-- sinon sur aucun index
-----------------------------------
-- CTE1: index cluster
CTE1 (PRIORITY, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME)
AS (SELECT 1, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME 
FROM SYSCAT.INDEXES
WHERE INDEXTYPE = 'CLUS' -- index CLUSTER
)
,
-- CTE2: index porteur de la PK
CTE2 (PRIORITY, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME)
AS (SELECT 2, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME 
FROM SYSCAT.INDEXES
WHERE UNIQUERULE = 'P' -- index porteur de la PK
)
,
-- CTE3: -- index unique non porteur de PK (si un seul index unique sur la table)
CTE3 (PRIORITY, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME)
AS (SELECT 3, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME 
FROM SYSCAT.INDEXES A
WHERE UNIQUERULE = 'U' -- index unique non porteur de PK
AND NOT EXISTS ( SELECT 1 FROM SYSCAT.INDEXES B
                 WHERE A.TABSCHEMA = B.TABSCHEMA
                 AND A.TABNAME = B.TABNAME
                 AND ( A.INDSCHEMA <> B.INDSCHEMA
                    OR A.INDNAME <> B.INDNAME  )
                 )
)
,
-- CTE_INDEX union CTE1 CTE2 CTE3 
CTE_INDEX (PRIORITY, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME)
AS (
SELECT  * FROM CTE1
UNION
SELECT * FROM CTE2 -- CTE2 si pas dans CTE1
WHERE 
   NOT EXISTS ( 
   SELECT 1 FROM CTE1
   WHERE CTE2.TABSCHEMA = CTE1.TABSCHEMA
     AND CTE2.TABNAME = CTE1.TABNAME)
UNION
SELECT  * FROM CTE3 -- CTE2 si pas dans CTE1 et CTE2
WHERE 
   NOT EXISTS ( 
      SELECT 1 FROM CTE1
      WHERE CTE3.TABSCHEMA = CTE1.TABSCHEMA
        AND CTE3.TABNAME = CTE1.TABNAME)
   AND NOT EXISTS ( 
      SELECT 1 FROM CTE2
      WHERE CTE3.TABSCHEMA = CTE2.TABSCHEMA
        AND CTE3.TABNAME = CTE2.TABNAME)
)
-- Construction tables des index a utiser pour la reorg d'une table / Fin --------------------
SELECT
------------- REORG de la table
'CALL SYSPROC.ADMIN_CMD (''REORG TABLE ' concat rtrim(A0.TABLE_SCHEMA) concat '.\"' concat rtrim(A0.TABLE_NAME) concat '\"' 
-- insertion reorg sur PK / début
concat 
CASE WHEN CTE_INDEX.INDNAME IS NOT NULL
  THEN ' INDEX ' concat rtrim(CTE_INDEX.INDSCHEMA) concat '.' concat rtrim(CTE_INDEX.INDNAME)
  ELSE ''
END 
-- insertion reorg sur PK / fin
-- insertion clause ONLINE / début
concat
CASE WHEN CTE0.DISPO = 'ONLINE'
  THEN  ' ALLOW READ ACCESS'
  ELSE ''
END 
-- insertion clause ONLINE / fin
concat ' USE ' concat max(C.TBSPACE) concat ''');'
------------- REORG des index de la table
concat
CASE WHEN I2.TABSCHEMA IS NOT NULL
  THEN -- au moins un index 
    chr(10) concat -- saut de ligne unix
    'CALL SYSPROC.ADMIN_CMD (''REORG INDEXES ALL FOR TABLE ' concat rtrim(A0.TABLE_SCHEMA) concat '.\"' concat rtrim(A0.TABLE_NAME) concat '\"'
  -- insertion clause ONLINE / début
    concat
    CASE WHEN CTE0.DISPO = 'ONLINE'
      THEN  ' ALLOW READ ACCESS'
    ELSE ''
    END
    concat ''');'
  ELSE '' -- pas d'index
END 
------------- RUNSTATS de la table et des index
concat chr(10) concat -- saut de ligne unix
'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(A0.TABLE_SCHEMA) concat '.\"' concat rtrim(A0.TABLE_NAME) concat '\"'
concat ' with distribution and detailed indexes all'
-- insertion clause ONLINE 1
concat
CASE WHEN CTE0.DISPO = 'ONLINE'
  THEN ' ALLOW WRITE ACCESS'
  ELSE ''
END 
-- insertion clause sample
concat
CASE 
 when A1.CARD >= 1E7  -- 10 %                                 
 then
     ' TABLESAMPLE BERNOULLI (10)'
 when A1.CARD >= 1E6 and A1.CARD < 1E7   -- 30 %
 then
     ' TABLESAMPLE BERNOULLI (30)'
 else -- 100 %
     ''
END
-- insertion clause ONLINE 2
concat
CASE WHEN CTE0.DISPO = 'ONLINE'
  THEN ' UTIL_IMPACT_PRIORITY 30'
  ELSE ''
END 
concat ''');'
FROM 
CTE0
INNER JOIN SESSION.TB_STATS A0 ON (1=1)
INNER JOIN SYSCAT.TABLES A1 ON ( A0.TABLE_SCHEMA = A1.TABSCHEMA AND A0.TABLE_NAME = A1.TABNAME)
INNER JOIN SYSCAT.TABLESPACES B ON ( A1.TBSPACE = B.TBSPACE) -- tbs table
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE) -- tbs temporaire systeme
LEFT OUTER JOIN CTE_INDEX -- table des index a utiliser pour la reorg
ON (A0.TABLE_SCHEMA = CTE_INDEX.TABSCHEMA AND A0.TABLE_NAME = CTE_INDEX.TABNAME)
LEFT OUTER JOIN SYSCAT.INDEXES I2 -- recherche si au moins un index sur la table
ON (A0.TABLE_SCHEMA = I2.TABSCHEMA AND A0.TABLE_NAME = I2.TABNAME AND I2.IID = 1) 
WHERE 1=1 
and A0.REORG LIKE '%*%'
and A1.TYPE = 'T' -- table
and C.DATATYPE = 'T' -- System temporary tables only
GROUP BY CTE_INDEX.INDSCHEMA, CTE_INDEX.INDNAME, A0.TABLE_SCHEMA, A0.TABLE_NAME, CTE0.DISPO, I2.TABSCHEMA, A1.CARD
ORDER BY A0.TABLE_SCHEMA, A0.TABLE_NAME
FOR FETCH ONLY
;


--------------------------------------------------------

SELECT INDSCHEMA, INDNAME
FROM SYSCAT.INDEXES I
WHERE
TABSCHEMA = 'DBA'
AND TABNAME = 'TAB01'
AND INDEXTYPE = 'CLUS' -- index CLUSTER
OR UNIQUERULE = 'P' -- index porteur de la PK
;


SELECT INDSCHEMA, INDNAME
FROM SYSCAT.INDEXES I
WHERE
TABSCHEMA = 'DBA'
AND TABNAME = 'TAB01'
AND INDEXTYPE = 'CLUS' -- index CLUSTER
OR UNIQUERULE = 'P' -- index porteur de la PK
;

----------
SELECT  
a.TABSCHEMA 
,a.TABNAME
,a.TYPE
from syscat.tables a
where 
tabschema = 'DBA'
and tabname like  'TAB0%'
ORDER BY a.TABNAME
FOR FETCH ONLY
;









