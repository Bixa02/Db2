

-- custom script ----------------------------------------
--[uedcb111:besmonst:/db2/TTMTransport/evmon ]pg evmon_connection.sql
set event monitor connection state=0;
drop event monitor connection;
drop table evmon.connections;
drop table evmon.connheader;
drop table evmon.connmemuse;
create event monitor connection for connections write to table conn( table evmon.connections
in evmon_tbs PCTDEACTIVATE 100) ,
connheader (table evmon.connheader
includes(appl_id,appl_name,auth_id, client_nname,CONN_TIME)
in evmon_tbs PCTDEACTIVATE 100),
connmemuse (table evmon.connmemuse
in evmon_tbs PCTDEACTIVATE 100)
;

set event monitor connection state=1;





