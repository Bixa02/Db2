-------------------------------------------------------
-- §17_40_00 DBPARTITIONNUM()  scalar function  / distribution d'une table sur les partitions selon la clé de hachage
-- The argument must be the qualified or unqualified name of any column in the table. Because row-level information is returned, the result is the same regardless of which column is specified. The column can have any data type.
-- distribution de la table sur les différents noeuds (ne sert pas à simuler le hachage sur une colonne, la colonne est indifférente, se base sur le hachage réel de la table)
-- => renvoie 1 si table pas partitionnée
-------------------------------------------------------
SELECT DBPARTITIONNUM(CLE_PREST) as node, COUNT(*) as nb FROM MONTH18.CMWF_ENCOURS_PRESTATION_ENCOURS
Where 1=1
group by DBPARTITIONNUM(CLE_PREST)
ORDER BY  DBPARTITIONNUM(CLE_PREST)
FOR FETCH ONLY;


--------------------------------------------------------------------------------------------
-- Calcul et stockage de la distribution dans une table de travail TECHDBA.TAB01 
-------------------------------------------------------------------------------------------- 
---------------------------------------------------------------------------------
-- 05 création table 
--------------------------------------------------------------------------------- 
--------------------------------------------------------------------------------
-- création table TECHDBA.TAB01
--------------------------------------------------------------------------------
-- tbs PAPILLON
CREATE LARGE TABLESPACE "TECHDBA" IN DATABASE PARTITION GROUP SDPG PAGESIZE  16384  MANAGED BY DATABASE 
	 USING (FILE '/data/entrepot/Tablespaces/PAPILLON/entrepot/Schemas/TECHDBA/1/TECHDBA' 100) ON DBPARTITIONNUMS (1)
	 EXTENTSIZE 4
	 PREFETCHSIZE AUTOMATIC
	 BUFFERPOOL BP16K
	 OVERHEAD 7.500000
	 TRANSFERRATE 0.060000
	 AUTORESIZE YES 
	 MAXSIZE NONE  
	 NO FILE SYSTEM CACHING  
	 DROPPED TABLE RECOVERY OFF;

-- tbs AEDPROD
CREATE LARGE TABLESPACE "TECHDBA" IN DATABASE PARTITION GROUP SDPG PAGESIZE  16384  MANAGED BY DATABASE 
     USING (FILE '/data/aedapp/Tablespaces/AEDPROD/aedapp/NODE0001/AEDPROD/TECHDBA/TECHDBA' 100) ON DBPARTITIONNUMS (1)
	 EXTENTSIZE 4
	 PREFETCHSIZE AUTOMATIC
	 BUFFERPOOL BP16K
	 OVERHEAD 7.500000
	 TRANSFERRATE 0.060000
	 AUTORESIZE YES 
	 MAXSIZE NONE  
	 NO FILE SYSTEM CACHING  
	 DROPPED TABLE RECOVERY OFF;

DROP TABLE TECHDBA.TAB01;
--DELETE FROM TECHDBA.TAB01;
CREATE TABLE TECHDBA.TAB01
(TABSCHEMA CHAR(20),
 TABNAME CHAR(50),
 NODE    SMALLINT,
 NBLIG BIGINT,
 DATE_CRE    TIMESTAMP
)
IN TECHDBA;
COMMENT ON TABLE TECHDBA.TAB01 IS
'table de calcul de la distribution des tables PDAB';

----------------------------------------------- 
-- génération ordres insert dans la table
-- avec un timestamp unique
----------------------------------------------- 
-- ex :   INSERT INTO TECHDBA.TAB01 SELECT 'CARG', 'REF_BQ', DBPARTITIONNUM(CODE_BANQUE_CM) AS NODE, COUNT(*), '2014-06-30-15.18.22.997122' FROM CARG.REF_BQ GROUP BY DBPARTITIONNUM(CODE_BANQUE_CM) ORDER BY DBPARTITIONNUM(CODE_BANQUE_CM) WITH UR;
WITH CTE1 (DATE_CRE) AS (VALUES (current timestamp))
SELECT
'INSERT INTO TECHDBA.TAB01 SELECT '
|| '''' || trim(A.TABSCHEMA) || '''' || ', ' || '''' || trim(A.TABNAME) || '''' || ', '
|| 'DBPARTITIONNUM(' || B.COLNAME || ') AS NODE, COUNT(*), ' || '''' || char(CTE1.DATE_CRE) || ''''      
|| ' FROM ' || trim(A.TABSCHEMA) || '.' || trim(A.TABNAME)
|| ' GROUP BY DBPARTITIONNUM(' || B.COLNAME || ')'
|| ' ORDER BY DBPARTITIONNUM(' || B.COLNAME || ') WITH UR;'
FROM CTE1, SYSCAT.TABLES A
INNER JOIN SYSCAT.COLUMNS B ON
   (A.TABSCHEMA = B.TABSCHEMA
    AND A.TABNAME = B.TABNAME
    AND B.COLNO = 0)
