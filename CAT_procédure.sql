
SELECT rtrim(char(integer(nextseq(0)))) FROM SIEBEL.S_SSA_ID;

-- procédures
SELECT 
 ROUTINESCHEMA,
 ROUTINENAME,
 ROUTINETYPE,
 SPECIFICNAME,
 ROUTINEID,
 ORIGIN,
 FUNCTIONTYPE,
 PARM_COUNT,
 LANGUAGE,
 FENCED,
 SQL_DATA_ACCESS,
 VALID,
 CREATE_TIME,
 ALTER_TIME,
 TEXT_BODY_OFFSET,
 TEXT,
 REMARKS
FROM SYSCAT.ROUTINES
Where 1=1
--AND ROUTINESCHEMA not like 'SYS%'
AND ROUTINENAME like 'DATA_MIG%'
--AND ROUTINENAME = 'DB2_EPM_PS_CURRENCY_CD_TBL'
--AND ROUTINETYPE ='P'
--AND TEXT like '%PS_SG_MRC_GLB_E00%'
ORDER BY ROUTINESCHEMA, ROUTINENAME
WITH UR FOR FETCH ONLY;


-- procédures
SELECT *
 FROM SYSCAT.ROUTINES
Where 1=1
AND TEXT like '%PS_SGM_MANDAT_TMP%'
WITH UR FOR FETCH ONLY;


-----------------
SELECT
 GRANTOR
--,GRANTORTYPE	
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
 and SPECIFICNAME = (select SPECIFICNAME FROM SYSCAT.ROUTINES WHERE ROUTINENAME = 'PROC_SG_TSE_117_FID')
-- and SPECIFICNAME = 'SQL080104144342500'
and SCHEMA = 'PPSSYS'
ORDER BY SPECIFICNAME
FOR FETCH ONLY;

-------------------------------------------------------
-- §24_05 SYSCAT.ROUTINES / génération GRANT EXECUTE
-------------------------------------------------------
SELECT
-- A.ROUTINESCHEMA ,B.ROUTINENAME
'SELECT GRANT EXECUTE ON FUNCTION ' 
concat trim(A.ROUTINESCHEMA) concat '.' concat A.ROUTINENAME concat 'TO PUBLIC;'
FROM SYSCAT.ROUTINES A
where 1=1
and A.ROUTINESCHEMA not in ('SYSPROC', 'SYSIBM')
and A.ROUTINESCHEMA = 'SIEBEL'
AND A.ROUTINETYPE = 'F'	
ORDER BY A.ROUTINESCHEMA, A.ROUTINENAME
FOR FETCH ONLY;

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


grant execute on function SIEBEL.NEXTSEq to db2crm;

------------------
SELECT 
 ROUTINESCHEMA,
 ROUTINENAME,
 ROUTINETYPE,
 SPECIFICNAME,
 ROUTINEID,
 ORIGIN,
 FUNCTIONTYPE,
 PARM_COUNT,
 LANGUAGE,
 FENCED,
 SQL_DATA_ACCESS,
 VALID,
 CREATE_TIME,
 ALTER_TIME,
 TEXT_BODY_OFFSET,
 TEXT,
 REMARKS
FROM SYSCAT.ROUTINES
Where 1=1
AND ROUTINESCHEMA not like 'SYS%'
--AND ROUTINENAME like '%123%'
--AND ROUTINENAME = 'PROC_SG_TSE_117_FID'
--AND ROUTINETYPE ='P'
--AND TEXT like '%PS_SG_MRC_GLB_E00%'
WITH UR FOR FETCH ONLY;


-------------------------------------------------------------------------------------
-- procedure samples
-------------------------------------------------------------------------------------
------------------------------
-- 01 call runstats in a procedure
------------------------------

drop TABLE DBA.TAB10;
create TABLE DBA.TAB10 (col1 char(1));
insert into  DBA.TAB10 values('A'),('B'); 

select * from DBA.TAB10;

call admin_cmd('RUNSTATS ON TABLE DBA.TAB10 WITH DISTRIBUTION AND DETAILED INDEX ALL');

select card
from syscat.tables 
where tabschema = 'DBA' and tabname = 'TAB10'; 

call DBA.TEST01();

DROP procedure DBA.TEST01;
--#SET TERMINATOR @
CREATE or replace PROCEDURE DBA.TEST01( )
result sets 1
specific TEST01
LANGUAGE SQL
P1:
BEGIN
    call admin_cmd('RUNSTATS ON TABLE DBA.TAB10 WITH DISTRIBUTION AND DETAILED INDEX ALL');
END P1
@






