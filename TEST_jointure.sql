


----------------
-- TAB01 table 
-----------------
DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 ( 
 C1 SMALLINT NOT NULL)
IN DBA_D INDEX IN DBA_I
COMPRESS YES;
COMMENT ON TABLE DBA.TAB01 IS 'test Pascal DABADIE';

INSERT INTO  DBA.TAB01 VALUES(0),(1),(2),(3),(4),(5);


----------------
-- TAB02 table 
-----------------
DROP TABLE DBA.TAB02;
CREATE TABLE DBA.TAB02 ( 
 C1 SMALLINT NOT NULL)
IN DBA_D INDEX IN DBA_I
COMPRESS YES;
COMMENT ON TABLE DBA.TAB02 IS 'test Pascal DABADIE';

INSERT INTO  DBA.TAB02 VALUES(1),(2),(4),(5),(10);


----------------
-- TAB01 INNER JOIN TAB02 
-----------------
Select
A.C1, B.C1
FROM DBA.TAB01 A
INNER JOIN DBA.TAB02 B
ON (A.C1 = B.C1)
order by A.C1, B.C1
WITH UR;

----------------
-- TAB01 LEFT OUTER JOIN TAB02 
-----------------
Select
A.C1, B.C1
FROM DBA.TAB01 A
LEFT OUTER JOIN DBA.TAB02 B
ON (A.C1 = B.C1)
order by A.C1, B.C1
WITH UR;

----------------
-- TAB01 RIGHT OUTER JOIN TAB02 
-----------------
Select
A.C1, B.C1
FROM DBA.TAB01 A
RIGHT OUTER JOIN DBA.TAB02 B
ON (A.C1 = B.C1)
order by A.C1, B.C1
WITH UR;

----------------
-- TAB01 FULL OUTER JOIN TAB02 
-----------------
Select
A.C1, B.C1
FROM DBA.TAB01 A
FULL OUTER JOIN DBA.TAB02 B
ON (A.C1 = B.C1)
order by A.C1, B.C1
WITH UR;


----------------
-- TAB01 CROSS JOIN TAB02 
-----------------
Select
A.C1, B.C1
FROM DBA.TAB01 A
CROSS JOIN DBA.TAB02 B
order by A.C1, B.C1
WITH UR;

Select
A.C1, B.C1
FROM DBA.TAB01 A, 
DBA.TAB02 B
order by A.C1, B.C1
WITH UR;