WHERE 1=1
AND PARTITION_MODE ='H'
AND A.TABSCHEMA <> 'SYSTOOLS'
--AND A.TABSCHEMA = 'VECEP' 
ORDER BY A.TABSCHEMA, A.TABNAME
;
---------------------------------------------------------------------------------
-- 10 analyse résultats 
--------------------------------------------------------------------------------- 

-----------------------------------------------
-- 10 0 vérification de la distribution des données d'une table sur les DB PARTITION
----------------------------------------------- 
-- requête table TECHDBA.TAB01 
SELECT
 TABSCHEMA
,TABNAME
,NODE  
,NBLIG 
,DATE_CRE   
FROM TECHDBA.TAB01
WHERE 1=1
AND TABSCHEMA = 'ODSZEN3'               
AND TABNAME = 'B3C_TJ91'
-- AND DATE_CRE = '2014-06-18 17:20:25.935488'
ORDER BY TABSCHEMA, TABNAME, NODE  
WITH UR FOR FETCH ONLY;

DELETE
FROM TECHDBA.TAB01
WHERE 1=1
--AND TABSCHEMA = 'ENTR'
--AND TABNAME = 'CLIENT_BR'
--AND DATE_CRE = '2014-06-18 17:20:25.935488'
;

-----------------------------------------------
-- 10 10 requête table TECHDBA.TAB01 
-- avec 7 colonnes distributions, 
-- tbspace de première datapartition,
-- nb node de chaque DBPG
-----------------------------------------------
WITH CTE1 (DBPGNAME, NB_NODE) -- nombre de PARTITIONS par PARTITION GROUP 
AS ( 
SELECT 
A.DBPGNAME
,COUNT(*) 
FROM SYSCAT.DBPARTITIONGROUPDEF A
GROUP BY A.DBPGNAME
)
SELECT
 B.TABSCHEMA
,B.TABNAME
,DATE( Z.DATE_CRE) AS DATE_CRE
,Y.TBSPACE
,Y.DBPGNAME
,CTE1.NB_NODE 
,Z.NODE
,Z.NBLIG
,A.COLNAME as COLNAME_1
,C.COLNAME as COLNAME_2
,D.COLNAME as COLNAME_3
,E.COLNAME as COLNAME_4
,F.COLNAME as COLNAME_5
,G.COLNAME as COLNAME_6
,H.COLNAME as COLNAME_7
FROM SYSCAT.COLUMNS A -- première colonne
INNER JOIN SYSCAT.TABLES B ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME AND A.PARTKEYSEQ = 1)
INNER JOIN SYSCAT.DATAPARTITIONS X ON (X.TABSCHEMA = B.TABSCHEMA AND X.TABNAME = B.TABNAME AND X.SEQNO = 0)
INNER JOIN SYSCAT.TABLESPACES Y ON (X.TBSPACEID = Y.TBSPACEID)
INNER JOIN TECHDBA.TAB01 Z ON (Z.TABSCHEMA = B.TABSCHEMA AND Z.TABNAME = B.TABNAME)
INNER JOIN CTE1 ON (CTE1.DBPGNAME = Y.DBPGNAME)
LEFT OUTER JOIN SYSCAT.COLUMNS C ON (C.TABSCHEMA = B.TABSCHEMA AND C.TABNAME = B.TABNAME AND C.PARTKEYSEQ = 2)
LEFT OUTER JOIN SYSCAT.COLUMNS D ON (D.TABSCHEMA = B.TABSCHEMA AND D.TABNAME = B.TABNAME AND D.PARTKEYSEQ = 3)
LEFT OUTER JOIN SYSCAT.COLUMNS E ON (E.TABSCHEMA = B.TABSCHEMA AND E.TABNAME = B.TABNAME AND E.PARTKEYSEQ = 4)
LEFT OUTER JOIN SYSCAT.COLUMNS F ON (F.TABSCHEMA = B.TABSCHEMA AND F.TABNAME = B.TABNAME AND F.PARTKEYSEQ = 5)
LEFT OUTER JOIN SYSCAT.COLUMNS G ON (G.TABSCHEMA = B.TABSCHEMA AND G.TABNAME = B.TABNAME AND G.PARTKEYSEQ = 6)
LEFT OUTER JOIN SYSCAT.COLUMNS H ON (H.TABSCHEMA = B.TABSCHEMA AND H.TABNAME = B.TABNAME AND H.PARTKEYSEQ = 7)
WHERE 1 = 1
ORDER BY B.TABSCHEMA, B.TABNAME, Z.NODE
WITH UR FOR FETCH ONLY;

