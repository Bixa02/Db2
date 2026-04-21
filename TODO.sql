values (current schema);
--- TODO ------------------------------------------------------------
-- distinct tablespaces per schema / liste tablespaces utilisés par schema
-- #15_01_06 SYSCAT.BUFFERPOOLS * SYSCAT.TABLESPACES : nb tablespace using BP : corriger
-- #110_30_14 PD_GET_LOG_MSGS / fréquence par message et par jour
-- rajouter lib msg
-- #500_50_32 reorg sur index ou pas parametree
-- refaire $050_10 SYSCAT.ROUTINE
-- #10_04_15 calculer taille prise par les lob dans tables dans lob pas dans tbs special
;

ROUTINEPARMS (old funcparms)

-------------------
-- tester autoconfigure sur base existante C:\Program Files\IBM\SQLLIB\samples\admin_scripts\autocfg.db2  

-- Check_IR_circulaire_avec_equivalent_au_LISTAGG_en récursif_mais_pour_une commande_de_plus_de_4K

db2 -x "WITH TW_IR (rang, schema_table) AS (
(SELECT 1 as rang, cast(rtrim(TAB.creator) || '.' || rtrim(TAB.name) as varchar(32000)) as schema_table 
   FROM sysibm.systables TAB
  WHERE TAB.CREATOR = 'ABS'
    AND TAB.STATUS = 'C'
ORDER BY TAB.NAME
FETCH FIRST 1 ROW ONLY)
UNION ALL
SELECT T1.RANG +1 AS RANG, T1.schema_table || ',' || T2.schema_table as schema_table
  FROM TW_IR T1, (SELECT rownumber () over (order by name asc) as rang, rtrim(creator) || '.' || rtrim(name) as schema_table
                    FROM sysibm.systables
                   WHERE CREATOR = 'ABS'
                     AND STATUS = 'C'
                   ORDER BY NAME) T2
WHERE T1.RANG + 1 = T2.RANG)  
SELECT 'set integrity for ' || schema_table || ' immediate checked;' 
  FROM TW_IR
  ORDER BY RANG DESC 
  FETCH FIRST 1 ROW ONLY" > Set_integrity.sql


--create_exception_table_CKDPILSI.sqlreate table CKDPILSI.CKTGPR2_EXC like CKDPILSI.CKTGPR2;                                                                                                                                                                                                                                                                                                                                                                                                                                                                               
 alter table  CKDPILSI.CKTGPR2_EXC ADD COLUMN "TIMESTAMP" TIMESTAMP not null with default '0001-01-01-00.00.00.000000' ;                                                                                                                          
 alter table  CKDPILSI.CKTGPR2_EXC ADD COLUMN name_constraints clob(32K) not null with default ' ' ;                                                                                                                          
 
select 'set integrity for CKDPILSI.' || rtrim(tabname) || ' immediate checked for exception in CKDPILSI.' || rtrim(tabname) || ' use CKDPILSI.' || rtrim(tabname) || '_EXC ; '
from syscat.tables where tabschema = 'CKDPILSI' and status = 'C' 
with ur
;   

Recherche des tables filles : 
db2 "select CREATOR , TBNAME , RELNAME , FKCOLNAMES, PKCOLNAMES , COLCOUNT , DELETERULE , UPDATERULE 
from sysibm.sysrels where
REFTBCREATOR  = 'BABS' and REFTBNAME = 'TVERMITTLER_DEF'"


Recherche des tables parentes 
db2 "select REFTBCREATOR , REFTBNAME , RELNAME , FKCOLNAMES, PKCOLNAMES , COLCOUNT , DELETERULE , UPDATERULE
from sysibm.sysrels where
CREATOR  = 'BABS' and TBNAME = 'TVERMITTLER_DEF'"

-- mirror logging
Si nous en venions à changer la deuxième méthode d’archivage de la log pour la dupliquer sur l’ancien disque, nous pourrions en profiter pour changer aussi les paramètres de logging de DB2 et activer la log mirroir.
Aujourd’hui, DB2 active jusqu’à 12 fichiers de log par heure, c’est beaucoup. Si nous étions à la moitié serait plus performant. Il faudrait donc au moins doubler la taille des fichiers de log, voire la tripler. Il faudra aussi augmenter la taille du buffer dédié à la log, pour disposer d’au moins la moitié de la taille de la quantité primaire.
Par ailleurs, les quantités primaires et secondaire pourraient aussi être modifiées. Nous pourrions passer de 4 à 16 en primaire pour avoir ainsi 2 ou 3 heures de log en ligne avant de switcher en secondaire.
Enfin, la quantité secondaire est actuellement libre (valeur -1), ce qui est plutôt dangereux car ça permet des pas de commit infinis. Nous pourrions passer à 32 ce qui offrirait, tout confondu (primaire + secondaire) 6 à 9 heures avant d’archiver.

Ainsi, nous pourrions appliquer la configuration suivante :
--Activation de la log miroir
UPDATE DB CFG FOR DAZFP1 USING MIRRORLOGPATH  <chemin miroir à définir>
--Activation de la deuxième méthode d’archivage à partir de la log miroir
UPDATE DB CFG FOR DAZFP1 USING LOGARCHMETH2  ‘DISK:/shared/db2/archlog/kmucr837’
--Augmentation de la taille des fichiers de log
UPDATE DB CFG FOR DAZFP1 USING LOGFILSIZ 16384
--Augmentation de la taille du buffer de log
UPDATE DB CFG FOR DAZFP1 USING LOGBUFSZ 131072
--Augmentation du nombre de journaux primaires 
UPDATE DB CFG FOR DAZFP1 USING LOGPRIMARY 16
--Augmentation du nombre de journaux secondaires
UPDATE DB CFG FOR DAZFP1 USING LOGSECOND 32


db2 "SELECT * FROM TABLE(wlm_get_workload_occurrence_activities (null, -1))  WHERE activity_id > 0 "

db2 "select substr(WORKLOAD_NAME,1,30) as WORKLOAD_NAME ,
 TOTAL_APP_COMMITS , TOTAL_APP_ROLLBACKS ,
 ACT_COMPLETED_TOTAL , AVG_RQST_CPU_TIME ,
 ROUTINE_TIME_RQST_PERCENT ,
 RQST_WAIT_TIME_PERCENT ,
 ACT_WAIT_TIME_PERCENT ,
 IO_WAIT_TIME_PERCENT ,
 LOCK_WAIT_TIME_PERCENT ,
 AGENT_WAIT_TIME_PERCENT ,
 AVG_LOCK_WAITS_PER_ACT ,
 AVG_LOCK_TIMEOUTS_PER_ACT ,
 AVG_DEADLOCKS_PER_ACT ,
 AVG_LOCK_ESCALS_PER_ACT ,
 ROWS_READ_PER_ROWS_RETURNED ,
 TOTAL_BP_HIT_RATIO_PERCENT ,
-- TOTAL_GBP_HIT_RATIO_PERCENT ,
-- TOTAL_GBP_HIT_RATIO_PERCENT
 from SYSIBMADM.MON_WORKLOAD_SUMMARY" > WORKLOAD_SUMMARY.sql


proc_stock_PL_SQL_commit_delete_ensembliste_P3DXALID.txt


ipcs | grep -i <compte d'instance>  => pour voir les ipc (échanges de données unix)

ipclean => nettoie les ipc du compte d'instance avec lequel on est connecté.  

Dans notre cas : restauration du fichier /applis/cmwf/.profile
sudo dsmc restore "/applis/cmwf/.profile" -verbose -subdir=no -ina

