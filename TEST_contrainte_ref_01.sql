---------------------------------------------------
-- jeu de test pour requête permettant un set integrity en une seule fois
-- en traitant les tables parentes en premier
---------------------------------------------------
--- créer sous SAMPLE
--DROP SCHEMA DBA RESTRICT;
--CREATE SCHEMA DBA;
--COMMENT ON SCHEMA DBA IS 'schéma de test';
DROP TABLE DBA.TAB05;
DROP TABLE DBA.TAB04;
DROP TABLE DBA.TAB02;
DROP TABLE DBA.TAB03;
DROP TABLE DBA.TAB01;
DROP TABLE DBA.TAB10;
DROP TABLE DBA.TAB11;

CREATE TABLE DBA.TAB01 ( COL1 SMALLINT NOT NULL);
COMMENT ON TABLE DBA.TAB01 IS 'table mère de TAB02';
ALTER TABLE DBA.TAB01 
ADD CONSTRAINT PK PRIMARY KEY (COl1);
INSERT INTO DBA.TAB01 VALUES (1), (2);

CREATE TABLE DBA.TAB02 ( COL1 SMALLINT, COL2 CHAR(1));
COMMENT ON TABLE DBA.TAB02 IS 'table fille de TAB01';
ALTER TABLE DBA.TAB02 
ADD CONSTRAINT FK_TAB01 FOREIGN KEY (COL1) REFERENCES DBA.TAB01;
INSERT INTO DBA.TAB02 VALUES (1, 'A'), (2, 'B') ;

CREATE TABLE DBA.TAB10 ( COL2 SMALLINT NOT NULL);
COMMENT ON TABLE DBA.TAB10 IS 'table mère de TAB03';
ALTER TABLE DBA.TAB10 
ADD CONSTRAINT PK PRIMARY KEY (COl2);
INSERT INTO DBA.TAB10 VALUES (1), (2);

CREATE TABLE DBA.TAB03 ( COL1 SMALLINT, COL2 SMALLINT NOT NULL);
COMMENT ON TABLE DBA.TAB03 IS 'table fille de TAB01, TAB10 et mère de TAB04';
ALTER TABLE DBA.TAB03 
ADD CONSTRAINT PK PRIMARY KEY (COL2)
ADD CONSTRAINT FK_TAB01 FOREIGN KEY (COL1) REFERENCES DBA.TAB01
ADD CONSTRAINT FK_TAB10 FOREIGN KEY (COL2) REFERENCES DBA.TAB10;
INSERT INTO DBA.TAB03 VALUES (1, 1), (2, 2) ;

CREATE TABLE DBA.TAB04 ( COL2 SMALLINT NOT NULL, COL3 CHAR(1));
COMMENT ON TABLE DBA.TAB04 IS 'table fille de TAB03 mère de TAB05';
ALTER TABLE DBA.TAB04 
ADD CONSTRAINT PK PRIMARY KEY (COL2)
ADD CONSTRAINT FK_TAB03 FOREIGN KEY (COL2) REFERENCES DBA.TAB03;
INSERT INTO DBA.TAB04 VALUES (1, 'A'), (2, 'B') ;

CREATE TABLE DBA.TAB05 ( COL2 SMALLINT);
COMMENT ON TABLE DBA.TAB05 IS 'table fille de TAB04 ';
ALTER TABLE DBA.TAB05 
ADD CONSTRAINT FK_TAB04 FOREIGN KEY (COL2) REFERENCES DBA.TAB04;
INSERT INTO DBA.TAB05 VALUES (1), (2) ;

CREATE TABLE DBA.TAB11 ( COL1 SMALLINT NOT NULL);
COMMENT ON TABLE DBA.TAB11 IS 'table sans PK';
INSERT INTO DBA.TAB11 VALUES (1), (2);

---------------------------------------------------

