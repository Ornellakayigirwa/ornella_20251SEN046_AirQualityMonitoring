-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring PM 2.5

SELECT log_mode FROM v$database;

-- It is not possible to activate archive logging for an individual PDB as all PDBs use
-- the same redo log files and control files of the container database (CDB).
-- This is what archiving does and hence, this process applies to CDB level.
-- Any change to it requires SYSDBA privileges and mounting of the entire CDB.

SELECT SYS_CONTEXT('USERENV','CON_NAME') AS pdb, USER AS username,
       TO_CHAR(SYSDATE,'YYYY-MM-DD HH24:MI:SS') AS run_time FROM dual;