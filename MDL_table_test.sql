------------------------------------------------------------
-- jeux de test
-- 2022-07-13 B
------------------------------------------------------------
-- TAB01 table with indexes and view
-- TAB01DP data partition table with indexes and view
-- TAB01P TAB01C  tables with FK constraint
-- TAB01 table with LOB
-- TAB01 table minimum et chargement
-- 1 table avec index unique, PK et vue
-- 2A 2 tables avec foreign key 1 colonne de TAB02 vers TAB01
-- 2B 2 tables avec foreign key à 2 col de TAB02 vers TAB01
-- test contrainte référentielle 01
-- TAB01 test si un select sur une seule colonne utilise un index sur cette colonne
-- test type TIMESTAMP
-- 10 chargement d'une table par boucle 
-- 11 chargement d'une table par CTE
-- 50 test effet compression sur jointure
------------------------------------------------------------

-----------------
-- TAB01 table with indexes and view
-----------------
DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 ( 
 C1 SMALLINT NOT NULL 
,C2 SMALLINT
,TS1 TIMESTAMP)
IN DBA_D INDEX IN DBA_I
COMPRESS YES;
COMMENT ON COLUMN DBA.TAB01.C1 IS 'col 1';
COMMENT ON TABLE DBA.TAB01 IS 'test Pascal DABADIE';

CREATE INDEX DBA.TAB01I01 
ON DBA.TAB01 (C1)
COMPRESS YES
COLLECT SAMPLED DETAILED STATISTICS;
COMMENT ON INDEX DBA.TAB01I01 IS 'Index C1';

CREATE INDEX DBA.TAB01I02 
ON DBA.TAB01 (C2)
COMPRESS YES
COLLECT SAMPLED DETAILED STATISTICS;
COMMENT ON INDEX DBA.TAB01I02 IS 'Index C2';

CREATE OR REPLACE VIEW DBA.TAB01V01 AS SELECT * FROM DBA.TAB01; 
COMMENT ON TABLE DBA.TAB01V01 IS 'View 1';

--values( 32000 * rand() );
--values( CAST(32000 * rand() AS SMALLINT) );

-- chargement table par boucle
--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 1E3 ) do set i = i + 1; 
insert into DBA.TAB01 values(
i, 
CAST(32000 * rand() AS SMALLINT)
,current timestamp); 
end while; 
end@
--#SET TERMINATOR ;

SELECT * FROM DBA.TAB01 WITH UR;

SELECT count(*) FROM DBA.TAB01 WITH UR;


select distinct C2
from DBA.TAB01
;

CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB01 with distribution and detailed indexes all');


DROP INDEX DBA.TAB01I01;
DROP INDEX DBA.TAB01I02; 
DROP VIEW DBA.TAB01V01; 

-----------------
-- TAB01DP data partition table with indexes and view
-----------------
DROP TABLE DBA.TAB01DP;
CREATE TABLE DBA.TAB01DP ( 
 C1 SMALLINT NOT NULL 
,C2 CHAR(1)
,TS1 TIMESTAMP)
INDEX IN DBA_I
PARTITION BY RANGE (C2) ( 
PARTITION P0 STARTING 'A' ENDING 'I' IN DBA_D INDEX IN DBA_I,
PARTITION P1 STARTING 'J' ENDING 'S' IN DBA_D INDEX IN DBA_I,
PARTITION P3 STARTING 'T' ENDING 'Z' IN DBA_D INDEX IN DBA_I
)
COMPRESS YES;
COMMENT ON TABLE DBA.TAB01DP IS 'test Pascal DABADIE';

-- chargement table par boucle
--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 1E3 ) do set i = i + 1; 
insert into DBA.TAB01DP values(
i, 
CHR(INT(RAND()*26)+65) -- random letter between A and Z
,current timestamp); 
end while; 
end@
--#SET TERMINATOR ;

CREATE INDEX DBA.TAB01DPI01 
ON DBA.TAB01DP (C1)
NOT PARTITIONED
COMPRESS YES;
COMMENT ON INDEX DBA.TAB01DPI01 IS 'Index C1';

