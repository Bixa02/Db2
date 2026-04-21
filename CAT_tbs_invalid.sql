-- $10_13 tablespaces = état des tbs (tablespaces invalides)
select 
 *
from SYSIBMADM.SNAPTBSP_PART 
WHERE 1 = 1
AND TBSP_STATE <> 'NORMAL'
order by TBSP_NAME 
for fetch only;

