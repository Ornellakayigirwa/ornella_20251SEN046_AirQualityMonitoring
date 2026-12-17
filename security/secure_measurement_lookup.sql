-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group: I
-- Project: Air Quality Monitoring (PM2.5)


CREATE OR REPLACE PROCEDURE PRC_SECURE_MEASUREMENT_LOOKUP (
    P_MEASUREMENT_ID IN VARCHAR2,
    P_RESULT OUT NUMBER
)
IS
BEGIN
    EXECUTE IMMEDIATE
        'SELECT COUNT(*) 
         FROM AIR_QUALITY_MEASUREMENT
         WHERE MEASUREMENT_ID = :id'
    INTO P_RESULT
    USING P_MEASUREMENT_ID;

EXCEPTION
    WHEN VALUE_ERROR THEN
        RAISE_APPLICATION_ERROR(
            -20040,
            'Invalid measurement ID.'
        );
    WHEN OTHERS THEN
        IF SQLCODE = -1722 THEN
            RAISE_APPLICATION_ERROR(
                -20040,
                'Invalid measurement ID. SQL injection is not permitted.'
            );
        ELSE
            RAISE;
        END IF;
END;
/