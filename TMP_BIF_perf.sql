
-- T10 orig 
set current schema BIF3000M;

SELECT 
A.CBU_COD AS CBU_COD_A, 
B.CBU_COD AS CBU_COD_B, 
A.DIS_CHL_COD AS DIS_CHL_COD_A, 
B.DIS_CHL_COD AS DIS_CHL_COD_B , 
A.CUS_COD AS CUS_COD_A, 
B.CUS_COD AS CUS_COD_B , 
A.WEK_COD AS WEK_COD_A, 
B.WEK_COD AS WEK_COD_B , 
A.MTH_COD AS MTH_COD_A, 
B.MTH_COD AS MTH_COD_B , 
A.SFA_SHF_HDR_COD, 
A.SHF_STS_DAT, 
MAT_COD_AST , 
MAT_COD_SHF , 
A.FCG_VAL, 
A.SHF_ANO_COD, 
A.PDT_NBR_VAL, 
A.SHF_MAT_LGT_VAL, 
A.SHF_MAT_CAT_LGT_VAL, 
A.AVG_MTH_SAL_VAL, 
A.T_REC_INS_TST, 
B.T_REC_INS_TST, 
A.T_REC_SRC_TST, 
B.T_REC_SRC_TST, 
A.T_REC_UPD_TST, 
B.T_REC_UPD_TST 
FROM ( SELECT CBU_COD , DIS_CHL_COD , CUS_COD , WEK_COD , MTH_COD , MAT_COD AS MAT_COD_AST, D_SFA_AST_WEK.T_REC_INS_TST, D_SFA_AST_WEK.T_REC_SRC_TST, D_SFA_AST_WEK.T_REC_UPD_TST 
FROM BIF3000M.D_SFA_AST_WEK ) B 
FULL OUTER JOIN 
( SELECT CBU_COD , DIS_CHL_COD , CUS_COD , WEK_COD, MTH_COD , D_SFA_SHF_CND_WEK.SFA_SHF_HDR_COD, D_SFA_SHF_CND_WEK.SHF_STS_DAT, MAT_COD AS MAT_COD_SHF, D_SFA_SHF_CND_WEK.FCG_VAL, D_SFA_SHF_CND_WEK.PDT_NBR_VAL, D_SFA_SHF_CND_WEK.SHF_MAT_LGT_VAL, D_SFA_SHF_CND_WEK.SHF_MAT_CAT_LGT_VAL, D_SFA_SHF_CND_WEK.AVG_MTH_SAL_VAL, D_SFA_SHF_CND_WEK.SHF_ANO_COD, D_SFA_SHF_CND_WEK.T_REC_INS_TST, D_SFA_SHF_CND_WEK.T_REC_SRC_TST, D_SFA_SHF_CND_WEK.T_REC_UPD_TST 
FROM BIF3000M.D_SFA_SHF_CND_WEK) A 
ON A.MAT_COD_SHF = B.MAT_COD_AST AND A.CUS_COD = B.CUS_COD AND A.CBU_COD = B.CBU_COD AND A.DIS_CHL_COD = B.DIS_CHL_COD AND A.MTH_COD = B.MTH_COD AND A.WEK_COD = B.WEK_COD -- condition to avoid retrieving MAT_COD that are neither in shelf nor in assortment
WHERE (A.FCG_VAL > 0 or B.MAT_COD_AST is not null) 
AND (B.WEK_COD BETWEEN integer(to_char(current date - 14 days ,'YYYYWW')) AND integer(to_char(current date - 0 days ,'YYYYIW')) OR A.WEK_COD BETWEEN integer(to_char(current date - 14 days ,'YYYYIW')) AND integer(to_char(current date - 0 days ,'YYYYIW')))
WITH UR;


-- T11 no sub select 
set current schema BIF3000M;

SELECT 
A.CBU_COD AS CBU_COD_A, 
B.CBU_COD AS CBU_COD_B, 
A.DIS_CHL_COD AS DIS_CHL_COD_A, 
B.DIS_CHL_COD AS DIS_CHL_COD_B , 
A.CUS_COD AS CUS_COD_A, 
B.CUS_COD AS CUS_COD_B , 
A.WEK_COD AS WEK_COD_A, 
B.WEK_COD AS WEK_COD_B , 
A.MTH_COD AS MTH_COD_A, 
B.MTH_COD AS MTH_COD_B , 
A.SFA_SHF_HDR_COD, 
A.SHF_STS_DAT, 
B.MAT_COD AS MAT_COD_AST , 
A.MAT_COD AS MAT_COD_SHF , 
A.FCG_VAL, 
A.SHF_ANO_COD, 
A.PDT_NBR_VAL, 
A.SHF_MAT_LGT_VAL, 
A.SHF_MAT_CAT_LGT_VAL, 
A.AVG_MTH_SAL_VAL, 
A.T_REC_INS_TST, 
B.T_REC_INS_TST, 
A.T_REC_SRC_TST, 
B.T_REC_SRC_TST, 
A.T_REC_UPD_TST, 
B.T_REC_UPD_TST 
FROM BIF3000M.D_SFA_AST_WEK B 
FULL OUTER JOIN BIF3000M.D_SFA_SHF_CND_WEK A 
ON A.MAT_COD = B.MAT_COD AND A.CUS_COD = B.CUS_COD AND A.CBU_COD = B.CBU_COD AND A.DIS_CHL_COD = B.DIS_CHL_COD AND A.MTH_COD = B.MTH_COD AND A.WEK_COD = B.WEK_COD -- condition to avoid retrieving MAT_COD that are neither in shelf nor in assortment
WHERE (A.FCG_VAL > 0 or B.MAT_COD is not null) 
AND (B.WEK_COD BETWEEN integer(to_char(current date - 14 days ,'YYYYWW')) AND integer(to_char(current date - 0 days ,'YYYYIW')) OR A.WEK_COD BETWEEN integer(to_char(current date - 14 days ,'YYYYIW')) AND integer(to_char(current date - 0 days ,'YYYYIW')))
WITH UR;



