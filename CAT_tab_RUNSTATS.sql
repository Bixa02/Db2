-----------------------------------------------------
-- §110_40_10 PD_GET_DIAG_HIST / historique runstat réduit
-----------------------------------------------------
select pid, tid,
  substr(eventtype, 1, 10) as eventtype,
  substr(objtype, 1, 30) as objtype,
  substr(objname_qualifier, 1, 20) as objschema,
  substr(objname, 1, 10) as objname,
  substr(first_eventqualifier, 1, 26) as event1,
  substr(second_eventqualifiertype, 1, 2) as event2_type,
  substr(second_eventqualifier, 1, 20) as event2,
  substr(third_eventqualifiertype, 1, 6) as event3_type,
  substr(third_eventqualifier, 1, 15) as event3,
  substr(eventstate, 1, 20) as eventstate
from table(sysproc.pd_get_diag_hist 
  ('optstats', 'EX', 'NONE', 
    current_timestamp - 10 day, cast(null as timestamp))) as sl     
WHERE 1=1
and eventstate = 'success'     
and objname = 'F_FNC_ACC_DOC'
--and second_eventqualifier <> 'User' -- pas lancé par commande runstat
order by timestamp(varchar(substr(first_eventqualifier, 1, 26), 26)) desc
;

--------------------------------------------------------------------------
-- §01_60 9.7 SYSCAT.TABLES * SYSIBMADM.DB_HISTORY recherche de load ou reorg non suivi de runstat
--        en ne gardant que la dernière opération postérieure aux stats
--------------------------------------------------------------------------                
SELECT  
 a.TABSCHEMA 
,a.TABNAME
,B.OPERATION
,a.STATS_TIME
,substr(a.STATS_TIME,1,4) --|| substr(a.STATS_TIME,6,2)  || substr(a.STATS_TIME,9,2)  || substr(a.STATS_TIME,12,2) || substr(a.STATS_TIME,15,2)  || substr(a.STATS_TIME,18,2) AS STATS_TIME_C14 
,B.START_TIME
,B.END_TIME
,a.LASTUSED -- 9.7
,a.CARD
FROM SYSCAT.TABLES a
INNER JOIN SYSIBMADM.DB_HISTORY B ON 
A.TABSCHEMA = B.TABSCHEMA
AND A.TABNAME =  B.TABNAME 
WHERE 1=1 
AND B.OPERATION in ('L', 'G') --  'L' Load 'G' Reorganize table
--AND a.TABSCHEMA in ('MONTH07', 'MONTH08') 
--AND a.TABNAME like  '%PNB%'
-- fin load > stat
--AND B.END_TIME > substr(a.STATS_TIME,1,4) || substr(a.STATS_TIME,6,2)  || substr(a.STATS_TIME,9,2)  || substr(a.STATS_TIME,12,2) || substr(a.STATS_TIME,15,2)  || substr(a.STATS_TIME,18,2)
and a.type = 'T'
--        en ne gardant que la dernière opération postérieure aux stats
AND B.END_TIME = ( SELECT max(C.END_TIME)
FROM SYSIBMADM.DB_HISTORY C
WHERE
B.TABSCHEMA = C.TABSCHEMA
AND B.TABNAME = C.TABNAME
AND B.OPERATION = C.OPERATION 
)
ORDER BY  
a.TABSCHEMA, a.TABNAME, B.END_TIME desc
for fetch only with ur;


-- date des derniers runstat --------------------------------------------
SELECT  
a.TABSCHEMA, 
a.TABNAME,
a.CREATE_TIME,
--a.ALTER_TIME,
--a.INVALIDATE_TIME,
a.STATS_TIME,
a.LASTUSED, -- 9.7
a.CARD
FROM SYSCAT.TABLES a
WHERE 1=1 
AND a.TABSCHEMA NOT IN ('SYSIBM', 'SYSTOOLS')
AND a.TABSCHEMA in ('SLTDATA') 
--AND a.TABNAME like  '%PNB%'
--AND TABNAME in ('WORKFLOW_CONTEXT', 'CORRELATION_SET', 'DOCUMENT') 
--AND a.TABNAME like 'CMWT_PARAMETRE_MSTR__C_TIERS'
AND a.TABNAME NOT LIKE 'EXPLAIN%'
AND a.TABNAME NOT LIKE 'ADVISE%' 
and a.TABNAME = 'MCHB'
-- and REMARKS LIKE '%[___]%' -- n° livraison SG
and a.type = 'T'
ORDER BY  
--a.TABSCHEMA, TABNAME, a.CREATE_TIME desc
a.STATS_TIME
 for fetch only with ur;

