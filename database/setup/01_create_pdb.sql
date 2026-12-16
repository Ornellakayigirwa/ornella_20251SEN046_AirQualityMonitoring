-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring PM 2.5

-- Create pluggabel database

CREATE PLUGGABLE DATABASE mon_20251sen046_ornella_aqm_db
  ADMIN USER pdbadmin IDENTIFIED BY ornella
  FILE_NAME_CONVERT = (
    'C:\ORACLE\DB_HOME\ORADATA\ORCL\PDBSEED\',
    'C:\ORACLE\DB_HOME\ORADATA\ORCL\MON_20251SEN046_ORNELLA_AQM_DB\'
  );

ALTER PLUGGABLE DATABASE mon_20251sen046_ornella_aqm_db OPEN;
ALTER PLUGGABLE DATABASE mon_20251sen046_ornella_aqm_db SAVE STATE;