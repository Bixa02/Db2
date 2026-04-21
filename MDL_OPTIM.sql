
--------------------------------------------------------------------
-- modèle optimisation requête
--------------------------------------------------------------------
values(
case when to_char(sysdate,'MON')='JAN' then to_number(concat( TO_CHAR(add_months(sysdate,-1), 'YYYY') ,to_char (add_months (sysdate, -1),'mm') )) 
else to_number(concat( TO_CHAR(sysdate, 'YYYY') ,To_CHAR (add_months (sysdate, -1),'mm') )) 
End);
--=> '202002'


select count(*) 
from UKICSTGA.STG_SLT_ODS_LIPS
with ur;
-- 5198 


select count(*) 
from UKICDWHA.SLT_ODS_LIPS_DIM
with ur;
-- 10 751 018 

CALL SYSPROC.ADMIN_CMD ('runstats on table UKICSTGA.STG_SLT_ODS_LIPS with distribution and detailed indexes all');


SELECT * 
FROM SYSIBMADM.DB_HISTORY 
WHERE OPERATION = 'L' 
AND TABNAME = 'R_MAT_SAL_CUS_PRC' 
ORDER BY START_TIME DESC;


-----------------------------------
-- cardinalité tables de la requête
-----------------------------------
SELECT
substr(A.TABNAME,1,30) as TABNAME
,a.TYPE
,a.CARD
,a.stats_time
,a.volatile
,a.npages
,a.fpages
,a.overflow
,substr(a.statistics_profile,1,300) as statistics_profile
from SYSCAT.TABLES A
where 1 = 1
and A.TABSCHEMA = 'UKICDWHA'
and TABNAME in ('SLT_ODS_LIPS_DIM')
ORDER by A.TABSCHEMA, A.TABNAME
FOR FETCH ONLY;

-----------------------------------
-- runstats sur tables de la requête
-----------------------------------
select 
'CALL SYSPROC.ADMIN_CMD (''runstats on table '
--'runstats on table ' 
concat trim(A.TABSCHEMA) concat '.' concat trim(A.TABNAME) 
concat ' with distribution and detailed indexes all'');'
--concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30'');'
FROM  SYSCAT.TABLES A
where 1 = 1
and A.TABSCHEMA = 'LEDM0000'
and TABNAME in ('R_MAT_SAL_CUS_PRC')
ORDER BY 
A.TABSCHEMA, A.TABNAME
for fetch only 
; 
 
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
TABNAME 
,a.COLNAME
,A.COLNO		
,A.COLCARD		
from SYSCAT.COLUMNS A
where 1 = 1 
and TABNAME in ('T_ISTA_INPUT') 
and a.colname in (
'ID_T_INPUT',
'ID_T_STUT_ISTA',
'ID_T_ISTA_INPUT'
)
ORDER by A.TABNAME, A.COLCARD	desc
FOR FETCH ONLY;

SELECT COUNT (DISTINCT ID_T_STUT_ISTA), COUNT( DISTINCT ID_T_INPUT)
FROM FTF02.T_ISTA_INPUT
WITH UR;

SELECT
TABNAME 
,a.COLNAME
,A.COLNO		
,A.COLCARD		
from SYSCAT.COLUMNS A
where 1 = 1 
and TABNAME in ('T_INPUT') 
and a.colname in (
'ID_T_INPUT',
'ID_T_GRP',
'LB_TYPE'
)
ORDER by A.TABNAME, A.COLCARD	desc
FOR FETCH ONLY;

-----------------------------------
-- rechercher index dans l'ordre des colonnes n'est pas selon les cardinalités décroissantes
-- SYSCAT.INDEXES comparaison des FIRSTKEYCARD (limité aux 4 premières colonnes)
-----------------------------------
SELECT
 A.INDSCHEMA
