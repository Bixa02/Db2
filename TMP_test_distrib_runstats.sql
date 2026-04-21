-- on veut lancer des runstats en parallèle sur n job
-- pour distribuer on se base sur la durée réelle des runstats dans l'historique
-- pour les tables absentes de l'historique, on se base sur le volume pour estimer le temps. 

-- base courante
CREATE OR REPLACE VARIABLE DB CHAR(8) CONSTANT ('NETDB');
values(DB);

declare global temporary table 
session.T1(
 TABSCHEMA	CHAR(20) NOT NULL
,TABNAME CHAR(50) NOT NULL
,DUREE_SEC SMALLINT
,VOLUME SMALLINT
) 
on commit preserve rows not logged with replace
;

--INSERT INTO session.TIME VALUES ('N_01', current timestamp, null);


INSERT INTO SESSION.T1 
-- durée moyenne par table ---------------------------------------------------
WITH 
D --- début de runstat
(
 DBNAME
,OBJNAME_QUALIFIER	
,OBJNAME
,TIMESTAMP 
,APPL_ID 
) AS 
(
SELECT
 DBNAME
,OBJNAME_QUALIFIER	
,OBJNAME
,TIMESTAMP 
,APPL_ID 
from table(sysproc.pd_get_diag_hist
       ('optstats', 'EX', 'NONE', NULL, NULL) )  
WHERE 1=1
AND EVENTTYPE = 'COLLECT'
AND PROBE = 10 -- start
AND TIMESTAMP > current_timestamp - 100 DAYS
)
,
F --- fin de runstat
(
 DBNAME
,OBJNAME_QUALIFIER	
,OBJNAME
,TIMESTAMP 
,APPL_ID 
) AS 
(
SELECT
 DBNAME
,OBJNAME_QUALIFIER	
,OBJNAME
,TIMESTAMP 
,APPL_ID 
from table(sysproc.pd_get_diag_hist
       ('optstats', 'EX', 'NONE', NULL, NULL) )  
WHERE 1=1
AND EVENTTYPE = 'COLLECT'
AND PROBE = 220 -- fin
AND TIMESTAMP > current_timestamp - 100 DAYS
)
--------- jointure D * F 
SELECT 
 D.OBJNAME_QUALIFIER	
,D.OBJNAME
,AVG(TIMESTAMPDIFF(2, CAST(F.TIMESTAMP - D.TIMESTAMP AS CHAR(22))))  AS DUREE_sec
,NULL
FROM D
LEFT OUTER JOIN F ON (
        D.APPL_ID = F.APPL_ID
    AND D.DBNAME = F.DBNAME
    AND D.OBJNAME_QUALIFIER = F.OBJNAME_QUALIFIER
    AND D.OBJNAME = F.OBJNAME
) 
WHERE 1=1
AND D.DBNAME = DB -- variable
AND D.OBJNAME_QUALIFIER NOT IN ('SYSIBM', 'SYSTOOLS')
GROUP BY
 D.OBJNAME_QUALIFIER	
,D.OBJNAME
ORDER BY 
 3 DESC
,D.OBJNAME_QUALIFIER	
,D.OBJNAME
;


INSERT INTO SESSION.T1
SELECT 
 A.TABSCHEMA
,A.TABNAME
,NULL
,(A.DATA_OBJECT_P_SIZE + A.INDEX_OBJECT_P_SIZE)/ (1024) AS TAB_SIZE_MO
FROM SYSIBMADM.ADMINTABINFO A
WHERE NOT EXISTS 
( SELECT 1 FROM SESSION.T1 B
 WHERE A.TABSCHEMA = B.TABSCHEMA
 AND A.TABNAME = B.TABNAME)
;

SELECT * 
FROM SESSION.T1 A
ORDER BY A.TABSCHEMA, A.TABNAME
;

-------------------------------------------------------
-- §110_60 1x SYSIBMADM.ADMINTABINFO calcul volume taille objets table index LOB, format LARGE
-- taille totale objets table
-------------------------------------------------------
SELECT 
 A.TABSCHEMA
,A.TABNAME	
,(A.DATA_OBJECT_P_SIZE + A.INDEX_OBJECT_P_SIZE)/ (1024) AS TAB_SIZE_MO
FROM SYSIBMADM.ADMINTABINFO A
WHERE 1= 1
ORDER BY 
A.DATA_OBJECT_P_SIZE desc
WITH UR FOR FETCH ONLY;  

SELECT
 TABSCHEMA
,TABNAME 
,DUREE_SEC
,VOLUME 
FROM SESSION.T1
;

SELECT 
 A.TABSCHEMA
,A.TABNAME
FROM SYSCAT.TABLES A
WHERE NOT EXISTS 
( SELECT 1 FROM SESSION.T1 B
 WHERE A.TABSCHEMA = B.TABSCHEMA
 AND A.TABNAME = B.TABNAME)
;



SELECT 
 A.TABSCHEMA
,A.TABNAME
,NULL
,(A.DATA_OBJECT_P_SIZE + A.INDEX_OBJECT_P_SIZE)/ (1024) AS TAB_SIZE_MO
FROM SYSIBMADM.ADMINTABINFO A
WHERE NOT EXISTS 
( SELECT 1 FROM SESSION.T1 B
 WHERE A.TABSCHEMA = B.TABSCHEMA
 AND A.TABNAME = B.TABNAME)
;


