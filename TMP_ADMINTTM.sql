

-----------------------
-- #01_02 SYSCAT.TABLES main columns
-----------------------
SELECT  
 a.TABSCHEMA 
,a.TABNAME
,a.OWNER
,a.TYPE
,a.STATUS
,a.CREATE_TIME
,a.ALTER_TIME
,a.INVALIDATE_TIME
,a.STATS_TIME
,a.COLCOUNT
,a.TABLEID
,a.TBSPACEID
,a.CARD
,a.NPAGES
,a.FPAGES
,a.OVERFLOW
,a.TBSPACE
,a.INDEX_TBSPACE
,a.LONG_TBSPACE
,a.COMPRESSION
,a.ACCESS_MODE
,a.CLUSTERED
,a.ACTIVE_BLOCKS
,a.LASTUSED
,a.TABLEORG
,a.REMARKS
FROM SYSCAT.TABLES a
WHERE 1=1
--and a.TYPE = 'T' 
AND A.TABSCHEMA not like 'SYS%'
--AND A.TABNAME = 'TB_FAT_FATURAMENTO_BABY'
--AND a.TABNAME like 'R_BP_CAS_CND%'
--AND a.TABNAME in ('F_CAS_G2N_WEK_MTH','F_CAS_G2N_MTH','R_CUS_SAL_FRC','R_MAT_SAL','R_CAS_PMN_TCT_PDT','R_CAS_PMN')
--AND a.TABNAME in ('V_M_R_WEK', 'V_M_R_MAT', 'V_M_R_DAY', 'W_TCT_MEA_DCA')
--AND a.TABNAME in ('T_TA_AC_COMMDETAIL100500018','T_TA_DSS_COMMITMENTS')
-- AND a.ACTIVE_BLOCKS > 0 -- tables avec index MDC
-- and REMARKS LIKE '%[___]%' -- nÂ° livraison SG
-- AND substr(a.PROPERTY, 13, 1) = 'Y' -- vue statistique
-- AND substr(a.PROPERTY,21,1) = 'Y' -- synopsis table 10.5
-- AND substr(a.PROPERTY,23,1) = 'Y' -- shadow table 10.5
-- and a.type = 'S' -- S = Materialized query table
-- and A.VOLATILE= 'C' -- table VOLATILE
-- and A.COMPRESSION <> 'N' and a.PCTPAGESSAVED >= 0 and  a.PCTPAGESSAVED <= 30 -- mauvaise row compression
--and a.CREATE_TIME between '2020-06-17-12.00.00.000000' and '2020-06-17-15.00.00.000000'
--and a.TBSPACE like '%EVM%'
ORDER BY a.TABSCHEMA, a.TABNAME
FOR FETCH ONLY WITH UR;


