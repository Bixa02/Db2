-------------------------------------------------------
-- §110 jeu essai creation table avec colonnes correlees pour test explain
-- 2017-12-14
-------------------------------------------------------
--#SET TERMINATOR ;
DROP TABLE DBA.TAB110;
CREATE TABLE DBA.TAB110 (
 C1 INTEGER   -- int croissant
,DAY CHAR(2)
,MONTH CHAR(2)
,YEAR CHAR(4) 
,DATE CHAR(10) 
,DATE_ALL TIMESTAMP 
,C3 VARCHAR(50) -- char aléatoire
)
IN DBA;
COMMENT ON TABLE DBA.TAB110 IS 'table de test colonnes corellees';

-- timestamp aléatoire
-- current timestamp - (0 à 5) ans - (0 à 11) mois - (0 à 30) jours 
VALUES (current timestamp - INT(5*RAND()) years - INT(11*RAND()) months - INT(30*RAND()) days );

CREATE INDEX DBA.IX01 ON DBA.TAB110 (C1 ASC) CLUSTER;
--CREATE INDEX DBA.IX02 ON DBA.TAB110 (C2 ASC) CLUSTER;

DELETE FROM DBA.TAB110;
--#SET TERMINATOR @
BEGIN ATOMIC
declare i int;
declare nblig int; 
set i = 0;
set nblig = 1E4;
WHILE i < nblig DO 
-- insert C2 aléatoire  0 <= C2 <= nblig
INSERT INTO DBA.TAB110(C1,DATE_ALL,C3) VALUES(i, current timestamp - INT(5*RAND()) years - INT(11*RAND()) months - INT(30*RAND()) days, substr (hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()), 1,INT(50*RAND()))); 
-- MAJ colonnes basees sur timestamp aléatoire
UPDATE DBA.TAB110
   SET YEAR = year(date_all), MONTH =  substr(date_all,6,2), DAY =  substr(date_all,9,2), DATE = substr(date_all,1,10)
   WHERE C1=i; 
SET i=i+1; 
END WHILE;
END@
--#SET TERMINATOR ;

-----------------------
-- §04_01 SYSCAT.COLUMNS colonnes principales / cardinalité colonnes / filter factor
-- cardinalité colonne pour choisir index / voir sélectivité critère
-- filter factor explain: nb lig retenues par sélection / nb lig tot 
-- si sélection ( = valeur) => 1 / nb valeurs différentes
-- 1:toutes lignes retenues 0:aucune => meilleure sélection si filter factor proche de 0
-----------------------
SELECT
 substr(a.TABSCHEMA, 1, 15) as TABSCHEMA
,substr(a.TABNAME, 1, 30) as TABNAME
,substr(a.COLNAME, 1, 15) as COLNAME
,A.COLNO
,A.COLCARD -- nb valeur <>
,b.CARD	
,CASE when b.CARD = 0 -- éviter / 0
  then null
  else 1.00 / A.COLCARD
END AS FILTER_FACTOR
from SYSCAT.COLUMNS A
INNER JOIN SYSCAT.TABLES B ON (a.TABSCHEMA = b.TABSCHEMA and a.TABNAME = b.TABNAME )
where 1 = 1 
and a.TABSCHEMA = 'DBA'
and A.TABNAME IN ('TAB110')
--AND COLNAME IN ('DAT_SITU', 'CLASS_PD_N3', 'NOM_FIC_ENTR_MOTEUR', 'COD_EVT', 'OP_EVT_INCID')
ORDER by a.TABSCHEMA, a.TABNAME, a.COLNAME
FOR FETCH ONLY;

SELECT
 A.NAME
,A.VALUE
,A.VALUE_FLAGS
,A.DEFERRED_VALUE
,A.DEFERRED_VALUE_FLAGS
,A.DATATYPE
,A.DBPARTITIONNUM
FROM SYSIBMADM.DBCFG A
WHERE 1=1
AND NAME IN ('num_freqvalues', 'num_quantiles') -- paramètres échantillonage RUNSTATS
ORDER BY A.NAME, A.DBPARTITIONNUM 
FOR FETCH ONLY
;
-- db2 update db cfg using num_freqvalues 20 num_quantiles 50 immediate
-- db2 update db cfg using num_freqvalues 10 num_quantiles 20 immediate


