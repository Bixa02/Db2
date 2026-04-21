-------------------------------------------------------
-- 2022-08-19 B
-- Test de l'effet d'un index de PK dont les colonnes sont en cardinalite decroissante ou non.
-------------------------------------------------------
--#SET TERMINATOR ;
DROP TABLE DBA.TAB01;
CREATE TABLE DBA.TAB01 (
 DEPT CHAR(1) not null -- departement 5 valeurs
,YEAR CHAR(4) not null -- annee 10 valeurs
,ID INTEGER not null  -- int croissanst
,C3 VARCHAR(500) -- char aléatoire
)
IN DBA;
COMMENT ON TABLE DBA.TAB01 IS 'table de test cardinalité index';

CREATE UNIQUE INDEX DBA.TAB01_I01 
ON DBA.TAB01 (DEPT,YEAR,ID);
COMMENT ON INDEX DBA.TAB01_I01 IS 'Index porteur de la PK ordre incorrect';

CREATE UNIQUE INDEX DBA.TAB01_I01 
ON DBA.TAB01 (ID,YEAR,DEPT);
COMMENT ON INDEX DBA.TAB01_I01 IS 'Index porteur de la PK ordre correct';

ALTER TABLE DBA.TAB01
ADD CONSTRAINT PK PRIMARY KEY (DEPT,YEAR,ID);

---------------------
INSERT INTO DBA.TAB01
WITH  C_DEPT ( DEPT_V ) as ( 
VALUES 
('A'),('B'),('C'),('D'),('E'))
, C_YEAR (YEAR_V) as (
VALUES ('2020'),('2021'),('2022'),('2023'),('2024'),('2025'),('2026'),('2027'),('2028'),('2029'))
, C_ID (I) AS
(VALUES(1)
UNION ALL
SELECT I+1 FROM C_ID
WHERE I < 10E4)
select
 C_DEPT.DEPT_V
,C_YEAR.YEAR_V 
,C_ID.I
,(hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand()))||
(hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand()))||
(hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand())||hex(rand()))||
(hex(rand()))
from C_DEPT, C_YEAR, C_ID
; 
-- Updated 5,000,000 rows.

CALL SYSPROC.ADMIN_CMD ('RUNSTATS ON TABLE DBA.TAB01 WITH DISTRIBUTION AND DETAILED INDEXES ALL');

-----------------------
-- #04_01 SYSCAT.COLUMNS colonnes principales / cardinalité colonnes / filter factor
-- cardinalité colonne pour choisir index / voir sélectivité critère
-- filter factor explain: nb lig retenues par sélection / nb lig tot 
-- si sélection ( = valeur) => 1 / nb valeurs différentes
-- 1:toutes lignes retenues 0:aucune => meilleure sélection si filter factor proche de 0
-----------------------
SELECT
 substr(a.TABSCHEMA, 1, 15) as TABSCHEMA
,substr(a.TABNAME, 1, 30) as TABNAME
,substr(a.COLNAME, 1, 15) as COLNAME
,A.COLNO
,A.COLCARD -- nb valeur <>
,b.CARD	
,CASE when b.CARD = 0 -- éviter / 0
  then null
  else 1.00 / A.COLCARD
END AS FILTER_FACTOR
from SYSCAT.COLUMNS A
INNER JOIN SYSCAT.TABLES B ON (a.TABSCHEMA = b.TABSCHEMA and a.TABNAME = b.TABNAME )
where 1 = 1 
and a.TABSCHEMA = 'DBA'
and A.TABNAME IN ('TAB01')
ORDER by a.TABSCHEMA, a.TABNAME, a.COLNAME
FOR FETCH ONLY;

/*
 TABSCHEMA       TABNAME                        COLNAME         COLNO COLCARD CARD    FILTER_FACTOR
 --------------- ------------------------------ --------------- ----- ------- ------- --------------------------------
 DBA             TAB01                          C3                  3 4480570 5000000 0.000000223185889295335191727838
 DBA             TAB01                          DEPT                0       5 5000000 0.200000000000000000000000000000
 DBA             TAB01                          ID                  2  100000 5000000 0.000010000000000000000000000000
 DBA             TAB01                          YEAR                1      10 5000000 0.100000000000000000000000000000
*/

