
GRANT ROLE CBI_USER TO USER BOUTAHMH; 




revoke role NAM_READ from role EDM_ADM;
revoke role ODS_READ from role ODS_USER;

GRANT ROLE MEX_ADM TO USER MOGENRYA,SCOTTINI;

grant role EDW_LUSER to user CEDWREAD;

revoke role EDW_LUSER from user CEDWREAD;


 revoke role EDW_LUSER from user WEYANTPR;

GRANT ROLE EDM_ADM TO USER DUBOISCN; -- CCBIP00


grant role BRX_ADM to user ANTONOYU,MALINIAL,STOGOVAL;


REVOKE  USE OF TABLESPACE CEDWSFC1_D FROM ROLE "EDW_ADM";
REVOKE USE OF TABLESPACE CEDWSFC1_I FROM ROLE "EDW_ADM";


GRANT USE OF TABLESPACE CEDWSFC1_D TO ROLE "EDW_ADM";
GRANT USE OF TABLESPACE CEDWSFC1_I TO ROLE "EDW_ADM";



GRANT ROLE CBI_USER TO USER POSELO;



REVOKE ROLE SCO_ADM from user MARCHUSI;

grant SQLADM on database TO user Infaods;

GRANT ROLE CBI_RPF, CBI_USER to user LAIWAICH;
REVOKE ROLE CBI_USER from user LAIWAICH;


CREATE ROLE EDW_COCE;
COMMENT ON ROLE EDW_COCE is 'Access to %OCE% objects PDA 2020-09-28';
GRANT ROLE EDW_COCE TO USER milosene WITH ADMIN OPTION;



REVOKE ROLE EDW_CUSER FROM USER EDWADT;
REVOKE ROLE EDW_LINFA FROM USER EDWRADT;
GRANT ROLE EDW_LUSER TO USER EDWRADT;


GRANT ROLE EDW_CINFA to user CEDWSFC1;


REVOKE ROLE SCO_ADM FROM USER GARCESER; 

GRANT ROLE SCO_ADM TO USER POSELO,ALVAREPL,MARCHUSI;

GRANT ROLE EDW_CRUSER,EDW_LSCO TO USER LOPEZ289; -- CEDWP00


GRANT ROLE AME_ADM to USER BELEPA;

grant CREATEIN,ALTERIN,DROPIN on schema LEDMAR3 to user LEDMAR3;

grant CREATETAB on database to user LEDMAR3;

grant CREATETAB on database to role SCO_MSTR;



GRANT ROLE CBI_ADM TO USER LAGORENA;

GRANT ROLE CBI_RPF TO USER LAGORENA;

CREATE ROLE EDW_LADT;
COMMENT ON ROLE EDW_LADT is 'to manage EDWADT schema / PDA 2020-09-21';
GRANT ROLE EDW_LADT TO USER MILOSENE WITH ADMIN OPTION;

GRANT ROLE EDW_CUSER,EDW_LINFA to user EDWADT;

REVOKE ROLE BIF_MSTR FROM USER BIFCNP;
GRANT ROLE BIF_INFA TO USER BIFCNP;

REVOKE ROLE BIF_INFA FROM USER BIFCNP;
GRANT ROLE BIF_MSTR TO USER BIFCNP;


GRANT ROLE EDW_LBIF,EDW_LCBI to user DJOUDIDO,HRIRANA,ELMERNMA;  

GRANT ROLE CBI_USER TO USER BUDINAN;


GRANT ROLE CBI_ADM TO USER LOPEZ289;


GRANT ROLE CIS_ADM to user OSTRITVA;


GRANT ROLE BIF_INFA TO USER BIFCNP;


REVOKE ROLE SCO_READ FROM USER LEDMAR3;
GRANT ROLE SCO_INFA,SCO_MSTR TO USER LEDMAR3;

GRANT ROLE NAM_ADM TO USER LOPEZ289; -- LNAMP00

GRANT ROLE UKI_ADM,UKI_ADMW TO USER SOFIANHA, TANIADE; -- LGBXP00
GRANT ROLE UKI_ADM TO USER SOFIANHA, TANIADE; -- LGBXP00


-- CCBIP00: CEDM, CEDMREAD
GRANT ROLE EDM_CUSER TO USER VALENZRE;

-- CEDWP00: CEDW, CEDWREAD
GRANT ROLE EDW_CUSER TO USER VALENZRE;



