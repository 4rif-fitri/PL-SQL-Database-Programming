-- ============================================================
-- PL/SQL FUNCTION - COMPLETE PRACTICE FILE
-- Run each section separately in Oracle APEX SQL Workshop.
-- Assumes the HR EMPLOYEES table exists for Example 4.
-- ============================================================

SET SERVEROUTPUT ON;

-- ------------------------------------------------------------
-- EXAMPLE 1: Function to add two numbers
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION calculate_total (
    p_num1 IN NUMBER,
    p_num2 IN NUMBER
)
RETURN NUMBER
IS
    v_total NUMBER;
BEGIN
    v_total := p_num1 + p_num2;
    RETURN v_total;
END calculate_total;
/

-- Test Example 1
DECLARE
    v_result NUMBER;
BEGIN
    v_result := calculate_total(100, 200);
    DBMS_OUTPUT.PUT_LINE('Total: ' || v_result);
END;
/

-- ------------------------------------------------------------
-- EXAMPLE 2: Function using IF ELSE
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION check_result (
    p_marks IN NUMBER
)
RETURN VARCHAR2
IS
BEGIN
    IF p_marks >= 50 THEN
        RETURN 'PASS';
    ELSE
        RETURN 'FAIL';
    END IF;
END check_result;
/

-- Test Example 2
BEGIN
    DBMS_OUTPUT.PUT_LINE('Marks 75: ' || check_result(75));
    DBMS_OUTPUT.PUT_LINE('Marks 35: ' || check_result(35));
END;
/

-- ------------------------------------------------------------
-- EXAMPLE 3: Function with ZERO_DIVIDE exception
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION divide_number (
    p_num1 IN NUMBER,
    p_num2 IN NUMBER
)
RETURN NUMBER
IS
BEGIN
    RETURN p_num1 / p_num2;
EXCEPTION
    WHEN ZERO_DIVIDE THEN
        DBMS_OUTPUT.PUT_LINE('Error: Cannot divide by zero');
        RETURN NULL;
END divide_number;
/

-- Test Example 3
BEGIN
    DBMS_OUTPUT.PUT_LINE('100 / 5 = ' || divide_number(100, 5));
    DBMS_OUTPUT.PUT_LINE('100 / 0 = ' || divide_number(100, 0));
END;
/

-- ------------------------------------------------------------
-- EXAMPLE 4: Function to retrieve employee salary
-- Requires HR sample table EMPLOYEES with EMPLOYEE_ID and SALARY.
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION get_employee_salary (
    p_employee_id IN NUMBER
)
RETURN NUMBER
IS
    v_salary employees.salary%TYPE;
BEGIN
    SELECT salary
    INTO v_salary
    FROM employees
    WHERE employee_id = p_employee_id;

    RETURN v_salary;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Employee not found');
        RETURN NULL;
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Multiple employees found');
        RETURN NULL;
END get_employee_salary;
/

-- Test Example 4
BEGIN
    DBMS_OUTPUT.PUT_LINE('Salary: ' || get_employee_salary(100));
    DBMS_OUTPUT.PUT_LINE('Salary: ' || get_employee_salary(-1));
END;
/

-- ------------------------------------------------------------
-- EXAMPLE 5: Function with input validation and user-defined error
-- ------------------------------------------------------------
CREATE OR REPLACE FUNCTION calculate_discount (
    p_price IN NUMBER,
    p_rate  IN NUMBER
)
RETURN NUMBER
IS
    e_invalid_input EXCEPTION;
BEGIN
    IF p_price < 0 OR p_rate < 0 OR p_rate > 100 THEN
        RAISE e_invalid_input;
    END IF;

    RETURN p_price * (p_rate / 100);
EXCEPTION
    WHEN e_invalid_input THEN
        DBMS_OUTPUT.PUT_LINE(
            'Error: Price must be non-negative and discount must be 0 to 100'
        );
        RETURN NULL;
END calculate_discount;
/

-- Test Example 5
BEGIN
    DBMS_OUTPUT.PUT_LINE('Discount: ' || calculate_discount(200, 10));
    DBMS_OUTPUT.PUT_LINE('Invalid discount: ' || calculate_discount(200, 120));
END;
/

-- ------------------------------------------------------------
-- EXAMPLE 6: Calling a function directly from SELECT
-- ------------------------------------------------------------
SELECT calculate_total(150, 250) AS total
FROM dual;

SELECT check_result(68) AS result
FROM dual;

-- ------------------------------------------------------------
-- END OF FILE
-- Notes:
-- 1. Run CREATE FUNCTION sections before their test blocks.
-- 2. In APEX SQL Commands, run one section at a time if needed.
-- 3. Example 4 requires the EMPLOYEES table; other examples do not.
-- ============================================================