select count(*) from SLTDATA.MCHB with UR;  


SELECT  
*
FROM SYSCAT.TABLES a
WHERE 1=1 
--AND TABNAME in ('WORKFLOW_CONTEXT', 'CORRELATION_SET', 'DOCUMENT') 
and a.type = 'T'
ORDER BY  
--a.TABSCHEMA, TABNAME, a.CREATE_TIME desc
a.STATS_TIME
 for fetch only with ur;


-----------------------------------
-- §05_04 SYSCAT.INDEXES statistics
-- COLLECTSTATISTICS	CHAR (1)	 	Specifies how statistics were collected at index creation time.
--   D = Collect detailed index statistics
--   S = Collect sampled detailed index statistics
--   Y = Collect basic index statistics
--   Blank = Do not collect index statistics
-----------------------------------
SELECT
 A.INDSCHEMA
,A.INDNAME
,A.OWNER	
,A.OWNERTYPE	
,A.TABSCHEMA
,A.TABNAME	
,A.CREATE_TIME	
,A.STATS_TIME	
--,A.COLLECTSTATISTICS
,A.DEFINER
FROM SYSCAT.INDEXES A
WHERE 1=1
AND a.TABSCHEMA in ('SLTDATA') 
--AND TABSCHEMA LIKE 'MONTH%'
and a.TABNAME = 'MCHB'
ORDER BY TABNAME, TABSCHEMA, INDNAME 
for fetch only WITH UR
;

 -----------------------------------------------------------------------
-- runstats via ADMIN_CMD, en ligne, impact limités, sur toute la base
-- ex:  CALL SYSPROC.ADMIN_CMD ('runstats on table URDXX001.CONTROL_BIGBROTHER with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30');
-----------------------------------------------------------------------
select 'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30'');'
from SYSCAT.TABLES a
where 1 = 1
and type = 'T'
AND ( -- stat jamais passée ou de plus d'1 jour
    STATS_TIME IS NULL 
 OR a.STATS_TIME < current timestamp - 1 day
  )
AND TABNAME NOT LIKE 'EXPLAIN%'
AND TABNAME NOT LIKE 'ADVISE%' 
AND TABNAME in (
'R_TGK_ALT_CUS_ELM_NOD_LNK'
,'R_TGK_ALT_CUS_NOD_HIE'
,'R_TGK_ALT_ITN_ORD_ELM_NOD_LNK'
,'R_TGK_ALT_ITN_ORD_NOD_HIE'
,'R_TGK_ALT_PDT_ELM_NOD_LNK'
,'R_TGK_ALT_PDT_NOD_HIE'
) 
ORDER BY a.TABSCHEMA, a.TABNAME
for fetch only with ur;

-----------------------------------------------------------------------
-- §500_50 20 GENERATION RUNSTAT tables avec CALL SYSPROC.ADMIN_CMD impact limité, sur toute la base, avec échantillonage pour grosses tables
-----------------------------------------------------------------------
SELECT                                                          
CASE 
 when a.card >= 1E7  -- 10 %                                 
 then
   'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
    concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS TABLESAMPLE BERNOULLI (10) UTIL_IMPACT_PRIORITY 30 '');'
 when a.card >= 1E6 and a.card < 1E7   -- 30 %
 then
   'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
    concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS TABLESAMPLE BERNOULLI (30) UTIL_IMPACT_PRIORITY 30'');'
 else -- 100 %
   'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
    concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30'');'
  end as runstat                                              
from SYSCAT.TABLES a
where 1 = 1
and type = 'T'
AND ( 
    STATS_TIME IS NULL 
 OR a.STATS_TIME < current timestamp - 1 day
  )
--AND TABNAME in ('WORKFLOW_CONTEXT', 'CORRELATION_SET', 'DOCUMENT') 
ORDER BY a.TABSCHEMA, a.TABNAME
for fetch only with ur;


