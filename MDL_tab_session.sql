--- créer sous UCMW
--DROP TABLE TEST.TABLOG;
--CREATE TABLE TEST.TABLOG ( COD_TRT CHAR(10) not null , TMP_DEB timestamp not null, TMP_FIN timestamp)
--IN DBA_TBS;

declare global temporary table session.TIME(STEP	CHAR(20), TMP_DEB TIMESTAMP, TMP_FIN TIMESTAMP) on commit preserve rows
-- in SYSTOOLSTMPSPACE
;

INSERT INTO session.TIME VALUES ('N_01', current timestamp, null);
UPDATE session.TIME SET TMP_FIN = current timestamp + 1 minute WHERE STEP = 'N_01';

INSERT INTO session.TIME VALUES ('N_02', current timestamp, null);
UPDATE session.TIME SET TMP_FIN = current timestamp + 2 minute WHERE STEP = 'N_02';

SELECT STEP, TMP_DEB, TMP_FIN, TIMESTAMPDIFF(2, CAST(tmp_fin - tmp_deb AS CHAR(22))) AS DIFF_sec from session.TIME;
  
SELECT AVG(TIMESTAMPDIFF(2, CAST(tmp_fin - tmp_deb AS CHAR(22)))) AS AVG_N from session.TIME WHERE STEP like 'N%';  

------------------------------------
declare global temporary table 
session.TIME01(STEP	CHAR(20), TMP_DEB TIMESTAMP, TMP_FIN TIMESTAMP)
 on commit preserve rows
;

declare global temporary table 
session.TIME02(STEP	CHAR(20), TMP_DEB TIMESTAMP, TMP_FIN TIMESTAMP)
 on commit preserve rows
 in  TEMPUSR16_01_END
 -- in  TEMPUSR08 -- FQW
;

INSERT INTO session.TIME01 VALUES ('N_01', current timestamp, null);
INSERT INTO session.TIME02 VALUES ('N_01', current timestamp, null);

SELECT
 A.SNAPSHOT_TIMESTAMP
,A.TABSCHEMA
,A.TABNAME
,A.TAB_TYPE
,A.DATA_OBJECT_PAGES
,A.INDEX_OBJECT_PAGES
,A.LOB_OBJECT_PAGES
,A.LONG_OBJECT_PAGES
,A.XDA_OBJECT_PAGES	
,A.ROWS_READ		
,A.ROWS_WRITTEN	
,A.OVERFLOW_ACCESSES	
,A.PAGE_REORGS	
,A.DBPARTITIONNUM
,A.TBSP_ID
,A.DATA_PARTITION_ID
FROM SYSIBMADM.SNAPTAB A
WHERE 1=1
AND A.TAB_TYPE NOT IN ('CATALOG_TABLE')
--AND A.TABSCHEMA = 'CMWSYS'
AND A.TABNAME like 'TIME%'
ORDER BY A.TABNAME, A.DBPARTITIONNUM, A.TABSCHEMA 
FOR FETCH ONLY;

-- $10_05 SYSCAT.TBSPACEAUTH droit sur les tablespaces
-- $10_06 SYSCAT.TBSPACEAUTH * SYSCAT.TABLESPACES users autorisés aux tbs user


---------------------------------------------
-- $10_05 SYSCAT.TBSPACEAUTH droit sur les tablespaces
-- Each row represents a user or group that has been granted the USE privilege on a particular table space in the database.
---------------------------------------------
-- GRANTOR	VARCHAR (128)	 	Grantor of the privilege.
-- GRANTORTYPE	CHAR (1)	 	
--   S = Grantor is the system
--   U = Grantor is an individual user
-- GRANTEE	VARCHAR (128)	 	Holder of the privilege.
-- GRANTEETYPE	CHAR (1)	 	
--   G = Grantee is a group
--   R = Grantee is a role
--   U = Grantee is an individual user
-- TBSPACE	VARCHAR (128)	 	Name of the table space.
-- USEAUTH	CHAR (1)	 	Privilege to create tables within the table space.
--   G = Held and grantable
--   N = Not held
--   Y = Held
---------------------------------------------
SELECT 
 A.GRANTOR
,A.GRANTORTYPE
,A.GRANTEE
,A.GRANTEETYPE
,A.TBSPACE
,A.USEAUTH
FROM SYSCAT.TBSPACEAUTH A
WHERE  1 = 1 
--AND A.GRANTEE = 'X108810'
AND A.TBSPACE = 'TEMPUSR16_01_END'
ORDER BY A.TBSPACE
for fetch only;

---------------------------------------------
-- $10_06 SYSCAT.TBSPACEAUTH * SYSCAT.TABLESPACES users autorisés aux tbs user
--------------------------------------------- 
SELECT 
 A.GRANTOR
,A.GRANTORTYPE
,A.GRANTEE
,A.GRANTEETYPE
,A.TBSPACE
,B.TBSPACEID
,A.USEAUTH
FROM SYSCAT.TBSPACEAUTH A
INNER JOIN SYSCAT.TABLESPACES B
ON (A.TBSPACE = B.TBSPACE)
WHERE  1 = 1 
and B.DATATYPE = 'U' 
--AND A.GRANTEE = 'X108810'
--AND A.TBSPACE = 'TEMPUSR16_01_END'
ORDER BY A.TBSPACE
for fetch only;

-- db2 "revoke use of tablespace SYSTOOLSTMPSPACE from public"
-- db2 "grant use of tablespace TEMPUSR16_01_END to MSTRBADM"
-- db2 "revoke use of tablespace TEMPUSR16_01_END from MSTRBADM"
-- db2 "grant use of tablespace TEMPUSR16_01_END to public"
 