/*
 TABSCHEMA    TABNAME                                  OWNER    TYPE STATUS CREATE_TIME                ALTER_TIME                 INVALIDATE_TIME            STATS_TIME                 COLCOUNT TABLEID TBSPACEID CARD      NPAGES  FPAGES  OVERFLOW TBSPACE            INDEX_TBSPACE      LONG_TBSPACE  COMPRESSION ACCESS_MODE CLUSTERED ACTIVE_BLOCKS LASTUSED   TABLEORG REMARKS
 ------------ ---------------------------------------- -------- ---- ------ -------------------------- -------------------------- -------------------------- -------------------------- -------- ------- --------- --------- ------- ------- -------- ------------------ ------------------ ------------- ----------- ----------- --------- ------------- ---------- -------- ----------------------------------------------------------------------------------------------
ok ADMINDB2     ARRAYINFO                                ADMINTTM T    N      2014-08-11 08:45:43.665271 2015-10-21 07:03:43.924786 2015-10-21 07:03:43.924791 2020-08-09 15:00:02.575494        5       5        16        28       1       4        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2019-10-16 R        NULL
 ADMINDB2     BAIE                                     ADMINTTM T    N      2014-08-11 11:03:11.558246 2019-11-04 12:24:05.443912 2019-11-04 12:24:05.443926 2020-08-09 15:00:02.610722        4       7        16        14       1       1        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     BAIEFROMWEB                              ADMINTTM T    N      2014-08-11 08:42:38.132266 2014-08-11 08:42:39.01052  2014-08-11 08:42:39.786742 2020-08-09 15:00:02.62923         5       4        16         8       1       1        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     BAIEFROMWEBINFO                          ADMINTTM T    N      2014-08-11 11:05:34.053414 2015-10-21 07:03:43.641124 2015-10-21 07:03:43.64114  2020-08-09 15:54:21.261382       10      14        16    475123    4699    4724        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2020-04-06 R        NULL
ok ADMINDB2     BI_DATABASE_DOMAINS                      ADMINTTM T    N      2017-02-28 13:48:27.63628  2017-02-28 13:48:29.118132 2017-02-28 13:48:29.118136 2020-08-09 15:00:02.64654         1     273        16         8       1       1        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2020-05-10 R        NULL
ok ADMINDB2     BUFFERPOOLS                              ADMINTTM T    N      2014-08-11 09:58:48.08963  2015-10-21 07:03:48.95396  2016-08-24 12:59:01.638966 2020-08-09 15:51:57.014219       31       6        16    145963    2133    2150        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          B           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     BUFFERPOOLSTBS                           ADMINTTM T    N      2014-10-21 18:00:51.440231 2015-10-21 07:03:48.885422 2015-10-21 07:03:48.885451 2020-08-09 15:55:59.979849       30       8        18   6167349   90401   90419        0 ADMINDB2TBS5       NULL               NULL          B           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     COLUMNS                                  ADMINTTM T    N      2004-03-15 10:02:39.734113 2015-10-21 07:03:48.81543  2016-08-24 12:59:01.60299  2020-08-09 15:31:38.271117        7       8         3  45423179  347476  347493        0 ADMINDB2TBS        NULL               NULL          B           F           NULL                  0 2020-08-08 R        NULL
 ADMINDB2     COLUMNSINFO                              ADMINTTM T    N      2014-08-21 12:10:39.037781 2015-04-29 14:50:48.504357 2015-04-29 14:50:48.504368 2020-08-09 15:00:04.435395       13     263        16         0       0       1        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2018-03-26 R        NULL
 ADMINDB2     CONFIGCENTRALREPORTING                   ADMINTTM T    N      2010-08-10 13:04:32.438079 2010-08-10 13:04:32.438079 2010-08-10 13:04:32.438079 2020-08-09 15:00:04.449101        3      65         3         1       1       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     CONTAINERS                               ADMINTTM T    N      2014-10-21 10:48:42.491184 2015-10-21 07:03:43.796459 2016-08-24 12:59:01.618551 2020-08-11 04:02:47.730815       11       4        18  84066560  651694  651801        0 ADMINDB2TBS5       NULL               NULL          R           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     DASHBOARD_AVERAGE                        ADMINTTM T    N      2015-03-11 14:00:20.819561 2015-10-21 07:03:43.847056 2015-10-21 07:03:43.847066 2020-08-12 01:01:09.223398        4       6        20     83904     411     429        0 ADMDB2DASHDATA     ADMDB2DASHINDEX    NULL          B           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     DASHBOARD_AVERAGE_SYSTEM                 ADMINTTM T    N      2015-06-16 09:19:36.193797 2015-10-21 07:03:44.213366 2015-10-21 07:03:44.213387 2020-08-12 00:01:04.395801        4       8        20      1776       9      21        0 ADMDB2DASHDATA     ADMDB2DASHINDEX    NULL          B           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     DASHBOARD_DBINFO_DELTA                   ADMINTTM T    N      2015-03-09 15:35:15.574057 2015-10-21 07:03:43.838349 2015-10-21 07:03:43.838361 2020-08-12 11:08:25.409801       78       4        20     68038    2470    2535        0 ADMDB2DASHDATA     ADMDB2DASHINDEX    NULL          B           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     DASHBOARD_PARAM                          ADMINTTM T    N      2015-02-26 15:58:43.987731 2015-10-21 07:03:44.012749 2015-10-21 07:03:44.012754 2020-08-09 15:00:04.515923        3       5        20         1       1       2        0 ADMDB2DASHDATA     ADMDB2DASHINDEX    NULL          B           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     DASHBOARD_STATUS                         ADMINTTM T    N      2015-02-26 15:58:46.489193 2015-03-20 08:39:53.43907  2015-03-20 08:39:53.439074 2020-08-09 15:00:04.524644        5       7        20       114       2       2        0 ADMDB2DASHDATA     ADMDB2DASHINDEX    NULL          V           F           NULL                  0 2020-08-12 R        NULL
ok ADMINDB2     DATABASES                                ADMINTTM T    N      2014-08-11 11:35:25.23962  2015-02-18 08:15:44.422761 2016-02-03 08:19:24.749552 2020-08-09 16:14:27.081717       21     259        16       924      46      46        2 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2020-08-11 R        NULL
ok ADMINDB2     DATABASESINFO                            ADMINTTM T    N      2014-08-11 11:35:56.925249 2015-10-21 07:03:49.127826 2016-01-04 13:20:57.222487 2020-08-09 17:05:15.277483       55     260        16    926731    9882   64868        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          B           F           NULL                  0 2020-08-12 R        NULL
ok ADMINDB2     DB_CFG                                   ADMINTTM T    N      2014-08-11 08:47:06.608196 2015-10-21 07:03:44.327923 2015-10-21 07:03:44.327939 2020-08-11 20:33:31.640196        5       8        16   1050508    8208    8236        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2020-08-12 R        NULL
ok ADMINDB2     DB2ALLSIZE                               ADMINTTM T    N      2015-06-29 12:53:55.202814 2015-10-21 07:03:44.093315 2015-10-21 07:03:44.093332 2020-08-09 15:30:25.688185       10     266        16    235270    2605    2625        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     DB2ALLSIZE2                              ADMINTTM T    N      2015-06-29 09:43:39.129793 2015-10-21 07:03:44.058871 2015-10-21 07:03:44.058885 2020-08-09 15:00:40.230893       10     269        16       304       4      18        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2020-06-04 R        NULL
 ADMINDB2     DB2DBSIZE                                ADMINTTM T    N      2015-05-27 08:59:10.807976 2015-10-21 07:03:44.189549 2015-10-21 07:03:44.189561 2020-08-12 00:43:21.973893        7     265        16     33013     287     305        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2020-08-10 R        NULL
 ADMINDB2     DB2DBSIZE2                               ADMINTTM T    N      2015-06-29 09:25:31.331245 2015-10-21 07:03:44.197912 2015-10-21 07:03:44.197923 2020-08-09 16:35:50.879297        8     268        16    103977     890     912        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2019-03-20 R        NULL
 ADMINDB2     DB2FILESYSTEMFREE                        ADMINTTM T    N      2015-06-29 11:29:17.840439 2015-10-21 07:03:44.077476 2015-10-21 07:03:44.077491 2020-08-09 15:00:40.250958        5      12        18         0       0       1        0 ADMINDB2TBS5       NULL               NULL          R           F           NULL                  0 2019-03-20 R        NULL
 ADMINDB2     DB2FSBYDB                                ADMINTTM T    N      2015-05-27 08:02:11.730929 2015-10-21 07:03:44.030405 2016-02-03 08:19:24.749401 2020-08-12 00:43:23.685311        6     264        16    391946    2276    2298        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     DB2FSBYDB2                               ADMINTTM T    N      2015-06-29 09:24:03.224304 2015-10-21 07:03:44.104656 2015-10-21 07:03:44.104665 2020-08-09 15:50:18.536624        7     267        16    756367    3546    3548        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2020-05-10 R        NULL
ok ADMINDB2     DB2LOGINFO                               ADMINTTM T    N      2016-01-04 13:21:53.258573 2016-01-08 08:54:44.572442 2016-01-08 08:54:44.572446 2020-08-09 17:04:59.543772        8     261        16  24526775  237076  237091      178 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          B           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     DB2LOGUTILDATA                           ADMINTTM T    N      2016-01-14 08:47:37.654716 2016-02-23 09:31:18.807469 2016-02-23 09:31:18.807473 2020-08-09 15:00:40.40675         7     270        16     34706     286     303        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          B           F           NULL                  0 2020-05-10 R        NULL
ok ADMINDB2     DB2SET                                   ADMINTTM T    N      2014-08-11 08:48:16.531691 2015-08-31 12:11:36.009508 2015-08-31 12:11:36.009513 2020-08-11 20:33:28.619007        5       9        16     11112     214     214        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2020-08-11 R        NULL
ok ADMINDB2     DBM_CFG                                  ADMINTTM T    N      2014-08-11 08:48:49.201997 2015-08-31 12:11:48.683494 2015-08-31 12:11:48.683506 2020-08-12 04:53:26.083399        5      10        16     68211     960     960        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2020-08-11 R        NULL
ok ADMINDB2     FILESYSTEM                               ADMINTTM T    N      2015-10-27 09:17:48.545413 2015-10-27 09:30:40.513976 2016-02-03 08:19:24.747121 2020-08-09 16:36:19.540211       10       6        30   6138796   66021   68114        0 TBS_DB2_DISK       TBS_DB2_DISK_I     NULL          R           F           NULL                  0 2020-08-12 R        NULL
ok ADMINDB2     FILESYSTEMDETAIL                         ADMINTTM T    N      2014-08-11 11:13:55.00251  2015-10-21 07:03:49.217938 2015-10-21 07:03:49.217953 2020-08-12 00:45:00.250766       10      15        16   7007752  120305  124842        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     GET_CAPA_LAST_DAY                        ADMINTTM V    N      2015-07-02 11:33:50.235356 2015-07-02 11:33:50.235356 2015-07-02 11:33:50.235356 NULL                             13       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GET_PARAM_DB2SET_TTM                     ADMINTTM V    N      2015-01-09 08:49:25.492162 2015-01-09 08:49:25.492162 2016-07-21 12:46:17.758348 NULL                             13       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GET_PARAM_DBCFG_TTM                      ADMINTTM V    N      2015-01-09 08:54:39.090187 2015-01-09 08:54:39.090187 2016-07-21 12:46:24.642191 NULL                             13       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GET_PARAM_DBMCFG_TTM                     ADMINTTM V    N      2015-01-09 08:54:03.871758 2015-01-09 08:54:03.871758 2016-07-21 12:46:19.706069 NULL                             13       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GET_PARAM_DELTA_TTM                      ADMINTTM V    N      2015-01-09 09:00:53.896252 2015-01-09 09:00:53.896252 2016-07-21 12:46:22.620789 NULL                             14       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GET_PERF_LAST_DAY                        ADMINTTM A    N      2015-10-19 10:15:07.358339 2015-10-19 10:15:07.358339 2015-10-19 10:15:07.358339 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GET_PERF_LAST_DAY_AVG                    ADMINTTM V    N      2015-10-19 10:14:32.725836 2015-10-19 10:14:32.725836 2015-10-26 09:21:24.612102 NULL                             19       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GET_PERF_LAST_DAY_BRUT                   ADMINTTM V    N      2015-10-19 10:09:45.54244  2015-10-19 10:09:45.54244  2015-10-26 09:21:23.789242 NULL                             19       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GET_PERF_LAST_DAY_TEST                   ADMINTTM V    N      2015-08-12 13:34:21.086844 2015-08-12 13:34:21.086844 2015-10-23 11:58:54.001173 NULL                             19       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GET12MONTHAGOLPARSIZEBYVG                ADMINTTM V    N      2014-08-12 08:09:11.459006 2014-08-12 08:09:11.459006 2019-07-18 07:22:19.532491 NULL                              7       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GET6MONTHAGOLPARSIZEBYVG                 ADMINTTM V    N      2014-08-12 08:09:11.441277 2014-08-12 08:09:11.441277 2019-07-18 07:22:19.597869 NULL                              7       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETBAYFOR1SYSTEM                         ADMINTTM V    N      2014-08-12 08:09:11.302516 2014-08-12 08:09:11.302516 2019-07-18 07:22:20.457828 NULL                              4       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETCURRENTAIXLEVEL                       ADMINTTM V    N      2014-08-12 08:09:11.403443 2014-08-12 08:09:11.403443 2014-08-12 08:09:11.403443 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETCURRENTDB2DBSIZE                      ADMINTTM V    N      2014-08-12 08:09:11.349002 2014-08-12 08:09:11.349002 2014-11-12 10:15:24.919504 NULL                              5       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETCURRENTDB2TABLESPACES                 ADMINTTM V    N      2014-08-12 08:09:11.38936  2014-08-12 08:09:11.38936  2014-11-12 10:15:26.619257 NULL                             15       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETCURRENTINSTANCEMEMORY                 ADMINTTM V    N      2015-07-21 07:30:43.588559 2015-07-21 07:30:43.588559 2019-07-18 07:22:20.474035 NULL                              3       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETCURRENTLPARSIZEBYVG                   ADMINTTM V    N      2014-08-12 08:09:11.424979 2014-08-12 08:09:11.424979 2017-01-17 17:20:21.745069 NULL                              7       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETCURRENTPARTITIONALLSIZE               ADMINTTM V    N      2014-08-12 08:09:10.756897 2014-08-12 08:09:10.756897 2019-07-18 07:22:19.620299 NULL                              6       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETCURRENTSYSTEMINFO                     ADMINTTM V    N      2015-01-06 12:19:40.28417  2015-01-06 12:19:40.28417  2015-01-06 12:19:40.28417  NULL                             18       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETCURRENTTABLESSIZE                     ADMINTTM V    N      2018-08-27 14:31:00.342859 2018-08-27 14:31:00.342859 2018-08-27 14:31:00.342859 NULL                              5       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETCURRENTTABLESSIZE_DATA_INDEX          ADMINTTM V    N      2015-05-04 07:34:43.748113 2015-05-04 07:34:43.748113 2016-02-22 09:25:24.034008 NULL                              5       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETCURRENTTABLESSIZE_DATA_INDEX_MQT      ADMINTTM T    N      2015-10-22 13:32:22.218321 2015-10-22 13:32:22.218321 2015-10-22 13:41:14.213298 2020-08-09 15:30:16.537284        5     272        16   2562473   18699   18717        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2020-08-08 R        NULL
 ADMINDB2     GETCURRENTTABLESSIZE_DATA_INDEX_MQT_TEST ADMINTTM S    C      2015-10-22 12:45:41.086473 2015-10-22 12:45:41.086473 2015-10-22 12:45:41.128647 2020-08-09 15:01:59.524832        5     271        16         0       0       1        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           N           NULL                  0 0001-01-01 R        NULL
 ADMINDB2     GETCURRENTTABLESSIZE_DATA_INDEX_TEST     ADMINTTM V    N      2015-08-19 10:04:35.196815 2015-08-19 10:04:35.196815 2019-07-18 07:22:19.690643 NULL                              5       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETCURRENTTABLESSIZE_TEST                ADMINTTM V    N      2015-10-22 12:45:41.140895 2015-10-22 12:45:41.140895 2015-10-22 12:45:41.140895 NULL                              5       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETCURRENTTABLESSIZE_TEST2               ADMINTTM V    N      2015-10-22 13:32:22.273446 2015-10-22 13:32:22.273446 2015-10-22 13:40:49.482455 NULL                              5       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETDB2DBSIZE                             ADMINTTM V    N      2016-02-03 08:17:17.049321 2016-02-03 08:17:17.049321 2016-02-03 08:17:17.049321 NULL                              8       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETDB2DBSIZE_MQT                         ADMINTTM S    C      2016-02-03 08:19:24.742623 2016-02-03 08:19:24.742623 2016-02-03 08:19:24.822893 2020-08-09 15:01:59.541873        8       8        30         0       0       1        0 TBS_DB2_DISK       TBS_DB2_DISK_I     NULL          N           N           NULL                  0 0001-01-01 R        NULL
 ADMINDB2     GETDB2DBSIZE_NEW                         ADMINTTM V    N      2016-02-03 08:02:00.391578 2016-02-03 08:02:00.391578 2016-02-03 08:02:00.391578 NULL                              8       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETHISTORICALTABLESSIZE                  ADMINTTM V    N      2015-04-29 11:38:56.629524 2015-04-29 11:38:56.629524 2019-07-18 07:22:20.488761 NULL                              6       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETHISTORICRPERFINFOALLYEAR              ADMINTTM V    N      2014-08-12 08:09:10.920661 2014-08-12 08:09:10.920661 2019-07-18 07:22:19.814283 NULL                              4       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETHISTORICRPERFINFOLAST2YEAR            ADMINTTM V    N      2014-08-12 10:11:12.321037 2014-08-12 10:11:12.321037 2017-01-27 16:28:32.564683 NULL                              4       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETHISTORICRPERFINFOLAST3YEAR            ADMINTTM V    N      2014-08-12 10:11:12.497716 2014-08-12 10:11:12.497716 2019-07-18 07:22:19.851918 NULL                              4       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETHISTORICRPERFINFOLASTYEAR             ADMINTTM V    N      2014-08-12 08:09:10.895936 2014-08-12 08:09:10.895936 2017-01-27 16:28:28.587599 NULL                              4       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETMAXCOUUSEDLASTMONTH                   ADMINTTM V    N      2014-08-12 08:09:10.666225 2014-08-12 08:09:10.666225 2019-07-18 07:22:20.539783 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETMAXTIMESTAMP_TABLESINFO               ADMINTTM T    N      2015-10-22 08:18:01.162998 2015-10-22 08:18:01.162998 2015-10-22 12:45:41.091368 2020-08-09 15:01:59.559809        2       5        36       111       1       1        0 AUTO_ADMDB2SML_D   AUTO_ADMDB2SML_I   NULL          N           F           NULL                  0 2020-08-08 R        NULL
 ADMINDB2     GETMAXTIMESTAMP_TABLESPACES              ADMINTTM T    N      2015-10-22 08:18:17.333591 2015-10-22 08:18:17.333591 2015-10-22 12:45:41.090121 2020-08-09 15:01:59.577758        2       6        36       304       2       2        0 AUTO_ADMDB2SML_D   AUTO_ADMDB2SML_I   NULL          N           F           NULL                  0 2020-08-08 R        NULL
 ADMINDB2     GETMAXTIMESTAMP_TABLESPARTINFO           ADMINTTM T    N      2015-10-22 08:18:08.877562 2015-10-22 08:18:08.877562 2015-10-22 08:18:17.286502 2020-08-09 15:01:59.590533        2       4        36       111       1       1        0 AUTO_ADMDB2SML_D   AUTO_ADMDB2SML_I   NULL          N           F           NULL                  0 2020-08-08 R        NULL
 ADMINDB2     GETPARTITIONALLSIZE                      ADMINTTM V    N      2014-08-12 08:09:10.716582 2014-08-12 08:09:10.716582 2017-09-07 15:41:19.240671 NULL                              6       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETPARTITIONPVBYBAYSIZE                  ADMINTTM V    N      2014-08-12 08:09:10.779355 2014-08-12 08:09:10.779355 2019-07-18 07:22:20.550743 NULL                              4       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETPARTITIONPVSIZE                       ADMINTTM V    N      2014-08-12 08:09:10.700252 2014-08-12 08:09:10.700252 2019-07-18 07:22:19.864036 NULL                              3       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME10MONTHLATER     ADMINTTM V    N      2014-08-12 08:24:33.353864 2014-08-12 08:24:33.353864 2019-07-18 07:22:19.896492 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME11MONTHLATER     ADMINTTM V    N      2014-08-12 08:24:33.386658 2014-08-12 08:24:33.386658 2019-07-18 07:22:20.563565 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME12MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.039676 2014-08-12 11:14:55.039676 2017-01-27 16:28:32.570161 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME13MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.09064  2014-08-12 11:14:55.09064  2019-07-18 07:22:20.593539 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME14MONTHLATER     ADMINTTM V    N      2014-08-12 10:16:00.82737  2014-08-12 10:16:00.82737  2019-07-18 07:22:19.908096 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME14MONTHLATERJY   ADMINTTM V    N      2014-08-12 09:45:11.561182 2014-08-12 09:45:11.561182 2019-07-18 07:22:20.049722 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME15MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.108769 2014-08-12 11:14:55.108769 2019-07-18 07:22:20.060069 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME16MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.127512 2014-08-12 11:14:55.127512 2019-07-18 07:22:20.072544 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME17MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.160685 2014-08-12 11:14:55.160685 2019-07-18 07:22:20.083751 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME18MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.182055 2014-08-12 11:14:55.182055 2019-07-18 07:22:20.095645 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME19MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.195724 2014-08-12 11:14:55.195724 2019-07-18 07:22:20.611545 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME1MONTHLATER      ADMINTTM V    N      2014-08-12 08:24:33.080903 2014-08-12 08:24:33.080903 2019-07-18 07:22:20.629639 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME20MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.208392 2014-08-12 11:14:55.208392 2019-07-18 07:22:20.106262 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME21MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.221827 2014-08-12 11:14:55.221827 2019-07-18 07:22:20.117151 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME22MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.24093  2014-08-12 11:14:55.24093  2019-07-18 07:22:20.64631  NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME23MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.258925 2014-08-12 11:14:55.258925 2019-07-18 07:22:20.667097 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME24MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.271408 2014-08-12 11:14:55.271408 2019-07-18 07:22:20.129771 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME25MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.288837 2014-08-12 11:14:55.288837 2019-07-18 07:22:20.142787 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME26MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.31019  2014-08-12 11:14:55.31019  2019-07-18 07:22:20.686572 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME27MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.322094 2014-08-12 11:14:55.322094 2019-07-18 07:22:20.708545 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME28MONTHLATER     ADMINTTM V    N      2014-08-12 11:14:55.334174 2014-08-12 11:14:55.334174 2019-07-18 07:22:20.157813 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME2MONTHLATER      ADMINTTM V    N      2014-08-12 08:24:33.22128  2014-08-12 08:24:33.22128  2019-07-18 07:22:20.174129 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME3MONTHLATER      ADMINTTM V    N      2014-08-12 08:24:33.245774 2014-08-12 08:24:33.245774 2019-07-18 07:22:20.723274 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME4MONTHLATER      ADMINTTM V    N      2014-08-12 08:24:33.267927 2014-08-12 08:24:33.267927 2019-07-18 07:22:20.734576 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME5MONTHLATER      ADMINTTM V    N      2014-08-12 08:24:33.276438 2014-08-12 08:24:33.276438 2019-07-18 07:22:20.195419 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME6MONTHLATER      ADMINTTM V    N      2014-08-12 08:24:33.284192 2014-08-12 08:24:33.284192 2017-01-27 16:28:28.621075 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME7MONTHLATER      ADMINTTM V    N      2014-08-12 08:24:33.305583 2014-08-12 08:24:33.305583 2019-07-18 07:22:20.208212 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME8MONTHLATER      ADMINTTM V    N      2014-08-12 08:24:33.332657 2014-08-12 08:24:33.332657 2019-07-18 07:22:20.746878 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETRPERFUSEDTHEMISVOLUME9MONTHLATER      ADMINTTM V    N      2014-08-12 08:24:33.342451 2014-08-12 08:24:33.342451 2019-07-18 07:22:20.760924 NULL                              2       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     GETSYSTEMSINFO                           ADMINTTM V    N      2014-08-12 08:09:11.32693  2014-08-12 08:09:11.32693  2014-08-12 08:09:11.32693  NULL                             12       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     INDEXES                                  ADMINTTM T    N      2014-08-11 08:49:17.643679 2015-10-21 07:03:43.993967 2016-08-24 12:59:01.589471 2020-08-09 15:51:54.505861       18      11        16   4796531  100675  104040        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          B           F           NULL                  0 2020-08-08 R        NULL
 ADMINDB2     LOCKVIEW                                 ADMINTTM V    N      2014-08-12 08:09:10.491972 2014-08-12 08:09:10.491972 2015-08-12 09:17:11.659446 NULL                              5       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINDB2     LOGICALVOLUM                             ADMINTTM T    N      2015-10-27 08:53:18.178759 2015-10-27 09:14:47.85881  2016-08-24 12:59:01.656953 2020-08-12 09:03:47.945126       25       5        30   2457886   46953   51930        0 TBS_DB2_DISK       TBS_DB2_DISK_I     NULL          R           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     LPAR_USAGE                               ADMINTTM T    N      2015-10-21 06:11:11.082608 2016-08-18 10:07:40.994354 2016-08-18 10:07:40.99437  2020-08-09 16:06:47.214852       21       4        24  48123096  644331  646519       37 TBS_LPAR_USAGE     TBS_LPAR_USAGE_I   NULL          R           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     LPAR_USAGE_SLES_P                        ADMINTTM T    N      2017-06-30 13:51:47.957438 2017-06-30 13:51:48.21256  2017-06-30 13:51:48.252913 2020-08-09 16:41:08.353643       21       5        24   6414520   44957   45009        0 TBS_LPAR_USAGE     TBS_LPAR_USAGE_I   NULL          R           F           NULL                  0 2020-08-10 R        NULL
 ADMINDB2     LSARRAY                                  ADMINTTM T    N      2019-11-05 10:54:20.855594 2019-11-05 10:54:20.900858 2019-11-05 10:54:20.900877 2020-08-09 16:47:21.887343       13       8        36     44784    1279    1279        0 AUTO_ADMDB2SML_D   AUTO_ADMDB2SML_I   NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     LSEXTPOOL                                ADMINTTM T    N      2019-11-05 10:54:20.756812 2019-11-05 10:54:20.812845 2019-11-05 10:54:20.812854 2020-08-09 15:02:01.303458       17       7        36      3048      83      83        0 AUTO_ADMDB2SML_D   AUTO_ADMDB2SML_I   NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     LSFBVOL                                  ADMINTTM T    N      2019-11-05 10:54:21.020642 2019-11-05 10:54:21.060156 2019-11-05 10:54:21.060163 2020-08-09 17:02:54.789521       21      10        36    837705   46661   46661        0 AUTO_ADMDB2SML_D   AUTO_ADMDB2SML_I   NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     LSRANK                                   ADMINTTM T    N      2020-03-02 09:42:32.108085 2020-03-02 09:42:32.271621 2020-03-02 09:49:25.01604  2020-08-09 15:52:45.205504       16      12        36     44772    1334    1334        0 AUTO_ADMDB2SML_D   AUTO_ADMDB2SML_I   NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     LSRANKOLD                                ADMINTTM T    N      2019-11-05 10:54:20.937117 2019-11-05 10:54:20.984087 2020-03-02 09:49:11.844776 2020-08-09 16:41:08.678799       16       9        36     20124     615     615        0 AUTO_ADMDB2SML_D   AUTO_ADMDB2SML_I   NULL          N           F           NULL                  0 2020-05-10 R        NULL
 ADMINDB2     LSVOLGRP                                 ADMINTTM T    N      2019-11-06 09:19:43.692853 2019-11-06 09:19:43.725862 2019-11-06 09:19:43.725865 2020-08-09 17:02:50.97008         5      11        36     56016     912     912        7 AUTO_ADMDB2SML_D   AUTO_ADMDB2SML_I   NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     LUN                                      ADMINTTM T    N      2014-08-11 08:55:15.27223  2014-08-11 08:55:16.900097 2016-08-24 12:59:01.693207 2020-08-09 15:30:16.597399       33      12        16      2642     156     156        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          V           F           NULL                  0 2020-05-10 R        NULL
 ADMINDB2     LUNFROMWEB                               ADMINTTM T    N      2014-10-22 16:38:02.012796 2015-10-21 07:03:49.323335 2015-10-21 07:03:49.323357 2020-08-09 15:52:03.85213        14      14        18   3674154   20454   20482        0 ADMINDB2TBS5       NULL               NULL          R           F           NULL                  0 2020-05-10 R        NULL
 ADMINDB2     MAXTABLESINFO                            ADMINTTM S    N      2015-10-21 12:14:17.727238 2015-10-21 12:14:17.727238 2015-10-21 12:14:30.973004 2020-08-09 15:02:01.330904        3      38         3       123       2       2        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2015-10-21 R        NULL
 ADMINDB2     MAXTABLESPACES                           ADMINTTM S    N      2015-08-19 10:03:04.081166 2015-08-19 10:03:04.081166 2015-08-19 10:03:04.202526 2020-08-09 15:02:01.340183        3      39         3       141       1       2        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2015-08-24 R        NULL
 ADMINDB2     MAXTABLESPARTINFO                        ADMINTTM S    N      2015-09-15 18:51:48.968908 2015-09-15 18:51:48.968908 2015-09-15 18:53:09.638714 2020-08-09 15:02:01.354876        3      41         3       123       2       2        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2015-09-15 R        NULL
 ADMINDB2     MEMPROC                                  ADMINTTM T    N      2014-08-11 08:55:47.878312 2014-08-11 08:55:48.476276 2014-08-11 08:55:50.19509  2020-08-09 15:02:01.412969        3      13        16     26076     198     198        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     NET_USAGE                                ADMINTTM T    N      2006-11-20 14:47:31.823505 2015-10-21 07:03:48.841891 2015-10-21 07:03:48.841898 2020-08-11 14:22:29.915318       18      51         3  15996638  172711  173819        0 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     PHYSICALVOLUM                            ADMINTTM T    N      2015-10-19 13:21:12.22515  2015-10-21 07:03:44.276297 2016-08-24 12:59:01.676361 2020-08-09 15:54:19.940815       23       4        30  12558426  177905  177925        0 TBS_DB2_DISK       TBS_DB2_DISK_I     NULL          B           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     PRODSIR                                  ADMINTTM T    N      2014-10-21 12:01:20.909827 2014-10-21 12:01:42.998736 2014-10-21 12:02:09.094849 2020-08-09 15:02:10.529725       55       5        18        48       6       6        0 ADMINDB2TBS5       NULL               NULL          N           F           NULL                  0 2016-06-27 R        NULL
 ADMINDB2     PSERIES                                  ADMINTTM T    N      2014-08-11 11:34:14.077802 2016-04-12 12:39:21.71356  2016-04-12 12:39:21.713565 2020-08-09 15:02:10.588924       10     258        16       102       4       4        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2020-08-10 R        NULL
 ADMINDB2     SAPSRPERF                                ADMINTTM T    N      2014-08-11 11:24:48.356836 2014-08-11 11:24:49.80356  2014-08-11 11:24:51.430481 2020-08-09 15:02:11.723952        6      16        16        33       1       1        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2020-05-10 R        NULL
 ADMINDB2     SAPSRPERFOLD                             ADMINTTM T    N      2014-08-11 11:25:18.338055 2014-08-11 11:25:19.338966 2014-08-11 11:25:21.062096 2020-08-09 15:02:11.741715        6      17        16        27       1       1        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2015-03-25 R        NULL
 ADMINDB2     SPECIFICFS                               ADMINTTM T    N      2014-08-11 11:26:15.53362  2014-08-11 11:26:16.112647 2014-08-11 11:26:16.823265 2020-08-09 15:02:16.980914        2      18        16         7       1       1        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2020-05-10 R        NULL
 ADMINDB2     SYSTEM_USAGE                             ADMINTTM T    N      2015-10-19 07:36:19.843917 2015-10-21 07:03:44.353272 2016-08-18 08:14:43.18636  2020-08-12 11:12:24.322608       37       4        22  14344252  330851  386582        8 TBS_SYSTEM_USAGE   TBS_SYSTEM_USAGE_I NULL          R           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     SYSTEM_USAGE_SLES_P                      ADMINTTM T    N      2017-06-30 11:14:22.270944 2017-06-30 11:14:22.389539 2017-06-30 11:14:22.400101 2020-08-09 15:55:30.260211       70       5        22   8113369  170867  170890        3 TBS_SYSTEM_USAGE   TBS_SYSTEM_USAGE_I NULL          R           F           NULL                  0 2020-08-10 R        NULL
 ADMINDB2     SYSTEMS                                  ADMINTTM T    N      2014-08-11 11:28:13.999975 2014-08-11 11:28:14.672304 2014-08-11 11:28:15.570431 2020-08-09 15:02:55.148812        7      19        16         0       0       1        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     SYSTEMSINFO                              ADMINTTM T    N      2014-08-11 11:28:37.576125 2015-10-21 07:03:43.760939 2016-08-24 12:59:01.712889 2020-08-09 15:30:24.128382       15      20        16     50627     599     622        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     SYSTEMSINFOBEFORE                        ADMINTTM T    N      2014-08-11 11:28:59.850372 2014-08-11 11:29:10.734224 2014-08-11 11:29:20.074522 2020-08-12 02:48:19.896021       16      21        16     50629    1995    1995        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     SYSTEMSINFOSUMMARY                       ADMINTTM T    N      2014-08-11 11:29:50.609194 2014-08-11 11:29:51.598343 2014-08-11 11:29:53.299503 2020-08-09 15:51:11.052123       14     256        16       938      34      34        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ok ADMINDB2     TABLES                                   ADMINTTM T    N      2014-08-11 11:30:23.928862 2015-10-21 07:03:48.992725 2016-08-24 12:59:01.631653 2020-08-09 15:31:55.807832        9     257        16   3781082   37852   38747        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2020-08-08 R        NULL
 ok ADMINDB2     TABLESINFO                               ADMINTTM T    N      2015-10-21 08:02:05.531905 2015-10-21 09:40:12.78518  2015-10-22 13:40:09.954237 2020-08-09 17:02:49.250187       21       4        25 133844488 1617877 1651020        0 TBS_TABLESINFO     TBS_TABLESINFO_I   NULL          B           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     TABLESPACES                              ADMINTTM T    N      2014-10-21 10:33:46.286111 2015-10-21 07:03:49.076534 2016-08-24 12:59:01.625145 2020-08-09 15:59:45.217044       16       2        18   9655741  101896  102231        0 ADMINDB2TBS5       NULL               NULL          R           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     TABLESPARTINFO                           ADMINTTM T    N      2014-10-22 16:49:18.599307 2015-10-21 07:03:44.130315 2015-10-22 13:40:09.947331 2020-08-09 16:35:50.504974       22      17        18 179512543 1965217 1965238        0 ADMINDB2TBS5       NULL               NULL          B           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     THRESHOLDS                               ADMINTTM T    N      2020-08-11 12:17:28.107325 2020-08-11 12:17:28.107325 2020-08-11 12:17:28.107325 NULL                             25     146         3        -1      -1      -1       -1 ADMINDB2TBS        NULL               NULL          N           F           NULL                 -1 2020-08-11 R        NULL
 ADMINDB2     TOP_OLD                                  ADMINTTM T    N      2014-10-21 18:00:42.147203 2015-10-21 07:03:43.853991 2016-08-24 12:59:01.72486  2020-08-09 15:02:58.926009       15       7        18         0       0       1        0 ADMINDB2TBS5       NULL               NULL          R           F           NULL                  0 2017-01-27 R        NULL
 ADMINDB2     TOPACCESS_OLD                            ADMINTTM T    N      2014-10-21 10:48:19.329607 2014-10-21 10:48:20.226883 2014-10-21 10:48:23.790574 2020-08-09 15:02:58.95324        11       3        18         0       0       1        0 ADMINDB2TBS5       NULL               NULL          N           F           NULL                  0 2017-01-27 R        NULL
 ADMINDB2     TOPREQUEST                               ADMINTTM T    N      2020-06-30 12:20:30.52318  2020-06-30 12:25:27.684891 2020-06-30 12:25:32.497637 2020-08-09 15:51:14.83379        30       4        37    317657    5145    5147        0 ADMINDB2TBS32KDATA ADMINDB2TBS32KIND  NULL          R           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     VOLUMGROUP                               ADMINTTM T    N      2015-10-27 09:33:54.318942 2015-10-27 09:36:44.917698 2016-08-24 12:59:01.648736 2020-08-09 15:58:58.366863       26       7        30    348562    5350    5634        0 TBS_DB2_DISK       TBS_DB2_DISK_I     NULL          R           F           NULL                  0 2020-08-12 R        NULL
 ADMINDB2     WLM_USAGE                                ADMINTTM T    N      2014-08-18 13:18:54.726749 2015-10-21 07:03:48.852595 2015-10-21 07:03:48.852608 2020-08-12 07:19:58.569169        6     262        16 102209564  497723  499403        0 ADMDB2SMLDATA      ADMDB2SMLINDEX     NULL          R           F           NULL                  0 2020-08-11 R        NULL
 ADMINDB2     WTNUMBER                                 ADMINTTM T    N      2014-10-22 16:46:37.664725 2015-10-21 07:03:44.004899 2015-10-21 07:03:44.004906 2020-08-09 15:03:00.663785        1      15        18   2486047    9955    9956        0 ADMINDB2TBS5       NULL               NULL          R           F           NULL                  0 2016-05-19 R        NULL
 ADMINDB2     WTNUMBER2                                ADMINTTM T    N      2014-10-22 16:48:04.552891 2015-10-21 07:03:44.116523 2015-10-21 07:03:44.116531 2020-08-09 15:03:01.418725        1      16        18   2390491    9975    9976        0 ADMINDB2TBS5       NULL               NULL          R           F           NULL                  0 2016-05-19 R        NULL
 ADMINODS     ODSCONSISTENCY                           ADMINTTM T    N      2011-09-08 12:44:18.264227 2015-10-21 07:03:43.783218 2015-10-21 07:03:43.783222 2020-08-09 15:02:09.433822        7      93         3      2035      14      34        0 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2016-10-10 R        NULL
 ADMINTTM     ACTIVITY_WLMACTIVITY                     ADMINTTM T    N      2017-06-22 09:51:52.199351 2017-06-22 09:51:52.199351 2017-06-22 09:51:52.199351 2020-08-09 15:00:02.129758       93       5        34         0       0       1        0 TP1EVENT           NULL               NULL          R           F           NULL                  0 2020-05-10 R        NULL
 ADMINTTM     ACTIVITYSTMT_WLMACTIVITY                 ADMINTTM T    N      2017-06-22 09:51:52.250423 2017-06-22 09:51:52.250423 2017-06-22 09:51:52.250423 2020-08-09 15:00:02.222315       32       6        34         0       0       1        0 TP1EVENT           NULL               NULL          R           F           NULL                  0 2020-05-10 R        NULL
 ADMINTTM     ACTIVITYVALS_WLMACTIVITY                 ADMINTTM T    N      2017-06-22 09:51:52.297181 2017-06-22 09:51:52.297181 2017-06-22 09:51:52.297181 2020-08-09 15:00:02.253573       12       7        34         0       0       1        0 TP1EVENT           NULL               NULL          R           F           NULL                  0 2019-09-03 R        NULL
 ADMINTTM     AUTOMATATEST                             ADMINTTM T    N      2020-05-19 10:48:57.164236 2020-05-19 10:48:57.164236 2020-05-19 10:48:57.164236 2020-08-09 15:00:02.599378        2       3         7         0       0       1        0 TESTTBS            NULL               NULL          N           F           NULL                  0 2020-06-17 R        NULL
 ADMINTTM     CALAME_SERVICES                          ADMINTTM T    N      2013-10-24 09:59:49.564317 2013-10-24 09:59:49.598989 2013-10-24 09:59:49.598999 2020-08-09 17:05:15.593663        3     106         3     31583     276     276        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     CIRATS                                   ADMINTTM T    N      2010-12-13 17:05:27.560149 2010-12-13 17:05:27.560149 2010-12-15 18:32:46.651285 2020-08-09 15:00:04.418475        4      72         3       462      23      23        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-05-22 R        NULL
 ADMINTTM     CONTROL_WLMACTIVITY                      ADMINTTM T    N      2017-06-22 09:51:52.147432 2017-06-22 09:51:52.147432 2017-06-22 09:51:52.147432 2020-08-09 15:00:04.462516        5       4        34       668      11      11        0 TP1EVENT           NULL               NULL          N           F           NULL                  0 2020-04-07 R        NULL
 ADMINTTM     CONTROL_WLMTHRESH                        ADMINTTM T    N      2017-06-22 09:52:34.831046 2017-06-22 09:52:34.831046 2017-06-22 09:52:34.831046 2020-08-09 15:00:04.476383        5       8        34       506       8       8        0 TP1EVENT           NULL               NULL          N           F           NULL                  0 2020-04-07 R        NULL
 ADMINTTM     CWFP_SERVICES                            ADMINTTM T    N      2015-02-05 14:24:31.476124 2015-02-05 14:24:31.843456 2015-02-05 14:24:31.84347  2020-08-09 17:05:15.979743        4       4         3     16098     154     973        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     DSSASIA_JOBSREF                          ADMINTTM T    N      2013-06-13 12:11:55.869325 2013-06-13 12:11:56.284241 2013-06-13 12:11:56.284266 2020-08-09 15:00:40.4437         15      83         3        66       3       3        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-01-25 R        NULL
 ADMINTTM     DSSCSMSGINFO                             ADMINTTM T    N      2010-11-16 10:37:46.527233 2010-11-16 10:37:46.646729 2010-11-16 10:37:46.646748 2020-08-09 15:00:40.46563        31      70         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-05-22 R        NULL
 ADMINTTM     DSSJOBSINABEND                           ADMINTTM V    N      2013-03-12 14:28:14.114602 2013-03-12 14:28:14.114602 2014-11-06 12:53:15.731577 NULL                              9       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     DSSJOBSSTATUS                            ADMINTTM V    N      2017-11-04 17:55:32.294211 2017-11-04 17:55:32.294211 2017-11-04 17:55:32.294211 NULL                             12       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     DSSJOBSSTATUS_HIST                       ADMINTTM V    N      2015-02-06 16:51:02.225865 2015-02-06 16:51:02.225865 2015-02-06 16:51:02.225865 NULL                             11       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     DSSJOBSSTATUS_TWOPLANS                   ADMINTTM V    N      2018-03-19 17:25:03.779485 2018-03-19 17:25:03.779485 2018-03-19 17:25:03.779485 NULL                             12       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     DST_SCHED                                ADMINTTM T    N      2017-10-27 15:30:58.926691 2017-10-27 15:31:08.018494 2017-10-27 15:31:08.018498 2020-08-09 15:00:40.49475         6      63         3       412       8       8        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-01-28 R        NULL
 ADMINTTM     DUM4ESSBASELSNR                          ADMINTTM T    N      2015-06-09 13:31:07.826164 2015-06-09 13:31:08.009385 2015-06-09 13:31:08.009389 2020-08-09 15:51:55.93562         3      13         3    222592    1938    3110        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     DWH_NB_FILES_IN_NFS                      ADMINTTM T    N      2014-11-06 12:42:01.682902 2015-10-21 07:03:44.337257 2016-08-24 12:59:01.741551 2020-08-09 15:58:56.194405        4      21        18   5912355   34995   79035        0 ADMINDB2TBS5       NULL               NULL          R           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     DWH_NFS_LIST                             ADMINTTM T    N      2014-07-08 14:14:46.940942 2014-07-08 14:14:46.955682 2014-07-08 14:14:46.955704 2020-08-09 15:00:40.535453        3      30         3        98       2       2        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     DWH_RUNS_REF                             ADMINTTM T    N      2017-12-21 11:27:39.154415 2017-12-21 11:27:39.257816 2017-12-21 11:27:39.25782  2020-08-09 15:51:56.088967        6      67         3      2044      36      36        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-09-06 R        NULL
 ADMINTTM     DWH_RUNS_REF_TEST                        ADMINTTM T    N      2017-12-17 18:40:26.272308 2017-12-17 18:40:26.272308 2017-12-17 18:40:26.272308 2020-08-09 15:00:40.586052        6      76         3      2015      36      36        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-05-22 R        NULL
 ADMINTTM     DWH_TRANSPORTS                           ADMINTTM T    N      2017-08-07 15:54:15.03296  2017-08-07 15:54:15.03296  2017-08-07 15:54:15.03296  2020-08-09 15:00:40.597502       10      55         3        25       3       3        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-03-26 R        NULL
 ADMINTTM     DWHDBBACKUPS                             ADMINTTM T    N      2015-04-10 12:50:32.0117   2017-11-20 12:46:08.294411 2017-11-20 12:46:08.294418 2020-08-09 15:29:55.174937        9       5         3     23213     608    2569        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     DWHDBBACKUPS_TEST                        ADMINTTM T    N      2020-01-06 08:51:29.252919 2020-01-06 12:03:23.420253 2020-01-06 12:03:23.420257 2020-08-09 15:00:40.615361        9     108         3       899      42      42        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     DWHFILESLIST                             ADMINTTM V    N      2015-06-12 14:34:34.118112 2015-06-12 14:34:34.118112 2020-08-11 17:17:21.771741 NULL                              3       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     DWHFILESLIST_2018_07                     ADMINTTM T    N      2018-02-07 15:28:05.8655   2018-02-07 15:28:05.8655   2018-02-07 15:28:05.8655   2020-08-09 15:01:14.638746        3      86         3         0       0  321986        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-10-11 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB031                    ADMINTTM T    N      2020-08-11 17:17:21.860847 2020-08-11 17:17:21.860847 2020-08-11 17:17:21.860847 NULL                              3      29         3        -1      -1      -1       -1 ADMINDB2TBS        NULL               NULL          N           F           NULL                 -1 2020-08-11 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB099                    ADMINTTM T    N      2020-08-11 17:17:05.903208 2020-08-11 17:17:05.903208 2020-08-11 17:17:05.903208 NULL                              3      17         3        -1      -1      -1       -1 ADMINDB2TBS        NULL               NULL          N           F           NULL                 -1 2020-08-11 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB101                    ADMINTTM T    N      2020-03-11 17:17:14.25164  2020-03-11 17:17:14.25164  2020-03-11 17:17:14.25164  2020-08-09 15:01:14.871967        3      18         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB102                    ADMINTTM T    N      2020-04-08 17:17:20.738394 2020-04-08 17:17:20.738394 2020-04-08 17:17:20.738394 2020-08-09 15:01:14.88802         3      20         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB104                    ADMINTTM T    N      2020-04-06 17:17:12.700253 2020-04-06 17:17:12.700253 2020-04-06 17:17:12.700253 2020-08-09 15:01:14.895672        3      10         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB107                    ADMINTTM T    N      2019-02-27 17:17:11.511875 2019-02-27 17:17:11.511875 2019-02-27 17:17:11.511875 2020-08-09 15:01:23.355635        3      25         3    707935   47683   47683        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB108                    ADMINTTM T    N      2016-09-11 17:17:13.940093 2016-09-11 17:17:13.940093 2016-09-11 17:17:13.940093 2020-08-09 15:01:23.365575        3      15         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB109                    ADMINTTM T    N      2016-09-12 17:17:04.499201 2016-09-12 17:17:04.499201 2016-09-12 17:17:04.499201 2020-08-09 15:01:23.372416        3      22         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB110                    ADMINTTM T    N      2020-08-11 17:17:15.293369 2020-08-11 17:17:15.293369 2020-08-11 17:17:15.293369 NULL                              3       9         3        -1      -1      -1       -1 ADMINDB2TBS        NULL               NULL          N           F           NULL                 -1 0001-01-01 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB113                    ADMINTTM T    N      2016-04-06 17:17:11.685304 2016-08-18 13:01:39.237612 2016-08-18 13:01:39.237629 2020-08-09 15:01:29.492053        3      21         3         0       0      21        0 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB114                    ADMINTTM T    N      2020-04-06 17:17:15.085574 2020-04-06 17:17:15.085574 2020-04-06 17:17:15.085574 2020-08-09 15:01:29.500614        3       3         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB115                    ADMINTTM T    N      2020-04-06 17:17:10.291083 2020-04-06 17:17:10.291083 2020-04-06 17:17:10.291083 2020-08-09 15:01:29.509538        3      26         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB304                    ADMINTTM T    N      2020-08-11 17:17:16.388791 2020-08-11 17:17:16.388791 2020-08-11 17:17:16.388791 NULL                              3      27         3        -1      -1      -1       -1 ADMINDB2TBS        NULL               NULL          N           F           NULL                 -1 2020-08-11 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB305                    ADMINTTM T    N      2019-10-14 17:17:14.547443 2019-10-14 17:17:14.547443 2019-10-14 17:17:14.547443 2020-08-09 15:01:55.034197        3      16         3   1889046   96035   96035        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB307                    ADMINTTM T    N      2019-10-14 17:17:17.465814 2019-10-14 17:17:17.465814 2019-10-14 17:17:17.465814 2020-08-09 15:01:57.757789        3      19         3    500521   26787   26787        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     DWHFILESLIST_UEDCB308                    ADMINTTM T    N      2020-08-11 17:17:12.505067 2020-08-11 17:17:12.505067 2020-08-11 17:17:12.505067 NULL                              3      24         3        -1      -1      -1       -1 ADMINDB2TBS        NULL               NULL          N           F           NULL                 -1 0001-01-01 R        NULL
 ADMINTTM     DWHSCRIPTS                               ADMINTTM T    N      2016-01-29 09:10:19.961294 2016-01-29 09:10:19.997565 2016-01-29 09:10:19.997569 2020-08-09 15:30:24.268799       12       7         3      2513     148     148        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     DWHTSMBACKUPS                            ADMINTTM T    N      2014-02-20 17:24:26.278354 2019-11-28 10:49:21.428133 2019-11-28 10:49:21.428138 2020-08-09 15:50:18.597208        6     107         3      7745     119     119        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     DWHTSMBACKUPS_BKUP_2019                  ADMINTTM T    N      2019-11-28 10:45:09.026134 2019-11-28 10:45:09.026134 2019-11-28 10:45:09.026134 2020-08-09 15:01:57.7914          5      89         3      6725      82      82        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-11-28 R        NULL
 ADMINTTM     DWHTSMBACKUPS_TEST                       ADMINTTM T    N      2019-10-10 09:08:35.785287 2019-12-16 12:24:55.546474 2019-12-16 12:24:55.54648  2020-08-09 15:01:57.812165        7      53         3      1204      22      22        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     DWHTSMBACKUPS_TEST1                      ADMINTTM T    N      2019-11-27 13:22:29.930073 2019-12-18 11:19:27.368606 2019-12-18 11:19:27.36861  2020-08-09 15:01:57.822648        7      87         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-12-18 R        NULL
 ADMINTTM     DWHTWSJOBS_WITH_JOBID                    ADMINTTM T    N      2014-11-06 09:26:52.521881 2015-10-21 07:03:44.147601 2015-10-21 07:03:44.147631 2020-08-09 16:12:46.95673        14      18        18  46746450  734315  734564   151110 ADMINDB2TBS5       NULL               NULL          R           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     DWHTWSJOBS_WITHOUT_JOBID                 ADMINTTM T    N      2014-11-06 12:39:58.088731 2015-10-21 07:03:44.176216 2015-10-21 07:03:44.176226 2020-08-09 15:50:16.689026       14      20        18   2413245   23555   23601        5 ADMINDB2TBS5       NULL               NULL          R           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     EAS_SERVICES                             ADMINTTM T    N      2012-10-18 09:38:26.056524 2012-10-18 09:38:26.072979 2012-10-18 09:38:26.072984 2020-08-09 15:51:57.358575       11     123         3     35620     595     595        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-05-22 R        NULL
 ADMINTTM     ESSBASE_STATE                            ADMINTTM T    N      2012-10-17 18:04:37.206227 2012-10-17 18:04:37.429646 2012-10-17 18:04:37.429667 2020-08-09 15:52:45.465639        4     122         3     50618     583     583        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-08-12 R        NULL
 ADMINTTM     JD_ODSDSS_STATUS                         ADMINTTM T    N      2012-09-18 11:49:15.469415 2012-09-18 11:49:15.469415 2012-10-19 07:52:46.230479 2020-08-09 15:01:59.65766         4     111         3         4       1       6        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-05-02 R        NULL
 ADMINTTM     JD_ODSDSS_STATUS_TMP                     ADMINTTM T    N      2012-09-19 14:37:09.454586 2012-09-19 14:37:09.454586 2012-10-19 07:52:25.678691 2020-08-09 15:01:59.670307        4     113         3         4       1       2        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2015-09-16 R        NULL
 ADMINTTM     KPIS_JOBS_ABOVE_AVG_PLUS_30_MIN          ADMINTTM T    N      2013-07-16 15:04:07.924605 2015-03-10 11:04:48.948991 2015-03-10 11:04:48.949025 2020-08-12 03:37:49.405573        4      90         3     67920     926    1267        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     KPIS_JOBS_ABOVE_TWO_HOURS                ADMINTTM T    N      2013-02-11 14:07:11.489195 2015-03-10 11:05:28.546635 2015-03-10 11:05:28.546644 2020-08-12 03:36:21.076177        4     132         3    155723    2046    2097        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     KPIS_JOBS_AVG_PLUS_30_MIN                ADMINTTM T    N      2013-07-16 14:38:10.95335  2015-03-10 11:05:46.318528 2015-03-10 11:05:46.318563 2020-08-09 15:01:59.754666        2      85         3         6       1       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     KPIS_JOBS_FSUCC                          ADMINTTM T    N      2013-02-11 14:07:11.351624 2015-03-10 11:05:53.747899 2015-03-10 11:05:53.747941 2020-08-12 03:35:18.490445        3     130         3     14376     190     199        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     KPIS_JOBS_RERUN                          ADMINTTM T    N      2013-02-11 14:07:11.432581 2015-03-10 11:06:00.97689  2015-03-10 11:06:00.976898 2020-08-12 03:35:59.341735        4     131         3    139098    1827    1848        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     KPIS_NB_JOBS_ABEND_BY_CPU                ADMINTTM T    N      2013-02-11 14:07:11.598528 2013-02-11 14:07:11.598528 2013-02-11 14:07:11.642654 2020-08-12 03:37:04.493623        3     134         3     41887     335     336        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     KPIS_NB_JOBS_ABOVE_2H_BY_CPU             ADMINTTM T    N      2013-02-11 14:07:11.78578  2013-02-11 14:07:11.78578  2013-02-11 14:07:11.820987 2020-08-12 03:37:26.746088        3     137         3     37059     301     309        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     KPIS_NB_JOBS_FSUCC_BY_CPU                ADMINTTM T    N      2013-02-11 14:07:11.667885 2013-02-11 14:07:11.667885 2013-02-11 14:07:11.702346 2020-08-12 03:37:04.807162        3     135         3      2690      25      25        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     KPIS_NB_JOBS_RERUN_BY_CPU                ADMINTTM T    N      2013-02-11 14:07:11.725128 2013-02-11 14:07:11.725128 2013-02-11 14:07:11.759596 2020-08-12 03:37:05.164483        3     136         3     31186     254     265        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     KPIS_NB_JOBS_RUN_BY_CPU                  ADMINTTM T    N      2013-02-11 14:07:11.543299 2018-08-31 15:10:06.668189 2018-08-31 15:10:06.668199 2020-08-12 03:36:42.706484        3     133         3    125044    1066    1077        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     KPIS_NB_JOBS_RUN_BY_CPU_BKUP             ADMINTTM T    N      2018-08-31 15:07:32.142007 2018-08-31 15:07:32.142007 2018-08-31 15:07:32.142007 2020-08-09 15:01:59.805761        3     125         3     54950     439     439        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-08-31 R        NULL
 ADMINTTM     KPIS_NUMBERS_BY_CPU                      ADMINTTM T    N      2013-02-11 14:07:11.845184 2018-08-31 15:47:01.109172 2018-08-31 15:47:01.109175 2020-08-12 03:37:49.918955        7     138         3    125044    1440    1467        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     KPIS_NUMBERS_BY_CPU_BKUP                 ADMINTTM T    N      2018-08-31 15:45:18.6996   2018-08-31 15:45:18.6996   2018-08-31 15:45:18.6996   2020-08-09 15:01:59.885899        7     140         3     54949     604     604        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-08-31 R        NULL
 ADMINTTM     LINKDB2FILE                              ADMINTTM T    N      2006-07-17 13:10:59.53044  2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 15:02:00.195095        2      23         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-04-10 R        NULL
 ADMINTTM     LPAR_WTS                                 DSS      V    N      2012-07-10 15:48:17.42113  2012-07-10 15:48:17.42113  2019-07-18 07:22:20.238074 NULL                              9       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     MSTR_MEMORY_MONITOR                      ADMINTTM T    N      2014-07-25 15:09:07.592855 2014-07-25 15:09:07.693447 2014-07-25 15:09:07.693465 2020-08-09 15:02:01.428451        5     147         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2016-06-08 R        NULL
 ADMINTTM     MSTR_SERVICES                            ADMINTTM T    N      2012-10-17 09:46:39.788495 2015-10-21 07:03:44.257442 2015-10-21 07:03:44.257455 2020-08-09 15:02:05.582066       15     121         3         0       0    3194        0 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     MSTR_SERVICES_2018_07                    ADMINTTM T    N      2018-02-07 15:26:08.465431 2018-02-07 15:26:08.465431 2018-02-07 15:26:08.465431 2020-08-09 15:02:09.334241       15      79         3    324035    6693   38817        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-02-09 R        NULL
 ADMINTTM     NECTO_SERVICES                           ADMINTTM T    N      2015-03-24 16:24:39.510009 2015-03-24 16:24:39.544361 2015-03-24 16:24:39.544369 2020-08-09 17:02:51.606843        6       6         3     32763     362     362        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     ODSDSSCBU                                ADMINTTM T    N      2012-05-08 00:40:30.473817 2012-05-08 00:40:30.473817 2018-07-12 10:35:12.40167  2020-08-09 15:02:09.44484         6     104         3        67       2       2        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     ODSDSSJOBSRUNTIME                        ADMINTTM V    N      2013-05-15 16:51:09.510783 2013-05-15 16:51:09.510783 2018-12-03 17:29:03.079232 NULL                             17       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     ODSDSSTWSJOBS                            ADMINTTM V    N      2013-03-06 18:47:39.817595 2013-03-06 18:47:39.817595 2014-11-06 12:42:04.803546 NULL                             14       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     ODSDSSTWSJOBS_NEW                        ADMINTTM V    N      2018-06-08 14:32:59.422759 2018-06-08 14:32:59.422759 2018-11-01 21:15:21.394524 NULL                             14       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     ODSDSSTWSJOBSREFERENCES                  ADMINTTM T    N      2012-08-02 15:05:29.983185 2012-08-02 15:05:30.013337 2014-03-27 13:37:46.697739 2020-08-09 15:51:14.973725       15      95         3      4005     163     163        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     ODSDSSTWSSTREAMS                         ADMINTTM T    N      2013-03-06 10:38:10.423261 2015-10-21 07:03:44.318685 2015-10-21 07:03:44.318702 2020-08-09 15:52:44.850811        7      92         3   6714350   75548   76072    13836 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     PARAMETER_FILES                          ADMINTTM T    N      2012-10-22 14:48:55.49577  2016-08-18 12:57:12.023661 2016-08-18 12:57:12.023685 2020-08-09 15:51:57.194429        5     124         3      1619      76     378       13 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2020-08-09 R        NULL
 ADMINTTM     PARAMETER_FILES_2018_07                  ADMINTTM T    N      2018-02-07 15:27:13.722688 2018-02-07 15:27:13.722688 2018-02-07 15:27:13.722688 2020-08-09 15:02:09.602984        5      80         3      5136     476    1007        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-02-09 R        NULL
 ADMINTTM     PARAMETER_FILES_TEST                     ADMINTTM T    N      2018-01-30 16:02:47.416969 2018-01-30 16:02:47.416969 2018-01-30 16:02:47.416969 2020-08-09 15:02:09.839097        5      77         3      5460     469    1005        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-02-09 R        NULL
 ADMINTTM     PARAMETER_FILES_TEST12                   ADMINTTM T    N      2018-01-30 16:05:05.300894 2018-01-30 16:05:05.300894 2018-01-30 16:05:05.300894 2020-08-09 15:02:10.451393        5      78         3      5460     461    1005        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-02-09 R        NULL
 ADMINTTM     REHEARSAL_ODSDSSTWSJOBS                  ADMINTTM T    N      2012-02-23 09:27:14.846056 2015-10-21 07:03:49.155803 2015-10-21 07:03:49.155815 2020-08-09 15:02:11.150161       11      96         3     60471     520     539        0 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2019-05-02 R        NULL
 ADMINTTM     REHEARSAL_ODSDSSTWSSTREAMS               ADMINTTM T    N      2012-05-31 08:54:22.313715 2012-05-31 08:54:22.445614 2012-05-31 08:54:22.445624 2020-08-09 15:52:03.999359        6      97         3     19370     422     422        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2017-12-22 R        NULL
 ADMINTTM     REP_SESS_LOG_IBM_8A                      ADMINTTM N    N      2011-06-08 09:00:33.996435 2011-06-08 09:00:33.996435 2012-11-15 15:55:52.489669 0002-11-30 00:00:00.0            27  -32768        -3        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     REP_SESS_LOG_IBM_8B                      ADMINTTM N    N      2011-06-08 09:00:34.174658 2011-06-08 09:00:34.174658 2012-11-15 15:55:52.508089 0002-11-30 00:00:00.0            27  -32767        -3        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     REPORT_WLM_TASK                          ADMINTTM T    N      2015-06-09 09:24:55.870609 2015-06-09 09:24:55.870609 2015-06-09 09:24:55.870609 2020-08-09 15:02:11.175785        6      11         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-05-22 R        NULL
 ADMINTTM     REPOSITORIES_BACKUPS                     ADMINTTM T    N      2012-10-16 13:36:36.589019 2012-10-16 13:36:36.628454 2012-10-16 13:36:36.628461 2020-08-09 15:02:11.711224        4     120         3         0       0     170        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     SESSLOG                                  ADMINTTM T    N      2015-10-20 12:10:12.034979 2016-11-02 14:22:43.610913 2016-11-02 14:22:43.610916 2020-08-11 16:28:11.917891       63       4        27  43911404  245831  246326        0 TBS_SESSLOG        TBS_SESSLOG_I      TBS_SESSLOG_L R           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     SESSLOGDIRINFO                           ADMINTTM T    N      2011-08-26 11:56:39.666561 2015-10-21 07:03:43.745765 2015-10-21 07:03:43.745771 2020-08-09 15:02:11.771778        3      88         3         9       1       3        0 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2019-05-23 R        NULL
 ADMINTTM     SESSLOGV1                                ADMINTTM T    N      2011-05-17 12:42:55.34089  2015-10-21 07:03:49.200387 2015-10-21 07:03:49.200405 2020-08-09 15:02:16.763128       49      81         3    868791   34115   34136        0 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2020-02-17 R        NULL
 ADMINTTM     SLT_MONITORING                           ADMINTTM T    N      2013-06-14 14:31:50.124494 2016-08-24 12:25:08.543878 2016-08-24 12:25:08.543882 2020-08-12 00:43:23.966247       16      40         3     39985    1022    1384        0 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     SQL_SERVICES                             ADMINTTM T    N      2017-11-08 17:26:40.304365 2017-11-08 17:26:40.304365 2017-11-08 17:26:40.304365 2020-08-09 15:02:18.236745       10      36         3    938891    5897    9421        0 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     SQL_SERVICES_BKC1_1                      ADMINTTM T    N      2017-11-08 17:08:47.536446 2017-11-08 17:08:47.536446 2017-11-08 17:08:47.536446 2020-08-09 15:02:18.250502       10      71         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2017-11-08 R        NULL
 ADMINTTM     SQL_SERVICES_BKCP                        ADMINTTM T    N      2017-11-08 16:11:13.972929 2017-11-08 16:11:13.972929 2017-11-08 16:11:13.972929 2020-08-09 15:02:19.985895       10      69         3   1426948   22486   22486        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2017-11-08 R        NULL
 ADMINTTM     STEF                                     ADMINTTM T    N      2008-03-31 11:44:00.242097 2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 15:02:52.820976        2      14         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-03-26 R        NULL
 ADMINTTM     T_KPIS_NB_JOBS_RUN_BY_CPU                ADMINTTM T    N      2018-08-31 14:46:06.588134 2018-08-31 14:48:01.609427 2018-08-31 14:48:01.60943  2020-08-09 15:02:55.872833        3     119         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-01-28 R        NULL
 ADMINTTM     TEST                                     ADMINTTM T    N      2018-02-23 10:41:48.401971 2018-02-23 10:41:48.782698 2018-02-23 10:41:48.782703 2020-08-09 15:29:54.317312       12      99         3     14913     440     440        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-02-23 R        NULL
 ADMINTTM     TEST_DWHDBBACKUPS                        ADMINTTM T    N      2017-09-21 14:36:32.734161 2017-09-21 15:12:16.168369 2017-09-21 15:12:16.168373 2020-08-09 15:02:58.349779        9      60         3        36       2       2        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-05-18 R        NULL
 ADMINTTM     TEST_NEW                                 ADMINTTM T    N      2018-02-21 15:07:15.45543  2018-02-21 15:07:15.752554 2018-02-21 15:07:15.752558 2020-08-09 15:02:58.403796        5      98         3     31856     471     471        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-02-21 R        NULL
 ADMINTTM     TEST_TWS_DWH_RUNS_REF                    ADMINTTM T    N      2020-04-06 12:23:08.550547 2020-04-06 12:23:08.550547 2020-04-06 12:23:08.550547 2020-08-09 15:02:58.49867        13     141         3      1664      72      74       27 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-04-07 R        NULL
 ADMINTTM     TEST_TWSJOBSDEFINITIONS                  ADMINTTM T    N      2017-10-03 05:18:26.787135 2017-10-03 05:18:26.787135 2017-10-03 05:18:26.787135 2020-08-09 15:02:58.653211        9      61         3     27566    1369    1369        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-01-12 R        NULL
 ADMINTTM     TEST_WEDCB559_DWHDBBACKUPS               ADMINTTM T    N      2018-03-07 14:10:14.358123 2018-03-07 14:10:14.358123 2018-03-07 14:10:14.358123 2020-08-09 15:02:58.677377        9     103         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-01-06 R        NULL
 ADMINTTM     TESTDSSJOBSSTATUS                        ADMINTTM V    N      2016-07-26 15:50:56.643288 2016-07-26 15:50:56.643288 2016-07-26 15:50:56.643288 NULL                             12       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     TESTDWHTSMBACKUPS                        ADMINTTM T    N      2016-08-26 12:38:34.753684 2016-08-29 11:43:35.589598 2016-08-29 11:43:35.589602 2020-08-09 15:02:58.695816        5      42         3         1       1       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2016-08-29 R        NULL
 ADMINTTM     TESTDWHTWSJOBS_JOBID                     ADMINTTM T    N      2016-10-14 14:32:06.980397 2016-10-14 14:32:06.980397 2016-10-14 14:32:06.980397 2020-08-09 15:02:58.713655       14      50         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2018-03-05 R        NULL
 ADMINTTM     TESTEDTJOBS                              ADMINTTM V    N      2016-10-28 13:24:36.593051 2016-10-28 13:24:36.593051 2016-10-28 13:24:36.593051 NULL                             12       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     TESTINGDATATYPE                          ADMINTTM T    N      2019-01-25 14:45:07.853604 2019-01-25 14:46:44.193974 2019-01-25 14:46:44.193979 2020-08-09 15:02:58.740068       10      34         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 0001-01-01 R        NULL
 ADMINTTM     TESTINGDWH1                              ADMINTTM T    N      2016-02-22 12:39:50.038495 2016-02-23 12:25:25.187379 2016-02-23 12:25:25.187384 2020-08-09 16:47:21.625297        7      37         3      2276      63      63        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2016-02-23 R        NULL
 ADMINTTM     TESTJOBSINSTREAMS                        ADMINTTM T    N      2017-09-11 17:28:29.368551 2017-10-04 14:27:26.962082 2017-10-04 14:27:26.962092 2020-08-09 15:51:54.699233        7      59         3     30997     797     797        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-05-22 R        NULL
 ADMINTTM     TESTSTREAMSDEFINITIONS                   ADMINTTM T    N      2017-09-11 17:28:00.646245 2017-10-04 14:25:30.116251 2017-10-04 14:25:30.116256 2020-08-09 15:51:11.609853       13      58         3     14550     438     438        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-05-22 R        NULL
 ADMINTTM     THRESHOLDVIOLATIONS_WLMTHRESH            ADMINTTM T    N      2017-06-22 09:52:34.848763 2017-06-22 09:52:34.848763 2017-06-22 09:52:34.848763 2020-08-09 15:02:58.758286       32       9        34         0       0       1        0 TP1EVENT           NULL               NULL          R           F           NULL                  0 2019-05-22 R        NULL
 ADMINTTM     TIME24H                                  ADMINTTM T    N      2014-04-15 09:17:21.247704 2014-04-15 09:17:21.247704 2014-04-15 09:17:21.247704 2020-08-09 15:02:58.808286        1     116         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-01-28 R        NULL
 ADMINTTM     TMP_BIF_SCHEDULING                       ADMINTTM T    N      2012-04-12 12:28:44.588277 2012-04-12 12:28:44.588277 2012-04-12 12:28:44.588277 2020-08-09 15:02:58.9038          3     102         3        30       1       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-05-22 R        NULL
 ADMINTTM     TWS_BICPUS                               ADMINTTM T    N      2018-06-14 16:53:31.753199 2018-06-14 16:53:32.975235 2018-06-14 16:53:32.975238 2020-08-12 06:58:26.220234        3     112         3       125       2       2        2 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        TWS Systems (or CPUs) used for BI batch loading purposes
 ADMINTTM     TWS_CALENDARS                            ADMINTTM T    N      2018-06-11 17:31:20.646647 2018-06-11 17:31:21.802854 2018-06-11 17:31:21.802857 2020-08-12 06:58:26.065119        6      44         3       478      22      22        5 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        TWS masterdata of calendars by Master with denormalized days
 ADMINTTM     TWS_CALENDARS_DAYS                       ADMINTTM T    N      2018-06-11 18:19:33.808108 2018-06-11 18:19:35.426249 2018-06-11 18:19:35.426255 2020-08-12 06:58:26.659177        5      45         3    150563    2615    2615        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        TWS masterdata of calendars by Master with normalized days
 ADMINTTM     TWS_CALENDARS_NEW                        ADMINTTM T    N      2018-02-26 08:30:56.684157 2018-02-26 08:30:59.861603 2018-02-26 08:30:59.861609 2020-08-09 15:02:59.031471        3     100         3       387      10      10        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-09-02 R        NULL
 ADMINTTM     TWS_CONTROLRUN_JOBS                      ADMINTTM T    N      2017-07-31 16:35:42.750817 2017-07-31 16:35:42.750817 2017-07-31 16:35:42.750817 2020-08-09 15:02:59.050158        3      54         3       685       9       9        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-05-22 R        NULL
 ADMINTTM     TWS_CPU_HUB                              ADMINTTM T    N      2017-10-31 11:35:49.588505 2017-10-31 11:35:49.588505 2017-11-02 12:22:43.777774 2020-08-09 15:02:59.066728        2      64         3        73       1       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-05-26 R        NULL
 ADMINTTM     TWS_CURRENT_PLAN                         ADMINTTM T    N      2013-03-03 01:50:50.004074 2013-03-03 01:50:50.115057 2013-03-03 01:50:50.115063 2020-08-11 18:28:31.004683        3     139         3         3       1       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     TWS_DSSJOBSINABEND                       ADMINTTM T    N      2018-06-13 14:24:13.811045 2018-06-13 23:58:43.923767 2018-06-13 23:58:43.923772 2020-08-11 16:23:30.989982       11      48         3     10599     380     380        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        Status of JOBs in ABEND during last 4 batch plans
 ADMINTTM     TWS_DSSJOBSINABEND_HIST                  ADMINTTM T    N      2018-06-13 23:50:39.905146 2018-06-13 23:50:41.393075 2018-06-13 23:50:41.393078 2020-08-09 15:29:54.191529       11     101         3  14694918  527050  527053        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-10 R        Status of JOBs in ABEND before last 4  batch plans
 ADMINTTM     TWS_DSSJOBSINABEND_V                     ADMINTTM V    N      2019-05-21 10:21:10.735914 2019-05-21 10:21:10.735914 2019-05-21 10:21:10.735914 NULL                              9       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     TWS_DSSJOBSSTATUS                        ADMINTTM T    N      2018-06-13 14:24:28.940338 2018-06-14 12:51:19.978055 2018-06-14 12:51:19.978064 2020-08-12 09:03:30.869277       13      91         3   1171896   15874   15957    12938 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2020-08-11 R        Status of JOBs during last 4 batch plans
 ADMINTTM     TWS_DSSJOBSSTATUS_EXEC                   ADMINTTM T    N      2019-02-11 13:28:18.934641 2019-02-11 13:28:18.934641 2019-02-11 13:28:18.934641 2020-08-09 15:02:59.099425       13      52         3      1033      41      41        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-05-26 R        NULL
 ADMINTTM     TWS_DSSJOBSSTATUS_HIST                   ADMINTTM T    N      2018-06-13 23:50:24.395821 2018-07-18 13:37:21.547238 2018-07-18 13:37:21.547243 2020-08-11 12:38:44.565388       13      49         3 309748053 4575169 4575206        0 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2020-08-11 R        Status of JOBs before last 4  batch plans
 ADMINTTM     TWS_DSSJOBSSTATUS_NOTCLOSED_V            ADMINTTM V    N      2018-06-15 09:11:17.311788 2018-06-15 09:11:17.311788 2018-06-15 09:11:17.311788 NULL                             12       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        Status of JOBs running when Batch Plan is refreshed pending to be completed STATE and END_TIME
 ADMINTTM     TWS_DSSJOBSSTATUS_V                      ADMINTTM V    N      2019-05-21 10:21:04.761162 2019-05-21 10:21:04.761162 2019-05-21 10:21:04.761162 NULL                             12       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     TWS_DWH_RUNS                             ADMINTTM T    N      2018-08-16 13:25:19.154935 2018-08-16 13:26:55.395124 2018-08-16 13:26:55.395128 2020-08-09 15:02:59.125505       10     118         3      1067      37      37        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-06-11 R        NULL
 ADMINTTM     TWS_DWH_RUNS_REF                         ADMINTTM T    N      2018-08-21 15:35:24.802497 2018-08-21 15:35:24.802497 2018-08-21 15:35:24.802497 2020-08-09 15:02:59.158689       13     114         3       901      39     148       26 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     TWS_DWH_RUNS_REF_BKUP2020                ADMINTTM T    N      2020-04-07 14:33:57.808284 2020-04-07 14:33:57.808284 2020-04-07 14:33:57.808284 2020-08-09 15:02:59.221482       13     145         3      1883      82      82        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-04-07 R        NULL
 ADMINTTM     TWS_GJL_DEPENDENCIES_LEVEL               ADMINTTM T    N      2017-12-16 20:58:20.62766  2017-12-16 20:58:20.62766  2017-12-16 20:58:20.62766  2020-08-09 15:02:59.276124       17      75         3      2895     171     183        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-07-03 R        NULL
 ADMINTTM     TWS_GLOBAL_FORECAST_TIME                 ADMINTTM T    N      2017-11-30 15:31:31.078074 2017-11-30 15:31:31.078074 2017-11-30 15:31:31.078074 2020-08-09 15:02:59.34052        12      66         3     12570     572     572        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-10 R        NULL
 ADMINTTM     TWS_M_INTERNAL_STATUS                    ADMINTTM T    N      2018-06-11 22:32:30.709758 2018-06-11 22:32:32.499587 2018-06-11 22:32:32.499592 2020-08-09 15:02:59.36365         2      47         3        25       1       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        TWS masterdata of internal status codes with description (for jobs)
 ADMINTTM     TWS_M_STATUS                             ADMINTTM T    N      2018-06-11 22:31:52.456937 2018-06-11 22:31:54.206914 2018-06-11 22:31:54.206918 2020-08-09 15:02:59.37611         2      46         3        10       1       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        TWS masterdata of status codes with description (for jobs)
 ADMINTTM     TWS_REF_JOBS_END_TIME                    ADMINTTM V    N      2013-03-06 18:47:45.312839 2013-03-06 18:47:45.312839 2019-05-28 11:10:52.411746 NULL                              8       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     TWS_REF_JOBS_LIST                        ADMINTTM T    N      2017-07-31 15:45:10.388847 2017-11-15 17:00:26.697087 2017-11-15 17:00:26.697092 2020-08-09 15:02:59.395896        8      56         3       180       5       5        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-06-11 R        NULL
 ADMINTTM     TWS_REF_JOBS_LIST_NEW                    ADMINTTM T    N      2018-03-22 16:47:27.042738 2018-03-22 16:47:27.042738 2018-03-22 16:47:27.042738 2020-08-09 15:02:59.417642       12     109         3       184       9       9        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-06-11 R        NULL
 ADMINTTM     TWS_WORKSTATIONS                         ADMINTTM T    N      2018-06-11 15:11:24.406732 2018-06-11 15:11:25.806768 2018-06-11 15:11:25.806772 2020-08-12 06:58:20.236906        9      43         3       448      15      15        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        TWS masterdata of all systems by Master including local time zone
 ADMINTTM     TWSBICPU                                 ADMINTTM T    N      2017-10-20 10:38:10.894893 2017-10-20 10:38:10.914512 2017-10-20 10:38:10.914517 2020-08-09 15:02:59.483747        1      62         3        87       1       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     TWSBICPU_BKUP                            ADMINTTM T    N      2017-12-03 18:51:34.847877 2017-12-03 18:51:34.847877 2017-12-03 18:51:34.847877 2020-08-09 15:02:59.494729        1      74         3        87       1       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     TWSCPU                                   ADMINTTM T    N      2012-07-17 16:07:23.758617 2012-07-17 16:07:23.779459 2012-07-17 16:07:23.779465 2020-08-09 15:02:59.510919        5      94         3         0       0       5        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     TWSGJL                                   ADMINTTM V    N      2018-11-02 10:40:52.184002 2018-11-02 10:40:52.184002 2018-11-02 10:40:52.184002 NULL                             17       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     TWSJOBSDEFINITIONS                       ADMINTTM V    N      2018-12-03 17:24:49.249511 2018-12-03 17:24:49.249511 2018-12-03 17:24:49.249511 NULL                             10       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     TWSJOBSDEFINITIONS_NEW2                  ADMINTTM T    N      2018-10-26 17:01:35.838748 2018-10-26 17:01:36.756549 2018-10-26 17:01:36.756554 2020-08-12 06:58:21.327659       10     144         3     55238    2930    2930        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     TWSJOBSINSTREAMS                         ADMINTTM V    N      2018-12-03 17:34:14.53848  2018-12-03 17:34:14.53848  2018-12-03 17:34:14.53848  NULL                             10       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     TWSJOBSINSTREAMS_NEW2                    ADMINTTM T    N      2018-10-30 11:23:47.598921 2018-10-30 11:23:49.352649 2018-10-30 11:23:49.352652 2020-08-12 06:58:21.629679       10      19        18     60100    1803    1803        0 ADMINDB2TBS5       NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     TWSSTREAMSDEFINITIONS                    ADMINTTM V    N      2018-12-03 17:34:47.003482 2018-12-03 17:34:47.003482 2018-12-03 17:34:47.003482 NULL                             13       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     TWSSTREAMSDEFINITIONS_NEW2               ADMINTTM T    N      2018-10-10 16:55:50.277403 2018-10-10 16:55:52.209326 2018-10-10 16:55:52.20933  2020-08-12 06:58:20.821819       13     143         3     27982     867     867        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     TWSXDEPJOB                               ADMINTTM V    N      2018-12-03 17:35:17.553583 2018-12-03 17:35:17.553583 2018-12-03 17:35:17.553583 NULL                             10       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     TWSXDEPJOB_NEW2                          ADMINTTM T    N      2018-10-30 19:36:39.499719 2018-10-30 19:36:39.592798 2018-10-30 19:36:39.592802 2020-08-12 06:58:21.049729       10      23        18     30981     468     489        0 ADMINDB2TBS5       NULL               NULL          R           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     TWSXFILE                                 ADMINTTM V    N      2018-12-03 17:35:55.770586 2018-12-03 17:35:55.770586 2018-12-03 17:35:55.770586 NULL                              7       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     TWSXFILE_NEW2                            ADMINTTM T    N      2018-10-31 15:31:45.975109 2018-10-31 15:31:46.076469 2018-10-31 15:31:46.076473 2020-08-12 06:58:20.577232        7      25        18      2884     115     115        0 ADMINDB2TBS5       NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 ADMINTTM     TWSXTOKEN                                ADMINTTM T    N      2019-11-04 16:14:35.606808 2019-11-04 16:14:35.679238 2019-11-04 16:14:35.67925  2020-08-12 06:58:20.408621        7       6        18       963      29      29        0 ADMINDB2TBS5       NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 ADMINTTM     V_DWHFILELIST                            ADMINTTM V    N      2015-08-12 09:21:33.761399 2015-08-12 09:21:33.761399 2020-08-11 17:17:21.775681 NULL                             11       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     V_TWSJOBSDEFINITIONS                     ADMINTTM V    N      2013-05-29 10:40:53.825873 2013-05-29 10:40:53.825873 2019-01-30 16:06:49.737932 NULL                             18       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 ADMINTTM     WAT_CBU                                  ADMINTTM T    N      2018-03-27 15:30:49.722155 2018-03-27 15:30:49.722155 2018-03-27 15:30:49.722155 2020-08-09 15:02:59.685681       23     110         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-01-28 R        NULL
 ADMINTTM     WLM_CPU_LIMITS                           ADMINTTM T    N      2013-05-30 09:08:11.676233 2013-05-30 09:08:11.696235 2013-05-30 09:08:11.696256 2020-08-09 15:02:59.715515        5      82         3        18       1       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-01-28 R        NULL
 ARES         F_TLT                                    ADMINTTM A    N      2013-06-20 14:47:34.828036 2013-06-20 14:47:34.828036 2013-06-20 14:47:34.828036 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       F_PUR                                    ADMINTTM A    N      2013-06-20 14:47:34.130247 2013-06-20 14:47:34.130247 2013-06-20 14:47:34.130247 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       F_SAP_SUI                                ADMINTTM A    N      2013-06-20 14:47:34.168594 2013-06-20 14:47:34.168594 2013-06-20 14:47:34.168594 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_CUR_RAT                                ADMINTTM A    N      2013-06-20 14:47:38.22905  2013-06-20 14:47:38.22905  2013-06-20 14:47:38.22905  NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_CUS                                    ADMINTTM A    N      2013-06-20 14:47:38.291154 2013-06-20 14:47:38.291154 2013-06-20 14:47:38.291154 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_CUS_PTR                                ADMINTTM A    N      2013-06-20 14:47:39.197756 2013-06-20 14:47:39.197756 2013-06-20 14:47:39.197756 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_CUS_SAL                                ADMINTTM A    N      2013-06-20 14:47:39.34558  2013-06-20 14:47:39.34558  2013-06-20 14:47:39.34558  NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_DAY                                    ADMINTTM A    N      2013-06-20 14:47:39.692468 2013-06-20 14:47:39.692468 2013-06-20 14:47:39.692468 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_EAN                                    ADMINTTM A    N      2013-06-20 14:47:40.304098 2013-06-20 14:47:40.304098 2013-06-20 14:47:40.304098 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_FVR                                    ADMINTTM A    N      2013-06-20 14:47:40.965887 2013-06-20 14:47:40.965887 2013-06-20 14:47:40.965887 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_ILN                                    ADMINTTM A    N      2013-06-20 14:47:42.254955 2013-06-20 14:47:42.254955 2013-06-20 14:47:42.254955 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_MAT                                    ADMINTTM A    N      2013-06-20 14:47:42.762767 2013-06-20 14:47:42.762767 2013-06-20 14:47:42.762767 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_MAT_GRP_LV1                            ADMINTTM A    N      2013-06-20 14:47:43.15162  2013-06-20 14:47:43.15162  2013-06-20 14:47:43.15162  NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_MAT_GRP_LV2                            ADMINTTM A    N      2013-06-20 14:47:43.204234 2013-06-20 14:47:43.204234 2013-06-20 14:47:43.204234 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_MAT_GRP_LV3                            ADMINTTM A    N      2013-06-20 14:47:43.256158 2013-06-20 14:47:43.256158 2013-06-20 14:47:43.256158 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_MAT_GRP_LV4                            ADMINTTM A    N      2013-06-20 14:47:43.315549 2013-06-20 14:47:43.315549 2013-06-20 14:47:43.315549 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_MAT_MEA                                ADMINTTM A    N      2013-06-20 14:47:43.424298 2013-06-20 14:47:43.424298 2013-06-20 14:47:43.424298 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_MAT_SAL                                ADMINTTM A    N      2013-06-20 14:47:43.719737 2013-06-20 14:47:43.719737 2013-06-20 14:47:43.719737 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_MAT_VAL                                ADMINTTM A    N      2013-06-20 14:47:43.812295 2013-06-20 14:47:43.812295 2013-06-20 14:47:43.812295 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_MTH                                    ADMINTTM A    N      2013-06-20 14:47:44.270285 2013-06-20 14:47:44.270285 2013-06-20 14:47:44.270285 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_PDT_ARE                                ADMINTTM A    N      2013-06-20 14:47:45.14825  2013-06-20 14:47:45.14825  2013-06-20 14:47:45.14825  NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_PDT_BRD                                ADMINTTM A    N      2013-06-20 14:47:45.224433 2013-06-20 14:47:45.224433 2013-06-20 14:47:45.224433 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_PDT_FAM                                ADMINTTM A    N      2013-06-20 14:47:45.304638 2013-06-20 14:47:45.304638 2013-06-20 14:47:45.304638 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_PDT_NAT                                ADMINTTM A    N      2013-06-20 14:47:45.392799 2013-06-20 14:47:45.392799 2013-06-20 14:47:45.392799 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_PDT_SUB_FAM                            ADMINTTM A    N      2013-06-20 14:47:45.455727 2013-06-20 14:47:45.455727 2013-06-20 14:47:45.455727 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_PLT                                    ADMINTTM A    N      2013-06-20 14:47:45.651568 2013-06-20 14:47:45.651568 2013-06-20 14:47:45.651568 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_QTR                                    ADMINTTM A    N      2013-06-20 14:47:46.34669  2013-06-20 14:47:46.34669  2013-06-20 14:47:46.34669  NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_SAL_GRP                                ADMINTTM A    N      2013-06-20 14:47:46.602147 2013-06-20 14:47:46.602147 2013-06-20 14:47:46.602147 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_SAL_OFI                                ADMINTTM A    N      2013-06-20 14:47:46.694468 2013-06-20 14:47:46.694468 2013-06-20 14:47:46.694468 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_SAL_ORG                                ADMINTTM A    N      2013-06-20 14:47:46.827045 2013-06-20 14:47:46.827045 2013-06-20 14:47:46.827045 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_SAL_RGN                                ADMINTTM A    N      2013-06-20 14:47:46.99674  2013-06-20 14:47:46.99674  2013-06-20 14:47:46.99674  NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_SAL_SCT                                ADMINTTM A    N      2013-06-20 14:47:47.0615   2013-06-20 14:47:47.0615   2013-06-20 14:47:47.0615   NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_SAP_SUI                                ADMINTTM A    N      2013-06-20 14:47:47.12616  2013-06-20 14:47:47.12616  2013-06-20 14:47:47.12616  NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_SMT                                    ADMINTTM A    N      2013-06-20 14:47:47.774025 2013-06-20 14:47:47.774025 2013-06-20 14:47:47.774025 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_UMB_BRD                                ADMINTTM A    N      2013-06-20 14:47:49.219065 2013-06-20 14:47:49.219065 2013-06-20 14:47:49.219065 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_UNT                                    ADMINTTM A    N      2013-06-20 14:47:49.295788 2013-06-20 14:47:49.295788 2013-06-20 14:47:49.295788 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_VDR                                    ADMINTTM A    N      2013-06-20 14:47:49.549538 2013-06-20 14:47:49.549538 2013-06-20 14:47:49.549538 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       R_VIS_PLN                                ADMINTTM A    N      2013-06-20 14:47:50.101187 2013-06-20 14:47:50.101187 2013-06-20 14:47:50.101187 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       S_MGN_CT_CURNCY                          ADMINTTM A    N      2013-06-20 14:47:50.708044 2013-06-20 14:47:50.708044 2013-06-20 14:47:50.708044 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       S_MGN_CT_EXRATE                          ADMINTTM A    N      2013-06-20 14:47:50.736387 2013-06-20 14:47:50.736387 2013-06-20 14:47:50.736387 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       S_MGN_CT_EXRATE_TYPE                     ADMINTTM A    N      2013-06-20 14:47:50.770458 2013-06-20 14:47:50.770458 2013-06-20 14:47:50.770458 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       S_MGN_CT_EXRATE_VERSION                  ADMINTTM A    N      2013-06-20 14:47:50.797581 2013-06-20 14:47:50.797581 2013-06-20 14:47:50.797581 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       VF_EMPTORIS_SPENT                        ADMINTTM A    N      2013-06-20 14:47:32.909556 2013-06-20 14:47:32.909556 2013-06-20 14:47:32.909556 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       VF_NIELSEN_PRODUCT                       ADMINTTM A    N      2013-06-20 14:47:40.393703 2013-06-20 14:47:40.393703 2013-06-20 14:47:40.393703 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       VF_NIELSEN_STORE                         ADMINTTM A    N      2013-06-20 14:47:38.301797 2013-06-20 14:47:38.301797 2013-06-20 14:47:38.301797 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 CBISRM       VF_NIELSEN_VISIT_PLAN                    ADMINTTM A    N      2013-06-20 14:47:38.309674 2013-06-20 14:47:38.309674 2013-06-20 14:47:38.309674 NULL                              0       0         0        -1      -1      -1       -1 NULL               NULL               NULL                      F           NULL                 -1 0001-01-01 N        NULL
 COMPTAGER3   COUNTNBRECORD                            ADMINTTM T    N      2012-06-25 08:51:28.649801 2015-10-21 07:03:49.253534 2015-10-21 07:03:49.253544 2020-08-09 16:14:26.822823        8       6        10    178717     952     973        0 COMPTAGER3TBS      NULL               NULL          R           F           NULL                  0 2014-10-24 R        NULL
 COMPTAGER3   COUNTNBTOTAL                             ADMINTTM T    N      2012-06-25 08:51:30.086071 2015-10-21 07:03:49.280002 2015-10-21 07:03:49.280024 2020-08-09 17:02:51.337106        6       7        10      5524      28      47        0 COMPTAGER3TBS      NULL               NULL          R           F           NULL                  0 2014-10-24 R        NULL
 COMPTAGER3   KOKRSLIST                                ADMINTTM T    N      2012-05-23 09:35:16.525004 2015-10-21 07:03:48.807365 2015-10-21 07:03:48.807389 2020-08-09 15:01:59.717404       11       5        10        91       2      13        0 COMPTAGER3TBS      NULL               NULL          R           F           NULL                  0 2014-09-15 R        NULL
 COMPTAGER3   KOKRSLIST26JUNE2014                      ADMINTTM T    N      2014-06-26 09:40:26.742578 2014-06-26 09:40:26.742578 2014-06-26 09:40:26.742578 2020-08-09 15:01:59.739028       11       8        10        66       4       4        0 COMPTAGER3TBS      NULL               NULL          N           F           NULL                  0 2014-06-26 R        NULL
 COMPTAGER3   PALLETBYDAY                              ADMINTTM T    N      2012-05-09 09:36:01.477382 2015-10-21 07:03:43.914254 2015-10-21 07:03:43.914265 2020-08-09 15:29:58.913873        5       4        10   1515584    7318    7319        0 COMPTAGER3TBS      NULL               NULL          R           F           NULL                  0 2014-10-24 R        NULL
 COMPTAGER3   PALLETBYDAYLASTYEAR                      ADMINTTM V    N      2012-05-23 12:51:38.697722 2012-05-23 12:51:38.697722 2014-06-26 09:55:07.779019 NULL                              6       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 COMPTAGER3   SALEORDERBYYEAR2YEARBEFORE               ADMINTTM V    N      2014-06-26 12:12:03.279431 2014-06-26 12:12:03.279431 2014-06-26 12:12:03.279431 NULL                              3       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 COMPTAGER3   SALEORDERBYYEARLASTYEAR                  ADMINTTM V    N      2014-06-26 12:12:03.182962 2014-06-26 12:12:03.182962 2014-06-26 12:12:03.182962 NULL                              3       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 COMPTAGER3   SALEORDERBYYEARYEARBEFORE                ADMINTTM V    N      2014-06-26 12:12:03.249895 2014-06-26 12:12:03.249895 2014-06-26 12:12:03.249895 NULL                              3       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 COMPTAGER3   SALEORDERLINEBYYEAR2YEARBEFORE           ADMINTTM V    N      2014-09-15 11:52:18.064669 2014-09-15 11:52:18.064669 2014-09-15 11:52:18.064669 NULL                              3       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 COMPTAGER3   SALEORDERLINEBYYEARLASTYEAR              ADMINTTM V    N      2014-09-15 11:53:23.568596 2014-09-15 11:53:23.568596 2014-09-15 11:53:23.568596 NULL                              3       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 COMPTAGER3   SALEORDERLINEBYYEARYEARBEFORE            ADMINTTM V    N      2014-09-15 11:52:18.046245 2014-09-15 11:52:18.046245 2014-09-15 11:52:18.046245 NULL                              3       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 COMPTAGER3   SALESORDERBYDAY                          ADMINTTM T    N      2012-05-09 09:35:58.660314 2015-10-21 07:03:43.7252   2015-10-21 07:03:43.725204 2020-08-09 15:30:23.58556         5       2        10   1647237    7997    7998        0 COMPTAGER3TBS      NULL               NULL          R           F           NULL                  0 2014-10-24 R        NULL
 COMPTAGER3   SALESORDERBYDAYALL                       ADMINTTM V    N      2014-06-26 12:02:20.328463 2014-06-26 12:02:20.328463 2014-06-26 12:02:20.328463 NULL                              6       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 COMPTAGER3   SALESORDERBYDAYLASTYEAR                  ADMINTTM V    N      2012-05-23 12:50:10.964276 2012-05-23 12:50:10.964276 2014-06-26 09:55:07.789294 NULL                              6       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 COMPTAGER3   SALESORDERLINEBYDAY                      ADMINTTM T    N      2012-05-09 09:36:00.127237 2015-10-21 07:03:43.736461 2015-10-21 07:03:43.736468 2020-08-09 15:30:04.698053        5       3        10   1721098    8222    8223        0 COMPTAGER3TBS      NULL               NULL          R           F           NULL                  0 2014-10-24 R        NULL
 COMPTAGER3   SALESORDERLINEBYDAYALL                   ADMINTTM V    N      2014-09-15 11:52:17.860734 2014-09-15 11:52:17.860734 2014-09-15 11:52:17.860734 NULL                              6       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 COMPTAGER3   SALESORDERLINEBYDAYLASTYEAR              ADMINTTM V    N      2012-05-23 12:23:07.169153 2012-05-23 12:23:07.169153 2014-06-26 09:55:07.800711 NULL                              6       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 DASHBOARD    CBU                                      SHANLE   T    N      2011-07-08 14:35:55.029438 2011-07-08 14:35:55.242457 2011-07-08 15:00:57.445581 2020-08-09 15:00:04.388545        4       2         9         0       0       1        0 DASHBOARDTBS       NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DASHBOARD    DB                                       SHANLE   T    N      2011-07-08 14:35:55.597804 2011-07-08 15:00:57.417971 2011-07-08 15:07:38.642464 2020-08-09 15:00:40.154876       10       6         9         0       0       1        0 DASHBOARDTBS       NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DASHBOARD    DB_PROJECT_CBU                           SHANLE   T    N      2011-07-08 14:35:55.666894 2011-07-08 15:02:18.064191 2011-07-08 15:02:18.064196 2020-08-09 15:00:40.178084        3       7         9         0       0       1        0 DASHBOARDTBS       NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DASHBOARD    INFOSIZE                                 SHANLE   T    N      2011-07-08 15:07:38.582823 2011-07-08 15:33:27.983519 2011-07-08 15:33:27.983524 2020-08-09 15:01:59.628143        9       9         9         0       0       1        0 DASHBOARDTBS       NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DASHBOARD    INSTANCE                                 SHANLE   T    N      2011-07-08 14:35:55.509659 2011-07-08 15:01:21.19302  2011-07-08 15:07:38.613226 2020-08-09 15:01:59.641791       12       5         9         0       0       1        0 DASHBOARDTBS       NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DASHBOARD    PROJECT                                  SHANLE   T    N      2011-07-08 14:35:55.43125  2011-07-08 14:35:55.480374 2011-07-08 15:00:57.494129 2020-08-09 15:02:10.569837        3       4         9         0       0       1        0 DASHBOARDTBS       NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DASHBOARD    SERVER                                   SHANLE   T    N      2011-07-08 14:35:55.349722 2011-07-08 14:35:55.404331 2011-07-08 15:00:57.327485 2020-08-09 15:02:11.755096       13       3         9         0       0       1        0 DASHBOARDTBS       NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DASHBOARD    TECHNO                                   SHANLE   T    N      2011-07-08 14:39:31.719916 2011-07-08 14:39:38.094375 2011-07-08 15:01:21.19296  2020-08-09 15:02:58.302631        6       8         9         0       0       1        0 DASHBOARDTBS       NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DB2DBACM     DATABASES                                LOCKE    T    N      2005-08-29 09:32:48.105558 2008-05-05 11:19:46.827898 2014-12-29 15:46:33.312073 2020-08-09 15:00:04.532803        4      31         2       138       2       2        0 USERSPACE1         NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DB2DBACM     INDEX_SIZE                               LOCKE    T    N      2005-08-12 15:19:29.512185 2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 15:01:59.613193        8      29         2         0       0       1        0 USERSPACE1         NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DB2DBACM     REPORT_GROUP                             LOCKE    T    N      2005-08-29 09:32:48.146985 2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 15:02:11.166588        2      32         2       138       2       2        0 USERSPACE1         NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DB2DBACM     TABLE_SIZE                               LOCKE    T    N      2005-08-12 15:19:29.503482 2015-10-21 07:03:48.826327 2015-10-21 07:03:48.826332 2020-08-09 15:02:58.283681        6      28         2   3118507   17350   17357        0 USERSPACE1         NULL               NULL          R           F           NULL                  0 2019-01-07 R        NULL
 DB2DBACM     TABLESPACES                              LOCKE    T    N      2005-08-12 15:19:29.519925 2015-10-21 07:03:48.83567  2016-08-24 12:59:01.754412 2020-08-09 15:59:45.781355        8      30         2    444660    2892    2914        0 USERSPACE1         NULL               NULL          R           F           NULL                  0 2019-01-07 R        NULL
 DB2DBACM     WORKFLOWS_EXECUTES                       ADMINTTM T    N      2006-01-02 16:17:00.179096 2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 15:02:59.782904        3      33         2     26665     288     288        0 USERSPACE1         NULL               NULL          N           F           NULL                  0 2012-12-05 R        NULL
 DB2TRANSPORT ACTION                                   ADMINTTM T    N      2012-12-10 10:10:22.290084 2012-12-10 10:10:22.290084 2012-12-10 10:10:22.290084 2020-08-09 15:00:02.077121       10       5         5      2184      92      92        0 DB2TRANSPORTTBS    NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DB2TRANSPORT DB2OBJECT                                ADMINTTM T    N      2012-12-05 15:38:45.997967 2012-12-05 15:38:45.997967 2012-12-05 15:38:45.997967 2020-08-09 15:00:40.414857        7       6         5         0       0       1        0 DB2TRANSPORTTBS    NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DB2TRANSPORT P_ENV                                    ADMINTTM T    N      2012-12-05 15:21:44.63075  2015-10-27 14:30:26.053242 2015-10-27 14:30:26.053247 2020-08-09 15:02:09.474792        7       2         5        28       1       1        0 DB2TRANSPORTTBS    NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DB2TRANSPORT P_MAILTO                                 ADMINTTM T    N      2012-12-05 15:31:08.681607 2012-12-05 15:31:08.681607 2012-12-05 15:31:08.681607 2020-08-09 15:02:09.485376        3       4         5        10       1       1        0 DB2TRANSPORTTBS    NULL               NULL          N           F           NULL                  0 2019-10-13 R        NULL
 DB2TRANSPORT P_TRP_TYP                                ADMINTTM T    N      2012-12-05 15:27:57.08395  2012-12-05 15:27:57.08395  2012-12-05 15:27:57.08395  2020-08-09 15:02:09.493777        4       3         5         8       1       1        0 DB2TRANSPORTTBS    NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 DSS          WLM_IT                                   DSS      T    N      2012-10-12 14:03:37.124121 2012-10-12 14:03:37.124121 2012-10-12 14:03:37.124121 2020-08-09 15:02:59.729461       16      10         2         0       0       1        0 USERSPACE1         NULL               NULL          N           F           NULL                  0 2018-06-11 R        NULL
 ESSBASE      STATS                                    ADMINTTM T    N      2010-12-08 16:09:43.398484 2010-12-08 16:09:43.398484 2010-12-08 16:09:43.398484 2020-08-09 15:02:20.13148         8       2         6     77509    1648    1648        0 ESSBASETBS         NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 ESSBASE      STATS_UEDCB122                           ADMINTTM T    N      2011-02-09 23:06:38.164604 2015-10-21 07:03:43.883497 2015-10-21 07:03:43.883502 2020-08-09 15:02:27.042194        8       4         6   6296512   33007   33030        0 ESSBASETBS         NULL               NULL          R           F           NULL                  0 2017-09-01 R        NULL
 ESSBASE      STATS_UEDCB123                           ADMINTTM T    N      2011-02-09 23:06:37.846938 2015-10-21 07:03:43.870157 2015-10-21 07:03:43.870175 2020-08-09 15:02:52.802441        8       3         6  24750859  175038  175057        0 ESSBASETBS         NULL               NULL          R           F           NULL                  0 2016-10-10 R        NULL
 ESSBASE      TEST_STATS                               ADMINTTM T    N      2011-01-21 17:14:42.747184 2011-01-21 17:14:42.747184 2011-01-21 17:14:42.747184 2020-08-09 15:02:58.42175         8       2         7         0       0       1        0 TESTTBS            NULL               NULL          N           F           NULL                  0 2020-05-19 R        NULL
 EVMON        LOCKEVENTS                               ADMINTTM T    N      2018-09-06 11:55:17.601845 2018-09-06 11:55:17.601845 2018-09-06 11:55:17.601845 2020-08-09 15:02:01.246264       15       4        19     19570    1752    1775        0 EVMON_TBS          NULL               NULL          R           F           NULL                  0 2019-07-20 R        NULL
 MONITOR      TEST                                     ADMINTTM T    N      2011-03-08 10:21:40.090084 2011-03-08 10:21:40.090084 2011-03-08 10:21:40.090084 2020-08-09 15:02:58.321928        1      73         3         1       1       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 OB           LIST_JOBS_ODS_DSS                        ADMINTTM T    N      2012-12-17 13:40:45.22684  2012-12-17 13:40:45.249186 2012-12-17 13:40:45.249212 2020-08-09 17:05:16.636161        1     126         3      3594      27      27        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2012-12-17 R        NULL
 OB           LIST_JOBS_ODS_DSS_MISSING                ADMINTTM T    N      2012-12-17 13:40:45.278845 2012-12-17 13:40:45.295003 2012-12-17 13:40:45.295027 2020-08-09 15:02:00.532431        1     127         3       363       3       3        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2012-12-17 R        NULL
 OBTEST       JOBS_U108_ABOVE_30_MIN                   ADMINTTM T    N      2014-10-23 13:49:24.048664 2014-10-23 13:49:24.048664 2014-10-23 17:58:04.774211 2020-08-09 15:01:59.684427        5       2         3       532      10      10        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 0001-01-01 R        NULL
 PRODSIR      PRODSIR                                  ADMINTTM T    N      2007-05-28 14:07:29.84504  2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 15:29:55.563594       55      57         3      9072    1471    1471        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2011-03-30 R        NULL
 SQL_SERVICES BKCP                                     ADMINTTM T    N      2017-11-07 15:18:23.976846 2017-11-07 15:18:23.976846 2017-11-07 15:18:23.976846 2020-08-09 15:00:04.375007       10      68         3   1426448   22478   22478        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2017-11-07 R        NULL
 STEF         STEF                                     ADMINTTM T    N      2009-09-30 12:10:23.930062 2009-09-30 12:10:23.930062 2009-09-30 12:10:23.930062 2020-08-09 15:02:52.831174        1      35         3        11       1       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-01-07 R        NULL
 TEST         TEST                                     ADMINTTM T    N      2013-09-23 14:32:50.89486  2013-09-23 14:32:50.89486  2013-09-23 14:36:55.618633 2020-08-09 15:02:58.33439         1     105         3         0       0       1        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2014-10-24 R        NULL
 TTMTRAN      ACTION                                   ADMINTTM T    N      2003-10-01 09:27:39.588817 2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 17:05:15.414916        8       6         2     20918     236     236        0 USERSPACE1         NULL               NULL          N           F           NULL                  0 2020-08-07 R        NULL
 TTMTRAN      DB2FILE                                  ADMINTTM T    N      2003-10-01 09:27:39.422313 2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 16:13:42.560073        9       3         2     62930    1803    1803        0 USERSPACE1         NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 TTMTRAN      DB2OBJECT                                ADMINTTM T    N      2003-10-01 09:27:39.548563 2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 15:58:42.135359        5       5         2      7381     179     179        0 USERSPACE1         NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 TTMTRAN      DBCIBLE                                  ADMINTTM T    N      2003-10-01 09:27:39.271517 2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 15:00:40.427384        8       2         2        34       2       2        0 USERSPACE1         NULL               NULL          N           F           NULL                  0 2020-08-07 R        NULL
 TTMTRAN      FILESTATUS                               ADMINTTM T    N      2003-10-01 09:27:39.719161 2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 17:05:16.441111        7       9         2     71047     818     818        0 USERSPACE1         NULL               NULL          N           F           NULL                  0 2020-08-07 R        NULL
 TTMTRAN      FILESTOLD                                ADMINTTM T    N      2003-10-01 09:27:39.527105 2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 15:01:59.505324        6       4         2       299       4       4        0 USERSPACE1         NULL               NULL          N           F           NULL                  0 2018-03-26 R        NULL
 TTMTRAN      LINKDB2FILE                              ADMINTTM T    N      2006-08-22 14:58:32.418863 2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 15:02:00.481601        2      28         3    180201     898     898        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 TTMTRAN      PACKAGE                                  ADMINTTM T    N      2003-10-01 09:27:39.632673 2016-08-24 12:23:19.461045 2016-08-24 12:59:01.763716 2020-08-09 15:56:00.143799       10       7         2     21220     205     225        0 USERSPACE1         NULL               NULL          R           F           NULL                  0 2020-08-11 R        NULL
 TTMTRAN      PREREQ                                   ADMINTTM T    N      2003-10-01 09:27:39.679281 2008-05-05 11:19:46.827898 2008-05-05 11:19:46.827898 2020-08-09 15:02:10.511562        7       8         2         3       1       1        0 USERSPACE1         NULL               NULL          N           F           NULL                  0 2018-03-26 R        NULL
 WLM          DAYS                                     ADMINTTM V    N      2019-01-29 13:09:10.627    2019-01-29 13:09:10.627    2019-01-29 13:09:10.627    NULL                              5       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 WLM          DAYS_2012                                ADMINTTM T    N      2015-10-19 16:49:23.846989 2015-10-21 07:03:44.290352 2015-10-21 07:03:44.290365 2020-08-09 15:00:08.734972       22       4         8   1693176   24431   24449        0 WLMTBS             NULL               NULL          R           F           NULL                  0 2020-08-12 R        NULL
 WLM          DAYS_2018                                ADMINTTM T    N      2018-10-02 16:17:55.769921 2018-12-21 11:32:12.929836 2018-12-21 11:32:12.929842 2020-08-09 15:00:15.445163       14     142         3    866042   77966   77966        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-11 R        NULL
 WLM          DAYS_2019                                ADMINTTM T    N      2018-12-28 12:12:52.896438 2018-12-28 12:12:52.896438 2018-12-28 12:12:52.896438 2020-08-09 15:00:40.139096        5      33         3  24888965  315585  315585        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 WLM          LIMIT                                    ADMINTTM V    N      2019-01-29 13:08:35.767715 2019-01-29 13:08:35.767715 2019-01-29 13:08:35.767715 NULL                              6       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 WLM          LIMITS                                   ADMINTTM T    N      2011-03-23 10:19:29.61109  2011-03-23 10:19:29.61109  2011-03-23 10:19:29.61109  2020-08-09 15:01:59.911169        5       2         8      9305     107     107        0 WLMTBS             NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 WLM          LIMITS_2018                              ADMINTTM T    N      2018-10-08 12:15:27.19629  2018-10-08 12:15:27.19629  2018-10-08 12:15:27.19629  2020-08-09 15:01:59.945008        6       5         8     16700     228     228        0 WLMTBS             NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 WLM          LIMITS_2018_07                           ADMINTTM T    N      2018-02-07 15:27:32.548625 2018-02-07 15:27:32.548625 2018-02-07 15:27:32.548625 2020-08-09 15:02:00.180496        5      84         3      7194      93     546        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2019-11-05 R        NULL
 WLM          PIDTOTIME                                ADMINTTM T    N      2013-01-17 14:22:21.557002 2013-01-17 14:22:21.557002 2013-01-17 14:22:21.557002 2020-08-09 15:02:10.490144        2     129         3      1440       9       9        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-08-12 R        NULL
 WLM          REPORT_WLM_TASK                          ADMINTTM T    N      2015-06-09 09:40:07.773853 2015-06-09 09:40:07.773853 2015-06-09 09:40:07.773853 2020-08-09 15:02:11.55826         8      12         3     32464     810     810        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-01-28 R        NULL
 WLM          TIME24H                                  ADMINTTM T    N      2014-04-15 09:17:50.889135 2014-04-15 09:17:50.889135 2014-04-15 09:17:50.889135 2020-08-09 15:02:58.891312        1     117         3     86400     345     345        0 ADMINDB2TBS        NULL               NULL          N           F           NULL                  0 2020-01-28 R        NULL
 WLM          V_WLMINFA                                ADMINTTM V    N      2017-02-22 10:01:31.384611 2017-02-22 10:01:31.384611 2017-02-22 10:01:31.384611 NULL                              6       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 WLM          V_WLMINFA_NEW                            ADMINTTM V    N      2019-03-22 14:32:57.139598 2019-03-22 14:32:57.139598 2019-03-22 14:32:57.139598 NULL                              6       0         0        -1      -1      -1       -1 NULL               NULL               NULL          N           F           NULL                 -1 0001-01-01 N        NULL
 WLM          WLM_IT                                   ADMINTTM T    N      2014-07-23 08:35:04.151253 2015-10-21 07:03:43.955458 2015-10-21 07:03:43.955477 2020-08-09 16:14:25.86635        22     115         3    892802    6373    6393        0 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2020-01-28 R        NULL
 WLM          WLMINFA                                  ADMINTTM T    N      2013-01-17 18:26:01.658523 2015-10-21 07:03:44.245144 2015-10-21 07:03:44.245155 2020-08-09 15:58:42.046234        4     128         3  68853952  421913  864706        0 ADMINDB2TBS        NULL               NULL          R           F           NULL                  0 2020-01-28 R        NULL
 
*/


