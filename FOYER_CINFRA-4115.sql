
-- test
with
T316 (CPRODUIT, CTYPREGLE, VIDGRPCONTRAT, VIDGRPCONTRAT_INT)  as (
select CPRODUIT, CTYPREGLE, VIDGRPCONTRAT, int(VIDGRPCONTRAT) 
from EXPL.TRO316_REGDEC
where regexp_like(VIDGRPCONTRAT, '^[0-9]{1,}[ ]*$')  -- un chiffre a gauche et blancs a droite
)
select VIDGRPCONTRAT_INT from T316
with UR;


set current schema EXPL;
-- new query
with
T316 -- exclude non numeric VIDGRPCONTRAT values to allow join with num (CINFRA-4115 Optimisation de requête du terme avancé) 
(CPRODUIT, CTYPREGLE, VIDGRPCONTRAT, VIDGRPCONTRAT_INT)  as (
select CPRODUIT, CTYPREGLE, VIDGRPCONTRAT, int(VIDGRPCONTRAT) 
from TRO316_REGDEC
where regexp_like(VIDGRPCONTRAT, '^[0-9]{1,}[ ]*$')  -- un chiffre a gauche et blancs a droite
) 
,T1 ( SDCONTRAT, FDPROTER, FD0EFFET, VPOLICE, CNATCONT,CTYPCON,FDANNULCON,FDEXPIR,VECHANNJOUR, VECHANNMOIS, YSANSEMIQUIT,CFRACT,
                             CMODREC,CGESTCTX, CENTITERES,sdcreatadmin,SDCREATEVEN,CETATCONT,FDEFFET )
                               as (select x1.SDCONTRAT,x1.FDPROTER,x1.FD0EFFET,x1.VPOLICE,x1.CNATCONT,x1.CTYPCON,x1.FDANNULCON,x1.FDEXPIR,x2.VECHANNJOUR,
                               x2.VECHANNMOIS,x2.YSANSEMIQUIT,x2.CFRACT,x2.CMODREC,x2.CGESTCTX,x2.CENTITERES,x2.sdcreatadmin,x3.SDCREATEVEN,x3.CETATCONT,x3.FDEFFET
                               from TPD001_CONTRAT x1,TPD012_DONADMIN x2,TPD002_EVEN x3
                               WHERE  x1.CSOCIETE = 'LNV'
                               AND x1.VPOLICE < 80000000
                               and x1.sdcontrat = x2.sdcontrat
                               and x1.sdcontrat = x3.sdcontrat
                               and x2.sdcontrat = x3.sdcontrat
                               and x2.YSANSEMIQUIT = 'N'
                               and x2.SDCREATADMIN = (SELECT MAX(T12.SDCREATADMIN)
                                                      FROM TPD012_DONADMIN T12
                                                      WHERE T12.SDCONTRAT = x1.SDCONTRAT)
                               AND x3.CETATCONT IN ('V', 'I')
                               AND x3.SDCREATEVEN = (SELECT MAX(T2A.SDCREATEVEN)
                                                     FROM TPD002_EVEN T2A
                                                     WHERE T2A.SDCONTRAT = x1.SDCONTRAT
                                                     AND T2A.CETATCONT NOT IN ('D', 'P')
                                                     AND (T2A.CETATCONT <> 'F' OR T2A.COPERATACTGEST = 'SANEF')
                                                     AND T2A.CTRANSACTGEST <> 'EDIT')
                               order by sdcontrat )
                              select T1.SDCONTRAT, T1.SDCREATEVEN, T1.CETATCONT, T1.FDPROTER, T1.FD0EFFET, T1.VPOLICE, T1.VECHANNJOUR, T1.VECHANNMOIS, T1.YSANSEMIQUIT, T1.CFRACT,
                                     T1.CMODREC, T1.CGESTCTX, T1.CENTITERES, T1.CNATCONT, T1.CTYPCON, T1.FDANNULCON, T1.FDEXPIR, T1.FDEFFET
                             from  t1
                             WHERE
                            (
                              (exists (select 't'
                                       from tpd006_crirech t6, TPD004_LIENRGRP t4, t316
                                       where t6.sdcontrat = T1.sdcontrat
                                         and t6.SDCONTRAT = t4.SDCONTRAT
                                         and t316.CTYPREGLE='PD07'
                                         and t6.CPRODUIT=t316.CPRODUIT
                                         and t4.VIDGRPCONTRAT=t316.VIDGRPCONTRAT
                                         and t4.SDCREATLIENGRP = (select max(t4b.SDCREATLIENGRP)
                                                                  from TPD004_LIENRGRP t4b
                                                                  where t4.SDCONTRAT=t4b.SDCONTRAT)
                                                                  and t6.SDCREATRECH = T1.sdcreateven)
                                         AND exists (select 'Y' from TPD018_HISTRISQ T18 
                                                     where T18.sdcontrat = T1.sdcontrat 
                                                       and T18.cetatrisq = 'V' 
                                                       and T18.SDCREATHISTRISQ = (select max(T18A.SDCREATHISTRISQ)
                                                                                  from tpd018_histrisq T18A
                                                                                  where T18A.sdcontrat = T18.sdcontrat
                                                                                    and T18A.mnumidrisq = t18.mnumidrisq
                                                                                    and T18A.sdcreathistrisq <= T1.SDCREATEVEN))
                                and not exists (select 'c'
                                                from TPD023_DCORCON t42
                                                where t42.sdcontrat = t1.sdcontrat
                                                  and t42.ccor = 'AG3'
                                                  and t42.SDCREATCORCON = (select max(T42A.SDCREATCORCON)
                                                                           from TPD023_DCORCON T42A
                                                                           where T42A.sdcontrat = T42.sdcontrat
                                                                             and T42A.ccor = T42.ccor))
                              )
                              or
                              (exists (select 't'
                                       from tpd006_crirech t6, TPD001_CONTRAT t1b, t316
                                       where t6.sdcontrat = T1.sdcontrat
                                         and t6.SDCONTRAT = t1b.SDCONTRAT
                                         and t316.CTYPREGLE='PD07'
                                         and t6.CPRODUIT=t316.CPRODUIT
                                         and t1b.vpolice = t316.VIDGRPCONTRAT_INT
                                         and t1b.cstatred=' '
                                         and t6.SDCREATRECH = T1.sdcreateven)
                               AND exists (select 'Y' from TPD018_HISTRISQ T18
                                           where T18.sdcontrat = T1.sdcontrat
                                           and T18.cetatrisq = 'V'
                                           and T18.SDCREATHISTRISQ = (select max(T18A.SDCREATHISTRISQ)
                                                                      from tpd018_histrisq T18A 
                                                                      where T18A.sdcontrat = T18.sdcontrat
                                                                        and T18A.mnumidrisq = t18.mnumidrisq
                                                                        and T18A.sdcreathistrisq <= T1.SDCREATEVEN))
                               and not exists (select 'c'
                                               from TPD021_DCORRIS t21
                                               where t21.sdcontrat = t1.sdcontrat
                                                 and t21.ccor = 'AG2'
                                                 and t21.SDCREATCORRIS = (select max(T21A.sdcreatcorris)
                                                                         from TPD021_DCORRIS T21A
                                                                         where T21A.sdcontrat = T21.sdcontrat
                                                                           and T21A.mnumidrisq = T21.mnumidrisq
                                                                           and T21A.ccor = T21.ccor))
                              )
                              or
                              (not exists (select 't' from TPD006_CRIRECH t6, t316
                                       where t6.sdcontrat = T1.sdcontrat
                                         and t6.CPRODUIT in ('M07', 'M16', 'M20')
                                         and t6.SDCREATRECH = (select max(t6a.SDCREATRECH) from TPD006_CRIRECH t6a where t6a.SDCONTRAT=t6.SDCONTRAT)
                                         and t316.CTYPREGLE in ('PD09', 'PD10', 'PD11', 'PD12', 'PD13', 'PD14')
                                         and t316.VIDGRPCONTRAT_INT = t1.vpolice)
                               AND exists (select 'Y' from TPD006_CRIRECH t6, TPD018_HISTRISQ T18
                                           where t6.sdcontrat = T1.sdcontrat
                                           and t6.CPRODUIT in ('M07', 'M16', 'M20')
                                           and t6.SDCREATRECH = (select max(t6a.SDCREATRECH) from TPD006_CRIRECH t6a where t6a.SDCONTRAT=t6.SDCONTRAT)
                                           and T18.sdcontrat = T1.sdcontrat
                                           and T18.ctypris = 'VLUXE'
                                           and T18.cetatrisq = 'V'
                                           and T18.SDCREATHISTRISQ = (select max(T18A.SDCREATHISTRISQ)
                                                                      from tpd018_histrisq T18A 
                                                                      where T18A.sdcontrat = T18.sdcontrat
                                                                        and T18A.mnumidrisq = t18.mnumidrisq
                                                                        and T18A.sdcreathistrisq <= T1.SDCREATEVEN))
                               and not exists (select 'c'
                                               from TPD021_DCORRIS t21
                                               where t21.sdcontrat = t1.sdcontrat
                                                 and t21.ccor = 'AG5'
                                                 and t21.SDCREATCORRIS = (select max(T21A.sdcreatcorris)
                                                                         from TPD021_DCORRIS T21A
                                                                         where T21A.sdcontrat = T21.sdcontrat
                                                                           and T21A.mnumidrisq = T21.mnumidrisq
                                                                           and T21A.ccor = T21.ccor))
                              )
                           )
                              ORDER BY SDCONTRAT ASC WITH UR;