-----------------------------------------------------
-- #04D_10 SYSCAT.COLDIST / distribution des colonnes
-- Each row represents the nth most frequent value of some column, or the nth quantile (cumulative distribution) value of the column. 
-- Applies to columns of real tables only (not views). No statistics are recorded for inherited columns of typed tables.
-- n'apparaissent que les tables qui ont des stats detaillees
-----------------------------------------------------
-- CALL SYSPROC.ADMIN_CMD ('RUNSTATS ON TABLE ENTR.ACCOUNT_C8 WITH DISTRIBUTION AND DETAILED INDEXES ALL');
-----------------------------------------------------
-- 
-- TABSCHEMA	Schema name of the table to which the statistics apply.
-- TABNAME		Unqualified name of the table to which the statistics apply.
-- COLNAME		Name of the column to which the statistics apply.
-- TYPE	
--   F = Frequency value
--   Q = Quantile value
-- SEQNO	   If TYPE = 'F', n in this column identifies the nth most frequent value. 
--             If TYPE = 'Q', n in this column identifies the nth quantile value.
-- COLVALUE	   Data value as a character literal or a null value.
-- VALCOUNT	   if TYPE = 'F', VALCOUNT is the number of occurrences of COLVALUE in the column. 
--             If TYPE = 'Q', VALCOUNT is the number of rows whose value is less than or equal to COLVALUE.
-- DISTCOUNT   if TYPE = 'Q', this column records the number of distinct values that are less than or equal to COLVALUE (the null value if unavailable).
--             DISTCOUNT is collected only for columns that are the first key column in an index. <= stat differentes selon l'ordre des colonnes.
-----------------------------------------------------
SELECT 
 A.TABSCHEMA
,A.TABNAME	
,A.COLNAME	
,A.TYPE	
,A.SEQNO	
,A.COLVALUE
,A.VALCOUNT	
,A.DISTCOUNT
FROM SYSCAT.COLDIST A
WHERE 1=1 
AND a.TABSCHEMA = 'DBA' 
and A.TABNAME = 'TAB01'
--and a.COLNAME = 'CLE_FLUX_OPER' --'CLE_TIERS_PRINCP_PREST_RESTIT' 
ORDER BY a.TABSCHEMA, A.TABNAME, A.COLNAME ,A.TYPE, A.SEQNO	
WITH UR FOR FETCH ONLY;

