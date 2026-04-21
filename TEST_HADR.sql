--- TEST_HADR.sql ------------------------------------------------

-- création windows avec user 
db2icrt db2inst1 -s wse -u admin
db2 catalog local node node1 instance db2inst1

set DB2INSTANCE=DB2INST1
db2 update dbm cfg SVCENAME db2c_DB2INST1
ajouter: db2c_DB2INST1	50100/tcp