-----------------------------------------------
-- 10 11 requête table TECHDBA.TAB01 pour constitution fichier excel
-- avec 7 colonnes distributions, 
-- tbspace de première datapartition,
-- nb node de chaque DBPG
-- nb noeuds réellement utilisés par table
-- nb lignes sur le total des noeuds
-----------------------------------------------
WITH CTE1 (DBPGNAME, NB_NODE) -- nombre de PARTITIONS par PARTITION GROUP 
AS ( 
SELECT 
A.DBPGNAME
,COUNT(*) 
FROM SYSCAT.DBPARTITIONGROUPDEF A
GROUP BY A.DBPGNAME
)
, CTE2 (TABSCHEMA, TABNAME, NB_NODE_DATA, NBLIG_TOT) -- nb noeuds réellement utilisés par table et nb lignes sur le total des noeuds
AS (
 SELECT
 TABSCHEMA
,TABNAME
,COUNT(*)
,SUM(NBLIG)
FROM TECHDBA.TAB01
GROUP BY TABSCHEMA, TABNAME
) 
SELECT
 B.TABSCHEMA
,B.TABNAME
,DATE( Z.DATE_CRE) AS DATE_CRE
,Y.TBSPACE
,Y.DBPGNAME
,CTE1.NB_NODE 
,CTE2.NB_NODE_DATA
,Z.NODE
,Z.NBLIG
,CTE2.NBLIG_TOT
,A.COLNAME as COLNAME_1
,C.COLNAME as COLNAME_2
,D.COLNAME as COLNAME_3
,E.COLNAME as COLNAME_4
,F.COLNAME as COLNAME_5
,G.COLNAME as COLNAME_6
,H.COLNAME as COLNAME_7
FROM SYSCAT.COLUMNS A -- première colonne
INNER JOIN SYSCAT.TABLES B ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME AND A.PARTKEYSEQ = 1)
INNER JOIN SYSCAT.DATAPARTITIONS X ON (X.TABSCHEMA = B.TABSCHEMA AND X.TABNAME = B.TABNAME AND X.SEQNO = 0)
INNER JOIN SYSCAT.TABLESPACES Y ON (X.TBSPACEID = Y.TBSPACEID)
INNER JOIN TECHDBA.TAB01 Z ON (Z.TABSCHEMA = B.TABSCHEMA AND Z.TABNAME = B.TABNAME)
INNER JOIN CTE1 ON (CTE1.DBPGNAME = Y.DBPGNAME)
INNER JOIN CTE2 ON (Z.TABSCHEMA = CTE2.TABSCHEMA AND Z.TABNAME = CTE2.TABNAME)
LEFT OUTER JOIN SYSCAT.COLUMNS C ON (C.TABSCHEMA = B.TABSCHEMA AND C.TABNAME = B.TABNAME AND C.PARTKEYSEQ = 2)
LEFT OUTER JOIN SYSCAT.COLUMNS D ON (D.TABSCHEMA = B.TABSCHEMA AND D.TABNAME = B.TABNAME AND D.PARTKEYSEQ = 3)
LEFT OUTER JOIN SYSCAT.COLUMNS E ON (E.TABSCHEMA = B.TABSCHEMA AND E.TABNAME = B.TABNAME AND E.PARTKEYSEQ = 4)
LEFT OUTER JOIN SYSCAT.COLUMNS F ON (F.TABSCHEMA = B.TABSCHEMA AND F.TABNAME = B.TABNAME AND F.PARTKEYSEQ = 5)
LEFT OUTER JOIN SYSCAT.COLUMNS G ON (G.TABSCHEMA = B.TABSCHEMA AND G.TABNAME = B.TABNAME AND G.PARTKEYSEQ = 6)
LEFT OUTER JOIN SYSCAT.COLUMNS H ON (H.TABSCHEMA = B.TABSCHEMA AND H.TABNAME = B.TABNAME AND H.PARTKEYSEQ = 7)
WHERE 1 = 1
AND B.TABSCHEMA = 'VECEP'
ORDER BY B.TABSCHEMA, B.TABNAME, Z.NODE
WITH UR FOR FETCH ONLY;

-----------------------------------------------
-- 10 20 requête table TECHDBA.TAB01 
-- table dont la cardinalité de la 1ere colonne de distribution est très faible
-----------------------------------------------
SELECT DISTINCT
 B.TABSCHEMA
,B.TABNAME
,DATE( Z.DATE_CRE) AS DATE_CRE
,Y.TBSPACE
,Y.DBPGNAME
,B.STATS_TIME
,B.CARD
,A.COLNAME as COLNAME_1
,A.COLCARD as COLCARD_1
FROM SYSCAT.COLUMNS A -- première colonne
INNER JOIN SYSCAT.TABLES B ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME AND A.PARTKEYSEQ = 1)
INNER JOIN SYSCAT.DATAPARTITIONS X ON (X.TABSCHEMA = B.TABSCHEMA AND X.TABNAME = B.TABNAME AND X.SEQNO = 0)
INNER JOIN SYSCAT.TABLESPACES Y ON (X.TBSPACEID = Y.TBSPACEID)
INNER JOIN TECHDBA.TAB01 Z ON (Z.TABSCHEMA = B.TABSCHEMA AND Z.TABNAME = B.TABNAME)
WHERE 1 = 1
AND A.COLCARD < 100 -- colonne distribution de faible cardinalité
AND B.CARD > 1000 -- table chargée
ORDER BY B.TABSCHEMA, B.TABNAME
WITH UR FOR FETCH ONLY;