-----------------------
-- ADMINDB2.ARRAYINFO
-----------------------
select 
* 
from ADMINDB2.ARRAYINFO
for fetch only
with UR;
/*
 BAYNAME    ARRAY            TYPE EXTENTPOOL SERVEUR
 ---------- ---------------- ---- ---------- -------
 DS8700G1N6 2107.75V7141-A2  FC              
 DS8700G1N6 2107.75V7141-A20 FC              
 DS8700G1N6 2107.75V7141-A6  FC   srv0(P0)   srv0
*/


-----------------------
-- ADMINDB2.BI_DATABASE_DOMAINS
-----------------------
select 
* 
from ADMINDB2.BI_DATABASE_DOMAINS
for fetch only
with UR;

/*
 DOMAIN
 ------
 BI
 CLU
 DSS
 DV1
 DVL
 ODS
 PWCH
 SLT
*/

-----------------------
-- ADMINDB2.DATABASES
-----------------------
select 
DB.* 
from ADMINDB2.DATABASES DB
where 1=1
and DB.REALDBNAME like '%P00'
--and DB.ACTIVE <> 'Y'
order by DB.REALDBNAME
for fetch only with UR;

/*
 DATABASE_ID DBNAME   SYSTEMNAME IPADRESS      INSTANCENAME TYPE DB2VERSION USERTOCONNECT PASSWD       GROUP DOMAIN ATTACHNAME ACTIVE ENV  DBUSER  DBPASS      OS    OSVERSION COMMENT             HOWTOCONNECTDB2 REALDBNAME
 ----------- -------- ---------- ------------- ------------ ---- ---------- ------------- ------------ ----- ------ ---------- ------ ---- ------- ----------- ----- --------- ------------------- --------------- ----------
         710 cbifp00  uedcb305   10.254.9.203  cbifp00      DB2  10.5.0.8   besmonst      Lgsh!I_uaqlu PROD  ODS    CBIFP00    Y      BIF  db2oper Bclqlg!4.32 AIX   AIX       D2I - BIF           LOCAL           CBIFP00
         702 ccbip00  uedcb307   10.254.35.93  ccbip00      DB2  10.5.0.8   besmonst      Lgsh!I_uaqlu PROD  ODS    CCBIP00    Y      CBI  db2oper Bclqlg!4.32 AIX   AIX       D2I - CBI           LOCAL           CCBIP00
 
*/

