--- créer sous UCMW
DROP TABLE DBA.TAB03;
DROP TABLE DBA."TAB03AAWFUzo";

CREATE TABLE DBA.TAB03 ( COL1 SMALLINT, COL2 CHAR(1))
IN DBA_TBS;

INSERT INTO DBA.TAB03 VALUES (1, 'A'), (2, 'B') ;

-- création index MDC => sur COL2
CALL SYSPROC.ADMIN_MOVE_TABLE('DBA', 'TAB03', '', '', '', 'COL2', '', '', '', '', 'MOVE');

-- suppression index MDC
CALL SYSPROC.ADMIN_MOVE_TABLE('DBA', 'TAB03', '', '', '', NULL, '', '', '', '', 'MOVE');

-- partitionnement sur COL1
CALL SYSPROC.ADMIN_MOVE_TABLE('DBA', 'TAB03', '', '', '', '', 'COL1', '', '', '', 'MOVE');

-- partitionnement via load sur COL1
CALL SYSPROC.ADMIN_MOVE_TABLE('CMWSYS', 'CMWD_POSITION_TIERS_POSITION', '', '', '', '', 'CLE_TIERS', '', '', 'COPY_USE_LOAD', 'MOVE');

-- UFQW arreté, reprendre
CALL SYSPROC.ADMIN_MOVE_TABLE('FQWSYS', 'FMW_FIDE_COMPTE_POINTS', '', '', '', '', 'NO_CONTRT_CPTE_PT', '', '', 'COPY_USE_LOAD', 'MOVE');
-- si plantage (ex manque de place dans TBS) suppression des tables de copie
--CALL SYSPROC.ADMIN_MOVE_TABLE('FQWSYS', 'FMW_FIDE_COMPTE_POINTS', '', '', 'CANCEL');

------------------

-- supress datapartition 
CALL SYSPROC.ADMIN_MOVE_TABLE('DBA', 'TAB03', '', '', '', '', NULL, '', '', '', 'MOVE');

-- changement de TBS (renseigner les 3)
CALL SYSPROC.ADMIN_MOVE_TABLE('DBA', 'TAB03', 'DIM2POS_DA16DN01', 'DIM2POS_DA16DN01', 'DIM2POS_DA16DN01', '', '', '', '', '', 'MOVE');
CALL SYSPROC.ADMIN_MOVE_TABLE('DBA', 'TAB03', 'DBA_TBS', 'DBA_TBS', 'DBA_TBS', '', '', '', '', '', 'MOVE');

-- transformation en table MDC => sur COL2 / en gardant une copie de la table => "TAB03AAWFUzo"
CALL SYSPROC.ADMIN_MOVE_TABLE('DBA', 'TAB03', '', '', '', 'COL2', '', '', '', 'KEEP', 'MOVE');

-- suppression oragansation MDC => sur COL2 / avec load
CALL SYSPROC.ADMIN_MOVE_TABLE('DBA', 'TAB03', '', '', '', NULL, '', '', '', 'COPY_USE_LOAD', 'MOVE');


-- db2 "CALL SYSPROC.ADMIN_MOVE_TABLE('DBA', 'TAB01', '', '', '', 'COL2', '', '', '', '', 'MOVE')"

--#SET TERMINATOR @
begin atomic 
declare i int; set i = 0; while ( i < 100000 ) do set i = i + 1; insert into DBA.TAB01 values(i, 'A'); end while; 
end@
--#SET TERMINATOR ;

-- db2 "begin atomic declare i int; set i = 0; while ( i < 100000 ) do set i = i + 1; insert into a values(i); end while; end"

-- suivi avancement du move table
SELECT * FROM SYSTOOLS.ADMIN_MOVE_TABLE 
WHERE 1=1 
--AND TABNAME = 'FMW_FIDE_COMPTE_POINTS'
WITH UR; 

SELECT count(*)  FROM FQWSYS.FMW_FIDE_COMPTE_POINTS WITH UR;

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

