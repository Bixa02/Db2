-- version 2022-05-30
-------------------------------------------------------
-- #18_10_00 GLOBAL VARIABLES => cf TEST_global_variable
-------------------------------------------------------
-------------------------------------------------------
-- #18_10_01 SYSCAT.VARIABLES Each row represents a global variable.
-------------------------------------------------------
-- VARSCHEMA	VARCHAR (128)	 	Schema name of the global variable if VARMODULEID is null; otherwise schema name of the module to which the global variable belongs.
-- VARMODULENAME	VARCHAR (128)	Y	Unqualified name of the module to which the global variable belongs. The null value if not a module variable.
-- VARNAME	VARCHAR (128)	 	Unqualified name of the global variable.
-- VARMODULEID	INTEGER	Y	Identifier for the module to which the global variable belongs. The null value if not a module variable.
-- VARID	INTEGER	 	Identifier for the global variable.
-- OWNER	VARCHAR (128)	 	Authorization ID of the owner of the global variable.
-- OWNERTYPE	CHAR (1)	 	
-- 	U = The owner is an individual user
-- CREATE_TIME	TIMESTAMP	 	Time at which the global variable was created.
-- LAST_REGEN_TIME	TIMESTAMP	 	Time at which the default expression was last regenerated.
-- VALID	CHAR (1)	 	
-- 	N = The global variable is invalid
-- 	Y = The global variable is valid
-- PUBLISHED	CHAR (1)	 	Indicates whether the module variable can be referenced outside its module.
-- 	N = The module variable is not published
-- 	Y = The module variable is published
-- 	Blank = Not applicable
-- TYPESCHEMA	VARCHAR (128)	 	Schema name of the data type if TYPEMODULEID is null; otherwise schema name of the module to which the data type belongs.
-- TYPEMODULENAME	VARCHAR (128)	 	Unqualified name of the module to which the variable data type belongs. The null value if the variable data type does not belong to a module.
-- TYPENAME	VARCHAR (128)	 	Unqualified name of the data type.
-- TYPEMODULEID	INTEGER	Y	Identifier for the module to which the variable data type belongs. The null value if the variable data type does not belong to a module.
-- LENGTH	INTEGER	 	Maximum length of the global variable.
-- SCALE	SMALLINT	 	Scale if the global variable data type is DECIMAL or distinct type based on DECIMAL; the number of digits of fractional seconds if the global variable data type is TIMESTAMP or distinct type based on TIMESTAMP; 0 otherwise.
-- TYPESTRINGUNITS	VARCHAR (11)	Y	In a Unicode database, the string units that apply to a character string or graphic string data type. Otherwise, the null value.
-- STRINGUNITSLENGTH	INTEGER	Y	In a Unicode database, the declared number of string units for a character string or graphic string data type. Otherwise, the null value.
-- CODEPAGE	SMALLINT	 	Code page of the global variable.
-- COLLATIONSCHEMA	VARCHAR (128)	 	Schema name of the collation for the variable.
-- COLLATIONNAME	VARCHAR (128)	 	Unqualified name of the collation for the variable.
-- COLLATIONSCHEMA_ORDERBY	VARCHAR (128)	 	Schema name of the collation for ORDER BY clauses in the variable.
-- COLLATIONNAME_ORDERBY	VARCHAR (128)	 	Unqualified name of the collation for ORDER BY clauses in the variable.
-- SCOPE	CHAR (1)	 	Scope of the global variable.
-- 	D = Database
-- 	S = Session
-- DEFAULT	CLOB (64K)	Y	Expression used to calculate the initial value of the global variable when first referenced.
-- QUALIFIER	VARCHAR (128)	Y	Value of the default schema at the time the variable was defined.
-- FUNC_PATH	CLOB (2K)	Y	SQL path in effect when the variable was defined.
-- NULLS	CHAR (1)	 	Reserved for future use.
-- READONLY	CHAR (1)	 	
-- 	C = Read-only because the global variable is defined with a CONSTANT clause
-- 	N = Not read-only
-- 	S = Read-only because the global variable value is maintained by the database manager
-- ENVSTRINGUNITS	VARCHAR (11)	 	Default string units when the object was created.
-- REMARKS	VARCHAR (254)	Y	User-provided comments, or the null value.
-------------------------------------------------------
SELECT
 substr(A.VARSCHEMA,1,12) AS VARSCHEMA
