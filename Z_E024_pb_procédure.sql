DROP FUNCTION "SIEBEL  "."NEXTSEQ";
-- original => -451
CREATE FUNCTION "SIEBEL  "."NEXTSEQ"
                (
                  INTEGER
                )

                RETURNS  DECIMAL(9, 0)
                SPECIFIC NEXTSEQ
                EXTERNAL NAME 'siebproc!nextseq'
                LANGUAGE C
                PARAMETER STYLE DB2SQL
                VARIANT
                NOT FENCED THREADSAFE
                NOT NULL CALL
                NO SQL
                EXTERNAL ACTION
                SCRATCHPAD
                NO FINAL CALL
                ALLOW PARALLEL
                DBINFO;
-- test  avec INTEGER              
-- The range of large integers is -2,147,483,648 to 2,147,483,647.
-- plus grand que  DECIMAL(9, 0)
CREATE FUNCTION "SIEBEL  "."NEXTSEQ"
                (
                  INTEGER
                )

                RETURNS  INTEGER
                SPECIFIC NEXTSEQ
                EXTERNAL NAME 'siebproc!nextseq'
                LANGUAGE C
                PARAMETER STYLE DB2SQL
                VARIANT
                NOT FENCED THREADSAFE
                NOT NULL CALL
                NO SQL
                EXTERNAL ACTION
                SCRATCHPAD
                NO FINAL CALL
                ALLOW PARALLEL
                DBINFO;

-- version JMB cast DOUBLE 27/07/15
CREATE FUNCTION "SIEBEL  "."NEXTSEQ"
                (
                  INTEGER
                )

                RETURNS  DECIMAL(9, 0) CAST FROM DOUBLE
                SPECIFIC NEXTSEQ
                EXTERNAL NAME 'siebproc!nextseq'
                LANGUAGE C
                PARAMETER STYLE DB2SQL
                VARIANT
                NOT FENCED THREADSAFE
                NOT NULL CALL
                NO SQL
                EXTERNAL ACTION
                SCRATCHPAD
                NO FINAL CALL
                ALLOW PARALLEL
                DBINFO;



VALUES SIEBEL.NEXTSEQ(INTEGER(0));

--select * from syscat.funcparms where funcname='NEXTSEQ';
SELECT
 A.ROWTYPE 
,A.ORDINAL 
,A.PARMNAME 
,A.TYPESCHEMA 
,A.TYPENAME 
,A.LENGTH 
,A.SCALE 
,A.CODEPAGE 
,A.CAST_FUNCID 
FROM syscat.funcparms A
where funcname='NEXTSEQ';














                