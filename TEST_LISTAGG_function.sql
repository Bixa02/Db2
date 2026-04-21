--CREATE SCHEMA DBA;
--COMMENT ON SCHEMA DBA IS 'schéma de test';
DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 ( C1 SMALLINT NOT NULL, C2 CHAR(5));
INSERT INTO DBA.TAB01 VALUES (1,'aaaa'), (1,'ffea'),(2,'feff');

SELECT C2 
FROM DBA.TAB01;

SELECT LISTAGG(C2, '/') 
FROM DBA.TAB01;
--  aaaa /ffea /feff 

SELECT LISTAGG(C2, '/')
WITHIN GROUP (ORDER BY C2) 
FROM DBA.TAB01
GROUP BY C1;
-- aaaa /ffea 
-- feff 