-----------------------------------------------
-- 10 21 petites tables distribuées   
-- avec 7 colonnes distributions, 
-- tbspace de première datapartition,
-- nb node de chaque DBPG
-- nb noeuds réellement utilisés par table
-- nb lignes sur le total des noeuds
-----------------------------------------------
WITH CTE1 (DBPGNAME, NB_NODE) -- nombre de PARTITIONS par PARTITION GROUP 
AS ( 
SELECT 
A.DBPGNAME
,COUNT(*) 
FROM SYSCAT.DBPARTITIONGROUPDEF A
GROUP BY A.DBPGNAME
)
, CTE2 (TABSCHEMA, TABNAME, NB_NODE_DATA, NBLIG_TOT) -- nb noeuds réellement utilisés par table et nb lignes sur le total des noeuds
AS (
 SELECT
 TABSCHEMA
,TABNAME
,COUNT(*)
,SUM(NBLIG)
FROM TECHDBA.TAB01
GROUP BY TABSCHEMA, TABNAME
) 
SELECT DISTINCT
 B.TABSCHEMA
,B.TABNAME
,DATE( Z.DATE_CRE) AS DATE_CRE
,Y.TBSPACE
,Y.DBPGNAME
,CTE1.NB_NODE 
,CTE2.NB_NODE_DATA
,CTE2.NBLIG_TOT
,A.COLNAME as COLNAME_1
,C.COLNAME as COLNAME_2
,D.COLNAME as COLNAME_3
,E.COLNAME as COLNAME_4
,F.COLNAME as COLNAME_5
,G.COLNAME as COLNAME_6
,H.COLNAME as COLNAME_7
FROM SYSCAT.COLUMNS A -- première colonne
INNER JOIN SYSCAT.TABLES B ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME AND A.PARTKEYSEQ = 1)
INNER JOIN SYSCAT.DATAPARTITIONS X ON (X.TABSCHEMA = B.TABSCHEMA AND X.TABNAME = B.TABNAME AND X.SEQNO = 0)
INNER JOIN SYSCAT.TABLESPACES Y ON (X.TBSPACEID = Y.TBSPACEID)
INNER JOIN TECHDBA.TAB01 Z ON (Z.TABSCHEMA = B.TABSCHEMA AND Z.TABNAME = B.TABNAME)
INNER JOIN CTE1 ON (CTE1.DBPGNAME = Y.DBPGNAME)
INNER JOIN CTE2 ON (Z.TABSCHEMA = CTE2.TABSCHEMA AND Z.TABNAME = CTE2.TABNAME)
LEFT OUTER JOIN SYSCAT.COLUMNS C ON (C.TABSCHEMA = B.TABSCHEMA AND C.TABNAME = B.TABNAME AND C.PARTKEYSEQ = 2)
LEFT OUTER JOIN SYSCAT.COLUMNS D ON (D.TABSCHEMA = B.TABSCHEMA AND D.TABNAME = B.TABNAME AND D.PARTKEYSEQ = 3)
LEFT OUTER JOIN SYSCAT.COLUMNS E ON (E.TABSCHEMA = B.TABSCHEMA AND E.TABNAME = B.TABNAME AND E.PARTKEYSEQ = 4)
LEFT OUTER JOIN SYSCAT.COLUMNS F ON (F.TABSCHEMA = B.TABSCHEMA AND F.TABNAME = B.TABNAME AND F.PARTKEYSEQ = 5)
LEFT OUTER JOIN SYSCAT.COLUMNS G ON (G.TABSCHEMA = B.TABSCHEMA AND G.TABNAME = B.TABNAME AND G.PARTKEYSEQ = 6)
LEFT OUTER JOIN SYSCAT.COLUMNS H ON (H.TABSCHEMA = B.TABSCHEMA AND H.TABNAME = B.TABNAME AND H.PARTKEYSEQ = 7)
WHERE 1 = 1
AND B.TABSCHEMA = 'VECEP'
AND CTE2.NBLIG_TOT < 1E4
ORDER BY B.TABSCHEMA, B.TABNAME
WITH UR FOR FETCH ONLY;

