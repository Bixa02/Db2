select count(*) from TSI523_DOSCONTRAT;


select
APPLICATION_NAME, count(*) as NB
from SYSIBMADM.MON_CONNECTION_SUMMARY
group by APPLICATION_NAME
order by APPLICATION_NAME
;

select tabschema, type, count(*) NB from syscat.tables 
where 1=1 
group by tabschema, type
order by tabschema, type
;





select tabschema, tabname from syscat.tables 
where 1=1 
and tabschema = 'SI00P'
order by tabschema, tabname
;

/*
TABSCHEMA TABNAME
 --------- -------------
 DBA       T02
 DBA       TAB01A2
 DBA       TAPB01
 DBA       TAPB02
 DBA       TAPB03
 DBA       TEST10
 DBA       TRF100_BANQUE
 DBA       TAB01A0
 DBA       TAB01A1
*/

grant select on table DBA.T02 to user YPL;

-- GRANT CREATEIN, ALTERIN, DROPIN ON SCHEMA SWEES1 TO USER SWEES1;
GRANT SELECTIN ON SCHEMA DBA TO USER YPL;


-----------------------
-- #21_01 SYSCAT.TABAUTH * SYSCAT.TABLES droits des utilisateurs sur les tables
-----------------------
SELECT
current server as DB
,substr(A.GRANTOR,1 ,8) as GRANTOR,
--A.GRANTORTYPE,
substr(A.GRANTEE,1,25) as GRANTEE,
A.GRANTEETYPE,
substr(A.TABSCHEMA,1,10) AS TABSCHEMA,
substr(A.TABNAME,1,40) AS TABNAME,
T.TYPE,
T.OWNER,
T.STATUS,
T.CREATE_TIME,
T.ALTER_TIME,
T.INVALIDATE_TIME,
A.CONTROLAUTH,
A.ALTERAUTH,
A.DELETEAUTH,
A.INDEXAUTH,
A.INSERTAUTH,
A.REFAUTH,
A.SELECTAUTH,
A.UPDATEAUTH
FROM SYSCAT.TABAUTH A
INNER JOIN SYSCAT.TABLES T
ON (A.TABSCHEMA = T.TABSCHEMA and A.TABNAME = T.TABNAME)
WHERE 1=1
-- AND T.TYPE = 'V' -- View
--AND A.GRANTEE = 'CMWTVISU'
AND A.TABSCHEMA = 'DBA'
--AND A.TABNAME = 'F_FNC_AR1_ACT'
--AND A.TABNAME in ('TRO323_SECPRO','TRO324_ACTSECPRO','TRO325_ACTSECPRORIS','TRO326_GARACTSECPRO')
--and GRANTEE in ('TARGDB2P', 'TFSBDB2P', 'TSCADB2P', 'BOF', 'ERK', 'GUD')
ORDER BY
--A.GRANTEE, A.TABSCHEMA, A.TABNAME
A.TABNAME, A.TABSCHEMA, A.GRANTEE
FOR READ ONLY WITH UR;


-----------------------
-- #21_05 SYSCAT.SCHEMAAUTH : SCHEMA authorization / grant schema
-----------------------
select
 current server as DBNAME
,a.*
from SYSCAT.SCHEMAAUTH A
WHERE 1=1
and SCHEMANAME = 'AG00P'
--AND A.GRANTEE = 'SWEES1'
--and GRANTEE in ('TARGDB2P', 'TFSBDB2P', 'TSCADB2P', 'BOF', 'ERK', 'GUD')
--and INSERTINAUTH = 'Y'
order by a.SCHEMANAME, A.GRANTEE
FOR READ ONLY WITH UR;

/*
 DBNAME GRANTOR  GRANTORTYPE GRANTEE  GRANTEETYPE SCHEMANAME ALTERINAUTH CREATEINAUTH DROPINAUTH SELECTINAUTH INSERTINAUTH UPDATEINAUTH DELETEINAUTH EXECUTEINAUTH SCHEMAADMAUTH ACCESSCTRLAUTH DATAACCESSAUTH LOADAUTH SCHEMARCACAUTH
 ------ -------- ----------- -------- ----------- ---------- ----------- ------------ ---------- ------------ ------------ ------------ ------------ ------------- ------------- -------------- -------------- -------- --------------
 FOYERU SYSIBM   S           PUBLIC   G           DBA        N           Y            N          N            N            N            N            N             N             N              N              N        N
 FOYERU DB2FOY   U           YPL      U           DBA        N           N            N          Y            N            N            N            N             N             N              N              N        N

*/

