
-- §111_10_00 ADMIN_LIST_DB_PATHS table function returns the list of files required for backup mechanisms such as split mirror backup.
SELECT DBPARTITIONNUM, TYPE, PATH 
FROM TABLE(ADMIN_LIST_DB_PATHS())
ORDER BY DBPARTITIONNUM, TYPE ;