-----------------------------------------------
-- 10 30 requête table TECHDBA.TAB01 
-- tables qui n'on pas de données dans tous les noeuds de la DBPG
-----------------------------------------------
WITH CTE1 (DBPGNAME, NB_NODE) -- nombre de PARTITIONS par PARTITION GROUP 
AS ( 
SELECT 
A.DBPGNAME
,COUNT(*) 
FROM SYSCAT.DBPARTITIONGROUPDEF A
GROUP BY A.DBPGNAME
)
, CTE2 ( -- nb de de noeuds utilisés par les tables
 TABSCHEMA
,TABNAME
,DATE_CRE
,DBPGNAME
,NB_NODE
,NB_NODE_DATA
,NB_LIG
) 
AS (
SELECT
 Z.TABSCHEMA
,Z.TABNAME
,Z.DATE_CRE
,Y.DBPGNAME
,CTE1.NB_NODE
,COUNT(*)
,SUM(Z.NBLIG) 
FROM
TECHDBA.TAB01 Z  
INNER JOIN SYSCAT.TABLES B ON (Z.TABSCHEMA = B.TABSCHEMA AND Z.TABNAME = B.TABNAME)
INNER JOIN SYSCAT.DATAPARTITIONS X ON (X.TABSCHEMA = B.TABSCHEMA AND X.TABNAME = B.TABNAME AND X.SEQNO = 0)
INNER JOIN SYSCAT.TABLESPACES Y ON (X.TBSPACEID = Y.TBSPACEID)
INNER JOIN CTE1 ON (CTE1.DBPGNAME = Y.DBPGNAME)
WHERE 1 = 1
GROUP BY 
 Z.TABSCHEMA
,Z.TABNAME
,Z.DATE_CRE
,Y.DBPGNAME
,CTE1.NB_NODE
HAVING SUM(Z.NBLIG)  > 1E4 -- exclusion petites tables
)
SELECT
* FROM CTE2
WHERE 1=1
AND CTE2.NB_NODE_DATA < CTE2.NB_NODE
--AND CTE2.TABSCHEMA = 'VECEP'
--ORDER BY CTE2.DBPGNAME, CTE2.TABSCHEMA, CTE2.TABNAME
ORDER BY CTE2.NB_LIG DESC
WITH UR FOR FETCH ONLY;


-----------------------------------------------
-- 10 31 requête table TECHDBA.TAB01 
-- nb tables qui n'on pas de données dans tous les noeuds de la DBPG
-----------------------------------------------
WITH CTE1 (DBPGNAME, NB_NODE) -- nombre de PARTITIONS par PARTITION GROUP 
AS ( 
SELECT 
A.DBPGNAME
,COUNT(*) 
FROM SYSCAT.DBPARTITIONGROUPDEF A
GROUP BY A.DBPGNAME
)
, CTE2 (
 TABSCHEMA
,TABNAME
,DATE_CRE
,DBPGNAME
,NB_NODE
,NB_NODE_DATA
) 
AS (
SELECT
 Z.TABSCHEMA
,Z.TABNAME
,Z.DATE_CRE
,Y.DBPGNAME
,CTE1.NB_NODE
,COUNT(*) AS NB_NODE_DATA
FROM
TECHDBA.TAB01 Z  
INNER JOIN SYSCAT.TABLES B ON (Z.TABSCHEMA = B.TABSCHEMA AND Z.TABNAME = B.TABNAME)
INNER JOIN SYSCAT.DATAPARTITIONS X ON (X.TABSCHEMA = B.TABSCHEMA AND X.TABNAME = B.TABNAME AND X.SEQNO = 0)
INNER JOIN SYSCAT.TABLESPACES Y ON (X.TBSPACEID = Y.TBSPACEID)
INNER JOIN CTE1 ON (CTE1.DBPGNAME = Y.DBPGNAME)
WHERE 1 = 1
GROUP BY 
 Z.TABSCHEMA
,Z.TABNAME
,Z.DATE_CRE
,Y.DBPGNAME
,CTE1.NB_NODE
)
SELECT
count(*) FROM CTE2
WHERE 1=1
AND CTE2.NB_NODE_DATA < CTE2.NB_NODE
--AND CTE2.TABSCHEMA = 'VECEP'
WITH UR FOR FETCH ONLY;


-----------------------------------------------
-- 10 35 requête table TECHDBA.TAB01 
-- tables qui n'on pas de données dans le noeud 2
-----------------------------------------------
WITH CTE1 (DBPGNAME, NB_NODE) -- nombre de PARTITIONS par PARTITION GROUP 
AS ( 
SELECT 
A.DBPGNAME
,COUNT(*) 
FROM SYSCAT.DBPARTITIONGROUPDEF A
GROUP BY A.DBPGNAME
)
, CTE2 ( -- nb de de noeuds utilisés par les tables
 TABSCHEMA
,TABNAME
,DATE_CRE
,DBPGNAME
,NB_NODE
,NB_NODE_DATA
,NB_LIG
) 
AS (
SELECT
 Z.TABSCHEMA
,Z.TABNAME
,Z.DATE_CRE
,Y.DBPGNAME
,CTE1.NB_NODE
,COUNT(*)
,SUM(Z.NBLIG) 
FROM
TECHDBA.TAB01 Z  
INNER JOIN SYSCAT.TABLES B ON (Z.TABSCHEMA = B.TABSCHEMA AND Z.TABNAME = B.TABNAME)
INNER JOIN SYSCAT.DATAPARTITIONS X ON (X.TABSCHEMA = B.TABSCHEMA AND X.TABNAME = B.TABNAME AND X.SEQNO = 0)
INNER JOIN SYSCAT.TABLESPACES Y ON (X.TBSPACEID = Y.TBSPACEID)
INNER JOIN CTE1 ON (CTE1.DBPGNAME = Y.DBPGNAME)
WHERE 1 = 1
AND Y.DBPGNAME= 'LDPG'
AND NOT EXISTS ( SELECT * FROM TECHDBA.TAB01 X
WHERE Z.TABSCHEMA = X.TABSCHEMA
AND  Z.TABNAME = X.TABNAME
AND X.NODE = 2
)
GROUP BY 
 Z.TABSCHEMA
,Z.TABNAME
,Z.DATE_CRE
,Y.DBPGNAME
,CTE1.NB_NODE
HAVING SUM(Z.NBLIG)  > 1E4 -- exclusion petites tables
)
SELECT
 TABSCHEMA