-- tables des schemas applicatifs avec autorisation au niveau table 
select 
T.tabschema, T.tabname 
,H.GRANTEE
,H.SELECTAUTH 
,H.UPDATEAUTH
from syscat.tables T
inner join syscat.tabauth H on (T.tabschema = H.tabschema and T.tabname = H.tabname)
where T.tabschema in (
'DBA'
,'ABXPMS'
,'AD00P'
,'AG00P'
,'AN00P'
,'CE00C'
,'CG00P'
,'CL00P'
,'DM00P'
,'DU00P'
,'EC00P'
,'EP00C'
,'GN00P'
,'IF00P'
,'LAGXP'
,'LAUTP'
,'LAUTP'
,'LC00P'
,'LCLIP'
,'LDABP'
,'LDIVP'
,'LSINP'
,'PD00P'
,'PI00P'
,'PM00P'
,'PR00P'
,'RC00P'
,'RF00P'
,'RO00P'
,'SE00P'
,'SI00P'
,'TAPBDB2B'
,'TCOJP'
,'TCONP'
,'TREFP'
,'TTECP'
,'TTEXP'
,'TVEHP'
,'TX00P'
,'UB00P'
,'VE00P'
,'VSAM'
,'CLNP'
,'CLNP1'
,'DB2HIST'
,'EXPL'
,'EXPN'
,'SSLC'
)
and t.type = 'T'
and T.tabschema = 'DBA'
and H.SELECTAUTH <> 'G' -- droit donné directement 
order by T.tabschema, T.tabname
;

/*
 TABSCHEMA TABNAME            GRANTEE                 SELECTAUTH UPDATEAUTH
 --------- ------------------ ----------------------- ---------- ----------
 ABXPMS    ABXI_CICS_COMMAREA GRP_U_DB2_ADMIN         Y          Y
 ABXPMS    ABXI_CICS_COMMAREA GRP_U_DB2_ADVANCEDUSER  Y          Y
 ABXPMS    ABXI_CICS_COMMAREA GRP_U_DB2_TECHNICALUSER Y          Y
*/



-- schemas applicatifs avec autorisation au niveau table / nb grant par schema et grantee 
select 
 T.tabschema 
,H.GRANTEE
,H.SELECTAUTH 
,H.UPDATEAUTH
,count(*) nbtab
from syscat.tables T
inner join syscat.tabauth H on(T.tabschema = H.tabschema and T.tabname = H.tabname)
where T.tabschema in (
'DBA'
,'ABXPMS'
,'AD00P'
,'AG00P'
,'AN00P'
,'CE00C'
,'CG00P'
,'CL00P'
,'DM00P'
,'DU00P'
,'EC00P'
,'EP00C'
,'GN00P'
,'IF00P'
,'LAGXP'
,'LAUTP'
,'LAUTP'
,'LC00P'
,'LCLIP'
,'LDABP'
,'LDIVP'
,'LSINP'
,'PD00P'
,'PI00P'
,'PM00P'
,'PR00P'
,'RC00P'
,'RF00P'
,'RO00P'
,'SE00P'
,'SI00P'
,'TAPBDB2B'
,'TCOJP'
,'TCONP'
,'TREFP'
,'TTECP'
,'TTEXP'
,'TVEHP'
,'TX00P'
,'UB00P'
,'VE00P'
,'VSAM'
,'CLNP'
,'CLNP1'
,'DB2HIST'
,'EXPL'
,'EXPN'
,'SSLC'
)
and t.type = 'T'
and H.SELECTAUTH <> 'G' -- droit donné directement 
group by T.tabschema,H.GRANTEE,H.SELECTAUTH,H.UPDATEAUTH
order by T.tabschema,H.GRANTEE,H.SELECTAUTH,H.UPDATEAUTH
;