/*
 TABSCHEMA TABNAME COLNAME TYPE SEQNO COLVALUE                            VALCOUNT DISTCOUNT
 --------- ------- ------- ---- ----- ----------------------------------- -------- ---------
 DBA       TAB01   C3      F        1 '000438CCFF01AC3F3155ACBC982AE63FF'     2500      NULL
 DBA       TAB01   C3      F        2 '0011A6098008D33F7B5E2B7E3DAFD53F1'     2500      NULL
 DBA       TAB01   C3      F        3 '001E342E000FDA3FD81130C2EB08B83FD'     2500      NULL
 DBA       TAB01   C3      F        4 '002C20200016903F0E15B029870AD83FA'     2500      NULL
 DBA       TAB01   C3      F        5 '00372AF07F1B953FAF2C39AB5796EC3F5'     2500      NULL
 DBA       TAB01   C3      F        6 '005AE5C9FFACE23FE694BE2D734ADF3F6'     2500      NULL
 DBA       TAB01   C3      F        7 '006E20E6FF36D03FDE7B31FBEEBDC83F8'     2500      NULL
 DBA       TAB01   C3      F        8 '010F29748087B43F6F3F328FB71FE93F0'     2500      NULL
 DBA       TAB01   C3      F        9 '0118299F008CE43F194BACB48C25D63FA'     2500      NULL
 DBA       TAB01   C3      F       10 '012EF5470097EA3F3366BEA91933EF3FE'     2500      NULL
 DBA       TAB01   C3      Q        1 '000438CCFF01AC3F3155ACBC982AE63FF'     2500      NULL
 DBA       TAB01   C3      Q        2 '0D027AA40601ED3F59102B432C88D53F7'   262500      NULL
 DBA       TAB01   C3      Q        3 '1B73AFAB8DB9D73FAFF43890577A8C3F2'   527500      NULL
 DBA       TAB01   C3      Q        4 '2A643B2A15B2CD3F1CFDBFF88DFEDF3F9'   790000      NULL
 DBA       TAB01   C3      Q        5 '368420ED1A42C03F973A23724B9DC13F8'  1052500      NULL
 DBA       TAB01   C3      Q        6 '435E318321AFC83FB07721EAD7BBE03FD'  1315000      NULL
 DBA       TAB01   C3      Q        7 '52ABAD21A9D5D63FB3B5796CD9DAEC3F7'  1580000      NULL
 DBA       TAB01   C3      Q        8 '61AE225A3057D13F881C343B440EEA3F4'  1842500      NULL
 DBA       TAB01   C3      Q        9 '6EAC68213756E43F9B872680CD43E33FE'  2105000      NULL
 DBA       TAB01   C3      Q       10 '7C7935C0BDBC6A3FACCBAC07D665E63FC'  2367500      NULL
 DBA       TAB01   C3      Q       11 '8B012C51C500E63FDF16B1696F8BE83F0'  2632500      NULL
 DBA       TAB01   C3      Q       12 '98563BE64BABDD3F78D7232BBCEBC13F5'  2895000      NULL
 DBA       TAB01   C3      Q       13 'A670B8F25238DC3FEC3531EAF59AC83FF'  3157501      NULL
 DBA       TAB01   C3      Q       14 'B31F3DAAD98FEE3F48222B2E2491D53FD'  3420001      NULL
 DBA       TAB01   C3      Q       15 'BDE1A487DE70E23F5D9836402E4CEB3F8'  3685001      NULL
 DBA       TAB01   C3      Q       16 'CBD030BA6568E83F3859342B9C2CDA3FB'  3947501      NULL
 DBA       TAB01   C3      Q       17 'D994F0BD6C4AE83F50BA27F527DDD33FD'  4210001      NULL
 DBA       TAB01   C3      Q       18 'E4D63DCA71EBCE3F3FC5398D9FE2CC3F8'  4472501      NULL
 DBA       TAB01   C3      Q       19 'F114F360788AE93F9D5872754E2CE93FC'  4737501      NULL
 DBA       TAB01   C3      Q       20 'FFBFA08DFF5FD03F6234A716319AE33F2'  5000000      NULL
 DBA       TAB01   DEPT    F        1 'A'                                  1000000      NULL
 DBA       TAB01   DEPT    F        2 'B'                                  1000000      NULL
 DBA       TAB01   DEPT    F        3 'C'                                  1000000      NULL
 DBA       TAB01   DEPT    F        4 'D'                                  1000000      NULL
 DBA       TAB01   DEPT    F        5 'E'                                  1000000      NULL
 DBA       TAB01   DEPT    F        6 NULL                                      -1      NULL
 DBA       TAB01   DEPT    F        7 NULL                                      -1      NULL
 DBA       TAB01   DEPT    F        8 NULL                                      -1      NULL
 DBA       TAB01   DEPT    F        9 NULL                                      -1      NULL
 DBA       TAB01   DEPT    F       10 NULL                                      -1      NULL
 DBA       TAB01   DEPT    Q        1 'A'                                        0         1
 DBA       TAB01   DEPT    Q        2 'A'                                  1000000         1
 DBA       TAB01   DEPT    Q        3 'B'                                  1000000         2
 DBA       TAB01   DEPT    Q        4 'B'                                  2000000         2
 DBA       TAB01   DEPT    Q        5 'C'                                  2000000         3
 DBA       TAB01   DEPT    Q        6 'C'                                  3000000         3
 DBA       TAB01   DEPT    Q        7 'D'                                  3000000         4
 DBA       TAB01   DEPT    Q        8 'D'                                  4000000         4
 DBA       TAB01   DEPT    Q        9 'E'                                  4000000         5
 DBA       TAB01   DEPT    Q       10 'E'                                  5000000         5
 DBA       TAB01   DEPT    Q       11 NULL                                      -1      NULL
 DBA       TAB01   DEPT    Q       12 NULL                                      -1      NULL
 DBA       TAB01   DEPT    Q       13 NULL                                      -1      NULL
 DBA       TAB01   DEPT    Q       14 NULL                                      -1      NULL
 DBA       TAB01   DEPT    Q       15 NULL                                      -1      NULL
 DBA       TAB01   DEPT    Q       16 NULL                                      -1      NULL
 DBA       TAB01   DEPT    Q       17 NULL                                      -1      NULL
 DBA       TAB01   DEPT    Q       18 NULL                                      -1      NULL
 DBA       TAB01   DEPT    Q       19 NULL                                      -1      NULL
 DBA       TAB01   DEPT    Q       20 NULL                                      -1      NULL
 DBA       TAB01   ID      F        1 59645                                   7500      NULL
 DBA       TAB01   ID      F        2 3144                                    5000      NULL
 DBA       TAB01   ID      F        3 6113                                    5000      NULL
 DBA       TAB01   ID      F        4 11852                                   5000      NULL
 DBA       TAB01   ID      F        5 21497                                   5000      NULL
 DBA       TAB01   ID      F        6 54999                                   5000      NULL
 DBA       TAB01   ID      F        7 59143                                   5000      NULL
 DBA       TAB01   ID      F        8 59890                                   5000      NULL
 DBA       TAB01   ID      F        9 63974                                   5000      NULL
 DBA       TAB01   ID      F       10 82166                                   5000      NULL
 DBA       TAB01   ID      Q        1 15                                      2500      NULL
 DBA       TAB01   ID      Q        2 5500                                  262500      NULL
 DBA       TAB01   ID      Q        3 10812                                 527500      NULL
 DBA       TAB01   ID      Q        4 16378                                 790000      NULL
 DBA       TAB01   ID      Q        5 21786                                1052500      NULL
 DBA       TAB01   ID      Q        6 27281                                1315000      NULL
 DBA       TAB01   ID      Q        7 32886                                1580000      NULL
 DBA       TAB01   ID      Q        8 37910                                1842500      NULL
 DBA       TAB01   ID      Q        9 43655                                2105000      NULL
 DBA       TAB01   ID      Q       10 49172                                2367500      NULL
 DBA       TAB01   ID      Q       11 53947                                2632500      NULL
 DBA       TAB01   ID      Q       12 59354                                2895000      NULL
 DBA       TAB01   ID      Q       13 64119                                3157501      NULL
 DBA       TAB01   ID      Q       14 69418                                3420001      NULL
 DBA       TAB01   ID      Q       15 73958                                3685001      NULL
 DBA       TAB01   ID      Q       16 78942                                3947501      NULL
 DBA       TAB01   ID      Q       17 84081                                4210001      NULL
 DBA       TAB01   ID      Q       18 89411                                4472501      NULL
 DBA       TAB01   ID      Q       19 95312                                4737501      NULL
 DBA       TAB01   ID      Q       20 99996                                5000000      NULL
 DBA       TAB01   YEAR    F        1 '2024'                                537500      NULL
 DBA       TAB01   YEAR    F        2 '2029'                                525000      NULL
 DBA       TAB01   YEAR    F        3 '2020'                                522500      NULL
 DBA       TAB01   YEAR    F        4 '2028'                                520000      NULL
 DBA       TAB01   YEAR    F        5 '2025'                                510000      NULL
 DBA       TAB01   YEAR    F        6 '2027'                                510000      NULL
 DBA       TAB01   YEAR    F        7 '2021'                                490000      NULL
 DBA       TAB01   YEAR    F        8 '2023'                                467500      NULL
 DBA       TAB01   YEAR    F        9 '2022'                                460000      NULL
 DBA       TAB01   YEAR    F       10 '2026'                                457500      NULL
 DBA       TAB01   YEAR    Q        1 '2020'                                     0      NULL
 DBA       TAB01   YEAR    Q        2 '2020'                                522500      NULL
 DBA       TAB01   YEAR    Q        3 '2021'                                522500      NULL
 DBA       TAB01   YEAR    Q        4 '2021'                               1012500      NULL
 DBA       TAB01   YEAR    Q        5 '2022'                               1012500      NULL
 DBA       TAB01   YEAR    Q        6 '2022'                               1472500      NULL
 DBA       TAB01   YEAR    Q        7 '2023'                               1472500      NULL
 DBA       TAB01   YEAR    Q        8 '2023'                               1940000      NULL
 DBA       TAB01   YEAR    Q        9 '2024'                               1940000      NULL
 DBA       TAB01   YEAR    Q       10 '2024'                               2477500      NULL
 DBA       TAB01   YEAR    Q       11 '2025'                               2477500      NULL
 DBA       TAB01   YEAR    Q       12 '2025'                               2987501      NULL
 DBA       TAB01   YEAR    Q       13 '2026'                               2987501      NULL
 DBA       TAB01   YEAR    Q       14 '2026'                               3445001      NULL
 DBA       TAB01   YEAR    Q       15 '2027'                               3445001      NULL
 DBA       TAB01   YEAR    Q       16 '2027'                               3955001      NULL
 DBA       TAB01   YEAR    Q       17 '2028'                               3955001      NULL
 DBA       TAB01   YEAR    Q       18 '2028'                               4475001      NULL
 DBA       TAB01   YEAR    Q       19 '2029'                               4475001      NULL
 DBA       TAB01   YEAR    Q       20 '2029'                               5000000      NULL
*/

