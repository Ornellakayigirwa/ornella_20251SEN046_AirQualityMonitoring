-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring PM 2.5


-- 0. Evidence: PDB, user, date/time
SELECT SYS_CONTEXT('USERENV','CON_NAME') AS pdb_name,
       USER AS username,
       TO_CHAR(SYSDATE,'YYYY-MM-DD HH24:MI:SS') AS run_time
FROM dual;

-- 1. PDB exists and is open
SELECT name AS pdb_name, open_mode FROM v$pdbs;

-- 2. Admin user's default and temporary tablespaces
SELECT username, default_tablespace, temporary_tablespace
FROM   dba_users
WHERE  username = 'ORNELLA_ADMIN';

-- 3. Tablespaces: size, autoextend, max size
SELECT tablespace_name,
       ROUND(bytes/1024/1024)    AS size_mb,
       autoextensible,
       ROUND(maxbytes/1024/1024) AS max_mb
FROM   dba_data_files
WHERE  tablespace_name IN ('AQM_DATA','AQM_IDX')
UNION ALL
SELECT tablespace_name,
       ROUND(bytes/1024/1024),
       autoextensible,
       ROUND(maxbytes/1024/1024)
FROM   dba_temp_files
WHERE  tablespace_name = 'AQM_TEMP';

-- 3b. Quotas of the admin user
SELECT tablespace_name, username, max_bytes
FROM   dba_ts_quotas
WHERE  username = 'ORNELLA_ADMIN';

-- 4. Archive log mode
SELECT log_mode FROM v$database;
