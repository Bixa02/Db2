
---------------------------------------------------
-- test create table / CDSSDO00
---------------------------------------------------
drop TABLE DBA.T01;
drop TABLE DBA.T01_P01;

-- test 1 partition starting /ending inclusive
create TABLE DBA.T01 (ID INT, CBU CHAR(1))
PARTITION BY RANGE (CBU) (
PARTITION P00 STARTING 'A' INCLUSIVE ENDING 'A' INCLUSIVE,  
PARTITION P01 STARTING 'B' INCLUSIVE ENDING 'B' INCLUSIVE,  
PARTITION P02 STARTING 'C' INCLUSIVE ENDING 'C' INCLUSIVE
)
;

-- test 2 partition starting inclusive
create TABLE DBA.T01 (ID INT, CBU CHAR(1))
PARTITION BY RANGE (CBU) (
PARTITION P00 STARTING 'A' INCLUSIVE,  
PARTITION P01 STARTING 'B' INCLUSIVE,  
PARTITION P02 STARTING 'C' INCLUSIVE ENDING 'C' INCLUSIVE
)
;


insert into DBA.T01 values(1, 'A');
insert into DBA.T01 values(2, 'B');
insert into DBA.T01 values(3, 'C');
insert into DBA.T01 values(4, 'D');

-- detach partition
alter table DBA.T01 detach partition P01 into DBA.T01_P01;

-- attach partition: create partition and populate from table, drop table DBA.T01_P01
alter table DBA.T01 attach partition P01 STARTING 'B' INCLUSIVE ENDING 'B' INCLUSIVE from table DBA.T01_P01 ;
set integrity for DBA.T01 immediate checked;

-- add partition: create void partition
alter table DBA.T01 add partition P01 STARTING 'B' INCLUSIVE ENDING 'B' INCLUSIVE;

SElect * from DBA.T01 with ur;
SElect * from DBA.T01_P01 with ur;


---------------------------------------------------
-- test reorg only data partition
---------------------------------------------------
CALL SYSPROC.ADMIN_CMD ('reorg table DBA.T01 allow read access on data partition P01');

---------------------------------------------------
-- §12_100 DATAPARTITIONS génération DETACH ADD DROP partition
---------------------------------------------------
-- SOCIETE GENERALE : on detache les partitions 2013 dans table <schema>.<tabname>_<datapartitionname>
-- apres lancement du script, relancer génération pour vérifier que detach fini:  si ligne de ce type, pas fini
-- ALTER TABLE DB2DWH.MOS_A_CAM_ACTI DETACH PARTITION SQL170824153918160 INTO DB2DWH.MOS_A_CAM_ACTI_SQL170824153918160
-- ou regarder sous db2top
-- Handle(Stat)   Total   Total   Total Status                              Name                RowsRead/s  RowsWritten/s      IOReads/s     IOWrites/s
--     ------------ ------- ------- ------- ----------------------------------- --------------- -------------- -------------- -------------- --------------
--        47283(*)     N/A     N/A     N/A Table Partition Detach              TablePartDetach              0
-----------------------------------------------------------------------
select 'ALTER TABLE DB2DWH.' || tabname || ' DETACH PARTITION ' ||  DATAPARTITIONNAME  || ' INTO DB2DWH.' || TABNAME || '_' || DATAPARTITIONNAME || ';'
FROM SYSCAT.DATAPARTITIONS 
 where tabname in
('MOS_A_CAM_ACTI'         , 
'MOS_A_CAM_COUTS'        ,
'MOS_A_EXPE_AGREGE_CUBE' ,
'MOS_A_EXPE_EUROPE'      ,
'MOS_A_RUTA_CUBE'        ,
'MOS_F_ACQUISITIONS'     ,
'MOS_F_CAMIONNAGE'       ,
'MOS_F_CAM_ACTI'         ,
'MOS_F_CAM_COUTS'        ,
'MOS_F_COUT_SPECIF'      ,
'MOS_F_ST_FOURNISSEUR'   ) and LOWVALUE like '2013%' ORDER BY TABNAME;

-- a tourner avant de détacher les partitions de l'année 2013 pour recycler en  2018
select 'ALTER TABLE DB2DWH.' || a.tabname || ' ADD PARTITION ' || A.DATAPARTITIONNAME  || ' STARTING(' || replace(A.LOWVALUE,'2013','2018') || ') ENDING(' || replace(A.LOWVALUE,'2013','2018')
 || ') IN  ' || B.TBSPACE || ';' FROM SYSCAT.DATAPARTITIONS A , SYSCAT.TABLESPACES B
WHERE  A.TBSPACEID = B.TBSPACEID
 AND A.tabname in
('MOS_A_CAM_ACTI'         , 
'MOS_A_CAM_COUTS'        ,
'MOS_A_EXPE_AGREGE_CUBE' ,
'MOS_A_EXPE_EUROPE'      ,
'MOS_A_RUTA_CUBE'        ,
'MOS_F_ACQUISITIONS'     ,
'MOS_F_CAMIONNAGE'       ,
'MOS_F_CAM_ACTI'         ,
'MOS_F_CAM_COUTS'        ,
'MOS_F_COUT_SPECIF'      ,
'MOS_F_ST_FOURNISSEUR'   ) and A.LOWVALUE like '2013%' ORDER BY A.TABNAME;

-- a tourner avant de détacher les partitions de l'année 2013 pour recycler en  2018
select 'DROP TABLE DB2DWH.' || tabname ||  '_' || DATAPARTITIONNAME || ';'
FROM SYSCAT.DATAPARTITIONS 
 where tabname in
('MOS_A_CAM_ACTI'         , 
'MOS_A_CAM_COUTS'        ,
'MOS_A_EXPE_AGREGE_CUBE' ,
'MOS_A_EXPE_EUROPE'      ,
'MOS_A_RUTA_CUBE'        ,
'MOS_F_ACQUISITIONS'     ,
'MOS_F_CAMIONNAGE'       ,
'MOS_F_CAM_ACTI'         ,
'MOS_F_CAM_COUTS'        ,
'MOS_F_COUT_SPECIF'      ,
'MOS_F_ST_FOURNISSEUR'   ) and LOWVALUE like '2013%' ORDER BY TABNAME;

-- verif tables détachées vides
SELECT TABNAME, card
 FROM SYSCAT.TABLES
WHERE TABNAME LIKE '%_PART__'
and TABSCHEMA = 'DB2DWH'
;