/* plan de test 
A: index cardinalité croissante supposé mauvais (DEPT,YEAR,ID)
B: index cardinalité décroissante supposé bon (ID, YEAR,DEPT)

rq01 test accès direct une ligne
rq02 test accès un DEPT

-- rq01.sql
Select *
FROM DBA.TAB01
WHERE ID = 5480 and YEAR = 2021 and DEPT = 'C' 
;
-- rq02.sql
Select *
FROM DBA.TAB01
WHERE DEPT = 'C' 
;

INDEX A
db2 set current explain mode yes;db2 -tvf rq01.sql> /dev/null;db2 set current explain mode no; db2exfmt -1 -d SCORDB -o rq01_A.exfmt
db2 set current explain mode yes;db2 -tvf rq02.sql> /dev/null;db2 set current explain mode no; db2exfmt -1 -d SCORDB -o rq02_A.exfmt

INDEX B
db2 set current explain mode yes;db2 -tvf rq01.sql> /dev/null;db2 set current explain mode no; db2exfmt -1 -d SCORDB -o rq01_B.exfmt
db2 set current explain mode yes;db2 -tvf rq02.sql> /dev/null;db2 set current explain mode no; db2exfmt -1 -d SCORDB -o rq02_B.exfmt

Conclusion
req01 accés direct sur la clé bien meilleur avec B index cardinalité décroissante

req02 accés un département, meilleur avec A index en premier sur dept, Db2 li l'index en séquence.
     index pas pris dans le cas B avec DEPT en dernier. 
*/