,TABNAME
--,DATE_CRE
,DBPGNAME
,NB_NODE
,NB_NODE_DATA
,NB_LIG
FROM CTE2
WHERE 1=1
AND CTE2.NB_NODE_DATA < CTE2.NB_NODE
--ORDER BY CTE2.DBPGNAME, CTE2.TABSCHEMA, CTE2.TABNAME
ORDER BY CTE2.NB_LIG DESC
WITH UR FOR FETCH ONLY;



-----------------------------------------------
-- 10 40 requête table TECHDBA.TAB01 
-- recherche tables les moins bien distribuées, 
-- MOYENNE, SOMMME, ECART TYPE
-- on ne garde que les tables qui sont définies dans tous les noeuds du DBPG et de plus de 10000 lignes 
-----------------------------------------------
WITH CTE1 (DBPGNAME, NB_NODE) -- nombre de PARTITIONS par PARTITION GROUP 
AS ( 
SELECT 
A.DBPGNAME
,COUNT(*) 
FROM SYSCAT.DBPARTITIONGROUPDEF A
GROUP BY A.DBPGNAME
)
, CTE2 ( -- nb de de noeuds utilisés par les tables
 TABSCHEMA
,TABNAME
,DATE_CRE
,DBPGNAME
,NB_NODE
,NB_NODE_DATA
) 
AS (
SELECT
 Z.TABSCHEMA
,Z.TABNAME
,Z.DATE_CRE
,Y.DBPGNAME
,CTE1.NB_NODE
,COUNT(*) AS NB_NODE_DATA
FROM
TECHDBA.TAB01 Z  
INNER JOIN SYSCAT.TABLES B ON (Z.TABSCHEMA = B.TABSCHEMA AND Z.TABNAME = B.TABNAME)
INNER JOIN SYSCAT.DATAPARTITIONS X ON (X.TABSCHEMA = B.TABSCHEMA AND X.TABNAME = B.TABNAME AND X.SEQNO = 0)
INNER JOIN SYSCAT.TABLESPACES Y ON (X.TBSPACEID = Y.TBSPACEID)
INNER JOIN CTE1 ON (CTE1.DBPGNAME = Y.DBPGNAME)
WHERE 1 = 1
GROUP BY 
 Z.TABSCHEMA
,Z.TABNAME
,Z.DATE_CRE
,Y.DBPGNAME
,CTE1.NB_NODE
)
, CTE3 ( -- table définies dans tous les noeuds du DBPG à une date
 TABSCHEMA
,TABNAME
,DATE_CRE
) 
AS (
SELECT
 TABSCHEMA
,TABNAME
,DATE_CRE
FROM CTE2
WHERE 1=1
AND CTE2.NB_NODE_DATA = CTE2.NB_NODE
)
-- jointure finale
SELECT 
 Z.TABSCHEMA
,Z.TABNAME
,Z.DATE_CRE
,SUM(Z.NBLIG) AS SOMME 
,AVG(Z.NBLIG) AS MOYENNE
,STDDEV(Z.NBLIG) AS ECART_TYPE 
FROM TECHDBA.TAB01 Z  
INNER JOIN CTE3 ON (Z.TABSCHEMA = CTE3.TABSCHEMA AND Z.TABNAME = CTE3.TABNAME
AND Z.DATE_CRE = CTE3.DATE_CRE)
WHERE 1=1
AND Z.TABSCHEMA = 'VECEP'
GROUP BY 
 Z.TABSCHEMA
,Z.TABNAME
,Z.DATE_CRE
HAVING
SUM(Z.NBLIG) > 10000
ORDER BY
STDDEV(Z.NBLIG) DESC
WITH UR FOR FETCH ONLY;

---------------------------
-- 20 00 liste des tables distribuées
-- ex: SELECT DBPARTITIONNUM(ACCOUNT) AS NODE, COUNT(*) FROM ENTR.ACCOUNT_C8 GROUP BY DBPARTITIONNUM(ACCOUNT) ORDER BY DBPARTITIONNUM(ACCOUNT) WITH UR;
---------------------------
SELECT
'SELECT DBPARTITIONNUM(' || B.COLNAME || ') AS NODE, COUNT(*) FROM ' || trim(A.TABSCHEMA) || '.' || trim(A.TABNAME)
|| ' GROUP BY DBPARTITIONNUM(' || B.COLNAME || ')'
|| ' ORDER BY DBPARTITIONNUM(' || B.COLNAME || ') WITH UR;'
FROM SYSCAT.TABLES A
INNER JOIN SYSCAT.COLUMNS B ON
   (A.TABSCHEMA = B.TABSCHEMA
    AND A.TABNAME = B.TABNAME
    AND B.COLNO = 0)
