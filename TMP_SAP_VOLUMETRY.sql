DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01
( TABNAME VARCHAR(100) )
;

DROP TABLE DBA.TAB02;
CREATE TABLE DBA.TAB02
( 
 DBNAME VARCHAR(10)
,TABSCHEMA  VARCHAR(10)
,TABNAME VARCHAR(100)
,CARD BIGINT
,DATA_SIZE BIGINT
)
;

INSERT INTO DBA.TAB01
VALUES
 ('BKPF')
,('BSEG')
,('CDHDR')
,('CDPOS')
,('EBAN')
,('EKBE')
,('EKKN')
,('EKKO')
,('EKPO')
,('FAGLFLEXT')
,('GLT0')
,('KNA1')
,('KNB1')
,('KNKK')
,('KNOH')
,('KNOP')
,('LFA1')
,('LFB1')
,('LFBK')
,('LFM1')
,('LIKP')
,('LIPS')
,('MAKT')
,('MARA')
,('MARC')
,('MKPF')
,('MSEG')
,('RBKP')
,('RSEG')
,('SKA1')
,('SKAT')
,('SKB1')
,('T001')
,('T001L')
,('T001W')
,('T002')
,('T002T')
,('T003T')
,('T003T')
,('T005T')
,('T008T')
,('T009')
,('T009B')
,('T014')
,('T016T')
,('T023T')
,('T024')
,('T024E')
,('T042Z')
,('T042Z')
,('T052')
,('T052')
,('T052U')
,('T077Y')
,('T093')
,('T095')
,('T095T')
,('T134')
,('T134T')
,('T161T')
,('T163I')
,('T163Y')
,('TBSLT')
,('TCURF')
,('TCURR')
,('TCURV')
,('TCURX')
,('TSTCT')
,('TVAK')
,('TVFK')
,('USR02')
,('VBAK')
,('VBAP')
,('VBFA')
,('VBRK')
,('VBRP')
;

SELECT
 current server as DB  
,a.TABSCHEMA 
,a.TABNAME
,a.CARD
FROM SYSCAT.TABLES a
inner join DBA.TAB01 b on (a.TABNAME= b.TABNAME)
WHERE 1=1 
AND a.TABSCHEMA = 'SAPR3' 
ORDER BY TABNAME
FOR FETCH ONLY WITH UR;

INSERT INTO DBA.TAB02
(  DBNAME,TABSCHEMA,TABNAME,CARD,DATA_SIZE
)
SELECT 
 current server as DB  
,A.TABSCHEMA
,A.TABNAME
,B.CARD
,sum(A.DATA_OBJECT_P_SIZE) 
FROM SYSIBMADM.ADMINTABINFO A
INNER JOIN SYSCAT.TABLES B ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME)
inner join DBA.TAB01 C on (B.TABNAME= C.TABNAME)
WHERE 1= 1
AND B.TABSCHEMA = 'SAPR3' 
GROUP BY A.TABSCHEMA, A.TABNAME, B.CARD
ORDER BY A.TABSCHEMA, A.TABNAME
;


SELECT
DBNAME,TABSCHEMA,TABNAME,CARD,DATA_SIZE
FROM DBA.TAB02
ORDER BY TABNAME;


-------------------------------------------------------
-- §04_31_02 SYSIBMADM.ADMINTABINFO * SYSCAT.TABLES calcul volume taille objets table (toutes DB PARTITION et TABLE PARTITION) 
-------------------------------------------------------
SELECT 
 current server as DB  
,A.TABSCHEMA
,A.TABNAME
,B.CARD
,sum(A.DATA_OBJECT_P_SIZE) / (1024) AS DATA_OBJECT_P_SIZE_MO
FROM SYSIBMADM.ADMINTABINFO A
INNER JOIN SYSCAT.TABLES B ON (A.TABSCHEMA = B.TABSCHEMA AND A.TABNAME = B.TABNAME)
inner join DBA.TAB01 C on (B.TABNAME= C.TABNAME)
WHERE 1= 1
AND B.TABSCHEMA = 'SAPR3' 
GROUP BY A.TABSCHEMA, A.TABNAME, B.CARD
ORDER BY A.TABSCHEMA, A.TABNAME
WITH UR;