GRANT ROLE EDW_CUSER TO USER vaudouse;

GRANT ROLE SCO_ADM to user CINARIS;


GRANT ROLE NAM_ADM TO USER BELAIRMA,CHAPUYAN;

GRANT EDW_ADM to user GRAGASCH;

grant role BRX_READ to user melicihe;

GRANT ROLE SCO_ADM TO USER lemairan,liegeoba,lawsonmi;

---------------


------------------------------------------------------------------------------------
-- @@
-- role naming rules
-- xxx_ADM   administrator = delevelopper = can create in DEV
-- xxx_CUSER Central User
------------------------------------------------------------------------------------

-----------------------
-- #22 ROLES       SYSCAT.ROLES
-----------------------
SELECT
ROLENAME 
FROM SYSCAT.ROLES
where 1=1
--and ROLENAME LIKE '%CIS%'
--and ROLENAME LIKE '%!_ADM%' escape '!' 
order by ROLENAME
FOR FETCH ONLY WITH UR;

--db2 "select ROLENAME from SYSCAT.ROLES order by ROLENAME"


SELECT
*   
FROM SYSCAT.ROLEAUTH
WHERE 1=1
AND ROLENAME = 'D2ITOOLS'
ORDER BY GRANTEE, ROLENAME   
FOR FETCH ONLY WITH UR;

-----------------------
-- #23_10 SYSCAT.ROLEAUTH granted ROLES to users in a list 
-----------------------
WITH R (GRANTEE, ROLENAME) -- eliminate doubles (same role/grantee granted by <> grantors) 
AS ( SELECT DISTINCT GRANTEE, ROLENAME FROM SYSCAT.ROLEAUTH)
SELECT 
current server as DB
,GRANTEE
,LISTAGG(trim(ROLENAME), ',') WITHIN GROUP(ORDER BY ROLENAME) as LST_ROLE
FROM R
WHERE 1=1
--and GRANTEE =  'BOUTAHMH'  --'CEDWREAD'-- 'LOPEZ289' --'LAGORENA'
--and GRANTEE like ('CEDW%')
--and GRANTEE in ('MOGENRYA','SCOTTINI', 'MOLINAAN')
--and GRANTEE in ('EDWADT','EDWRADT')
--and ROLENAME like '%SWE%'
--and ROLENAME in ('EDW_CUSER')
--ORDER BY GRANTEE, ROLENAME
GROUP BY GRANTEE
ORDER BY GRANTEE  
FOR FETCH ONLY WITH UR;

-----------------------
-- #23_12 SYSCAT.ROLEAUTH generate GRANT ROLE TO USER from a model user  
-----------------------
WITH R (GRANTEE, ROLENAME) -- eliminate doubles (same role/grantee granted by <> grantors) 
AS ( SELECT DISTINCT GRANTEE, ROLENAME FROM SYSCAT.ROLEAUTH)
SELECT 
'GRANT ROLE ' || LISTAGG(trim(R.ROLENAME), ',') WITHIN GROUP(ORDER BY R.ROLENAME) || ' TO USER ' || 'DUBOISCN' ||';' || ' -- ' || current server cmd
FROM R
WHERE 1=1
and GRANTEE = 'WURTZSE'
--and GRANTEE like ('MO%')
--and GRANTEE in ('LYTVYNOE', 'FLORESSI', 'ROIGJO')
--and ROLENAME like '%SWE%'
--and ROLENAME = 'UKI_ADM'
--ORDER BY GRANTEE, ROLENAME
GROUP BY GRANTEE
ORDER BY GRANTEE  
FOR FETCH ONLY WITH UR;

-----------------------
-- $23_15 SYSCAT.ROLEAUTH generate REVOKE ROLE FROM USER   
-----------------------
WITH R (GRANTEE, ROLENAME) -- eliminate doubles (same role/grantee granted by <> grantors) 
AS ( SELECT DISTINCT GRANTEE, ROLENAME FROM SYSCAT.ROLEAUTH)
, U (GRANTEE) as (VALUES
 ('CEDWREAD')
,('EDWD2I')
)
SELECT 
'REVOKE ROLE ' || LISTAGG(trim(R.ROLENAME), ',') WITHIN GROUP(ORDER BY R.ROLENAME) || ' FROM USER ' || R.GRANTEE || ';' cmd
FROM R
INNER JOIN U ON (R.GRANTEE = U.GRANTEE)
WHERE 1=1
--and ROLENAME like '%SWE%'
--and ROLENAME = 'UKI_ADM'
GROUP BY R.GRANTEE
ORDER BY R.GRANTEE  
FOR FETCH ONLY WITH UR;