-------------------------------------------------------
-- recreation des index avec colonnes en cardinalite decroissante.
-------------------------------------------------------

-----------------------------------
-- rechercher index avec mauvais orde de colonne cf #05_10 SYSCAT.INDEXES colonnes index pas par cardinalite decroissante / comparaison des FIRSTKEYCARD (limite aux 4 premieres colonnes) / low cardinality indexes
-----------------------------------
DROP TABLE DBA.TAB99;
CREATE TABLE DBA.TAB99 (
 TABSCHEMA	VARCHAR (128)
,TABNAME	VARCHAR (128)	 
,INDSCHEMA	VARCHAR (128)
,INDNAME	VARCHAR (128)
,USER_DEFINED	SMALLINT -- 1 if this index was defined by a user and has not been dropped; 0 otherwise.
)
IN DBA;
COMMENT ON TABLE DBA.TAB99 IS 'table temporaire index avec colonnes pas en cardinalité décroissante';

INSERT INTO DBA.TAB99
WITH B (RAPPORT) -- rapport accepte entre coln et col a  droite
AS (
--VALUES (100)
VALUES (2)
)
SELECT
 A.TABSCHEMA
,A.TABNAME	
,A.INDSCHEMA
,A.INDNAME
,A.USER_DEFINED
FROM SYSCAT.INDEXES A, B
WHERE 1=1
AND A.TABSCHEMA NOT IN ('SYSIBM', 'SYSTOOLS')
AND A.TABSCHEMA LIKE 'SCHM%'
AND A.UNIQUERULE = 'P' -- Implements primary key
AND A.INDEXTYPE = 'REG' 
--AND TABSCHEMA = 'LEDMCIS'
--AND A.TABNAME =  'TR_SAD_DISCOUNT'
AND (
(A.FIRST2KEYCARD <> -1
AND RAPPORT * A.FIRSTKEYCARD < A.FIRST2KEYCARD)
OR 
(A.FIRST3KEYCARD <> -1
AND RAPPORT * A.FIRSTKEYCARD < A.FIRST3KEYCARD)
OR 
(A.FIRST4KEYCARD <> -1
AND RAPPORT * A.FIRSTKEYCARD < A.FIRST4KEYCARD)
OR 
(A.FIRST2KEYCARD <> -1 AND A.FIRST3KEYCARD <> -1
AND RAPPORT * A.FIRST2KEYCARD < A.FIRST3KEYCARD)
OR 
(A.FIRST2KEYCARD <> -1 AND A.FIRST4KEYCARD <> -1
AND RAPPORT * A.FIRST2KEYCARD < A.FIRST4KEYCARD)
OR 
(A.FIRST3KEYCARD <> -1 AND A.FIRST4KEYCARD <> -1
AND RAPPORT * A.FIRST3KEYCARD < A.FIRST4KEYCARD)
)
ORDER BY A.TABSCHEMA, A.TABNAME, A.INDNAME 
WITH UR
;

