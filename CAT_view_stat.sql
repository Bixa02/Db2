------------------------------------------------------
-- §01_15 SYSCAT.TABLES vues statistiques / Statistical view
-- PROPERTY	VARCHAR (32)	 	Properties for a table. A single blank indicates that the table has no properties. The following is position within string, value, and meaning:
--  1, Y = User maintained materialized query table
--  2, Y = Staging table
--  3, Y = Propagate immediate
--  11, Y = Nickname that will not be cached => position 10 en vrai ?
--  13, Y = Statistical view
-- ALTER VIEW myview ENABLE QUERY OPTIMIZATION
-- ALTER VIEW myview DISABLE QUERY OPTIMIZATION
------------------------------------------------------
SELECT
 a.TABSCHEMA, a.TABNAME 
,a.PROPERTY 
,substr(a.PROPERTY, 1, 1) AS MQT
,substr(a.PROPERTY, 10, 1) AS NICKNAME
,substr(a.PROPERTY, 13, 1) AS STAT_VIEW 
,a.TYPE
,a.STATUS
,a.CREATE_TIME
,a.ALTER_TIME
,a.INVALIDATE_TIME
,a.STATS_TIME
--,a.LASTUSED
FROM SYSCAT.TABLES a
WHERE 1=1 
--AND a.TABNAME = 'ORDERS'
--AND a.TABNAME in ()
AND a.PROPERTY <> ''
ORDER BY  a.TABSCHEMA, a.TABNAME 
FOR FETCH ONLY;