-- users grantés à un rôle / ou rôle d'un user SYSCAT.ROLEAUTH -----------------------------------
SELECT distinct 
 substr(GRANTEE,1,10) as GRANTEE  
,substr(ROLENAME,1,10) as ROLENAME 
FROM SYSCAT.ROLEAUTH
WHERE 1=1
--and GRANTEE in ('LEMAIRAN','LIEGEOBA','LAWSONMI','CINARIS')
--and ROLENAME = 'CBI_RPF'
--and GRANTEE in ('CALDAT')
and ROLENAME = 'EDW_CUSER'
and GRANTEE in ('LYMA','NADURAJO','THIAWKFR','WEYANTPR')
--and ROLENAME like 'BIF@_%' escape '@'
--and ROLENAME in ('EDW_CUSER', 'EDW_CRUSER')
--ORDER BY GRANTEE, ROLENAME
ORDER BY ROLENAME, GRANTEE  
FOR FETCH ONLY WITH UR;

-- users grantés à un rôle / ou rôle d'un user SYSCAT.ROLEAUTH -----------------------------------
SELECT 'revoke role EDW_LUSER from user ' || GRANTEE || ';' 
FROM SYSCAT.ROLEAUTH
WHERE 1=1
--and GRANTEE in ('LEMAIRAN','LIEGEOBA','LAWSONMI','CINARIS')
--and ROLENAME = 'CBI_RPF'
--and GRANTEE in ('CALDAT')
and ROLENAME = 'EDW_LUSER'
and GRANTEE in ('LYMA','NADURAJO','THIAWKFR','WEYANTPR')
--and ROLENAME like 'BIF@_%' escape '@'
--and ROLENAME in ('EDW_CUSER', 'EDW_CRUSER')
--ORDER BY GRANTEE, ROLENAME
ORDER BY ROLENAME, GRANTEE  
FOR FETCH ONLY WITH UR;


-- users grantés à un rôle WITH ADMIN OPTION SYSCAT.ROLEAUTH -----------------------------------
SELECT
distinct GRANTEE, GRANTEETYPE, ROLENAME   
FROM SYSCAT.ROLEAUTH
WHERE 1=1
AND ADMIN = 'Y'
ORDER BY GRANTEE, ROLENAME   
FOR FETCH ONLY WITH UR;

-------------- role portant sur des schema de tables
select * 
from SYSCAT.TABAUTH 
where 1=1
--AND TABSCHEMA in ('BIF0000T')
--AND TABSCHEMA in ('SWEIT1','SWEBIT','SWEMIT')
AND TABSCHEMA like 'LEDMAR%'
--AND TABNAME = 'SND_FLW_MAX'
--and grantee = 'SCO_ADM'
--and grantee in ('BIF0000T', 'BIF_INFA ')
--and grantee = 'UKIRSTGE' --'UKICDWHW' 
and GRANTEETYPE = 'R'
--and CONTROLAUTH = 'Y'
--and INSERTAUTH = 'N'
--and SELECTAUTH = 'Y'
ORDER BY TABSCHEMA, TABNAME
FOR FETCH ONLY WITH UR;


select GRANTEE, TABSCHEMA, GRANTEETYPE, count(*) as nb 
from SYSCAT.TABAUTH 
where 1=1
--AND TABSCHEMA like 'CAL%'
--AND TABSCHEMA in ('SWEES1')
AND TABSCHEMA in ('CEDWREAD','EDW2I')
--AND TABSCHEMA in ('LEDMDCHM', 'LEDMDCHE')
--and GRANTEETYPE = 'R'
--and CONTROLAUTH = 'N'
--and INSERTAUTH = 'Y'
group by GRANTEE, GRANTEETYPE, TABSCHEMA
ORDER BY GRANTEE, GRANTEETYPE, TABSCHEMA
FOR FETCH ONLY WITH UR;

-------------- roles avec liste des schémas qui ont une table grantée 
-- sort tj des schéma en double... / disparait si restriction sur GRANTEE ?
select 
 GRANTEE, GRANTEETYPE, count(*) as nb_tab