-- tables des tables des schemas applicatifs pour lesquelles il n'a pas d'autorisation au niveau table
select 
current server as DB
,T.tabschema, T.tabname 
from syscat.tables T
where T.tabschema in (
--'DBA'
 'ABXPMS'
,'AD00P'
,'AG00P'
,'AN00P'
,'CE00C'
,'CG00P'
,'CL00P'
,'DM00P'
,'DU00P'
,'EC00P'
,'EP00C'
,'GN00P'
,'IF00P'
,'LAGXP'
,'LAUTP'
,'LAUTP'
,'LC00P'
,'LCLIP'
,'LDABP'
,'LDIVP'
,'LSINP'
,'PD00P'
,'PI00P'
,'PM00P'
,'PR00P'
,'RC00P'
,'RF00P'
,'RO00P'
,'SE00P'
,'SI00P'
,'TAPBDB2B'
,'TCOJP'
,'TCONP'
,'TREFP'
,'TTECP'
,'TTEXP'
,'TVEHP'
,'TX00P'
,'UB00P'
,'VE00P'
,'VSAM'
,'CLNP'
,'CLNP1'
,'EXPL'
,'EXPN'
)
and not exists (select * from syscat.tabauth H where T.tabschema = H.tabschema and T.tabname = H.tabname and H.SELECTAUTH <> 'G')
and t.type = 'T'
order by T.tabschema, T.tabname
;

