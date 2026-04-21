
---------------------------------------------------
-- DATAPARTITIONS generation ADD partition from existing partitions 
---------------------------------------------------
-- from 
-- ALTER TABLE CEDM.D_TGK_AR1 ADD PARTITION SLTP06_8200_202004 STARTING ('SLTP06','8200','202004') ENDING ('SLTP06','8200','202004') IN CEDM_DFNCAA0004_D INDEX IN CEDM_DFNCAA0004_I;
-- generates
--  ALTER TABLE CEDM.D_TGK_AR1 ADD PARTITION SLTP06_8200_202005 STARTING ('SLTP06','8200','202005') ENDING ('SLTP06','8200','202005') IN CEDM_DFNCAA0005_D INDEX IN CEDM_DFNCAA0005_I;
WITH MS (SSAAMM, MM) as ( values ('202006', '06') ) -- <= MS: Month Source to copy
,    MT (SSAAMM, MM) as ( values ('202007', '07') ) -- <=  MT: Month Target to create
SELECT
'ALTER TABLE ' || trim(A.TABSCHEMA) || '.' || trim(A.TABNAME) || ' ADD PARTITION ' ||
substr(A.LOWVALUE,2,6) || '_' || substr(A.LOWVALUE,11,4) || '_' || MT.SSAAMM || 
' STARTING (''' || substr(A.LOWVALUE,2,6) || ''',''' || substr(A.LOWVALUE,11,4) || ''',''' || MT.SSAAMM || ''')' ||
' ENDING (''' || substr(A.LOWVALUE,2,6) || ''',''' || substr(A.LOWVALUE,11,4) || ''',''' || MT.SSAAMM  || ''')' ||
' IN ' || trim(replace(TBSD.TBSPACE,MS.MM,MT.MM)) || -- <= month to copy 
' INDEX IN ' || trim(replace(TBSI.TBSPACE,MS.MM,MT.MM)) || ';' as cmd -- <= month to copy
FROM SYSCAT.DATAPARTITIONS A, MS, MT
INNER JOIN SYSCAT.TABLESPACES TBSD ON (A.TBSPACEID = TBSD.TBSPACEID)
INNER JOIN SYSCAT.TABLESPACES TBSI ON (A.INDEX_TBSPACEID = TBSI.TBSPACEID) 
WHERE 1=1
and A.TABSCHEMA = 'CEDM'
and A.DATAPARTITIONNAME <> 'PART0' -- part tables
and A.HIGHVALUE like '%' || MS.SSAAMM || '%'  -- <= MS month partition to copy
and A.TABNAME in ('D_TGK_AR1', 'D_SND_BIL_VLM_PNL', 'D_SND_BIL_FNC_DTL')
ORDER BY A.TABSCHEMA, A.TABNAME, DATAPARTITIONNAME
FOR FETCH ONLY WITH UR;


WITH M (SSAAMM, MM) as ( values ('202005', '05') )
SELECT
SSAAMM, MM
,A.*
FROM SYSCAT.DATAPARTITIONS A, M
WHERE 1=1
and A.TABSCHEMA = 'CEDM'
and A.DATAPARTITIONNAME <> 'PART0' -- part tables
and A.HIGHVALUE like '%202004%'
and A.TABNAME in ('D_TGK_AR1', 'D_SND_BIL_VLM_PNL', 'D_SND_BIL_FNC_DTL')
ORDER BY A.TABSCHEMA, A.TABNAME, DATAPARTITIONNAME
FOR FETCH ONLY WITH UR;



WITH M (SSAAMM, MM) as ( values ('202005', '05') )
SELECT
 SSAAMM, MM
,replace(TBSD.TBSPACE,'04',MM)
,TBSD.TBSPACE
,TBSI.TBSPACE
,A.*
FROM SYSCAT.DATAPARTITIONS A, M
INNER JOIN SYSCAT.TABLESPACES TBSD ON (A.TBSPACEID = TBSD.TBSPACEID)
INNER JOIN SYSCAT.TABLESPACES TBSI ON (A.INDEX_TBSPACEID = TBSI.TBSPACEID) 
WHERE 1=1
and A.TABSCHEMA = 'CEDM'
and A.DATAPARTITIONNAME <> 'PART0' -- part tables
and A.HIGHVALUE like '%202004%'
and A.TABNAME in ('D_TGK_AR1', 'D_SND_BIL_VLM_PNL', 'D_SND_BIL_FNC_DTL')
ORDER BY A.TABSCHEMA, A.TABNAME, DATAPARTITIONNAME
FOR FETCH ONLY WITH UR;


-- max partition only (last created)
with DP (TABSCHEMA, TABNAME, DATAPARTITIONID) AS (
select 
 TABSCHEMA
,TABNAME
,max(DATAPARTITIONID)
FROM SYSCAT.DATAPARTITIONS
group by TABSCHEMA, TABNAME)
SELECT
 A.DATAPARTITIONNAME
,A.TABSCHEMA
,A.TABNAME
,A.LOWVALUE
,A.HIGHVALUE
FROM SYSCAT.DATAPARTITIONS A
INNER JOIN DP ON (A.TABSCHEMA = DP.TABSCHEMA AND A.TABNAME = DP.TABNAME AND A.DATAPARTITIONID = DP.DATAPARTITIONID)
WHERE 1=1
and A.TABSCHEMA = 'CEDM'
and A.DATAPARTITIONNAME <> 'PART0' -- part tables
ORDER BY A.TABSCHEMA, A.TABNAME, A.DATAPARTITIONID
FOR FETCH ONLY WITH UR;


------------------------------
SELECT
 A.TABSCHEMA
,A.TABNAME
,A.DATAPARTITIONNAME
FROM SYSCAT.DATAPARTITIONS A
WHERE 1=1
and A.TABSCHEMA = 'CEDM'
and A.DATAPARTITIONNAME <> 'PART0' -- part tables
and A.HIGHVALUE like '%202005%'
ORDER BY A.TABSCHEMA, A.TABNAME, DATAPARTITIONNAME
FOR FETCH ONLY WITH UR;


------------------------------



SELECT
 A.DATAPARTITIONNAME
 ,A.LOWVALUE
FROM SYSCAT.DATAPARTITIONS A
WHERE 1=1
and A.TABSCHEMA = 'CEDM'
and A.TABNAME = 'D_SND_BIL_FNC_DTL'
and LOWVALUE like '%2020%'
and LOWVALUE like '%SLTP09%'
and LOWVALUE like '%6360%'
ORDER BY 1
FOR FETCH ONLY WITH UR;


SELECT
DISTINCT
 A.LOWVALUE
,substr(A.LOWVALUE,2,6)
,substr(A.LOWVALUE,11,4)
FROM SYSCAT.DATAPARTITIONS A
WHERE 1=1
and A.TABSCHEMA = 'CEDM'
and A.TABNAME = 'D_SND_BIL_FNC_DTL'
and LOWVALUE like '%2020%'
and LOWVALUE like '%SLTP09%'
and LOWVALUE like '%6360%'
ORDER BY 1,2 --A.LOWVALUE
FOR FETCH ONLY WITH UR;

with CODE ( SRC_SYS_COD, CTL_ARE_COD ) as ( 
VALUES 
('SLTP01','0003'),
('SLTP01','0005'),
('SLTP01','0006'),
('SLTP01','0007'),
('SLTP06','DT00'),
('SLTP06','DT50'),
('SLTP06','Z060'),
('SLTP07','0032'),
('SLTP07','0068'),
('SLTP07','0078'),
('SLTP08','0064'),
('SLTP08','5000'),
('SLTP08','5200'),
('SLTP11','7130'),
('SLTP11','7135'),
('SLTP99','7000')
)
, C_YEAR (YEAR_V) as (
VALUES ('2020')
)
, CTE_M ( MONTH_V ) as ( 
VALUES 
('01'),('02'),('03'),('04'),('05'),('06'),('07'),('08'),('09'),('10'),('11'),('12'))
select 
 CODE.SRC_SYS_COD
,CODE.CTL_ARE_COD
,YEAR_V
,MONTH_V
from CODE, C_YEAR, CTE_M
order by YEAR_V, MONTH_V, CODE.SRC_SYS_COD, CODE.CTL_ARE_COD
;


---------------------------------------------------
-- §12_100_25 DATAPARTITIONS generation ADD partition whith YEAR MONTH & 2 cols, not exists
-- D_SND_BIL_FNC_DTL 202001 to 202004 list 2020-04-09
---------------------------------------------------
with CODE ( SRC_SYS_COD, CTL_ARE_COD, DAT_DEB ) as ( 
VALUES 
('SLTP01','48A0','202001'),
('SLTP01','48B0','202001'),
('SLTP01','48C0','202001'),
('SLTP01','48D0','202001'),
('SLTP01','48E0','202001'),
('SLTP01','48F0','202001'),
('SLTP06','8210','201901'),
('SLTP06','8200','201901'),
('SLTP06','3300','201901')
)
, C_YEAR (YEAR_V) as (
VALUES ('2019'),('2020')
)
, CTE_M ( MONTH_V ) as ( 
VALUES 
('01'),('02'),('03'),('04'),('05'),('06'),('07'),('08'),('09'),('10'),('11'),('12'))
select
'ALTER TABLE CEDM.D_SND_BIL_FNC_DTL ADD PARTITION ' || CODE.SRC_SYS_COD || '_' || CODE.CTL_ARE_COD || '_' || YEAR_V || MONTH_V ||
' STARTING (''' || CODE.SRC_SYS_COD || ''',''' || CODE.CTL_ARE_COD || ''',''' ||  YEAR_V || MONTH_V || ''')' ||
' ENDING (''' || CODE.SRC_SYS_COD || ''',''' || CODE.CTL_ARE_COD || ''','''  || YEAR_V || MONTH_V || ''')' ||   
' IN CEDM_DSNDBA00' || MONTH_V || '_D INDEX IN CEDM_DSNDBA00' || MONTH_V || '_I;'      
from CODE, C_YEAR, CTE_M
WHERE 1=1
and CODE.DAT_DEB <=  YEAR_V || MONTH_V 
AND NOT EXISTS ( SELECT * 
FROM SYSCAT.DATAPARTITIONS A 
WHERE 1=1
and A.TABSCHEMA = 'CEDM'
and A.TABNAME = 'D_SND_BIL_FNC_DTL'
and A.DATAPARTITIONNAME = CODE.SRC_SYS_COD || '_' || CODE.CTL_ARE_COD || '_' || YEAR_V || MONTH_V 
)
order by YEAR_V, MONTH_V, CODE.SRC_SYS_COD, CODE.CTL_ARE_COD
WITH UR;

---------------------------------------------------
-- §12_100_25 DATAPARTITIONS generation ADD partition whith YEAR MONTH & 2 cols, not exists
-- D_TGK_AR1 202001 to 202004 list 2020-04-09
---------------------------------------------------
with CODE ( SRC_SYS_COD, CTL_ARE_COD, DAT_DEB ) as ( 
VALUES 
('SLTP01','48A0','202001'),
('SLTP01','48B0','202001'),
('SLTP01','48C0','202001'),
('SLTP01','48D0','202001'),
('SLTP01','48E0','202001'),
('SLTP01','48F0','202001'),
('SLTP06','8210','201901'),
('SLTP06','8200','201901'),
('SLTP06','3300','201901')
)
, C_YEAR (YEAR_V) as (
VALUES ('2019'),('2020')
)
, CTE_M ( MONTH_V ) as ( 
VALUES 
('01'),('02'),('03'),('04'),('05'),('06'),('07'),('08'),('09'),('10'),('11'),('12'))
select
'ALTER TABLE CEDM.D_TGK_AR1 ADD PARTITION ' || CODE.SRC_SYS_COD || '_' || CODE.CTL_ARE_COD || '_' || YEAR_V || MONTH_V ||
' STARTING (''' || CODE.SRC_SYS_COD || ''',''' || CODE.CTL_ARE_COD || ''',''' ||  YEAR_V || MONTH_V || ''')' ||
' ENDING (''' || CODE.SRC_SYS_COD || ''',''' || CODE.CTL_ARE_COD || ''','''  || YEAR_V || MONTH_V || ''')' ||   
' IN CEDM_DFNCAA00' || MONTH_V || '_D INDEX IN CEDM_DFNCAA00' || MONTH_V || '_I;'      
from CODE, C_YEAR, CTE_M
WHERE 1=1
and CODE.DAT_DEB <=  YEAR_V || MONTH_V 
AND NOT EXISTS ( SELECT * 
FROM SYSCAT.DATAPARTITIONS A 
WHERE 1=1
and A.TABSCHEMA = 'CEDM'
and A.TABNAME = 'D_TGK_AR1'
and A.DATAPARTITIONNAME = CODE.SRC_SYS_COD || '_' || CODE.CTL_ARE_COD || '_' || YEAR_V || MONTH_V 
)
order by YEAR_V, MONTH_V, CODE.SRC_SYS_COD, CODE.CTL_ARE_COD
WITH UR;


 ---------------------------------------------------
-- §12_100_25 DATAPARTITIONS generation ADD partition whith YEAR MONTH & 2 cols, not exists
-- D_SND_BIL_VLM_PNL 202001 to 202004 list 2020-04-09
---------------------------------------------------
with CODE ( SRC_SYS_COD, CTL_ARE_COD, DAT_DEB ) as ( 
VALUES 
('SLTP01','48A0','202001'),
('SLTP01','48B0','202001'),
('SLTP01','48C0','202001'),
('SLTP01','48D0','202001'),
('SLTP01','48E0','202001'),
('SLTP01','48F0','202001'),
('SLTP06','8210','201901'),
('SLTP06','8200','201901'),
('SLTP06','3300','201901')
)
, C_YEAR (YEAR_V) as (
VALUES ('2019'),('2020')
)
, CTE_M ( MONTH_V ) as ( 
VALUES 
('01'),('02'),('03'),('04'),('05'),('06'),('07'),('08'),('09'),('10'),('11'),('12'))
select
'ALTER TABLE CEDM.D_SND_BIL_VLM_PNL ADD PARTITION ' || CODE.SRC_SYS_COD || '_' || CODE.CTL_ARE_COD || '_' || YEAR_V || MONTH_V ||
' STARTING (''' || CODE.SRC_SYS_COD || ''',''' || CODE.CTL_ARE_COD || ''',''' ||  YEAR_V || MONTH_V || ''')' ||
' ENDING (''' || CODE.SRC_SYS_COD || ''',''' || CODE.CTL_ARE_COD || ''','''  || YEAR_V || MONTH_V || ''')' ||   
' IN CEDM_DSNDBA00' || MONTH_V || '_D INDEX IN CEDM_DSNDBA00' || MONTH_V || '_I;'      
from CODE, C_YEAR, CTE_M
WHERE 1=1
and CODE.DAT_DEB <=  YEAR_V || MONTH_V 
AND NOT EXISTS ( SELECT * 
FROM SYSCAT.DATAPARTITIONS A 
WHERE 1=1
and A.TABSCHEMA = 'CEDM'
and A.TABNAME = 'D_SND_BIL_VLM_PNL'
and A.DATAPARTITIONNAME = CODE.SRC_SYS_COD || '_' || CODE.CTL_ARE_COD || '_' || YEAR_V || MONTH_V 
)
order by YEAR_V, MONTH_V, CODE.SRC_SYS_COD, CODE.CTL_ARE_COD
WITH UR;
 

with CODE ( SRC_SYS_COD, CTL_ARE_COD, DAT_DEB ) as ( 
VALUES 
('SLTP01','48A0','202001'),
('SLTP01','48B0','202001'),
('SLTP01','48C0','202001'),
('SLTP01','48D0','202001'),
('SLTP01','48E0','202001'),
('SLTP01','48F0','202001'),
('SLTP06','8210','201901'),
('SLTP06','8200','201901'),
('SLTP06','3300','201901')
)
, C_YEAR (YEAR_V) as (
VALUES ('2019'),('2020')
)
, CTE_M ( MONTH_V ) as ( 
VALUES 
('01'),('02'),('03'),('04'),('05'),('06'),('07'),('08'),('09'),('10'),('11'),('12'))
select
 CODE.SRC_SYS_COD,  CODE.CTL_ARE_COD , YEAR_V, MONTH_V , DAT_DEB ,  YEAR_V || MONTH_V 
from CODE, C_YEAR, CTE_M
WHERE 1=1
and CODE.DAT_DEB <=  YEAR_V || MONTH_V 
order by YEAR_V, MONTH_V, CODE.SRC_SYS_COD, CODE.CTL_ARE_COD
WITH UR;

---------------------------------------------------
-- §12_100_25 DATAPARTITIONS generation ADD partition whith YEAR MONTH & 2 cols, not exists
---------------------------------------------------
with CODE ( SRC_SYS_COD, CTL_ARE_COD ) as ( 
VALUES --YAE list
    ( 'SLTP01', '0005'),
    ( 'SLTP01', '0006'),
    ( 'SLTP01', '0012'),
    ( 'SLTP01', '0014'),
    ( 'SLTP01', '0033'),
    ( 'SLTP01', '0046'),
    ( 'SLTP01', '0060'),
    ( 'SLTP01', '0062'),
    ( 'SLTP01', '0067'),
    ( 'SLTP01', '0070'),
    ( 'SLTP01', '0071'),
    ( 'SLTP01', '0129'),
    ( 'SLTP01', '0150'),
    ( 'SLTP01', 'TC00'),
    ( 'SLTP02', '0002'),
    ( 'SLTP02', '0016'),
    ( 'SLTP02', '0026'),
    ( 'SLTP02', '0048'),
    ( 'SLTP02', '0224'),
    ( 'SLTP02', '3700'),
    ( 'SLTP02', '4700'),
    ( 'SLTP02', '4710'),
    ( 'SLTP02', '4720'),
    ( 'SLTP02', '8600'),
    ( 'SLTP02', '8650'),
    ( 'SLTP02', '8690'),
    ( 'SLTP02', '8700'),
    ( 'SLTP02', '8800'),
    ( 'SLTP03', '0022'),
    ( 'SLTP03', '0023'),
    ( 'SLTP03', '0024'),
    ( 'SLTP03', '0044'),
    ( 'SLTP03', '0061'),
    ( 'SLTP03', '4660'),
    ( 'SLTP03', '4670'),
    ( 'SLTP03', '4760'),
    ( 'SLTP03', '4770'),
    ( 'SLTP03', '4780'),
    ( 'SLTP03', '4790'),
    ( 'SLTP03', '6500'),
    ( 'SLTP04', '0017'),
    ( 'SLTP04', '0018'),
    ( 'SLTP04', '0019'),
    ( 'SLTP04', '0021'),
    ( 'SLTP04', '1950'),
    ( 'SLTP04', '2400'),
    ( 'SLTP04', 'AD00'),
    ( 'SLTP06', '0029'),
    ( 'SLTP06', '0030'),
    ( 'SLTP06', '0031'),
    ( 'SLTP06', '0057'),
    ( 'SLTP06', '0072'),
    ( 'SLTP06', '0081'),
    ( 'SLTP06', '0091'),
    ( 'SLTP06', '1200'),
    ( 'SLTP06', '2000'),
    ( 'SLTP06', '2100'),
    ( 'SLTP06', '3000'),
    ( 'SLTP06', '3100'),
    ( 'SLTP06', '3200'),
    ( 'SLTP06', '3450'),
    ( 'SLTP06', '3500'),
    ( 'SLTP06', '3600'),
    ( 'SLTP06', '3900'),
    ( 'SLTP06', '3950'),
    ( 'SLTP06', '4100'),
    ( 'SLTP06', '4500'),
    ( 'SLTP06', '4580'),
    ( 'SLTP06', '4590'),
    ( 'SLTP06', '4600'),
    ( 'SLTP06', '4610'),
    ( 'SLTP06', '4630'),
    ( 'SLTP06', '4810'),
    ( 'SLTP06', '4820'),
    ( 'SLTP06', '4830'),
    ( 'SLTP06', '4840'),
    ( 'SLTP06', '4850'),
    ( 'SLTP06', '4860'),
    ( 'SLTP06', '4870'),
    ( 'SLTP06', '4880'),
    ( 'SLTP06', '4890'),
    ( 'SLTP06', '4900'),
    ( 'SLTP06', '4980'),
    ( 'SLTP06', '6550'),
    ( 'SLTP06', 'DH00'),
    ( 'SLTP06', 'DT00'),
    ( 'SLTP06', 'DT50'),
    ( 'SLTP07', '0032'),
    ( 'SLTP07', '0068'),
    ( 'SLTP07', '0078'),
    ( 'SLTP08', '5000'),
    ( 'SLTP08', '5200'),
    ( 'SLTP08', '5300'),
    ( 'SLTP08', '7600'),
    ( 'SLTP08', '7630'),
    ( 'SLTP08', '8110'),
    ( 'SLTP08', '8120'),
    ( 'SLTP08', '8130'),
    ( 'SLTP08', '8190'),
    ( 'SLTP08', '8900'),
    ( 'SLTP08', '8930'),
    ( 'SLTP09', '2700'),
    ( 'SLTP09', '2750'),
    ( 'SLTP09', '2800'),
    ( 'SLTP09', '4400'),
    ( 'SLTP09', '4450'),
    ( 'SLTP09', '5600'),
    ( 'SLTP09', '5610'),
    ( 'SLTP09', '5630'),
    ( 'SLTP09', '6320'),
    ( 'SLTP09', '6330'),
    ( 'SLTP09', '6340'),
    ( 'SLTP09', '6350'),
    ( 'SLTP09', '6360'),
    ( 'SLTP09', '7700'),
    ( 'SLTP09', '7750'),
    ( 'SLTP09', '7760'),
    ( 'SLTP09', '7770'),
    ( 'SLTP09', '7780'),
    ( 'SLTP09', '7850'),
    ( 'SLTP09', '7860'),
    ( 'SLTP09', '7870'),
    ( 'SLTP09', '9000'),
    ( 'SLTP09', '9300'),
    ( 'SLTP09', 'AB00'),
    ( 'SLTP09', 'CN00'),
    ( 'SLTP09', 'D100'),
    ( 'SLTP09', 'D200'),
    ( 'SLTP09', 'D300'),
    ( 'SLTP09', 'D500'),
    ( 'SLTP09', 'DPB0'),
    ( 'SLTP11', '5700'),
    ( 'SLTP11', '5730'),
    ( 'SLTP11', '5750')
)
, C_YEAR (YEAR_V) as (
VALUES ('2020')
)
, CTE_M ( MONTH_V ) as ( 
VALUES 
('01'),('02'),('03'),('04'),('05'),('06'),('07'),('08'),('09'),('10'),('11'),('12'))
select
'ALTER TABLE CEDM.D_SND_BIL_FNC_DTL ADD PARTITION ' || CODE.SRC_SYS_COD || '_' || CODE.CTL_ARE_COD || '_' || YEAR_V || MONTH_V ||
' STARTING (''' || CODE.SRC_SYS_COD || ''',''' || CODE.CTL_ARE_COD || ''',''' ||  YEAR_V || MONTH_V || ''')' ||
' ENDING (''' || CODE.SRC_SYS_COD || ''',''' || CODE.CTL_ARE_COD || ''','''  || YEAR_V || MONTH_V || ''')' ||   
' IN CEDM_DFNCAA00' || MONTH_V || '_D INDEX IN CEDM_DFNCAA00' || MONTH_V || '_I;'      
from CODE, C_YEAR, CTE_M
WHERE 1=1
and MONTH_V < 5
AND NOT EXISTS ( SELECT * 
FROM SYSCAT.DATAPARTITIONS A 
WHERE 1=1
and A.TABSCHEMA = 'CEDM'
and A.TABNAME = 'D_SND_BIL_FNC_DTL'
and A.DATAPARTITIONNAME = CODE.SRC_SYS_COD || '_' || CODE.CTL_ARE_COD || '_' || YEAR_V || MONTH_V 
)
order by YEAR_V, MONTH_V, CODE.SRC_SYS_COD, CODE.CTL_ARE_COD
WITH UR;

-- PART "SLTP99_7000_201910" STARTING('SLTP99','7000','201910') ENDING('SLTP99','7000','201910') IN "CEDM_DSNDBA0010_D" INDEX IN "CEDM_DSNDBA0010_I",
-- ALTER TABLE CEDM.D_TGK_AR1 ADD PARTITION SLTP01_0005_202001 STARTING ('SLTP01','0005','202001') ENDING ('SLTP01','0005','202001') IN CEDM_DFNCAA0001_D INDEX IN CEDM_DFNCAA0001_I;

SELECT
DISTINCT
 A.LOWVALUE
,substr(A.LOWVALUE,2,6)
,substr(A.LOWVALUE,11,4)
FROM SYSCAT.DATAPARTITIONS A
WHERE 1=1
--and A.DATAPARTITIONNAME <> 'PART0' -- part tables
and A.TABSCHEMA = 'CEDM'
and A.TABNAME = 'D_SND_BIL_FNC_DTL'
and LOWVALUE like '%2020%'
ORDER BY 1,2 --A.LOWVALUE
FOR FETCH ONLY WITH UR;



WITH
CTE_M ( MONTH_N ) as ( 
VALUES 
('01'),('02'),('03'),('04'),('05'),('06'),('07'),('08'),('09'),('10'),('11'),('12'))
SELECT
A.DATAPARTITIONNAME
--,A.TBSPACEID
--,A.PARTITIONOBJECTID
--,A.SEQNO
--,A.LOWINCLUSIVE
,A.LOWVALUE
,A.HIGHVALUE
--,A.INDEX_TBSPACEID
FROM SYSCAT.DATAPARTITIONS A
WHERE 1=1
--and A.DATAPARTITIONNAME <> 'PART0' -- part tables
and A.TABSCHEMA = 'CEDM'
and A.TABNAME = 'D_SND_BIL_FNC_DTL'
and LOWVALUe like '%2019%'
ORDER BY A.TABSCHEMA, A.TABNAME, A.DATAPARTITIONID
FOR FETCH ONLY WITH UR;


SELECT
-- A.TABSCHEMA
--,A.TABNAME
A.DATAPARTITIONNAME
--,A.TBSPACEID
--,A.PARTITIONOBJECTID
--,A.SEQNO
--,A.LOWINCLUSIVE
,A.LOWVALUE
,A.HIGHVALUE
--,A.INDEX_TBSPACEID
FROM SYSCAT.DATAPARTITIONS A
WHERE 1=1
--and A.DATAPARTITIONNAME <> 'PART0' -- part tables
and A.TABSCHEMA = 'CEDM'
and A.TABNAME = 'D_SND_BIL_FNC_DTL'
and LOWVALUe like '%2019%'
ORDER BY A.TABSCHEMA, A.TABNAME, A.DATAPARTITIONID
FOR FETCH ONLY WITH UR;


-- PART "SLTP99_7000_201910" STARTING('SLTP99','7000','201910') ENDING('SLTP99','7000','201910') IN "CEDM_DSNDBA0010_D" INDEX IN "CEDM_DSNDBA0010_I",


-- 1 ligne avec DATAPARTITIONID = 0 si table non partitionnee, DATAPARTITIONNAME = PART0
-- n lignes avec DATAPARTITIONID = 0 a n-1 si table partitionnee
-- version 9.7 
SELECT
 A.TABSCHEMA
,A.TABNAME
,A.DATAPARTITIONNAME
,A.DATAPARTITIONID
,A.TBSPACEID
,A.PARTITIONOBJECTID
,A.LONG_TBSPACEID
,A.ACCESS_MODE
,A.STATUS
,A.SEQNO
,A.LOWINCLUSIVE
,A.LOWVALUE
,A.HIGHVALUE
,A.CARD  
,A.NPAGES
,A.FPAGES
,A.ACTIVE_BLOCKS
,A.INDEX_TBSPACEID
,A.AVGROWSIZE
,A.PCTROWSCOMPRESSED
,A.PCTPAGESAVED
,A.AVGCOMPRESSEDROWSIZE
,A.AVGROWCOMPRESSIONRATIO
,A.STATS_TIME
--,A.LAST_USED
FROM SYSCAT.DATAPARTITIONS A
WHERE 1=1
--and A.DATAPARTITIONNAME <> 'PART0' -- part tables
and A.TABSCHEMA = 'CEDM'
--and A.TABNAME = 'D_SND_BIL_FNC_DTL'
ORDER BY A.TABSCHEMA, A.TABNAME, A.DATAPARTITIONID
FOR FETCH ONLY WITH UR;


-----------------------
-- §01_02 SYSCAT.TABLES main columns
-----------------------
SELECT  
 a.TABSCHEMA 
,a.TABNAME
,a.OWNER
,a.TYPE
,a.STATUS
,a.CREATE_TIME
,a.CARD
FROM SYSCAT.TABLES a
WHERE 1=1 
AND A.TYPE= 'T'
--AND a.TABSCHEMA like 'CEDM' 
AND a.TABNAME = 'D_SND_BIL_FNC_DTL'
ORDER BY a.TABSCHEMA, a.TABNAME
 FOR FETCH ONLY WITH UR;
 
 SELECT  
 a.TABSCHEMA 
,a.TABNAME
,a.OWNER
,a.TYPE
,a.STATUS
,a.CREATE_TIME
,a.CARD
FROM SYSCAT.TABLES a
WHERE 1=1 
--AND A.TYPE= 'T'
AND a.TABSCHEMA like '%ED%' 
--AND a.TABNAME = 'D_SND_BIL_FNC_DTL'
AND a.TABNAME in ('D_SND_BIL_FNC_DTL', 'F_SND_BIL_DOC')
ORDER BY a.TABSCHEMA, a.TABNAME
 FOR FETCH ONLY WITH UR;
 
   