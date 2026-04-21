
select 
count(*) 
from LEDMCIS.TR_INV_ISM_DETAIL
with ur for fetch only;
-- 274 561 192

select 
count(*) 
from LEDMCIS.TR_APO_YYYYMMDD
with ur for fetch only;
-- 251 008 991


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

