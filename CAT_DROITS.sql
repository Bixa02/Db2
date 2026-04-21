-------------------------------------------------------
-- §20 DROITS
-------------------------------------------------------
-----------------------
-- §20_01 SYSCAT.DBAUTH autorités d'un utilisateur
-----------------------
-- each row represents a user, group, or role that has been granted one or more database-level authorities.
-- GRANTOR	VARCHAR (128)	 	Grantor of the authority.
-- GRANTORTYPE	CHAR (1)	 	
--   S = Grantor is the system
--   U = Grantor is an individual user
-- GRANTEE	VARCHAR (128)	 	Holder of the authority.
-- GRANTEETYPE	CHAR (1)	 	
--   G = Grantee is a group
--   R = Grantee is a role
--   U = Grantee is an individual user
-- BINDADDAUTH	CHAR (1)	 	Authority to create packages.
--   N = Not held
--   Y = Held
-- CONNECTAUTH	CHAR (1)	 	Authority to connect to the database.
-- CREATETABAUTH	CHAR (1)	 	Authority to create tables.
-- DBADMAUTH	CHAR (1)	 	DBADM authority.
-- EXTERNALROUTINEAUTH	CHAR (1)	 	Authority to create external routines.
-- IMPLSCHEMAAUTH	CHAR (1)	 	Authority to implicitly create schemas by creating objects in non-existent schemas.
-- LOADAUTH	CHAR (1)	 	Authority to use the DB2® load utility.
-- NOFENCEAUTH	CHAR (1)	 	Authority to create non-fenced user-defined functions.
-- QUIESCECONNECTAUTH	CHAR (1)	 	Authority to access the database when it is quiesced.
-- LIBRARYADMAUTH	CHAR (1)	 	Reserved for future use.
-- SECURITYADMAUTH	CHAR (1)	 	Authority to administer database security.
-- SQLADMAUTH	CHAR (1)	 	Authority to monitor and tune SQL statements.
-- WLMADMAUTH	CHAR (1)	 	Authority to manage WLM objects.
-- EXPLAINAUTH	CHAR (1)	 	Authority to explain SQL statements without requiring actual privileges on the objects in the statement.
-- DATAACCESSAUTH	CHAR (1)	 	Authority to access data.
-- ACCESSCTRLAUTH	CHAR (1)	 	Authority to grant and revoke database object privileges.
-----------------------
-- version 9.7
select 
 substr(GRANTOR,1 ,8) as GRANTOR,
 GRANTORTYPE,
 substr(GRANTEE,1, 8) as GRANTEE,
 GRANTEETYPE,
 BINDADDAUTH,
 CONNECTAUTH,
 CREATETABAUTH,
 DBADMAUTH,
 EXTERNALROUTINEAUTH,
 IMPLSCHEMAAUTH,
 LOADAUTH,
 NOFENCEAUTH,
 QUIESCECONNECTAUTH,
 LIBRARYADMAUTH,
 SECURITYADMAUTH
 SQLADMAUTH,
 WLMADMAUTH,
 EXPLAINAUTH,
 DATAACCESSAUTH,
 ACCESSCTRLAUTH
from  SYSCAT.DBAUTH
where 1 = 1
--and GRANTEE = 'LEESCIS'
--and GRANTEE like 'UKI%'
--and GRANTEE in ('LYTVYNOE', 'CIS_USER')
 --and GRANTEETYPE = 'U' -- user
-- and GRANTEETYPE = 'R' -- role
--AND ACCESSCTRLAUTH <> 'N'
--AND CREATETABAUTH <> 'N'
order by GRANTEE
FOR FETCH ONLY with UR;

-- toutes colonnes 9.7
db2 "select  substr(GRANTOR,1 ,8) as GRANTOR, GRANTORTYPE,  substr(GRANTEE,1, 8) as GRANTEE,  GRANTEETYPE,  BINDADDAUTH,  CONNECTAUTH,  CREATETABAUTH,  DBADMAUTH,  EXTERNALROUTINEAUTH,  IMPLSCHEMAAUTH,  LOADAUTH,  NOFENCEAUTH,  QUIESCECONNECTAUTH,  LIBRARYADMAUTH, SECURITYADMAUTH, SQLADMAUTH, WLMADMAUTH, EXPLAINAUTH, DATAACCESSAUTH, ACCESSCTRLAUTH From  SYSCAT.DBAUTH where 1 = 1 order by GRANTEE "