-----------------------
-- ADMINDB2.BUFFERPOOLS
-----------------------
select 
* 
from ADMINDB2.BUFFERPOOLS
order by DATABASE_ID, BPNAME, STATS_TIMESTAMP desc  
for fetch only
with UR;

select 
 DB.REALDBNAME
,A.* 
from ADMINDB2.BUFFERPOOLS A
inner join ADMINDB2.BUFFERPOOLS B
on (A.DATABASE_ID = B.DATABASE_ID and A.BPNAME  = B.BPNAME and A.STATS_TIMESTAMP = B.STATS_TIMESTAMP)
inner join ADMINDB2.DATABASES DB
on (A.DATABASE_ID = DB.DATABASE_ID)
order by DATABASE_ID, BPNAME, STATS_TIMESTAMP desc  
for fetch only
with UR;

-- only last stat
WITH B (DATABASE_ID, BPNAME, STATS_TIMESTAMP) AS 
(select DATABASE_ID, BPNAME, max(STATS_TIMESTAMP) 
from ADMINDB2.BUFFERPOOLS
group by  DATABASE_ID, BPNAME)
select 
 DB.REALDBNAME
,A.* 
from ADMINDB2.BUFFERPOOLS A
inner join B
on (A.DATABASE_ID = B.DATABASE_ID and A.BPNAME  = B.BPNAME and A.STATS_TIMESTAMP = B.STATS_TIMESTAMP)
inner join ADMINDB2.DATABASES DB
on (A.DATABASE_ID = DB.DATABASE_ID)
where 1=1
order by A.DATABASE_ID, A.BPNAME, A.STATS_TIMESTAMP desc  
for fetch only with UR;