CREATE INDEX DBA.TAB01DPI02 
ON DBA.TAB01DP (C2)
PARTITIONED
COMPRESS YES;
COMMENT ON INDEX DBA.TAB01DPI02 IS 'Index C2';

SELECT * FROM DBA.TAB01DP WITH UR;

CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB01DP with distribution and detailed indexes all');

-----------------
-- TAB01P TAB01C  tables with FK constraint
-----------------
DROP TABLE DBA.TAB01C;
DROP TABLE DBA.TAB01P;
CREATE TABLE DBA.TAB01P ( C1 SMALLINT NOT NULL);
COMMENT ON TABLE DBA.TAB01P IS 'Test Pascal DABADIE table parent';

ALTER TABLE DBA.TAB01P 
ADD CONSTRAINT PK PRIMARY KEY (C1);

INSERT INTO DBA.TAB01P VALUES (1), (2);

CREATE TABLE DBA.TAB01C ( C1 SMALLINT, C2 CHAR(1));
COMMENT ON TABLE DBA.TAB01C IS 'Test Pascal DABADIE table child';

ALTER TABLE DBA.TAB01C 
ADD CONSTRAINT FK_TAB01P FOREIGN KEY (C1) REFERENCES DBA.TAB01P;

CREATE INDEX DBA.TAB01CI01 
ON DBA.TAB01C (C1)
COMPRESS YES;
COMMENT ON INDEX DBA.TAB01CI01 IS 'Index C1';

CREATE INDEX DBA.TAB01CI02 
ON DBA.TAB01C (C2)
COMPRESS YES;
COMMENT ON INDEX DBA.TAB01CI01 IS 'Index C2';

INSERT INTO DBA.TAB01C VALUES (1, 'A'), (2, 'B') ;

CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB01P with distribution and detailed indexes all');
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB01C with distribution and detailed indexes all');

-----------------
-- TAB01 table with LOB
-----------------
DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 ( 
 C1 SMALLINT NOT NULL 
,C2 SMALLINT
,TS1 TIMESTAMP
,CL1 CLOB(2M)
)
IN DBA_D INDEX IN DBA_I LONG IN DBA_L 
COMPRESS YES;
COMMENT ON TABLE DBA.TAB01 IS 'test Pascal DABADIE';

-- chargement table par boucle
--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 1E1 ) do set i = i + 1; 
insert into DBA.TAB01 values(
 i 
,CAST(32000 * rand() AS SMALLINT)
,current timestamp
,TRANSLATE(CHAR(BIGINT(RAND() * 1E10)), 'abcdefghij', '1234567890') -- chaine aléatoire de 10 char
)
; 
end while; 
end@
--#SET TERMINATOR ;


SELECT * FROM DBA.TAB01 WITH UR;

SELECT count(*) FROM DBA.TAB01 WITH UR;

-----------------
-- TAB01 table minimum et chargement
-----------------
DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 ( 
 C1 SMALLINT NOT NULL 
)
IN DBA_D INDEX IN DBA_I
COMPRESS YES;
COMMENT ON TABLE DBA.TAB01 IS 'test Pascal DABADIE';

insert into DBA.TAB01 values(1); 


--values( 32000 * rand() );
--values( CAST(32000 * rand() AS SMALLINT) );

-- chargement table par boucle
--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 1E3 ) do set i = i + 1; 
insert into DBA.TAB01 values(
i 
); 
end while; 
end@
--#SET TERMINATOR ;

----------------------------------------
-- 1 table avec index unique, PK et vue
----------------------------------------
DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 ( 
C1 SMALLINT NOT NULL, 
C2 SMALLINT);
CREATE UNIQUE INDEX DBA.TAB01I01 
ON DBA.TAB01 (C1);
COMMENT ON INDEX DBA.TAB01I01 IS 'Index porteur de la PK';
ALTER TABLE DBA.TAB01
ADD CONSTRAINT PK PRIMARY KEY (C1);

DROP VIEW DBA.TAB01V1;
CREATE VIEW DBA.TAB01V1 AS
SELECT * FROM DBA.TAB01;