/*
 DB     TABSCHEMA TABNAME
 ------ --------- --------------------
 FOYERU GN00P     TGN001_CONTEXTE_HIST
 FOYERU GN00P     TGN002_ACTGEST_HIST
 FOYERU GN00P     TGN003_DETACTG_HIST
 FOYERU PD00P     TPD219_EVENLOG_HIST


 DB     TABSCHEMA TABNAME
 ------ --------- --------------------
 FOYERB GN00P     TGN001_CONTEXTE_HIST
 FOYERB GN00P     TGN002_ACTGEST_HIST
 FOYERB GN00P     TGN003_DETACTG_HIST
 FOYERB PD00P     TPD219_EVENLOG_HIST

 DB     TABSCHEMA TABNAME
 ------ --------- --------------------
 FOYERB GN00P     TGN001_CONTEXTE_HIST
 FOYERB GN00P     TGN002_ACTGEST_HIST
 FOYERB GN00P     TGN003_DETACTG_HIST
 FOYERB PD00P     TPD219_EVENLOG_HIST


 DB     TABSCHEMA TABNAME
 ------ --------- ----------------
 FOYERP CLNP      TAD001_HISADRFOY
 FOYERP CLNP      TAD003_ADRFOY
 FOYERP CLNP      TAD005_DESADR
 FOYERP CLNP      TAG001_INTERMED
 FOYERP CLNP      TAG002_AGENT
 FOYERP CLNP      TAG003_INSPECT
 FOYERP CLNP      TAG009_DEROGBAR
 FOYERP CLNP      TAG011_REMUNRTN
 FOYERP CLNP      TAG013_ADMINAGT
 FOYERP CLNP      TAG020_ADMNINSP
 FOYERP CLNP      TAG022_SIGNALTQ
 FOYERP CLNP      TAG025_TXCOMMIS
 FOYERP CLNP      TGN993_LOGTEMP
 FOYERP CLNP      TLAUT02_LAUEUTY
 FOYERP CLNP      TLAUT03_LAUEUPN
 FOYERP CLNP      TLC101_COMPER
 FOYERP CLNP      TLCLI01_PERSONNE
 FOYERP CLNP      TPD001_CONTRAT
 FOYERP CLNP      TPD002_EVEN
 FOYERP CLNP      TPD004_LIENRGRP
 FOYERP CLNP      TPD005_INTERMED
 FOYERP CLNP      TPD006_CRIRECH
 FOYERP CLNP      TPD008_LIENPERS
 FOYERP CLNP      TPD009_PRENEUR
 FOYERP CLNP      TPD010_PRODUIT
 FOYERP CLNP      TPD012_DONADMIN
 FOYERP CLNP      TPD013_OBJCON
 FOYERP CLNP      TPD014_COACONT
 FOYERP CLNP      TPD015_COARECUE
 FOYERP CLNP      TPD016_COACEDEE
 FOYERP CLNP      TPD017_RISQGEN
 FOYERP CLNP      TPD018_HISTRISQ
 FOYERP CLNP      TPD021_DCORRIS
 FOYERP CLNP      TPD023_DCORCON
 FOYERP CLNP      TPD025_DCLACON
 FOYERP CLNP      TPD027_DCLARIS
 FOYERP CLNP      TPD028_VCLARIS
 FOYERP CLNP      TPD029_DFRACON
 FOYERP CLNP      TPD031_DFRARIS
 FOYERP CLNP      TPD032_MOTETA
 FOYERP CLNP      TPD033_MOTRIS
 FOYERP CLNP      TPD034_MOTLIB
 FOYERP CLNP      TPD035_MOTGAR
 FOYERP CLNP      TPD036_HISGAR
 FOYERP CLNP      TPD037_GARANTIE
 FOYERP CLNP      TPD038_JOKER
 FOYERP CLNP      TPD039_DCLAGAR
 FOYERP CLNP      TPD042_DCORGAR
 FOYERP CLNP      TPD044_DFRAGAR
 FOYERP CLNP      TPD048_HISSGAR
 FOYERP CLNP      TPD049_OPTGAR
 FOYERP CLNP      TPD062_EDICON
 FOYERP CLNP      TPD066_RAPACT
 FOYERP CLNP      TPD083_REARIS
 FOYERP CLNP      TPD084_REARISPRO
 FOYERP CLNP      TPD085_REARISNPR
 FOYERP CLNP      TPD112_ANTECED
 FOYERP CLNP      TPD118_SPECIFVEH
 FOYERP CLNP      TPD119_TYPECOND
 FOYERP CLNP      TPD121_CONPRINC
 FOYERP CLNP      TPD125_VEHNIDEN
 FOYERP CLNP      TPD126_ANTIVOL
 FOYERP CLNP      TPD150_PJA
 FOYERP CLNP      TPD151_PJAPRO
 FOYERP CLNP      TPD152_PJAAGR
 FOYERP CLNP      TPD154_PJAADR
 FOYERP CLNP      TPD155_PJACIR
 FOYERP CLNP      TPD157_VALASSRIS
 FOYERP CLNP      TPD160_SITRIS
 FOYERP CLNP      TPD164_DEPAUTADR
 FOYERP CLNP      TPD165_RECSITRIS
 FOYERP CLNP      TPD166_RISACC
 FOYERP CLNP      TPD167_ASSACC
 FOYERP CLNP      TPD172_VALASSASS
 FOYERP CLNP      TPD181_RISIMM
 FOYERP CLNP      TPD182_BAT
 FOYERP CLNP      TPD183_USABAT
 FOYERP CLNP      TPD187_RISEXPBAT
 FOYERP CLNP      TPD189_ACTEXP
 FOYERP CLNP      TPD190_PRAEXP
 FOYERP CLNP      TPD191_RISVOY
 FOYERP CLNP      TPD192_ASSVOY
 FOYERP CLNP      TPD194_ASSSAN
 FOYERP CLNP      TPD197_GROSAN
 FOYERP CLNP      TPD212_HISELEGAR
 FOYERP CLNP      TPD214_INDCON
 FOYERP CLNP      TPD217_RISRCGEN
 FOYERP CLNP      TPD220_RISHABIT
 FOYERP CLNP      TPD222_RISCYBER
 FOYERP CLNP      TPD223_ACTCYBER
 FOYERP CLNP      TPR001_QUITTANC
 FOYERP CLNP      TPR002_MVT
 FOYERP CLNP      TPR008_IMPOTS
 FOYERP CLNP      TPR018_PRINET
 FOYERP CLNP      TRF000_SOCIETE
 FOYERP CLNP      TRF991_VALEURS
 FOYERP CLNP      TRF992_LIBELLE
 FOYERP CLNP      TRO001_PRODUIT
 FOYERP CLNP      TRO008_FAMPRO
 FOYERP CLNP      TRO016_CORPRO
 FOYERP CLNP      TRO024_TYPRIS
 FOYERP CLNP      TRO026_CORRIS
 FOYERP CLNP      TRO030_GARANTIE
 FOYERP CLNP      TRO031_GARFOR
 FOYERP CLNP      TRO041_HINDICE
 FOYERP CLNP      TRO042_LIMITE
 FOYERP CLNP      TRO044_CORGAR
 FOYERP CLNP      TRO045_FRAGAR
 FOYERP CLNP      TRO065_VARCOMBM
 FOYERP CLNP      TRO071_DOC
 FOYERP CLNP      TRO090_FLOTTE
 FOYERP CLNP      TRO110_ACT
 FOYERP CLNP      TRO312_ELESOUGAR
 FOYERP CLNP      TSE008_FONCAPPL
 FOYERP CLNP      TTVEH01_VEHICULE
 FOYERP CLNP      TTVEH02_DESCRIPT
 FOYERP CLNP      TTVEH03_DESCMAN
 FOYERP CLNP      TTVEH04_DESCSPEC
 FOYERP CLNP      TTVEH05_DESCCOMP
 FOYERP CLNP      TTVEH06_ANTIVOL


*/