SELECT
 C.TABSCHEMA
,A.TABNAME
,c.COLNAME
from DBA.TAB01 A 
LEFT OUTER JOIN SYSCAT.COLUMNS C ON (C.TABSCHEMA = 'SAPR3' and a.TABNAME = C.TABNAME )
where 1 = 1 
AND C.COLNAME IN ('BUKRS')
--AND C.COLNAME IN ('KOKRS')
ORDER by C.TABSCHEMA, C.TABNAME, C.COLNAME
FOR FETCH ONLY WITH UR;

-- TABSCHEMA TABNAME   COLNAME
-- --------- --------- -------
-- SAPR3     EKKN      KOKRS
-- SAPR3     FAGLFLEXT KOKRS
-- SAPR3     LIPS      KOKRS
-- SAPR3     MSEG      KOKRS
-- SAPR3     VBAK      KOKRS
-- SAPR3     VBRP      KOKRS

-- TABSCHEMA TABNAME COLNAME
-- --------- ------- -------
-- SAPR3     BKPF    BUKRS
-- SAPR3     EKKO    BUKRS
-- SAPR3     EKPO    BUKRS
-- SAPR3     GLT0    BUKRS
-- SAPR3     KNB1    BUKRS
-- SAPR3     LFB1    BUKRS
-- SAPR3     MSEG    BUKRS
-- SAPR3     RBKP    BUKRS
-- SAPR3     RSEG    BUKRS
-- SAPR3     SKB1    BUKRS
-- SAPR3     T001    BUKRS
-- SAPR3     T024E   BUKRS
-- SAPR3     VBRK    BUKRS




SELECT
 C.TABSCHEMA
,A.TABNAME
from DBA.TAB01 A 
LEFT OUTER JOIN SYSCAT.TABLES C ON (C.TABSCHEMA = 'SAPR3' and a.TABNAME = C.TABNAME )
where 1 = 1 
ORDER by C.TABSCHEMA, C.TABNAME
FOR FETCH ONLY WITH UR;
 

-----------------------------------------------
select KOKRS, count(*) 
from SAPR3.LIPS
group by KOKRS
for fetch only with UR;
--
-- KOKRS 2
-- ----- -------
--        703871
-- 2700       75
-- 2750    21777
-- 2800     7558
-- 4400    82036
-- 5600      133
-- 5610      684
-- 6320   231178
-- 6330  1880832
-- 6340   271692
-- 6350  1291283
-- 6360   303527
-- 6910  2511986
-- 7700     4687
-- 7750     9898
-- 7760    24120
-- 7770    19807
-- 7780    22120
-- 7850    99132
-- 7860     1376
-- 7870     9739
-- 9000  3347911
-- 9300    25176
-- AA00     8354
-- AB00  4156114
-- CN00  5528944
-- DPB0     4356


select BUKRS, count(*) 
from SAPR3.MSEG
group by BUKRS
order by BUKRS
for fetch only with UR;

-- BUKRS 2
-- ----- --------
-- 2700     86501
-- 2750     28877
-- 2800  13728527
-- 4400  13935372
-- 4430     27773
-- 4440      3138
-- 4450     12134
-- 5600      3355
-- 5610       560
-- 5630       800
-- 6320    263512
-- 6330    104072
-- 6340     16157
-- 6350     57361
-- 6360     15872
-- 7700      2147
-- 7750    141436
-- 7760      4790
-- 7770      6220
-- 7780      3671
-- 7850     29037
-- 7860      1974
-- 7870      8379
-- 9000   4602056
-- 9100    859094
-- 9200    103902
-- 9300      9476
-- AB00   3046059
-- CH10     40309
-- CH30       172
-- CN00    474027
-- CR10      7364
-- CR50     43173
-- CRC0      7786
-- CRD0     60962
-- CRE0     57547
-- CRF0     11166
-- CRG0       941
-- D100       844
-- D110        17
-- D120         9
-- D130         6
-- D140         7
-- D150        10
-- D160         8
-- D170        79
-- D200       938
-- D210       225
-- D300      1629
-- D500         2
-- D510         3
-- D520         7
-- D530       291
-- D540      1033
-- D550         7
-- D560        39
-- D570        47
-- D580        10
-- DPB0      7844









