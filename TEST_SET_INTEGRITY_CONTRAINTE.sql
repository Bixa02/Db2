-------------------------------------------
-- test SET INTEGRITY après LOAD
-------------------------------------------
--- créer sous SAMPLE
DROP TABLE DBA.TAB01;
DROP TABLE DBA.TAB02;
DROP SCHEMA DBA RESTRICT;

-----------------------

CREATE SCHEMA DBA;
COMMENT ON SCHEMA DBA IS 'schéma de test';

CREATE TABLE DBA.TAB01 ( COL1 SMALLINT NOT NULL);
COMMENT ON TABLE DBA.TAB01 IS 'table mère';

ALTER TABLE DBA.TAB01 
ADD CONSTRAINT PK PRIMARY KEY (COl1);

INSERT INTO DBA.TAB01 VALUES (1), (2);

CREATE TABLE DBA.TAB02 ( COL1 SMALLINT, COL2 CHAR(1));
COMMENT ON TABLE DBA.TAB02 IS 'table fille';

ALTER TABLE DBA.TAB02 
ADD CONSTRAINT FK_TAB01 FOREIGN KEY (COL1) REFERENCES DBA.TAB01;

INSERT INTO DBA.TAB02 VALUES (1, 'A'), (2, 'B') ;

----------------------
-- test intégrité
-- désactivation de l'intégrité
-- ajout une colonne en violation
----------------------
SET INTEGRITY FOR DBA.TAB02 OFF; -- met en état set integrity pending / différent de suspendre l'intégrité
INSERT INTO DBA.TAB02 VALUES (3, 'A'); -- marche pas, intégrité encore controlée
SET INTEGRITY FOR DBA.TAB02 IMMEDIATE CHECKED; -- met en état Normal

-- forcer violation par load
-- marche que en CLP
-- db2 "DECLARE C1 CURSOR FOR VALUES (3, 'A')"
-- db2 "LOAD FROM C1 OF CURSOR INSERT INTO DBA.TAB02"

-- force suppression verif contrainte
SET INTEGRITY FOR DBA.TAB02 ALL IMMEDIATE UNCHECKED; -- met en état Normal sans vérif de la contrainte

-- $01 21 tables/vues en état invalide
SELECT 
substr(a.TABSCHEMA, 1, 20) as SCHEMA
,substr(a.TABNAME, 1, 40) as TABNAME
,a.TYPE 
,a.STATUS
,A.ACCESS_MODE
,a.CONST_CHECKED
,a.CREATE_TIME
,a.ALTER_TIME
,a.INVALIDATE_TIME
,a.STATS_TIME
--,a.LASTUSED
,a.PARTITION_MODE
FROM SYSCAT.TABLES a
WHERE 1=1 
AND ( a.STATUS <> 'N' 
OR CONST_CHECKED <> 'YYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY'
OR A.ACCESS_MODE <> 'F' -- F = Full access
)  
--AND TABSCHEMA = 'DBA'
--AND TABSCHEMA = 'EV40'
ORDER BY a.TABSCHEMA, a.TABNAME 
FOR FETCH ONLY;


SELECT * FROM DBA.TAB02 ;

-- après load violant la contrainte
-- SCHEMA               TABNAME                                  TYPE STATUS ACCESS_MODE CONST_CHECKED                    CREATE_TIME             ALTER_TIME                 INVALIDATE_TIME         STATS_TIME PARTITION_MODE
-- -------------------- ---------------------------------------- ---- ------ ----------- -------------------------------- ----------------------- -------------------------- ----------------------- ---------- --------------
-- DBA                  TAB02                                    T    C      N           NYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY 2013-04-04 09:07:40.226 2013-04-04 09:07:40.249002 2013-04-04 09:09:03.202 NULL        

-- après forçage SET INTEGRITY FOR DBA.TAB02 ALL IMMEDIATE UNCHECKED
 
-- SCHEMA               TABNAME                                  TYPE STATUS ACCESS_MODE CONST_CHECKED                    CREATE_TIME             ALTER_TIME                 INVALIDATE_TIME         STATS_TIME PARTITION_MODE
-- -------------------- ---------------------------------------- ---- ------ ----------- -------------------------------- ----------------------- -------------------------- ----------------------- ---------- --------------
-- DBA                  TAB02                                    T    N      F           UYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY 2013-04-04 09:07:40.226 2013-04-04 09:07:40.249002 2013-04-04 09:12:14.848 NULL        
 
 