select T.* from DBA.TAB99 T
order by T.TABSCHEMA, T.TABNAME, T.INDSCHEMA, T.INDNAME
with UR; 

-- liste colonnes de l'index par cardinalité décroissante.
select 
 T.TABSCHEMA
,T.TABNAME
,T.INDSCHEMA
,T.INDNAME
,I.COLNAME
,C.COLCARD
from DBA.TAB99 T
INNER JOIN SYSCAT.INDEXCOLUSE I ON (T.INDSCHEMA = I.INDSCHEMA and T.INDNAME = I.INDNAME)
INNER JOIN SYSCAT.COLUMNS C ON (C.TABSCHEMA = T.TABSCHEMA and C.TABNAME = T.TABNAME and I.COLNAME = C.COLNAME)
order by T.TABSCHEMA, T.TABNAME, T.INDSCHEMA, T.INDNAME, C.COLCARD desc
with UR; 

-- liste colonnes de l'index par cardinalité décroissante. 
select 
 T.TABSCHEMA
,T.TABNAME
,T.INDSCHEMA
,T.INDNAME
,listagg(C.COLNAME,',') WITHIN GROUP(ORDER BY C.COLCARD desc) as LSTCOL
from DBA.TAB99 T
INNER JOIN SYSCAT.INDEXCOLUSE I ON (T.INDSCHEMA = I.INDSCHEMA and T.INDNAME = I.INDNAME)
INNER JOIN SYSCAT.COLUMNS C ON (C.TABSCHEMA = T.TABSCHEMA and C.TABNAME = T.TABNAME and I.COLNAME = C.COLNAME)
group by T.TABSCHEMA, T.TABNAME, T.INDSCHEMA, T.INDNAME
order by T.TABSCHEMA, T.TABNAME, T.INDSCHEMA, T.INDNAME
with UR; 

-- Ordre CREATE INDEX
select
'CREATE INDEX ' || trim(T.INDSCHEMA) || '.' || trim(T.INDNAME) || ' ON ' || trim(T.TABSCHEMA) || '.' || trim(T.TABNAME) ||
'(' || listagg(C.COLNAME,',') WITHIN GROUP(ORDER BY C.COLCARD desc) || ');' as CMD 
from DBA.TAB99 T
INNER JOIN SYSCAT.INDEXCOLUSE I ON (T.INDSCHEMA = I.INDSCHEMA and T.INDNAME = I.INDNAME)
INNER JOIN SYSCAT.COLUMNS C ON (C.TABSCHEMA = T.TABSCHEMA and C.TABNAME = T.TABNAME and I.COLNAME = C.COLNAME)
group by T.TABSCHEMA, T.TABNAME, T.INDSCHEMA, T.INDNAME
order by T.TABSCHEMA, T.TABNAME, T.INDSCHEMA, T.INDNAME
with UR; 

