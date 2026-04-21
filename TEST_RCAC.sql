---------------------------------------------------------
-- test RCAC sur base sample / DB2 10.1 prepa exam 610.pdf
-- créé par ADMIN
-- Lee  USR01 ExampleHMO Physician. He belongs to the PCP role.
-- Jane USR02 Drug researcher at Innovative Pharmaceutical Company, a ExampleHMO
--            partner. She belongs to the DRUG_RESEARCH role.
-- John USR03 ExampleHMO Accounting Department. He belongs to the ACCOUNTING role.
-- Tom  USR04 ExampleHMO Membership Officer. He belongs to the MEMBERSHIP role.
-- Bob  USR05 ExampleHMO Patient. He belongs to the PATIENT role. 
---------------------------------------------------------
DROP ROLE PCP;
DROP ROLE DRUG_RESEARCH;
DROP ROLE ACCOUNTING;
DROP ROLE MEMBERSHIP;
DROP ROLE PATIENT;
DROP TABLE PATIENT;
DROP TABLE PATIENTCHOICE;
DROP TABLE ACCT_HISTORY;

--Creating roles and granting authority
CREATE ROLE PCP;
CREATE ROLE DRUG_RESEARCH;
CREATE ROLE ACCOUNTING;
CREATE ROLE MEMBERSHIP;
CREATE ROLE PATIENT;

GRANT ROLE PCP TO USER USR01;
GRANT ROLE DRUG_RESEARCH TO USER USR02;
GRANT ROLE ACCOUNTING TO USER USR03;
GRANT ROLE MEMBERSHIP TO USER USR04;
GRANT ROLE PATIENT TO USER USR05;
GRANT ROLE DRUG_RESEARCH TO USER DB2ADMIN;

VALUES current user;
GRANT ROLE DRUG_RESEARCH TO USER ADMIN; -- connexion DB2ADMIN


--Patient table storing information regarding patient
CREATE TABLE PATIENT (
SSN CHAR(11),
USERID VARCHAR(18),
NAME VARCHAR(128),
ADDRESS VARCHAR(128),
PHARMACY VARCHAR(250),
ACCT_BALANCE DECIMAL(12,2) WITH DEFAULT,
PCP_ID VARCHAR(18)
);
--Patientchoice table which stores what patient opts
--to expose regarding his health information
CREATE TABLE PATIENTCHOICE (
SSN CHAR(11),
CHOICE VARCHAR(128),
VALUE VARCHAR(128)
);
--Log table to track account balance
CREATE TABLE ACCT_HISTORY(
SSN CHAR(11),
BEFORE_BALANCE DECIMAL(12,2),
AFTER_BALANCE DECIMAL(12,2),
WHEN DATE,
BY_WHO VARCHAR(20)
);


--Grant authority
GRANT SELECT, UPDATE ON TABLE PATIENT TO ROLE PCP;
GRANT SELECT ON TABLE PATIENT TO ROLE DRUG_RESEARCH;
GRANT SELECT, UPDATE ON TABLE PATIENT TO ROLE ACCOUNTING;
GRANT SELECT ON TABLE ACCT_HISTORY TO ROLE ACCOUNTING;
GRANT SELECT, UPDATE, INSERT ON TABLE PATIENT TO ROLE MEMBERSHIP;
GRANT INSERT ON TABLE PATIENTCHOICE TO ROLE MEMBERSHIP;
GRANT SELECT ON TABLE PATIENT TO ROLE PATIENT;
GRANT SELECT, ALTER ON TABLE PATIENT TO USER ALEX;
GRANT ALTER, SELECT ON TABLE PATIENT TO USER PAUL;
GRANT INSERT ON TABLE ACCT_HISTORY TO USER PAUL;

--Insert patient data
INSERT INTO PATIENT
VALUES('123-55-1234', 'MAX', 'Max', 'First Strt', 'hypertension', 89.70,'USR01');
INSERT INTO PATIENTCHOICE
VALUES('123-55-1234', 'drug-research', 'opt-out');
INSERT INTO PATIENT
VALUES('123-58-9812', 'MIKE', 'Mike', 'Long Strt', null, 8.30,'JAMES');
INSERT INTO PATIENTCHOICE
VALUES('123-58-9812', 'drug-research', 'opt-out');
INSERT INTO PATIENT
VALUES('123-11-9856', 'SAM', 'Sam', 'Big Strt', null, 0.00,'USR01');
INSERT INTO PATIENTCHOICE
VALUES('123-11-9856', 'drug-research', 'opt-in');
INSERT INTO PATIENT
VALUES('123-19-1454', 'DUG', 'Dug', 'Good Strt', null, 0.00,'JAMES');
INSERT INTO PATIENTCHOICE
VALUES('123-19-1454', 'drug-research', 'opt-in');

