---------------------------------------------------------
-- test SET SESSION AUTHORIZATION sur base sample / DB2 10.1 
-- table TABSES01 créée par ADMIN
-- USR01 droit SELECT sur TABSES01 
-- USR02 pas droit SELECT sur TABSES01 
-- connexion par USR02 => prend identité de URS01 pour SELECT
---------------------------------------------------------
--- connect ADMIN --------------------
DROP TABLE DBA.TABSES01;
CREATE TABLE DBA.TABSES01
( COL1 CHAR(1));
INSERT INTO DBA.TABSES01 VALUES('1');

GRANT SELECT ON TABLE DBA.TABSES01 TO USER USR01;
GRANT SETSESSIONUSER ON USER USR01 TO USER USR02;

--- connect USR02 --------------------
SET SESSION AUTHORIZATION USR01;
values current user;
values SESSION_USER;
SELECT * FROM DBA.TABSES01;
