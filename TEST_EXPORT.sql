drop table TAB1;
create table TAB1 (C1 char(1), C2 char(1));

INSERT INTO TAB1 (C1) VALUES ('1');
INSERT INTO TAB1 (C2) VALUES ('1');

-- export généré par datastudio => sortie sur le host connecté
CALL SYSPROC.ADMIN_CMD( 'EXPORT TO "/instance_db2udb/dbsterl2/sqllib/db2dump/export.txt" OF DEL MESSAGES ON SERVER SELECT * FROM DBSTERL2.TAB1' );