CREATE PERMISSION ROW_ACCESS ON PATIENT
-------------------------------------------------------
-- Accounting information:
-- ROLE PATIENT is allowed to access his or her own row
-- ROLE PCP is allowed to access his or her patients' rows
-- ROLE MEMBERSHIP, ACCOUNTING, and DRUG_RESEARCH are
-- allowed to access all rows
------------------------------------------------------------
FOR ROWS WHERE(
VERIFY_ROLE_FOR_USER(SESSION_USER,'PATIENT') = 1
AND PATIENT.USERID = SESSION_USER) 
OR
(VERIFY_ROLE_FOR_USER(SESSION_USER,'PCP') = 1
AND PATIENT.PCP_ID = SESSION_USER) 
OR
(VERIFY_ROLE_FOR_USER(SESSION_USER,'MEMBERSHIP') = 1 OR
VERIFY_ROLE_FOR_USER(SESSION_USER,'ACCOUNTING') = 1 OR
VERIFY_ROLE_FOR_USER(SESSION_USER, 'DRUG_RESEARCH') = 1)
ENFORCED FOR ALL ACCESS
ENABLE;

ALTER TABLE PATIENT ACTIVATE ROW ACCESS CONTROL;

--Create a Column MASK ON ACCT_BALANCE column on the PATIENT table
CREATE MASK ACCT_BALANCE_MASK ON PATIENT FOR
------------------------------------------------------------
-- Accounting information:
-- Role ACCOUNTING is allowed to access the full information
-- on column ACCT_BALANCE.
-- Other roles accessing this column will strictly view a
-- zero value.
------------------------------------------------------------
COLUMN ACCT_BALANCE RETURN
CASE WHEN VERIFY_ROLE_FOR_USER(SESSION_USER,'ACCOUNTING') = 1
THEN ACCT_BALANCE
ELSE 0.00
END
ENABLE;

--Activate column access control to implement column masks
ALTER TABLE PATIENT ACTIVATE COLUMN ACCESS CONTROL;


CREATE MASK SSN_MASK ON PATIENT FOR
----------------------------------------------------
-- Personal contact information:
-- Roles PATIENT, PCP, MEMBERSHIP, and ACCOUNTING are allowed
-- to access the full information on columns SSN, USERID, NAME,
-- and ADDRESS. Other roles accessing these columns will
-- strictly view a masked value.
-----------------------------------------------------
COLUMN SSN RETURN
CASE WHEN
VERIFY_ROLE_FOR_USER(SESSION_USER,'PATIENT') = 1 OR
VERIFY_ROLE_FOR_USER(SESSION_USER,'PCP') = 1 OR
VERIFY_ROLE_FOR_USER(SESSION_USER,'MEMBERSHIP') = 1 OR
VERIFY_ROLE_FOR_USER(SESSION_USER,'ACCOUNTING') = 1
THEN SSN
ELSE CHAR('XXX-XX-' || SUBSTR(SSN,8,4)) END
ENABLE;

CREATE MASK PHARMACY_MASK ON PATIENT FOR
--------------------------------------------------------
-- Medical information:
-- Role PCP is allowed to access the full information on
-- column PHARMACY.
-- For the purposes of drug research, Role DRUG_RESEARCH can
-- conditionally see a patient's medical information
-- provided that the patient has opted-in.
-- In all other cases, null values are rendered as column
-- values.
----------------------------------------------------
COLUMN PHARMACY RETURN
CASE WHEN
VERIFY_ROLE_FOR_USER(SESSION_USER,'PCP') = 1 OR
(VERIFY_ROLE_FOR_USER(SESSION_USER,'DRUG_RESEARCH')=1
AND
EXISTS (SELECT 1 FROM PATIENTCHOICE C
WHERE PATIENT.SSN = C.SSN AND C.CHOICE = 'drug-research' AND C.VALUE = 'opt-in'))
THEN PHARMACY
ELSE NULL
END
ENABLE;

INSERT INTO PATIENT
VALUES('123-45-6789', 'USR05', 'USR05', '123 Some St.', 'hypertension', 9.00,'USR01');
INSERT INTO PATIENTCHOICE
VALUES('123-45-6789', 'drug-research', 'opt-in');

Select * FROM PATIENT WHERE NAME = 'USR05';
Select * FROM ADMIN.PATIENT;

UPDATE PATIENT SET PHARMACY = 'codeine' WHERE NAME = 'USR05';
Select * FROM PATIENT WHERE NAME = 'USR05';






