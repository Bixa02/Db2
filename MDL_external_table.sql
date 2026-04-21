-- 2021-12-14
------------------------------------------------------------------
-- EXT parameters
------------------------------------------------------------------
SELECT
 A.NAME
,A.VALUE
FROM SYSIBMADM.DBCFG A
WHERE 1=1
and name like '%extbl%'
ORDER BY A.NAME, A.DBPARTITIONNUM 
FOR READ ONLY WITH UR;

/*
NAME            VALUE
--------------- ---------------------
extbl_location  /app/homedir/db2inst2
extbl_strict_io NO

db2 get db cfg | grep EXTBL
 Strict I/O for EXTBL_LOCATION         (EXTBL_STRICT_IO) = NO
 Allowed paths for external tables      (EXTBL_LOCATION) = /app/homedir/db2inst2
*/

/* si (EXTBL_STRICT_IO) = NO
db2 "update db cfg using extbl_location '/app1_homedir/db2frapc;/tmp;/data1/logs/db2/db2beapc'"
(EXTBL_LOCATION) = /app1_homedir/db2frapc;/tmp;/data1/logs/db2/db2beapc
*/


-- create named / catalogued 
 -- marche si lancé via db2inst2
DROP TABLE DB2INST2.TABEXT02; 
CREATE EXTERNAL TABLE 
TABEXT02
(TABSCHEMA VARCHAR (128) ,TABNAME VARCHAR (128)) 
USING (DELIMITER ';'
FILE_NAME '/app/homedir/db2inst2/TABEXT02.csv') ;

db2 "select * from DB2INST2.TABEXT02 "

-- create transient table ("as select" syntax) uncataloged table
-- marche si lancé via db2inst2
CREATE EXTERNAL TABLE 
'/app/homedir/db2inst2/TABEXT01.csv'
USING (DELIMITEddR ';') AS SELECT 
TABSCHEMA ,TABNAME
FROM SYSCAT.TABLES
order by TABSCHEMA ,TABNAME;

-- marche si lancé via db2inst2
-- select: on doit donner la structure
--  db2 "select * from DB2INST2.TABEXT01"
--  SQL0204N  "DB2INST2.TABEXT01" is an undefined name.  SQLSTATE=42704
-- db2 "SELECT * FROM EXTERNAL '/app/homedir/db2inst2/TABEXT01.csv' (TABSCHEMA VARCHAR (128) ,TABNAME VARCHAR (128)) USING (DELIMITER ';')"
-- db2 "SELECT * FROM EXTERNAL '/app/homedir/db2inst2/TABEXT01.csv' (TABSCHEMA VARCHAR (20) ,TABNAME VARCHAR (50)) USING (DELIMITER ';') where TABSCHEMA not like '%SYS%'"


--------------------------
-- catalogued external tables
--------------------------
select *
from SYSCAT.TABLES
where 1=1
and substr(PROPERTY,27,1) = 'Y' -- --  27, Y = External table 
order by CREATE_TIME desc;

