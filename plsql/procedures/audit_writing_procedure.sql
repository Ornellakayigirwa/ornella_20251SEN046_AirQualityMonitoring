-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group:I
-- Project: Air Quality Monitoring (PM2.5)


CREATE OR REPLACE PROCEDURE PRC_WRITE_AQM_AUDIT (
    P_USERNAME  IN VARCHAR2,
    P_TABLE     IN VARCHAR2,
    P_OPERATION IN VARCHAR2,
    P_RESULT    IN VARCHAR2
)
IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO AQM_DML_AUDIT (
        DB_USERNAME,
        TABLE_NAME,
        OPERATION,
        RESULT
    )
    VALUES (
        P_USERNAME,
        P_TABLE,
        P_OPERATION,
        P_RESULT
    );

    COMMIT;

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/