SELECT * FROM TABLE(DB_PARTITIONS()) WITH UR;
--MSTR.CMWT_MAP_PRESTATION_TIERS_PRINCIPAL 
--MSTR.CMWT_MAP_TIERS_PRESTATION_RELATION_ICP
--MSTR.CMWT_MAP_TIERS_LIEN_POSITION_TIERS

--HASHEDVALUE scalar function

-- contrôle répartition de la table
select dbpartitionnum(CD_ETABL) AS NODE , count(*) AS NB 
from FQWSYS.FMW_FIDE_AGREGAT_EMISSIONS_MENSUELLES
group by  dbpartitionnum(CD_ETABL)
order by  2
with ur;

select dbpartitionnum(MOIS) AS NODE , count(*) AS NB 
from MSTR.CMWT_MAP_TIERS_PRESTATION_RELATION_ICP
group by  dbpartitionnum(MOIS)
order by  2
with ur;

select dbpartitionnum(MOIS) AS NODE , count(*) AS NB 
from MSTR.CMWT_MAP_TIERS_LIEN_POSITION_TIERS
group by  dbpartitionnum(MOIS)
order by  2
with ur;


----------------------------------
-- §04_35 CTE * SYSCAT.COLUMNS * SYSCAT.TABLES / pour une liste de tables, cardinalité, colonnes PK et partitionnement 
-- 1) CTE1 : liste tables
-- 2) CTE2 : SYSCAT.TABLES LEFT OUTER JOIN SYSCAT.COLUMNS: tables + colonnes PK ou distribution si existent
-- 3) CTE1 LEFT OUTER JOIN CTE2 : 
----------------------------------
with CTE1 ( TABSCHEMA, TABNAME ) as ( 
VALUES 
--('CMWSYS', 'CMWD_FIDE_COMPTE_POINTS'),
('FQWSYS', 'FMW_FIDE_COMPTE_POINTS'),
('FQWSYS', 'FMW_FIDE_AGREGAT_CONVERSIONS_MENSUELLES'),
('FQWSYS', 'FMW_FIDE_PRESTATION_ADOSSEE'),
('FQWSYS', 'FMW_FIDE_AGREGAT_EMISSIONS_MENSUELLES'),
('FQWSYS', 'FMW_FIDE_POINTS_EMIS_MANUELLEMENT'),
('FQWSYS', 'FMW_FIDE_POINTS_CONVERTIS_MANUELLEMENT')
)
,
CTE2 AS (
SELECT  
 B.TABSCHEMA
,B.TABNAME
,B.CARD
,B.CREATE_TIME
,B.TYPE 
,B.PARTITION_MODE
,B.CLUSTERED
,A.COLNAME
,A.KEYSEQ
,A.PARTKEYSEQ

FROM SYSCAT.TABLES B  
LEFT OUTER JOIN SYSCAT.COLUMNS A ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME
AND (A.PARTKEYSEQ > 0 OR A.KEYSEQ IS NOT NULL)  
)
WHERE 1 = 1 
)
SELECT 
 CTE1.TABSCHEMA
,CTE1.TABNAME
,CTE2.CARD
,CTE2.CREATE_TIME
,CTE2.TYPE 
,CTE2.PARTITION_MODE
,CTE2.CLUSTERED
,CTE2.COLNAME
,CTE2.KEYSEQ
,CTE2.PARTKEYSEQ
FROM CTE1
LEFT OUTER JOIN CTE2 
ON ( CTE1.TABSCHEMA = CTE2.TABSCHEMA AND CTE1.TABNAME = CTE2.TABNAME)
WHERE 1=1
ORDER BY  CTE1.TABSCHEMA, CTE1.TABNAME, CTE2.KEYSEQ, CTE2.PARTKEYSEQ
FOR FETCH ONLY
;


-----------------------
-- recherche index MDC
-- $04 01 SYSCAT.COLUMNS colonnes principales / cardinalité colonnes
-----------------------
SELECT
 substr(a.TABSCHEMA, 1, 15) as TABSCHEMA
,substr(a.TABNAME, 1, 30) as TABNAME
,substr(a.COLNAME, 1, 15) as COLNAME
,A.COLNO		
,A.COLCARD		
,A.NQUANTILES
from SYSCAT.COLUMNS A
where 1 = 1 
-- and a.TABSCHEMA = 
and A.TABNAME = 'CMWF_OPERATION_FLUX_OPERATION' --'CMWT_SUIVI_FILIERES'
and a.COLNAME = 'CLE_TIERS_PRINCP_PREST_RESTIT' 
ORDER by a.TABSCHEMA, a.TABNAME, a.COLNO
FOR FETCH ONLY; 

