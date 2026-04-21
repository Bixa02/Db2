------------------------------------------------------------------
-- DGTT Declared Global Temporary Table 
------------------------------------------------------------------

--- créer sous SAMPLE
--DROP TABLE TEST.TABLOG;
--CREATE TABLE TEST.TABLOG ( COD_TRT CHAR(10) not null , TMP_DEB timestamp not null, TMP_FIN timestamp)
--IN DBA_TBS;

declare global temporary table 
session.TIME(STEP	CHAR(20), TMP_DEB TIMESTAMP, TMP_FIN TIMESTAMP) 
on commit preserve rows not logged with replace
;

INSERT INTO session.TIME VALUES ('N_01', current timestamp, null);
UPDATE session.TIME SET TMP_FIN = current timestamp + 1 minute WHERE STEP = 'N_01';

INSERT INTO session.TIME VALUES ('N_02', current timestamp, null);
UPDATE session.TIME SET TMP_FIN = current timestamp + 2 minute WHERE STEP = 'N_02';

SELECT STEP, TMP_DEB, TMP_FIN, TIMESTAMPDIFF(2, CAST(tmp_fin - tmp_deb AS CHAR(22))) AS DIFF_sec from session.TIME;
  
SELECT AVG(TIMESTAMPDIFF(2, CAST(tmp_fin - tmp_deb AS CHAR(22)))) AS AVG_N from session.TIME WHERE STEP like 'N%';  

CALL SYSPROC.ADMIN_CMD ('runstats on table session.TIME ');


-- §110_70 00 SYSIBMADM.ADMINTEMPTABLES information for created temporary tables CGTT and declared temporary tables DGTT
SELECT *
   FROM SYSIBMADM.ADMINTEMPTABLES 
 ;

-- §110_71 00 SYSIBMADM.ADMINTEMPCOLUMNS information for columns on created temporary tables CGTT and declared temporary tables DGTT
SELECT * FROM SYSIBMADM.ADMINTEMPCOLUMNS
WHERE 1= 1
;



------------------------------------
declare global temporary table 
session.TIME01(STEP	CHAR(20), TMP_DEB TIMESTAMP, TMP_FIN TIMESTAMP)
 on commit preserve rows not logged with replace
;

declare global temporary table 
session.TIME02(STEP	CHAR(20), TMP_DEB TIMESTAMP, TMP_FIN TIMESTAMP)
 on commit preserve rows not logged with replace
 in  TEMPUSR16_01_END
 -- in  TEMPUSR08 -- FQW
;

INSERT INTO session.TIME01 VALUES ('N_01', current timestamp, null);
INSERT INTO session.TIME02 VALUES ('N_01', current timestamp, null);



