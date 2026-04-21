----------------------------------
-- extraction commentaires 
-- 1) CTE1 : liste tables
----------------------------------
with CTE1 ( TABSCHEMA, TABNAME ) as ( 
VALUES 
('CMWSYS', 'CMWD_ACTEUR_ACTEUR_MSTR_S'),
('CMWSYS', 'CMWD_ACTEUR_ACTEUR_MSTR_M'),
('CMWSYS', 'CMWD_ACTEUR_ACTEUR_MSTR_Q'),
('CMWSYS', 'CMWD_ACTEUR_ACTEUR_MSTR_H')
)
SELECT  
 --B.REMARKS
COALESCE('COMMENT ON TABLE '|| trim(B.TABSCHEMA) || '.' || trim(B.TABNAME) || ' IS ''' || REPLACE(B.REMARKS, '''', '''''') || ''';', ' ') 
 FROM SYSCAT.TABLES B  
INNER JOIN CTE1 
ON ( B.TABSCHEMA = CTE1.TABSCHEMA AND B.TABNAME = CTE1.TABNAME)
WHERE 1=1
ORDER BY  B.TABSCHEMA, B.TABNAME
FOR FETCH ONLY
;


select REPLACE(REMARKS, '''', '''''') from syscat.tables where tabschema = 'CMWSYS' and tabname = 'CMWF_IPPI_DOSSIER_PRET_IMMOBILIER' with ur;