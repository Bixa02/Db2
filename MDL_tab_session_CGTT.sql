------------------------------------------------------------------
-- CGTT Created Global Temporary Table 
-- une table temporaire créée apparait dans le catalogue
-- chaque user en voit une instance propre
-- on peut utiliser un schéma
------------------------------------------------------------------
CREATE SCHEMA TMPTAB;
COMMENT ON SCHEMA TMPTAB IS 'Created Global Temporary Table';

DROP table TMPTAB.TIME;

CREATE global temporary table 
TMPTAB.TIME(STEP	CHAR(20), TMP_DEB TIMESTAMP, TMP_FIN TIMESTAMP) on commit preserve rows
;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE TMPTAB.TIME TO USER USR01;

INSERT INTO TMPTAB.TIME VALUES ('N_01', current timestamp, null);
UPDATE TMPTAB.TIME SET TMP_FIN = current timestamp + 1 minute WHERE STEP = 'N_01';

INSERT INTO TMPTAB.TIME VALUES ('N_02', current timestamp, null);
UPDATE TMPTAB.TIME SET TMP_FIN = current timestamp + 2 minute WHERE STEP = 'N_02';

SELECT STEP, TMP_DEB, TMP_FIN, TIMESTAMPDIFF(2, CAST(tmp_fin - tmp_deb AS CHAR(22))) AS DIFF_sec from TMPTAB.TIME;
  
SELECT AVG(TIMESTAMPDIFF(2, CAST(tmp_fin - tmp_deb AS CHAR(22)))) AS AVG_N from TMPTAB.TIME WHERE STEP like 'N%';  


SELECT * FROM TMPTAB.TIME;


-- §110_70 00 SYSIBMADM.ADMINTEMPTABLES information for created temporary tables CGTT and declared temporary tables DGTT
SELECT *
   FROM SYSIBMADM.ADMINTEMPTABLES 
 ;

------------------------------------
-- visu dans catalogue
-----------------------
-- TYPE	CHAR (1)	 	Type of object.
-- 	A = Alias
-- 	G = Created temporary table
-- 	H = Hierarchy table
-- 	L = Detached table
-- 	N = Nickname
-- 	S = Materialized query table
-- 	T = Table (untyped)
-- 	U = Typed table
-- 	V = View (untyped)
-- 	W = Typed view

-----------------------
SELECT  
a.TABSCHEMA, 
a.TABNAME,
a.OWNER,
a.OWNERTYPE,
a.TYPE,
a.STATUS,
a.BASE_TABSCHEMA,
a.BASE_TABNAME,
a.ROWTYPESCHEMA,
a.ROWTYPENAME,
a.CREATE_TIME,
a.ALTER_TIME,
a.INVALIDATE_TIME,
a.STATS_TIME,
a.COLCOUNT,
a.TABLEID,
a.TBSPACEID,
-- a.LASTUSED, -- 9.7
a.CARD,
a.NPAGES,
a.FPAGES,
a.TBSPACE,
a.INDEX_TBSPACE,
a.LONG_TBSPACE,
a.PARENTS,
a.CHILDREN,
a.SELFREFS,
a.KEYCOLUMNS,
a.KEYINDEXID,
a.KEYUNIQUE,
a.CHECKCOUNT,
a.DATACAPTURE,
a.CONST_CHECKED,
a.PMAP_ID	,	
a.PARTITION_MODE,
a.PCTFREE,
a.APPEND_MODE,
a.REFRESH,
a.REFRESH_TIME,
a.LOCKSIZE,
a.VOLATILE,
a.ROW_FORMAT,
a.PROPERTY,
a.STATISTICS_PROFILE,
a.COMPRESSION,
a.ACCESS_MODE,
a.CLUSTERED,
a.ACTIVE_BLOCKS,
a.DROPRULE,
a.MAXFREESPACESEARCH,
a.AVGCOMPRESSEDROWSIZE,
a.AVGROWCOMPRESSIONRATIO,
a.AVGROWSIZE,
a.PCTROWSCOMPRESSED,
a.LOGINDEXBUILD,
a.CODEPAGE,
a.COLLATIONSCHEMA,
a.COLLATIONNAME,
a.COLLATIONSCHEMA_ORDERBY,
a.COLLATIONNAME_ORDERBY,
a.ENCODING_SCHEME,
a.PCTPAGESSAVED,
a.LAST_REGEN_TIME,
a.SECPOLICYID,
a.PROTECTIONGRANULARITY,
a.AUDITPOLICYID,
a.AUDITPOLICYNAME,
a.DEFINER,
a.REMARKS
FROM SYSCAT.TABLES a
WHERE 1=1 
and a.type = 'G' -- Created temporary table
ORDER BY TABNAME
 FOR FETCH ONLY;