/*
 TABSCHEMA TABNAME                                OWNER    OWNERTYPE TYPE STATUS BASE_TABSCHEMA BASE_TABNAME ROWTYPESCHEMA ROWTYPENAME CREATE_TIME                ALTER_TIME                 INVALIDATE_TIME            STATS_TIME                 COLCOUNT TABLEID TBSPACEID CARD       NPAGES   MPAGES FPAGES   NPARTITIONS NFILES TABLESIZE OVERFLOW TBSPACE      INDEX_TBSPACE LONG_TBSPACE PARENTS CHILDREN SELFREFS KEYCOLUMNS KEYINDEXID KEYUNIQUE CHECKCOUNT DATACAPTURE CONST_CHECKED                    PMAP_ID PARTITION_MODE LOG_ATTRIBUTE PCTFREE APPEND_MODE REFRESH REFRESH_TIME LOCKSIZE VOLATILE ROW_FORMAT PROPERTY                         STATISTICS_PROFILE                                                                                   COMPRESSION ROWCOMPMODE ACCESS_MODE CLUSTERED ACTIVE_BLOCKS DROPRULE MAXFREESPACESEARCH AVGCOMPRESSEDROWSIZE AVGROWCOMPRESSIONRATIO AVGROWSIZE PCTROWSCOMPRESSED LOGINDEXBUILD CODEPAGE COLLATIONSCHEMA COLLATIONNAME  COLLATIONSCHEMA_ORDERBY COLLATIONNAME_ORDERBY ENCODING_SCHEME PCTPAGESSAVED LAST_REGEN_TIME            SECPOLICYID PROTECTIONGRANULARITY AUDITPOLICYID AUDITPOLICYNAME AUDITEXCEPTIONENABLED DEFINER  ONCOMMIT LOGGED ONROLLBACK LASTUSED   CONTROL TEMPORALTYPE TABLEORG EXTENDED_ROW_SIZE PCTEXTENDEDROWS REMARKS
 --------- -------------------------------------- -------- --------- ---- ------ -------------- ------------ ------------- ----------- -------------------------- -------------------------- -------------------------- -------------------------- -------- ------- --------- ---------- -------- ------ -------- ----------- ------ --------- -------- ------------ ------------- ------------ ------- -------- -------- ---------- ---------- --------- ---------- ----------- -------------------------------- ------- -------------- ------------- ------- ----------- ------- ------------ -------- -------- ---------- -------------------------------- ---------------------------------------------------------------------------------------------------- ----------- ----------- ----------- --------- ------------- -------- ------------------ -------------------- ---------------------- ---------- ----------------- ------------- -------- --------------- -------------- ----------------------- --------------------- --------------- ------------- -------------------------- ----------- --------------------- ------------- --------------- --------------------- -------- -------- ------ ---------- ---------- ------- ------------ -------- ----------------- --------------- -------
 DB2INST2  TABEXT02                               DB2INST2 U         T    N      NULL           NULL         NULL          NULL        2021-07-21 18:26:18.547453 2021-07-21 18:26:18.547453 2021-07-21 18:26:18.547453 NULL                              2  -32768       -11         -1       -1     -1       -1          -1     -1        -1       -1 NULL         NULL          NULL               0        0        0          0          0         0          0 N           YYYYYYYYYYYYYYYYYYYYYYYYYYYYYYYY       1                0                  -1 N                   NULL         R                 N                                    Y      NULL                                                                                                 N                       F           NULL                 -1 N                       999                   -1                   -1.0         -1              -1.0 NULL              1208 SYSIBM          IDENTITY       SYSIBM                  IDENTITY                                         -1 2021-07-21 18:26:18.547453           0                                NULL NULL            N                     DB2INST2                            0001-01-01         N            R        N                            -1.0 NULL
*/

db2 "select substr(TABSCHEMA,1,10) as SCHEMA, substr(TABNAME,1,20) as TABLE, CREATE_TIME from SYSCAT.TABLES where substr(PROPERTY,27,1) = 'Y' order by TABSCHEMA, TABNAME"
/*
SCHEMA     TABLE                CREATE_TIME
---------- -------------------- --------------------------
DB2INST2   TABEXT02             2021-12-14-14.09.05.435766
*/


/*
-- The statement failed because a connection to a Hadoop/External Table I/O component could not be established or maintained.  Hadoop/External Table I/O component name: "SQL External Table DFSIO". Reason code: "1". Database partition number: "0".. SQLCODE=-5199, SQLSTATE=57067, DRIVER=4.19.56

         The FMP hosting the Hadoop/External Table I/O component is not
         up and running.

2021-07-21-14.27.00.715011+120 I38329108E718         LEVEL: Severe
PID     : 13270                TID : 139927593412352 PROC : db2sysc 0
INSTANCE: db2inst2             NODE : 000            DB   : SCORDB
APPHDL  : 0-32996              APPID: ::ffff:172.20.24.90.57969.210721122702
UOWID   : 1                    ACTID: 2
AUTHID  : PDABADIE             HOSTNAME: rsb0ds12
EDUID   : 3911                 EDUNAME: db2agent (SCORDB) 0
FUNCTION: DB2 UDB, routine_infrastructure, sqlerGetFmpThread, probe:6579
RETCODE : ZRC=0xFFFFF992=-1646
          SQL1646N  A routine failed because the fenced user ID cannot access
          required files in the sqllib directory or other instance or database
          directories.


*/

