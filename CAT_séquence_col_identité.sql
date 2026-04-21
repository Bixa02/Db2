---------------------------------------------------------------------
-- §04B_00 SYSCAT.SEQUENCES séquences et colonnes identité 
---------------------------------------------------------------------
-- SEQSCHEMA	VARCHAR (128)	 	Schema name of the sequence.
-- SEQNAME	VARCHAR (128)	 	Unqualified name of the sequence.
-- DEFINER1	VARCHAR (128)	 	Authorization ID under which the sequence was created.
-- DEFINERTYPE	CHAR (1)	 	
--   S = The definer is the system
--   U = The definer is a individual user
-- OWNER	VARCHAR (128)	 	Authorization ID under which the sequence was created.
-- OWNERTYPE	CHAR (1)	 	
--   S = The owner is the system
--   U = The owner is an individual user
-- SEQID	INTEGER	 	Identifier for the sequence.
-- SEQTYPE	CHAR (1)	 	Type of sequence.
--   I = Identity sequence
--   S = Regular sequence
-- INCREMENT	DECIMAL (31,0)	 	Increment value.
-- START	DECIMAL (31,0)	 	Start value of the sequence.
-- MAXVALUE	DECIMAL (31,0)	 	Maximum value of the sequence.
-- MINVALUE	DECIMAL (31,0)	 	Minimum value of the sequence.
-- NEXTCACHEFIRSTVALUE	DECIMAL (31,0)	Y	The first value available to be assigned in the next cache block. If no caching, the next value available to be assigned.
-- CYCLE	CHAR (1)	 	Indicates whether or not the sequence can continue to generate values after reaching its maximum or minimum value.
--   N = Sequence cannot cycle
--   Y = Sequence can cycle
-- CACHE	INTEGER	 	Number of sequence values to pre-allocate in memory for faster access. 0 indicates that values of the sequence are not to be preallocated. In a partitioned database, this value applies to each database partition.
-- ORDER	CHAR (1)	 	Indicates whether or not the sequence numbers must be generated in order of request.
--   N = Sequence numbers are not required to be generated in order of request
--   Y = Sequence numbers must be generated in order of request
-- DATATYPEID	INTEGER	 	For built-in types, the internal identifier of the built-in type. For distinct types, the internal identifier of the distinct type.
-- SOURCETYPEID	INTEGER	 	For a built-in type, this has a value of 0. For a distinct type, this is the internal identifier of the built-in type that is the source type for the distinct type.
-- CREATE_TIME	TIMESTAMP	 	Time at which the sequence was created.
-- ALTER_TIME	TIMESTAMP	 	Time at which the sequence was last altered.
-- PRECISION	SMALLINT	 	Precision of the data type of the sequence. Possible values are:
--   5 = SMALLINT
--   10 = INTEGER
--   19 = BIGINT
-- For DECIMAL, it is the precision of the specified DECIMAL data type.
-- ORIGIN	CHAR (1)	 	Origin of the sequence.
--   S = System-generated sequence
--   U = User-generated sequence
-- REMARKS	VARCHAR (254)	Y	User-provided comments, or null.
---------------------------------------------------------------------
SELECT
 A.SEQSCHEMA
,A.SEQNAME
,A.DEFINER
,A.DEFINERTYPE
,A.OWNER
,A.OWNERTYPE
,A.SEQID
,A.SEQTYPE
,A.INCREMENT
,A.START
,A.MAXVALUE
,A.MINVALUE
,A.NEXTCACHEFIRSTVALUE
,A.CYCLE
,A.CACHE
,A.ORDER
,A.DATATYPEID
,A.SOURCETYPEID
,A.CREATE_TIME
,A.ALTER_TIME
,A.PRECISION
,A.ORIGIN
,A.REMARKS
FROM SYSCAT.SEQUENCES A
WHERE 1=1
AND A.SEQSCHEMA <> 'SYSIBM' 
AND A.ORIGIN = 'U'
--AND A.SEQTYPE = 'I' -- I = Identity sequence / S = Regular sequence
ORDER BY A.SEQTYPE DESC
,SEQSCHEMA, SEQNAME
WITH UR;