,A.INDNAME
,A.OWNER	
,A.OWNERTYPE	
,A.TABSCHEMA
,A.TABNAME	
,A.COLNAMES
,A.UNIQUERULE	
,A.MADE_UNIQUE
,A.COLCOUNT	
,A.UNIQUE_COLCOUNT	
,A.INDEXTYPE	
,A.ENTRYTYPE	
,A.PCTFREE	
,A.IID	
,A.NLEAF	
,A.NLEVELS
,A.FIRSTKEYCARD	
,A.FIRST2KEYCARD	
,A.FIRST3KEYCARD	
,A.FIRST4KEYCARD	
,A.FULLKEYCARD	
,A.CLUSTERRATIO	
,A.CLUSTERFACTOR
,A.SEQUENTIAL_PAGES
,A.DENSITY
,A.USER_DEFINED	
,A.SYSTEM_REQUIRED
,A.CREATE_TIME	
,A.STATS_TIME	
,A.PAGE_FETCH_PAIRS
,A.MINPCTUSED	
,A.REVERSE_SCANS
,A.INTERNAL_FORMAT	
,A.IESCHEMA
,A.IENAME	
,A.IEARGUMENTS	
,A.INDEX_OBJECTID	
,A.NUMRIDS	
,A.NUMRIDS_DELETED	
,A.NUM_EMPTY_LEAFS	
,A.AVERAGE_RANDOM_FETCH_PAGES
,A.AVERAGE_RANDOM_PAGES
,A.AVERAGE_SEQUENCE_GAP
,A.AVERAGE_SEQUENCE_FETCH_GAP
,A.AVERAGE_SEQUENCE_PAGES
,A.AVERAGE_SEQUENCE_FETCH_PAGES
,A.TBSPACEID
,A.LEVEL2PCTFREE
,A.PAGESPLIT	
,A.AVGPARTITION_CLUSTERRATIO
,A.AVGPARTITION_CLUSTERFACTOR
,A.AVGPARTITION_PAGE_FETCH_PAIRS
,A.DATAPARTITION_CLUSTERFACTOR
,A.INDCARD
,A.OS_PTR_SIZE
,A.DEFINER
,A.REMARKS
FROM SYSCAT.INDEXES A
WHERE 1=1
--AND TABSCHEMA LIKE 'MONTH%'
AND A.TABNAME =  'TPGEAFF'
-- on accepte un rapport 2 entre coln et col à droite
AND (
(A.FIRST2KEYCARD <> -1
AND 2 * A.FIRSTKEYCARD < A.FIRST2KEYCARD)
OR 
(A.FIRST3KEYCARD <> -1
AND 2 * A.FIRSTKEYCARD < A.FIRST3KEYCARD)
OR 
(A.FIRST4KEYCARD <> -1
AND 2 * A.FIRSTKEYCARD < A.FIRST4KEYCARD)
OR 
(A.FIRST2KEYCARD <> -1 AND A.FIRST3KEYCARD <> -1
AND 2 * A.FIRST2KEYCARD < A.FIRST3KEYCARD)
OR 
(A.FIRST2KEYCARD <> -1 AND A.FIRST4KEYCARD <> -1
AND 2 * A.FIRST2KEYCARD < A.FIRST4KEYCARD)
OR 
(A.FIRST3KEYCARD <> -1 AND A.FIRST4KEYCARD <> -1
AND 2 * A.FIRST3KEYCARD < A.FIRST4KEYCARD)
)
ORDER BY A.TABSCHEMA, A.TABNAME,  A.INDNAME 
WITH UR
;

-----------------------------------
-- §05_03 SYSCAT.INDEXES colonnes index pas par cardinalité décroissante 
-- comparaison des FIRSTKEYCARD (limité aux 4 premières colonnes)
-----------------------------------
WITH B (RAPPORT) -- rapport accepté entre coln et col à droite
AS (VALUES (100))
SELECT
 A.INDSCHEMA