-- colonnes principales
db2 "select  substr(GRANTOR,1 ,8) as GRANTOR, GRANTORTYPE,  substr(GRANTEE,1, 8) as GRANTEE,  GRANTEETYPE,  CONNECTAUTH,  CREATETABAUTH,  DBADMAUTH, IMPLSCHEMAAUTH, LOADAUTH, DATAACCESSAUTH, ACCESSCTRLAUTH From SYSCAT.DBAUTH where 1=1 order by GRANTEE"
db2 "select  substr(GRANTOR,1 ,8) as GRANTOR, GRANTORTYPE,  substr(GRANTEE,1, 8) as GRANTEE,  GRANTEETYPE,  CONNECTAUTH,  CREATETABAUTH,  DBADMAUTH, IMPLSCHEMAAUTH, LOADAUTH, DATAACCESSAUTH, ACCESSCTRLAUTH From SYSCAT.DBAUTH where 1=1 and grantee like 'INFA%' order by GRANTEE"
db2 "select  substr(GRANTOR,1 ,8) as GRANTOR, GRANTORTYPE,  substr(GRANTEE,1, 8) as GRANTEE From SYSCAT.DBAUTH where 1=1 and grantee like 'INFA%' order by GRANTEE"


-- user DBADM
db2 "select substr(GRANTEE,1 ,8) as GRANTEE From SYSCAT.DBAUTH where DBADMAUTH='Y' order by GRANTEE"
select substr(GRANTEE,1 ,8) as GRANTEE From SYSCAT.DBAUTH where DBADMAUTH='Y' order by GRANTEE;

-- recherche user SECADM
db2 "select GRANTOR, GRANTEE from SYSCAT.DBAUTH where SECURITYADMAUTH = 'Y' order by GRANTEE"

--select DISTINCT 'REVOKE CONTROL,INSERT,UPDATE,DELETE on '||rtrim(TABSCHEMA)||'.'||TABNAME||' from '||rtrim(GRANTEE)||';' 
select DISTINCT 'REVOKE INSERT,UPDATE,DELETE on '||rtrim(TABSCHEMA)||'.'||TABNAME||' from '||rtrim(GRANTEE)||';' 
from SYSCAT.TABAUTH 
where 1=1
--AND CONTROLAUTH <> 'N'
AND GRANTEE = 'GDXRBC0L'
--and grantee not in ( select grantee from SYSCAT.DBAUTH where DBADMAUTH<>'N')
--ORDER BY TABSCHEMA, TABNAME
ORDER BY 1
;

--GRANT DATAACCESS ON DATABASE TO GROUP DB2UGRP;

------------------------------------------------------
-- §20_02 AUTH_LIST_AUTHORITIES_FOR_AUTHID table function: autorités d'un User, Role, Groupe (remplace get authorizations >= 10.5)
------------------------------------------------------
-- The AUTH_LIST_AUTHORITIES_FOR_AUTHID table function returns all authorities held by the authorization ID, 
-- either found in the database configuration file 
-- or granted to an authorization ID directly or indirectly through a group or a role.
-- >>-AUTH_LIST_AUTHORITIES_FOR_AUTHID--(--authid--,--authidtype--)-><
-- authid
--  An input argument of type VARCHAR(128) that specifies the authorization ID being queried. 
-- The authorization ID can be a user, group or a role. If authid is NULL or an empty string, an empty result table is returned.
-- authidtype
--  G: Group
--  R: Role
--  U: User
------------------------------------------------------
SELECT char(AUTHORITY,30) AS AUTHORITY, D_USER, D_GROUP, D_PUBLIC, ROLE_USER, ROLE_GROUP, ROLE_PUBLIC, D_ROLE 
FROM TABLE 
(SYSPROC.AUTH_LIST_AUTHORITIES_FOR_AUTHID ('CBICIS', 'U') ) AS T 
--(SYSPROC.AUTH_LIST_AUTHORITIES_FOR_AUTHID ('PUBLIC', 'G') ) AS T 
 ORDER BY AUTHORITY;

