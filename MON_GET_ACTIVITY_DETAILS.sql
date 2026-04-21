

----------------------------------------------------------------------------------------------


-- First use the WLM_GET_WORKLOAD_OCCURRENCE_ACTIVITIES_V9.7 table function to list activities and their start times.
SELECT 
 application_handle 
,uow_id 
,activity_id 
,local_start_time 
FROM TABLE(
   WLM_GET_WORKLOAD_OCCURRENCE_ACTIVITIES_V97(
      cast(NULL as bigint), -1)
) AS T
;

SELECT 
*
FROM TABLE(
   WLM_GET_WORKLOAD_OCCURRENCE_ACTIVITIES_V97(
      cast(NULL as bigint), -1)
) AS T
;

-- Then use the MON_GET_ACTIVITY_DETAILS table function to view the percentage of time that the activity has spent waiting.
SELECT actmetrics.application_handle,
  actmetrics.activity_id,
  actmetrics.uow_id,
  varchar(actmetrics.stmt_text, 50) as stmt_text,
  actmetrics.total_act_time,
  actmetrics.total_act_wait_time,
  CASE WHEN actmetrics.total_act_time > 0
    THEN DEC((
      FLOAT(actmetrics.total_act_wait_time) / 
      FLOAT(actmetrics.total_act_time)) * 100, 5, 2)
    ELSE NULL
  END AS PERCENTAGE_WAIT_TIME 
FROM TABLE(MON_GET_ACTIVITY_DETAILS(36220 , 1, 1, -2)) AS ACTDETAILS,
XMLTABLE (XMLNAMESPACES( DEFAULT 'http://www.ibm.com/xmlns/prod/db2/mon'),
  '$actmetrics/db2_activity_details' 
  PASSING XMLPARSE(DOCUMENT ACTDETAILS.DETAILS) as "actmetrics"
  COLUMNS "APPLICATION_HANDLE" INTEGER PATH 'application_handle', 
    "ACTIVITY_ID" INTEGER PATH 'activity_id',
    "UOW_ID" INTEGER PATH 'uow_id',
    "STMT_TEXT" VARCHAR(1024) PATH 'stmt_text',
    "TOTAL_ACT_TIME" INTEGER PATH 'activity_metrics/total_act_time',
    "TOTAL_ACT_WAIT_TIME" INTEGER PATH 'activity_metrics/total_act_wait_time'
  ) AS ACTMETRICS;