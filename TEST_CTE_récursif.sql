-- §A200_10 TEST SQL CTE récursive: parser une colonne de texte qui contient une liste de nom pour séparer chaque nom
DROP TABLE DBA.TEST10;
CREATE TABLE DBA.TEST10 (
PROJET	CHAR(3),
LIST	VARCHAR(100)
);

INSERT INTO DBA.TEST10 (
VALUES ('PR1', 'Pascal, Olivier, Stéphane'),
       ('PR2', 'Pascal, Antoine')
       );
       
SELECT * FROM DBA.TEST10;       

-- liste des user du projet PR1
WITH CTE1 (LVL, PROJET, NOM, END_LIST) AS (
-- graine
SELECT 1, PROJET,
        -- nom de gauche
        CASE WHEN LOCATE(',',LIST) > 0 
        THEN TRIM(LEFT(LIST, LOCATE(',',LIST)-1))
        ELSE TRIM(LIST)
        END,
        -- suite chaîne
        CASE WHEN LOCATE(',',LIST) > 0 
        THEN SUBSTR(LIST, LOCATE(',',LIST)+1)
        ELSE ''
        END
 FROM DBA.TEST10
 -- récursion
 UNION ALL
 SELECT LVL + 1, PROJET,
        -- nom de gauche
        CASE WHEN LOCATE(',',END_LIST) > 0 
        THEN TRIM(LEFT(END_LIST, LOCATE(',',END_LIST)-1))
        ELSE TRIM(END_LIST)
        END,
        -- suite chaîne
        CASE WHEN LOCATE(',',END_LIST) > 0 
        THEN SUBSTR(END_LIST, LOCATE(',',END_LIST)+1)
        ELSE ''
        END
FROM CTE1  
WHERE LVL < 10 AND NOM <> ''      
 )
 SELECT NOM FROM CTE1
 WHERE PROJET = 'PR1';    
 
 
 ------------------
 -- §500_70_10 GENERATION liste avec numéro par requête récursive / SET TABLESPACE CONTAINERS FOR 249 USING AUTOMATIC STORAGE;
   WITH CTE1 (LVL) AS (
 SELECT 
 0
 FROM  SYSIBM.dual
 UNION ALL
 SELECT 
 LVL + 1
 FROM  CTE1
 WHERE LVL < 256
  )
SELECT 
'SET TABLESPACE CONTAINERS FOR '
concat trim(char(LVL))
concat ' USING AUTOMATIC STORAGE;'
FROM CTE1;
 
 
 
 
 
      