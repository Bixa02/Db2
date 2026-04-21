----------------------------------------------------------------------------------------
-- TEST_JSON.sql
-- cf doc Notes_Db2_ALL.docx
-- https://www.ibm.com/docs/en/db2/11.5?topic=upgrade-enabling-db2-json
-- version 2023-01-11
----------------------------------------------------------------------------------------


/* 
-------------
create DATABASE
-------------


base 32 K recommandée
dx05aflx01
create directory
/data/db2inst1/DB01/DBP01

db2dump
create_DB01.ddl

db2 -tvf create_DB01.ddl | tee create_DB01.log

-----
drop database DB01;

CREATE DATABASE DB01
        AUTOMATIC STORAGE YES
        ON '/data/db2inst1/DB01'
        DBPATH ON '/data/db2inst1/DB01/DBP01'
        USING CODESET  utf-8 TERRITORY FR
        COLLATE USING SYSTEM
        PAGESIZE 32 K
;

connect to DB01;
create schema DBA;

grant DBADM on database to user pdabadie;
terminate;
-----

db2 create database jsondb automatic storage yes using codeset utf-8 territory us pagesize 32 K


Although not recommended, if you are using a database with less than 32 K pagesize, 

CREATE BUFFERPOOL NOSQLSYSTOOLSBP ALL DBPARTITIONNUMS SIZE AUTOMATIC PAGESIZE 32K
CREATE TEMPORARY TABLESPACE NOSQLSYSTOOLSTEMP PAGESIZE 32K MANAGED BY AUTOMATIC STORAGE BUFFERPOOL NOSQLSYSTOOLSBP


-------------
enable DATABASE for JSON
-------------
if port is 500000

cd ~/sqllib/json/bin
./db2nosql.sh -setup enable
DB2 SQL Error: SQLCODE=-551, SQLSTATE=42501, SQLERRMC=DB2INST1;REPLACE FUNCTION;SYSTOOLS.JSON_TABLE, DRIVER=4.29.24
CDJSN1156E Failed to execute function 'enable'

=> plante la premiere fois, 
./db2nosql.sh -setup disable
./db2nosql.sh -setup enable














*/




