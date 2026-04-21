

ALTER TABLE SWEHIVE.D_F_MTA_FAC ALTER COLUMN COD_CBU SET DATA TYPE VARCHAR(16);


select *  from SWEPT1.M_RUT_HIS 
fetch first 1 row only;




select 
count(*) from ADM_SPN_D_DAN.D_FCS_OE
with ur;

-----------------------------------
-- §500_34 GENERATION load: generate load from nicknames to same format local tables
-- table name in work table DBA.TAB_ORA01
-----------------------------------
/*
declare C1 cursor for
select *
from ADM_ITL_D_DAN.D_BDG_NTN_NGC_SKU_N;

load from C1 of cursor warningcount 1 REPLACE RESETDICTIONARY into ADM_ITL_D_DAN.D_BDG_NTN_NGC_SKU
statistics yes with distribution and indexes all NONRECOVERABLE;
*/

select
'declare C1 cursor for select * from ' || trim(TABSCHEMA) || '.' || trim(TABNAME) || '_N;'    
|| chr(10) || -- saut de ligne unix
'load from C1 of cursor warningcount 1 REPLACE RESETDICTIONARY into ' || trim(TABSCHEMA) || '.' || trim(TABNAME) 
|| ' statistics yes with distribution and indexes all NONRECOVERABLE;'
FROM
DBA.TAB_ORA01
order by TABSCHEMA,TABNAME;


select count(*)  from ADM_PTG_D_DAN.D_PRM_SAL_POS_SKU_N;


--CREATE TABLE ADM_PTG_D_DAN.D_PRM_SAL_POS_SKU LIKE ADM_PTG_D_DAN.D_PRM_SAL_POS_SKU_N IN DWHEU_1 COMPRESS YES;
--DROP TABLE ADM_PTG_D_DAN.D_PRM_SAL_POS_SKU;

 -- CREATE NICKNAME ADM_PTG_D_DAN.D_PRM_SAL_POS_SKU_N FOR DWHEU.ADM_PTG_D_DAN.D_PRM_SAL_POS_SKU;

-----------------------
-- change nickname convention to allow to load multiple db2 tables from same oracle table: <target schema>.<source table>_<source DB>
-----------------------
with CTE1 ( TABSCHEMA_S, TABNAME_S, TABSCHEMA_T, TABNAME_T) as ( 
VALUES 
('ADM_HIVE_SWE','D_GSC_STO_PRI_D_N','ADM_HIVE_SWE','D_GSC_STO_PRI_D'),
('ADM_HIVE_SWE','D_GSC_STO_PRI_I_N','ADM_HIVE_SWE','D_GSC_STO_PRI_I'),

('ADM_WW','M_TIM_REL_WKY_N','ADM_WW','M_TIM_REL_WKY'),
('ADM_WW','M_TIM_WKM_N','ADM_WW','M_TIM_WKM'),
('ADM_WW','M_TIM_YEA_N','ADM_WW','M_TIM_YEA')
)
select 
--'DROP NICKNAME ' || B.TABSCHEMA_S || '.' || B.TABNAME_S || '; ' ||
'CREATE NICKNAME ' || B.TABSCHEMA_S || '.' || B.TABNAME_S || ' FOR DWHEU' || '.' || B.TABSCHEMA_S || '.' || B.TABNAME_T || ';'   
--from CTE1 B
from (select distinct TABSCHEMA_S, TABNAME_S, TABSCHEMA_T, TABNAME_T from CTE1)  B
order by B.TABSCHEMA_T, B.TABNAME_S
FOR FETCH ONLY WITH UR;
;

 
-----------------------------------
-- CREATE TABLES FROM NICKNAME 
-----------------------------------
--CREATE TABLE ADM_HIVE_SWE.M_CNY_GEO LIKE ADM_HIVE_SWE.M_CNY_GEO_N IN DWHEU_1 COMPRESS YES;
--CREATE TABLE ADM_HIVE_SWE.M_CTY_GEO LIKE ADM_HIVE_SWE.M_CTY_GEO_N IN DWHEU_2 COMPRESS YES;
select
'CREATE TABLE ' || trim(TABSCHEMA) || '.' || trim(TABNAME) || ' LIKE ' || trim(TABSCHEMA) || '.' || trim(TABNAME) || '_N' ||
' IN DWHEU_' || mod(ROW_NUMBER() OVER (),10) || ' COMPRESS YES;'     
FROM
DBA.TAB_ORA01
where 1=1 
--and tabschema not in ('ADM_ITL_D_DAN', 'ADM_PTG_D_DAN')
--and tabschema = 'ADM_SPN_W_DAN'  --'ADM_HIVE_SWE'
order by TABSCHEMA,TABNAME;

  
select
  'DWHEU_' || mod(ROW_NUMBER() OVER (),10) as TBS 
,TABSCHEMA
,TABNAME 
FROM
DBA.TAB_ORA01
order by TABSCHEMA,TABNAME;