,LISTAGG(distinct TABSCHEMA, ', ') WITHIN GROUP (ORDER BY TABSCHEMA) as SCHEMAS  
from SYSCAT.TABAUTH 
where 1=1
and GRANTEETYPE = 'R'
--and CONTROLAUTH = 'Y'
--and CONTROLAUTH = 'N'
--and INSERTAUTH = 'N'
--and GRANTEE = 'CEDWREAD'
--and GRANTEE like 'CEDW%'
group by GRANTEE, GRANTEETYPE
ORDER BY GRANTEE, GRANTEETYPE
FOR FETCH ONLY WITH UR;

--  CBISAS_READ  R               38 CBISAS  , CBISAS  
select 
GRANTEE, GRANTEETYPE, count(*) as nb_tab
,LISTAGG(distinct TABSCHEMA, ', ') WITHIN GROUP (ORDER BY TABSCHEMA) as SCHEMAS
from SYSCAT.TABAUTH 
where 1=1
and GRANTEE in ('CBI_READ', 'CBI_USER')
and GRANTEETYPE = 'R'
--and CONTROLAUTH = 'Y'
and CONTROLAUTH = 'N'
--and INSERTAUTH = 'N'
group by GRANTEE, GRANTEETYPE
ORDER BY GRANTEE, GRANTEETYPE
FOR FETCH ONLY WITH UR;

-------------- role avec des droits par schema
select GRANTEE, GRANTEETYPE, TABSCHEMA, count(*) as nb
from SYSCAT.TABAUTH 
where 1=1
AND TABSCHEMA in ('BIF0000T')
--AND TABSCHEMA in ('CBI', 'CEDM', 'CEDMREAD')
--AND TABSCHEMA in ('LEDMDCHE', 'LEDMDCHD', 'LEDMDCHM', 'LEDMDCHW', 'LEDMCIS','LEDWDCHE', 'LEDWDCHD', 'LEDWDCHM', 'LEWMDCHW', 'LEDWCIS')
--and TABSCHEMA like 'CEDM%'
--and GRANTEETYPE = 'R'
--AND SELECTAUTH = 'Y' and CONTROLAUTH = 'N' and INSERTAUTH = 'N' and DELETEAUTH = 'N' and UPDATEAUTH = 'N' -- only select
--and CONTROLAUTH = 'Y'
--and SELECTAUTH = 'Y'
--and DELETEAUTH = 'Y'
--and INSERTAUTH = 'N'
group by GRANTEE, GRANTEETYPE, TABSCHEMA
--ORDER BY GRANTEE, TABSCHEMA
ORDER BY TABSCHEMA, GRANTEE 

FOR FETCH ONLY WITH UR;

-------------- authorization on SWEES1.M_SUB_FAM_CBU
select 
*
from SYSCAT.TABAUTH 
where 1=1
--and TABSCHEMA = 'CEDWREAD'
and TABNAME = 'R_TGK_ETI_ELM'
ORDER BY GRANTEE, TABSCHEMA
FOR FETCH ONLY WITH UR;

-------------- role avec des droits sur des MQT
select A.*
from SYSCAT.TABAUTH A
INNER JOIN SYSCAT.TABLES T ON (A.TABSCHEMA = T.TABSCHEMA and A.TABNAME = T.TABNAME)   
where 1=1
AND T.TYPE = 'S'
AND A.TABSCHEMA in ('LEDMCIS')
--AND TABSCHEMA in ('CEDM','EDMNAM','EDMRSWE','CEDMREAD','EDMRNAM','EDMRDACH','EDMSWE','EDMDACH')
and GRANTEETYPE = 'R'
--and A.CONTROLAUTH = 'Y'
--and SELECTAUTH = 'Y'
--and INSERTAUTH = 'N'
ORDER BY GRANTEE, A.TABSCHEMA, A.TABNAME
FOR FETCH ONLY WITH UR;

-------------- roles et users avec droit sur une table / vue
SELECT
 substr(A.GRANTOR,1 ,8) as GRANTOR
