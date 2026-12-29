/*
DITP2313 LABTEST 2 - QUESTION SET B
FULL PL/SQL CODE: QUESTION 1 (PROCEDURE) AND QUESTION 2 (FUNCTION)

Run statements in order.
If MEMBERSHIP_PLANS already exists, skip CREATE TABLE.
If sample rows already exist, skip the sample INSERT statements.
*/

-- =========================================================
-- QUESTION 1: MEMBERSHIP_PLANS TABLE
-- =========================================================

-- 1. Create table (run only once)
CREATE TABLE MEMBERSHIP_PLANS (
    PLAN_ID     VARCHAR2(10) PRIMARY KEY,
    PLAN_NAME   VARCHAR2(50) NOT NULL,
    MONTHLY_FEE NUMBER(8,2) NOT NULL,
    ANNUAL_FEE  NUMBER(8,2)
);

select * from MEMBERSHIP_PLANS; 

-- 2. Insert sample data from the question
INSERT INTO MEMBERSHIP_PLANS (PLAN_ID, PLAN_NAME, MONTHLY_FEE, ANNUAL_FEE)
VALUES('BASIC', 'Basic Plan', 50.00, 150.00);

INSERT INTO MEMBERSHIP_PLANS (PLAN_ID, PLAN_NAME, MONTHLY_FEE, ANNUAL_FEE)
VALUES ('STD', 'Standard Plan', 80.00, 240.00);

INSERT INTO MEMBERSHIP_PLANS (PLAN_ID, PLAN_NAME, MONTHLY_FEE, ANNUAL_FEE)
VALUES ('STU', 'Student Plan', 30.00, 90.00);

COMMIT;

-- QUESTION 1(a): Create procedure NEW_PLAN
-- Annual fee = monthly fee * 3

CREATE OR REPLACE PROCEDURE NEW_PLAN (
    p_plan_id     IN MEMBERSHIP_PLANS.PLAN_ID%TYPE,
    p_plan_name   IN MEMBERSHIP_PLANS.PLAN_NAME%TYPE,
    p_monthly_fee IN MEMBERSHIP_PLANS.MONTHLY_FEE%TYPE
)
IS
    v_annual_fee MEMBERSHIP_PLANS.ANNUAL_FEE%TYPE;
BEGIN
    v_annual_fee := p_monthly_fee * 3;

    INSERT INTO MEMBERSHIP_PLANS (
        PLAN_ID, PLAN_NAME, MONTHLY_FEE, ANNUAL_FEE
    )
    VALUES (
        p_plan_id, p_plan_name, p_monthly_fee, v_annual_fee
    );

    DBMS_OUTPUT.PUT_LINE('New membership plan added successfully.');
    DBMS_OUTPUT.PUT_LINE('Annual fee = ' || v_annual_fee);

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Error: This PLAN_ID already exists.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END NEW_PLAN;
/


-- QUESTION 1(b): Invoke the procedure
-- PREM, Premium Plan, monthly fee 120.00
-- Annual fee is calculated as 120 * 3 = 360

BEGIN
    NEW_PLAN('PREM', 'Premium Plan', 120.00);
END;
/

SELECT *
FROM MEMBERSHIP_PLANS
ORDER BY PLAN_ID;


-- =========================================================
-- QUESTION 2: FUNCTION FN_CALC_LATE_FEE
-- =========================================================
-- STUDENT = RM0.50 per day
-- ADULT = RM1.00 per day
-- Other member types = RM2.00 per day
-- More than 14 days late = add RM10 penalty

CREATE OR REPLACE FUNCTION FN_CALC_LATE_FEE (
    p_days_late   IN NUMBER,
    p_member_type IN VARCHAR2
)
RETURN NUMBER
IS
    v_rate NUMBER;
    v_fee  NUMBER;
BEGIN
    IF p_member_type = 'STUDENT' THEN
        v_rate := 0.50;

    ELSIF p_member_type = 'ADULT' THEN
        v_rate := 1.00;

    ELSE
        v_rate := 2.00;
    END IF;

    IF p_days_late > 14 THEN
        v_fee := p_days_late * v_rate + 10;
    ELSE
        v_fee := p_days_late * v_rate;
    END IF;

    RETURN v_fee;
END FN_CALC_LATE_FEE;
/


-- Question 2: Anonymous block
-- Expected output:
-- Late Fee 1 = 20
-- Late Fee 2 = 5

DECLARE
    v_days1 NUMBER := 20;
    v_days2 NUMBER := 5;

    v_f1 NUMBER;
    v_f2 NUMBER;
BEGIN
    v_f1 := FN_CALC_LATE_FEE(v_days1, 'STUDENT');
    v_f2 := FN_CALC_LATE_FEE(v_days2, 'ADULT');

    DBMS_OUTPUT.PUT_LINE('Late Fee 1 = ' || v_f1);
    DBMS_OUTPUT.PUT_LINE('Late Fee 2 = ' || v_f2);
END;
/


-- Optional function tests
SELECT FN_CALC_LATE_FEE(20, 'STUDENT') AS LATE_FEE_1 FROM DUAL;
SELECT FN_CALC_LATE_FEE(5, 'ADULT') AS LATE_FEE_2 FROM DUAL;
SELECT FN_CALC_LATE_FEE(10, 'CHILD') AS OTHER_MEMBER_FEE FROM DUAL;
SELECT FN_CALC_LATE_FEE(14, 'STUDENT') AS NO_PENALTY_FEE FROM DUAL;


-- Check whether procedure and function compiled successfully
SELECT OBJECT_NAME, OBJECT_TYPE, STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME IN ('NEW_PLAN', 'FN_CALC_LATE_FEE')
ORDER BY OBJECT_TYPE, OBJECT_NAME;

COMMIT;
