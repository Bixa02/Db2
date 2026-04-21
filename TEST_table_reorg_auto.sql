-------------------------------------------------------
-- §100 jeu essai creation table désorganisée pour voir si déclenche reorg automatique
-- version 2025-02-24 insert, update, delete dans LUW séparées / desactivation commit implicite / limitation nb fonction hex()
-- ajout runstat après insert pour perf de l'update
-- 2025 LPB DBPRF101 nblig = 1E6 : duration 14 s
-------------------------------------------------------
-- nohup db2 connect to DBPRF101;db2 -tvf TEST_reorg.sql > TEST_reorg.log &
--#SET TERMINATOR ;
DROP TABLE DBA.TAB100;
CREATE TABLE DBA.TAB100 (
 C1 INTEGER   -- int croissant
,C2 INTEGER   -- int aléatoire
,C3 VARCHAR(160) -- char aléatoire
)
IN DBA;
COMMENT ON TABLE DBA.TAB100 IS 'table de test reorg automatique';

CREATE INDEX DBA.TAB100_I01 ON DBA.TAB100 (C1 ASC);
CREATE INDEX DBA.TAB100_I02 ON DBA.TAB100 (C2 ASC) CLUSTER;

CREATE OR REPLACE VARIABLE nblig bigint;
set nblig = 1E6;

values('Start insert : ',current timestamp);

-- désactivation commit implicite
--UPDATE COMMAND OPTIONS USING C OFF;

--#SET TERMINATOR @
BEGIN ATOMIC
declare i int;
set i = 0;
-- LUW insert
WHILE i < nblig DO 
   INSERT INTO DBA.TAB100(C1,C2,C3) VALUES(i, int(rand()*nblig), 'insert init'); 
   SET i=i+1; 
END WHILE;
END@

commit@
values('End insert   : ',current timestamp)@

CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB100 with distribution and detailed indexes all')@

values('Start update : ',current timestamp)@

-- MAJ C3 chaine aléatoire de longueur aléatoire entre 0 et 160 char
CREATE OR REPLACE VARIABLE v1 char(16)@
set v1=hex(rand())@
CREATE OR REPLACE VARIABLE v2 char(160)@
set v2=substr (v1 || v1 || v1 || v1 || v1 || v1 || v1 || v1 || v1 || v1, 1,INT(160*RAND()))@

-- LUW update
BEGIN ATOMIC
declare i int;
set i = 0;
WHILE i < nblig DO 
-- MAJ C3 chaine aléatoire de longueur aléatoire entre 0 et 160 char
   UPDATE DBA.TAB100
   SET C3=substr (v2, 1,INT(160*RAND()))
   WHERE C1=i; 
   SET i=i+1; 
END WHILE;
END@

commit@
values('End update   : ',current timestamp)@
values('Start delete : ',current timestamp)@

-- LUW delete 
-- suppression 30% des lignes : valeur moyenne C2 = nblig*0.5 et 30% = < 0.7
BEGIN ATOMIC
DELETE FROM DBA.TAB100
   WHERE C2 < nblig*0.5*0.7;
   END@

commit@

--#SET TERMINATOR ;
values('End delete   : ',current timestamp);

DROP VARIABLE nblig;
DROP VARIABLE v1;
DROP VARIABLE v2;

Select count(*)
FROM DBA.TAB100 with UR
;

Select *
FROM DBA.TAB100 
limit 10 with UR
;

-- voir organisation
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB100 with distribution and detailed indexes all');

CALL SYSPROC.REORGCHK_TB_STATS ( 'T', 'DBA.TAB100');

-- lecture de la table temporaire SESSION.TB_STATS * SYSCAT.TABLES
SELECT
 substr(A.TABLE_SCHEMA,1,10) SCHEMA
,substr(A.TABLE_NAME,1,50) TABLE
,T.COMPRESSION
,T.TABLEORG
,substr(A.DATAPARTITIONNAME,1,30) DATAPARTITIONNAME
,A.CARD, A.OVERFLOW
,A.NPAGES ,A.FPAGES
,A.ACTIVE_BLOCKS
,cast(cast(A.TSIZE as DECIMAL(18,3))/(1024*1024*1024) as DECIMAL(18,3)) TSIZE_GO
,A.F1, A.F2, A.F3, A.REORG
FROM SESSION.TB_STATS A
INNER JOIN SYSCAT.TABLES T
ON (A.TABLE_SCHEMA = T.TABSCHEMA and A.TABLE_NAME = T.TABNAME)
WHERE 'A'<>'@exclude@'
AND TABLE_NAME = 'TAB100'
ORDER BY A.TABLE_SCHEMA, A. TABLE_NAME, A.DATAPARTITIONNAME
FOR READ ONLY WITH UR;

CALL SYSPROC.REORGCHK_IX_STATS ( 'T', 'DBA.TAB100');

-- lecture de la table temporaire SESSION.IX_STATS
SELECT
 substr(I.TABLE_SCHEMA,1,10) SCHEMA
,substr(I.TABLE_NAME,1,50) TABLE
,substr(I.INDEX_SCHEMA,1,10) INDEX_SCHEMA
,substr(I.INDEX_NAME,1,50) INDEX
,substr(I.DATAPARTITIONNAME,1,30) DATAPARTITIONNAME
,I.INDCARD   
,I.NLEAF   
,I.NUM_EMPTY_LEAFS 
,I.NLEVELS 
,I.NUMRIDS_DELETED 
,I.FULLKEYCARD 
,I.LEAF_RECSIZE 
,I.NONLEAF_RECSIZE 
,I.LEAF_PAGE_OVERHEAD 
,I.NONLEAF_PAGE_OVERHEAD 
,I.PCT_PAGES_SAVED 
,I.F4  
,I.F5  
,I.F6  
,I.F7  
,I.F8 
,I.REORG
FROM SESSION.IX_STATS I
WHERE 'A'<>'@exclude@'
--AND I.REORG LIKE '%*%'
--AND I.REORG NOT LIKE '*----' -- F4 mauvais cluster ratio pas évitable
--AND I.TABLE_SCHEMA like 'SCHM%'
--AND I.TABLE_NAME = 'TAB100'
ORDER BY I.TABLE_SCHEMA, I.TABLE_NAME, I.INDEX_NAME, I.DATAPARTITIONNAME
FOR READ ONLY WITH UR;