--A.GRANTORTYPE,
,A.GRANTEE
,A.GRANTEETYPE
,substr(A.TABSCHEMA,1 ,10) AS TABSCHEMA
,substr(A.TABNAME,1 , 40) AS TABNAME
,T.TYPE
,A.CONTROLAUTH
,A.ALTERAUTH
,A.DELETEAUTH
,A.INDEXAUTH
,A.INSERTAUTH
,A.REFAUTH
,A.SELECTAUTH
,A.UPDATEAUTH
FROM SYSCAT.TABAUTH A
INNER JOIN SYSCAT.TABLES T ON (A.TABSCHEMA = T.TABSCHEMA and A.TABNAME = T.TABNAME)
WHERE 1=1 
--AND A.TABSCHEMA = 'LEDMAR3'
AND A.GRANTEE = 'NAM_READ'
--and GRANTEE = 'COLOMBMX'
--AND A.TABNAME like 'T_RUN%'
--AND A.TABNAME = 'PS_SG_AG_CPTSV_F00'
--AND A.GRANTEE in ('LADELFGI','SWE_USER')
--AND A.GRANTEETYPE= 'R'
--AND A.CONTROLAUTH = 'Y'
AND (A.SELECTAUTH <> 'Y' )
--AND A.SELECTAUTH = 'Y' and A.CONTROLAUTH = 'N' and A.INSERTAUTH = 'N' and A.DELETEAUTH = 'N' and A.UPDATEAUTH = 'N' -- only select
--AND (A.INSERTAUTH = 'Y' OR A.DELETEAUTH = 'Y' OR A.UPDATEAUTH = 'Y') 
--AND A.TABSCHEMA in ('ODSEDW') 
--AND A.TABNAME = 'S_OCE__CALL__C'
--AND A.TABNAME in ('R_TGK_DST_ELM_COR_PL','R_TGK_DST_HIE','R_TGK_DST_NOD_HIE_COR_PL','R_TGK_DST_NOD_LNK_COR_PL')
ORDER BY 
A.GRANTEE, 
A.TABSCHEMA,
A.TABNAME
FOR FETCH ONLY WITH UR;

select * 
from SYSCAT.TABLES
WHERE 1=1
--and TABSCHEMA = 'CBIRPF'
and tbspace = 'ZZ_TBS'
order by TABSCHEMA, TABNAME
FOR FETCH ONLY WITH UR;

-------------- roles et users avec droit des schemas des tables
select 
--* 
GRANTEE, GRANTEETYPE, TABSCHEMA, count(*) as nb_obj
from SYSCAT.TABAUTH B 
where 1=1
--AND B.TABSCHEMA in ('EDWAR1', 'EDWAR2', 'EDWAR3')
--AND B.TABSCHEMA in ('CEDM', 'CEDMREAD')
--AND B.TABSCHEMA in ('LEDMDCHE','LEDWDCHE','LEDMDCHM','LEDWDCHM','LEDMDCHW','LEDWDCHW','LEDMDCHD','LEDWDCHD')
AND B.GRANTEE = 'EDW_ADM'
--AND B.GRANTEE in ('AMEREAD','LEESAME')
AND B.GRANTEETYPE= 'R'
--AND B.CONTROLAUTH = 'Y'
AND (B.SELECTAUTH = 'Y' AND B.INSERTAUTH = 'N' AND B.DELETEAUTH = 'N' OR B.UPDATEAUTH = 'N')  -- only select
--AND (B.INSERTAUTH = 'Y' OR B.DELETEAUTH = 'Y' OR B.UPDATEAUTH = 'Y') -- update
group by B.TABSCHEMA, B.GRANTEETYPE, B.GRANTEE
ORDER BY B.TABSCHEMA, B.GRANTEETYPE, B.GRANTEE
FOR FETCH ONLY WITH UR;

-------------- schemas d'une table
select 
--* 
BASE_TABSCHEMA, BASE_TABNAME, TABSCHEMA, TABNAME, TYPE  
from 
SYSCAT.TABLES
WHERE 1=1 
--and TABSCHEMA ='INFAODS'
and tabname in ('TR_CURRENCY_EXCHANGE')
order by tabschema, tabname
FOR FETCH ONLY WITH UR;
 
-------------- objects qui n'ont pas les droits voulus 
SELECT 
 A.TABSCHEMA
