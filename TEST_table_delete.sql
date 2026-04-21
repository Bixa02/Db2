--- créer sous SAMPLE

-----------------------------------
-- jeux de test 
-----------------------------------
DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 ( C1 SMALLINT NOT NULL, C2 SMALLINT);
COMMENT ON TABLE DBA.TAB01 IS 'test Pascal DABADIE';

-- chargement d'un table par boucle
--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 1000 ) do set i = i + 1; 
insert into DBA.TAB01 values(i, CAST(32000 * rand() AS SMALLINT)); 
end while; 
end@
--#SET TERMINATOR ;

SELECT count(*) FROM DBA.TAB01 WITH UR;

--#SET TERMINATOR @
begin 
declare i integer;
declare j integer;
set i = 500;  -- nb row to delete
set j = 10; -- nb row to delete each commit
while ( i > 0 ) do set i = i - j; 
delete from DBA.TAB01 fetch first j rows only;
commit;  
end while; 
end@
--#SET TERMINATOR ;




-- run as clp
-- no
-- delete01.clp
--#SET TERMINATOR @
begin 
declare i integer;
declare j integer;
set i = (select count(*)/2 from DBA.TAB01); -- nb row to delete
set j = 10; -- nb row to delete each commit
while ( i > 0 ) do set i = i - j; 
delete from DBA.TAB01 fetch first j rows only;
commit;  
end while; 
end@
--#SET TERMINATOR ;





-------------------------------------------------

select count(*)
FROM CEDM.D_SND_BIL_FNC_DTL
WHERE SRC_SYS_COD = 'SLTP07'
AND MTH_COD >= '201901'
with ur;
-- >  546 546 565
-- >  543 546 565
-- >  268 546 565

select count(*) * 100
FROM CEDM.D_SND_BIL_FNC_DTL
tablesample system(1) 
WHERE SRC_SYS_COD = 'SLTP07'
AND MTH_COD >= '201901'
with ur;


select count(*) 
FROM LEDMCIS.TR_SAD_DELIVERY WHERE MT_SAD_PGI_UTS = 0 with ur;

-------------------------------------------------
-- §A300_10_01 anonymous block massive delete
------------------------------------------------- 
-- run as clp
-- delete01.clp
-- nohup db2 -tvf delete01.clp > delete01.log & 
connect to <DB>;
--#SET TERMINATOR @
SET SERVEROUTPUT ON @
begin 
declare i integer;
declare j integer;
declare ts1 timestamp;
set j = 5E6; -- nb row to delete each commit
set i = (select count(*) + j/10 FROM LEDMCIS.TR_SAD_DELIVERY WHERE MT_SAD_PGI_UTS = 0 with ur);  -- nb row to delete
set ts1 = current timestamp;
CALL DBMS_OUTPUT.PUT( ts1 );
CALL DBMS_OUTPUT.PUT( '  to delete : ' );
CALL DBMS_OUTPUT.PUT_LINE(i);
while ( i > 0 ) do set i = i - j; 
   DELETE 
   FROM LEDMCIS.TR_SAD_DELIVERY
   WHERE MT_SAD_PGI_UTS = 0 
   fetch first j rows only;
   commit;
   set ts1 = current timestamp;
   CALL DBMS_OUTPUT.PUT( ts1 );
   CALL DBMS_OUTPUT.PUT( '  to delete : ' );
   CALL DBMS_OUTPUT.PUT_LINE(i);
   end while; 
end@
SET SERVEROUTPUT OFF @
--#SET TERMINATOR ;


-- ex de DELETE avec CTE
with AN 
as (select AN 
from SCHEMA1.ACCR 
where TIME='2013-06-01')  
delete b
from AN a 
inner join SCHEMA1.ACCR b 
on a.AN=b.AN 
where TIME='2012-06-01';












