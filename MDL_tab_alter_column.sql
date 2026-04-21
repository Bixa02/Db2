------------------------------------------------------------ 
-- modèle d'alter colonne de table
------------------------------------------------------------

SELECT COUNT(*) FROM SCH01.TAB01 WITH UR;

-- vérif table
SELECT  *
FROM SYSCAT.TABLES a
WHERE 1=1 
AND a.TABSCHEMA = 'SCH01' 
AND a.TABNAME =  'TAB01'
FOR FETCH ONLY;

-- vérif structure table
SELECT  *
FROM SYSCAT.COLUMNS a
WHERE 1=1 
AND a.TABSCHEMA = 'SCH01' 
AND a.TABNAME =  'TAB01'
ORDER BY COLNO
FOR FETCH ONLY;

-- recherche si vues dépendantes
SELECT * 
FROM SYSCAT.TABDEP A 
WHERE 1=1
AND a.TABSCHEMA = 'SCH01'  
AND a.TABNAME = 'TAB01'
FOR FETCH ONLY
;

--------------------------------------------------------------

alter table SCH01.TAB01 ALTER COLUMN COL1 SET DATA TYPE CHAR(100);
ALTER TABLE SCH01.TAB01 ADD COLUMN COL1 DECIMAL(9, 2);

COMMENT ON COLUMN SCH01.TAB01.COL1 IS ' ';

--------------------------------------------------------------


-- reorg
CALL SYSPROC.ADMIN_CMD ('reorg table SCH01.TAB01 allow read access');
CALL SYSPROC.ADMIN_CMD ('reorg indexes all for table SCH01.TAB01 allow read access');

-- runstats
CALL SYSPROC.ADMIN_CMD ('RUNSTATS ON TABLE SCH01.TAB01 WITH DISTRIBUTION AND DETAILED INDEXES ALL allow read access');
