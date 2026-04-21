-------------------------------------------------------
-- §120 jeu essai creation table columns organized / cf db2nightshow 200 
-- 2017-12-19  
-------------------------------------------------------
--#SET TERMINATOR ;
--------- CONTRACT_TYPE dimension table ----------------------
DROP TABLE DBA.CONTRACT_TYPE;
CREATE TABLE DBA.CONTRACT_TYPE (
 CONTRACT_TYPE_ID CHAR(3) NOT NULL
,CONTRACT_TYPE_LIB CHAR(50)
)
IN DBA
ORGANIZE BY COLUMN
;
COMMENT ON TABLE  DBA.CONTRACT_TYPE IS 'contract type dimension table';

--CREATE UNIQUE INDEX DBA.CONTRACT_TYPE_IX01 ON DBA.CONTRACT_TYPE (CONTRACT_TYPE_ID ASC); -- pas possible si ORGANIZE BY COLUMN
ALTER TABLE DBA.CONTRACT_TYPE
ADD CONSTRAINT CONTRACT_TYPE_PK PRIMARY KEY (CONTRACT_TYPE_ID);

insert into DBA.CONTRACT_TYPE values('CDD', 'contrat à durée déterminée');
insert into DBA.CONTRACT_TYPE values('CDI', 'contrat à durée indéterminée');
insert into DBA.CONTRACT_TYPE values('INT', 'intermitent du spectacle');

--------- CUSTOMER dimension table ----------------------
DROP TABLE DBA.CUSTOMER;
CREATE TABLE DBA.CUSTOMER (
 CUSTOMER_ID INTEGER NOT NULL
,NAME CHAR(50)
)
IN DBA
ORGANIZE BY COLUMN
;
COMMENT ON TABLE  DBA.CUSTOMER IS 'customer dimension table';

CREATE UNIQUE INDEX DBA.CUSTOMER_IX01 ON DBA.CUSTOMER (CUSTOMER_ID ASC);
ALTER TABLE DBA.CUSTOMER
ADD CONSTRAINT CUSTOMER_PK PRIMARY KEY (CUSTOMER_ID);

DELETE FROM DBA.CUSTOMER;
--#SET TERMINATOR @
BEGIN ATOMIC
declare i int;
declare nblig int; 
set i = 1;
set nblig = 2000;
WHILE i <= nblig DO 
-- insert C2 aléatoire  0 <= C2 <= nblig
INSERT INTO DBA.CUSTOMER VALUES(i, substr (hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()), 1,INT(50*RAND()))); 
-- MAJ colonnes basees sur timestamp aléatoire
SET i=i+1; 
END WHILE;
END@
--#SET TERMINATOR ;

SELECT * FROM DBA.CUSTOMER FETCH FIRST 100 ROWS ONLY;;

--------- CONTRACT fact table ----------------------
DROP TABLE DBA.CONTRACT;
CREATE TABLE DBA.CONTRACT (
 CONTRACT_ID INTEGER NOT NULL
,CONTRACT_TYPE_ID CHAR(3)
,CUSTOMER_ID INTEGER
,CONTRACT_LIB CHAR(50)
,HOURS SMALLINT
)
IN DBA
ORGANIZE BY COLUMN
;
COMMENT ON TABLE  DBA.CONTRACT IS 'CONTRACT fact table';

CREATE UNIQUE INDEX DBA.CONTRACT_IX01 ON DBA.CONTRACT (CONTRACT_ID ASC);
ALTER TABLE DBA.CONTRACT
ADD CONSTRAINT CONTRACT_PK PRIMARY KEY (CONTRACT_ID);
ALTER TABLE DBA.CONTRACT
ADD CONSTRAINT CONTRACT_TYPE_FK FOREIGN KEY (CONTRACT_TYPE_ID)
REFERENCES DBA.CONTRACT_TYPE (CONTRACT_TYPE_ID);
ALTER TABLE DBA.CONTRACT
ADD CONSTRAINT CUSTOMER_FK FOREIGN KEY (CUSTOMER_ID)
REFERENCES DBA.CUSTOMER (CUSTOMER_ID);

TRUNCATE DBA.CONTRACT IMMEDIATE;
--#SET TERMINATOR @
BEGIN ATOMIC
declare i int;
declare nblig int;
declare j float; 
set i = 1;
set nblig = 1E6;
WHILE i <= nblig DO 
set j = rand();
INSERT INTO DBA.CONTRACT VALUES(i, 
--'CDD',
--case when rand() < 0.5 then 'CDD' else 'CDI' end,
case when j < 0.3 then 'CDD' when j < 0.6 then 'CDI' else 'INT' end,
rand()*1999 + 1,
substr (hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand()) || hex(rand())|| hex(rand()) || hex(rand()) || hex(rand()), 1,INT(50*RAND())),
rand()*10
); 
SET i=i+1; 
END WHILE;
END@
--#SET TERMINATOR ;

SELECT * FROM DBA.CONTRACT FETCH FIRST 100 ROWS ONLY;

---
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.CONTRACT_TYPE with distribution and detailed indexes all');
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.CUSTOMER with distribution and detailed indexes all');
CALL SYSPROC.ADMIN_CMD ('runstats on table DBA.CONTRACT with distribution and detailed indexes all');


-- rq01.sql
SELECT
	 CU.Name
	,CT.contract_Type_Lib
	,SUM(CO.hours) as Total_Hours
FROM
	DBA.Contract CO
	inner join
	DBA.Customer CU			on CO.Customer_ID = CU.Customer_ID  
	inner join
	DBA.Contract_Type CT	on CO.Contract_Type_ID = CT.Contract_Type_ID	
GROUP BY
	 CU.Name
	,CT.Contract_Type_Lib
;