/*
 REALDBNAME DATABASE_ID STATS_TIMESTAMP       BPNAME           BUFFERPOOLID NODENUM DBPGNAME NPAGES PAGESIZE ESTORE NUMBLOCKPAGES BLOCKSIZE NGNAME BPLOGICDATAREAD BPPHYSICDATAREAD BPDATAWRITE BPLOGICINDEXREAD BPPHYSICINDEXREAD TOTALBPREADTIME TOTALBPWRITETIME BPASNDATAREAD BPASNDATAWRITE BPINDEXWRITE BPASNINDEXREAD BPASNINDEXWRITE TOTALASNBPREADTIME TOTALBASNPWRITETIME ASNDATAREADREQUESTS ASNINDEXREADREQUESTS DIRECTREAD   DIRECTWRITE UNREADPREFETCH
 ---------- ----------- --------------------- ---------------- ------------ ------- -------- ------ -------- ------ ------------- --------- ------ --------------- ---------------- ----------- ---------------- ----------------- --------------- ---------------- ------------- -------------- ------------ -------------- --------------- ------------------ ------------------- ------------------- -------------------- ------------ ----------- --------------
 CDSSNO01            13 2020-08-12 00:21:43.0 BATCH_BP_D                 31       0 -            -2    16384 N                  0         0 -                    0                0           0                0                 0               0                0             0              0            0              0               0                  0                   0                   0                    0            0           0              0
 CDSSNO01            13 2020-08-12 00:21:43.0 BATCH_BP_I                 32       0 -            -2    16384 N                  0         0 -                    0                0           0                0                 0               0                0             0              0            0              0               0                  0                   0                   0                    0            0           0              0
 */

