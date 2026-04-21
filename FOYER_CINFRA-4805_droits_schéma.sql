SELECT
 a.TABSCHEMA
,a.TABNAME
FROM SYSCAT.TABLES a
WHERE A.TYPE = 'T'
and A.TABSCHEMA = 'DBA'
ORDER BY a.TABSCHEMA, a.TABNAME
FOR READ ONLY WITH UR;

create table DBA.T02 (C1 char(1));

----------------------
-- 1) test grant schema sans avoir donné de grant table => OK

GRANT SELECTIN ON SCHEMA DBA TO USER DBA01;
select * from DBA.T01; -- logged with DB01 => ok

create table DBA.T03 (C1 char(1));
select * from DBA.T03; -- logged with DB01 => ok

-- ==> droit niveaux table ? NON


----------------------

----------------------
-- 2) test grant table T01; grant schema; revoke droit table => OK
REVOKE SELECTIN ON SCHEMA DBA FROM USER DBA01;
grant select on table DBA.T01 TO USER DBA01;

select * from DBA.T01; -- logged with DB01 => ok
select * from DBA.T03; -- logged with DB01 => -551 ok

GRANT SELECTIN ON SCHEMA DBA TO USER DBA01;

select * from DBA.T03; -- logged with DB01 => ok

revoke select on table DBA.T01 from USER DBA01;

select * from DBA.T01; -- logged with DB01 => OK
select * from DBA.T03; -- logged with DB01 => OK

----------------------



-- #21_00 SYSCAT.TABAUTH droits des utilisateurs sur les tables / vues
select GRANTEE, SELECTAUTH S, INSERTAUTH I, UPDATEAUTH U, DELETEAUTH D, substr(TABSCHEMA, 1, 8) SCHEMA, substr(TABNAME, 1, 32) TABNAME
from SYSCAT.TABAUTH
where 1=1
--AND GRANTEE = 'DBA01'
AND GRANTEE like 'DBA%'
order by GRANTEE, TABSCHEMA, TABNAME
;

-----------------------
-- #21_05 SYSCAT.SCHEMAAUTH : SCHEMA authorization / grant schema
-----------------------
select
a.*
from SYSCAT.SCHEMAAUTH A
WHERE 1=1
AND GRANTEE like 'DBA%'
order by a.SCHEMANAME, A.GRANTEE
FOR READ ONLY WITH UR;


select * from DBA.T01;