-- ok
select 
T.tabschema, T.tabname, t.card
from syscat.tables T
where T.tabschema in ('DBA')
and not exists (select * from syscat.tabauth H where T.tabschema = H.tabschema and T.tabname = H.tabname and H.SELECTAUTH <> 'G')
and t.type = 'T'
order by T.tabschema, T.tabname;

-- OK
select 
T.tabschema, T.tabname
from syscat.tables T
where T.tabschema in ('DBA')
and t.type = 'T'
except (select H.tabschema, H.tabname from syscat.tabauth H where H.SELECTAUTH <> 'G')
order by tabschema, tabname;


select 
T.tabschema, T.tabname 
,H.GRANTEE
from syscat.tables T
left outer join syscat.tabauth H on (T.tabschema = H.tabschema and T.tabname = H.tabname) 
where T.tabschema = 'DBA'
and H.SELECTAUTH <> 'G' -- droit donné directement 
order by T.tabschema, T.tabname
;

/*
Controle des règles
- chaque table doit grantée  
  SELECT TO GROUP GRP_x_DB2_USER
  DELETE,INSERT,UPDATE,SELECT TO GROUP GRP_x_DB2_ADMIN
  DELETE,INSERT,UPDATE,SELECT TO GROUP GRP_x_DB2_ADVANCEDUSER
  DELETE,INSERT,UPDATE,SELECT TO GROUP GRP_x_DB2_TECHNICALUSER
- aucune table ne doit être grantée à un groupe autre que celui de son environnement.  

*/

CREATE OR REPLACE VARIABLE EXPL.ENV char(1); -- FOYERU => U
SET EXPL.ENV = substr(current server,6,1);
values EXPL.ENV; 

CREATE OR REPLACE VARIABLE EXPL.GRP_USER char(25); -- GRP_x_DB2_USER
SET EXPL.GRP_USER = 'GRP_' || EXPL.ENV || '_DB2_USER'; 
values EXPL.GRP_USER; 

CREATE OR REPLACE VARIABLE EXPL.GRP_ADM char(25); -- GRP_x_DB2_ADMIN
SET EXPL.GRP_ADM = 'GRP_' || EXPL.ENV || '_DB2_ADMIN'; 
values EXPL.GRP_ADM; 

CREATE OR REPLACE VARIABLE EXPL.GRP_ADVANCED char(25); -- GRP_x_DB2_ADVANCEDUSER
SET EXPL.GRP_ADVANCED = 'GRP_' || EXPL.ENV || '_DB2_ADVANCEDUSER'; 
values EXPL.GRP_ADVANCED; 

CREATE OR REPLACE VARIABLE EXPL.GRP_TECHNICAL char(25); -- GRP_x_DB2_TECHNICALUSER
SET EXPL.GRP_TECHNICAL = 'GRP_' || EXPL.ENV || '_DB2_TECHNICALUSER'; 
values EXPL.GRP_TECHNICAL; 


-- aucune table ne doit être grantée à un groupe autre que celui de son environnement.  / select
select 
current server as DB
,T.tabschema, T.tabname 
,H.GRANTEE
,H.* -- SELECTAUTH UPDATEAUTH
from syscat.tables T
left outer join syscat.tabauth H on (T.tabschema = H.tabschema and T.tabname = H.tabname) 
where 1=1
and GRANTEETYPE = 'G'
and T.tabschema in ('ABXPMS' ,'AD00P' ,'AG00P' ,'AN00P' ,'CE00C' ,'CG00P' ,'CL00P' ,'CLNP' ,'CLNP1' ,'DB2HIST' ,'DM00P' ,'DU00P' ,'EC00P' ,'EP00C' ,'EXPL' ,'EXPN' ,'GN00P' ,'IF00P' ,'LAGXP' ,'LAUTP' ,'LAUTP' ,'LC00P' ,'LCLIP' ,'LDABP' ,'LDIVP' ,'LSINP' ,'PD00P' ,'PI00P' ,'PM00P' ,'PR00P' ,'RC00P' ,'RF00P' ,'RO00P' ,'SE00P' ,'SI00P' ,'SSLC' ,'TAPBDB2B' ,'TCOJP' ,'TCONP' ,'TREFP' ,'TTECP' ,'TTEXP' ,'TVEHP' ,'TX00P' ,'UB00P' ,'VE00P' ,'VSAM')
and H.GRANTEE not in (EXPL.GRP_USER, EXPL.GRP_ADM, EXPL.GRP_ADVANCED, EXPL.GRP_TECHNICAL)
;