WHERE 1=1
AND PARTITION_MODE ='H'
ORDER BY A.TABSCHEMA, A.TABNAME
;

-----------------------------------------------
-- 20 10 Différentes combinaisons de colonnes de distribution / DBPG 
-- SYSCAT.COLUMNS * SYSCAT.TABLES * SYSCAT.DATAPARTITIONS * SYSCAT.TABLESPACES  
-----------------------------------------------
SELECT
 Y.DBPGNAME
,A.COLNAME as COLNAME_1
,C.COLNAME as COLNAME_2
,D.COLNAME as COLNAME_3
,E.COLNAME as COLNAME_4
,F.COLNAME as COLNAME_5
,G.COLNAME as COLNAME_6
,H.COLNAME as COLNAME_7
,COUNT(*) as NB_TAB
FROM SYSCAT.COLUMNS A
INNER JOIN SYSCAT.TABLES B ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME AND A.PARTKEYSEQ = 1)
INNER JOIN SYSCAT.DATAPARTITIONS X ON (X.TABSCHEMA = B.TABSCHEMA AND X.TABNAME = B.TABNAME AND X.SEQNO = 0)
INNER JOIN SYSCAT.TABLESPACES Y ON (X.TBSPACEID = Y.TBSPACEID)
LEFT OUTER JOIN SYSCAT.COLUMNS C ON (C.TABSCHEMA = B.TABSCHEMA AND C.TABNAME = B.TABNAME AND C.PARTKEYSEQ = 2)
LEFT OUTER JOIN SYSCAT.COLUMNS D ON (D.TABSCHEMA = B.TABSCHEMA AND D.TABNAME = B.TABNAME AND D.PARTKEYSEQ = 3)
LEFT OUTER JOIN SYSCAT.COLUMNS E ON (E.TABSCHEMA = B.TABSCHEMA AND E.TABNAME = B.TABNAME AND E.PARTKEYSEQ = 4)
LEFT OUTER JOIN SYSCAT.COLUMNS F ON (F.TABSCHEMA = B.TABSCHEMA AND F.TABNAME = B.TABNAME AND F.PARTKEYSEQ = 5)
LEFT OUTER JOIN SYSCAT.COLUMNS G ON (G.TABSCHEMA = B.TABSCHEMA AND G.TABNAME = B.TABNAME AND G.PARTKEYSEQ = 6)
LEFT OUTER JOIN SYSCAT.COLUMNS H ON (H.TABSCHEMA = B.TABSCHEMA AND H.TABNAME = B.TABNAME AND H.PARTKEYSEQ = 7)
WHERE 1 = 1
AND A.TABSCHEMA = 'VECEP'
GROUP BY 
Y.DBPGNAME
,A.COLNAME
,C.COLNAME
,D.COLNAME
,E.COLNAME
,F.COLNAME
,G.COLNAME
,H.COLNAME
ORDER BY 
Y.DBPGNAME
,COUNT(*) DESC
,H.COLNAME
WITH UR FOR FETCH ONLY;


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
-- AND a.TABSCHEMA = 'ENTR' and A.TABNAME = 'ACCOUNT_C8' and a.COLNAME = 'ACCOUNT'
AND a.TABSCHEMA = 'ODS' and A.TABNAME = 'INV_CREANC_ICI' and a.COLNAME = 'TYP_ENREG'
ORDER BY A.TABSCHEMA, A.TABNAME, A.COLNAME ,A.TYPE, A.SEQNO	
WITH UR FOR FETCH ONLY;

----- distribution dans SYSCAT.COLUMNS COLCARD
SELECT
* 	
from SYSCAT.COLUMNS A
where 1 = 1 
AND a.TABSCHEMA = 'ODS' and A.TABNAME = 'INV_CREANC_ICI' and a.COLNAME = 'TYP_ENREG'
ORDER by a.TABSCHEMA, a.TABNAME, a.COLNO
FOR FETCH ONLY;


----- calcul distribution réelle clé distribution
SELECT TYP_ENREG, count(*) 
FROM ODS.INV_CREANC_ICI
GROUP BY TYP_ENREG
ORDER BY 2 DESC
WITH UR;
 
SELECT ENTITE, count(*) 
FROM ENTR.ADRESSES
GROUP BY ENTITE
ORDER BY 2 DESC
WITH UR;

SELECT COD_PRD_REF, count(*) 
FROM ENTR.CONTRAT
GROUP BY COD_PRD_REF
ORDER BY 2 DESC
WITH UR;


SELECT count(*) 
FROM ENTR.ACCOUNT_C8
WITH UR; 

