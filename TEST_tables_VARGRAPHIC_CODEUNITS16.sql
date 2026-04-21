drop table KQ_ADMAA.T01R;
drop table KQ_ADMAA.T02R;

CREATE TABLE KQ_ADMAA.T01R  (
  "ID_ENV" VARGRAPHIC(20 CODEUNITS16) ,
  "LB_ENV" VARGRAPHIC(255 CODEUNITS16) )
 IN "TS01_KQ__LOW1_32F"
  ORGANIZE BY ROW
 ;
 
CREATE TABLE "KQ_ADMAA".T02R   (
  "ID_ENV" CHAR(2) ,
  "LB_ENV" VARCHAR(50) )
 IN "TS01_KQ__LOW1_32F"
  ORGANIZE BY ROW
 ;
 
drop table KQ_ADMAA.T01C;
drop table KQ_ADMAA.T02C;

CREATE TABLE KQ_ADMAA.T01C  (
  "ID_ENV" VARGRAPHIC(20 CODEUNITS16) ,
  "LB_ENV" VARGRAPHIC(255 CODEUNITS16) )
 IN "TS01_KQ__LOW1_32F"
ORGANIZE BY COLUMN
 ;
 
CREATE TABLE "KQ_ADMAA".T02C   (
  "ID_ENV" CHAR(2) ,
  "LB_ENV" VARCHAR(50) )
 IN "TS01_KQ__LOW1_32F"
ORGANIZE BY COLUMN
 ; 
  
values('Start: ',current timestamp);
UPDATE COMMAND OPTIONS USING C OFF;

--#SET TERMINATOR @
BEGIN ATOMIC
declare i int;
declare nblig int; 
set i = 0;
set nblig = 1E6;
-- LUW insert
WHILE i < nblig DO 
   INSERT INTO KQ_ADMAA.T01R(ID_ENV,LB_ENV) VALUES('AA', substr('01234567890123456789012345678901234567890123456789',1,50*rand())); 
   INSERT INTO KQ_ADMAA.T02R(ID_ENV,LB_ENV) VALUES('AA', substr('01234567890123456789012345678901234567890123456789',1,50*rand())); 
   SET i=i+1; 
END WHILE;
END@

--#SET TERMINATOR ;
commit;

values('End: ',current timestamp);

insert into KQ_ADMAA.T01C select * from KQ_ADMAA.T01R;
insert into KQ_ADMAA.T02C select * from KQ_ADMAA.T02R;

CALL SYSPROC.ADMIN_CMD ('runstats on table KQ_ADMAA.T01R with distribution and detailed indexes all');
CALL SYSPROC.ADMIN_CMD ('runstats on table KQ_ADMAA.T02R with distribution and detailed indexes all');

CALL SYSPROC.ADMIN_CMD ('runstats on table KQ_ADMAA.T01C with distribution and detailed indexes all');
CALL SYSPROC.ADMIN_CMD ('runstats on table KQ_ADMAA.T02C with distribution and detailed indexes all');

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
WHERE 'A'<>'@exclude@'
GROUP BY TABSCHEMA, TABNAME
)
SELECT
varchar(T.TABSCHEMA,18) as SCHEMA,
SUBSTR(T.TABNAME,1,30) AS TABNAME ,
T.TABLEORG,
BIGINT(CARD) AS TABLE_CARD,
DECIMAL(DECIMAL(TI.DATA_OBJECT_P_SIZE  + TI.LONG_OBJECT_P_SIZE + TI.LOB_OBJECT_P_SIZE + TI.XML_OBJECT_P_SIZE + TI.COL_OBJECT_P_SIZE,18,0) /(1024*1024),8,3) AS TOT_SIZE_GB,
DECIMAL(DECIMAL(TI.DATA_OBJECT_P_SIZE + TI.COL_OBJECT_P_SIZE,18,0) /(1024*1024),8,3) AS DATA_SIZE_GB
FROM SYSCAT.TABLES T
JOIN TI ON T.TABSCHEMA = TI.TABSCHEMA AND T.TABNAME = TI.TABNAME
WHERE 'A'<>'@exclude@'
and T.TABNAME in ('T01R', 'T02R','T01C', 'T02C')
ORDER BY T.TABSCHEMA, T.TABNAME
FETCH FIRST 100 ROWS ONLY
WITH UR;

drop table KQ_ADMAA.T01R;
drop table KQ_ADMAA.T02R;

/*
SCHEMA             TABNAME                        TABLEORG TABLE_CARD           TOT_SIZE_GB DATA_SIZE_GB
------------------ ------------------------------ -------- -------------------- ----------- ------------
KQ_ADMAA           T01C                           C                     1000000       0.070        0.070
KQ_ADMAA           T01R                           R                     1000000       0.069        0.069
KQ_ADMAA           T02C                           C                     1000000       0.041        0.041
KQ_ADMAA           T02R                           R                     1000000       0.041        0.041
*/
