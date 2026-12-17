-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)


CREATE OR REPLACE TRIGGER TRG_ALERT_LOG_AFTER
AFTER INSERT
ON ALERT_LOG
BEGIN
    PRC_WRITE_AQM_AUDIT(
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        'ALERT_LOG',
        'INSERT',
        'ALLOWED'
    );
END;
/