-- original query
with T1 ( SDCONTRAT, FDPROTER, FD0EFFET, VPOLICE, CNATCONT,CTYPCON,FDANNULCON,FDEXPIR,VECHANNJOUR, VECHANNMOIS, YSANSEMIQUIT,CFRACT,
                             CMODREC,CGESTCTX, CENTITERES,sdcreatadmin,SDCREATEVEN,CETATCONT,FDEFFET )
                               as (select x1.SDCONTRAT,x1.FDPROTER,x1.FD0EFFET,x1.VPOLICE,x1.CNATCONT,x1.CTYPCON,x1.FDANNULCON,x1.FDEXPIR,x2.VECHANNJOUR,
                               x2.VECHANNMOIS,x2.YSANSEMIQUIT,x2.CFRACT,x2.CMODREC,x2.CGESTCTX,x2.CENTITERES,x2.sdcreatadmin,x3.SDCREATEVEN,x3.CETATCONT,x3.FDEFFET
                               from TPD001_CONTRAT x1,TPD012_DONADMIN x2,TPD002_EVEN x3
                               WHERE  x1.CSOCIETE = 'LNV'
                               AND x1.VPOLICE < 80000000
                               and x1.sdcontrat = x2.sdcontrat
                               and x1.sdcontrat = x3.sdcontrat
                               and x2.sdcontrat = x3.sdcontrat
                               and x2.YSANSEMIQUIT = 'N'
                               and x2.SDCREATADMIN = (SELECT MAX(T12.SDCREATADMIN)
                                                      FROM TPD012_DONADMIN T12
                                                      WHERE T12.SDCONTRAT = x1.SDCONTRAT)
                               AND x3.CETATCONT IN ('V', 'I')
                               AND x3.SDCREATEVEN = (SELECT MAX(T2A.SDCREATEVEN)
                                                     FROM TPD002_EVEN T2A
                                                     WHERE T2A.SDCONTRAT = x1.SDCONTRAT
                                                     AND T2A.CETATCONT NOT IN ('D', 'P')
                                                     AND (T2A.CETATCONT <> 'F' OR T2A.COPERATACTGEST = 'SANEF')
                                                     AND T2A.CTRANSACTGEST <> 'EDIT')
                               order by sdcontrat )
                              select T1.SDCONTRAT, T1.SDCREATEVEN, T1.CETATCONT, T1.FDPROTER, T1.FD0EFFET, T1.VPOLICE, T1.VECHANNJOUR, T1.VECHANNMOIS, T1.YSANSEMIQUIT, T1.CFRACT,
                                     T1.CMODREC, T1.CGESTCTX, T1.CENTITERES, T1.CNATCONT, T1.CTYPCON, T1.FDANNULCON, T1.FDEXPIR, T1.FDEFFET
                             from  t1
                             WHERE
                            (
                              (exists (select 't'
                                       from tpd006_crirech t6, TPD004_LIENRGRP t4, TRO316_REGDEC t316
                                       where t6.sdcontrat = T1.sdcontrat
                                         and t6.SDCONTRAT = t4.SDCONTRAT
                                         and t316.CTYPREGLE='PD07'
                                         and t6.CPRODUIT=t316.CPRODUIT
                                         and t4.VIDGRPCONTRAT=t316.VIDGRPCONTRAT
                                         and t4.SDCREATLIENGRP = (select max(t4b.SDCREATLIENGRP)
                                                                  from TPD004_LIENRGRP t4b
                                                                  where t4.SDCONTRAT=t4b.SDCONTRAT)
                                                                  and t6.SDCREATRECH = T1.sdcreateven)
                                         AND exists (select 'Y' from TPD018_HISTRISQ T18 
                                                     where T18.sdcontrat = T1.sdcontrat 
                                                       and T18.cetatrisq = 'V' 
                                                       and T18.SDCREATHISTRISQ = (select max(T18A.SDCREATHISTRISQ)
                                                                                  from tpd018_histrisq T18A
                                                                                  where T18A.sdcontrat = T18.sdcontrat
                                                                                    and T18A.mnumidrisq = t18.mnumidrisq
                                                                                    and T18A.sdcreathistrisq <= T1.SDCREATEVEN))
                                and not exists (select 'c'
                                                from TPD023_DCORCON t42
                                                where t42.sdcontrat = t1.sdcontrat
                                                  and t42.ccor = 'AG3'
                                                  and t42.SDCREATCORCON = (select max(T42A.SDCREATCORCON)
                                                                           from TPD023_DCORCON T42A
                                                                           where T42A.sdcontrat = T42.sdcontrat
                                                                             and T42A.ccor = T42.ccor))
                              )
                              or
                              (exists (select 't'
                                       from tpd006_crirech t6, TPD001_CONTRAT t1b, TRO316_REGDEC t316
                                       where t6.sdcontrat = T1.sdcontrat
                                         and t6.SDCONTRAT = t1b.SDCONTRAT
                                         and t316.CTYPREGLE='PD07'
                                         and t6.CPRODUIT=t316.CPRODUIT
                                         and t1b.vpolice = t316.VIDGRPCONTRAT  -- pourquoi pas de conversion ici ? TPD001_CONTRAT.VPOLICE INTEGER
                                         and t1b.cstatred=' '
                                         and t6.SDCREATRECH = T1.sdcreateven)
                               AND exists (select 'Y' from TPD018_HISTRISQ T18
                                           where T18.sdcontrat = T1.sdcontrat
                                           and T18.cetatrisq = 'V'
                                           and T18.SDCREATHISTRISQ = (select max(T18A.SDCREATHISTRISQ)
                                                                      from tpd018_histrisq T18A 
                                                                      where T18A.sdcontrat = T18.sdcontrat
                                                                        and T18A.mnumidrisq = t18.mnumidrisq
                                                                        and T18A.sdcreathistrisq <= T1.SDCREATEVEN))
                               and not exists (select 'c'
                                               from TPD021_DCORRIS t21
                                               where t21.sdcontrat = t1.sdcontrat
                                                 and t21.ccor = 'AG2'
                                                 and t21.SDCREATCORRIS = (select max(T21A.sdcreatcorris)
                                                                         from TPD021_DCORRIS T21A
                                                                         where T21A.sdcontrat = T21.sdcontrat
                                                                           and T21A.mnumidrisq = T21.mnumidrisq
                                                                           and T21A.ccor = T21.ccor))
                              )
                              or
                              (not exists (select 't' from TPD006_CRIRECH t6, TRO316_REGDEC t316
                                       where t6.sdcontrat = T1.sdcontrat
                                         and t6.CPRODUIT in ('M07', 'M16', 'M20')
                                         and t6.SDCREATRECH = (select max(t6a.SDCREATRECH) from TPD006_CRIRECH t6a where t6a.SDCONTRAT=t6.SDCONTRAT)
                                         and t316.CTYPREGLE in ('PD09', 'PD10', 'PD11', 'PD12', 'PD13', 'PD14')
                                         and int(t316.VIDGRPCONTRAT) = t1.vpolice)
                               AND exists (select 'Y' from TPD006_CRIRECH t6, TPD018_HISTRISQ T18
                                           where t6.sdcontrat = T1.sdcontrat
                                           and t6.CPRODUIT in ('M07', 'M16', 'M20')
                                           and t6.SDCREATRECH = (select max(t6a.SDCREATRECH) from TPD006_CRIRECH t6a where t6a.SDCONTRAT=t6.SDCONTRAT)
                                           and T18.sdcontrat = T1.sdcontrat
                                           and T18.ctypris = 'VLUXE'
                                           and T18.cetatrisq = 'V'
                                           and T18.SDCREATHISTRISQ = (select max(T18A.SDCREATHISTRISQ)
                                                                      from tpd018_histrisq T18A 
                                                                      where T18A.sdcontrat = T18.sdcontrat
                                                                        and T18A.mnumidrisq = t18.mnumidrisq
                                                                        and T18A.sdcreathistrisq <= T1.SDCREATEVEN))
                               and not exists (select 'c'
                                               from TPD021_DCORRIS t21
                                               where t21.sdcontrat = t1.sdcontrat
                                                 and t21.ccor = 'AG5'
                                                 and t21.SDCREATCORRIS = (select max(T21A.sdcreatcorris)
                                                                         from TPD021_DCORRIS T21A
                                                                         where T21A.sdcontrat = T21.sdcontrat
                                                                           and T21A.mnumidrisq = T21.mnumidrisq
                                                                           and T21A.ccor = T21.ccor))
                              )
                           )
                              ORDER BY SDCONTRAT ASC WITH UR;