,A.TABNAME 
from SYSCAT.TABLES A 
where 1=1
AND A.TABSCHEMA = 'LEESAME'
--AND A.TABNAME = 'F_FNC_ACC_DOC'
--AND A.TABNAME in ('F_FNC_ACC_DOC')
and not exists (
select * 
from SYSCAT.TABAUTH B 
where 1=1
and A.TABSCHEMA = B.TABSCHEMA
and A.TABNAME = B.TABNAME
--AND B.GRANTEE = 'SWEES1'
AND B.GRANTEE in ('AMEREAD','LEESAME')
AND (B.SELECTAUTH = 'Y' AND B.INSERTAUTH = 'N')
--AND (B.INSERTAUTH = 'Y' OR B.DELETEAUTH = 'Y' OR B.UPDATEAUTH = 'Y')
)
ORDER BY A.TABSCHEMA, A.TABNAME
FOR FETCH ONLY WITH UR;

-------------- role et users avec droit sur une table pour des user definis comme schema
select T.* 
from SYSCAT.TABAUTH T
inner join SYSCAT.SCHEMATA S
on (T.GRANTEE = S.SCHEMANAME)
where 1=1
--AND TABSCHEMA in ('CALDAT')
--AND T.GRANTEE = 'SWEES1'
AND T.GRANTEE like 'WTS%'
--AND (INSERTAUTH = 'Y' OR DELETEAUTH = 'Y' OR UPDATEAUTH = 'Y')
--AND TABNAME = 'F_FNC_ACC_DOC'
-- AND TABNAME in ('F_FNC_ACC_DOC')
ORDER BY T.TABSCHEMA, T.TABNAME, T.GRANTEE
FOR FETCH ONLY WITH UR;

select * 
from SYSCAT.TABAUTH 
where 1=1
AND CONTROLAUTH = 'N'
AND (
(TABSCHEMA in ('CALDAT') 
AND TABNAME in ('CORE_F_ONE_DAN_KPI_FI_AR'))
OR 
(TABSCHEMA in ('CEDW') 
AND TABNAME in ('F_FNC_ACC_DOC'))
)
ORDER BY TABSCHEMA, TABNAME, GRANTEE
FOR FETCH ONLY WITH UR;

-- CALDAT.CORE_F_ONE_DAN_KPI_FI_AR : user CALDATR
-- CEDW.F_FNC_ACC_DOC              : roles EDW_CINFA EDW_CUSER

---tabauth droits sur une vue
select T.* 
from SYSCAT.TABAUTH T
where 1=1
AND TABSCHEMA = 'CALDAT'
--AND TABNAME = 'BIF_P_EVR_GBL'
and GRANTEE = 'CALDAT'
--and GRANTEETYPE = 'R'
--AND TABNAME in ('D_SND_DEL')
--AND TABNAME in ('VM_F_STF_DAI','VM_F_STH_DAI')
ORDER BY T.TABSCHEMA, T.TABNAME, T.GRANTEE
FOR FETCH ONLY WITH UR;

-----------------------
-- #21_05 SYSCAT.SCHEMAAUTH : SCHEMA authorization 
-----------------------
select
current server as DB
,A.*
from SYSCAT.SCHEMAAUTH A
WHERE 1=1 
and SCHEMANAME like 'EDWDCH%'
and A.GRANTEETYPE = 'R'
--AND A.GRANTEE = 'SWEES1'
order by a.SCHEMANAME, a.GRANTEE 
FOR FETCH ONLY WITH UR;

select 
 SCHEMANAME
,GRANTEE 
,ALTERINAUTH A
,CREATEINAUTH C
,DROPINAUTH D 
from SYSCAT.SCHEMAAUTH
where 1=1 
--and SCHEMANAME = 'CBIRPF'
and SCHEMANAME like 'EDWDCH%'
 --and GRANTEE='SCO_ADM'
 FOR FETCH ONLY WITH UR;

-- schema list
select * 
from SYSCAT.SCHEMATA
where 1=1 
and SCHEMANAME = 'ODSE0046'
ORDER BY SCHEMANAME
FOR FETCH ONLY WITH UR;


-- GRANT CREATEIN, ALTERIN, DROPIN ON SCHEMA SWEES1 TO USER SWEES1;

--- SCHEMA -------------
select
current server as DB
,a.SCHEMANAME,
a.OWNER,
a.OWNERTYPE,
a.DEFINER ,
a.DEFINERTYPE,
a.CREATE_TIME,
a.REMARKS
from SYSCAT.SCHEMATA A
WHERE 1=1
--and SCHEMANAME in ('LEDMDEF')
--and SCHEMANAME LIKE '%SWE%'
order by a.SCHEMANAME
FOR FETCH ONLY WITH UR;

