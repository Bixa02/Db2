/* 2022-07-22 A
STET testé le 2022-07-22 sur dx05aflx01

https://www.ibm.com/docs/en/db2/10.1.0?topic=SSEPGG_10.1.0/com.ibm.swg.im.iis.db.repl.sqltutorial.doc/topics/iiyrstutcoverview.html


marche à partir du replication center windows
=> remplacé par quoi?

depuis 10.1 the Replication Center is available as a stand-alone tool on Linux and Windows operating systems.

=> utiliser asnclp
=> InfoSphere Data Replication : quel lien avec Db2

*/


/*
----------------------------------------------------------------------
1 --- creation base sample -------------------------------------------
----------------------------------------------------------------------

Before you begin
Create Sample Database

dx05aflx01

before script

répertoire pour archive log
cd ~
mkdir archlog
répertoire pour log ASN capture et apply 
/app_homedir/db2inst1/sqllib/db2dump/SAMPLE/apply
/app_homedir/db2inst1/sqllib/db2dump/SAMPLE/capture


./create_db_SAMPLE.ksh | tee create_db_SAMPLE.log
create_db_SAMPLE.ksh

#!/usr/bin/ksh
db2 terminate
db2 deactivate DB SAMPLE
db2 drop database SAMPLE
db2sampl -dbpath /data/db2inst1/SAMPLE -name SAMPLE

db2 "update db cfg using AUTO_MAINT ON LOCKTIMEOUT 180 SELF_TUNING_MEM ON"

db2 connect to SAMPLE
db2 "grant dbadm on database to user pdabadie"

# passer SAMPLE en LOG ARCHIVE + script delete log
db2 "update db cfg using LOGARCHMETH1 disk:/app_homedir/db2inst1/archlog" 
db2 terminate
db2 deactivate db SAMPLE
db2 list application
db2 backup db SAMPLE to /dev/null
db2 archive log for DB SAMPLE
db2 activate DB SAMPLE

# fin script


crontab root
# Purge des log Archives de DB2
50 22 * * *   su - db2inst1 -c "/app/acore/common/scripts/purge_log_db2.sh"
find /app_homedir/db2inst1/archlog -type f -name "S0*.LOG" -mtime +1 -exec rm -f {} \;

*/


----------------------------------------------------------------------
2 --- script creation replication -----------------------------------
----------------------------------------------------------------------
/*
doc infosphere
https://www.ibm.com/docs/en/idr/11.4.0?topic=replication-sample-asnclp-script-setting-up-sql

sample de SQL REPLICATION
/app/DB2/11.5.6/samples/repl/sql


/*
replication de la table EMPLOYEE de la base SAMPLE vers TGTEMPLOYEE de la même base  

delete fichiers générés précédents
rm replcap.sql replctl.sql replmsg.log repltrg.sql

asnclp -f crt_replication01.asn | tee crt_replication01.log



--------------------------------------

si commandes passées une à une dans session asnclp:
plante à #  5  Creating the subscription set
*/

crt_replication01.asn

#  1  Setting the RUN NOW option
# This option prompts the ASNCLP to generate SQL scripts for creating replication
# objects and then run the scripts before generating the next SQL script. This option
# is required for this sample because, for example, the Capture control tables must be
# created before you can define a registration within them.


SET RUN SCRIPT NOW STOP ON SQL ERROR ON;

#  2  Setting up the source server
# Specifies the SAMPLE database as the Capture server and creates the
# Capture control tables.


SET SERVER CAPTURE TO DB SAMPLE;
CREATE CONTROL TABLES FOR CAPTURE SERVER;

#  3  Registering the EMPLOYEE table
# This command registers the EMPLOYEE table in the SAMPLE database and specifies
# that a change-data (CD) table, CDEMPLOYEE, be created to "stage" or hold
# replicated rows until the Apply program fetches them. The DIFFERENTIAL
# REFRESH option prompts the Apply program to update the target table periodically
# as the source table changes.


CREATE REGISTRATION (DB2INST1.EMPLOYEE) DIFFERENTIAL REFRESH STAGE CDEMPLOYEE;

#  4  Setting up the target server
# For this script we also use the SAMPLE database as the control server and
# target server.


SET SERVER CONTROL TO DB SAMPLE;
SET SERVER TARGET TO DB SAMPLE;
CREATE CONTROL TABLES FOR APPLY CONTROL SERVER;

#  5  Creating the subscription set
# The TIMING INTERVAL 1 option specifies that the Apply program process
# the set every minute.


CREATE SUBSCRIPTION SET SETNAME SET00 APPLYQUAL AQ00 
ACTIVATE YES
TIMING INTERVAL 1 START DATE "2022-07-25" TIME "00:00:00.000000";

#  6  Creating a target object profile
# The profile specifies a container for the target table space that will be
# created for the target table. If you are running the script on Linux or
# UNIX, specify a Linux or UNIX filepath instead of c:\db2data\TSTRG.TS
# => fait repertoire asnstorage


SET PROFILE TBSPROFILE FOR OBJECT TARGET TABLESPACE OPTIONS UW USING
FILE "/data/db2inst1/SAMPLE/asnstorage/TSTRG.TS" SIZE 700 PAGES;

