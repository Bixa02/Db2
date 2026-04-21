------------------- jeux essai DB partionnement sur P4DDEV1
-- CREATE DATABASE PARTITION GROUP "EPMGROUP" ON DBPARTITIONNUMS (1, 2);
-- SGDMCOM01BIG IN DATABASE PARTITION GROUP EPMGROUP 
------------------- jeux essai partionnement sur FCMW
-- CREATE DATABASE PARTITION GROUP "DPG_01_END" ON DBPARTITIONNUMS (1, 2);
-- CREATE LARGE TABLESPACE "CMW_DA16DP01" IN DATABASE PARTITION GROUP DPG_01_END .....
DROP TABLE TEST.TAB01;
DROP TABLE TEST.TAB02;

-- table partitionnée implicitement sur 1ere colonne sur tbs partitionné 
CREATE TABLE TEST.TAB01 (COL1 CHAR(1)) IN CMW_DA16DP01;
INSERT INTO TEST.TAB01 VALUES('a'), ('b'), ('c'),('d'), ('e'), ('f'), ('g'), ('h'), ('i');

-- table partitionnée sur tbs partitionné
CREATE TABLE TEST.TAB02 (COL1 CHAR(1)) DISTRIBUTE  BY HASH (COL1) IN CMW_DA16DP01;
INSERT INTO TEST.TAB02 VALUES('a'), ('b'), ('c'),('d'), ('e'), ('f'), ('g'), ('h'), ('i');

SELECT COL1, DBPARTITIONNUM(COL1) FROM TEST.TAB01 order by COL1;
SELECT COL1, DBPARTITIONNUM(COL1) FROM TEST.TAB02 order by COL1;

-- vérif redistribution
UPDATE TEST.TAB01 SET COL1 = 'a';
UPDATE TEST.TAB02 SET COL1 = 'a';


------------------- 

-- table non partitionnées sur tablespaces partitionnés     
SELECT  
a.TABSCHEMA, 
a.TABNAME,
a.CARD,
a.TBSPACE,
a.INDEX_TBSPACE,
a.PARTITION_MODE
FROM SYSCAT.TABLES a
WHERE 1=1 
AND a.PARTITION_MODE <> ' ' 
AND a.TBSPACE not like '%DP%'
and a.type = 'T'
ORDER BY TABNAME
 FOR FETCH ONLY;

-----------------------------------------------------------------------

------------------- jeux essai DB partionnement sur CMW
DROP TABLE TEST.TAB02;

-- table partitionnée sur tbs partitionné
CREATE TABLE TEST.TAB02 (COL1 CHAR(1), COL2 CHAR(2)) DISTRIBUTE BY HASH (COL1) 
IN TECH01T01_DA16DP01;
INSERT INTO TEST.TAB02 VALUES 
('a', 'x'), ('b', 'x'), ('c', 'x'),('d', 'x'), ('e', 'x'), ('f', 'x'), ('g', 'x'), ('h', 'x'), ('i', 'x');


SELECT COL1, DBPARTITIONNUM(COL1) FROM TEST.TAB02 order by COL1;

SELECT DBPARTITIONNUM(COL1) as part , count(*) as nb FROM TEST.TAB02 
group by DBPARTITIONNUM(COL1) order by 1;


-- vérif redistribution
UPDATE TEST.TAB02 SET COL1 = 'a';

ALTER TABLE TEST.TAB02 DROP DISTRIBUTION;

ALTER TABLE TEST.TAB02 ADD DISTRIBUTE BY HASH (COL2);



