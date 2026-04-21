--------------------------------- 
-- generation ddl creation des tablespaces a partir de DBA.TAB01 
-- 30/07/2015 P DABADIE  V1.9 reco JMB du 27/07/15
----------------------------------
WITH A (TBS_D, TBS_I, PG_SIZE) AS (
 SELECT DISTINCT TBS_D, TBS_I, PG_SIZE 
 FROM DBA.TAB01)
  SELECT 
 -- data
 'CREATE TABLESPACE ' ||
 trim(A.TBS_D) ||
 ' IN DATABASE PARTITION GROUP IBMDEFAULTGROUP PAGESIZE ' || PG_SIZE || ' K' ||   
 ' MANAGED BY AUTOMATIC STORAGE BUFFERPOOL BP' ||  PG_SIZE || 'K;' 
--  concat chr(13) concat -- CR saut de ligne windows
  concat chr(10) concat -- saut de ligne unix
 'COMMENT ON TABLESPACE ' ||  
 trim(A.TBS_D) || 
 ' IS ''Tablespace de DATA'';'
 -- index
 concat chr(10) concat -- saut de ligne unix
 'CREATE TABLESPACE ' ||
 trim(A.TBS_I) ||
 ' IN DATABASE PARTITION GROUP IBMDEFAULTGROUP PAGESIZE ' || PG_SIZE || ' K' ||   
 ' MANAGED BY AUTOMATIC STORAGE BUFFERPOOL BP' ||  PG_SIZE || 'K;'  
--  concat chr(13) concat -- CR saut de ligne windows
  concat chr(10) concat -- saut de ligne unix
 'COMMENT ON TABLESPACE ' ||  
 trim(A.TBS_I) || 
 ' IS ''Tablespace d''''INDEX'';'
FROM A 
ORDER BY  1
FOR READ ONLY WITH UR
; 