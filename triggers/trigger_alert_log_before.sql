-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)


CREATE OR REPLACE TRIGGER TRG_ALERT_LOG_BEFORE
BEFORE INSERT OR UPDATE OR DELETE
ON ALERT_LOG
BEGIN
    IF FN_CHECK_WORKING_DAY(SYSDATE) <> 'WEEKEND'
       OR UPDATING OR DELETING
    THEN
        PRC_WRITE_AQM_AUDIT(
            SYS_CONTEXT('USERENV', 'SESSION_USER'),
            'ALERT_LOG',
            CASE
                WHEN INSERTING THEN 'INSERT'
                WHEN UPDATING THEN 'UPDATE'
                WHEN DELETING THEN 'DELETE'
            END,
            'DENIED'
        );

        RAISE_APPLICATION_ERROR(
            -20032,
            'Operation denied on ALERT_LOG by database rules.'
        );
    END IF;
END;
/