-- db2 "SELECT char(AUTHORITY,30) AS AUTHORITY, D_USER, D_GROUP, D_PUBLIC, ROLE_USER, ROLE_GROUP, ROLE_PUBLIC, D_ROLE FROM TABLE (SYSPROC.AUTH_LIST_AUTHORITIES_FOR_AUTHID ('DABADIPA', 'U') ) AS T ORDER BY AUTHORITY" 
SELECT 
char(AUTHORITY,30) AS AUTHORITY, D_USER, D_GROUP, D_PUBLIC, ROLE_USER, ROLE_GROUP, ROLE_PUBLIC, D_ROLE 
FROM TABLE (SYSPROC.AUTH_LIST_AUTHORITIES_FOR_AUTHID 
--('DABADIPA', 'U')
--('CBIREAD', 'U')
('CBINAM', 'U') 
) AS T 
ORDER BY AUTHORITY;
	AUTHORITY                      D_USER D_GROUP D_PUBLIC ROLE_USER ROLE_GROUP ROLE_PUBLIC D_ROLE
	------------------------------ ------ ------- -------- --------- ---------- ----------- ------
	ACCESSCTRL                     N      N       N        N         N          N           *
	BINDADD                        N      N       Y        N         N          N           *
	CONNECT                        N      N       Y        N         N          N           *
	CREATETAB                      N      N       Y        N         N          N           *
	CREATE_EXTERNAL_ROUTINE        N      N       N        N         N          N           *
	CREATE_NOT_FENCED_ROUTINE      N      N       N        N         N          N           *
	CREATE_SECURE_OBJECT           N      N       N        N         N          N           *
	DATAACCESS                     N      N       N        N         N          N           *
	DBADM                          N      N       N        N         N          N           *
	EXPLAIN                        N      N       N        N         N          N           *
	IMPLICIT_SCHEMA                N      N       N        N         N          N           *
	LOAD                           N      N       N        N         N          N           *
	QUIESCE_CONNECT                N      N       N        N         N          N           *
	SECADM                         N      N       N        N         N          N           *
	SQLADM                         N      N       N        N         N          N           *
	SYSADM                         *      N       *        *         *          *           *
	SYSCTRL                        *      N       *        *         *          *           *
	SYSMAINT                       *      N       *        *         *          *           *
	SYSMON                         *      Y       *        *         *          *           *
	WLMADM                         N      N       N        N         N          N           *


-----------------------
-- §20_10 SYSIBMADM.PRIVILEGES vue administrative sur les droits au objets
-- droits nécessaires moins élevés que pour tables SYSCAT.TABAUTH
-----------------------
-- AUTHID	VARCHAR(128)	Authorization ID that has been explicitly granted this privilege.
-- AUTHIDTYPE	CHAR(1)	Authorization ID type:
-- U: user
-- R: role
-- G: group
-- PRIVILEGE	VARCHAR(11)	Privilege that has been explicitly granted to this authorization ID.
--    ALTER
--    BIND
--    CONTROL
--    CREATEIN
--    DELETE
--    EXECUTE
--    INDEX
--    INSERT
--    REFERENCE
--    SELECT
--    UPDATE
--    USAGE
--    USE
-- GRANTABLE	VARCHAR(1)	Indicates if the privilege is grantable:
-- Y: Grantable
-- N: Not grantable
-- OBJECTNAME	VARCHAR(128)	Database object name.
-- OBJECTSCHEMA	VARCHAR(128)	Database object schema.
-- OBJECTTYPE	VARCHAR(24)	Database object type.
-----------------------
Select 
AUTHID,
AUTHIDTYPE,
PRIVILEGE,
GRANTABLE,
OBJECTNAME,
OBJECTSCHEMA,
OBJECTTYPE 
FROM SYSIBMADM.PRIVILEGES
WHERE 1=1
--AND PRIVILEGE = 'CONTROL'
--AND AUTHID LIKE '%CMW%'
AND AUTHID = 'GRAGASCH'
FOR FETCH ONLY;

