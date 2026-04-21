------------------------------------------------------
-- test AMT method 2 : with model table
------------------------------------------------------
-- 2020-03-26 10.1
-- OBJECT                 RECREATED  
-- table comment          N
-- columns table comment  Y
-- indexes                Y
-- indexes comment        Y   
-- PK                     Y
-- PK comment             N 
-- views                  Y
-- views comment          Y  
------------------------------------------------------

----------------------------------------
-- 1 table with unique index, PK 
----------------------------------------
DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 ( 
C1 SMALLINT NOT NULL, 
C2 SMALLINT)
COMPRESS YES;
COMMENT ON TABLE DBA.TAB01 IS 'TABLE DBA.TAB01';
COMMENT ON COLUMN DBA.TAB01.C1 IS 'COLUMN DBA.TAB01.C1';
COMMENT ON COLUMN DBA.TAB01.C2 IS 'COLUMN DBA.TAB01.C2';

CREATE UNIQUE INDEX DBA.TAB01I01 
ON DBA.TAB01 (C1);
COMMENT ON INDEX DBA.TAB01I01 IS 'Index for PK';

CREATE INDEX DBA.TAB01I02 
ON DBA.TAB01 (C2);
COMMENT ON INDEX DBA.TAB01I02 IS 'Index DBA.TAB01I02';

ALTER TABLE DBA.TAB01
ADD CONSTRAINT PK PRIMARY KEY (C1);
COMMENT ON CONSTRAINT DBA.TAB01.PK IS 'CONSTRAINT DBA.TAB01.PK';

DROP VIEW DBA.TAB01V1; 
CREATE VIEW DBA.TAB01V1 AS
SELECT C1 FROM DBA.TAB01;
COMMENT ON TABLE DBA.TAB01V1 IS 'VIEW DBA.TAB01V1';


INSERT INTO DBA.TAB01 VALUES (1, 1), (2, 2) ;

SELECT * FROM DBA.TAB01;

----------------------------------------
-- table model for AMT
----------------------------------------
DROP TABLE DBA.TAB01_AMT;
CREATE TABLE DBA.TAB01_AMT ( 
C1 SMALLINT NOT NULL, 
C2 SMALLINT,
C3 SMALLINT)
COMPRESS YES;

SELECT * FROM DBA.TAB01_AMT;

----------------------------------------
-- AMT method 2 with load
--   DEEPCOMPRESSION_SAMPLE	If the source table has compression enabled, this field specifies how much data (in KB) is sampled when creating a dictionary for compression. 0 means no sampling is done. 
--     Default value is 20MB (20480 KB).
----------------------------------------
call admin_cmd('runstats on table DBA.TAB01 with distribution and sampled detailed indexes all set profile only');
commit;
call SYSPROC.ADMIN_MOVE_TABLE( 'DBA', 'TAB01', 'TAB01_AMT', 'COPY_USE_LOAD,COPY_WITH_INDEXES', 'INIT');
commit;
call SYSPROC.ADMIN_MOVE_TABLE_UTIL( 'DBA', 'TAB01', 'UPSERT', 'DEEPCOMPRESSION_SAMPLE', '1048576');
commit;
call SYSPROC.ADMIN_MOVE_TABLE( 'DBA', 'TAB01', 'TAB01_AMT', 'COPY_USE_LOAD,COPY_WITH_INDEXES', 'COPY');
commit;

INSERT INTO DBA.TAB01 VALUES (3, 3) ;

call SYSPROC.ADMIN_MOVE_TABLE( 'DBA', 'TAB01', 'TAB01_AMT', 'COPY_USE_LOAD,COPY_WITH_INDEXES', 'REPLAY');
commit;
call SYSPROC.ADMIN_MOVE_TABLE( 'DBA', 'TAB01', 'TAB01_AMT', 'COPY_USE_LOAD,COPY_WITH_INDEXES', 'SWAP');
commit;
call admin_cmd('runstats on table DBA.TAB01 unset profile');