#  7  Creating the subscription-set member
# The CREATE MEMBER command specifies the registered table EMPLOYEE
# as the replication source and creates a target table, TGTEMPLOYEE.
# It also specifies that a new table space, TSTRG00, be created. TGTEMPLOYEE
# is specified as a user copy table with all columns registered.


CREATE MEMBER IN SETNAME SET00 APPLYQUAL AQ00 ACTIVATE YES SOURCE
DB2INST1.EMPLOYEE
TARGET NAME DB2INST1.TGTEMPLOYEE DEFINITION IN TSTRG00 CREATE USING
PROFILE TBSPROFILE
TYPE USERCOPY COLS ALL REGISTERED;

#  8  Ending the ASNCLP session


QUIT;

ASN1956I  ASNCLP : Generating SQL script files for action: "CREATE MEMBER".

ASN1955I  ASNCLP : Using the following files: "replcap.sql" for the Capture SQL script, "replctl.sql" for the control
SQL script, "repltrg.sql" for the target SQL script, and "replmsg.log" for the log file.


/*
----------------------------------------------------------------------
3 --- démarrage replication -----------------------------------
----------------------------------------------------------------------

=> lancer capture et apply

---- commandes scripts STET
start_capture
echo "lancement de la capture pour la replication entre DBKSILO1 et DBKSILO2"
asncap capture_server=DBKSILO1 capture_schema=CAP_STET capture_path=/app1_homedir/db2beapc/scripts/repl startmode=warmsa &

start_capture_cold
asncap capture_server=DBKSILO1 capture_schema=CAP_STET capture_path=/app1_homedir/db2beapc/scripts/repl startmode=cold &

stop_capture
echo "arret de la capture entre DBKSILO1 et DBKSILO2"
asnccmd capture_server=DBKSILO1 capture_schema=CAP_STET stop

start_apply
echo "lancement de l'application des modifications de DBKSILO1 sur DBKSILO2"
asnapply control_server=DBKSILO2 apply_qual=CAP_STET  apply_path=/data1/db2beaps/apply_work errwait=30  &

start_apply_load
asnapply control_server=DBKSILO2 apply_qual=CAP_STET  apply_path=/data1/db2beaps/apply_work loadxit=Y &

start_apply_trace
asnapply control_server=DBKSILO2 apply_qual=CAP_STET  apply_path=/data1/db2beaps/apply_work trcflow trconly1 > trcflow.out &

stop_apply
asnacmd control_server=DBKSILO2 apply_qual=CAP_STET stop
---------------------

db2 connect to sample
db2 "select * from db2inst1.employee with ur"
db2 "select * from db2inst1.tgtemployee with ur"

rm /app_homedir/db2inst1/sqllib/db2dump/SAMPLE/apply/*
rm /app_homedir/db2inst1/sqllib/db2dump/SAMPLE/capture/*



START CAPTURE
asncap capture_server=SAMPLE capture_schema=ASN capture_path=/app_homedir/db2inst1/sqllib/db2dump/SAMPLE/capture startmode=warmsa &
[1]     14090726
dx05aflx01:db2inst1:/app_homedir/db2inst1/sqllib/db2dump/SAMPLE/apply$2022-07-29-17.31.19.038517 ASN0600I  "Capture" : "" : "Initial" : Program "capture 11.4.0 (Build 11.5.6.0 Level s2106111000, PTF DYN2106111000AIX)" is starting.
2022-07-29-17.31.19.639404 ASN0561W  "Capture" : "ASN" : "Initial" : The program's application code page "819" is not the same as the code page "1208" of database "SAMPLE".
2022-07-29-17.31.21.814364 ASN0100I  CAPTURE "ASN" : "WorkerThread" : The Capture version "capture 11.4.0 (Build 11.5.6.0 Level s2106111000, PTF DYN2106111000AIX), DB2 v11.5.6" program initialized successfully.
2022-07-29-17.31.21.814474 ASN0109I  CAPTURE "ASN" : "WorkerThread". The Capture program has successfully initialized and is capturing data changes for "0" registrations. "0" registrations are in a stopped state. "1" registrations are in an inactive state.


file  db2inst1.SAMPLE.ASN.CAP.log

START APPLY
asnapply control_server=SAMPLE apply_qual=AQ00  apply_path=//app_homedir/db2inst1/sqllib/db2dump/SAMPLE/apply errwait=30  &
[2]     14549490
dx05aflx01:db2inst1:/app_homedir/db2inst1/sqllib/db2dump/SAMPLE/apply$2022-07-29-17.45.52.013161 ASN0600I  "Apply" : "" : "Initial" : Program "apply 11.4.0 (Build 11.5.6.0 Level s2106111000, PTF DYN2106111000AIX)" is starting.
2022-07-29-17.45.52.110287 ASN1045I  APPLY "AQ00" : "Initial" : The Apply version "11.4.0" program was started using database "SAMPLE".


STOP APPLY
asnacmd control_server=SAMPLE apply_qual=AQ00 stop

STOP CAPTURE
asnccmd capture_server=SAMPLE capture_schema=ASN stop


ASN1955I  ASNCLP : Using the following files: "replcap.sql" for the Capture SQL script,
 "replctl.sql" for the control SQL script, 
"repltrg.sql" for the target SQL script, 
and "replmsg.log" for
 the log file.


*/

/*

*/

/*

*/

/*

*/