-----------------------
-- §21_00 SYSCAT.TABAUTH droits des utilisateurs sur les tables 
-----------------------
-- GRANTOR	VARCHAR (128)	 	Grantor of the privilege.
-- GRANTORTYPE	CHAR (1)	 	
--  S = Grantor is the system
--  U = Grantor is an individual user
-- GRANTEE	VARCHAR (128)	 	Holder of the privilege.
-- GRANTEETYPE	CHAR (1)	 	
--  G = Grantee is a group
--  R = Grantee is a role
--  U = Grantee is an individual user
-- TABSCHEMA	VARCHAR (128)	 	Schema name of the table or view.
-- TABNAME	VARCHAR (128)	 	Unqualified name of the table or view.
-- CONTROLAUTH	CHAR (1)	 	CONTROL privilege.
--  N = Not held
--  Y = Held but not grantable
-- ALTERAUTH	CHAR (1)	 	Privilege to alter the table; allow a parent table to this table to drop its primary key or unique constraint; allow a table to become a materialized query table that references this table or view in the materialized query; or allow a table that references this table or view in its materialized query to no longer be a materialized query table.
--  G = Held and grantable
--  N = Not held
--  Y = Held
-- DELETEAUTH	CHAR (1)	 	Privilege to delete rows from a table or updatable view.
--  G = Held and grantable
--  N = Not held
--  Y = Held
-- INDEXAUTH	CHAR (1)	 	Privilege to create an index on a table.
--  G = Held and grantable
--  N = Not held
--  Y = Held
-- INSERTAUTH	CHAR (1)	 	Privilege to insert rows into a table or updatable view, or to run the import utility against a table or view.
--  G = Held and grantable
--  N = Not held
--  Y = Held
-- REFAUTH	CHAR (1)	 	Privilege to create and drop a foreign key referencing a table as the parent.
--  G = Held and grantable
--  N = Not held
--  Y = Held
-- SELECTAUTH	CHAR (1)	 	Privilege to retrieve rows from a table or view, create views on a table, or to run the export utility against a table or view.
--  G = Held and grantable
--  N = Not held
--  Y = Held
-- UPDATEAUTH	CHAR (1)	 	Privilege to run the UPDATE statement against a table or updatable view.
--  G = Held and grantable
--  N = Not held
--  Y  = Held
-----------------------
SELECT
substr(GRANTOR,1 ,8) as GRANTOR,
--GRANTORTYPE,
substr(GRANTEE,1, 8) as GRANTEE,
GRANTEETYPE,
substr(TABSCHEMA,1 ,10) AS TABSCHEMA,
substr(TABNAME,1 , 40) AS TABNAME,
CONTROLAUTH,
ALTERAUTH,
DELETEAUTH,
INDEXAUTH,
INSERTAUTH,
REFAUTH,
SELECTAUTH,
UPDATEAUTH
FROM SYSCAT.TABAUTH
WHERE 1 = 1 
--and GRANTEETYPE = 'R'
--AND GRANTEE in ('CBICIS')
--AND GRANTEE in ('SLT_INFA', 'ODSC0021')
and grantee = 'EDWCIS'
and tabschema = 'EDWCIS'
AND TABNAME = 'R_CUS_PAY_TEM'
--AND INSERTAUTH = 'N'
--AND SELECTAUTH = 'Y'
ORDER BY 
GRANTEE, 
TABSCHEMA,
TABNAME
WITH UR FOR FETCH ONLY;

-- identify read ROLE 
SELECT distinct
substr(GRANTEE,1, 8) as GRANTEE,
GRANTEETYPE,
substr(TABSCHEMA,1 ,10) AS TABSCHEMA,
CONTROLAUTH,
ALTERAUTH,
DELETEAUTH,
INDEXAUTH,
INSERTAUTH,
REFAUTH,
SELECTAUTH,
UPDATEAUTH
FROM SYSCAT.TABAUTH
WHERE 1 = 1 
and GRANTEETYPE = 'R'
AND INSERTAUTH = 'N'
AND SELECTAUTH <> 'N'
ORDER BY 
GRANTEE, 
TABSCHEMA,
CONTROLAUTH,
ALTERAUTH,
DELETEAUTH,
INDEXAUTH,
INSERTAUTH,
REFAUTH,
SELECTAUTH,
UPDATEAUTH
FOR FETCH ONLY;


db2 "select substr(GRANTOR,1 ,8) as GRANTOR, substr(GRANTEE,1, 8) as GRANTEE, substr(TABSCHEMA,1 ,10) AS TABSCHEMA, substr(TABNAME,1 , 20) AS TABNAME, CONTROLAUTH, ALTERAUTH, DELETEAUTH, INDEXAUTH, INSERTAUTH, REFAUTH, SELECTAUTH, UPDATEAUTH FROM SYSCAT.TABAUTH WHERE TABNAME in ('TBGSUTI', 'TBGSZEC', 'TBGPZAP') ORDER BY TABSCHEMA,TABNAME, GRANTEE"

-----------------------
-- §21_05 SYSCAT.SCHEMAAUTH : SCHEMA authorization 
-----------------------
select
*
from SYSCAT.SCHEMAAUTH A
WHERE 1=1 
--AND A.GRANTEE = 'SWEES1'
order by a.SCHEMANAME
FOR FETCH ONLY WITH UR;

select ALTERINAUTH A, CREATEINAUTH C, DROPINAUTH D, substr( SCHEMANAME, 1, 8) SCHEMA
from SYSCAT.SCHEMAAUTH
where SCHEMANAME like 'LE__AR1 '
 and GRANTEE='SCO_ADM';

