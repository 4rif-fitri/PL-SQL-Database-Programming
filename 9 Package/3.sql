CREATE OR REPLACE PACKAGE employee_packagee AS

    PROCEDURE find_employee(
        employee_id NUMBER
    );

    PROCEDURE find_employee(
        employee_name VARCHAR2
    );

END employee_packagee;
/

CREATE OR REPLACE PACKAGE BODY employee_packagee AS

    PROCEDURE find_employee(
        employee_id NUMBER
    ) IS
    BEGIN
        FOR emp IN (
            SELECT *
            FROM EMPLOYEE
            WHERE EMP_ID = employee_id
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE(emp.EMP_NAME);
        END LOOP;
    END find_employee;


    PROCEDURE find_employee(
        employee_name VARCHAR2
    ) IS
    BEGIN
        FOR emp IN (
            SELECT *
            FROM EMPLOYEE
            WHERE EMP_NAME = find_employee.employee_name
        )
        LOOP
            DBMS_OUTPUT.PUT_LINE(emp.EMP_ID);
        END LOOP;
    END find_employee;

END employee_packagee;
/

BEGIN
    employee_packagee.find_employee(55);
END;
/

BEGIN
    employee_packagee.find_employee('Ali');
END;
/

select * from EMPLOYEE;

CREATE OR REPLACE PACKAGE BODY forward_pkg AS

    PROCEDURE show_employee IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Employee Details');

        show_salary;
    END show_employee;


    PROCEDURE show_salary IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Salary: RM5000');
    END show_salary;

END forward_pkg;
/

CREATE OR REPLACE PACKAGE BODY forward_pkg AS

    -- Forward Declaration
    PROCEDURE show_salary;

    PROCEDURE show_employee IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Employee Details');

        show_salary;
    END show_employee;


    -- Actual implementation
    PROCEDURE show_salary IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Salary: RM5000');
    END show_salary;

END forward_pkg;
/

BEGIN
    forward_pkg.show_employee;
END;
/

CREATE OR REPLACE PACKAGE forward_pkg AS

    PROCEDURE show_employee;

END forward_pkg;
/

CREATE OR REPLACE PACKAGE BODY forward_pkg AS

    -- Forward Declaration
    PROCEDURE show_salary;

    -- Main Procedure
    PROCEDURE show_employee IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Employee Details');

        show_salary;
    END show_employee;


    -- Actual Implementation
    PROCEDURE show_salary IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Salary: RM5000');
    END show_salary;

END forward_pkg;
/

BEGIN
    forward_pkg.show_employee;
END;
/

CREATE TABLE tax_rates (
    rate_name VARCHAR2(30),
    rate_value NUMBER
);

INSERT INTO tax_rates
VALUES ('TAX', 0.06);

CREATE OR REPLACE PACKAGE taxes_pkg AS

    g_tax NUMBER;

    PROCEDURE show_tax;

END taxes_pkg;
/

CREATE OR REPLACE PACKAGE BODY taxes_pkg AS

    PROCEDURE show_tax IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Tax Rate: ' || g_tax);
    END show_tax;

BEGIN
    -- Initialization Block
    SELECT rate_value
    INTO g_tax
    FROM tax_rates
    WHERE rate_name = 'TAX';

END taxes_pkg;
/

BEGIN
    taxes_pkg.show_tax;
END;
/

CREATE OR REPLACE PACKAGE global_consts AS

    mile_to_kilo CONSTANT NUMBER := 1.6093;

    kilo_to_mile CONSTANT NUMBER := 0.6214;

    yard_to_meter CONSTANT NUMBER := 0.9144;

END global_consts;
/

DECLARE
    distance_in_miles NUMBER := 5000;
    distance_in_kilo NUMBER;
BEGIN

    distance_in_kilo :=
        distance_in_miles * global_consts.mile_to_kilo;

    DBMS_OUTPUT.PUT_LINE(distance_in_kilo);

END;
/


CREATE OR REPLACE PACKAGE taxes_pkg AS

    FUNCTION calculate_tax(
        p_salary NUMBER
    ) RETURN NUMBER;

END taxes_pkg;
/

CREATE OR REPLACE PACKAGE BODY taxes_pkg AS

    FUNCTION calculate_tax(
        p_salary NUMBER
    ) RETURN NUMBER IS

        v_rate NUMBER := 0.06;

    BEGIN
        RETURN p_salary * v_rate;
    END calculate_tax;

END taxes_pkg;
/

SELECT
    EMP_NAME,
    BASIC_SALARY,
    taxes_pkg.calculate_tax(BASIC_SALARY) AS TAX
FROM EMPLOYEE;


CREATE OR REPLACE PACKAGE employee_record_pkg AS

    PROCEDURE get_employee(
        p_emp_id IN EMPLOYEE.EMP_ID%TYPE,
        p_emp_record OUT EMPLOYEE%ROWTYPE
    );

END employee_record_pkg;
/

CREATE OR REPLACE PACKAGE BODY employee_record_pkg AS

    PROCEDURE get_employee(
        p_emp_id IN EMPLOYEE.EMP_ID%TYPE,
        p_emp_record OUT EMPLOYEE%ROWTYPE
    ) IS
    BEGIN

        SELECT *
        INTO p_emp_record
        FROM EMPLOYEE
        WHERE EMP_ID = p_emp_id;

    END get_employee;

END employee_record_pkg;
/

DECLARE
    v_emp EMPLOYEE%ROWTYPE;
BEGIN

    employee_record_pkg.get_employee(55, v_emp);

    DBMS_OUTPUT.PUT_LINE('ID: ' || v_emp.EMP_ID);

    DBMS_OUTPUT.PUT_LINE('Name: ' || v_emp.EMP_NAME);

    DBMS_OUTPUT.PUT_LINE('Salary: ' || v_emp.BASIC_SALARY);

END;
/


CREATE OR REPLACE PACKAGE employee_collection_pkg AS

    TYPE employee_table_type IS TABLE OF EMPLOYEE%ROWTYPE
    INDEX BY BINARY_INTEGER;

    PROCEDURE get_employees(
        p_emp_table OUT employee_table_type
    );

END employee_collection_pkg;
/

CREATE OR REPLACE PACKAGE BODY employee_collection_pkg AS

    PROCEDURE get_employees(
        p_emp_table OUT employee_table_type
    ) IS
    BEGIN

        FOR emp_record IN (
            SELECT *
            FROM EMPLOYEE
        )
        LOOP

            p_emp_table(emp_record.EMP_ID) := emp_record;

        END LOOP;

    END get_employees;

END employee_collection_pkg;
/

DECLARE
    v_emp_table employee_collection_pkg.employee_table_type;

    i NUMBER;
BEGIN

    employee_collection_pkg.get_employees(v_emp_table);

    i := v_emp_table.FIRST;

    WHILE i IS NOT NULL
    LOOP

        DBMS_OUTPUT.PUT_LINE(
            v_emp_table(i).EMP_NAME
        );

        i := v_emp_table.NEXT(i);

    END LOOP;

END;
/