INSERT INTO DBA.TAB01 VALUES (1, 1), (2, 2) ;

SELECT * FROM DBA.TAB01;
SELECT * FROM DBA.TAB01V1;


----------------------------------------
-- 2A 2 tables avec foreign key 1 colonne de TAB02 vers TAB01
----------------------------------------
DROP TABLE DBA.TAB01;

CREATE TABLE DBA.TAB01 ( COL1 SMALLINT NOT NULL, COL2 CHAR(1), COL3 CLOB);
ALTER TABLE DBA.TAB01
ADD CONSTRAINT PK PRIMARY KEY (COL1);

DROP TABLE DBA.TAB02;
CREATE TABLE DBA.TAB02 ( COL1 SMALLINT NOT NULL);

ALTER TABLE DBA.TAB02
ADD CONSTRAINT FK FOREIGN KEY (COL1)
REFERENCES DBA.TAB01 (COL1);

INSERT INTO DBA.TAB01 VALUES (1, 'A', 'AAA'), (2, 'B', 'BBB') ;
INSERT INTO DBA.TAB02 VALUES (1) ;
-- INSERT INTO DBA.TAB02 VALUES (3) ;

----------------------------------------
-- 2B 2 tables avec foreign key à 2 col de TAB02 vers TAB01
----------------------------------------
DROP TABLE DBA.TAB01;
DROP TABLE DBA.TAB02;

CREATE TABLE DBA.TAB01 ( C1 SMALLINT NOT NULL, C2 CHAR(1) NOT NULL, C3 CHAR(1), C4 CLOB);
ALTER TABLE DBA.TAB01
ADD CONSTRAINT PK PRIMARY KEY (C1, C2);

CREATE TABLE DBA.TAB02 ( C1 SMALLINT NOT NULL, C2 CHAR(1));

ALTER TABLE DBA.TAB02
ADD CONSTRAINT FK_TAB01 FOREIGN KEY (C1, C2)
REFERENCES DBA.TAB01 (C1, C2);

CREATE INDEX DBA.TAB02_I01 ON DBA.TAB02
(C1 ASC, C2 ASC)
COLLECT SAMPLED DETAILED STATISTICS;

INSERT INTO DBA.TAB01 VALUES (1, 'A', 'B', 'AAA'), (2, 'B', 'V', 'BBB') ;
INSERT INTO DBA.TAB02 VALUES (1, 'A') ;

----------------------------------------
-- test contrainte référentielle 01
----------------------------------------
DROP TABLE DBA.TAB01;
DROP TABLE DBA.TAB02;
DROP SCHEMA DBA RESTRICT;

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
SET INTEGRITY FOR DBA.TAB02 OFF;
INSERT INTO DBA.TAB02 VALUES (3, 'A');

----------------------
-- TAB01 test si un select sur une seule colonne utilise un index sur cette colonne
----------------------
DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 ( C1 SMALLINT NOT NULL, C2 SMALLINT);
COMMENT ON TABLE DBA.TAB01 IS 'test Pascal DABADIE';
CREATE INDEX DBA.TAB01I01 
ON DBA.TAB01 (C1);
COMMENT ON INDEX DBA.TAB01I01 IS 'Index C1';

CREATE INDEX DBA.TAB01I02 
ON DBA.TAB01 (C2);
COMMENT ON INDEX DBA.TAB01I01 IS 'Index C2';


values( 32000 * rand() );
values( CAST(32000 * rand() AS SMALLINT) );

-- chargement d'un table par boucle
--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 1000 ) do set i = i + 1; 
insert into DBA.TAB01 values(i, CAST(32000 * rand() AS SMALLINT)); 
end while; 
end@
--#SET TERMINATOR ;


SELECT * FROM DBA.TAB01 WITH UR;

SELECT count(*) FROM DBA.TAB01 WITH UR;


select distinct C2
from DBA.TAB01
;

CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB01 with distribution and detailed indexes all');


----------------------------------------
-- test type TIMESTAMP
----------------------------------------
DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 ( 
COL1 TIMESTAMP(0),
COL2 TIMESTAMP(6),
COL3 TIMESTAMP(12)
);
COMMENT ON TABLE DBA.TAB01 IS 'test type TIMESTAMP';

