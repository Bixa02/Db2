---------------------------------------------------------
-- test TRANSFER OWNERSHIP sur base sample / DB2 10.1 
-- table TAB01 créée par ADMIN 
-- transferts droits à USR01
---------------------------------------------------------
--- connect ADMIN  --------------------
DROP TABLE DBA.TABTO01;
CREATE TABLE DBA.TABTO01
( COL1 CHAR(1));
INSERT INTO DBA.TABTO01 VALUES('1');

SELECT * FROM SYSCAT.TABAUTH 
WHERE TABNAME = 'TABTO01';

-- GRANTOR  GRANTORTYPE GRANTEE  GRANTEETYPE TABSCHEMA TABNAME CONTROLAUTH ALTERAUTH DELETEAUTH INDEXAUTH INSERTAUTH REFAUTH SELECTAUTH UPDATEAUTH
-- -------- ----------- -------- ----------- --------- ------- ----------- --------- ---------- --------- ---------- ------- ---------- ----------
-- SYSIBM   S           ADMIN    U           DBA       TABTO01 Y           G         G          G         G          G       G          G

TRANSFER OWNERSHIP OF TABLE DBA.TABTO01 TO USER USR01 PRESERVE PRIVILEGES;

-- GRANTOR  GRANTORTYPE GRANTEE  GRANTEETYPE TABSCHEMA TABNAME CONTROLAUTH ALTERAUTH DELETEAUTH INDEXAUTH INSERTAUTH REFAUTH SELECTAUTH UPDATEAUTH
-- -------- ----------- -------- ----------- --------- ------- ----------- --------- ---------- --------- ---------- ------- ---------- ----------
-- SYSIBM   S           ADMIN    U           DBA       TABTO01 Y           G         G          G         G          G       G          G
-- SYSIBM   S           USR01    U           DBA       TABTO01 Y           G         G          G         G          G       G          G