-- db2look -d CDSSDO00 -e -z DBA -t TAB01 -nofed -o db2look_TAB01.ddl
/*
CREATE TABLE "DBA     "."TAB01"  (
                  "C1" SMALLINT NOT NULL ,
                  "C2" SMALLINT ,
                  "C3" SMALLINT )
                 COMPRESS YES ADAPTIVE
                 IN "TSD_P_ALL"
                 ORGANIZE BY ROW;

CREATE INDEX "DBA     "."TAB01I02" ON "DBA     "."TAB01"
                ("C2" ASC)
                COMPRESS YES
                INCLUDE NULL KEYS ALLOW REVERSE SCANS;
CREATE UNIQUE INDEX "DBA     "."TAB01I01" ON "DBA     "."TAB01"
                ("C1" ASC)
                COMPRESS YES
                INCLUDE NULL KEYS ALLOW REVERSE SCANS;
ALTER TABLE "DBA     "."TAB01"
        ADD CONSTRAINT "PK" PRIMARY KEY
                ("C1");

COMMENT ON INDEX "DBA     "."TAB01I02" IS 'Index DBA.TAB01I02';
COMMENT ON INDEX "DBA     "."TAB01I01" IS 'Index for PK';

CREATE VIEW DBA.TAB01V1 AS
SELECT C1 FROM DBA.TAB01;
COMMENT ON TABLE "DBA     "."TAB01V1" IS 'VIEW DBA.TAB01V1';
*/

----------------------------------------
-- AMT method 2 with MOVE
----------------------------------------
call SYSPROC.ADMIN_MOVE_TABLE( 'DBA', 'TAB01', 'TAB01_AMT', '', 'MOVE');

----------------------------------------
-- AMT method 2 with MOVE and option COPY_USE_LOAD
----------------------------------------
call SYSPROC.ADMIN_MOVE_TABLE( 'DBA', 'TAB01', 'TAB01_AMT', 'COPY_USE_LOAD', 'MOVE');

----------------------------------------
-- ESTIMATE: This option calculates an estimate of the table size and PCTPAGESSAVED values of a target table, 
-- if the ADMIN_MOVE_TABLE were to be performed using the same specified parameters. 
-- A sample size of 1 million rows (or the total number of rows in the source table, if less the 1 million) is used. 
-- A temporary staging table is created and loaded in order to calculate the estimate, and then dropped
----------------------------------------
call sysproc.admin_move_table('DBA', 'TAB01','','','','ORGANIZE BY COLUMN','','','','','ESTIMATE');


call sysproc.admin_move_table('ADM_SPN_D_DAN', 'D_PRM_CST_IVC_POS_SKU','','','','','','','','','ESTIMATE');
-- TABSCHEMA     TABNAME               ROWS_SAMPLED SOURCE_SIZE TARGET_SIZE SOURCE_PCTPAGESSAVED TARGET_PCTPAGESSAVED
-- ------------- --------------------- ------------ ----------- ----------- -------------------- --------------------
-- ADM_SPN_D_DAN D_PRM_CST_IVC_POS_SKU      1000000    76963392    69908726                   74                   76


----------------------------------------
-- AMT method 2 to reorg table: 
----------------------------------------

-----------------------------------
-- jeux de test 
-- création table désorganisée
-- TAB01 index cluster + une PK
-----------------------------------
DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 ( C1 SMALLINT NOT NULL, C2 SMALLINT);

----------------------------------------
-- création table désorganisée
-- table avec PK 
----------------------------------------
DROP TABLE DBA.TAB01;

CREATE TABLE DBA.TAB01 ( C1 SMALLINT NOT NULL, C2 VARCHAR(100))
COMPRESS YES;
COMMENT ON TABLE DBA.TAB01 IS 'TABLE DBA.TAB01';;

CREATE UNIQUE INDEX DBA.I01 
ON DBA.TAB01 (C1);
COMMENT ON INDEX DBA.I01 IS 'Index porteur de la PK';

ALTER TABLE DBA.TAB01
ADD CONSTRAINT PK PRIMARY KEY (C1);

-- insert
--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 10000 ) do set i = i + 1; 
   insert into DBA.TAB01 
   values(i, 
   -- random string lenght from 1 to 100 
   substr (hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()), 1,INT(100*RAND()))); 