,A.INDNAME
,A.OWNER	
,A.OWNERTYPE	
,A.TABSCHEMA
,A.TABNAME	
,A.COLNAMES
,A.UNIQUERULE	
,A.MADE_UNIQUE
,A.COLCOUNT	
,A.UNIQUE_COLCOUNT	
,A.INDEXTYPE	
,A.ENTRYTYPE	
,A.PCTFREE	
,A.IID	
,A.NLEAF	
,A.NLEVELS
,A.FIRSTKEYCARD	
,A.FIRST2KEYCARD	
,A.FIRST3KEYCARD	
,A.FIRST4KEYCARD	
,A.FULLKEYCARD	
,A.CLUSTERRATIO	
,A.CLUSTERFACTOR
,A.SEQUENTIAL_PAGES
,A.DENSITY
,A.USER_DEFINED	
,A.SYSTEM_REQUIRED
,A.CREATE_TIME	
,A.STATS_TIME	
,A.PAGE_FETCH_PAIRS
,A.MINPCTUSED	
,A.REVERSE_SCANS
,A.INTERNAL_FORMAT	
,A.IESCHEMA
,A.IENAME	
,A.IEARGUMENTS	
,A.INDEX_OBJECTID	
,A.NUMRIDS	
,A.NUMRIDS_DELETED	
,A.NUM_EMPTY_LEAFS	
,A.AVERAGE_RANDOM_FETCH_PAGES
,A.AVERAGE_RANDOM_PAGES
,A.AVERAGE_SEQUENCE_GAP
,A.AVERAGE_SEQUENCE_FETCH_GAP
,A.AVERAGE_SEQUENCE_PAGES
,A.AVERAGE_SEQUENCE_FETCH_PAGES
,A.TBSPACEID
,A.LEVEL2PCTFREE
,A.PAGESPLIT	
,A.AVGPARTITION_CLUSTERRATIO
,A.AVGPARTITION_CLUSTERFACTOR
,A.AVGPARTITION_PAGE_FETCH_PAIRS
,A.DATAPARTITION_CLUSTERFACTOR
,A.INDCARD
,A.OS_PTR_SIZE
,A.DEFINER
,A.REMARKS
,B.RAPPORT
FROM SYSCAT.INDEXES A, B
WHERE 1=1
AND TABSCHEMA NOT IN ('SYSIBM', 'SYSTOOLS')
-- AND TABSCHEMA LIKE 'MONTH%'
-- AND A.TABNAME =  'TPGEAFF'
AND (
(A.FIRST2KEYCARD <> -1
AND RAPPORT * A.FIRSTKEYCARD < A.FIRST2KEYCARD)
OR 
(A.FIRST3KEYCARD <> -1
AND RAPPORT * A.FIRSTKEYCARD < A.FIRST3KEYCARD)
OR 
(A.FIRST4KEYCARD <> -1
AND RAPPORT * A.FIRSTKEYCARD < A.FIRST4KEYCARD)
OR 
(A.FIRST2KEYCARD <> -1 AND A.FIRST3KEYCARD <> -1
AND RAPPORT * A.FIRST2KEYCARD < A.FIRST3KEYCARD)
OR 
(A.FIRST2KEYCARD <> -1 AND A.FIRST4KEYCARD <> -1
AND RAPPORT * A.FIRST2KEYCARD < A.FIRST4KEYCARD)
OR 
(A.FIRST3KEYCARD <> -1 AND A.FIRST4KEYCARD <> -1
AND RAPPORT * A.FIRST3KEYCARD < A.FIRST4KEYCARD)
)
ORDER BY A.TABSCHEMA, A.TABNAME, A.INDNAME 
WITH UR
;

-----------------------------------
-- §05_29 SYSCAT.INDEXES * SYSCAT.TABLES Tables avec index dans un autre schéma
-----------------------------------
SELECT DISTINCT A.TABSCHEMA, A.TABNAME, A.INDNAME, A.INDSCHEMA, A.INDEXTYPE, A.COLNAMES, A.IENAME, A.REMARKS  
FROM SYSCAT.INDEXES A
INNER JOIN  SYSCAT.TABLES B ON (
A.TABNAME = B.TABNAME 
AND A.TABSCHEMA = B.TABSCHEMA )
WHERE 1 = 1 
AND B.TYPE IN ('T','S')
AND B.TABSCHEMA <> 'SYSTOOLS' 
-- AND B.TABNAME='ACACTDESC'
-- AND B.TABSCHEMA='VEN6EXPL' 
AND A.TABSCHEMA <> A.INDSCHEMA
ORDER BY A.TABSCHEMA, A.TABNAME
FOR FETCH ONLY;


-----------------------------------
-- §05_28 SYSCAT.INDEXES * SYSCAT.TABLES Tables applicatives sans index
-----------------------------------
SELECT B.TABSCHEMA, B.TABNAME, B.TYPE, B.CARD   
FROM SYSCAT.TABLES B 
WHERE NOT EXISTS (
SELECT 1 FROM SYSCAT.INDEXES A 
WHERE 
A.TABNAME = B.TABNAME 
AND A.TABSCHEMA = B.TABSCHEMA )
AND B.TYPE IN ('T','S') 
AND B.TABSCHEMA <> 'SYSTOOLS'
and B.TABNAME not like 'EXPLAIN%' and B.TABNAME not like 'ADVISE%'
-- AND B.TABNAME='ACACTDESC'
-- AND B.TABSCHEMA='CMWSYS' 
--ORDER BY B.TABSCHEMA, B.TABNAME
ORDER BY B.CARD DESC, B.TABSCHEMA, B.TABNAME
WITH UR FOR FETCH ONLY;

---------------------------
-- modèle create index
---------------------------
DROP INDEX USER1.DM_SYSOBJECT_S_IDX01;
CREATE INDEX USER1.DM_SYSOBJECT_S_IDX01 ON USER1.DM_SYSOBJECT_S 
("R_CREATION_DATE" ASC)
COLLECT SAMPLED DETAILED STATISTICS;
COMMENT ON INDEX USER1.DM_SYSOBJECT_S_IDX01 IS 'Index de perf cf E008'; 

---------------------------
-- modèle db2exfmt
---------------------------
-- db2 set current explain mode yes;time db2 -tvf rq01.sql> /dev/null;db2 set current explain mode no;db2exfmt -1 -d WMSARCH -o rq01_01.exfmt