-- GRANT CREATEIN, ALTERIN, DROPIN ON SCHEMA SWEES1 TO USER SWEES1;

----------------------------------------------
-- §21_10 SYSCAT.WORKLOADAUTH droits des utilisateurs sur les WORKLOAD  
----------------------------------------------
-- WORKLOADID	INTEGER	 	Identifier for the workload.
-- WORKLOADNAME	VARCHAR (128)	 	Name of the workload.
-- GRANTOR	VARCHAR (128)	 	Grantor of the privilege.
-- GRANTORTYPE	CHAR (1)	 	
-- 	  S = Grantor is the system
--    U = Grantee is an individual user
-- GRANTEE	VARCHAR (128)	 	Holder of the privilege.
-- GRANTEETYPE	CHAR (1)	 	
--    G = Grantee is a group
--    R = Grantee is a role
--    U = Grantee is an individual user
-- USAGEAUTH	CHAR (1)	 	Indicates whether grantee holds USAGE privilege on the workload.
--    N = Not held
--    Y = Held
----------------------------------------------
SELECT 
VARCHAR(CURRENT SERVER, 8) AS DBNAME, 
WORKLOADID, VARCHAR(WORKLOADNAME, 25) AS WLDNAME, 
VARCHAR(GRANTOR, 8) AS GRANTOR, 
GRANTORTYPE, 
VARCHAR(GRANTEE, 10) AS GRANTEE, 
GRANTEETYPE, 
USAGEAUTH
FROM SYSCAT.WORKLOADAUTH
ORDER BY DBNAME
;

-- par défaut, GRANT SYSDEFAULTUSERWORKLOAD TO PUBLIC
-- DBNAME WORKLOADID WLDNAME                GRANTOR  GRANTORTYPE GRANTEE  GRANTEETYPE USAGEAUTH
-- ------ ---------- ---------------------- -------- ----------- -------- ----------- ---------
-- NETDB           1 SYSDEFAULTUSERWORKLOAD SYSIBM   U           PUBLIC   G           Y

-- autre cas pas GRANT TO PUBLIC
-- DBNAME WORKLOADID WLDNAME                GRANTOR  GRANTORTYPE GRANTEE  GRANTEETYPE USAGEAUTH
--  ------ ---------- ---------------------- -------- ----------- -------- ----------- ---------
--  BPMAPP          1 SYSDEFAULTUSERWORKLOAD BPM      U           DB2UGRP  G           Y
--  BPMAPP          1 SYSDEFAULTUSERWORKLOAD BPM      U           BPMADMIN U           Y
--  BPMAPP          1 SYSDEFAULTUSERWORKLOAD BPM      U           DB2ADMIN U           Y
--  BPMAPP          1 SYSDEFAULTUSERWORKLOAD BPM      U           NAGIOS   U           Y 

-- liste bases
-- liste toutes bases / boucle commande toutes bases d'une instance
-- for DB in $(db2 list  db directory | awk -F' = ' '/^ Database alias/ { print $2}'); do db2 "connect to $DB">/dev/null; db2 "select varchar(current server,8) dbname,WORKLOADID,varchar(WORKLOADNAME,25) wldname,varchar(grantor,8) grantor,GRANTORTYPE, varchar(grantee,10) grantee, GRANTEETYPE,USAGEAUTH from SYSCAT.WORKLOADAUTH " ; db2 connect reset>/dev/null; done

-- grant toutes bases / boucle commande toutes bases d'une instance
-- for DB in $(db2 list  db directory | awk -F' = ' '/^ Database alias/ { print $2}'); do db2 "connect to $DB";  db2 -v "grant usage on workload SYSDEFAULTUSERWORKLOAD to user nagios"; db2 connect reset; done

-----------------------
-- §22 ROLES       SYSCAT.ROLES
-----------------------
SELECT 
ROLENAME
--, ROLEID, CREATE_TIME, AUDITPOLICYID, REMARKS 
FROM SYSCAT.ROLES
where 1=1 
--and ROLENAME like'SWE%'
order by ROLENAME
;

db2 "select ROLENAME from SYSCAT.ROLES order by ROLENAME"
  