/* -------------------------------------------------
create nouvel index nom <tabschema>.<tabname>_PK_NEW
drop PK
drop ancien index si créé explicitement
rename index tabschema>.<tabname>_PK_NEW => tabschema>.<tabname>_PK 
creation PK
------------------------------------------------- */
select
'CREATE INDEX ' || trim(T.TABSCHEMA) || '.' || trim(T.TABNAME)  || '_PK_N ON ' || trim(T.TABSCHEMA) || '.' || trim(T.TABNAME) ||
'(' || listagg(C.COLNAME,',') WITHIN GROUP(ORDER BY C.COLCARD desc) || '); ' || 
'ALTER TABLE ' || trim(T.TABSCHEMA) || '.' || trim(T.TABNAME) || ' DROP PRIMARY KEY; ' ||
CASE WHEN T.USER_DEFINED = 1 then
'DROP INDEX ' || trim(T.INDSCHEMA) || '.' || trim(T.INDNAME) || '; '
   else ' ' 
end ||
'RENAME INDEX ' || trim(T.TABSCHEMA) || '.' || trim(T.TABNAME)  || '_PK_N TO ' ||  trim(T.TABNAME)  || '_PK;' ||
'ALTER TABLE ' || trim(T.TABSCHEMA) || '.' || trim(T.TABNAME) || ' ADD PRIMARY KEY; ' 
from DBA.TAB99 T
INNER JOIN SYSCAT.INDEXCOLUSE I ON (T.INDSCHEMA = I.INDSCHEMA and T.INDNAME = I.INDNAME)
INNER JOIN SYSCAT.COLUMNS C ON (C.TABSCHEMA = T.TABSCHEMA and C.TABNAME = T.TABNAME and I.COLNAME = C.COLNAME)
group by T.TABSCHEMA, T.TABNAME, T.INDSCHEMA, T.INDNAME, T.USER_DEFINED
order by T.TABSCHEMA, T.TABNAME, T.INDSCHEMA, T.INDNAME
with UR; 

