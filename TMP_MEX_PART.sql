DROP THRESHOLD BIG_TEMP;


Select 
CAST (VARCHAR_FORMAT(DIA_ID, 'YYYYMMDD')as decimal(8)) as BIL_DAT
from  MEXMX1.HECHOS_AUTOSERVICIOS_ORA  HA
full outer join 
(Select 
  SAL.CUS_IDT ,SAL.CUS_SAL_PLT_COD, BAS.CUS_1ST_IND_COD,BAS.CUS_IND_KEY_COD,
  SAL.CUS_SAL_RGN_COD,SAL.CUS_SAL_GRP_COD,SAL.CUS_SAL_OFI_COD,SAL.CUS_ABC_CLS_COD
  from MEXMX1.R_CUS_BAS BAS inner join MEXMX1.R_CUS_SAL SAL 
  on BAS.CUS_IDT = SAL.CUS_IDT  and SAL.DIS_CHL_COD = BAS.DIS_CHL_COD and BAS.SAL_ORG_COD = SAL.SAL_ORG_COD
  where BAS.SAL_ORG_COD <> '#') BAS_SAL 
on (BAS_SAL.CUS_IDT = HA.CLIENTE_ID)
with UR for fetch only;


Select distinct
CAST(BILL_DOCUMENT as decimal(11,0)) as BIL_DOC_NUM
--CAST (VARCHAR_FORMAT(DIA_ID, 'YYYYMMDD')as decimal(8)) as BIL_DAT
from  MEXMX1.HECHOS_AUTOSERVICIOS_ORA  HA
where  BILL_DOCUMENT is null
order by 1
with UR for fetch only;

Select distinct
--CAST(BILL_TYPE as VARCHAR(4))
CAST(BILL_TYPE as VARCHAR(12 CODEUNITS32))
from  MEXMX1.HECHOS_AUTOSERVICIOS_ORA  HA
order by 1
with UR for fetch only;



Select count(*)
from  MEXMX1.HECHOS_AUTOSERVICIOS_ORA  HA
where  BILL_DOCUMENT is null
order by 1
with UR for fetch only;


-- ==> OK

Select distinct
DIA_ID
--CAST (VARCHAR_FORMAT(DIA_ID, 'YYYYMMDD')as decimal(8)) as BIL_DAT
from  MEXMX1.HECHOS_AUTOSERVICIOS_ORA  HA
WHERE 
CAST (VARCHAR_FORMAT(DIA_ID, 'YYYYMMDD')as decimal(8)) between 20160101 and 20161231 
--DIA_ID  between '20160101' and '20161231'
order by 1
with UR for fetch only;

-------------------------

select 
DAT_COD
from MEXMX1.R_CAL_DAT 
fetch first 100 row only
with UR;

select 
count(*)
from MEXMX1.R_CAL_DAT a18
where   a18.DAT_COD >=  '02/01/2020'
and a18.DAT_COD <=  '02/23/2020'
with UR;
-- 23

select 
count(*)
from MEXMX1.R_CAL_DAT a18
where    a18.DAT_COD >= '2020-02-01'
and a18.DAT_COD <=  '2020-02-23'
with UR;
-- 23

select 
count(*)
from MEXMX1.R_CAL_DAT a18
with UR;
--  5846

select 
count(*)
from MEXMX2.R_CAL_DAT a18
with UR;
--  5846