---- si trop long via datastudio, lancer en mode commande 
select 'runstats on table ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS UTIL_IMPACT_PRIORITY 30;'
from SYSCAT.TABLES a
where 1 = 1
and type = 'T'
--AND TABNAME LIKE 'TEE4%'
ORDER BY a.TABSCHEMA, a.TABNAME
for fetch only with ur;

-- db2 -txf runstatgen.sql > runstat.sql 
-- time db2 -tvf runstat.sql > runstat.log

-----------------------------------------------------------------------
-- $500_50 GENERATION RUNSTAT tables 
-- runstats on table <schema>.<table> with distribution and detailed indexes all;
-----------------------------------------------------------------------
-- Règles
-- stat jamais passées
-- ou card stat = 0 et pas passée aujourd'hui
-- ou date stat = date création table
-- date stat antérieure 2 mois et pas schéma MONTH*
-- date stat antérieure 3 ans et schéma MONTH*
-----------------------------------------------------------------------
-- F500_50_RUNSTATS.sql
-- db2 -txf F500_50_RUNSTATS.sql | tee F500_50_RUNSTATS.db2 
-- db2 -tvf F500_50_RUNSTATS.db2 | tee F500_50_RUNSTATS.log
select 'runstats on table ' concat trim(TABSCHEMA) concat '.' concat trim(a.TABNAME) concat ' with distribution and detailed indexes all;'
from SYSCAT.TABLES a
where 1 = 1
and type = 'T'
--and a.TABNAME like 'CMWF_OPERATION_FLUX_OPERATION'
--and a.TABSCHEMA = 'CMWSYS'
AND ( 
    STATS_TIME IS NULL 
 OR (a.card = 0 AND days(a.STATS_TIME) < days(current timestamp))
 OR TIMESTAMPDIFF(32, CAST(current timestamp - a.STATS_TIME AS CHAR(22)))  > 6 
 )
--AND a.TBSPACE = 'aaaaa'
ORDER BY 
a.card, a.TABSCHEMA, a.TABNAME
FETCH FIRST 1000 ROWS ONLY
for fetch only with ur;

-------------------------------------------------------
-- 1) stat jamais passées
-- 2) card stat = 0 et pas passée aujourd'hui
-- 3) date stat = date création table (moins 1 min de diff)
-- 4) date stat antérieure 2 mois et pas schéma MONTH*
-- 5) date stat antérieure 3 ans et schéma MONTH*
-------------------------------------------------------
select 
CASE 
    WHEN STATS_TIME IS NULL THEN '1'
    WHEN a.card = 0 AND days(a.STATS_TIME) < days(current timestamp) THEN '2'
    WHEN TIMESTAMPDIFF(4, CAST(a.STATS_TIME - a.ALTER_TIME AS CHAR(22))) <= 2 THEN '3'
    WHEN TIMESTAMPDIFF(64, CAST(current timestamp - a.STATS_TIME AS CHAR(22))) >= 2 AND a.TABSCHEMA not like 'MONTH%' THEN '4'
    WHEN TIMESTAMPDIFF(256, CAST(current timestamp - a.STATS_TIME AS CHAR(22))) >= 3 AND a.TABSCHEMA  like 'MONTH%' THEN '5'
 END AS CAS,
a.TABSCHEMA, a.TABNAME
,a.CREATE_TIME
,a.ALTER_TIME
,a.STATS_TIME
,a.card
,TIMESTAMPDIFF(64, CAST(current timestamp - a.STATS_TIME AS CHAR(22))) AS DIFF_MOIS
,TIMESTAMPDIFF(256, CAST(current timestamp - a.STATS_TIME AS CHAR(22)))AS DIFF_AN
from SYSCAT.TABLES a
where 1 = 1
and type = 'T'
--and a.TABNAME like 'PIQ%'
-- and a.TABSCHEMA = 'CMWSYS'
AND (
-- 1) stat jamais passées 
    STATS_TIME IS NULL 
-- 2) card stat = 0 et pas passée aujourd'hui
 OR (a.card = 0 AND days(a.STATS_TIME) < days(current timestamp))
-- 3) date stat = date création table (moins 1 min de diff)
  OR (TIMESTAMPDIFF(4, CAST(a.STATS_TIME - a.ALTER_TIME AS CHAR(22))) <= 2)
