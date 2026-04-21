--- créer sous SAMPLE

-----------------------------------
-- jeux de test avec DUPLICATE ON C2, C3
-----------------------------------
DROP TABLE DBA.TAB01Z;
CREATE TABLE DBA.TAB01Z ( C1 SMALLINT NOT NULL, C2 SMALLINT, C3 SMALLINT);
COMMENT ON TABLE DBA.TAB01Z IS 'test Pascal DABADIE';

-- chargement d'un table par boucle
--#SET TERMINATOR @
begin atomic 
declare i integer; set i = 0; 
while ( i < 1E3 ) do set i = i + 1; 
   insert into DBA.TAB01Z 
   values(i, CAST(100 * rand() AS SMALLINT),CAST(100 * rand() AS SMALLINT)); 
end while; 
end@
--#SET TERMINATOR ;

SELECT count(*) FROM DBA.TAB01Z WITH UR;

-- find duplicate
SELECT
C2, C3, count(*) 
FROM DBA.TAB01Z
group by C2, C3 having count(*) > 1 
order by C2, C3
WITH UR;

SELECT
ROW_NUMBER() OVER (PARTITION BY C2, C3 ORDER BY C2, C3) 
,C2, C3 
FROM DBA.TAB01Z 
order by C2, C3
WITH UR;

SELECT
ROW_NUMBER() OVER (PARTITION BY C2, C3 ORDER BY C2, C3) AS ROWNUN
FROM DBA.TAB01Z
WHERE 1=1
WITH UR;

-- DELETE DUPLICATE ON C2, C3
SELECT * FROM
(SELECT
ROW_NUMBER() OVER (PARTITION BY C2, C3 ORDER BY C2, C3) AS ROWNUN
FROM DBA.TAB01Z
) AS E(RN)
WHERE RN > 1;

DELETE FROM
(SELECT
ROW_NUMBER() OVER (PARTITION BY C2, C3 ORDER BY C2, C3) AS ROWNUN
FROM DBA.TAB01Z
) AS E(RN)
WHERE RN > 1;