-----------------------
-- §23 ROLES / USERS        SYSCAT.ROLEAUTH
-----------------------
-- GRANTOR	 	Authorization ID that granted the role.
-- GRANTORTYPE	
--   U = Grantor is an individual user
-- GRANTEE		Authorization ID to which the role was granted.
-- GRANTEETYPE	
--   G = The grantee is a group
--   R = The grantee is a role
--   U = The grantee is an individual user
-- ROLENAME 	Name of the role.
-- ROLEID		Identifier for the role.
-- ADMIN	 	Privilege to grant or revoke the role to or from others, or to comment on the role.
--   N = Not held
--   Y = Held
-----------------------
-- rôles d'un user
SELECT 
substr(GRANTEE,1,10) as GRANTEE, 
GRANTEETYPE, 
substr(GRANTOR,1,10) as GRANTOR, 
GRANTORTYPE, 
ROLEID, 
substr(ROLENAME,1,10) as ROLENAME 
,ADMIN
FROM SYSCAT.ROLEAUTH
WHERE 1=1
and GRANTEE = 'CBI'
--and GRANTEE in ('CBIREAD', 'CBINAM')  
ORDER BY GRANTEE
FOR FETCH ONLY;

SELECT 
substr(GRANTEE,1,10) as GRANTEE, 
substr(ROLENAME,1,10) as ROLENAME 
FROM SYSCAT.ROLEAUTH
WHERE 1=1
--and GRANTEE = 'ODSC0021'
and GRANTEE in ('CBIREAD', 'CBINAM')  
ORDER BY GRANTEE
FOR FETCH ONLY;

-- users autorisés à un rôle
SELECT substr(GRANTEE,1,10) as GRANTEE, GRANTEETYPE, substr(GRANTOR,1,10) as GRANTOR, 
GRANTORTYPE, ROLEID, substr(ROLENAME,1,10) as ROLENAME 
,ADMIN
FROM SYSCAT.ROLEAUTH
WHERE 1 = 1
and ROLENAME like 'CBI_INFA'
ORDER BY ROLENAME, GRANTEE
FOR FETCH ONLY;

-- users autorisés à un rôle
db2 "SELECT substr(GRANTEE,1,10) as GRANTEE, substr(ROLENAME,1,10) as ROLENAME FROM SYSCAT.ROLEAUTH WHERE ROLENAME='DBA' ORDER BY ROLENAME, GRANTEE"

-- grant un user à un rôle
db2 "grant role DBA to user DABADIPA"
-- grant role SCO_READ to user CASTILAE;
-- grant role EDW_CINFA to user INFAEDW;

-------------------------------------------------------
-- §24_00 SYSCAT.ROUTINEAUTH droits sur (function, method, or procedure)
-------------------------------------------------------
-- GRANTOR		 	Grantor of the privilege. 'SYSIBM' if the privilege was granted by the system.
-- GRANTORTYPE	
--   S = Grantor is the system
--   U = Grantor is an individual user
-- GRANTEE	 	Holder of the privilege.
-- GRANTEETYPE	
--   G = Grantee is a group
--   R = Grantee is a role
--   U = Grantee is an individual user
-- SCHEMA		 	Schema name of the routine.
-- SPECIFICNAME	Specific name of the routine. If SPECIFICNAME is null and ROUTINETYPE is not 'M', the privilege applies to all routines of the type specified in ROUTINETYPE in the schema specified in SCHEMA. If SPECIFICNAME is null and ROUTINETYPE is 'M', the privilege applies to all methods for the subject type specified by TYPENAME in the schema specified by TYPESCHEMA. If SPECIFICNAME is null, ROUTINETYPE is 'M', and both TYPENAME and TYPESCHEMA are null, the privilege applies to all methods for all types in the schema.
-- TYPESCHEMA	Schema name of the type for the method. Null if ROUTINETYPE is not 'M'.
-- TYPENAME	Unqualified name of the type for the method. Null if ROUTINETYPE is not 'M'. If TYPENAME is null and ROUTINETYPE is 'M', the privilege applies to all methods for any subject type if they are in the schema specified by SCHEMA.
-- ROUTINETYPE		 	Type of the routine.
--   F = Function
--   M = Method
--   P = Procedure
-- EXECUTEAUTH		Privilege to execute the routine.
--   G = Held and grantable
--   N = Not held
--   Y = Held
-- GRANT_TIME	Time at which the privilege was granted.
-------------------------------------------------------
SELECT
 GRANTOR
