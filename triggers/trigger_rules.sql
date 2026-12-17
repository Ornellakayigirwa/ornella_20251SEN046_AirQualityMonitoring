-- Name: Ornella Kayigirwa
-- Student ID: 20251SEN046
-- Group:I
-- Project: Air Quality Monitoring (PM2.5)
-- Phase: VI - Compound Trigger

CREATE OR REPLACE TRIGGER TRG_AQM_MEASUREMENT_RULES
FOR INSERT OR UPDATE OR DELETE
ON AIR_QUALITY_MEASUREMENT
COMPOUND TRIGGER

    V_OPERATION VARCHAR2(10);

    BEFORE STATEMENT IS
        V_DAY_STATUS VARCHAR2(10);
    BEGIN
        IF INSERTING THEN
            V_OPERATION := 'INSERT';
        ELSIF UPDATING THEN
            V_OPERATION := 'UPDATE';
        ELSIF DELETING THEN
            V_OPERATION := 'DELETE';
        END IF;

        V_DAY_STATUS := FN_CHECK_WORKING_DAY(SYSDATE);

        IF V_DAY_STATUS = 'HOLIDAY'
           OR V_DAY_STATUS = 'WEEKDAY'
           OR V_OPERATION <> 'INSERT'
        THEN
            PRC_WRITE_AQM_AUDIT(
                SYS_CONTEXT('USERENV', 'SESSION_USER'),
                'AIR_QUALITY_MEASUREMENT',
                V_OPERATION,
                'DENIED'
            );

            RAISE_APPLICATION_ERROR(
                -20031,
                'Operation denied: database rules do not allow this action today.'
            );
        END IF;
    END BEFORE STATEMENT;

    AFTER STATEMENT IS
    BEGIN
        PRC_WRITE_AQM_AUDIT(
            SYS_CONTEXT('USERENV', 'SESSION_USER'),
            'AIR_QUALITY_MEASUREMENT',
            V_OPERATION,
            'ALLOWED'
        );
    END AFTER STATEMENT;

END TRG_AQM_MEASUREMENT_RULES;
/