-- T12 no sub select 
-- no : B.MAT_COD is not null
-- A LEFT OUTER jOIN B

set current schema BIF3000M;

SELECT 
A.CBU_COD AS CBU_COD_A, 
B.CBU_COD AS CBU_COD_B, 
A.DIS_CHL_COD AS DIS_CHL_COD_A, 
B.DIS_CHL_COD AS DIS_CHL_COD_B , 
A.CUS_COD AS CUS_COD_A, 
B.CUS_COD AS CUS_COD_B , 
A.WEK_COD AS WEK_COD_A, 
B.WEK_COD AS WEK_COD_B , 
A.MTH_COD AS MTH_COD_A, 
B.MTH_COD AS MTH_COD_B , 
A.SFA_SHF_HDR_COD, 
A.SHF_STS_DAT, 
B.MAT_COD AS MAT_COD_AST , 
A.MAT_COD AS MAT_COD_SHF , 
A.FCG_VAL, 
A.SHF_ANO_COD, 
A.PDT_NBR_VAL, 
A.SHF_MAT_LGT_VAL, 
A.SHF_MAT_CAT_LGT_VAL, 
A.AVG_MTH_SAL_VAL, 
A.T_REC_INS_TST, 
B.T_REC_INS_TST, 
A.T_REC_SRC_TST, 
B.T_REC_SRC_TST, 
A.T_REC_UPD_TST, 
B.T_REC_UPD_TST 
FROM BIF3000M.D_SFA_SHF_CND_WEK A 
LEFT OUTER JOIN BIF3000M.D_SFA_AST_WEK B 
ON A.MAT_COD = B.MAT_COD 
AND A.CUS_COD = B.CUS_COD 
AND A.CBU_COD = B.CBU_COD 
AND A.DIS_CHL_COD = B.DIS_CHL_COD 
AND A.MTH_COD = B.MTH_COD 
AND A.WEK_COD = B.WEK_COD -- condition to avoid retrieving MAT_COD that are neither in shelf nor in assortment
WHERE A.FCG_VAL > 0 -- jamais nul => A LEFT OUTER jOIN B
AND (B.WEK_COD BETWEEN integer(to_char(current date - 14 days ,'YYYYWW')) AND integer(to_char(current date - 0 days ,'YYYYIW')) OR A.WEK_COD BETWEEN integer(to_char(current date - 14 days ,'YYYYIW')) AND integer(to_char(current date - 0 days ,'YYYYIW')))
WITH UR;


CALL SYSPROC.ADMIN_CMD ('RUNSTATS ON TABLE BIF3000M.D_SFA_AST_WEK WITH DISTRIBUTION AND DETAILED INDEXES ALL');
CALL SYSPROC.ADMIN_CMD ('RUNSTATS ON TABLE BIF3000M.D_SFA_SHF_CND_WEK WITH DISTRIBUTION AND DETAILED INDEXES ALL');




--------------------------------

select 
count(*) 
from LEDMCIS.TR_SAD_DISCOUNT
with ur for fetch only;
-- Query execution time => 7 s: 184 ms


-- 201903       5000 26266581
select 
count(*) 
from LEDMCIS.TR_SAD_DISCOUNT
where 1=1
and ID_ORG_CBU = '5000'
and ID_SAD_BILLING_YYYYMMDD between 20190301 and 20190331 
with ur for fetch only;
-- Query execution time => 4 s: 247 ms / 3 s: 111 ms
-- cost 74 000

-- 201903       5300     2257
select 
count(*) 
from LEDMCIS.TR_SAD_DISCOUNT
where 1=1
and ID_ORG_CBU = '5300'
and ID_SAD_BILLING_YYYYMMDD between 20190301 and 20190331 
with ur for fetch only;
-- cost 51
-- Query execution time => 57 ms !!

select 
count(*) 
from LEDMCIS.TR_SAD_DISCOUNT_PDA_V1
with ur for fetch only;
-- Query execution time => 6 s: 833 ms

-- 201903       5000 26266581
select 
count(*) 
from LEDMCIS.TR_SAD_DISCOUNT_PDA_V1
where 1=1
and ID_ORG_CBU = '5000'
and ID_SAD_BILLING_YYYYMMDD between 20190301 and 20190331 
with ur for fetch only;
-- Query execution time => 232 ms / 238 ms
-- cost 10 200

-- 201903       5300     2257
select 
count(*) 
from LEDMCIS.TR_SAD_DISCOUNT_PDA_V1
where 1=1
and ID_ORG_CBU = '5300'
and ID_SAD_BILLING_YYYYMMDD between 20190301 and 20190331 
with ur for fetch only;

-- Query execution time => 232 ms ??? /36 ms
-- cost 290

