select length(CAL_ICALENDAR) LEN, 
case when ADMIN_IS_INLINED(CAL_ICALENDAR)=0 then 'N'
else 'Y' END INLINE_LOB,
CAL_NAME 
from MDL.CAL_CALENDARS 
where length(CAL_ICALENDAR) > 2000 
order by length(CAL_ICALENDAR) desc with UR;