-----------------------------------------------------
-- §04D_10 SYSCAT.COLDIST / distribution des colonnes
-- Each row represents the nth most frequent value of some column, or the nth quantile (cumulative distribution) value of the column. 
-- Applies to columns of real tables only (not views). No statistics are recorded for inherited columns of typed tables.
-- n'apparaissent que les tables qui ont des stats détaillées
-----------------------------------------------------
-- CALL SYSPROC.ADMIN_CMD ('RUNSTATS ON TABLE ENTR.ACCOUNT_C8 WITH DISTRIBUTION AND DETAILED INDEXES ALL');
-----------------------------------------------------
-- 
-- TABSCHEMA	Schema name of the table to which the statistics apply.
-- TABNAME		Unqualified name of the table to which the statistics apply.
-- COLNAME		Name of the column to which the statistics apply.
-- TYPE	
--   F = Frequency value
--   Q = Quantile value
-- SEQNO	   If TYPE = 'F', n in this column identifies the nth most frequent value. 
--             If TYPE = 'Q', n in this column identifies the nth quantile value.
-- COLVALUE	   Data value as a character literal or a null value.
-- VALCOUNT	   if TYPE = 'F', VALCOUNT is the number of occurrences of COLVALUE in the column. 
--             If TYPE = 'Q', VALCOUNT is the number of rows whose value is less than or equal to COLVALUE.
-- DISTCOUNT   if TYPE = 'Q', this column records the number of distinct values that are less than or equal to COLVALUE (the null value if unavailable).
--             DISTCOUNT is collected only for columns that are the first key column in an index.
-----------------------------------------------------
SELECT 
 A.TABSCHEMA
,A.TABNAME	
,A.COLNAME	
,A.TYPE	
,A.SEQNO	
,A.COLVALUE
,A.VALCOUNT	
,A.DISTCOUNT
FROM SYSCAT.COLDIST A
WHERE 1=1 
AND a.TABSCHEMA = 'DBA' 
and A.TABNAME = 'TAB110'
--and a.COLNAME = 'CLE_FLUX_OPER' --'CLE_TIERS_PRINCP_PREST_RESTIT' 
ORDER BY a.TABSCHEMA, A.TABNAME, A.COLNAME ,A.TYPE, A.SEQNO	
WITH UR FOR FETCH ONLY;


-- 1) pas d'index, avec runstat normal
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB110 with distribution and detailed indexes all');
-- comparer plan 
-- acces rq01.sql DATE et rq02.sql DAY MONTH YEAR DATE
-- db2 set current explain mode yes;db2 -tvf rq01.sql> /dev/null;db2exfmt -1 -d WMSARCH -o rq01_01.exfmt
-- db2 set current explain mode yes;db2 -tvf rq02.sql> /dev/null;db2exfmt -1 -d WMSARCH -o rq02_01.exfmt
-- rq01 estimated 6 rq02 estimated 0.003

-- 2) pas d'index, avec runstat colonnes groupées
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB110 on all columns and columns ((DAY,MONTH,YEAR,DATE)) with distribution and detailed indexes all');
-- comparer plan 
-- acces rq01.sql DATE et rq02.sql DAY MONTH YEAR DATE
-- rq01 estimated 6 rq02 estimated 6 => attendu, cardinalité corrigée
-- db2 set current explain mode yes;db2 -tvf rq01.sql> /dev/null;db2 set current explain mode no;db2exfmt -1 -d WMSARCH -o rq01_02.exfmt
-- db2 set current explain mode yes;db2 -tvf rq02.sql> /dev/null;db2 set current explain mode no;db2exfmt -1 -d WMSARCH -o rq02_02.exfmt

-- 3) pas d'index, avec runstat colonnes groupées seulement 2 colonnes DAY,DATE
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.TAB110 on all columns and columns ((DAY,DATE)) with distribution and detailed indexes all');
-- comparer plan 
-- acces rq01.sql DATE et rq02.sql DAY MONTH YEAR DATE
-- rq01 estimated 6 rq02 estimated  0.1 => attendu, cardinalité partiellement corrigée
-- db2 set current explain mode yes;db2 -tvf rq01.sql> /dev/null;db2 set current explain mode no;db2exfmt -1 -d WMSARCH -o rq01_03.exfmt
-- db2 set current explain mode yes;db2 -tvf rq02.sql> /dev/null;db2 set current explain mode no;db2exfmt -1 -d WMSARCH -o rq02_03.exfmt

-- rq01.sql
Select *
FROM DBA.TAB110
WHERE 1=1
AND DATE = '2015-04-27' 
;
-- rq02.sql
Select *
FROM DBA.TAB110
WHERE 1=1
AND DATE = '2015-04-27'
AND DAY = '27'
AND MONTH = '04'
AND YEAR = '2015'
;


