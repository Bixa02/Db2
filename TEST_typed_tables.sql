-------------------------------------
-- distinct type
-------------------------------------
DROP TABLE DBA.EMPLOYEE;
DROP TYPE T_EDUC; -- supprimer table avant


CREATE DISTINCT TYPE T_EDUC AS SMALLINT WITH COMPARISONS;

CREATE TABLE DBA.EMPLOYEE
(EMPNO CHAR(6) NOT NULL,
FIRSTNME VARCHAR(12) NOT NULL,
LASTNAME VARCHAR(15) NOT NULL,
EDLEVEL T_EDUC);

INSERT INTO DBA.EMPLOYEE VALUES ('000001', 'dabadie', 'Pascal', 8);
SELECT * FROM DBA.EMPLOYEE;

-------------------------------------
-- type hierarchy
--  define a structured type to represent a person, with age and address attributes,
--------------------------------------
DROP TABLE DBA.BUSINESSUNIT;
DROP TYPE DBA.Employee_t; 
DROP TYPE DBA.BusinessUnit_t;
DROP TYPE DBA.Student_t;
DROP TYPE DBA.Person_t;
DROP TYPE DBA.Address_t;

CREATE TYPE DBA.BusinessUnit_t AS
(Name VARCHAR(20),
Headcount INT)
MODE DB2SQL;

CREATE TYPE DBA.Address_t AS
(NUMVOIE INT,
RUE VARCHAR(20),
CODEPOSTAL CHAR(5)
)
MODE DB2SQL;

CREATE TYPE DBA.Person_t AS
(Name VARCHAR(20),
Age INT,
Address DBA.Address_t)
INSTANTIABLE
REF USING VARCHAR(13) FOR BIT DATA
MODE DB2SQL;

CREATE TYPE DBA.Employee_t UNDER DBA.Person_t AS
(SerialNum INT,
Salary DECIMAL(9,2),
Dept REF(DBA.BusinessUnit_t))
MODE DB2SQL;

CREATE TYPE DBA.Student_t UNDER DBA.Person_t AS
(SerialNum CHAR(6),
GPA DOUBLE)
MODE DB2SQL;

CREATE TABLE DBA.BUSINESSUNIT 
( IDBUS DBA.BusinessUnit_t);
INSERT INTO DBA.BUSINESSUNIT  VALUES ('Paris', 1);
INSERT INTO DBA.BUSINESSUNIT  VALUES ('Paris', 1), ('Marseilles', 2);


SELECT * FROM DBA.BUSINESSUNIT;