-----------------------
-- ADMINDB2.DATABASESINFO
-----------------------
select 
DB.REALDBNAME
,DI.* 
from ADMINDB2.DATABASESINFO DI
inner join ADMINDB2.DATABASES DB
on (DI.DATABASE_ID = DB.DATABASE_ID)
where 1=1
and DB.REALDBNAME <> 'ADMINTTM'
and DB.REALDBNAME = 'CEDWP00'
order by DB.REALDBNAME, DI.STATS_TIMESTAMP DESC
for fetch only with UR;

/*
 REALDBNAME DATABASE_ID STATS_TIMESTAMP            FIRSTCONNECT LASTBACKUP HWMCONNEXIONS LOCKWAITS TIMEWAITLOCKS DEADLOCKS LOCKESCALATE EXCLUSIVELOCKESCALATE LOCKTIMEOUT SHAREDSHEAPHWM TOTALSORTS SORTTIME SORTOVERFLOWS BPLOGICDATAREAD BPPHYSICDATAREAD BPASNDATAREAD BPDATAWRITE BPASNDATAWRITE BPLOGICINDEXREAD BPPHYSICINDEXREAD BPASNINDEXREAD BPINDEXWRITE BPASNINDEXWRITE TOTALBPREADTIME TOTALBPWRITETIME TOTALASNBPREADTIME TOTALBASNPWRITETIME ASNDATAREADREQUESTS ASNINDEXREADREQUESTS TIMEWAITFORPREFETCH UNREADPREFETCH DIRECTREAD DIRECTWRITE SELECTEXECUTED OTHERSQLEXECUTED DDLEXECUTED ROWSDELETED ROWSINSERTED ROWSUPDATED ROWSSELECTED ROWSREAD LOGAVAILABLE MAXLOGUSED HWMUTILHEAP MAXUTILHEAP HWMPCKCACHEHEAP MAXPCKCACHEHEAP HWMCATALOGCACHEHEAP MAXCATALOGCACHEHEAP HWMLOCKHEAP MAXLOCKHEAP HWMDATABASEHEAP MAXDATABASEHEAP
 ---------- ----------- -------------------------- ------------ ---------- ------------- --------- ------------- --------- ------------ --------------------- ----------- -------------- ---------- -------- ------------- --------------- ---------------- ------------- ----------- -------------- ---------------- ----------------- -------------- ------------ --------------- --------------- ---------------- ------------------ ------------------- ------------------- -------------------- ------------------- -------------- ---------- ----------- -------------- ---------------- ----------- ----------- ------------ ----------- ------------ -------- ------------ ---------- ----------- ----------- --------------- --------------- ------------------- ------------------- ----------- ----------- --------------- ---------------
 CEDWP00            745 2020-08-12 11:08:19.035304 NULL         NULL                NULL      NULL          NULL      NULL         NULL                  NULL        NULL           NULL       NULL     NULL          NULL            NULL             NULL          NULL        NULL           NULL             NULL              NULL           NULL         NULL            NULL            NULL             NULL               NULL                NULL                NULL                 NULL                NULL           NULL       NULL        NULL           NULL             NULL        NULL        NULL         NULL        NULL         NULL     NULL         NULL       NULL        NULL        NULL            NULL            NULL                NULL                NULL        NULL        NULL            NULL            NULL
 CEDWP00            745 2020-08-12 10:08:01.289143 NULL         NULL                NULL      NULL          NULL      NULL         NULL                  NULL        NULL           NULL       NULL     NULL          NULL            NULL             NULL          NULL        NULL           NULL             NULL              NULL           NULL         NULL            NULL            NULL             NULL               NULL                NULL                NULL                 NULL                NULL           NULL       NULL        NULL           NULL             NULL        NULL        NULL         NULL        NULL         NULL     NULL         NULL       NULL        NULL        NULL            NULL            NULL                NULL                NULL        NULL        NULL            NULL            NULL
*/

