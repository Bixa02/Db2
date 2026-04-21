-- recherche tables temporales dans le catalogue
-- TEMPORALTYPE	CHAR (1)	 	Type of temporal table.
-- 	A = Application-period temporal table
-- 	B = Bitemporal table
-- 	N = Not a temporal table
-- 	S = System-period temporal table
SELECT * FROM SYSCAT.TABLES A
WHERE 1=1
AND a.TEMPORALTYPE <> 'N'
;

---------------------------------------------
-- System Period
---------------------------------------------
DROP TABLE DBA.policy_info;
DROP TABLE DBA.hist_policy_info;

-- table d'origine avec timestamp
CREATE TABLE DBA.policy_info
(
policy_id CHAR(4) NOT NULL,
coverage INT NOT NULL,
-- données technique
sys_start TIMESTAMP(12) NOT NULL GENERATED ALWAYS AS ROW BEGIN,
sys_end TIMESTAMP(12) NOT NULL GENERATED ALWAYS AS ROW END,
ts_id TIMESTAMP(12) NOT NULL GENERATED ALWAYS AS TRANSACTION START ID,
-- en cachant les données technique
-- sys_start TIMESTAMP(12) NOT NULL GENERATED ALWAYS AS ROW BEGIN IMPLICITLY HIDDEN,
-- sys_end TIMESTAMP(12) NOT NULL GENERATED ALWAYS AS ROW END IMPLICITLY HIDDEN,
-- ts_id TIMESTAMP(12) NOT NULL GENERATED ALWAYS AS TRANSACTION START ID IMPLICITLY HIDDEN,
PERIOD SYSTEM_TIME (sys_start, sys_end)
);

-- préparation table historique par copie de la table d'origine
CREATE TABLE DBA.hist_policy_info LIKE DBA.policy_info;

-- ajout des timestamp pour transformation en table temporale système 
-- et lien à la table historique
ALTER TABLE DBA.policy_info ADD VERSIONING USE HISTORY TABLE DBA.hist_policy_info;

--
INSERT INTO  DBA.policy_info(policy_id, coverage)
VALUES('A123',12000), ('B345',18000), ('C567',20000);

UPDATE  DBA.policy_info
SET coverage = 25000
WHERE policy_id = 'C567';

SELECT * FROM DBA.policy_info;
SELECT * FROM DBA.hist_policy_info;

-- lecture valeur précédente à la création
SELECT 
* 
FROM DBA.policy_info
FOR SYSTEM_TIME AS OF '2014-04-07 18:23:47.424623';


-- on peut changer l'heure système SYSTEM_TIME ou BUSINESS_TIME des tables temporales, pour changer la date de recherche
-- sans utiliser une variable avec AS OF 
values (CURRENT TEMPORAL SYSTEM_TIME);
SELECT * FROM DBA.policy_info;
SET CURRENT TEMPORAL SYSTEM_TIME = CURRENT TIMESTAMP - 1 YEAR;
values (CURRENT TEMPORAL SYSTEM_TIME);
SELECT * FROM DBA.policy_info;

---------------------------------------------
-- Application period
---------------------------------------------
DROP TABLE DBA.policy_info;

CREATE TABLE DBA.policy_info
(
policy_id CHAR(4) NOT NULL,
coverage INT NOT NULL,
bus_start DATE NOT NULL,
bus_end DATE NOT NULL,
PERIOD BUSINESS_TIME (bus_start, bus_end)
);

-- optionnel pour empecher recouvrement
CREATE UNIQUE INDEX ix_policy
ON DBA.policy_info (policy_id, BUSINESS_TIME WITHOUT OVERLAPS);

INSERT INTO DBA.policy_info VALUES('A123',12000,'2008-01-01','2008-07-01');
INSERT INTO DBA.policy_info VALUES('A123',16000,'2008-07-01','2009-01-01');
INSERT INTO DBA.policy_info VALUES('A123',16000,'2008-06-01','2008-08-01'); -- plante car recouvre période existante
INSERT INTO DBA.policy_info VALUES('B345',18000,'2008-01-01','2009-01-01');
INSERT INTO DBA.policy_info VALUES('C567',20000,'2008-01-01','2009-01-01');

SELECT * FROM DBA.policy_info
ORDER BY POLICY_ID, BUS_START ;

UPDATE  DBA.policy_info
SET coverage = 18500, bus_start = '2008-03-01'
WHERE policy_id = 'B345'
AND coverage=18000;

UPDATE DBA.policy_info
FOR PORTION OF BUSINESS_TIME FROM '2008-06-01' TO '2008-08-01'
SET coverage = 14000
WHERE policy_id = 'A123';

SELECT * FROM DBA.policy_info
FOR BUSINESS_TIME AS OF '2008-01-01'
WHERE 1=1
ORDER BY POLICY_ID, BUS_START ;

-- on peut changer l'heure système SYSTEM_TIME ou BUSINESS_TIME des tables temporales, pour changer la date de recherche
-- sans utiliser une variable avec AS OF 
values (CURRENT TEMPORAL BUSINESS_TIME);
SELECT * FROM DBA.policy_info
ORDER BY POLICY_ID, BUS_START ;
SET CURRENT TEMPORAL BUSINESS_TIME = CURRENT TIMESTAMP - 1 YEAR;
values (CURRENT TEMPORAL BUSINESS_TIME);
SELECT * FROM DBA.policy_info
ORDER BY POLICY_ID, BUS_START ;

