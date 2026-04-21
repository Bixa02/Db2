
-- Table CEDW.T_EDW_SEC_SRC_SYS
-- For each user to be filtered, the table contains one row per “source system” allowed for the user. 
-- The filter is not generated if the user does not appear in the table.
select * from 
CEDW.T_EDW_SEC_SRC_SYS
where 1=1
and CNX_USR_COD in ('EDWUY1', 'EDWAPU')
order by CNX_USR_COD, SRC_SYS_COD
with ur;

-- Table CEDW.T_EDW_SEC_CTL_ARE
-- For each user to be filtered, the table contains one row per “control area” allowed for the user. 
-- The filter is not generated if the user does not appear in the table.
select * from
CEDW.T_EDW_SEC_CTL_ARE
where 1=1
and CNX_USR_COD in ('EDWUY1', 'EDWAPU')
order by CNX_USR_COD, CTL_ARE_COD 
with ur;

-- Table CEDW.T_EDW_SEC_COL
-- For each view to be filtered, the table contains one or two rows, to specify filtering on “control areas” and/or “source systems”. 
-- Views not listed in this table are not filtered.
select * from
CEDW.T_EDW_SEC_COL
where 1=1
order by VIEWNAME, COL_TYPE, SEC_COL
with ur;

-- Table CEDW.T_EDW_SEC_USR
-- For each view for which the creation of local views should be restricted to a set of users, the table contains one row per user for which the local view is generated. 
-- Views not listed in this table are generated for all users in role EDW_LINFA owning a schema.
select * from
CEDW.T_EDW_SEC_USR
order by VIEWNAME, CNX_USR_COD
with ur;


