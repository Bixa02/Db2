--- créer sous UCMW
DROP TABLE TEST.TAB01;
CREATE TABLE TEST.TAB01 ( COL1 SMALLINT, COL2 CHAR(1))
IN DBA_TBS;

#SET TERMINATOR @
--BEGIN ATOMIC
--DECLARE i INTEGER;
--SET i = 1;
--INSERT INTO TEST.TAB01(COL1, COL2) VALUES (i, 'O');
--END@
#SET TERMINATOR ;

--#SET TERMINATOR @
BEGIN ATOMIC
declare hat int;
set hat = 10;
INSERT INTO SESSION.tblCustomer_temp
select * from tblCustomer where custid = hat;
END@
--#SET TERMINATOR ;
;