INSERT INTO DBA.TAB01 VALUES (current timestamp, current timestamp, current timestamp) ;

SELECT * FROM DBA.TAB01 WITH UR;

-----------------------

SELECT * FROM DBA.TAB02 WITH UR;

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

--------------------------------
-- 10 chargement d'une table par boucle 
--------------------------------


-- marche lancé sous unix
-- db2 "begin atomic declare i int; set i = 0; while ( i < 10 ) do set i = i + 1; insert into DBA.TAB01 values(i, i); end while; end"

-- db2 "begin atomic declare i int; set i = 0; while ( i < 10 ) do set i = i + 1; insert into DBA.TAB01 values(values( CAST(32000 * rand() AS SMALLINT) ), i); end while; end"

-- sous data studio => set delimiteur @
-- chargement d'une table par boucle
begin atomic 
declare i int; set i = 0; 
while ( i < 1000 ) do set i = i + 1; 
insert into DBA.TAB01 values(i, i); 
end while; 
end@

--------------------------------
-- 11 chargement d'une table par CTE
--------------------------------
-- chargement d'une table par CTE --------------------------------
  WITH TEMP1(S1,TX) AS
      (
      VALUES (1,1)
      UNION ALL
      SELECT S1, TX+1 FROM TEMP1
         WHERE TX < 1000
      )
   SELECT
      TX FROM TEMP1;
      
-- INSERT dans table par CTE récursive       
CREATE TABLE SMALLTXS
  (
  STORENO INT NOT NULL,
  SALES INT NOT NULL
  )
  ;
INSERT INTO SMALLTXS
   WITH TEMP1(S1,TX) AS
      (
      VALUES (1,1)
      UNION ALL
      SELECT S1, TX+1 FROM TEMP1
         WHERE TX < 1000
      )
   SELECT
      TX,0 FROM TEMP1;
      
      
WITH CTE1 (I) AS
(VALUES(1)
UNION ALL
SELECT I+1 FROM CTE1
WHERE I < 10
)
SELECT * FROM CTE1;


