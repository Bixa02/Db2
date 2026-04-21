

drop role R01;
create role R01;
grant role R01 to user YPL;

values(
current user, 
VERIFY_ROLE_FOR_USER(SESSION_USER,'R01')
) ;



grant role RCAC01 to user DB2FOY;


grant role RCAC01 to user YPL;
revoke role RCAC01 from user YPL;


select 
current user as user, 
VERIFY_ROLE_FOR_USER(SESSION_USER,'RCAC01') as RCAC01,
VIDPERSON, MNMPERSO, VNOM  
from LCLIP.TLCLI01_PERSONNE
where 1=1
order by VIDPERSON
limit 2
with ur;

/* 
 USER     RCAC01 VIDPERSON MNMPERSO VNOM
 -------- ------ --------- -------- ----------------------------------------
 YPL           0    100000      968 *-*                                     
 YPL           0    100001      932 *-*     

 USER     RCAC01 VIDPERSON MNMPERSO VNOM
 -------- ------ --------- -------- ----------------------------------------
 DB2FOY        1    100000      968 CANTO HANFF                             
 DB2FOY        1    100001      932 AACH                                    

     
*/


select 
 CETACIV  
,CMATSOC  
from LC00P.TLC101_COMPER
where 1=1
and CMATSOC  like '1964%'
with ur;












