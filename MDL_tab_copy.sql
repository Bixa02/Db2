------------------------------------------------------------ 
-- modèle de copie de table
------------------------------------------------------------
SELECT COUNT(*) FROM SCH01.TAB01 WITH UR;

-- vérif table
SELECT  *
FROM SYSCAT.TABLES a
WHERE 1=1 
AND a.TABSCHEMA = 'SCH01' 
AND a.TABNAME =  'TAB01'
FOR FETCH ONLY;


CREATE TABLE SCH01.TAB01_SAVE20130318 LIKE SCH01.TAB01
IN S04K01 NOT LOGGED INITIALLY ;
INSERT INTO SCH01.TAB01_SAVE20130318 
(SELECT * FROM SCH01.TAB01);

--DROP TABLE W01A.TWO505_SAVE20130227 ;

-- recherche tables de sauvegardes existantes
SELECT  *
FROM SYSCAT.TABLES a
WHERE 1=1 
--AND a.TABSCHEMA = 'SCH01' 
AND (a.TABNAME like '%20%'
OR a.TABNAME like '%SAV%'
OR a.TABNAME like '%BCK%'
OR a.TABNAME like '%BACK%')
FOR FETCH ONLY;

--DROP TABLE W01A.TWO505_SAVE20130227 ;