,A.VARMODULENAME
,substr(A.VARNAME,1,20) AS VARNAME
,A.VARMODULEID
,A.VARID
,A.OWNER
,A.OWNERTYPE
,A.CREATE_TIME
,A.LAST_REGEN_TIME
,A.VALID
,A.PUBLISHED
,A.TYPESCHEMA
,A.TYPEMODULENAME
,substr(A.TYPENAME,1,15) AS TYPENAME
,A.TYPEMODULEID
,A.LENGTH
,A.SCALE
,A.TYPESTRINGUNITS
,A.STRINGUNITSLENGTH
,A.CODEPAGE
,A.COLLATIONSCHEMA
,A.COLLATIONNAME
,A.COLLATIONSCHEMA_ORDERBY
,A.COLLATIONNAME_ORDERBY
,A.SCOPE
,A.DEFAULT
,A.QUALIFIER
,A.FUNC_PATH
,A.READONLY
,A.ENVSTRINGUNITS
,A.REMARKS
FROM SYSCAT.VARIABLES A
WHERE 1=1
AND A.VARSCHEMA NOT IN ('SYSIBM', 'SYSIBMADM')
ORDER BY A.VARSCHEMA, A.VARNAME
;

/*
 VARSCHEMA    VARMODULENAME VARNAME              VARMODULEID VARID OWNER    OWNERTYPE CREATE_TIME                LAST_REGEN_TIME            VALID PUBLISHED TYPESCHEMA TYPEMODULENAME TYPENAME        TYPEMODULEID LENGTH SCALE TYPESTRINGUNITS STRINGUNITSLENGTH CODEPAGE COLLATIONSCHEMA COLLATIONNAME  COLLATIONSCHEMA_ORDERBY COLLATIONNAME_ORDERBY SCOPE DEFAULT                                                                                              QUALIFIER FUNC_PATH                                        READONLY ENVSTRINGUNITS REMARKS
 ------------ ------------- -------------------- ----------- ----- -------- --------- -------------------------- -------------------------- ----- --------- ---------- -------------- --------------- ------------ ------ ----- --------------- ----------------- -------- --------------- -------------- ----------------------- --------------------- ----- ---------------------------------------------------------------------------------------------------- --------- ------------------------------------------------ -------- -------------- -------
 DBA          NULL          LST01                       NULL   150 DB2FOY   U         2023-11-30 16:44:56.094662 2023-11-30 16:44:56.128189 Y               SYSIBM     NULL           CURSOR                  NULL     40     0 NULL                         NULL        0 SYSIBM          NOT_APPLICABLE SYSIBM                  NOT_APPLICABLE        S     CURSOR (TABNAME CHAR(50))        FOR SELECT TABNAME FROM SYSCAT.TABLES WHERE TABNAME like '%T%' 
... EXPL      "SYSIBM","SYSFUN","SYSPROC","SYSIBMADM","DB2FOY" C        SYSTEM         NULL
 DBLOG        NULL          LOGTRIGGERS_ENABLED         NULL   148 DB2FOY   U         2021-02-25 14:17:41.899237 2021-02-25 14:17:41.899237 Y               SYSIBM     NULL           CHARACTER               NULL      1     0 NULL                         NULL      923 SYSIBM          UNIQUE         SYSIBM                  UNIQUE                S     'Y'                                                                                                  DB2FOY    "SYSIBM","SYSFUN","SYSPROC","SYSIBMADM","DB2FOY" N        SYSTEM         NULL
 DBLOG        NULL          UNIQUE_ID                   NULL   149 DB2FOY   U         2021-02-25 14:17:41.939826 2021-02-25 14:17:41.939826 Y               SYSIBM     NULL           CHARACTER               NULL     13     0 NULL                         NULL        0 SYSIBM          IDENTITY       SYSIBM                  IDENTITY              S     ''                                                                                                   DB2FOY    "SYSIBM","SYSFUN","SYSPROC","SYSIBMADM","DB2FOY" N        SYSTEM         NULL


*/