/*
 CREATE INDEX SCHM3.RBA_FRAUD_PK_N ON SCHM3.RBA_FRAUD(URID,PRIMARYURID,PRIMARY_INSTANCE_ID); ALTER TABLE SCHM3.RBA_FRAUD DROP PRIMARY KEY; DROP INDEX SCHM3.RBA_FRAUD_PK; RENAME INDEX SCHM3.RBA_FRAUD_PK_N TO RBA_FRAUD_PK;ALTER TABLE SCHM3.RBA_FRAUD ADD PRIMARY KEY; 
 CREATE INDEX SCHM3.RBA_NOTIFICATIONS_PK_N ON SCHM3.RBA_NOTIFICATIONS(PRIMARYURID,PRIMARY_INSTANCE_ID); ALTER TABLE SCHM3.RBA_NOTIFICATIONS DROP PRIMARY KEY; DROP INDEX SCHM3.RBA_NOTIFICATIONS_PK; RENAME INDEX SCHM3.RBA_NOTIFICATIONS_PK_N TO RBA_NOTIFICATIONS_PK;ALTER TABLE SCHM3.RBA_NOTIFICATIONS ADD PRIMARY KEY; 
 CREATE INDEX SCHM3.RBA_TRANSACTIONS_PK_N ON SCHM3.RBA_TRANSACTIONS(PRIMARY_URID,PRIMARY_INSTANCE_ID); ALTER TABLE SCHM3.RBA_TRANSACTIONS DROP PRIMARY KEY; DROP INDEX SCHM3.RBA_TRANSACTIONS_PK; RENAME INDEX SCHM3.RBA_TRANSACTIONS_PK_N TO RBA_TRANSACTIONS_PK;ALTER TABLE SCHM3.RBA_TRANSACTIONS ADD PRIMARY KEY; 
 CREATE INDEX SCHM5.IPTR_TRANSACTIONS_PK_N ON SCHM5.IPTR_TRANSACTIONS(PRIMARY_URID,PRIMARY_INSTANCE_ID); ALTER TABLE SCHM5.IPTR_TRANSACTIONS DROP PRIMARY KEY;  RENAME INDEX SCHM5.IPTR_TRANSACTIONS_PK_N TO IPTR_TRANSACTIONS_PK;ALTER TABLE SCHM5.IPTR_TRANSACTIONS ADD PRIMARY KEY; 
 CREATE INDEX SCHM5.SCT_TRANSACTIONS_PK_N ON SCHM5.SCT_TRANSACTIONS(PRIMARY_URID,PRIMARY_INSTANCE_ID); ALTER TABLE SCHM5.SCT_TRANSACTIONS DROP PRIMARY KEY;  RENAME INDEX SCHM5.SCT_TRANSACTIONS_PK_N TO SCT_TRANSACTIONS_PK;ALTER TABLE SCHM5.SCT_TRANSACTIONS ADD PRIMARY KEY; 
 CREATE INDEX SCHM5.SDD_B2B_TRANSACTIONS_PK_N ON SCHM5.SDD_B2B_TRANSACTIONS(PRIMARY_URID,PRIMARY_INSTANCE_ID); ALTER TABLE SCHM5.SDD_B2B_TRANSACTIONS DROP PRIMARY KEY;  RENAME INDEX SCHM5.SDD_B2B_TRANSACTIONS_PK_N TO SDD_B2B_TRANSACTIONS_PK;ALTER TABLE SCHM5.SDD_B2B_TRANSACTIONS ADD PRIMARY KEY; 
 CREATE INDEX SCHM5.SDD_TRANSACTIONS_PK_N ON SCHM5.SDD_TRANSACTIONS(PRIMARY_URID,PRIMARY_INSTANCE_ID); ALTER TABLE SCHM5.SDD_TRANSACTIONS DROP PRIMARY KEY;  RENAME INDEX SCHM5.SDD_TRANSACTIONS_PK_N TO SDD_TRANSACTIONS_PK;ALTER TABLE SCHM5.SDD_TRANSACTIONS ADD PRIMARY KEY; 
 CREATE INDEX SCHM5.STATS_M_BIC_PK_N ON SCHM5.STATS_M_BIC(BIC,CREATION_MONTH,STATUS,TYPE,CREATION_YEAR,ROLE); ALTER TABLE SCHM5.STATS_M_BIC DROP PRIMARY KEY; DROP INDEX SCHM5.STATS_M_BIC_PK; RENAME INDEX SCHM5.STATS_M_BIC_PK_N TO STATS_M_BIC_PK;ALTER TABLE SCHM5.STATS_M_BIC ADD PRIMARY KEY; 
 CREATE INDEX SCHM5.STATS_M_CREDITOR_PK_N ON SCHM5.STATS_M_CREDITOR(CREDITOR_IBAN_ALIAS,CREATION_MONTH,TYPE,CREATION_YEAR); ALTER TABLE SCHM5.STATS_M_CREDITOR DROP PRIMARY KEY; DROP INDEX SCHM5.STATS_M_CREDITOR_PK; RENAME INDEX SCHM5.STATS_M_CREDITOR_PK_N TO STATS_M_CREDITOR_PK;ALTER TABLE SCHM5.STATS_M_CREDITOR ADD PRIMARY KEY; 
 CREATE INDEX SCHM5.STATS_M_DEBTOR_PK_N ON SCHM5.STATS_M_DEBTOR(DEBTOR_IBAN_ALIAS,CREATION_MONTH,TYPE,CREATION_YEAR); ALTER TABLE SCHM5.STATS_M_DEBTOR DROP PRIMARY KEY;  RENAME INDEX SCHM5.STATS_M_DEBTOR_PK_N TO STATS_M_DEBTOR_PK;ALTER TABLE SCHM5.STATS_M_DEBTOR ADD PRIMARY KEY; 
 CREATE INDEX SCHM5.STATS_M_ICS_PK_N ON SCHM5.STATS_M_ICS(CREDITOR_SCHEME_ID,CREATION_MONTH,CREATION_YEAR,TYPE); ALTER TABLE SCHM5.STATS_M_ICS DROP PRIMARY KEY; DROP INDEX SCHM5.STATS_M_ICS_PK; RENAME INDEX SCHM5.STATS_M_ICS_PK_N TO STATS_M_ICS_PK;ALTER TABLE SCHM5.STATS_M_ICS ADD PRIMARY KEY; 
*/