-- #21_05 SYSCAT.SCHEMAAUTH : SCHEMA authorization 
select
*
from SYSCAT.SCHEMAAUTH A
WHERE 1=1 
--and a.SCHEMANAME = 'LEDM5700'
AND A.GRANTEE = 'LEDM5700'
order by a.SCHEMANAME
FOR FETCH ONLY WITH UR;
-- GRANT CREATEIN, ALTERIN, DROPIN ON SCHEMA SWEES1 TO USER SWEES1;

-----------------------
-- #01_02 SYSCAT.TABLES main columns
-----------------------
SELECT  
a.TABSCHEMA, 
a.TABNAME,
a.OWNER,
a.TYPE,
a.STATUS,
a.CREATE_TIME,
a.ALTER_TIME,
a.INVALIDATE_TIME,
a.CARD,
a.NPAGES,
a.FPAGES,
a.OVERFLOW,
a.TBSPACE,
a.INDEX_TBSPACE,
a.LONG_TBSPACE,
a.COMPRESSION
FROM SYSCAT.TABLES a
WHERE 1=1 
AND a.TABSCHEMA = 'SWEADM' 
--AND a.TABSCHEMA in ('UKICSTGD','UKICDWHD','UKICDTMD')
--AND a.TABSCHEMA in ('CEDWMTM', 'CEDWCAS',  'CEDWCLI', 'CEDWZ01')
--AND a.TABNAME = 'VBRP'
--AND a.TABNAME like 'T_TA_AC_COMMDETAIL%'
--AND a.TABNAME like '%DAI%'
--AND OWNER = 'WRIGLEDA'
--AND TABNAME in ('D_SND_DEL')
--AND a.TABNAME in ('VM_F_STF_DAI','VM_F_STH_DAI')
-- AND a.ACTIVE_BLOCKS > 0 -- tables avec index MDC
-- and REMARKS LIKE '%[___]%' -- nÂ° livraison SG
-- AND substr(a.PROPERTY, 13, 1) = 'Y' -- vue statistique
-- AND substr(a.PROPERTY,21,1) = 'Y' -- synopsis table 10.5
-- AND substr(a.PROPERTY,23,1) = 'Y' -- shadow table 10.5
-- and a.type = 'V' 
-- and a.type = 'S' -- S = Materialized query table
-- and A.VOLATILE= 'C' -- table VOLATILE
-- and A.COMPRESSION <> 'N' and a.PCTPAGESSAVED >= 0 and  a.PCTPAGESSAVED <= 30 -- mauvaise row compression 
ORDER BY TABNAME
FOR FETCH ONLY WITH UR;

select 
count(*) from CBI.VM_F_STF_DAI
with UR;
-- dev 31 548 756

SELECT  
a.TABSCHEMA, 
a.TBSPACE,
a.INDEX_TBSPACE,
a.LONG_TBSPACE,
count(*)
FROM SYSCAT.TABLES a
WHERE 1=1 
--AND a.TABSCHEMA = 'CEDWCLI' 
--AND a.TABSCHEMA in ('CEDWMTM', 'CEDWCAS',  'CEDWCLI', 'CEDWZ01')
--AND a.TABNAME = 'VBRP'
--AND a.TABNAME like '%DAI%'
--AND a.TABNAME in ('VM_F_STF_DAI','VM_F_STH_DAI')
-- AND a.ACTIVE_BLOCKS > 0 -- tables avec index MDC
-- and REMARKS LIKE '%[___]%' -- nÂ° livraison SG
-- AND substr(a.PROPERTY, 13, 1) = 'Y' -- vue statistique
-- AND substr(a.PROPERTY,21,1) = 'Y' -- synopsis table 10.5
-- AND substr(a.PROPERTY,23,1) = 'Y' -- shadow table 10.5
-- and a.type = 'S' -- S = Materialized query table
-- and A.VOLATILE= 'C' -- table VOLATILE
-- and A.COMPRESSION <> 'N' and a.PCTPAGESSAVED >= 0 and  a.PCTPAGESSAVED <= 30 -- mauvaise row compression 
group by
a.TABSCHEMA, 
a.TBSPACE,
a.INDEX_TBSPACE,
a.LONG_TBSPACE
ORDER BY 
a.TABSCHEMA, 
a.TBSPACE,
a.INDEX_TBSPACE,
a.LONG_TBSPACE
FOR FETCH ONLY WITH UR;

