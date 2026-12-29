-- ============================================================
-- PL/SQL CHAPTER 7-1: HANDLING EXCEPTIONS
-- Oracle APEX / SQL Workshop - SQL Commands
-- Run each section separately if you want to see each output.
-- Requires an EMPLOYEES table for Sections 1, 2, 4 and 6.
-- ============================================================

SET SERVEROUTPUT ON;

-- ------------------------------------------------------------
-- 1. NO_DATA_FOUND
-- ------------------------------------------------------------
DECLARE
    v_salary NUMBER;
BEGIN
    SELECT salary
    INTO v_salary
    FROM employees
    WHERE employee_id = 9999;

    DBMS_OUTPUT.PUT_LINE('Salary: ' || v_salary);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee not found');
END;
/

-- ------------------------------------------------------------
-- 2. TOO_MANY_ROWS
-- ------------------------------------------------------------
DECLARE
    v_salary NUMBER;
BEGIN
    SELECT salary
    INTO v_salary
    FROM employees
    WHERE department_id = 50;

    DBMS_OUTPUT.PUT_LINE('Salary: ' || v_salary);
EXCEPTION
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('More than one employee found');
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No employee found');
END;
/

-- ------------------------------------------------------------
-- 3. ZERO_DIVIDE
-- ------------------------------------------------------------
DECLARE
    v_num1   NUMBER := 100;
    v_num2   NUMBER := 0;
    v_result NUMBER;
BEGIN
    v_result := v_num1 / v_num2;
    DBMS_OUTPUT.PUT_LINE('Result: ' || v_result);
EXCEPTION
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE('Error: Cannot divide by zero');
END;
/

-- ------------------------------------------------------------
-- 4. DUP_VAL_ON_INDEX
-- NOTE: This example assumes EMPLOYEES has the listed columns
-- and employee_id is protected by a primary/unique constraint.
-- The insert may succeed if employee_id 100 is not already used.
-- ------------------------------------------------------------
DECLARE
BEGIN
    INSERT INTO employees (
        employee_id,
        first_name,
        last_name,
        email,
        hire_date,
        job_id
    )
    VALUES (
        100,
        'Ali',
        'Ahmad',
        'ALI100',
        SYSDATE,
        'IT_PROG'
    );

    DBMS_OUTPUT.PUT_LINE('Employee inserted successfully');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Error: Employee ID or another unique value already exists');
END;
/

-- ------------------------------------------------------------
-- 5. WHEN OTHERS
-- ------------------------------------------------------------
DECLARE
    v_result NUMBER;
BEGIN
    v_result := 100 / 0;
    DBMS_OUTPUT.PUT_LINE('Result: ' || v_result);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('No data found');
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Too many rows');
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE('Cannot divide by zero');
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Duplicate value');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Other error occurred: ' || SQLERRM);
END;
/

-- ------------------------------------------------------------
-- 6. MULTIPLE EXCEPTION HANDLERS
-- NO_DATA_FOUND occurs first, so the division is not reached.
-- ------------------------------------------------------------
DECLARE
    v_salary      NUMBER;
    v_result      NUMBER;
    v_employee_id NUMBER := 9999;
BEGIN
    SELECT salary
    INTO v_salary
    FROM employees
    WHERE employee_id = v_employee_id;

    DBMS_OUTPUT.PUT_LINE('Employee Salary: ' || v_salary);

    v_result := 100 / 0;
    DBMS_OUTPUT.PUT_LINE('Result: ' || v_result);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Error: Employee not found');
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Error: Multiple employees found');
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE('Error: Cannot divide by zero');
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Error: Duplicate value');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Unexpected error: ' || SQLERRM);
END;
/

-- ------------------------------------------------------------
-- 7. NESTED BLOCK EXCEPTION HANDLING
-- The inner block handles ZERO_DIVIDE; outer block continues.
-- ------------------------------------------------------------
BEGIN
    DBMS_OUTPUT.PUT_LINE('Outer block started');

    BEGIN
        DBMS_OUTPUT.PUT_LINE('Inner block started');

        DECLARE
            v_result NUMBER;
        BEGIN
            v_result := 10 / 0;
        END;
    EXCEPTION
        WHEN ZERO_DIVIDE THEN
            DBMS_OUTPUT.PUT_LINE('Inner block: Division by zero');
    END;

    DBMS_OUTPUT.PUT_LINE('Outer block continues');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Outer block: Error occurred');
END;
/

-- ============================================================
-- END OF CHAPTER 7-1 EXAMPLES
-- ============================================================