,GRANTORTYPE	
,GRANTEE	
,GRANTEETYPE	
,SCHEMA
,SPECIFICNAME
,TYPESCHEMA	
,TYPENAME	
,ROUTINETYPE	
,EXECUTEAUTH		
,GRANT_TIME	
FROM SYSCAT.ROUTINEAUTH
where 1=1
-- and SPECIFICNAME = (select SPECIFICNAME FROM SYSCAT.ROUTINES WHERE ROUTINENAME = 'PROC_SG_TSE_117_FID')
-- and SPECIFICNAME = 'SQL080104144342500'
and SCHEMA = 'LEDMCIS'
ORDER BY SPECIFICNAME
FOR FETCH ONLY WITH UR;

-------------------------------------------------------
-- §24_05 SYSCAT.ROUTINES / génération GRANT EXECUTE
-------------------------------------------------------
SELECT
--A.ROUTINESCHEMA ,A.ROUTINENAME, A.ROUTINETYPE 
--'GRANT EXECUTE ON FUNCTION '
'GRANT EXECUTE ON PROCEDURE ' 
concat trim(A.ROUTINESCHEMA) concat '.' concat A.ROUTINENAME concat ' TO PUBLIC;'
FROM SYSCAT.ROUTINES A
where 1=1
and A.ROUTINESCHEMA not in ('SYSPROC', 'SYSIBM')
and A.ROUTINESCHEMA = 'LEDMCIS'
--AND A.ROUTINETYPE = 'F'	-- function
--AND A.ROUTINETYPE = 'P'	-- PROCEDURE
ORDER BY A.ROUTINESCHEMA, A.ROUTINENAME
FOR FETCH ONLY WITH UR;

GRANT EXECUTE ON PROCEDURE LEDMCIS.SP_ORG_HIE_PERSON_UPDATE TO LEDMCIS;

-------------------------------------------------------
-- §24_10 SYSCAT.ROUTINEAUTH * SYSCAT.ROUTINES
-------------------------------------------------------
SELECT
 B.ROUTINENAME
,A.GRANTOR
,A.GRANTEE	
,A.GRANTEETYPE	
,A.SCHEMA
,A.SPECIFICNAME
,A.TYPESCHEMA	
,A.TYPENAME	
,A.ROUTINETYPE	
,A.EXECUTEAUTH		
,A.GRANT_TIME	
FROM SYSCAT.ROUTINEAUTH A, SYSCAT.ROUTINES B
where 1=1
 and A.SCHEMA not in ('SYSPROC', 'SYSIBM')
 and A.SCHEMA = 'SIEBEL'
 and A.SCHEMA = B.ROUTINESCHEMA
 and A.SPECIFICNAME = B.SPECIFICNAME 
--AND B.ROUTINENAME = 'NEXTSEQ'
ORDER BY A.SCHEMA, B.ROUTINENAME
FOR FETCH ONLY;

----------------------------------------------
-- §500_30 GENERATION Revoke droit CONTROL sauf ADM
----------------------------------------------
db2 -x "export to revoke_ctrl.sql of del modified by nochardel select 'revoke control on '||rtrim(TABSCHEMA)||'.'||TABNAME||' from '||GRANTEE||';' from SYSCAT.TABAUTH where CONTROLAUTH<>'N' and grantee not in ( select grantee from SYSCAT.DBAUTH where DBADMAUTH<>'N')"
db2 -tvf revoke_ctrl.sql | tee revoke_ctrl.log

-- revoke tous droits sur rôles
db2 -x "export to F220_revoke_ALL.sql of del modified by nochardel select 'revoke ALL on '||rtrim(TABSCHEMA)||'.'||TABNAME||' from '||GRANTEE||';' from SYSCAT.TABAUTH where GRANTEETYPE = 'R' ORDER BY TABSCHEMA, TABNAME"

-- revoke droits ALL toutes tables schéma GCREAT00 à tous user pas DBADM et IFPCSPA, PUBLIC
select 'revoke INSERT,UPDATE,DELETE on '||rtrim(TABSCHEMA)||'.'||TABNAME||' from '||GRANTEE||';' 
from SYSCAT.TABAUTH 
where 1=1
AND TABSCHEMA = 'GCREAT00'
and grantee not in ( select grantee from SYSCAT.DBAUTH where DBADMAUTH<>'N')
and grantee not in ( 'PUBLIC', 'IFPCSPA' )
ORDER BY TABSCHEMA, TABNAME;

