-------------------------------------------------------
-- 160_00_00 db2histmon
-------------------------------------------------------
/*

Setting up the Python environment for IBM database servers
https://www.ibm.com/docs/en/db2/11.5?topic=SSEPGG_11.5.0/com.ibm.swg.im.dbclient.python.doc/doc/t0054367.html

https://github.com/IBM/db2histmon

https://thinkingdb2.blogspot.com/2020/06/enabling-db2-historic-monitoring.html <= bloqué par STET

The new Db2 Historic Monitoring (db2histmon) scripts are a successor to the older Db2 Persistent Diagnostic Data Collection scripts, 
and similarly collect a broad range of Db2 and Operating System diagnostic data, 
and retain this data for a period of time, allowing for basic triage of many types of issues. 

Prerequisites
The scripts can be deployed in any Unix or Windows environment
 setup scripts: Python2 or higher, as well as the python ibm_db module are required to execute the scripts
 loader and quickparser scripts: Python3 and the python ibm_db module
 The scripts can be deployed on any relatively modern versions of Db2 (Version 10.1, 10.5, 11.1, 11.5)
 Db2 DBADM authority is required on the database where the historic monitoring will be deployed
 A C++ compiler (for example g++ on Unix or Visual Studio on Windows) is required (in order to use bldrtn to compile the control UDFS which are used by the historical monitoring framework)

https://www.ibm.com/docs/fr/db2/11.5?topic=1155-problem-determination-enhancements
Désormais, un nouveau script de rapport génère des rapports similaires à ceux du module MONREPORT à l'aide de ces données historiques. Actuellement, les rapports pris en charge sont les suivants : 
DBSUMMARY (similaire à MONREPORT.DBSUMMARY), 
CONNECTION (similaire à MONREPORT.CONNECTION) 
et PKGCACHE (similaire à MONREPORT.PKGCACHE).
*/




