--2023-08-21

drop table DBA.TPD001_CONTRAT;
-- check existing DBA objects ------------------------------
select 
tabname 
,CREATE_TIME
,TBSPACE
,INDEX_TBSPACE
,LONG_TBSPACE
,REMARKS
from syscat.tables 
where tabschema = 'DBA'
ORDER BY tabname; 

select 
'drop table ' || trim(tabschema) || '.' || trim(tabname) || ';'
from syscat.tables 
where tabschema = 'DBA'
and tbspace = 'DBA_04D'
ORDER BY tabname; 

select
SCHEMANAME
,CREATE_TIME
from SYSCAT.SCHEMATA A
WHERE
SCHEMANAME like 'DBA%'
;

SELECT  
BPNAME
,PAGESIZE
FROM SYSCAT.BUFFERPOOLS
WHERE
bpname like 'DBA%'
;

select 
 a.TBSPACE
,a.PAGESIZE
,a.DATATYPE
FROM SYSCAT.TABLESPACES A
WHERE  1=1 
and a.TBSPACE like 'DBA%'
ORDER BY TBSPACE
FOR READ ONLY WITH UR;

-- DROP -----------------------------------
DROP TABLE DBA.TAPB01;
DROP TABLE DBA.TAPB02;

DROP SCHEMA DBA RESTRICT;

drop tablespace DBA_D;
drop tablespace DBA_I;
drop tablespace DBA_01D;
drop tablespace DBA_01I;
drop tablespace DBA_02D;
drop tablespace DBA_02I;
drop tablespace DBA_03D;
drop tablespace DBA_03I;
drop tablespace DBA_04D;
drop tablespace DBA_04I;
drop tablespace DBA_05D;
drop tablespace DBA_05I;
drop tablespace DBA_06D;
drop tablespace DBA_06I;
drop tablespace DBA_07D;
drop tablespace DBA_07I;
drop tablespace DBA_08D;
drop tablespace DBA_08I;
drop tablespace DBA_09D;
drop tablespace DBA_09I;
drop tablespace DBA_10D;
drop tablespace DBA_10I;
drop tablespace DBA_11D;
drop tablespace DBA_11I;
drop tablespace DBA_12D;
drop tablespace DBA_12I;

drop bufferpool DBA32;

-- CREATE -----------------------------------
create bufferpool DBA32 pagesize 32k;

create large tablespace DBA_D pagesize 32K bufferpool DBA32;
create large tablespace DBA_I pagesize 32K bufferpool DBA32;
create large tablespace DBA_01D pagesize 32K bufferpool DBA32;
create large tablespace DBA_01I pagesize 32K bufferpool DBA32;
create large tablespace DBA_02D pagesize 32K bufferpool DBA32;
create large tablespace DBA_02I pagesize 32K bufferpool DBA32;
create large tablespace DBA_03D pagesize 32K bufferpool DBA32;
create large tablespace DBA_03I pagesize 32K bufferpool DBA32;
create large tablespace DBA_04D pagesize 32K bufferpool DBA32;
create large tablespace DBA_04I pagesize 32K bufferpool DBA32;
create large tablespace DBA_05D pagesize 32K bufferpool DBA32;
create large tablespace DBA_05I pagesize 32K bufferpool DBA32;
create large tablespace DBA_06D pagesize 32K bufferpool DBA32;
create large tablespace DBA_06I pagesize 32K bufferpool DBA32;
create large tablespace DBA_07D pagesize 32K bufferpool DBA32;
create large tablespace DBA_07I pagesize 32K bufferpool DBA32;
create large tablespace DBA_08D pagesize 32K bufferpool DBA32;
create large tablespace DBA_08I pagesize 32K bufferpool DBA32;
create large tablespace DBA_09D pagesize 32K bufferpool DBA32;
create large tablespace DBA_09I pagesize 32K bufferpool DBA32;
create large tablespace DBA_10D pagesize 32K bufferpool DBA32;
create large tablespace DBA_10I pagesize 32K bufferpool DBA32;
create large tablespace DBA_11D pagesize 32K bufferpool DBA32;
create large tablespace DBA_11I pagesize 32K bufferpool DBA32;
create large tablespace DBA_12D pagesize 32K bufferpool DBA32;
create large tablespace DBA_12I pagesize 32K bufferpool DBA32;

CREATE SCHEMA DBA;
comment on schema DBA is 'Dedicated to DBA usage';

