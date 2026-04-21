




SELECT  
 a.TABSCHEMA 
,a.TABNAME
,a.OWNER
,a.TYPE
,a.STATUS
,a.CREATE_TIME
,a.ALTER_TIME
,a.INVALIDATE_TIME
,a.STATS_TIME
,a.LASTUSED
,a.COLCOUNT
,a.CARD
,a.NPAGES
,a.FPAGES
,a.OVERFLOW
,a.TBSPACE
,a.INDEX_TBSPACE
,a.LONG_TBSPACE
,a.COMPRESSION
FROM SYSCAT.TABLES a
WHERE 1=1 
AND a.TABSCHEMA = 'DMTLDBR' 
AND a.TABNAME like 'TB_DIM_CLTECLIENTE%'
ORDER BY a.TABSCHEMA, a.TABNAME
 FOR FETCH ONLY WITH UR;





-- 2020-03-24 ------------------------------------------------------------------
---------------------
-- ID_COMPANIA = 105,106 and May/2018, June/2018, July/2018, Aug/2018, Sep/2018, Oct/2018, Nov/2018
-- ID_COMPANIA = 103 and Dec/2018
---------------------
select count(*) 
from DMTLDBR.TB_FATO_VENDAS_SELLOUT
where ( ID_COMPANIA = 103 and ID_MES = 201812)
or (  ID_COMPANIA in (105,106)
and ID_MES in (201805,201806,201807,201808,201809,201810,201811) 
) 
for fetch only with ur;

select count(*) 
from DMTLDBR.TB_FATO_VENDAS_SELLOUT
where 1=1 
and ID_COMPANIA = 103
and ID_MES = 201812 
for fetch only with ur;
-- 16814 / 187035 all ID_COMPANIA
-- after load 1522273

select count(*) 
from DMTLDBR.TB_FATO_VENDAS_SELLOUT_DWHLA
where 1=1 
and ID_COMPANIA = 103
and ID_MES = 201812 
for fetch only with ur;
-- 1522273

select count(*) 
from DMTLDBR.TB_FATO_VENDAS_SELLOUT
where 1=1 
and ID_COMPANIA in (105,106)
and ID_MES in (201805,201806,201807,201808,201809,201810,201811) 
for fetch only with ur;
-- 1336 / 12 119 016 all ID_COMPANIA
--> delete facile
-- after load 1217581

select count(*) 
from DMTLDBR.TB_FATO_VENDAS_SELLOUT_DWHLA
where 1=1 
and ID_COMPANIA in (105,106)
and ID_MES in (201805,201806,201807,201808,201809,201810,201811) 
for fetch only with ur;
-- 1 217 581



------------------------------------------------------------------------------------------------------------


select count(*)  from
DMTLDBR."TB_FATO_VENDAS_SELLOUT_backup"
;


-------------------
--delete from DMTLDBR.TB_FATO_VENDAS_SELLOUT
where ID_COMPANIA = 103
and ID_MES = 201902;
commit;


create nickname DMTLDBR.TB_DIM_CLIENTE_BANDEIRA_DWHLA for DWHLA.DMTLDBR.TB_DIM_CLIENTE_BANDEIRA;
create nickname DMTLDBR.TB_DIM_PRODUTO_LINHA_RAIO_X_DWHLA for DWHLA.DMTLDBR.TB_DIM_PRODUTO_LINHA_RAIO_X;
create nickname DMTLDBR.TB_FATO_OBJETIVO_AGUAS_DWHLA for DWHLA.DMTLDBR.TB_FATO_OBJETIVO_AGUAS;


create table DMTLDBR.TB_DIM_CLIENTE_BANDEIRA like 
DMTLDBR.TB_DIM_CLIENTE_BANDEIRA_DWHLA
IN BRX_DMTLDBR_D INDEX IN BRX_DMTLDBR_I
compress yes;

create table DMTLDBR.TB_DIM_PRODUTO_LINHA_RAIO_X like 
DMTLDBR.TB_DIM_PRODUTO_LINHA_RAIO_X_DWHLA
IN BRX_DMTLDBR_D INDEX IN BRX_DMTLDBR_I
compress yes;

create table DMTLDBR.TB_FATO_OBJETIVO_AGUAS like 
DMTLDBR.TB_FATO_OBJETIVO_AGUAS_DWHLA
IN BRX_DMTLDBR_D INDEX IN BRX_DMTLDBR_I
compress yes;

------------


----------


select
count(*) 
from DMTLDBR.TB_DIM_CLIENTE_BANDEIRA
with UR;
-- 16954

select
count(*) 
from DMTLDBR.TB_DIM_PRODUTO_LINHA_RAIO_X
with UR;
--  185

select
count(*) 
from DMTLDBR.TB_FATO_OBJETIVO_AGUAS
with UR;
-- 354775


SELECT 
substr(a.TABSCHEMA, 1 , 10) as SCHEMA, 
substr(a.TABNAME, 1 , 40) as TABNAME
,STATUS
,CREATE_TIME
,STATS_TIME
,CARD
,NPAGES
,FPAGES
,substr(a.REMOTE_SCHEMA, 1 , 10) as REMOTE_SCHEMA
,substr(a.REMOTE_TABLE, 1 , 40) AS REMOTE_TABLE
,SERVERNAME
,REMOTE_TYPE
,REMARKS
from SYSCAT.NICKNAMES a
where 1 = 1
AND a.TABNAME LIKE '%IM_PRODUTO_LINHA%'
order by TABSCHEMA,TABNAME 
FOR FETCH ONLY WITH UR;