/*

FOYERU => rien

 DB     TABSCHEMA TABNAME                   GRANTEE                 GRANTOR  GRANTORTYPE GRANTEE                 GRANTEETYPE TABSCHEMA TABNAME                   CONTROLAUTH ALTERAUTH DELETEAUTH INDEXAUTH INSERTAUTH REFAUTH SELECTAUTH UPDATEAUTH
 ------ --------- ------------------------- ----------------------- -------- ----------- ----------------------- ----------- --------- ------------------------- ----------- --------- ---------- --------- ---------- ------- ---------- ----------
 FOYERB SI00P     TSI601_PARTNERPRESTAHISTO GRP_R_DB2_USER          DB2FOY   U           GRP_R_DB2_USER          G           SI00P     TSI601_PARTNERPRESTAHISTO N           N         N          N         N          N       Y          N
 FOYERB SI00P     TSI601_PARTNERPRESTAHISTO GRP_R_DB2_ADMIN         DB2FOY   U           GRP_R_DB2_ADMIN         G           SI00P     TSI601_PARTNERPRESTAHISTO N           N         Y          N         Y          N       Y          Y
 FOYERB SI00P     TSI601_PARTNERPRESTAHISTO GRP_R_DB2_TECHNICALUSER DB2FOY   U           GRP_R_DB2_TECHNICALUSER G           SI00P     TSI601_PARTNERPRESTAHISTO N           N         Y          N         Y          N       Y          Y
 FOYERB SI00P     TSI601_PARTNERPRESTAHISTO GRP_R_DB2_ADVANCEDUSER  DB2FOY   U           GRP_R_DB2_ADVANCEDUSER  G           SI00P     TSI601_PARTNERPRESTAHISTO N           N         Y          N         Y          N       Y          Y

 DB     TABSCHEMA TABNAME                   GRANTEE                 GRANTOR  GRANTORTYPE GRANTEE                 GRANTEETYPE TABSCHEMA TABNAME                   CONTROLAUTH ALTERAUTH DELETEAUTH INDEXAUTH INSERTAUTH REFAUTH SELECTAUTH UPDATEAUTH
 ------ --------- ------------------------- ----------------------- -------- ----------- ----------------------- ----------- --------- ------------------------- ----------- --------- ---------- --------- ---------- ------- ---------- ----------
 FOYERP SI00P     TSI601_PARTNERPRESTAHISTO GRP_R_DB2_USER          DB2FOY   U           GRP_R_DB2_USER          G           SI00P     TSI601_PARTNERPRESTAHISTO N           N         N          N         N          N       Y          N
 FOYERP SI00P     TSI601_PARTNERPRESTAHISTO GRP_R_DB2_ADMIN         DB2FOY   U           GRP_R_DB2_ADMIN         G           SI00P     TSI601_PARTNERPRESTAHISTO N           N         Y          N         Y          N       Y          Y
 FOYERP SI00P     TSI601_PARTNERPRESTAHISTO GRP_R_DB2_TECHNICALUSER DB2FOY   U           GRP_R_DB2_TECHNICALUSER G           SI00P     TSI601_PARTNERPRESTAHISTO N           N         Y          N         Y          N       Y          Y
 FOYERP SI00P     TSI601_PARTNERPRESTAHISTO GRP_R_DB2_ADVANCEDUSER  DB2FOY   U           GRP_R_DB2_ADVANCEDUSER  G           SI00P     TSI601_PARTNERPRESTAHISTO N           N         Y          N         Y          N       Y          Y

 DB     TABSCHEMA TABNAME       GRANTEE          GRANTOR  GRANTORTYPE GRANTEE          GRANTEETYPE TABSCHEMA TABNAME       CONTROLAUTH ALTERAUTH DELETEAUTH INDEXAUTH INSERTAUTH REFAUTH SELECTAUTH UPDATEAUTH
 ------ --------- ------------- ---------------- -------- ----------- ---------------- ----------- --------- ------------- ----------- --------- ---------- --------- ---------- ------- ---------- ----------
 FOYERR PD00P     TPD534_REFCNT GRP_R_DB2_AIDMIN DB2FOY   U           GRP_R_DB2_AIDMIN G           PD00P     TPD534_REFCNT N           N         Y          N         Y          N       Y          Y

 REVOKE ALL ON PD00P.TPD534_REFCNT FROM GROUP GRP_R_DB2_AIDMIN;

*/