SELECT
 substr(A.VARSCHEMA,1,12) AS VARSCHEMA
,substr(A.VARNAME,1,20) AS VARNAME
,A.VARID
,A.OWNER
,A.CREATE_TIME
,substr(A.TYPENAME,1,15) AS TYPENAME
,A.SCOPE
,A.DEFAULT
FROM SYSCAT.VARIABLES A
WHERE 1=1
AND A.VARSCHEMA NOT IN ('SYSIBM', 'SYSIBMADM')
ORDER BY A.VARSCHEMA, A.VARNAME
;

/*
 VARSCHEMA    VARNAME              VARID OWNER    CREATE_TIME                TYPENAME        SCOPE DEFAULT
 ------------ -------------------- ----- -------- -------------------------- --------------- ----- ----------------------------------------------------------------------------------------------------
 DBA          LST01                  150 DB2FOY   2023-11-30 16:44:56.094662 CURSOR          S     CURSOR (TABNAME CHAR(50))        FOR SELECT TABNAME FROM SYSCAT.TABLES WHERE TABNAME like '%T%' 
...
 DBLOG        LOGTRIGGERS_ENABLED    148 DB2FOY   2021-02-25 14:17:41.899237 CHARACTER       S     'Y'                                                                                                 
 DBLOG        UNIQUE_ID              149 DB2FOY   2021-02-25 14:17:41.939826 CHARACTER       S     ''                                                                                                  

*/

SELECT 
'DROP VARIABLE '
|| trim(VARSCHEMA) || '.' || trim(VARNAME) || ';' as cmd
FROM SYSCAT.VARIABLES
WHERE 1=1
and VARSCHEMA not like 'SYS%'
--WHERE OWNER = 'PDABADIE'
order by VARSCHEMA, VARNAME;

----------------------------------------------------------------
-- use variables exemples ---------- 
-- A best practice is to fully qualify the name of the global variable when referencing the global variable in an SQL statement.
----------------------------------------------------------------

---- caracter variable ------------------
CREATE OR REPLACE VARIABLE DBA.expfile VARCHAR(50) default 'toto';
SET DBA.expfile = 'ficname-' concat substr(current timestamp,1,13) concat '.csv';
values(DBA.expfile);

SET DBA.expfile = VALUES(CURRENT PATH); 
SET DBA.expfile = VALUES('111');
values(DBA.expfile);

CREATE OR REPLACE VARIABLE C1 char(10);
values C1;
set C1 = 'test'; 
values C1;
set C1 = 'titi';
values C1; 
drop variable C1;
  
---- numeric variable ------------------
CREATE OR REPLACE VARIABLE MATH.MAXINT INTEGER CONSTANT (+2147483647);
CREATE OR REPLACE VARIABLE MATH.PI DECFLOAT(34) CONSTANT (DECFLOAT('3.1415926535897932384626433832795')); 
SET PATH = CURRENT PATH, MATH;
VALUES (MAXINT, PI);

drop variable MATH.MAXINT;
drop variable MATH.PI;

---- boolean variable ------------------
CREATE OR REPLACE VARIABLE B1 boolean;
set B1 = true; 
values B1; -- An error occurred while processing the results. - [jcc][10271][10288][4.19.56] Unrecognized JDBC type: 16. ERRORCODE=-4228, SQLSTATE=null / marche CLP:  vaut 1