-- 4) date stat antérieure 2 mois et pas schéma MONTH* 
 OR (TIMESTAMPDIFF(64, CAST(current timestamp - a.STATS_TIME AS CHAR(22))) >= 2 AND a.TABSCHEMA not like 'MONTH%')
-- 5) date stat antérieure 3 ans et schéma MONTH*  
 OR (TIMESTAMPDIFF(256, CAST(current timestamp - a.STATS_TIME AS CHAR(22))) >= 3 AND a.TABSCHEMA  like 'MONTH%')
 )
--AND a.TBSPACE = 'aaaaa'
--------- filtre cas OK 
AND CASE 
    WHEN STATS_TIME IS NULL THEN '1'
    WHEN a.card = 0 AND days(a.STATS_TIME) < days(current timestamp) THEN '2'
    WHEN TIMESTAMPDIFF(4, CAST(a.STATS_TIME - a.ALTER_TIME AS CHAR(22))) <= 2 THEN '3'
    WHEN TIMESTAMPDIFF(64, CAST(current timestamp - a.STATS_TIME AS CHAR(22))) >= 2 AND a.TABSCHEMA not like 'MONTH%' THEN '4'
    WHEN TIMESTAMPDIFF(256, CAST(current timestamp - a.STATS_TIME AS CHAR(22))) >= 3 AND a.TABSCHEMA  like 'MONTH%' THEN '5'
 END 
 -- NOT in ('1', '2', '3', '4', '5') -- enlever cas ok
 NOT in ('z') -- tous les cas
 -- in ('5')
---------
ORDER BY 
a.card, a.TABSCHEMA, a.TABNAME
FETCH FIRST 1000 ROWS ONLY
for fetch only with ur;

values(TIMESTAMPDIFF(4, CHAR(current timestamp - TIMESTAMP('2010-01-01-01.07.58.065497'))));
values(TIMESTAMPDIFF(128, CHAR(current timestamp - TIMESTAMP('2010-01-01-01.07.58.065497'))));
values(TIMESTAMPDIFF(256, CHAR(current timestamp - TIMESTAMP('2010-01-01-01.07.58.065497'))));

-- runstats avec CTE
WITH TAB (TABNAME) AS ( 
VALUES  
('CMWF_OPERATION_FLUX_OPERATION')
--('CMWD_PRODUIT_SOUS_TYPE_PRODUIT'),
)
select 'runstats on table ' concat trim(A.TABSCHEMA) concat '.' concat trim(A.TABNAME) concat ' with distribution and detailed indexes all;'
FROM TAB, SYSCAT.TABLES A
where TAB.TABNAME = A.TABNAME
ORDER BY 
A.TABSCHEMA, A.TABNAME
for fetch only 
;


select count(*) from MONTH07.CMWF_PRESTATION_STOCK_PRESTATION 
WITH UR;   
 
