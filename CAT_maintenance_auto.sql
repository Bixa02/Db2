
-- test base UU01TMU0
-------------------------------------------------------------
-- sysproc.automaint_get_policyfile => retourne la politique dans fichier XML
-------------------------------------------------------------
-- This will create an XML file in the tmp subdirectory under the DB2 instance directory.
-- pb 19/02/13 pas trouvé le fichier
call sysproc.automaint_get_policyfile( 'AUTO_RUNSTATS', 'policyfile_RUNSTATS.xml' );


call sysproc.automaint_set_policyfile( 'AUTO_RUNSTATS', 'policyfile_RUNSTATS.xml' );

-- test chemin fichier complet
call sysproc.automaint_get_policyfile( 'AUTO_RUNSTATS', '/instance_db2udb/ummtmnn1/tmp/policyfile_RUNSTATS.xml' );


call sysproc.automaint_set_policyfile( 'AUTO_RUNSTATS', '/instance_db2udb/ummtmnn1/tmp/policyfile_RUNSTATS.xml' );


--db2 "call SYSPROC.AUTOMAINT_GET_POLICYFILE( 'AUTO_RUNSTATS', 'Autorunstats01.xml' )"
call SYSPROC.AUTOMAINT_GET_POLICYFILE( 'AUTO_RUNSTATS', 'Autorunstats01.xml' );




-------------------------
SELECT
 A.NAME
,A.VALUE
,A.VALUE_FLAGS
,A.DEFERRED_VALUE
,A.DEFERRED_VALUE_FLAGS
,A.DATATYPE
,A.DBPARTITIONNUM
FROM SYSIBMADM.DBCFG A
WHERE 1=1
AND NAME IN ('auto_maint', 'auto_db_backup', 'auto_tbl_maint', 'auto_runstats', 'auto_stats_prof', 'auto_stmt_stats', 'auto_prof_upd', 'auto_reorg') -- paramètres maintenance automatique
ORDER BY A.NAME, A.DBPARTITIONNUM 
FOR FETCH ONLY
;