SELECT CLE_TIERS_PRINCP_PREST_RESTIT, count(*)
FROM MONTH01.CMWF_OPERATION_FLUX_OPERATION
GROUP BY CLE_TIERS_PRINCP_PREST_RESTIT
ORDER BY 2 desc
with UR;


SELECT
 substr(A.TABSCHEMA, 1, 20) as SCHEMA
,substr(A.TABNAME, 1, 40) as TABNAME
,substr(A.COLNAME, 1, 30) as COLNAME
,A.DIMENSION	
,A.COLSEQ
,A.TYPE 
FROM SYSCAT.COLUSE A
WHERE 1 = 1 
-- AND A.TABNAME = 'CMWF_TEL_APPEL_TELEPHONIQUE'
ORDER BY A.TABSCHEMA, A.TABNAME, A.COLSEQ
FOR FETCH ONLY;

-----------------------
-- §04 26 SYSCAT.COLUMNS * SYSCAT.TABLES / tables qui contiennent une col donnée dans leur clé de distribution
----------------------- 
 WITH CTE1 AS (
 SELECT  
  B.TABSCHEMA
 ,B.TABNAME
FROM SYSCAT.COLUMNS A 
INNER JOIN SYSCAT.TABLES B ON A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME
WHERE 1 = 1 
AND A.PARTKEYSEQ > 0
--AND A.COLNAME = 'SGD_DEPTID'
AND B.TABNAME = 'CMWF_OPERATION_FLUX_OPERATION'
ORDER BY B.TABSCHEMA, B.TABNAME, A.PARTKEYSEQ
 )
SELECT  
 substr(B.TABSCHEMA, 1, 10) as SCHEMA
,substr(B.TABNAME, 1, 40) as TABNAME
--,B.TYPE 
--,B.CREATE_TIME
,substr(A.COLNAME, 1, 25) as COLNAME
,A.PARTKEYSEQ
FROM SYSCAT.COLUMNS A 
INNER JOIN SYSCAT.TABLES B ON A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME
INNER JOIN CTE1  ON A.TABSCHEMA = CTE1.TABSCHEMA AND A.TABNAME = CTE1.TABNAME
WHERE 1 = 1 
AND A.PARTKEYSEQ > 0
--AND A.COLNAME = 'SGD_DEPTID'
--AND B.TABNAME = 'PS_SGD_F_IPACT'
ORDER BY B.TABSCHEMA, B.TABNAME, A.PARTKEYSEQ
--ORDER BY  A.PARTKEYSEQ, B.TABSCHEMA, B.TABNAME
FOR FETCH ONLY; 

with CTE1 ( TABNAME ) as ( 
VALUES 
('FMW_FIDE_COMPTE_POINTS'),
('FMW_FIDE_AGREGAT_CONVERSIONS_MENSUELLES'),
('FMW_FIDE_PRESTATION_ADOSSEE'),
('FMW_FIDE_AGREGAT_EMISSIONS_MENSUELLES'),
('FMW_FIDE_POINTS_EMIS_MANUELLEMENT'),
('FMW_FIDE_POINTS_CONVERTIS_MANUELLEMENT')
)
SELECT 
CTE1.TABNAME, A.COLNAME
FROM CTE1 left outer join SYSCAT.COLUMNS A ON (A.TABNAME = CTE1.TABNAME AND A.COLNAME = 'NO_CONTRT_CPTE_PT')
FOR FETCH ONLY;  



-----------------------------------------------------
-- §04D 10 SYSCAT.COLDIST / distribution des colonnes
-----------------------------------------------------
-- Each row represents the nth most frequent value of some column, or the nth quantile (cumulative distribution) value of the column. Applies to columns of real tables only (not views). No statistics are recorded for inherited columns of typed tables.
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
--AND a.TABSCHEMA = 'CMWSYS' 
and A.TABNAME = 'F_LTH_DAI' --'CMWT_SUIVI_FILIERES'
-- and a.COLNAME = 'NO_CONTRT_CPTE_PT' --'CLE_TIERS_PRINCP_PREST_RESTIT'
and a.COLNAME in ('WEK_COD', 'MTH_COD', 'SAL_ORG_COD') 
ORDER BY a.TABSCHEMA, A.TABNAME, A.COLNAME ,A.TYPE, A.SEQNO	
 FOR FETCH ONLY;


-- contrôle répartition de la table
select NO_CONTRT_CPTE_PT , count(*) AS NB 
from FQWSYS.FMW_FIDE_AGREGAT_EMISSIONS_MENSUELLES
group by  NO_CONTRT_CPTE_PT
order by  2 desc
with ur;