-----------------------------------------------------------------------
-- §500_50_20 GENERATION RUNSTAT tables avec CALL SYSPROC.ADMIN_CMD impact limité, sur toute la base, avec échantillonage pour grosses tables
-----------------------------------------------------------------------
WITH T1 (PRIORITY) AS (
VALUES
--(' UTIL_IMPACT_PRIORITY 30 ')
(' ') -- no priority
)
SELECT                                                          
CASE 
when a.card >= 1E8  -- 5 %                                 
 then
   'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
    concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS TABLESAMPLE BERNOULLI (5)' concat T1.PRIORITY concat ''');'
  when a.card >= 1E7 and a.card < 1E8  -- 10 %                                 
 then
   'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
    concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS TABLESAMPLE BERNOULLI (10)' concat T1.PRIORITY concat ''');'
 when a.card >= 1E6 and a.card < 1E7   -- 30 %
 then
   'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
    concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS TABLESAMPLE BERNOULLI (30)' concat T1.PRIORITY concat ''');'
 else -- 100 %
   'CALL SYSPROC.ADMIN_CMD (''runstats on table ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
    concat ' with distribution and detailed indexes all ALLOW WRITE ACCESS ' concat T1.PRIORITY concat ''');'
  end as runstat                                              
from SYSCAT.TABLES a, T1 
where 1 = 1
and type = 'T'
AND ( 
    STATS_TIME IS NULL 
 OR a.STATS_TIME < current timestamp - 1 day
  )
--AND TABNAME LIKE 'TEE4%'
--AND TABNAME in ('WORKFLOW_CONTEXT', 'CORRELATION_SET', 'DOCUMENT') 
AND TABNAME in ( 
 'WC_CA_FS'
,'W_REVN_F'
,'W_POSITION_D'
,'W_ORG_D'
,'W_PRODUCT_D'
,'WC_CODE_AGENCE_D'
) 
ORDER BY a.TABSCHEMA, a.TABNAME
for fetch only with ur;

--------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- §500_50_21 GENERATION RUNSTAT tables avec CALL SYSPROC.ADMIN_CMD impact limité, sur toute la base, avec échantillonage pour grosses tables: version CLP
-----------------------------------------------------------------------
SELECT                                                          
CASE 
 when a.card >= 1E7  -- 10 %                                 
 then
   'runstats on table ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
    concat ' with distribution and detailed indexes all TABLESAMPLE BERNOULLI (10) UTIL_IMPACT_PRIORITY 80 ;'
 when a.card >= 1E6 and a.card < 1E7   -- 30 %
 then
   'runstats on table ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
    concat ' with distribution and detailed indexes all TABLESAMPLE BERNOULLI (30) UTIL_IMPACT_PRIORITY 80;'
 else -- 100 %
   'runstats on table ' concat rtrim(TABSCHEMA) concat '.' concat rtrim(a.TABNAME) 
    concat ' with distribution and detailed indexes all UTIL_IMPACT_PRIORITY 80;'
  end as runstat                                              
from SYSCAT.TABLES a
where 1 = 1
and type = 'T'
AND ( 
    STATS_TIME IS NULL 
 OR a.STATS_TIME < current timestamp - 1 day
  )
--AND TABNAME LIKE 'TEE4%'
--AND TABNAME in ('WORKFLOW_CONTEXT', 'CORRELATION_SET', 'DOCUMENT') 
ORDER BY A.CARD DESC 
--a.TABSCHEMA, a.TABNAME
for fetch only with ur;

-------------------------------------------------------
-- §500_50_32 GENERATION REORG + RUNSTAT tables avec tbs temp, choix index reorg, avec échantillonage pour grosses tables, paramétrage en variable
-- CALL SYSPROC.ADMIN_CMD, REORG sur index ou pas, RUNSTAT, saut de ligne en option via variables
-- 2017-10-04  
-------------------------------------------------------
CREATE OR REPLACE VARIABLE v_CALL char(1);
SET v_CALL = 'Y';

CREATE OR REPLACE VARIABLE v_REORG char(1);
SET v_REORG = 'Y';

CREATE OR REPLACE VARIABLE v_RUNSTAT char(1);
SET v_RUNSTAT = 'Y';

-- reorg sur l'index 
CREATE OR REPLACE VARIABLE v_REORG_IDX char(1);
-- SET v_REORG_IDX = 'Y';
SET v_REORG_IDX = 'N';

-- runstat sample index (>= 10.5) 
CREATE OR REPLACE VARIABLE v_SAMPLE_IDX char(1);
SET v_SAMPLE_IDX = 'Y';
--SET v_SAMPLE_IDX = 'N';
 
CREATE OR REPLACE VARIABLE CR char(1);
--set CR = chr(10);  -- saut de ligne unix
set CR = chr(13);  -- CR saut de ligne windows

WITH
A0 ( TABSCHEMA, TABNAME) -- tables a traiter 
AS (
SELECT
 A.TABSCHEMA
,A.TABNAME
FROM 
SYSCAT.TABLES A
--TABLE(SYSPROC.ADMIN_GET_TAB_INFO(NULL,NULL)) A
WHERE 1=1
--AND A.LARGE_RIDS = 'P' -- pending
--AND A.TABSCHEMA = 'NETDB'
AND A.TABSCHEMA not like 'SYS%'
--AND A.TABNAME = 'TBGTBPGR'
and A.CARD > 1E5
and a.tabname not like 'EXPLAIN!_%' escape '!' and a.tabname not like 'ADVISE!_%' escape '!'
) 
,
-- Construction tables des index a utiliser pour la reorg d'une table / Debut -----------------------
-----------------------------------
-- Recherche de l'index sur lequel reorganiser une table:
-- sur l'index cluster s'il existe
-- sinon sur l'index de la PK s'il existe
-- sinon sur l'index unique sans PK, si un seul index unique sur la table
-- sinon sur aucun index
-----------------------------------
-- CTE1: index cluster
CTE1 (PRIORITY, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME)
AS (SELECT 1, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME 
FROM SYSCAT.INDEXES
WHERE INDEXTYPE = 'CLUS' -- index CLUSTER
)
,
-- CTE2: index porteur de la PK
CTE2 (PRIORITY, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME)
AS (SELECT 2, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME 
FROM SYSCAT.INDEXES
WHERE UNIQUERULE = 'P' -- index porteur de la PK
)
,
-- CTE3: -- index unique non porteur de PK (si un seul index unique sur la table)
CTE3 (PRIORITY, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME)
AS (SELECT 3, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME 
FROM SYSCAT.INDEXES A
WHERE A.UNIQUERULE = 'U' -- index unique non porteur de PK
AND NOT EXISTS ( SELECT 1 FROM SYSCAT.INDEXES B
                 WHERE A.TABSCHEMA = B.TABSCHEMA
                 AND A.TABNAME = B.TABNAME
				 AND B.UNIQUERULE = 'U'
                 AND ( A.INDSCHEMA <> B.INDSCHEMA
                    OR A.INDNAME <> B.INDNAME  )
                 )
)
,
-- CTE_INDEX union CTE1 CTE2 CTE3 
CTE_INDEX (PRIORITY, TABSCHEMA, TABNAME, INDSCHEMA, INDNAME)
AS (
SELECT  * FROM CTE1
UNION
SELECT * FROM CTE2 -- CTE2 si pas dans CTE1
WHERE 
   NOT EXISTS ( 
   SELECT 1 FROM CTE1
   WHERE CTE2.TABSCHEMA = CTE1.TABSCHEMA
     AND CTE2.TABNAME = CTE1.TABNAME)
UNION
SELECT  * FROM CTE3 -- CTE2 si pas dans CTE1 et CTE2
WHERE 
   NOT EXISTS ( 
      SELECT 1 FROM CTE1
      WHERE CTE3.TABSCHEMA = CTE1.TABSCHEMA
        AND CTE3.TABNAME = CTE1.TABNAME)
   AND NOT EXISTS ( 
      SELECT 1 FROM CTE2
      WHERE CTE3.TABSCHEMA = CTE2.TABSCHEMA
        AND CTE3.TABNAME = CTE2.TABNAME)
)
-- Construction tables des index a utiliser pour la reorg d'une table / Fin --------------------
SELECT
------------- indication rupture de table pour gestion arret traitement
'--TAB: ' concat rtrim(A0.TABSCHEMA) concat '.' concat rtrim(A0.TABNAME) concat ' CARD: ' concat char(A1.CARD) 
concat CR concat -- saut de ligne en variable
------------- REORG de la table
case when v_REORG = 'Y' then
   case
      when v_CALL = 'Y' then
      'CALL SYSPROC.ADMIN_CMD ('''
      else ' '
   end 
   concat 'REORG TABLE ' concat '"' concat rtrim(A0.TABSCHEMA) concat '"."' concat rtrim(A0.TABNAME) concat '"' 
   -- insertion reorg sur PK / debut
   concat 
   CASE WHEN CTE_INDEX.INDNAME IS NOT NULL AND v_REORG_IDX = 'Y'
     THEN ' INDEX ' concat rtrim(CTE_INDEX.INDSCHEMA) concat '.' concat rtrim(CTE_INDEX.INDNAME)
     ELSE ''
   END 
   -- insertion reorg sur PK / fin
   -- insertion clause tablespace temporaire
   concat
   ' USE ' concat max(C.TBSPACE)
   concat
   case
      when v_CALL = 'Y' then
       ''')'
      else ' '
   end 
   concat ';'
   else ' '
end
concat CR concat -- saut de ligne en variable
------------- RUNSTATS de la table et des index 
case when v_RUNSTAT = 'Y' then
   case
      when v_CALL = 'Y' then
      'CALL SYSPROC.ADMIN_CMD ('''
      else ' '
   end 
   concat 'runstats on table ' concat '"' concat rtrim(A0.TABSCHEMA) concat '"."' concat rtrim(A0.TABNAME) concat '"'
   concat ' with distribution and detailed indexes all'
   -- insertion clause sample table
   concat
   CASE 
     when A1.CARD >= 1E8  -- 5 %                                 
        then ' TABLESAMPLE BERNOULLI(5)'
     when A1.CARD >= 1E7 and A1.CARD < 1E8 -- 10 %                                 
        then ' TABLESAMPLE BERNOULLI(10)'
     when A1.CARD >= 1E6 and A1.CARD < 1E7   -- 30 %
        then ' TABLESAMPLE BERNOULLI(30)'
     else -- < 1E6 100 %
         ''
   END
   concat
   -- insertion clause sample index
      case
      when v_SAMPLE_IDX = 'Y' then
         CASE 
            when A1.CARD >= 1E9  -- 5 %                                 
               then ' INDEXSAMPLE BERNOULLI(5)'
            when A1.CARD >= 1E8 and A1.CARD < 1E9 -- 10 %                                 
               then ' INDEXSAMPLE BERNOULLI(10)'
            when A1.CARD >= 1E7 and A1.CARD < 1E8   -- 30 %
               then ' INDEXSAMPLE BERNOULLI(30)'
            else -- < 1E7 100 %
               ''
         END   
      else ' '
   end
   concat 
   case
      when v_CALL = 'Y' then
       ''')'
      else ' '
   end 
   concat ';'
   else ' '
end
FROM 
A0 
INNER JOIN SYSCAT.TABLES A1 ON ( A0.TABSCHEMA = A1.TABSCHEMA AND A0.TABNAME = A1.TABNAME)
INNER JOIN SYSCAT.TABLESPACES B ON ( A1.TBSPACE = B.TBSPACE) -- tbs table
INNER JOIN SYSCAT.TABLESPACES C ON ( B.PAGESIZE = C.PAGESIZE) -- tbs temporaire systeme
LEFT OUTER JOIN CTE_INDEX -- table des index a utiliser pour la reorg
ON (A0.TABSCHEMA = CTE_INDEX.TABSCHEMA AND A0.TABNAME = CTE_INDEX.TABNAME)
LEFT OUTER JOIN SYSCAT.INDEXES I2 -- recherche si au moins un index sur la table
ON (A0.TABSCHEMA = I2.TABSCHEMA AND A0.TABNAME = I2.TABNAME AND I2.IID = 1) 
WHERE 1=1 
and A1.TYPE = 'T' -- table
and C.DATATYPE = 'T' -- System temporary tables only
GROUP BY CTE_INDEX.INDSCHEMA, CTE_INDEX.INDNAME, A0.TABSCHEMA, A0.TABNAME, I2.TABSCHEMA, A1.CARD 
ORDER BY A0.TABSCHEMA, A0.TABNAME
FOR FETCH ONLY with UR
;

DROP VARIABLE v_CALL;
DROP VARIABLE v_REORG;
DROP VARIABLE v_RUNSTAT;
DROP VARIABLE v_REORG_IDX;
DROP VARIABLE v_SAMPLE_IDX;
DROP VARIABLE CR;



--CALL SYSPROC.ADMIN_CMD ('runstats on table "NETDB"."TBEXPDES" with distribution and detailed indexes all TABLESAMPLE BERNOULLI(10) INDEXSAMPLE BERNOULLI(30)');

CALL SYSPROC.ADMIN_CMD ('RUNSTATS ON TABLE CEDW.F_FNC_ACC_DOC WITH DISTRIBUTION AND DETAILED INDEXES ALL ALLOW WRITE ACCESS TABLESAMPLE BERNOULLI (10) INDEXSAMPLE BERNOULLI (10) UTIL_IMPACT_PRIORITY 30');

--RUNSTATS ON TABLE CEDW.F_FNC_ACC_DOC WITH DISTRIBUTION AND DETAILED INDEXES ALL ALLOW WRITE ACCESS TABLESAMPLE BERNOULLI (10) INDEXSAMPLE BERNOULLI (10) UTIL_IMPACT_PRIORITY 30