-- REVOKE tous droits sauf lecture toutes tables tous schémas à tous user pas DBADM
select 'REVOKE CONTROL on '||rtrim(TABSCHEMA)||'.'||TABNAME||' from '||rtrim(GRANTEE)||';' 
from SYSCAT.TABAUTH A
where 1=1
AND CONTROLAUTH <> 'N'
and grantee not in ( select grantee from SYSCAT.DBAUTH where DBADMAUTH<>'N')
UNION
select 'REVOKE ALTER on '||rtrim(TABSCHEMA)||'.'||TABNAME||' from '||rtrim(GRANTEE)||';' 
from SYSCAT.TABAUTH 
where 1=1
AND ALTERAUTH <> 'N'
and grantee not in ( select grantee from SYSCAT.DBAUTH where DBADMAUTH<>'N')
UNION
select 'REVOKE DELETE on '||rtrim(TABSCHEMA)||'.'||TABNAME||' from '||rtrim(GRANTEE)||';' 
from SYSCAT.TABAUTH 
where 1=1
AND DELETEAUTH <> 'N'
and grantee not in ( select grantee from SYSCAT.DBAUTH where DBADMAUTH<>'N')
UNION
select 'REVOKE INDEX on '||rtrim(TABSCHEMA)||'.'||TABNAME||' from '||rtrim(GRANTEE)||';' 
from SYSCAT.TABAUTH 
where 1=1
AND INDEXAUTH <> 'N'
and grantee not in ( select grantee from SYSCAT.DBAUTH where DBADMAUTH<>'N')
UNION
select 'REVOKE INSERT on '||rtrim(TABSCHEMA)||'.'||TABNAME||' from '||rtrim(GRANTEE)||';' 
from SYSCAT.TABAUTH 
where 1=1
AND INSERTAUTH <> 'N'
and grantee not in ( select grantee from SYSCAT.DBAUTH where DBADMAUTH<>'N')
UNION
select 'REVOKE REFERENCES on '||rtrim(TABSCHEMA)||'.'||TABNAME||' from '||rtrim(GRANTEE)||';' 
from SYSCAT.TABAUTH 
where 1=1
AND REFAUTH <> 'N'
and grantee not in ( select grantee from SYSCAT.DBAUTH where DBADMAUTH<>'N')
UNION
select 'REVOKE UPDATE on '||rtrim(TABSCHEMA)||'.'||TABNAME||' from '||rtrim(GRANTEE)||';' 
from SYSCAT.TABAUTH 
where 1=1
AND UPDATEAUTH <> 'N'
and grantee not in ( select grantee from SYSCAT.DBAUTH where DBADMAUTH<>'N')
;
-- en clp
-- db2 -xtf REVOKE_MAJ.sql > REVOKE_MAJ_BPRC.sql
-- db2 -tvf REVOKE_MAJ_BPRC.sql > REVOKE_MAJ_BPRC.log

-- §500_20_01 SELECT toutes tables un schéma à un groupe
select 'GRANT SELECT on '||rtrim(TABSCHEMA)||'.'||TABNAME||' TO GROUPE DB2RGRP;' 
from SYSCAT.TABLES 
where TABSCHEMA = 'NETDB'
ORDER BY TABSCHEMA, TABNAME;


------------------------------------------------------
-- #20_02 AUTH_LIST_AUTHORITIES_FOR_AUTHID table function: autorites d'un User, Role, Groupe (remplace get authorizations >= 10.5)
------------------------------------------------------
-- The AUTH_LIST_AUTHORITIES_FOR_AUTHID table function returns all authorities held by the authorization ID, 
-- either found in the database configuration file 
-- or granted to an authorization ID directly or indirectly through a group or a role.
-- >>-AUTH_LIST_AUTHORITIES_FOR_AUTHID--(--authid--,--authidtype--)-><
-- authid
--  An input argument of type VARCHAR(128) that specifies the authorization ID being queried. 
-- The authorization ID can be a user, group or a role. If authid is NULL or an empty string, an empty result table is returned.
-- authidtype
--  G: Group
--  R: Role
--  U: User
-- Value
--  N = Not held
--  Y= Held
--  * = Not applicable

------------------------------------------------------
SELECT char(AUTHORITY,30) AS AUTHORITY, D_USER, D_GROUP, D_PUBLIC, ROLE_USER, ROLE_GROUP, ROLE_PUBLIC, D_ROLE 
FROM TABLE 
--(SYSPROC.AUTH_LIST_AUTHORITIES_FOR_AUTHID ('GRAGASCH', 'U') ) AS T
(SYSPROC.AUTH_LIST_AUTHORITIES_FOR_AUTHID ('DABADIPA', 'U') ) AS T 
--(SYSPROC.AUTH_LIST_AUTHORITIES_FOR_AUTHID ('PUBLIC', 'G') ) AS T 
 ORDER BY AUTHORITY;