----------------------------------------
-- partitioned table
----------------------------------------
DROP TABLE DBA.TAPB01;
CREATE TABLE DBA.TAPB01 ( 
C1 INTEGER NOT NULL, 
DT1 DATE not null,
L1 VARCHAR(10))
INDEX IN DBA_I  -- < index tbs for non part indexes
COMPRESS YES
PARTITION BY RANGE (DT1) ( 
PART P201912 STARTING('0001-01-01') ENDING('2019-12-31') IN DBA_12D INDEX IN DBA_12I, -- first open partition from beginning
PART P202001 STARTING('2020-01-01') ENDING('2020-01-31') IN DBA_01D INDEX IN DBA_01I, -- each month n on n tbs
PART P202002 STARTING('2020-02-01') ENDING('2020-02-29') IN DBA_02D INDEX IN DBA_02I,
PART P202003 STARTING('2020-03-01') ENDING('2020-03-31') IN DBA_03D INDEX IN DBA_03I,
PART P202004 STARTING('2020-04-01') ENDING('2020-04-30') IN DBA_04D INDEX IN DBA_04I,
PART P202005 STARTING('2020-05-01') ENDING('2020-05-31') IN DBA_05D INDEX IN DBA_05I,
PART P202006 STARTING('2020-06-01') ENDING('2020-06-30') IN DBA_06D INDEX IN DBA_06I,
PART P202007 STARTING('2020-07-01') ENDING('2020-07-31') IN DBA_07D INDEX IN DBA_07I,
PART P202008 STARTING('2020-08-01') ENDING('2020-08-31') IN DBA_08D INDEX IN DBA_08I,
PART P202009 STARTING('2020-09-01') ENDING('2020-09-30') IN DBA_09D INDEX IN DBA_09I,
PART P202010 STARTING('2020-10-01') ENDING('2020-10-31') IN DBA_10D INDEX IN DBA_10I,
PART P202011 STARTING('2020-11-01') ENDING('2020-11-30') IN DBA_11D INDEX IN DBA_11I,
PART P202012 STARTING('2020-12-01') ENDING('2020-12-31') IN DBA_12D INDEX IN DBA_12I
)
;

COMMENT ON TABLE DBA.TAPB01 is 'partitioned table';

CREATE UNIQUE INDEX DBA.TAPB01_PK
ON DBA.TAPB01 (C1)
COMPRESS YES;
;

ALTER TABLE DBA.TAPB01
ADD CONSTRAINT PK PRIMARY KEY (C1);

CREATE INDEX DBA.TAPB01_01
ON DBA.TAPB01 (DT1)
PARTITIONED
COMPRESS YES;

CREATE INDEX DBA.TAPB01_02
ON DBA.TAPB01 (
l1)
NOT PARTITIONED
COMPRESS YES;

--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 1E5 ) do set i = i + 1; 
insert into DBA.TAPB01 
values(i, timestamp('2021-01-01') - 0.00001 second  - INT(23*RAND()) months - INT(30*RAND()) days,substr(hex(rand()),1,10));
end while; 
end@
--#SET TERMINATOR ;

select count(*) from DBA.TAPB01 with UR;

CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAPB01 with distribution and detailed indexes all');


----------------------------------------
-- non partitioned table avec tbs index
----------------------------------------
DROP TABLE DBA.TAPB02;
CREATE TABLE DBA.TAPB02 ( 
C1 INTEGER NOT NULL, 
DT1 DATE not null,
L1 VARCHAR(10))
IN DBA_D INDEX IN DBA_I 
COMPRESS YES
;
COMMENT ON TABLE DBA.TAPB02 is 'non partitioned table with index tbs';


CREATE UNIQUE INDEX DBA.TAPB02_PK
ON DBA.TAPB02 (C1)
COMPRESS YES;
;

ALTER TABLE DBA.TAPB02
ADD CONSTRAINT PK PRIMARY KEY (C1);

CREATE INDEX DBA.TAPB02_01
ON DBA.TAPB02 (DT1)
COMPRESS YES;

CREATE INDEX DBA.TAPB02_02
ON DBA.TAPB02 (l1)
COMPRESS YES;

--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 1E5 ) do set i = i + 1; 
insert into DBA.TAPB02 
values(i, timestamp('2021-01-01') - 0.00001 second  - INT(23*RAND()) months - INT(30*RAND()) days,substr(hex(rand()),1,10));
end while; 
end@
--#SET TERMINATOR ;

select count(*) from DBA.TAPB02 with UR;

CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAPB02 with distribution and detailed indexes all');


----------------------------------------
-- non partitioned table sans tbs index
----------------------------------------
DROP TABLE DBA.TAPB03;
CREATE TABLE DBA.TAPB03 ( 
C1 INTEGER NOT NULL, 
DT1 DATE not null,
L1 VARCHAR(10))
IN DBA_D 
COMPRESS YES
;
COMMENT ON TABLE DBA.TAPB03 is 'non partitioned table without index tbs';

CREATE UNIQUE INDEX DBA.TAPB03_PK
ON DBA.TAPB03 (C1)
COMPRESS YES;
;

ALTER TABLE DBA.TAPB03
ADD CONSTRAINT PK PRIMARY KEY (C1);

CREATE INDEX DBA.TAPB03_01
ON DBA.TAPB03 (DT1)
COMPRESS YES;

CREATE INDEX DBA.TAPB03_02
ON DBA.TAPB03 (l1)
COMPRESS YES;

--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 1E3 ) do set i = i + 1; 
insert into DBA.TAPB03 
values(i, timestamp('2021-01-01') - 0.00001 second  - INT(23*RAND()) months - INT(30*RAND()) days,substr(hex(rand()),1,10));
end while; 
end@
--#SET TERMINATOR ;