-- Unloading data from regular tables
CREATE EXTERNAL TABLE 'order.tbl' USING (DELIMITER '|') AS SELECT * from orders; 
CREATE EXTERNAL TABLE 'export.csv' USING (DELIMITER ',') 
AS SELECT foo.x, bar.y, bar.dt FROM foo, bar WHERE foo.x = bar.x;

set current schema SCHM3;
CREATE EXTERNAL TABLE
'/app1_homedir/db2frapc/TABEXT01.csv'
USING (DELIMITER ';'
ENCODING 'LATIN9'
INCLUDEHEADER ON  -- attention table avec HEADER illisible via SQL
) AS
SELECT
    SCL.CODEPRODUIT,
    SRA.DATETRAITEMENTREELLE          AS DATETRAITEMENT,
    COALESCE(MOP.REASONCODE,' ')      AS MOTIFREJETOPE ,
    SCL.MONTANTLOTDECIMALISATION      AS MONTANOPERATIONDECIMALISATIO
FROM
SYNTHESECOMPTABLELOT AS SCL
INNER JOIN SYNTHESEREMISEALLER AS SRA ON SRA.OID = SCL.SYNTHESEREMISEALLEROID
LEFT OUTER JOIN MOTIFREJETOPE AS MOP ON MOP.SYNTHESECOMPTABLELOTOID = SCL.OID
WHERE  1 = 1
AND SCL.INDICATEURREJETCONTROLE = 0
AND SCL.COPARTICIPADIREEMETTEIDENTIFIA = 'BNPAFRPPXXX'
AND SCL.OID = SCL.OIDSYNTHESECOMPTABLELOTORIG
AND SCL.CODEPRODUIT IN ('CTRSR')
AND SRA.DATETRAITEMENTREELLE between '2021-11-01' and '2021-11-30'
AND COALESCE(MOP.REASONCODE,' ') in (' ' , 'CTRC')
;

-- Load data from an external table
INSERT INTO target 
SELECT * FROM EXTERNAL 'data.txt' USING (DELIMITER '|'); 
INSERT INTO orders 
SELECT * FROM EXTERNAL 'order.tbl'( order_num INT, order_dt TIMESTAMP) USING (DELIMITER '|’);

-- Select data from an external table
SELECT * FROM EXTERNAL 'order.tbl' (order_num INT, order_dt TIMESTAMP) USING (DELIMITER '|');
SELECT * FROM EXTERNAL 'test.txt' LIKE test_table USING (DELIMITER ',’);
SELECT x, y FROM EXTERNAL 'test.txt' ( x integer, y decimal(18,4) ) USING (DELIMITER ',');


-- STET 2022 export with header ----------------------------------------------------------
CREATE OR REPLACE VARIABLE SCHM3.BBINF timestamp;
set SCHM3.BBINF = '2022-04-20-00.00.00.000000';

CREATE OR REPLACE VARIABLE SCHM3.BSUP timestamp;
set SCHM3.BSUP = '2022-04-21-00.00.00.000000';

values SCHM3.BBINF, SCHM3.BSUP;

-- DEMANDETRAITEMENT (don't export DONNEEXML column)
create external table '/tmp/export_DEMANDETRAITEMENT.csv' 
using (delimiter ',' includeheader on ENCODING 'LATIN9' TIMESTAMP_FORMAT 'YYYY-MM-DD HH24:MI:SS.NNNNNN') as 
select OID,TECHUSERNAME,TECHCOMPONENTID,TECHTIMESTAMP,HORODATAGECREATION,DATECORE,EVENEMENTABSOLU,
TYPEDEMANDE,ORIGINE,ROLEUTILISATEUR,UTILISATEUR,CODEGESTIONNAIRE,IDPARTICIPANT,STATUTDEMANDE 
from SCHM3.DEMANDETRAITEMENT 
where TECHTIMESTAMP >= SCHM3.BBINF and TECHTIMESTAMP < SCHM3.BSUP;

DROP VARIABLE SCHM3.BBINF;
DROP VARIABLE SCHM3.BSUP;  