---------------------------------------------------------------------
-- §04B_01 SYSCAT.SEQUENCES valeur courante des séquences 
---------------------------------------------------------------------
SELECT
 A.SEQSCHEMA
,A.SEQNAME
,A.NEXTCACHEFIRSTVALUE -- 9.7
FROM SYSCAT.SEQUENCES A
WHERE 1=1
AND A.SEQTYPE = 'S' -- I = Identity sequence / S = Regular sequence
AND A.SEQSCHEMA <> 'SYSIBM'
ORDER BY A.SEQSCHEMA, A.SEQTYPE, A.SEQNAME
WITH UR;


SELECT IDENTITY_VAL_LOCAL() as myKey 
from SYSIBM.DUAL FOR READ ONLY;  


---------------------------------------------------------------------
 
---------------------------------------------------------------------
ALTER TABLE SCH01.TAB01 ALTER COLUMN COL1L RESTART WITH 68179;

-- §04B 20 génération ALTER SEQUENCE
-- §04B 30 SYSCAT.SEQUENCES * SYSCAT.TABLES * SYSCAT.COLUMNS valeur courantes des colonnes identité 
-- §04B 31 génération alter table colonne identité


---------------------------------------------------------------------
-- §04B_20 génération ALTER SEQUENCE
-- ex :ALTER SEQUENCE W02A.QWO0703 RESTART WITH 1000055639; 
---------------------------------------------------------------------
SELECT
'ALTER SEQUENCE ' || trim(A.SEQSCHEMA) || '.' || A.SEQNAME || ' RESTART WITH ' || A.NEXTCACHEFIRSTVALUE || ';'
FROM SYSCAT.SEQUENCES A
WHERE 1=1
AND A.SEQTYPE = 'S' -- I = Identity sequence / S = Regular sequence
AND A.SEQSCHEMA <> 'SYSIBM'
ORDER BY A.SEQSCHEMA, A.SEQTYPE, A.SEQNAME
WITH UR;

---------------------------------------------------------------------
-- §04B_30 SYSCAT.SEQUENCES * SYSCAT.TABLES * SYSCAT.COLUMNS valeur courantes des colonnes identité 
---------------------------------------------------------------------
select 
t.tabschema, t.tabname, c.colname
--,s.*
,s.NEXTCACHEFIRSTVALUE -- 9.7
from syscat.sequences s join syscat.tables t on
(s.seqschema = t.tabschema and s.create_time = t.create_time)
join syscat.columns c on
(t.tabschema = c.tabschema and t.tabname = c.tabname)
WHERE 1=1
and s.seqname like 'SQL%'
and c.identity = 'Y' -- colonnes identité 
ORDER BY t.tabschema, t.tabname, c.colname
WITH UR;

-- PROD
-- TABSCHEMA TABNAME COLNAME      NEXTCACHEFIRSTVALUE
 --------- ------- ------------ -------------------
-- B00A      TBR101  ID_LIEN_ENTP             1721251
-- B00A      TBR103  ID_LIEN_ETAB             1838573
-- B00A      TBR105  ID_LIEN_INDV            21504106

---------------------------------------------------------------------
-- §04B_31 génération alter table colonne identité
-- ex: ALTER TABLE SCH01.TAB01 ALTER COLUMN COL1L RESTART WITH 68179;
---------------------------------------------------------------------
select 
'ALTER TABLE ' || trim(t.tabschema) || '.' || t.tabname || 
' ALTER COLUMN '|| c.colname || ' RESTART WITH ' || s.NEXTCACHEFIRSTVALUE || ';'
from syscat.sequences s join syscat.tables t on
(s.seqschema = t.tabschema and s.create_time = t.create_time)
join syscat.columns c on
(t.tabschema = c.tabschema and t.tabname = c.tabname)
WHERE 1=1
and s.seqname like 'SQL%'
and c.identity = 'Y' -- colonnes identité 
ORDER BY t.tabschema, t.tabname, c.colname
WITH UR;


