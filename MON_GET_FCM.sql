------------------------------------------------------------------
-- §140_00 00 MON_GET_FCM: table function returns metrics for the fast communication manager (FCM).
------------------------------------------------------------------
-- HOSTNAME Host name
-- MEMBER Database member
-- BUFF_MAX Maximum possible number of FCM buffers
-- BUFF_TOTAL Number of currently allocated FCM buffers
-- BUFF_FREE FCM buffers currently free
-- BUFF_FREE_BOTTOM Minimum FCM buffers free
-- BUFF_AUTO_TUNING FCM buffer auto-tuning indicator
-- CH_MAX Maximum possible number of FCM channels
-- CH_TOTAL Number of currently allocated FCM channels
-- CH_FREE Channels currently free
-- CH_FREE_BOTTOM Minimum channels free
-- CH_AUTO_TUNING FCM channel auto-tuning indicator
------------------------------------------------------------------
SELECT
 A.HOSTNAME
,A.MEMBER
,A.BUFF_MAX
,A.BUFF_TOTAL
,A.BUFF_FREE
,A.BUFF_FREE_BOTTOM
,A.BUFF_AUTO_TUNING
,A.CH_MAX
,A.CH_TOTAL
,A.CH_FREE
,A.CH_FREE_BOTTOM
,A.CH_AUTO_TUNING
FROM TABLE (MON_GET_FCM (-2)) A
;