select 
case
   when B1 is true then
   'true'
   else 'false'
end as action
from sysibm.dual;
      
drop variable B1;
                                                                                          
------ test variable dans requête ---------------
 CREATE OR REPLACE VARIABLE DBA.C1 char(1);
 SET DBA.C1 = 0;
 values DBA.C1; 

select 
DBA.C1 as C1
,case
   when DBA.C1 = 0 then
   'not'
   when DBA.C1 = 1 then
   'yes'
   else '??'
end as action
from sysibm.dual;

/*
 C1 ACTION
 -- ------
 0  not
*/ 
  
drop variable DBA.C1;

---- date variable ------------------
--CREATE OR REPLACE VARIABLE sdate DATE default '2008-10-01';
CREATE OR REPLACE VARIABLE sdate DATE;
SET sdate = current date - 10 days;
values(sdate);
SET sdate = '2016-03-30';
values(sdate);

select * from SYSCAT.TABLES 
WHERE CREATE_TIME > sdate;

drop variable sdate;

---- timestamp variables ------------------
CREATE OR REPLACE VARIABLE BINF timestamp;
set BINF = substr(current timestamp - 1 year,1,7) concat '-01-00.00.00'; --  marche 2021-05-01 00:00:00.0
set BINF = '2020-01-01-00.00.00';  --  marche 2020-01-01 00:00:00.0
set BINF = '2021-07-30-09.28.57.537011';  --  marche 2021-07-30 09:28:57.537011
  
CREATE OR REPLACE VARIABLE BSUP timestamp;
set BSUP = substr(current timestamp,1,7) concat '-01-00.00.00'; --  marche 2021-05-01 00:00:00.0
set BSUP = '2099-01-01-00.00.00';  --  marche 2020-01-01 00:00:00.0
set BSUP= '2099-07-30-09.28.57.537011';  --  marche 2099-07-30 09:28:57.537011

values BINF, BSUP;

select 
CREATE_TIME
from  SYSCAT.TABLES
WHERE 
CREATE_TIME >= BINF AND CREATE_TIME < BSUP
with UR;

DROP VARIABLE BINF;
DROP VARIABLE BSUP;     

-- CURSOR variable ----------------------

-- Create a session global variable as a cursor on the STAFF table 
-- that returns the names of each employee for the specified job type.
-- marche pas ?
 CREATE VARIABLE STAFFJOBS CURSOR
   CONSTANT (CURSOR (WHICHJOB CHAR(5)) 
       FOR SELECT NAME, DEPT FROM STAFF WHERE JOB = WHICHJOB 
       ORDER BY DEPT);
       
 values(STAFFJOBS)   ;   
 select * from STAFFJOBS;
 
-- variable cursor de nom de tables ----------------------
-- marche pas même en CLP
CREATE OR REPLACE VARIABLE DBA.LST01 CURSOR
     CONSTANT (CURSOR (TABNAME CHAR(50)) 
     FOR SELECT TABNAME FROM SYSCAT.TABLES WHERE TABNAME like '%T%' 
       ORDER BY TABNAME);
 
 SELECT
 substr(A.VARSCHEMA,1,12) AS VARSCHEMA
,substr(A.VARNAME,1,20) AS VARNAME
,A.VARID
,A.OWNER
,A.CREATE_TIME
,substr(A.TYPENAME,1,15) AS TYPENAME
,A.SCOPE
FROM SYSCAT.VARIABLES A
WHERE 1=1
AND A.VARSCHEMA NOT IN ('SYSIBM', 'SYSIBMADM')
ORDER BY A.VARSCHEMA, A.VARNAME
;
 
       
select * from DBA.LST01;
values(DBA.LST01);
DROP VARIABLE DBA.LST01;


