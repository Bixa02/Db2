--- créer sous UCMW
--DROP TABLE TEST.TABLOG;
--CREATE TABLE TEST.TABLOG ( COD_TRT CHAR(10) not null , TMP_DEB timestamp not null, TMP_FIN timestamp)
--IN DBA_TBS;

declare global temporary table session.TIME(STEP	CHAR(20), TMP_DEB TIMESTAMP, TMP_FIN TIMESTAMP) 
in TEMPUSR08 on commit preserve rows;

INSERT INTO session.TIME VALUES ('N_01', current timestamp, null);
UPDATE session.TIME SET TMP_FIN = current timestamp + 1 minute WHERE STEP = 'N_01';

INSERT INTO session.TIME VALUES ('N_02', current timestamp, null);
UPDATE session.TIME SET TMP_FIN = current timestamp + 2 minute WHERE STEP = 'N_02';

SELECT STEP, TMP_DEB, TMP_FIN, TIMESTAMPDIFF(2, CAST(tmp_fin - tmp_deb AS CHAR(22))) AS DIFF_sec from session.TIME;
  
SELECT AVG(TIMESTAMPDIFF(2, CAST(tmp_fin - tmp_deb AS CHAR(22)))) AS AVG_N from session.TIME WHERE STEP like 'N%';  












