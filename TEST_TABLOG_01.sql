--- 
INSERT INTO TEST.TABLOG (COD_TRT, TMP_DEB) VALUES ('TRT01', current timestamp);

UPDATE TEST.TABLOG set TMP_FIN = current timestamp 
where COD_TRT = 'TRT01' and TMP_FIN is null;    	

select * from TEST.TABLOG;