----------------------------------------------
-- §04C 30 SYSCAT.REFERENCES FK foreign key constraint
----------------------------------------------
-- CONSTNAME		 	Name of the constraint.
-- TABSCHEMA		 	Schema name of the dependent table.
-- TABNAME		 	Unqualified name of the dependent table.
-- OWNER		 	Authorization ID of the owner of the constraint.
-- OWNERTYPE	
-- 	S = The owner is the system
-- 	U = The owner is an individual user
-- REFKEYNAME		 	Name of the parent key.
-- REFTABSCHEMA	 	Schema name of the parent table.
-- REFTABNAME		 	Unqualified name of the parent table.
-- COLCOUNT		 	Number of columns in the foreign key.
-- DELETERULE		 	Delete rule.
-- 	A = NO ACTION
-- 	C = CASCADE
-- 	N = SET NULL
-- 	R = RESTRICT
-- UPDATERULE		 	Update rule.
-- 	A = NO ACTION
-- 	R = RESTRICT
-- CREATE_TIME		 	Time at which the constraint was defined.
-- FK_COLNAMES		 	This column is no longer used and will be removed in a future release. Use SYSCAT.KEYCOLUSE for this information.
-- PK_COLNAMES		 	This column is no longer used and will be removed in a future release. Use SYSCAT.KEYCOLUSE for this information.
----------------------------------------------
SELECT 
A.CONSTNAME
,A.TABSCHEMA
,A.TABNAME	
,A.OWNER	
,A.OWNERTYPE	
,A.REFKEYNAME
,A.REFTABSCHEMA	
,A.REFTABNAME	
,A.COLCOUNT		
,A.DELETERULE	
,A.UPDATERULE
,A.CREATE_TIME
,A.FK_COLNAMES
,A.PK_COLNAMES
FROM SYSCAT.REFERENCES A
WHERE 1=1
AND (A.TABNAME in ( 'TRCOHII', 'TRCOHMD', 'TRCOZPI')
OR REFTABNAME in ( 'TRCOHII', 'TRCOHMD', 'TRCOZPI'))
ORDER BY A.TABSCHEMA, A.TABNAME	
;

----------------------------------------------
-- §500_60 20 GENERATION SET INTEGRITY table en check pending / req récursive dans l'ordre de hiérarchie des FK 
-- ex: db2 set integrity for XX01.TACPCOP immediate checked;
----------------------------------------------
-- requête récursive avec PTY = 
-- n:0  pour tables de niveau le plus haut (sans FK)
-- n+1: tables avec FK sur table niv n
-------------------------------------------
WITH C1 (PTY, TABSCHEMA, TABNAME) AS 
-- n:0  pour tables de niveau le plus haut (sans FK)
(
SELECT 0, TABSCHEMA, TABNAME
FROM SYSCAT.TABLES A
WHERE 
TYPE = 'T'
AND NOT EXISTS (SELECT * FROM SYSCAT.REFERENCES B
WHERE A.TABSCHEMA = B.TABSCHEMA
AND A.TABNAME = B.TABNAME)
-- n+1: tables sur qui ont une FK sur le niveau précédent
UNION ALL
SELECT C1.PTY + 1, A.TABSCHEMA, A.TABNAME
FROM C1, SYSCAT.REFERENCES A
WHERE C1.TABSCHEMA = A.REFTABSCHEMA
    AND C1.TABNAME = A.REFTABNAME 
AND C1.PTY < 10
)
, C2 (PTY, TABSCHEMA, TABNAME) AS
(SELECT 
DISTINCT MIN(PTY), TABSCHEMA, TABNAME 
FROM C1
WHERE 1=1
AND TABSCHEMA NOT IN ('SYSIBM', 'SYSTOOLS')
GROUP BY TABSCHEMA, TABNAME
)

select A.*, B.* 
from SYSCAT.TABLES A
INNER JOIN C2 B ON 
  (     A.TABSCHEMA = B.TABSCHEMA
    AND A.TABNAME = B.TABNAME ) 
where 1 = 1
and A.TYPE = 'T'
and A.STATUS = 'C' 
ORDER BY B.PTY, A.TABSCHEMA, A.TABNAME
for fetch only ;

-------------------------------------------
-- requête récursive avec PTY = 
-- n:0  pour tables de niveau le plus haut (sans FK)
-- n+1: tables avec FK sur table niv n
-------------------------------------------
WITH C1 (PTY, TABSCHEMA, TABNAME) AS 
-- n:0  pour tables de niveau le plus haut (sans FK)
(
SELECT 0, TABSCHEMA, TABNAME
FROM SYSCAT.TABLES A
WHERE 
TYPE = 'T'
AND NOT EXISTS (SELECT * FROM SYSCAT.REFERENCES B
WHERE A.TABSCHEMA = B.TABSCHEMA
AND A.TABNAME = B.TABNAME)
-- n+1: tables sur qui ont une FK sur le niveau précédent
UNION ALL
SELECT C1.PTY + 1, A.TABSCHEMA, A.TABNAME
FROM C1, SYSCAT.REFERENCES A
WHERE C1.TABSCHEMA = A.REFTABSCHEMA
    AND C1.TABNAME = A.REFTABNAME 
AND C1.PTY < 10
)
, C2 (PTY, TABSCHEMA, TABNAME) AS
(SELECT 
DISTINCT MIN(PTY), TABSCHEMA, TABNAME 
FROM C1
WHERE 1=1
AND TABSCHEMA NOT IN ('SYSIBM', 'SYSTOOLS')
GROUP BY TABSCHEMA, TABNAME
)
SELECT * FROM C2
ORDER BY PTY, TABSCHEMA, TABNAME;





