-----------------------------------
-- CREATE NICKNAME 
-----------------------------------
select 
--'DROP NICKNAME ' || trim(TABSCHEMA) ||  '.' || trim(TABNAME) || '_N;' 
'CREATE NICKNAME ' || trim(TABSCHEMA) ||  '.' || trim(TABNAME) || '_N FOR DWHEU.' || trim(TABSCHEMA) || '.' || trim(TABNAME) || ';'
FROM DBA.TAB_ORA01
where 1=1
--and tabschema not in ('ADM_ITL_D_DAN', 'ADM_PTG_D_DAN')
order by TABSCHEMA,TABNAME;

-----------------------------------
-- control table
-----------------------------------
DROP TABLE DBA.TAB_ORA01;
CREATE TABLE DBA.TAB_ORA01 ( 
 TABSCHEMA VARCHAR(20)
 ,TABNAME VARCHAR(100)  
);
COMMENT ON TABLE DBA.TAB_ORA01 IS 'test Pascal DABADIE';

INSERT INTO DBA.TAB_ORA01 VALUES 
('ADM_SPN_W_DAN','PAR_GSC_APO'),
('ADM_SPN_W_DAN','PAR_LGC_HYP_PL'),
('ADM_SPN_W_DAN','PAR_CUS_SIM_DC'),
('ADM_SPN_W_DAN','PAR_COD_PCK'),
('ADM_SPN_W_DAN','PAR_CNY_PRO'),
('ADM_SPN_W_DAN','PAR_COD_STATE'),
('ADM_SPN_W_DAN','PAR_TYP_DOC_NO_DES'),
('ADM_SPN_W_DAN','PAR_TYP_DOC_RSN'),
('ADM_SPN_W_DAN','PAR_TYP_DOC_USG'),
('ADM_SPN_W_DAN','PAR_FIE_CST'),
('ADM_SPN_W_DAN','PAR_FLG_WO_COM_SAL'),
('ADM_SPN_W_DAN','PAR_SIN_DEL'),
('ADM_SPN_W_DAN','PAR_TYP_SPC'),
('ADM_SPN_W_DAN','PAR_IMAT_PLT_CC'),
('ADM_SPN_W_DAN','PAR_IMAT_OFI_PLT'),
('ADM_SPN_W_DAN','PAR_IMAT_MAT_CC'),
('ADM_SPN_W_DAN','PAR_ESS_PRD_DC'),
('ADM_SPN_W_DAN','PAR_FLG_FIN_SAL'),
('ADM_SPN_W_DAN','PAR_M_CST_TTM'),
('ADM_SPN_W_DAN','PAR_TYP_DOC_CSL_NO_VOL'),
('ADM_SPN_W_DAN','PAR_TYP_GSD_ERR'),
('ADM_SPN_W_DAN','PAR_CUS_SER_ORD'),
('ADM_SPN_W_DAN','PAR_ESS_NIV_CLI'),
('ADM_SPN_W_DAN','PAR_LGTPV_SPEC_ADE'),
('ADM_SPN_W_DAN','PAR_SAL_FRC_KNVV_VAL'),
('ADM_SPN_W_DAN','PAR_TYP_DOC_CAF'),
('ADM_SPN_W_DAN','PAR_TYP_DOC_STO'),
('ADM_SPN_W_DAN','PAR_CBU_DATE'),
('ADM_SPN_W_DAN','PAR_CUS_GRP5'),
('ADM_SPN_W_DAN','PAR_ESS_FIN_INT'),
('ADM_SPN_W_DAN','PAR_FIE_CST_GRP'),
('ADM_SPN_W_DAN','PAR_GSC_DP_RJT'),
('ADM_SPN_W_DAN','PAR_PLT_VIR_DEF'),
('ADM_SPN_W_DAN','PAR_TYP_CST'),
('ADM_SPN_W_DAN','PAR_TYP_DOC_NO_TRA'),
('ADM_SPN_W_DAN','PAR_CUS_SER_ITM'),
('ADM_SPN_W_DAN','PAR_ESS_INT_PRD'),
('ADM_SPN_W_DAN','PAR_FIE_RCH'),
('ADM_SPN_W_DAN','PAR_ITM_CAT'),
('ADM_SPN_W_DAN','PAR_SAL_FRC_CBU'),
('ADM_SPN_W_DAN','PAR_TYP_DOC'),
('ADM_SPN_W_DAN','PAR_TYP_DOC_RSN_USG'),
('ADM_SPN_W_DAN','PAR_TYP_DOC_INV'),
('ADM_SPN_W_DAN','PAR_TYP_INV_STA'),
('ADM_SPN_W_DAN','PAR_ACC_TTM_COP'),
('ADM_SPN_W_DAN','PAR_ESS_PRD'),
('ADM_SPN_W_DAN','PAR_FLG_DIR_SAL'),
('ADM_SPN_W_DAN','PAR_MPV_PRCTR'),
('ADM_SPN_W_DAN','PAR_CBU_VAL'),
('ADM_SPN_W_DAN','PAR_CUS_KAM'),
('ADM_SPN_W_DAN','PAR_HOR'),
('ADM_SPN_W_DAN','PAR_PUR_TYP_VAT'),
('ADM_SPN_W_DAN','PAR_TYP_CST_GRS_SAL'),
('ADM_SPN_W_DAN','PAR_TRN_POS_HYP_LOG'),
('ADM_SPN_W_DAN','PAR_TTM_SIM'),
('ADM_SPN_W_DAN','PAR_PALLETS_COST_ADE'),
('ADM_SPN_W_DAN','PAR_DSC_CBU'),
('ADM_SPN_W_DAN','D_COSUNI_IND_ADE'),
('ADM_SPN_W_DAN','PAR_IMAT_SUPP'),
('ADM_SPN_W_DAN','PAR_CBU'),
('ADM_SPN_W_DAN','PAR_CUS_ACC_CLK'),
('ADM_SPN_W_DAN','PAR_CAL_PLT'),
('ADM_SPN_W_DAN','PAR_COM'),
('ADM_SPN_W_DAN','PAR_DC_AR1'),
('ADM_SPN_W_DAN','PAR_SAL_NAT'),
('ADM_SPN_W_DAN','PAR_MKT_ORD'),
('ADM_SPN_W_DAN','PAR_CAT_TYP_LECT'),
('ADM_SPN_W_DAN','PAR_CTL_ERR'),
('ADM_SPN_W_DAN','PAR_DLT_CUS_PRI'),
('ADM_SPN_W_DAN','PAR_ESS_PRD_PLT'),
('ADM_SPN_W_DAN','PAR_FLG_PRM_SAL'),
('ADM_SPN_W_DAN','PAR_M_PRC_GRP'),
('ADM_SPN_W_DAN','PAR_SAL_ORG_PLT'),
('ADM_SPN_W_DAN','PAR_CUS_SER_RJT'),
('ADM_SPN_W_DAN','PAR_SAL_ITM_CAT'),
('ADM_SPN_W_DAN','PAR_TYP_DOC_CSL'),
('ADM_SPN_W_DAN','PAR_ESS_IND'),
('ADM_SPN_W_DAN','PAR_FIE_GRP'),
('ADM_SPN_W_DAN','PAR_OMC_SPEC_ADE'),
('ADM_SPN_W_DAN','PAR_MAT_RTPT'),
('ADM_SPN_W_DAN','PAR_EXE'),
('ADM_SPN_W_DAN','PAR_FIN_TAB_PAR_MEN'),
('ADM_SPN_W_DAN','PAR_CST_SIM'),
('ADM_SPN_W_DAN','PAR_CON_CNY'),
('ADM_SPN_W_DAN','PAR_CON'),
('ADM_SPN_W_DAN','PAR_MKT_PLN_CC'),
('ADM_SPN_W_DAN','PAR_CST_CEN_PET'),
('ADM_SPN_W_DAN','PAR_FLG_COM_SAL'),
('ADM_SPN_W_DAN','D_ESS_IMAT_ACT'),
('ADM_SPN_W_DAN','D_LOG_ALL'),
('ADM_SPN_W_DAN','PAR_D_ORD_CST_POS_SKU'),
('ADM_SPN_W_DAN','PAR_D_DEL_CST_POS_SKU'),
('ADM_SPN_W_DAN','D_PAL_HYP_LOG'),
('ADM_SPN_W_DAN','D_CANN_VOLMS'),
('ADM_SPN_W_DAN','D_MNP_HYP_LOG'),
('ADM_SPN_W_DAN','D_BRK_HYP_LOG_POS'),
('ADM_SPN_W_DAN','D_BRK_HYP_LOG'),
('ADM_SPN_W_DAN','D_AC_HYP_LOG'),
('ADM_SPN_W_DAN','D_WHS_HYP_LOG'),
('ADM_SPN_W_DAN','D_TRN_HYP_LOG'),
('ADM_SPN_W_DAN','D_ESS_JER_IMAT_BOM_1'),
('ADM_SPN_W_DAN','D_ESS_JER_IMAT_BOM_C'),
('ADM_SPN_W_DAN','D_ESS_IMAT_RECEP'),
('ADM_SPN_W_DAN','D_ESS_IMAT_RECEP_ADJ'),
('ADM_SPN_W_DAN','D_LOG_ALL_MTH'),
('ADM_SPN_W_DAN','D_LGC_HYP_PL'),
('ADM_SPN_W_DAN','D_MKT_CST_PLN_SPT'),
('ADM_SPN_W_DAN','D_ROUTI_IND_ADE'),
('ADM_SPN_W_DAN','D_COS_SAP_IND_ADE'),
('ADM_SPN_W_DAN','D_COS_VARIANCE_ADE'),
('ADM_SPN_W_DAN','D_ESS_IMAT_RECEP_CM'),
('ADM_SPN_W_DAN','D_BRK_HYP_LOG_POS_SPT'),
('ADM_SPN_W_DAN','D_ACT_HYP_IND'),
('ADM_SPN_W_DAN','D_TRN_HYP_LOG_DAY')
; 