CALL SYSPROC.ADMIN_CMD ('RUNSTATS ON TABLE ENTR.ACCOUNT_C8 WITH DISTRIBUTION AND DETAILED INDEXES ALL');
CALL SYSPROC.ADMIN_CMD ('RUNSTATS ON TABLE ENTR.ADRESSES WITH DISTRIBUTION AND DETAILED INDEXES ALL');
CALL SYSPROC.ADMIN_CMD ('RUNSTATS ON TABLE ENTR.ADRESSES WITH DISTRIBUTION ON COLUMNS (ENTITE NUM_FREQVALUES 15 NUM_QUANTILES 15)');

CALL SYSPROC.ADMIN_CMD ('RUNSTATS ON TABLE ENTR.ACCOUNT_C8 WITH DISTRIBUTION ON COLUMNS (ACCOUNT NUM_FREQVALUES 15 NUM_QUANTILES 15)');
CALL SYSPROC.ADMIN_CMD ('RUNSTATS ON TABLE ODS.INV_CREANC_ICI WITH DISTRIBUTION ON COLUMNS (TYP_ENREG NUM_FREQVALUES 15 NUM_QUANTILES 15)');

-- nombre de PARTITIONS par PARTITION GROUP
WITH CTE1 (DBPGNAME, NB_NODE) AS (
SELECT 
A.DBPGNAME
,COUNT(*) 
FROM SYSCAT.DBPARTITIONGROUPDEF A
GROUP BY A.DBPGNAME
)
SELECT * FROM CTE1
WITH UR FOR FETCH ONLY;


-------------------------------------------------
-- §17_10_00 SYSCAT.DBPARTITIONGROUPDEF Each row represents a database partition that is contained in a database partition group. 
-- ----------------------------------------------------------
-- DBPGNAME	VARCHAR (128)	 	Name of the database partition group that contains the database partition.
-- DBPARTITIONNUM	SMALLINT	 	Partition number of a database partition that is contained in the database partition group. A valid partition number is between 0 and 999, inclusive.
-- IN_USE	CHAR (1)	 	Status of the database partition.
--   A = The newly added database partition is not in the distribution map, but the containers for the table spaces in the database partition group have been created; the database partition is added to the distribution map once the REDISTRIBUTION is in progress
--   D = The database partition will be dropped when a redistribute database partition group operation has completed successfully
--   T = The newly added database partition is not in the distribution map, and it was added using the WITHOUT TABLESPACES clause; containers must be added to the table spaces in the database partition group
--   Y = The database partition is in the distribution map
-- ----------------------------------------------------------
SELECT 
 substr(A.DBPGNAME,1,20) AS DBPGNAME
 -- A.DBPGNAME
,A.DBPARTITIONNUM
,A.IN_USE	
FROM SYSCAT.DBPARTITIONGROUPDEF A
Where 1=1
-- AND A.DBPGNAME = 'EPMGROUP'
ORDER BY A.DBPGNAME ,A.DBPARTITIONNUM
WITH UR FOR FETCH ONLY;

------------------------------------------------
-- §17_20_00 SYSCAT.DBPARTITIONGROUPS Each row represents a database partition group. 
-------------------------------------------------
-- DBPGNAME VARCHAR (128)   Name of the database partition group. 
-- OWNER VARCHAR (128)   Authorization ID of the owner of the database partition group. 
-- OWNERTYPE CHAR (1)   
--  S = The owner is the system
--  U = The owner is an individual user
-- PMAP_ID SMALLINT   Identifier for the distribution map in the SYSCAT.PARTITIONMAPS catalog view. 
-- REDISTRIBUTE_PMAP_ID SMALLINT   Identifier for the distribution map currently being used for redistribution; -1 if redistribution is currently not in progress. 
-- CREATE_TIME TIMESTAMP   Creation time of the database partition group. 
-- DEFINER VARCHAR (128)   Authorization ID of the owner of the database partition group. 
-- REMARKS VARCHAR (254) Y User-provided comments, or the null value. 
-------------------------------------------------
SELECT
 substr(A.DBPGNAME,1,20) AS DBPGNAME
,substr(A.OWNER,1,10) AS OWNER
,A.OWNERTYPE
,A.PMAP_ID
,A.REDISTRIBUTE_PMAP_ID  
,A.CREATE_TIME
,substr(A.DEFINER,1,10) AS DEFINER
,substr(A.REMARKS,1,30) AS REMARKS
FROM SYSCAT.DBPARTITIONGROUPS A
ORDER BY 1
;  



-- nb objets d'un schéma
SELECT TABSCHEMA, TYPE, PARTITION_MODE, count(*) as NB_TAB
FROM SYSCAT.TABLES
WHERE 1=1 
--AND TYPE='T'
AND TABSCHEMA = 'VECEP'
GROUP BY  TABSCHEMA, TYPE, PARTITION_MODE
;


--CALL SYSPROC.ADMIN_CMD ('REDISTRIBUTE DATABASE PARTITION GROUP LDPG NOT ROLLFORWARD RECOVERABLE UNIFORM TABLE (ENTR.CLIENT_BR) ONLY STOP AT 2014-06-19-15.10.45.534688');



 ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
 