------------------------------
with SEC_CODS as( select CNX_USR_COD, 'SRC_SYS' COD_TYPE,
    listagg( cast( '    '''||SRC_SYS_COD||'''' as varchar( 32000)), ','||x'0A')
      within group( order by SRC_SYS_COD asc) CODS
  from CEDW.T_EDW_SEC_SRC_SYS
  group by CNX_USR_COD
union all select CNX_USR_COD, 'CTL_ARE' COD_TYPE,
    listagg( cast( '    '''||CTL_ARE_COD||'''' as varchar( 32000)), ','||x'0A')
      within group( order by CTL_ARE_COD asc) CODS
  from CEDW.T_EDW_SEC_CTL_ARE
  group by CNX_USR_COD),

FILTERS as( select L.VIEWNAME, D.CNX_USR_COD, 'where '||
  listagg( cast( L.SEC_COL||' in('||x'0A'||D.CODS||')' as varchar( 32000)),
    x'0A'||'  and ')
    within group( order by L.COL_TYPE desc) CLAUSE
from CEDW.T_EDW_SEC_COL L
inner join SEC_CODS D
 on L.COL_TYPE=D.COD_TYPE
group by L.VIEWNAME, D.CNX_USR_COD),

COLUMNS as( select W.VIEWSCHEMA, W.VIEWNAME, W.COLNAMES from(
    select TABSCHEMA VIEWSCHEMA, TABNAME VIEWNAME,
      listagg( cast( '  '||COLNAME as varchar( 32000)), ','||x'0A')
        within group( order by COLNO asc) COLNAMES
    from SYSCAT.COLUMNS
    -- where TABSCHEMA='CEDWVIEW'
    where TABSCHEMA='CEDWREAD'
       group by TABSCHEMA, TABNAME) W
  inner join SYSCAT.VIEWS V
   on W.VIEWSCHEMA=V.VIEWSCHEMA
    and W.VIEWNAME=V.VIEWNAME)

select
  case when T.TABNAME is not NULL then
    'drop '||case T.TYPE when 'A' then 'alias \"' when 'V' then 'view \"' end||
      T.TABSCHEMA||'\".\"'||T.TABNAME||'\";'||x'0A'||x'0A'
  else '' end||
  case when X.VIEWNAME is NULL then
    'create view \"'||R.GRANTEE||'\".\"'||C.VIEWNAME||'\" as select'||x'0A'||
    C.COLNAMES||x'0A'||
    'from CEDWVIEW.'||C.VIEWNAME||x'0A'||
    case when F.CNX_USR_COD is NOT NULL then
      F.CLAUSE||x'0A'
    else '' end||';'||x'0A'
  else
    case when U.CNX_USR_COD is NOT NULL then
      'create view '||rtrim( U.CNX_USR_COD)||'.'||rtrim( U.VIEWNAME)||
        ' as select'||x'0A'||
      C.COLNAMES||x'0A'||
      'from CEDWVIEW.'||rtrim( U.VIEWNAME)||x'0A'||
      case when F.CNX_USR_COD is NOT NULL then
        F.CLAUSE||x'0A'
      else '' end||';'||x'0A'
    else '' end
  end||'commit; '||x'0A'
from( select distinct GRANTEE
  from SYSCAT.ROLEAUTH
  where GRANTEETYPE='U'
    and ROLENAME='EDW_LINFA') R
inner join SYSCAT.SCHEMATA S
 on R.GRANTEE=S.SCHEMANAME
cross join COLUMNS C
left outer join( select distinct VIEWNAME
  from CEDW.T_EDW_SEC_USR) X
 on C.VIEWNAME=X.VIEWNAME
left outer join CEDW.T_EDW_SEC_USR U
 on R.GRANTEE=U.CNX_USR_COD
  and C.VIEWNAME=U.VIEWNAME
left outer join FILTERS F
 on R.GRANTEE=F.CNX_USR_COD
  and C.VIEWNAME=F.VIEWNAME
left outer join( select TABSCHEMA, TABNAME, TYPE
  from SYSCAT.TABLES
  where TYPE in( 'A', 'V')) T
 on R.GRANTEE=T.TABSCHEMA
  and C.VIEWNAME=T.TABNAME
-- ${WHERECLAUSE}

for read only with ur;

-----------

with SEC_CODS as( select CNX_USR_COD, 'SRC_SYS' COD_TYPE,
    listagg( cast( '    '''||SRC_SYS_COD||'''' as varchar( 32000)), ','||x'0A')
      within group( order by SRC_SYS_COD asc) CODS
  from CEDW.T_EDW_SEC_SRC_SYS
  group by CNX_USR_COD
union all select CNX_USR_COD, 'CTL_ARE' COD_TYPE,
    listagg( cast( '    '''||CTL_ARE_COD||'''' as varchar( 32000)), ','||x'0A')
      within group( order by CTL_ARE_COD asc) CODS
  from CEDW.T_EDW_SEC_CTL_ARE
  group by CNX_USR_COD)
  select * from SEC_CODS for read only with ur;
-- ok

with SEC_CODS as( select CNX_USR_COD, 'SRC_SYS' COD_TYPE,
    listagg( cast( '    '''||SRC_SYS_COD||'''' as varchar( 32000)), ','||x'0A')
      within group( order by SRC_SYS_COD asc) CODS
  from CEDW.T_EDW_SEC_SRC_SYS
  group by CNX_USR_COD
union all select CNX_USR_COD, 'CTL_ARE' COD_TYPE,
    listagg( cast( '    '''||CTL_ARE_COD||'''' as varchar( 32000)), ','||x'0A')
      within group( order by CTL_ARE_COD asc) CODS
  from CEDW.T_EDW_SEC_CTL_ARE
  group by CNX_USR_COD)
,FILTERS as( select L.VIEWNAME, D.CNX_USR_COD, 'where '||
  listagg( cast( L.SEC_COL||' in('||x'0A'||D.CODS||')' as varchar( 32000)),
    x'0A'||'  and ')
    within group( order by L.COL_TYPE desc) CLAUSE
from CEDW.T_EDW_SEC_COL L
inner join SEC_CODS D
 on L.COL_TYPE=D.COD_TYPE
group by L.VIEWNAME, D.CNX_USR_COD)
select * from FILTERS for read only with ur;
-- ok



with COLUMNS as( select W.VIEWSCHEMA, W.VIEWNAME, W.COLNAMES from(
    select TABSCHEMA VIEWSCHEMA, TABNAME VIEWNAME,
      listagg( cast( '  '||COLNAME as varchar( 32000)), ','||x'0A')
        within group( order by COLNO asc) COLNAMES
    from SYSCAT.COLUMNS
    where TABSCHEMA='CEDWVIEW'
    group by TABSCHEMA, TABNAME) W
  inner join SYSCAT.VIEWS V
   on W.VIEWSCHEMA=V.VIEWSCHEMA
    and W.VIEWNAME=V.VIEWNAME)
select * from COLUMNS for read only with ur;
-- vide 

-- vues dans CEDWVIEW
select * from 
SYSCAT.VIEWS 
where 1=1
--and VIEWSCHEMA = 'CEDWVIEW'
and VIEWSCHEMA = 'CEDWREAD'
for read only with ur;
-- dev No, Simu No, prod Yes

select
a.SCHEMANAME,
a.OWNER,
a.OWNERTYPE,
a.DEFINER ,
a.DEFINERTYPE,
a.CREATE_TIME,
a.REMARKS
from SYSCAT.SCHEMATA A
WHERE 1=1 
and SCHEMANAME = 'CEDWVIEW'
order by a.SCHEMANAME
FOR FETCH ONLY WITH UR;
-- dev No, Simu No, prod Yes


-- users de EDW_LINFA ? =>OK
SELECT substr(GRANTEE,1,10) as GRANTEE,  substr(GRANTOR,1,10) as GRANTOR, 
substr(ROLENAME,1,10) as ROLENAME 
FROM SYSCAT.ROLEAUTH
WHERE 1=1
and ROLENAME = 'EDW_LINFA'
ORDER BY GRANTEE, ROLENAME 
FOR FETCH ONLY WITH UR;