/* --------------------------------------------------------------------------
50 test effet compression sur jointure
faut-il compresser aussi les petites tables ou seuelement les grosses?
Selon moi, il faut compresser aussi les petites, car si jointure entre petite et grosse, 
décompression au plus tard si toutes les tables sont compressées.

A: tables T1 et T2 non compressées ------------------------------

db2 set current explain mode yes;db2 set current explain snapshot yes
time db2 -tvf rq01.sql > /dev/null;
db2 set current explain mode no
db2exfmt -d DB01 -1 -o rq01_db2exfmt_A.txt

real    0m0.65s
Total Cost:             10658.8

 TABSCHEMA  TABNAME                        TABLEORG TABLE_CARD NB_DATAPART COMPRESSION COMPR_RTIO CREATE_TIME LASTUSED   STATS_TIME TBSPACE      INDEX_TBSPACE LONG_TBSPACE DATA_SIZE_GB INDEX_SIZE_GB LOB_SIZE_GB TOT_SIZE_GB LOB_COLS VOLATILE
 ---------- ------------------------------ -------- ---------- ----------- ----------- ---------- ----------- ---------- ---------- ------------ ------------- ------------ ------------ ------------- ----------- ----------- -------- --------
 DBA        T2                             R            100000           1 N                 1.00 2022-07-12  2022-07-12 2022-07-12 D01          I01           NULL                0.084         0.001       0.000       0.086 NULL      
 DBA        T1                             R            100000           1 N                 1.00 2022-07-12  0001-01-01 2022-07-12 D01          I01           NULL                0.003         0.001       0.000       0.005 NULL      



B: tables T1 et T2 compressées ------------------------------

 TABSCHEMA  TABNAME                        TABLEORG TABLE_CARD NB_DATAPART COMPRESSION COMPR_RTIO CREATE_TIME LASTUSED   STATS_TIME TBSPACE      INDEX_TBSPACE LONG_TBSPACE DATA_SIZE_GB INDEX_SIZE_GB LOB_SIZE_GB TOT_SIZE_GB LOB_COLS VOLATILE
 ---------- ------------------------------ -------- ---------- ----------- ----------- ---------- ----------- ---------- ---------- ------------ ------------- ------------ ------------ ------------- ----------- ----------- -------- --------
 DBA        T2                             R            100000           1 R                 1.69 2022-07-12  0001-01-01 2022-07-12 D01          I01           NULL                0.047         0.001       0.000       0.049 NULL      
 DBA        T1                             R            100000           1 R                 1.29 2022-07-12  0001-01-01 2022-07-12 D01          I01           NULL                0.002         0.001       0.000       0.004 NULL      
 
 apres reorg
 TABSCHEMA  TABNAME                        TABLEORG TABLE_CARD NB_DATAPART COMPRESSION COMPR_RTIO CREATE_TIME LASTUSED   STATS_TIME TBSPACE INDEX_TBSPACE LONG_TBSPACE DATA_SIZE_GB INDEX_SIZE_GB LOB_SIZE_GB TOT_SIZE_GB LOB_COLS VOLATILE
 ---------- ------------------------------ -------- ---------- ----------- ----------- ---------- ----------- ---------- ---------- ------- ------------- ------------ ------------ ------------- ----------- ----------- -------- --------
 DBA        T2                             R            100000           1 R                 1.75 2022-07-12  0001-01-01 2022-07-12 D01     I01           NULL                0.045         0.001       0.000       0.047 NULL      
 DBA        T1                             R            100000           1 R                 1.49 2022-07-12  0001-01-01 2022-07-12 D01     I01           NULL                0.002         0.001       0.000       0.004 NULL      
 
db2 set current explain mode yes;db2 set current explain snapshot yes
time db2 -tvf rq01.sql > /dev/null;
db2 set current explain mode no
db2exfmt -d DB01 -1 -o rq01_db2exfmt_B.txt

real    0m0.55s
Total Cost:             6044.98

C: tables T1 non comptressée et T2 compressée ------------------------------

 TABSCHEMA  TABNAME                        TABLEORG TABLE_CARD NB_DATAPART COMPRESSION COMPR_RTIO CREATE_TIME LASTUSED   STATS_TIME TBSPACE INDEX_TBSPACE LONG_TBSPACE DATA_SIZE_GB INDEX_SIZE_GB LOB_SIZE_GB TOT_SIZE_GB LOB_COLS VOLATILE
 ---------- ------------------------------ -------- ---------- ----------- ----------- ---------- ----------- ---------- ---------- ------- ------------- ------------ ------------ ------------- ----------- ----------- -------- --------
 DBA        T2                             R            100000           1 R                 1.75 2022-07-12  0001-01-01 2022-07-12 D01     I01           NULL                0.045         0.001       0.000       0.047 NULL      
 DBA        T1                             R            100000           1 N                 1.00 2022-07-12  0001-01-01 2022-07-12 D01     I01           NULL                0.003         0.001       0.000       0.005 NULL      

db2 set current explain mode yes;db2 set current explain snapshot yes
time db2 -tvf rq01.sql > /dev/null;
db2 set current explain mode no
db2exfmt -d DB01 -1 -o rq01_db2exfmt_C.txt

real    0m0.69s
Total Cost:             6152.56

=> conclusion test
Je ne vois pas l'opération de décompression dans le plan
refaire avec exactement le même jeu de test: utiliser une seed dans rand(): rand(1)
plus rapide B tout compressé, moins d'I/O et plus de CPU.
--------------------------------------------------------------------------*/
-- à tourner en commit explicite
DROP TABLE DBA.T1;
CREATE TABLE DBA.T1 ( 
 C1 INTEGER NOT NULL 
,C2 SMALLINT
,C3 CHAR(1)
,TS1 TIMESTAMP
)
IN D01 INDEX IN I01 
--COMPRESS YES
;
COMMENT ON TABLE DBA.T1 IS 'test Pascal DABADIE';
commit;
CREATE UNIQUE INDEX DBA.T1_I01 
ON DBA.T1 (C1);
COMMENT ON INDEX DBA.T1_I01 IS 'Index porteur de la PK';
ALTER TABLE DBA.T1
ADD CONSTRAINT PK PRIMARY KEY (C1);