------------------------------------------------------
-- #20_02 AUTH_LIST_AUTHORITIES_FOR_AUTHID table function: autorites d'un User, Role, Groupe (remplace get authorizations >= 10.5)
------------------------------------------------------
-- The AUTH_LIST_AUTHORITIES_FOR_AUTHID table function returns all authorities held by the authorization ID, 
-- either found in the database configuration file 
-- or granted to an authorization ID directly or indirectly through a group or a role.
-- >>-AUTH_LIST_AUTHORITIES_FOR_AUTHID--(--authid--,--authidtype--)-><
-- authid
--  An input argument of type VARCHAR(128) that specifies the authorization ID being queried. 
-- The authorization ID can be a user, group or a role. If authid is NULL or an empty string, an empty result table is returned.
-- authidtype
--  G: Group
--  R: Role
--  U: User
-- Value
--  N = Not held
--  Y= Held
--  * = Not applicable

------------------------------------------------------
SELECT char(AUTHORITY,30) AS AUTHORITY, D_USER, D_GROUP, D_PUBLIC, ROLE_USER, ROLE_GROUP, ROLE_PUBLIC, D_ROLE 
FROM TABLE 
--(SYSPROC.AUTH_LIST_AUTHORITIES_FOR_AUTHID ('GRAGASCH', 'U') ) AS T
(SYSPROC.AUTH_LIST_AUTHORITIES_FOR_AUTHID ('DABADIPA', 'U') ) AS T 
--(SYSPROC.AUTH_LIST_AUTHORITIES_FOR_AUTHID ('PUBLIC', 'G') ) AS T 
 ORDER BY AUTHORITY;
 
 
 
 ---------------------------------------------
-- #10_05 SYSCAT.TBSPACEAUTH droit sur les tablespaces / tablespace authorization / tablespaces authorization / tbs authorization
-- Each row represents a user or group that has been granted the USE privilege on a particular table space in the database.
---------------------------------------------
-- GRANTOR	VARCHAR (128)	 	Grantor of the privilege.
-- GRANTORTYPE	CHAR (1)	 	
--   S = Grantor is the system
--   U = Grantor is an individual user
-- GRANTEE	VARCHAR (128)	 	Holder of the privilege.
-- GRANTEETYPE	CHAR (1)	 	
--   G = Grantee is a group
--   R = Grantee is a role
--   U = Grantee is an individual user
-- TBSPACE	VARCHAR (128)	 	Name of the table space.
-- USEAUTH	CHAR (1)	 	Privilege to create tables within the table space.
--   G = Held and grantable
--   N = Not held
--   Y = Held
---------------------------------------------
SELECT 
 A.GRANTOR
,A.GRANTORTYPE
,A.GRANTEE
,A.GRANTEETYPE
,A.TBSPACE
,A.USEAUTH
FROM SYSCAT.TBSPACEAUTH A
WHERE  1=1 
--AND GRANTEETYPE = 'R'
AND A.GRANTEE = 'SCO_MSTR'
--AND A.TBSPACE = 'TEMPUSR16_01_END'
--AND A.TBSPACE LIKE 'LEDM!_T%' escape '!'
AND A.TBSPACE LIKE 'ZZ_TBS%'
ORDER BY A.TBSPACE, A.GRANTEETYPE, A.GRANTEE
FOR READ ONLY WITH UR;

--------------------------------------------------------------------
-- #10_06 SYSCAT.TBSPACEAUTH * SYSCAT.TABLESPACES users autorises aux tbs user
--------------------------------------------------------------------
SELECT 
 A.GRANTOR
,A.GRANTORTYPE
,A.GRANTEE
,A.GRANTEETYPE
,A.TBSPACE
,B.TBSPACEID
,A.USEAUTH
,B.DATATYPE
FROM SYSCAT.TBSPACEAUTH A
INNER JOIN SYSCAT.TABLESPACES B
ON (A.TBSPACE = B.TBSPACE)
WHERE  1=1 
--and B.DATATYPE = 'U' 
--AND A.GRANTEE = 'X108810'
--AND A.TBSPACE = 'TEMPUSR16_01_END'
ORDER BY A.TBSPACE
FOR READ ONLY WITH UR;
 