end while; 
end@
--#SET TERMINATOR ;
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB01 with distribution and detailed indexes all');

-- update 
--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 10000 ) do set i = i + 1; 
   update DBA.TAB01 
   set c2 =  
   -- random string lenght from 1 to 100 
   substr (hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()), 1,INT(100*RAND()))
   where c1 = i; 
end while; 
end@
--#SET TERMINATOR ;
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB01 with distribution and detailed indexes all');


-- delete 25% rows 
--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 10000 ) do set i = i + 1; 
   if rand() > .75 then
      delete from DBA.TAB01 where c1 = i;
   end if;
end while; 
end@
--#SET TERMINATOR ;
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB01 with distribution and detailed indexes all');


SELECT * FROM DBA.TAB01 
order by C1
FETCH FIRST 100 ROW ONLY
WITH UR;

--- organisation de la table
CALL SYSPROC.REORGCHK_TB_STATS ( 'T', 'DBA.TAB01');
--SELECT *
--FROM SESSION.TB_STATS A
--WHERE 1=1 
----AND REORG LIKE '%*%'
--;

/*
insert
TABLE_SCHEMA TABLE_NAME DATAPARTITIONNAME CARD  OVERFLOW NPAGES FPAGES ACTIVE_BLOCKS TSIZE  F1 F2  F3  REORG
 ------------ ---------- ----------------- ----- -------- ------ ------ ------------- ------ -- --- --- -----
 DBA          TAB01                        10000        0     41     41            -1 660000  0 100 100 ---
 
 update
TABLE_SCHEMA TABLE_NAME DATAPARTITIONNAME CARD  OVERFLOW NPAGES FPAGES ACTIVE_BLOCKS TSIZE  F1 F2  F3  REORG
 ------------ ---------- ----------------- ----- -------- ------ ------ ------------- ------ -- --- --- -----
 DBA          TAB01                        10000      363     41     43            -1 660000  3 100 100 ---
 
 delete 25%
 TABLE_SCHEMA TABLE_NAME DATAPARTITIONNAME CARD OVERFLOW NPAGES FPAGES ACTIVE_BLOCKS TSIZE F1 F2 F3  REORG
 ------------ ---------- ----------------- ---- -------- ------ ------ ------------- ----- -- -- --- -----
 DBA          TAB01                        7542      186     41     43            -1 497772  2 76 100 ---
 
 reorg
 TABLE_SCHEMA TABLE_NAME DATAPARTITIONNAME CARD OVERFLOW NPAGES FPAGES ACTIVE_BLOCKS TSIZE  F1 F2 F3  REORG
 ------------ ---------- ----------------- ---- -------- ------ ------ ------------- ------ -- -- --- -----
 DBA          TAB01                        7542        0     23     24            -1 309222  0 90 100 ---
 */

--- organisation des index
CALL SYSPROC.REORGCHK_IX_STATS ( 'T', 'DBA.TAB01');
SELECT *
FROM SESSION.IX_STATS A;

-- reorg table via ADMIN_MOVE_TABLE avec move
call SYSPROC.ADMIN_MOVE_TABLE( 'DBA', 'TAB01', '', 'COPY_USE_LOAD', 'MOVE');

-- reorg table via ADMIN_MOVE_TABLE avec syntaxe 2
call SYSPROC.ADMIN_MOVE_TABLE(
 'DBA',
 'TAB01',
 '',
 'COPY_USE_LOAD,COPY_WITH_INDEXES', 'INIT');

commit;

call SYSPROC.ADMIN_MOVE_TABLE(
 'DBA',
 'TAB01',
 '',
 'COPY_USE_LOAD,COPY_WITH_INDEXES', 'COPY');

commit;

call SYSPROC.ADMIN_MOVE_TABLE(
 'DBA',
 'TAB01',
 '',
 'COPY_USE_LOAD,COPY_WITH_INDEXES', 'REPLAY');

commit;

call SYSPROC.ADMIN_MOVE_TABLE(
 'DBA',
 'TAB01',
 '',
 'COPY_USE_LOAD,COPY_WITH_INDEXES', 'SWAP');

commit;