-- chargement table par boucle
commit;
alter table DBA.T1 activate not logged initially;
--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 1E5 ) do set i = i + 1; 
insert into DBA.T1 values(
 i 
,CAST(32000 * rand() AS SMALLINT)
,CHR(INT(RAND()*26)+65) -- random letter between A and Z
-- timestamp aléatoire
-- current timestamp - (0 à 50) ans - (0 à 11) mois - (0 à 30) jours 
,current timestamp - INT(50*RAND()) years - INT(11*RAND()) months - INT(30*RAND()) days
)
; 
end while; 
end@
--#SET TERMINATOR ;
commit;

CALL SYSPROC.ADMIN_CMD ('REORG TABLE DBA.T1 INDEX DBA.T1_I01 RESETDICTIONARY');

CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.T1 with distribution and detailed indexes all');

--SELECT * FROM DBA.T1 WITH UR;
---- 

DROP TABLE DBA.T2;
CREATE TABLE DBA.T2 ( 
 C1 INTEGER NOT NULL 
,C2 SMALLINT
,C3 CHAR(1)
,C4 VARCHAR(1600)
,TS1 TIMESTAMP
)
IN D01 INDEX IN I01 
COMPRESS YES
;
COMMENT ON TABLE DBA.T2 IS 'test Pascal DABADIE';

CREATE UNIQUE INDEX DBA.T2_I01 
ON DBA.T2 (C1);
COMMENT ON INDEX DBA.T2_I01 IS 'Index porteur de la PK';
ALTER TABLE DBA.T2
ADD CONSTRAINT PK PRIMARY KEY (C1);

-- chargement table par boucle
commit;
alter table DBA.T2 activate not logged initially;
--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 1E5 ) do set i = i + 1; 
insert into DBA.T2 values(
 i 
,CAST(32000 * rand() AS SMALLINT) 
,CHR(INT(RAND()*26)+65) -- random letter between A and Z
,substr (
hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()) ||
hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()) ||
hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()) ||
hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()) ||
hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()) ||
hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()) ||
hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()) ||
hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()) ||
hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()) ||
hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand())
, 1,INT(1600*RAND())) -- chaine aléatoire de longueur aléatoire entre 0 et 1600 char
-- timestamp aléatoire: -- current timestamp - (0 à 50) ans - (0 à 11) mois - (0 à 30) jours 
,current timestamp - INT(50*RAND()) years - INT(11*RAND()) months - INT(30*RAND()) days
)
; 
end while; 
end@
--#SET TERMINATOR ;
commit;

CALL SYSPROC.ADMIN_CMD ('REORG TABLE DBA.T2 INDEX DBA.T2_I01 RESETDICTIONARY');
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.T2 with distribution and detailed indexes all');

--SELECT * FROM DBA.T2 WITH UR;

-- 
SELECT 
 T1.C1
,T2.C2
,T1.C3
from DBA.T1 as T1 
inner join DBA.T2 as T2 ON (T1.C1 = T2.C1)
and T2.C3 between 'A' and 'J'
order by T2.C3, T1.C1 
with UR;