-- aucune table ne doit être grantée à un groupe autre que celui de son environnement.  / revoke
select 
'REVOKE ALL ON ' || trim(T.tabschema) || '.' || trim(T.tabname) || ' FROM GROUP ' || trim(H.GRANTEE) || ';' as CMD 
from syscat.tables T
left outer join syscat.tabauth H on (T.tabschema = H.tabschema and T.tabname = H.tabname) 
where 1=1
and GRANTEETYPE = 'G'
and T.tabschema in ('ABXPMS' ,'AD00P' ,'AG00P' ,'AN00P' ,'CE00C' ,'CG00P' ,'CL00P' ,'CLNP' ,'CLNP1' ,'DB2HIST' ,'DM00P' ,'DU00P' ,'EC00P' ,'EP00C' ,'EXPL' ,'EXPN' ,'GN00P' ,'IF00P' ,'LAGXP' ,'LAUTP' ,'LAUTP' ,'LC00P' ,'LCLIP' ,'LDABP' ,'LDIVP' ,'LSINP' ,'PD00P' ,'PI00P' ,'PM00P' ,'PR00P' ,'RC00P' ,'RF00P' ,'RO00P' ,'SE00P' ,'SI00P' ,'SSLC' ,'TAPBDB2B' ,'TCOJP' ,'TCONP' ,'TREFP' ,'TTECP' ,'TTEXP' ,'TVEHP' ,'TX00P' ,'UB00P' ,'VE00P' ,'VSAM')
and H.GRANTEE not in (EXPL.GRP_USER, EXPL.GRP_ADM, EXPL.GRP_ADVANCED, EXPL.GRP_TECHNICAL)
;




drop variable EXPL.ENV;
drop variable EXPL.GRP_USER;
drop variable EXPL.GRP_ADM;
drop variable EXPL.GRP_ADVANCED;
drop variable EXPL.GRP_TECHNICAL;

-- remettre droits ROLE_U_DB2_TPM_CONS_TOT au niveau schéma.
select
'REVOKE SELECT, UPDATE, DELETE ON ' 
--'REVOKE ALL ON ' 
|| trim(T.tabschema) || '.' || trim(T.tabname) || ' FROM ROLE ' || trim(H.GRANTEE) || ';' as CMD 
from syscat.tables T
left outer join syscat.tabauth H on (T.tabschema = H.tabschema and T.tabname = H.tabname) 
where 1=1
--and GRANTEETYPE = 'G'
--and T.tabschema in ('ABXPMS' ,'AD00P' ,'AG00P' ,'AN00P' ,'CE00C' ,'CG00P' ,'CL00P' ,'CLNP' ,'CLNP1' ,'DB2HIST' ,'DM00P' ,'DU00P' ,'EC00P' ,'EP00C' ,'EXPL' ,'EXPN' ,'GN00P' ,'IF00P' ,'LAGXP' ,'LAUTP' ,'LAUTP' ,'LC00P' ,'LCLIP' ,'LDABP' ,'LDIVP' ,'LSINP' ,'PD00P' ,'PI00P' ,'PM00P' ,'PR00P' ,'RC00P' ,'RF00P' ,'RO00P' ,'SE00P' ,'SI00P' ,'SSLC' ,'TAPBDB2B' ,'TCOJP' ,'TCONP' ,'TREFP' ,'TTECP' ,'TTEXP' ,'TVEHP' ,'TX00P' ,'UB00P' ,'VE00P' ,'VSAM')
and H.GRANTEE = 'ROLE_U_DB2_TPM_CONS_TOT'
;


REVOKE DATAACCESS ON SCHEMA PM00P FROM ROLE ROLE_U_DB2_TPM_CONS_TOT ;

GRANT DATAACCESS ON SCHEMA PM00P TO ROLE ROLE_U_DB2_TPM_CONS_TOT;