CREATE OR REPLACE VARIABLE LST01 CURSOR
     CONSTANT (CURSOR (TABNAME CHAR(50)) 
     FOR SELECT TABNAME FROM SYSCAT.TABLES WHERE TABNAME like '%T%' 
       ORDER BY TABNAME);
       
select * from LST01;
values(LST01);
DROP VARIABLE LST01;
 

-- ****************************************************************************
--  4. Use of a global variable in a view to show how global variables can help
--     to improve security and performance and to reduce complexity.
-- ****************************************************************************
-- The code below shows how global variables along with views can be used to
-- improve security, reduce complexity and improve performance.
-- ****************************************************************************

-- A variable can be set by invoking a function that supplies the value
-- of the SESSION_USER special register to fetch the department number
-- for the current user. A view can use the value of this global variable
-- in a predicate to select only those rows that contains the user's
-- department. Since the value of the variable is set the
-- first time it is invoked, then we only execute the query once instead of
-- doing it for each row if the query was embedded in the view definition.
-- This will improve the performance.

-- Create the global variable using a SELECT statement in the defination.
CREATE VARIABLE schema1.gv_workdept CHAR
         DEFAULT ((SELECT workdept FROM employee
  WHERE firstnme = SESSION_USER));

-- Create the view which depends on the global variable
CREATE VIEW schema1.emp_filtered AS
  SELECT * FROM employee
  WHERE workdept = schema1.gv_workdept;

-- Adjust permissions so that other users can only select from the view.
-- Any user using this view will only be able to see his department rows.
GRANT SELECT on schema1.emp_filtered TO PUBLIC;

-- Drop a view.
DROP VIEW schema1.emp_filtered;

-- Drop a variable.
DROP VARIABLE schema1.gv_workdept;
  
-- variable cursor de nom de tables ----------------------
-- marche pas même en CLP
CREATE OR REPLACE VARIABLE DBA.LST01 CURSOR
     CONSTANT (CURSOR (TABNAME CHAR(50)) 
     FOR SELECT TABNAME FROM SYSCAT.TABLES WHERE TABNAME like '%T%' 
       ORDER BY TABNAME);
       
select * from DBA.LST01;
values(DBA.LST01);
DROP VARIABLE DBA.LST01;


CREATE OR REPLACE VARIABLE LST01 CURSOR
     CONSTANT (CURSOR (TABNAME CHAR(50)) 
     FOR SELECT TABNAME FROM SYSCAT.TABLES WHERE TABNAME like '%T%' 
       ORDER BY TABNAME);
       
select * from LST01;
values(LST01);
DROP VARIABLE LST01;

-- variable assignée par un select ----------------------
CREATE OR REPLACE VARIABLE DBA.DB2_VERSION char(8)
     DEFAULT ((select VERSIONNUMBER from SYSIBM.SYSVERSIONS
order by VERSION_TIMESTAMP desc
limit 1))
;

values(DBA.DB2_VERSION);
DROP VARIABLE DBA.DB2_VERSION;

-- test ----------------------

values(session_user);

values(GET_SECURITY_LEVEL (SESSION_USER));


   CREATE VARIABLE DBA.V1 INTEGER
     DEFAULT (GET_SECURITY_LEVELa (SESSION_USER));


CREATE OR REPLACE VARIABLE DBA.DB2_VERSION char(8)
     DEFAULT ((select VERSIONNUMBER from SYSIBM.SYSVERSIONS
order by VERSION_TIMESTAMP desc
limit 1))
;

values(DBA.DB2_VERSION);
DROP VARIABLE DBA.DB2_VERSION;


-- Built-in global variables ----------------------
VALUES SYSIBM.CLIENT_HOST;
--  192.168.205.4

VALUES SYSIBM.CLIENT_IPADDR;
--  192.168.205.4

VALUES SYSIBM.CLIENT_ORIGUSERID;

VALUES SYSIBM.PACKAGE_NAME;
--  SYSSH200