-----------------------
-- ADMINDB2.DB_CFG
-----------------------
select 
 DB.REALDBNAME
,CFG.* 
from ADMINDB2.DB_CFG CFG
inner join ADMINDB2.DATABASES DB
on (CFG.DATABASE_ID = DB.DATABASE_ID)
where 1=1
and DB.REALDBNAME <> 'ADMINTTM'
and DB.REALDBNAME = 'LNAMP00'
--and CFG.PARAM_NAME = 'DATABASE_MEMORY'
--and CFG.STATS_TIMESTAMP like '2020-08-12%'
and CFG.STATS_TIMESTAMP > '2020-09-02'
order by DB.REALDBNAME, CFG.PARAM_NAME, CFG.STATS_TIMESTAMP DESC  
for fetch only with UR;

/*
 REALDBNAME DATABASE_ID STATS_TIMESTAMP       PARAM_NAME          PARAM_VAL                                    PARAM_VAL_FLAGS
 ---------- ----------- --------------------- ------------------- -------------------------------------------- ---------------
 CEDWP00            745 2020-08-12 04:29:03.0 DATABASE_MEMORY     23667248                                     AUTOMATIC
 CEDWP00            745 2020-08-12 04:29:03.0 LOCKLIST            66528                                        AUTOMATIC
 CEDWP00            745 2020-08-12 04:29:03.0 LOGHEAD             S0881703.LOG                                 NONE
 CEDWP00            745 2020-08-12 04:29:03.0 PCKCACHESZ          44599                                        AUTOMATIC
 */

-----------------------
-- ADMINDB2.DB2ALLSIZE
-----------------------
select
 DB.REALDBNAME 
,SZ.* 
from ADMINDB2.DB2ALLSIZE SZ
inner join ADMINDB2.DATABASES DB
on (SZ.DATABASE_ID = DB.DATABASE_ID)
where 1=1
--and DB.REALDBNAME like '%P00'
and DB.REALDBNAME = 'LSWEP00'
order by DB.REALDBNAME, SZ.STATS_DATE DESC
for fetch only with UR;

/*
 REALDBNAME DATABASE_ID DBNAME  GROUP DOMAIN SYSTEMNAME           STATS_DATE USED_DB FREE_DB FREE_FS FREE_VG
 ---------- ----------- ------- ----- ------ -------------------- ---------- ------- ------- ------- -------
 LSWEP00            921 lswep00 PROD  BI     uedcb637             2020-08-12 2499828  286960 1208229  102144
 LSWEP00            921 lswep00 PROD  BI     uedcb637             2020-08-11 2498735  287357 1208796  102144
 LSWEP00            921 lswep00 PROD  BI     uedcb637             2020-08-10 2497753  287820 1209459  102144
*/


-----------------------
-- ADMINDB2.DB2LOGINFO
-----------------------
select 
 DB.REALDBNAME
,LI.* 
from ADMINDB2.DB2LOGINFO LI
inner join ADMINDB2.DATABASES DB
on (LI.DATABASE_ID = DB.DATABASE_ID)
where 1=1
and DB.REALDBNAME = 'CEDWP00'
order by DB.REALDBNAME, LI.STATS_TIMESTAMP DESC
for fetch only with UR;

/*
 
*/


-----------------------
-- ADMINDB2.DB2SET
-----------------------
select 
 DB.REALDBNAME
,SET.* 
from ADMINDB2.DB2SET SET
inner join ADMINDB2.DATABASES DB
on (SET.DATABASE_ID = DB.DATABASE_ID)
and DB.REALDBNAME <> 'ADMINTTM'
and DB.REALDBNAME = 'CEDWP00'
where 1=1
order by DB.REALDBNAME, SET.PARAM_NAME, SET.STATS_TIMESTAMP DESC
for fetch only with UR;

/*
 REALDBNAME DATABASE_ID STATS_TIMESTAMP       PARAM_NAME                    PARAM_VAL                   PARAM_VAL_FLAGS
 ---------- ----------- --------------------- ----------------------------- --------------------------- ---------------
 CEDWP00            823 2016-04-12 00:33:14.0 DB2_ANTIJOIN                  YES                         NONE
 CEDWP00            745 2015-08-31 13:23:53.0 DB2_ANTIJOIN                  YES                         NONE
 CEDWP00            745 2014-12-29 20:02:01.0 DB2_ANTIJOIN                  YES                         NULL
 */

-----------------------
-- ADMINDB2.DBM_CFG 
-- pas à jour ? @@
-----------------------
select 
 DB.REALDBNAME
,CFG.* 
from ADMINDB2.DBM_CFG CFG 
inner join ADMINDB2.DATABASES DB
on (CFG.DATABASE_ID = DB.DATABASE_ID)
where 1=1
and CFG.PARAM_NAME = 'ALT_DIAGPATH'
--and CFG.PARAM_NAME = 'CUR_EFF_ARCH_LVL'
order by DB.REALDBNAME, CFG.PARAM_NAME, CFG.STATS_TIMESTAMP desc 
for fetch only with UR;

