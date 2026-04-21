CREATE TABLE DBA.T01 (col1 INTEGER NOT NULL);

CREATE VIEW DBA.V1 AS SELECT COL1 FROM DBA.T01 WHERE COL1 > 10;

CREATE VIEW DBA.V2 AS SELECT COL1 FROM DBA.V1 WHERE COL1 < 40 
WITH LOCAL CHECK OPTION
;

CREATE VIEW DBA.V3 AS SELECT COL1 FROM DBA.V2 WHERE COL1 < 50;

INSERT INTO DBA.V3 (COL1)  VALUES (5); -- OK
INSERT INTO DBA.V1 (COL1)  VALUES (5); -- OK

INSERT INTO DBA.V3 (COL1)  VALUES (50); -- KO The resulting row of the insert or update operation does not conform to the view definition.. SQLCODE=-161

INSERT INTO DBA.V2 (COL1)  VALUES (50); -- KO The resulting row of the insert or update operation does not conform to the view definition.. SQLCODE=-161