-------------------------------------------------------
-- #01_03_01 large tables with lob cols / * admintabinfo * admin_get_index_info() * syscat.tables * SYSCAT.DATAPARTITIONS / big tables / table size 
-------------------------------------------------------
WITH TI -- Table Info :sum size all data partitions 
(TABSCHEMA, TABNAME, DATA_OBJECT_P_SIZE, LONG_OBJECT_P_SIZE, LOB_OBJECT_P_SIZE, XML_OBJECT_P_SIZE, COL_OBJECT_P_SIZE)
as ( SELECT
TABSCHEMA,
TABNAME, 
SUM(DATA_OBJECT_P_SIZE), 
SUM(LONG_OBJECT_P_SIZE), 
SUM(LOB_OBJECT_P_SIZE), 
SUM(XML_OBJECT_P_SIZE), 
SUM(COL_OBJECT_P_SIZE)
FROM SYSIBMADM.ADMINTABINFO
WHERE
TABSCHEMA NOT LIKE 'SYS%'
AND TABSCHEMA =  'DBA'
AND TABNAME NOT LIKE '%EXPLAIN%'
AND TABNAME NOT LIKE '%ADVISE%'
GROUP BY TABSCHEMA, TABNAME 
)
, II -- Index Info :sum size all data partitions 
(TABSCHEMA, TABNAME, INDEX_OBJECT_P_SIZE)
as ( SELECT
  TABSCHEMA 
 ,TABNAME
 ,sum(INDEX_OBJECT_P_SIZE) as INDEX_OBJECT_P_SIZE  
 FROM
TABLE(sysproc.admin_get_index_info('T','','')) AS II -- indexes all tables all schemas 
WHERE 1=1
--AND II.TABSCHEMA LIKE 'SCHM%'
GROUP BY  II.TABSCHEMA, II.TABNAME
)
SELECT
SUBSTR(T.TABSCHEMA,1,10) AS TABSCHEMA ,
SUBSTR(T.TABNAME,1,30) AS TABNAME ,
T.TABLEORG,
BIGINT(CARD) AS TABLE_CARD,
(SELECT COUNT(*) FROM SYSCAT.DATAPARTITIONS DP WHERE T.TABSCHEMA = DP.TABSCHEMA AND T.TABNAME = DP.TABNAME) AS NB_DATAPART,
T.COMPRESSION,
DECIMAL(1/(1-FLOAT(T.PCTPAGESSAVED)/100),5,2) AS COMPR_RTIO,
SUBSTR(T.CREATE_TIME,1,10) AS CREATE_TIME,
T.LASTUSED,
SUBSTR(T.STATS_TIME,1,10) AS STATS_TIME,
T.TBSPACE,
T.INDEX_TBSPACE,
T.LONG_TBSPACE,
DECIMAL(DECIMAL(TI.DATA_OBJECT_P_SIZE + TI.COL_OBJECT_P_SIZE,18,0) /(1024*1024),8,3) AS DATA_SIZE_GB,
DECIMAL(DECIMAL(coalesce(II.INDEX_OBJECT_P_SIZE,0),18,0) /(1024*1024),8,3) AS INDEX_SIZE_GB,
DECIMAL(DECIMAL(TI.LOB_OBJECT_P_SIZE,18,0) /(1024*1024),8,3) AS LOB_SIZE_GB,
DECIMAL(DECIMAL(TI.DATA_OBJECT_P_SIZE + coalesce(II.INDEX_OBJECT_P_SIZE,0) + TI.LONG_OBJECT_P_SIZE + TI.LOB_OBJECT_P_SIZE + TI.XML_OBJECT_P_SIZE + TI.COL_OBJECT_P_SIZE,18,0) /(1024*1024),8,3) AS TOT_SIZE_GB,
(SELECT
LISTAGG (COLNAME, CHR(10)) WITHIN GROUP (ORDER BY COLNO ) FROM SYSCAT.COLUMNS C 
WHERE
C.TABSCHEMA = T.TABSCHEMA AND C.TABNAME = T.TABNAME AND TYPENAME LIKE '%LOB') AS LOB_COLS ,
T.VOLATILE
FROM SYSCAT.TABLES T
JOIN TI ON T.TABSCHEMA = TI.TABSCHEMA AND T.TABNAME = TI.TABNAME
LEFT OUTER JOIN II ON T.TABSCHEMA = II.TABSCHEMA AND T.TABNAME = II.TABNAME
WHERE 1=1
--AND T.TABNAME in ('CONTEXTEOBJETACORE','HISTORIQUEFONCTIONACORE','RELATIONSCONTEXTEOBJETACORE') 
ORDER BY
TOT_SIZE_GB DESC nulls last, T.TABSCHEMA, T.TABNAME
FETCH FIRST 300 ROWS ONLY
WITH UR;