/*
 REALDBNAME DATABASE_ID STATS_TIMESTAMP       PARAM_NAME            PARAM_VAL                              PARAM_VAL_FLAGS
 ---------- ----------- --------------------- --------------------- -------------------------------------- ---------------
 TTMP09             441 2020-08-12 04:20:01.0 DIAGSIZE              2000                                   NONE
 CDSSNO01            13 2020-08-06 04:25:42.0 MAX_QUERYDEGREE       8                                      NONE
 CCBIP00            702 2020-07-31 04:28:07.0 WLM_DISP_CONCUR       512                                    COMPUTED
*/

-----------------------
-- ADMINDB2.DBM_CFG 
-- only last stat
-----------------------
-- only last stat
WITH H (DATABASE_ID, PARAM_NAME, STATS_TIMESTAMP) AS 
(select DATABASE_ID, PARAM_NAME, max(STATS_TIMESTAMP) 
from ADMINDB2.DBM_CFG H 
group by  DATABASE_ID, PARAM_NAME)
select 
 DB.REALDBNAME
,CFG.*
from ADMINDB2.DBM_CFG CFG 
inner join ADMINDB2.DATABASES DB
on (CFG.DATABASE_ID = DB.DATABASE_ID)
inner join H
on (H.DATABASE_ID = CFG.DATABASE_ID and H.PARAM_NAME = CFG.PARAM_NAME and H.STATS_TIMESTAMP = CFG.STATS_TIMESTAMP)
where 1=1
and CFG.PARAM_NAME = 'CUR_EFF_ARCH_LVL'
and (CFG.PARAM_VAL <> 'V:11' or CFG.PARAM_VAL_FLAGS <> 'R:5') 
order by DB.REALDBNAME, CFG.PARAM_NAME, CFG.STATS_TIMESTAMP desc 
for fetch only with UR;

-----------------------
-- ADMINDB2.FILESYSTEM
-----------------------
select 
FS.* 
from ADMINDB2.FILESYSTEM FS
where 1=1
and FS.SYSTEMNAME = 'uedcb623'
--and FS.FSNAME like '/db2/%/log_dir'
and FS.FSNAME like '/db2/%/log_archive'
--and FS.TYPE = 'ARCHLOGDB2'
order by FS.SYSTEMNAME, FS.FSNAME, FS.STATS_TIMESTAMP DESC  
for fetch only with UR;

/*
 LVNAME FSNAME                   SYSTEMNAME           STATS_TIMESTAMP       SIZE       FREE       PCTUSED IUSED  PCTIUSED TYPE
 ------ ------------------------ -------------------- --------------------- ---------- ---------- ------- ------ -------- ----------
 fslv30 /db2/CBINREP             uedcb623             2020-08-12 00:10:00.0   49283072    8657264      83   1489        1 OTHER
 fslv30 /db2/CBINREP             uedcb623             2020-08-11 00:10:00.0   49283072    8722812      83   1489        1 OTHER
 fslv30 /db2/CBINREP             uedcb623             2020-08-10 00:10:01.0   49283072    8755588      83   1489        1 OTHER
 */

-- archive log fs from active DB / only last timestamp
WITH B (LVNAME, FSNAME, STATS_TIMESTAMP) AS 
(select LVNAME, FSNAME, max(STATS_TIMESTAMP) 
from ADMINDB2.FILESYSTEM B
group by LVNAME, FSNAME)
select
 FS.SYSTEMNAME 
,DB.REALDBNAME as DBNAME
--,REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(FS.FSNAME,'/db2/'),'/log_archive'),'/MQHA'),'/sapdb/'),'/DB2HA/') as DB
--,FS.* 
,FS.FSNAME
,FS.STATS_TIMESTAMP
,FS.SIZE
,FS.FREE
,FS.PCTUSED
from ADMINDB2.FILESYSTEM FS
inner join B
on (FS.LVNAME = B.LVNAME and FS.FSNAME = B.FSNAME and FS.STATS_TIMESTAMP = B.STATS_TIMESTAMP)
inner join ADMINDB2.DATABASES DB
on (REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(FS.FSNAME,'/db2/'),'/log_archive'),'/MQHA'),'/sapdb/'),'/DB2HA/') = DB.REALDBNAME)
where 1=1
and FS.TYPE = 'ARCHLOGDB2'
--and FS.systemname like 'uedcb%'
and DB.ACTIVE = 'Y'
and FS.STATS_TIMESTAMP > current timestamp - 1 month
order by FS.SYSTEMNAME, FS.LVNAME, FS.FSNAME 
for fetch only with UR;


-- archive log fs from active DB / only last timestamp @@
WITH B (LVNAME, FSNAME, STATS_TIMESTAMP) AS 
(select LVNAME, FSNAME, max(STATS_TIMESTAMP) 
from ADMINDB2.FILESYSTEM B
group by LVNAME, FSNAME)
select
 FS.SYSTEMNAME 
,DB.REALDBNAME as DBNAME
--,REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(FS.FSNAME,'/db2/'),'/log_archive'),'/MQHA'),'/sapdb/'),'/DB2HA/') as DB
--,FS.* 
,FS.FSNAME
--,FS.STATS_TIMESTAMP
--,FS.SIZE
--,FS.FREE
--,FS.PCTUSED
from ADMINDB2.FILESYSTEM FS
inner join B
on (FS.LVNAME = B.LVNAME and FS.FSNAME = B.FSNAME and FS.STATS_TIMESTAMP = B.STATS_TIMESTAMP)
inner join ADMINDB2.DATABASES DB
on (REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(FS.FSNAME,'/db2/'),'/log_archive'),'/MQHA'),'/sapdb/'),'/DB2HA/') = DB.REALDBNAME)
where 1=1
and FS.TYPE = 'ARCHLOGDB2'
--and FS.systemname like 'uedcb%'
and DB.ACTIVE = 'Y'
and FS.STATS_TIMESTAMP > current timestamp - 1 month
and DB.REALDBNAME in
('TTMP03',
'TTMP04',
'TTMP06',
'TTMP07',
'TTMP08',
'TTMP09',
'TTMP11',
'TTMP99',
'TTMPAS',
'TTMPRDE',
'TTMPRDW',
'LNAMP00',
'LSCOP00',
'LAMEP00',
'CESSP01',
'CSLTPO11',
'CODSPB',
'CSLTPO02',
'CSLTPO03',
'CSLTPO04',
'CSLTPO07',
'CSLTPO99',
'CSLTPOG3',
'CODSPA',
'CSLTPO01',
'CSLTPO06',
'CSLTPO08',
'CSLTPO09',
'CSLTPO10',
'CWTSP00',
'CCBIP00',
'TASDEV',
'TTMQ01',
'TTMQAS',
'PJ2',
'PJ3',
'CEAID04',
'CEAID05',
'CPCHNRP8',
'CPWCD00',
'CPCHPRP8',
'CPWCP00',
'CBIFP00',
'CCBIP00',
'CCLUP00',
'CCLUP00',
'CCBIP00',
'CEDWP00',
'M02',
'DW1',
'D03',
'D02',
'DJ2',
'QJ2',
'S02',
'D19',
'CEDWP00',
'CDSSDO00',
'INFADREP',
'CBIDREP',
'CESSN00',
'CDSSNO01',
'CODSNREP',
'CBINREP',
'MSTRN00',
'INFANBDM',
'LDACHP00',
'LBENP00',
'LGBXP00',
'LCISP00',
'LSWEP00',
'LMEXP00',
'LBRXP00',
'CEDMP00')
order by FS.SYSTEMNAME, DB.REALDBNAME, FS.LVNAME, FS.FSNAME 
for fetch only with UR;

-- data fs from active DB / only last timestamp
WITH B (LVNAME, FSNAME, STATS_TIMESTAMP) AS 
(select LVNAME, FSNAME, max(STATS_TIMESTAMP) 
from ADMINDB2.FILESYSTEM B
group by LVNAME, FSNAME)
select
 FS.SYSTEMNAME 
,DB.REALDBNAME as DBNAME
--,SUBSTR(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(FS.FSNAME,'/db2/'),'/data%'),'/MQHA'),'/sapdb/'),'/DB2HA/'),1,POSITION('/',REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(FS.FSNAME,'/db2/'),'/data%'),'/MQHA'),'/sapdb/'),'/DB2HA/'),OCTETS)-1) as DB
,FS.FSNAME
,FS.STATS_TIMESTAMP
,FS.TYPE
,FS.SIZE
,FS.FREE
,FS.PCTUSED
from ADMINDB2.FILESYSTEM FS
inner join B
on (FS.LVNAME = B.LVNAME and FS.FSNAME = B.FSNAME and FS.STATS_TIMESTAMP = B.STATS_TIMESTAMP)
inner join ADMINDB2.DATABASES DB
on (SUBSTR(REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(FS.FSNAME,'/db2/'),'/data%'),'/MQHA'),'/sapdb/'),'/DB2HA/'),1,POSITION('/',REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(FS.FSNAME,'/db2/'),'/data%'),'/MQHA'),'/sapdb/'),'/DB2HA/'),OCTETS)-1) = DB.REALDBNAME)
where 1=1
and FS.TYPE <> 'ARCHLOGDB2'
and FS.TYPE = 'OTHER'
and FS.fsname like '%data%'
--and FS.systemname like 'uedcb%'
--and FS.systemname = 'uedcb637'
and FS.PCTUSED > 90
and DB.ACTIVE = 'Y'
and FS.STATS_TIMESTAMP > current timestamp - 1 month
order by FS.SYSTEMNAME, FS.LVNAME, FS.FSNAME 
for fetch only with UR;

-----------------------
-- ADMINDB2.FILESYSTEMDETAIL 
-----------------------
Select 
* 
From ADMINDB2.FILESYSTEMDETAIL 
Where 1=1
for fetch only with UR;

/*
 FSNAME                                     SYSTEMNAME           STATS_TIMESTAMP       SIZE       FREE      PCTUSED IUSED   PCTIUSED TYPE
 --------------- ------------------------------------------ -------------------- --------------------- ---------- --------- ------- ------- -------- -----
 lv04            /local/bambou_eai_prod8                    uedcb168             2020-08-10 11:20:01.0    2097152   2045252       3       7        1 OTHER
 lvnfsessnonprod /local/home/essbase/ExtractTTM/nonprod     uedcb168             2020-08-10 11:20:01.0    1310720   1286080       2      14        1 OTHER
 lvnfsessprod    /local/home/essbase/ExtractTTM/prod        uedcb168             2020-08-10 11:20:01.0    1310720   1230648       7      27        1 OTHER
 lv02            /local/home/mqbrkrs/CACHEFILES             uedcb168       
*/

-----------------------
-- ADMINDB2.TABLES
-----------------------
select 
  DB.REALDBNAME
 ,TA.TABSCHEMA
 ,TA.TYPE  -- que des tables T
 ,TA.TABNAME                                 
 ,TA.CREATE_TIME                
-- ,TA.TABLEID 
-- ,TA.DATABASE_ID 
 ,TA.TBSPACE           
 ,TA.INDEX_TBSPACE     
 ,TA.LONG_TBSPACE 
from ADMINDB2.TABLES TA
inner join ADMINDB2.DATABASES DB
on (TA.DATABASE_ID = DB.DATABASE_ID)
where 1=1
--and TA.TYPE <> 'T' -- que des tables
and DB.REALDBNAME = 'CEDWP00'
order by DB.REALDBNAME,TA.TABSCHEMA --TA.STATS_TIMESTAMP
for fetch only with UR;

/*
 REALDBNAME TABSCHEMA TYPE TABNAME                                        CREATE_TIME                TBSPACE            INDEX_TBSPACE      LONG_TBSPACE
 ---------- --------- ---- ---------------------------------------------- -------------------------- ------------------ ------------------ ---------------
 CEDWP00    CBI       T    D_PDN_ORD_LOS                                  2016-04-25 07:07:20.643987 TSD_D_PDN          TSI_D_PDN          NULL
 CEDWP00    CBI       T    F_BST_PRJ                                      2016-01-13 13:23:23.513034 CBI_OTHERNEW_D     CBI_OTHERNEW_I     NULL
 CEDWP00    CBI       T    F_SAP_SUI                                      2016-01-13 13:23:25.872561 CBI_OTHERNEW_D     CBI_OTHERNEW_I     NULL
 */

-----------------------
-- ADMINDB2.TABLESINFO
-----------------------
select 
 DB.REALDBNAME
,TI.TABSCHEMA
,TI.TABNAME 
,TI.STATS_TIMESTAMP       
,TI.AVGTABLELEN 
,TI.TBSPACE          
,TI.INDEX_TBSPACE     
,TI.LONG_TBSPACE    
,TI.STATS_TIME                 
,TI.CARD        
,TI.OVERFLOW   
,TI.FPAGES    
,TI.NPAGES    
,TI.COLCOUNT 
,TI.KEYCOLUMNS 
,TI.KEYOBID 
,TI.KEYUNIQUE 
,TI.STATUS 
,TI.PCTFREE 
,TI.VOLATILE 
,TI.COMPRESSION
  from ADMINDB2.TABLESINFO TI
inner join ADMINDB2.DATABASES DB
on (TI.DATABASE_ID = DB.DATABASE_ID)
where 1=1
--and TA.TYPE <> 'T' -- que des tables
--and DB.REALDBNAME = 'CEDWP00'
and TI.TABSCHEMA = 'LEDMBEN' 
--and DB.REALDBNAME = 'LBENP00' -- RIEN ?
--and (TI.COMPRESSION <> 'R' OR TI.INDEX_TBSPACE IS NULL)
order by DB.REALDBNAME,TI.TABSCHEMA,TI.TABNAME, TI.STATS_TIMESTAMP DESC 
for fetch only with UR;

/*
REALDBNAME TABSCHEMA TABNAME                              STATS_TIMESTAMP       AVGTABLELEN TBSPACE          INDEX_TBSPACE   LONG_TBSPACE    STATS_TIME                 CARD        OVERFLOW   FPAGES    NPAGES    COLCOUNT KEYCOLUMNS KEYOBID KEYUNIQUE STATUS PCTFREE VOLATILE COMPRESSION
 ---------- --------- ------------------------------------ --------------------- ----------- ---------------- --------------- --------------- -------------------------- ----------- ---------- --------- --------- -------- ---------- ------- --------- ------ ------- -------- -----------
 CEDWP00    CEDW      BACKUP_Z01                           2020-07-18 02:24:23.0         850 EDWNAM_TPIVSMA_D NULL            NULL            2020-03-06 10:48:15.63728           12          0         1         1      129          0       0         0 N           -1          N
 CEDWP00    CEDW      BACKUP_Z01                           2020-07-11 02:21:56.0         850 EDWNAM_TPIVSMA_D NULL            NULL            2020-03-06 10:48:15.63728           12          0         1         1      129          0       0         0 N           -1          N
 CEDWP00    CEDW      BACKUP_Z01                           2020-07-04 02:22:08.0         850 EDWNAM_TPIVSMA_D NULL            NULL            2020-03-06 10:48:15.63728           12          0         1         1      129          0       0         0 N           -1          N
 */


-----------------------
-- ADMINDB2.TABLESINFO
-- quelle bases?
-----------------------
select 
 DB.REALDBNAME
,count(*) as NB
  from ADMINDB2.TABLESINFO TI
inner join ADMINDB2.DATABASES DB
on (TI.DATABASE_ID = DB.DATABASE_ID)
where 1=1
--and DB.REALDBNAME = 'CEDWP00'
--and DB.REALDBNAME = 'LBENP00' -- RIEN ?
group by DB.REALDBNAME
order by DB.REALDBNAME 
for fetch only with UR;

select 
 DB.REALDBNAME
,count(*) as NB
from ADMINDB2.DATABASES DB 
left outer join ADMINDB2.TABLESINFO TI
 on (TI.DATABASE_ID = DB.DATABASE_ID)
where 1=1
--and DB.REALDBNAME = 'CEDWP00'
--and DB.REALDBNAME = 'LBENP00' -- RIEN ?
group by DB.REALDBNAME
order by DB.REALDBNAME 
for fetch only with UR;

-----------------------
-- ADMINDB2.TABLESINFO
-- only last stat
-----------------------
-- only last stat
WITH H (DATABASE_ID, TABSCHEMA, TABNAME , STATS_TIMESTAMP) AS 
(select DATABASE_ID, TABSCHEMA, TABNAME, max(STATS_TIMESTAMP) 
from ADMINDB2.TABLESINFO 
group by  DATABASE_ID, TABSCHEMA, TABNAME)
select 
 DB.REALDBNAME
,TI.TABSCHEMA
,TI.TABNAME 
,TI.STATS_TIMESTAMP       
,TI.AVGTABLELEN 
,TI.TBSPACE          
,TI.INDEX_TBSPACE     
,TI.LONG_TBSPACE    
,TI.STATS_TIME                 
,TI.CARD        
,TI.OVERFLOW   
,TI.FPAGES    
,TI.NPAGES    
,TI.COLCOUNT 
,TI.KEYCOLUMNS 
,TI.KEYOBID 
,TI.KEYUNIQUE 
,TI.STATUS 
,TI.PCTFREE 
,TI.VOLATILE 
,TI.COMPRESSION
  from ADMINDB2.TABLESINFO TI
inner join ADMINDB2.DATABASES DB
on (TI.DATABASE_ID = DB.DATABASE_ID)
inner join H
on (H.DATABASE_ID = TI.DATABASE_ID and H.TABSCHEMA  = TI.TABSCHEMA and H.TABNAME  = TI.TABNAME and H.STATS_TIMESTAMP = TI.STATS_TIMESTAMP)
where 1=1
--and DB.REALDBNAME = 'LBENP00'
and DB.REALDBNAME like '%P00'
--and (TI.COMPRESSION <> 'R' OR TI.INDEX_TBSPACE IS NULL)
order by DB.REALDBNAME,TI.TABSCHEMA,TI.TABNAME, TI.STATS_TIMESTAMP DESC 
for fetch only with UR;


-----------------------
-- ADMINDB2.INDEXES 
-----------------------
select 
 DB.REALDBNAME
,IX.* 
from ADMINDB2.INDEXES IX
inner join ADMINDB2.DATABASES DB
on (IX.DATABASE_ID = DB.DATABASE_ID)
where 1=1
and DB.REALDBNAME = 'LNAMP00'
and IX.TABSCHEMA = 'LEDM0000'
order by DB.REALDBNAME, IX.TABSCHEMA, IX.TABNAME, IX.INDNAME, IX.STATS_TIMES DESC 
for fetch only with UR;

/*
 
*/

 -----------------------
-- ADMINDB2.
-----------------------
select 
* 
from ADMINDB2.
where 1=1
for fetch only with UR;

/*
 
*/
 