select max(ID_DMD) + 1 from W02A.TWO709 WITH UR;
select * from W01A.TWO5A0 WITH UR;


-- Recherche valeur une séquence (l’incrémente)
select NextVal for W02A.QWO0703 from sysibm.SYSDUMMY1;
-- 1000055639
-- MAJ nextval d’une séquence
--ALTER SEQUENCE W02A.QWO0703 RESTART WITH 1000055639;



---------------------------------------------------------------------
-- §04B_21 ALTER TABLE MAJ valeur d'une colonne identité 
---------------------------------------------------------------------
ALTER TABLE SCH01.TAB01 ALTER COLUMN COL1L RESTART WITH 68179;


---------------------------------------------------------------------
DROP SEQUENCE SEQ01;
DROP SEQUENCE SEQ02;

CREATE SEQUENCE SEQ01
START WITH 1
INCREMENT BY 1
NO MAXVALUE
NO CYCLE
CACHE 5;

CREATE SEQUENCE SEQ02
START WITH 1
INCREMENT BY 1
NO MAXVALUE
NO CYCLE
NO CACHE
;


SELECT
 A.SEQSCHEMA
,A.SEQNAME
,A.NEXTCACHEFIRSTVALUE -- 9.7
FROM SYSCAT.SEQUENCES A
WHERE 1=1
AND A.SEQTYPE = 'S' -- I = Identity sequence / S = Regular sequence
AND A.SEQSCHEMA <> 'SYSIBM'
ORDER BY A.SEQSCHEMA, A.SEQTYPE, A.SEQNAME
WITH UR;

--SEQSCHEMA SEQNAME NEXTCACHEFIRSTVALUE
-- --------- ------- -------------------
-- INET      SEQ01                     1
-- INET      SEQ02                     1


select NextVal for INET.SEQ01 from sysibm.SYSDUMMY1;
-- > 1
select NextVal for INET.SEQ02 from sysibm.SYSDUMMY1;
-- > 1


SELECT
 A.SEQSCHEMA
,A.SEQNAME
,A.NEXTCACHEFIRSTVALUE -- 9.7
FROM SYSCAT.SEQUENCES A
WHERE 1=1
AND A.SEQTYPE = 'S' -- I = Identity sequence / S = Regular sequence
AND A.SEQSCHEMA <> 'SYSIBM'
ORDER BY A.SEQSCHEMA, A.SEQTYPE, A.SEQNAME
WITH UR;


--SEQSCHEMA SEQNAME NEXTCACHEFIRSTVALUE
-- --------- ------- -------------------
-- INET      SEQ01                     6
-- INET      SEQ02                     2

-- backup et restore:
--  db2 backup db TEST01 TO /db2/backup
-- db2 restore DB TEST01 TAKEN AT 20170418193501 REPLACE EXISTING
--  db2 rollforward DB TEST01 TO END OF BACKUP AND COMPLETE

SELECT
 A.SEQSCHEMA
,A.SEQNAME
,A.NEXTCACHEFIRSTVALUE -- 9.7
FROM SYSCAT.SEQUENCES A
WHERE 1=1
AND A.SEQTYPE = 'S' -- I = Identity sequence / S = Regular sequence
AND A.SEQSCHEMA <> 'SYSIBM'
ORDER BY A.SEQSCHEMA, A.SEQTYPE, A.SEQNAME
WITH UR;

--SEQSCHEMA SEQNAME NEXTCACHEFIRSTVALUE
-- --------- ------- -------------------
-- INET      SEQ01                     6
-- INET      SEQ02                     2


select NextVal for INET.SEQ01 from sysibm.SYSDUMMY1;
-- > 6
select NextVal for INET.SEQ02 from sysibm.SYSDUMMY1;
-- > 2