select count(*) from DBA.TAPB03 with UR;

CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAPB03 with distribution and detailed indexes all');


-- find index tbs for each partiotionned or not index.
-- #05_90_00 MON_GET_INDEX: returns metrics for indexes. - index use - index utilization-- TABSCHEMA Table schema name
-- TABNAME Table name
-- IID SMALLINT Index identifier
-- MEMBER Database member
-- DATA_PARTITION_ID Data partition identifier. If index is not partitioned, NULL is returned.
-- PAGE_ALLOCATIONS Page allocations

-----------------------
-- #01_02 SYSCAT.TABLES main columns
-----------------------
SELECT  
a.TABSCHEMA 
,a.TABNAME
,a.TBSPACE
,a.INDEX_TBSPACE
FROM SYSCAT.TABLES a
WHERE 1=1
;

-- #12_20 TABLES * DATAPARTITIONS * TABLESPACES Tab Data * TABLESPACES Tab Index* TABLESPACES Part Data * TABLESPACES Part Index
SELECT
 P.TABSCHEMA
,P.TABNAME
,P.DATAPARTITIONID
,SUBSTR(P.DATAPARTITIONNAME,1,20) AS DATAPARTITIONNAME
,SUBSTR(TD.TBSPACE,1,25) AS TBSPACE_TD  -- TBS null for data partitioned tables
,SUBSTR(TI.TBSPACE,1,25) AS TBSPACE_TI
,SUBSTR(PD.TBSPACE,1,25) AS TBSPACE_PD
,SUBSTR(PI.TBSPACE,1,25) AS TBSPACE_PI
FROM SYSCAT.TABLES T
LEFT OUTER JOIN SYSCAT.TABLESPACES TD ON (T.TBSPACE = TD.TBSPACE) -- null for data partitioned tables
LEFT OUTER JOIN SYSCAT.TABLESPACES TI ON (T.INDEX_TBSPACE = TI.TBSPACE) -- null for data partitioned tables
INNER JOIN SYSCAT.DATAPARTITIONS P -- always on data partition
ON ( P.TABSCHEMA = T.TABSCHEMA AND P.TABNAME = T.TABNAME)
INNER JOIN SYSCAT.TABLESPACES PD ON ( P.TBSPACEID = PD.TBSPACEID)
INNER JOIN SYSCAT.TABLESPACES PI ON ( P.INDEX_TBSPACEID = PI.TBSPACEID)
WHERE 1=1
AND P.TABSCHEMA = 'DBA'
ORDER BY P.TABNAME, P.TABSCHEMA,P.DATAPARTITIONID
FOR READ ONLY WITH UR;

-- #12_20 TABLES * DATAPARTITIONS * TABLESPACES Tab Data * TABLESPACES Tab Index* TABLESPACES Part Data * TABLESPACES Part Index
-- ajout MON_GET_INDEX
SELECT
 P.TABSCHEMA
,P.TABNAME
,P.DATAPARTITIONID
,I.INDSCHEMA 
,I.INDNAME 
,MI.PAGE_ALLOCATIONS
,SUBSTR(P.DATAPARTITIONNAME,1,20) AS DATAPARTITIONNAME
,SUBSTR(TD.TBSPACE,1,25) AS TBSPACE_TD  -- TBS null for data partitioned tables
,SUBSTR(TI.TBSPACE,1,25) AS TBSPACE_TI
,SUBSTR(PD.TBSPACE,1,25) AS TBSPACE_PD
,SUBSTR(PI.TBSPACE,1,25) AS TBSPACE_PI
FROM SYSCAT.TABLES T
LEFT OUTER JOIN SYSCAT.TABLESPACES TD ON (T.TBSPACE = TD.TBSPACE) -- null for data partitioned tables
LEFT OUTER JOIN SYSCAT.TABLESPACES TI ON (T.INDEX_TBSPACE = TI.TBSPACE) -- null for data partitioned tables
INNER JOIN SYSCAT.DATAPARTITIONS P -- always on data partition
ON ( P.TABSCHEMA = T.TABSCHEMA AND P.TABNAME = T.TABNAME)
INNER JOIN SYSCAT.TABLESPACES PD ON ( P.TBSPACEID = PD.TBSPACEID)
INNER JOIN SYSCAT.TABLESPACES PI ON ( P.INDEX_TBSPACEID = PI.TBSPACEID)
INNER JOIN TABLE(MON_GET_INDEX(NULL,NULL, -2)) as MI ON (P.TABSCHEMA = MI.TABSCHEMA and P.TABNAME = MI.TABNAME and P.DATAPARTITIONID = MI.DATA_PARTITION_ID) 
INNER JOIN SYSCAT.INDEXES AS I ON (T.TABSCHEMA = I.TABSCHEMA AND T.TABNAME = I.TABNAME AND MI.IID = I.IID) 
WHERE 1=1
AND P.TABSCHEMA = 'DBA'
ORDER BY  P.TABSCHEMA,P.TABNAME,P.DATAPARTITIONID,MI.IID
;




