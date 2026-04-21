-------------------------------
-- changement de tablespace
------------------------------- 
DROP TABLE DBA.TAB01;

CREATE TABLE DBA.TAB01 ( COL1 SMALLINT, COL2 CHAR(1));
INSERT INTO DBA.TAB01 VALUES (1, 'A'), (2, 'B') ;

CALL SYSPROC.ADMIN_MOVE_TABLE('DBA', 'S32KMWSD', 'S32KMWSI', 'S32KMWSD', '', '', '', '', '', '', 'MOVE');

--- créer sous UCMW
DROP TABLE DBA.TAB01;

CREATE TABLE DBA.TAB01 ( COL1 INTEGER, COL2 CHAR(1))
--IN DBA_TBS
;

INSERT INTO DBA.TAB01 VALUES (1, 'A'), (2, 'B') ;

-------------------------------
-- changement data partition
------------------------------- 
CALL SYSPROC.ADMIN_MOVE_TABLE('DBA', 'TAB01', 'DBA_TBS', '', '', 'COL2', '', '', '', '', 'MOVE');

db2 "CALL SYSPROC.ADMIN_MOVE_TABLE('DBA', 'TAB01', 'DBA_TBS', '', '', 'COL2', '', '', '', '', 'MOVE')"

--#SET TERMINATOR @
begin atomic 
declare i int; set i = 0; while ( i < 100000 ) do set i = i + 1; insert into DBA.TAB01 values(i, 'A'); end while; 
end@
--#SET TERMINATOR ;

-- db2 "begin atomic declare i int; set i = 0; while ( i < 100000 ) do set i = i + 1; insert into a values(i); end while; end"


-------------------------------
-- changement database partition
------------------------------- 
-- suppress database partition


DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 ( 
 C1 SMALLINT NOT NULL 
,C2 SMALLINT
,TS1 TIMESTAMP)
DISTRIBUTE BY HASH(C2)   
IN DBA_D INDEX IN DBA_I
COMPRESS YES;
COMMENT ON TABLE DBA.TAB01 IS 'test Pascal DABADIE';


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

               
CALL SYSPROC.ADMIN_MOVE_TABLE('DBA', 'TAB01', '', '', '', '', NULL, '', '', '', 'MOVE');


-- suivi avancement du move table ---------------------------
SELECT * FROM SYSTOOLS.ADMIN_MOVE_TABLE WITH UR; 

SELECT * FROM DBA.TAB01 WITH UR;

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
------------------------------

CALL SYSPROC.ADMIN_MOVE_TABLE('SIEBEL', 'S_EMP_PER', 'SIEBEL_TS_DATA_32K', 'SIEBEL_TS_INDX01', 'SIEBEL_TS_DATA_32K', '', '', '', '', '', 'MOVE');

CALL SYSPROC.ADMIN_MOVE_TABLE('SIEBEL', 'S_OPTY_BU', 'TS_OPTY_BU_16K', 'IX_OPTY_BU', 'TS_OPTY_BU_16K', '', '', '', '', '', 'MOVE');

CALL SYSPROC.ADMIN_MOVE_TABLE('SIEBEL', 'S_ORG_BU', 'TS_ORG_BU_16K', 'IX_ORG_BU', 'TS_ORG_BU_16K', '', '', '', '', '', 'MOVE');

CALL SYSPROC.ADMIN_MOVE_TABLE('SIEBEL', 'S_QUOTE_ITEM', 'TS_QUOTE_ITEM_32K', 'IX_QUOTE_ITEM', 'TS_QUOTE_ITEM_32K', '', '', '', '', '', 'MOVE');

select * from syscat.tables where tbspace in ('TS_OPTY_BU', 'TS_ORG_BU', 'TS_QUOTE_ITEM');









