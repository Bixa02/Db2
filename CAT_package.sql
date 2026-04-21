-------------------------------------------------------
-- §041_00 SYSCAT.PACKAGEDEP toutes col
-------------------------------------------------------
-- PKGSCHEMA	VARCHAR (128)	 	Schema name of the package.
-- PKGNAME	VARCHAR (128)	 	Unqualified name of the package.
-- BINDER	VARCHAR (128)	 	Binder of the package.
-- BINDERTYPE	CHAR (1)	 	
-- 	U = Binder is an individual user
-- BTYPE	CHAR (1)	 	Type of object on which there is a dependency. Possible values are:
-- 	A = Table alias
-- 	B = Trigger
-- 	D = Server definition
-- 	F = Routine
-- 	G = Global temporary table
-- 	I = Index
-- 	M = Function mapping
-- 	N = Nickname
-- 	O = Privilege dependency on all subtables or subviews in a table or view hierarchy
-- 	P = Page size
-- 	Q = Sequence object
-- 	R = User-defined data type
-- 	S = Materialized query table
-- 	T = Table (untyped)
-- 	U = Typed table
-- 	V = View (untyped)
-- 	W = Typed view
-- 	Z = XSR object
-- 	m = Module
-- 	n = Database partition group
-- 	q = Sequence alias
-- 	u = Module alias
-- 	v = Global variable
-- 	4 = Application-period temporal table
-- 	5 = System-period temporal table
-- BSCHEMA	VARCHAR (128)	 	Schema name of an object on which the package depends.
-- BMODULENAME	VARCHAR (128)	Y	Unqualified name of the module to which the object on which a dependency belongs. The null value if not a module object.
-- BNAME	VARCHAR (128)	 	Unqualified name of an object on which the package depends.
-- BMODULEID	INTEGER	Y	Identifier for the module of the object on which there is a dependency.
-- TABAUTH	SMALLINT	Y	If BTYPE is 'O', 'S', 'T', 'U', 'V', 'W', or 'v', encodes the privileges that are required by this package (SELECT, INSERT, UPDATE, or DELETE).
-- VARAUTH	SMALLINT	Y	If BTYPE is 'v', encodes the privileges that are required by this package (READ or WRITE).
-- UNIQUE_ID	CHAR (8) FOR BIT DATA	 	Identifier for a specific package when multiple packages having the same name exist.
-- PKGVERSION	VARCHAR (64)	Y	Version identifier for the package.
-------------------------------------------------------
SELECT 
 substr(A.PKGSCHEMA,1,12) AS PKGSCHEMA 
,substr(A.PKGNAME,1,15) AS PKGNAME
,substr(A.BINDER,1,10) AS BINDER
,A.BINDERTYPE
,A.BTYPE
,substr(A.BSCHEMA,1,20) AS BSCHEMA
,substr(A.BMODULENAME,1,20) AS BMODULENAME
,substr(A.BNAME,1,40) AS BNAME
,A.BMODULEID
,A.TABAUTH
,A.VARAUTH
,A.UNIQUE_ID
,substr(A.PKGVERSION,1,15) AS PKGVERSION
from SYSCAT.PACKAGEDEP A
WHERE 1=1
AND A.BTYPE IN ('S', 'T', 'V')
--AND A.BTYPE IN ('I')
AND A.BSCHEMA NOT IN ('SYSIBM', 'SYSCAT', 'SYSIBMADM')
ORDER BY A.PKGSCHEMA, A.PKGNAME
;
-------------------------------------------------------
-- §041_01 SYSCAT.PACKAGEDEP packages qui référencent une liste de tables
-------------------------------------------------------
select distinct PKGNAME 
from SYSCAT.PACKAGEDEP
where 1=1
--and PKGNAME='P7032028'
and BNAME in ('PS_SG_MRC_GLB_E00', 'PS_SG_MRC_GLOBAL', 'PS_SG_MRC_SSTM_E00', 'PS_SG_MRC_SS_THEME', 'PS_SG_MRC_THEME' , 'PS_SG_MRC_THM_E00',
'SG_SA12_MRC_G', 'SG_SA12_MRC_S', 'SG_SA12_MRC_T')
order by PKGNAME 
FOR FETCH ONLY;
; 

-------------------------------------------------------
-- §041_10 SYSCAT.PACKAGEDEP génération rebind 
-- (quel intéret par rapport à db2rbind?)
-- db2rbind <db_name> -l bind.out all 
-------------------------------------------------------
select -- packages qui contiennent des tables
'REBIND PACKAGE '||rtrim(pkgschema)||'.'||pkgname||';' 
from syscat.packagedep t1, syscat.tables t2 
where 1=1 
--and t1.pkgschema = 'CMWSYS' 
and t1.btype in ('S','T') 
and t1.bname = t2.tabname 
and t1.pkgschema = t2.tabschema 
and t2.type in ('S','T') 
--and t2.tbspace='$TSNAME' 
UNION 
select -- packages qui contiennent des index
'REBIND PACKAGE '||rtrim(pkgschema)||'.'||pkgname||';' 
from syscat.packagedep t1, syscat.tables t2, syscat.indexes t3 
where 1=1 
--and t1.pkgschema = 'CMWSYS' 
and t1.btype = 'I' 
and t1.bname = t3.indname 
--and t3.indschema in ('CMWSYS','SYSIBM') 
and t3.tabschema = t2.tabschema 
and t3.tabname = t2.tabname 
and t2.type in ('S','T') 
--and t2.tbspace='$TSNAME' 
order by 1
;



SELECT 
 substr(A.PKGSCHEMA,1,12) AS PKGSCHEMA 
,substr(A.PKGNAME,1,15) AS PKGNAME
,substr(A.BINDER,1,10) AS BINDER
,A.BINDERTYPE
,A.BTYPE
,substr(A.BSCHEMA,1,20) AS BSCHEMA
,substr(A.BMODULENAME,1,20) AS BMODULENAME
,substr(A.BNAME,1,40) AS BNAME
,A.BMODULEID
,A.TABAUTH
,A.VARAUTH
,A.UNIQUE_ID
,substr(A.PKGVERSION,1,15) AS PKGVERSION
from SYSCAT.PACKAGEDEP A
WHERE 1=1
AND A.BTYPE IN ('S', 'T', 'V')
--AND A.BTYPE IN ('I')
AND A.BSCHEMA NOT IN ('SYSIBM', 'SYSCAT', 'SYSIBMADM')
ORDER BY A.PKGSCHEMA, A.PKGNAME
;


SELECT
 substr(A.PKGSCHEMA,1,20) AS PACKAGE_SCHEMA 
,substr(A.PKGNAME,1,20) AS PACKAGE_NAME 
,A.LAST_BIND_TIME
from SYSCAT.PACKAGES A
where 1=1
-- and PKGNAME='P7032028'
ORDER BY A.LAST_BIND_TIME DESC
FOR FETCH ONLY;








