/*
===============================================================================
INTEGRATED PL/SQL PACKAGE - EXCEPTIONS + FUNCTIONS + PROCEDURES
===============================================================================
Environment: Oracle Database / Oracle APEX

This single practice file combines:
1. PL/SQL Package Specification and Package Body
2. Procedures (no parameter, IN, OUT, IN OUT)
3. Functions (RETURN value)
4. Predefined exceptions: NO_DATA_FOUND, TOO_MANY_ROWS,
   ZERO_DIVIDE, DUP_VAL_ON_INDEX
5. User-defined exceptions with RAISE
6. SQLCODE and SQLERRM
7. SQL%NOTFOUND for UPDATE/DELETE
8. Exception propagation from an inner block to an outer block
9. Calling package procedures/functions
10. Checking package compilation status and errors

IMPORTANT:
- Run the file in the order shown.
- Create the table only once. If it already exists, skip Section 1.
- In Oracle APEX SQL Commands, execute CREATE statements and PL/SQL
  blocks separately if the editor does not accept the entire script.
- DBMS_OUTPUT messages require the DBMS Output panel to be enabled.
===============================================================================
*/


/* ============================================================================
   SECTION 1 - CREATE TABLE
   ============================================================================ */

CREATE TABLE student_pkg_demo (
    student_id   NUMBER PRIMARY KEY,
    student_name VARCHAR2(100) NOT NULL,
    marks        NUMBER(5,2)
);
/
 
select * from student_pkg_demo;
/

/* ============================================================================
   SECTION 2 - INSERT SAMPLE DATA
   ============================================================================ */

INSERT INTO student_pkg_demo (student_id, student_name, marks)
VALUES (1001, 'Ali', 85);

INSERT INTO student_pkg_demo (student_id, student_name, marks)
VALUES (1002, 'Siti', 72);

COMMIT;


/* ============================================================================
   SECTION 3 - PACKAGE SPECIFICATION
   Public declarations are accessible outside the package.
   ============================================================================ */

CREATE OR REPLACE PACKAGE student_management_pkg AS

    c_pass_mark CONSTANT NUMBER := 50;

    -- Public procedures
    PROCEDURE show_message;

    PROCEDURE add_student (
        p_id    IN NUMBER,
        p_name  IN VARCHAR2,
        p_marks IN NUMBER
    );

    PROCEDURE update_marks (
        p_id    IN NUMBER,
        p_marks IN NUMBER
    );

    PROCEDURE delete_student (
        p_id IN NUMBER
    );

    PROCEDURE display_student (
        p_id IN NUMBER
    );

    PROCEDURE calculate_total (
        p_num1  IN NUMBER,
        p_num2  IN NUMBER,
        p_total OUT NUMBER
    );

    PROCEDURE add_bonus (
        p_marks IN OUT NUMBER
    );

    PROCEDURE divide_numbers (
        p_num1   IN NUMBER,
        p_num2   IN NUMBER,
        p_result OUT NUMBER
    );

    PROCEDURE check_marks (
        p_marks IN NUMBER
    );

    PROCEDURE demonstrate_exception_scope;

    -- Public functions
    FUNCTION calculate_grade (
        p_marks IN NUMBER
    ) RETURN VARCHAR2;

    FUNCTION get_marks (
        p_id IN NUMBER
    ) RETURN NUMBER;

END student_management_pkg;
/


/* ============================================================================
   SECTION 4 - PACKAGE BODY
   Contains the implementation of public subprograms and private declarations.
   ============================================================================ */

CREATE OR REPLACE PACKAGE BODY student_management_pkg AS

    -- Private variable: only accessible inside this package body.
    v_message VARCHAR2(100) := 'Student Management Package';

    -- Private user-defined exception.
    e_invalid_marks EXCEPTION;


    /* ------------------------------------------------------------------------
       4.1 Private procedure
       Not declared in the package specification, so it cannot be called
       directly from outside the package.
       ------------------------------------------------------------------------ */
    PROCEDURE show_private_message AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Private message: ' || v_message);
    END show_private_message;


    /* ------------------------------------------------------------------------
       4.2 Procedure without parameters
       ------------------------------------------------------------------------ */
    PROCEDURE show_message AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Welcome to PL/SQL Package');
        show_private_message;
    END show_message;


    /* ------------------------------------------------------------------------
       4.3 Procedure with IN parameters - INSERT
       Handles DUP_VAL_ON_INDEX and other errors.
       ------------------------------------------------------------------------ */
    PROCEDURE add_student (
        p_id    IN NUMBER,
        p_name  IN VARCHAR2,
        p_marks IN NUMBER
    ) AS
    BEGIN
        INSERT INTO student_pkg_demo (student_id, student_name, marks)
        VALUES (p_id, p_name, p_marks);

        DBMS_OUTPUT.PUT_LINE('Student inserted successfully.');

    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Error: Student ID already exists.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error code: ' || SQLCODE);
            DBMS_OUTPUT.PUT_LINE('Error message: ' || SQLERRM);
    END add_student;


    /* ------------------------------------------------------------------------
       4.4 Procedure - UPDATE
       SQL%NOTFOUND checks whether the UPDATE affected any rows.
       ------------------------------------------------------------------------ */
    PROCEDURE update_marks (
        p_id    IN NUMBER,
        p_marks IN NUMBER
    ) AS
    BEGIN
        UPDATE student_pkg_demo
        SET marks = p_marks
        WHERE student_id = p_id;

        IF SQL%NOTFOUND THEN
            DBMS_OUTPUT.PUT_LINE('Student not found. No record updated.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Marks updated successfully.');
        END IF;

    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error code: ' || SQLCODE);
            DBMS_OUTPUT.PUT_LINE('Error message: ' || SQLERRM);
    END update_marks;


    /* ------------------------------------------------------------------------
       4.5 Procedure - DELETE
       ------------------------------------------------------------------------ */
    PROCEDURE delete_student (
        p_id IN NUMBER
    ) AS
    BEGIN
        DELETE FROM student_pkg_demo
        WHERE student_id = p_id;

        IF SQL%NOTFOUND THEN
            DBMS_OUTPUT.PUT_LINE('Student not found. No record deleted.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Student deleted successfully.');
        END IF;

    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error code: ' || SQLCODE);
            DBMS_OUTPUT.PUT_LINE('Error message: ' || SQLERRM);
    END delete_student;


    /* ------------------------------------------------------------------------
       4.6 Procedure with SELECT INTO
       Demonstrates NO_DATA_FOUND and TOO_MANY_ROWS.
       ------------------------------------------------------------------------ */
    PROCEDURE display_student (
        p_id IN NUMBER
    ) AS
        v_name  student_pkg_demo.student_name%TYPE;
        v_marks student_pkg_demo.marks%TYPE;
    BEGIN
        SELECT student_name, marks
        INTO v_name, v_marks
        FROM student_pkg_demo
        WHERE student_id = p_id;

        DBMS_OUTPUT.PUT_LINE('Student ID: ' || p_id);
        DBMS_OUTPUT.PUT_LINE('Name      : ' || v_name);
        DBMS_OUTPUT.PUT_LINE('Marks     : ' || v_marks);
        DBMS_OUTPUT.PUT_LINE('Grade     : ' || calculate_grade(v_marks));

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('NO_DATA_FOUND: Student does not exist.');
        WHEN TOO_MANY_ROWS THEN
            DBMS_OUTPUT.PUT_LINE('TOO_MANY_ROWS: More than one row returned.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error code: ' || SQLCODE);
            DBMS_OUTPUT.PUT_LINE('Error message: ' || SQLERRM);
    END display_student;


    /* ------------------------------------------------------------------------
       4.7 Procedure with OUT parameter
       ------------------------------------------------------------------------ */
    PROCEDURE calculate_total (
        p_num1  IN NUMBER,
        p_num2  IN NUMBER,
        p_total OUT NUMBER
    ) AS
    BEGIN
        p_total := p_num1 + p_num2;
    END calculate_total;


    /* ------------------------------------------------------------------------
       4.8 Procedure with IN OUT parameter
       ------------------------------------------------------------------------ */
    PROCEDURE add_bonus (
        p_marks IN OUT NUMBER
    ) AS
    BEGIN
        p_marks := p_marks + 5;
    END add_bonus;


    /* ------------------------------------------------------------------------
       4.9 Procedure demonstrating ZERO_DIVIDE
       ------------------------------------------------------------------------ */
    PROCEDURE divide_numbers (
        p_num1   IN NUMBER,
        p_num2   IN NUMBER,
        p_result OUT NUMBER
    ) AS
    BEGIN
        p_result := p_num1 / p_num2;

    EXCEPTION
        WHEN ZERO_DIVIDE THEN
            p_result := NULL;
            DBMS_OUTPUT.PUT_LINE('ZERO_DIVIDE: Cannot divide by zero.');
        WHEN OTHERS THEN
            p_result := NULL;
            DBMS_OUTPUT.PUT_LINE('Error code: ' || SQLCODE);
            DBMS_OUTPUT.PUT_LINE('Error message: ' || SQLERRM);
    END divide_numbers;


    /* ------------------------------------------------------------------------
       4.10 Procedure with user-defined exception and RAISE
       ------------------------------------------------------------------------ */
    PROCEDURE check_marks (
        p_marks IN NUMBER
    ) AS
    BEGIN
        IF p_marks < 0 OR p_marks > 100 THEN
            RAISE e_invalid_marks;
        END IF;

        DBMS_OUTPUT.PUT_LINE('Valid marks: ' || p_marks);

    EXCEPTION
        WHEN e_invalid_marks THEN
            DBMS_OUTPUT.PUT_LINE(
                'User-defined exception: Marks must be between 0 and 100.'
            );
    END check_marks;


    /* ------------------------------------------------------------------------
       4.11 Function - calculate grade
       A function must return a value.
       ------------------------------------------------------------------------ */
    FUNCTION calculate_grade (
        p_marks IN NUMBER
    ) RETURN VARCHAR2 AS
    BEGIN
        IF p_marks IS NULL OR p_marks < 0 OR p_marks > 100 THEN
            RETURN 'INVALID';
        ELSIF p_marks >= 80 THEN
            RETURN 'A';
        ELSIF p_marks >= 70 THEN
            RETURN 'B';
        ELSIF p_marks >= 60 THEN
            RETURN 'C';
        ELSIF p_marks >= c_pass_mark THEN
            RETURN 'D';
        ELSE
            RETURN 'F';
        END IF;
    END calculate_grade;


    /* ------------------------------------------------------------------------
       4.12 Function with NO_DATA_FOUND handling
       ------------------------------------------------------------------------ */
    FUNCTION get_marks (
        p_id IN NUMBER
    ) RETURN NUMBER AS
        v_marks student_pkg_demo.marks%TYPE;
    BEGIN
        SELECT marks
        INTO v_marks
        FROM student_pkg_demo
        WHERE student_id = p_id;

        RETURN v_marks;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
        WHEN TOO_MANY_ROWS THEN
            RETURN NULL;
    END get_marks;


    /* ------------------------------------------------------------------------
       4.13 Exception propagation / nested block example
       The inner block raises an exception. Because it does not handle that
       exception, it propagates to the outer block.
       ------------------------------------------------------------------------ */
    PROCEDURE demonstrate_exception_scope AS
        e_demo EXCEPTION;
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Starting outer block.');
    
        BEGIN
            DBMS_OUTPUT.PUT_LINE('Starting inner block.');
            RAISE e_demo;
        END;

        DBMS_OUTPUT.PUT_LINE('This line is skipped after the exception.');

    EXCEPTION
        WHEN e_demo THEN
            DBMS_OUTPUT.PUT_LINE(
                'Outer block handled the exception from the inner block.'
            );
    END demonstrate_exception_scope;

END student_management_pkg;
/


/* ============================================================================
   SECTION 5 - CALL PACKAGE PROCEDURES
   Syntax: package_name.procedure_name
   ============================================================================ */

BEGIN
    student_management_pkg.show_message;
END;
/


/* ============================================================================
   SECTION 6 - INSERT USING PACKAGE
   ============================================================================ */

BEGIN
    student_management_pkg.add_student(1003, 'Kumar', 78);
END;
/

SELECT * FROM student_pkg_demo;


/* ============================================================================
   SECTION 7 - UPDATE USING PACKAGE
   ============================================================================ */

BEGIN
    student_management_pkg.update_marks(1003, 88);
    student_management_pkg.update_marks(9999, 60);
END;
/

SELECT * FROM student_pkg_demo;


/* ============================================================================
   SECTION 8 - DISPLAY STUDENT AND HANDLE NO_DATA_FOUND
   ============================================================================ */

BEGIN
    student_management_pkg.display_student(1001);
    student_management_pkg.display_student(9999);
END;
/


/* ============================================================================
   SECTION 9 - TEST OUT PARAMETER
   ============================================================================ */

DECLARE
    v_total NUMBER;
BEGIN
    student_management_pkg.calculate_total(10, 20, v_total);
    DBMS_OUTPUT.PUT_LINE('Total = ' || v_total);
END;
/


/* ============================================================================
   SECTION 10 - TEST IN OUT PARAMETER
   ============================================================================ */

DECLARE
    v_marks NUMBER := 80;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Before bonus = ' || v_marks);

    student_management_pkg.add_bonus(v_marks);

    DBMS_OUTPUT.PUT_LINE('After bonus  = ' || v_marks);
END;
/


/* ============================================================================
   SECTION 11 - TEST ZERO_DIVIDE
   ============================================================================ */

DECLARE
    v_result NUMBER;
BEGIN
    student_management_pkg.divide_numbers(10, 0, v_result);
    DBMS_OUTPUT.PUT_LINE('Result = ' || NVL(TO_CHAR(v_result), 'NULL'));
END;
/


/* ============================================================================
   SECTION 12 - TEST USER-DEFINED EXCEPTION
   ============================================================================ */

BEGIN
    student_management_pkg.check_marks(80);
    student_management_pkg.check_marks(120);
END;
/


/* ============================================================================
   SECTION 13 - CALL FUNCTION FROM PL/SQL
   ============================================================================ */

DECLARE
    v_grade VARCHAR2(10);
BEGIN
    v_grade := student_management_pkg.calculate_grade(85);
    DBMS_OUTPUT.PUT_LINE('Grade = ' || v_grade);
END;
/


/* ============================================================================
   SECTION 14 - CALL FUNCTION FROM SQL
   ============================================================================ */

SELECT
    student_id,
    student_name,
    marks,
    student_management_pkg.calculate_grade(marks) AS grade
FROM student_pkg_demo;


/* ============================================================================
   SECTION 15 - TEST FUNCTION GET_MARKS
   ============================================================================ */

DECLARE
    v_marks NUMBER;
BEGIN
    v_marks := student_management_pkg.get_marks(1001);

    IF v_marks IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('Student not found.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Marks = ' || v_marks);
    END IF;
END;
/


/* ============================================================================
   SECTION 16 - TEST EXCEPTION PROPAGATION
   ============================================================================ */

BEGIN
    student_management_pkg.demonstrate_exception_scope;
END;
/


/* ============================================================================
   SECTION 17 - DELETE USING PACKAGE
   ============================================================================ */

BEGIN
    student_management_pkg.delete_student(1003);
    student_management_pkg.delete_student(9999);
END;
/

SELECT * FROM student_pkg_demo;


/* ============================================================================
   SECTION 18 - CHECK PACKAGE STATUS
   Both PACKAGE and PACKAGE BODY should show VALID.
   ============================================================================ */

SELECT object_name, object_type, status
FROM user_objects
WHERE object_name = 'STUDENT_MANAGEMENT_PKG'
ORDER BY object_type;


/* ============================================================================
   SECTION 19 - CHECK COMPILATION ERRORS
   If the package is INVALID, inspect this query.
   ============================================================================ */

SELECT name, type, line, position, text
FROM user_errors
WHERE name = 'STUDENT_MANAGEMENT_PKG'
ORDER BY sequence;


/* ============================================================================
   SECTION 20 - SAVE CHANGES
   ============================================================================ */

COMMIT;


/* ============================================================================
   END OF INTEGRATED PL/SQL PACKAGE PRACTICE FILE
===============================================================================
*/

select * from student;

declare
    cursor c_student IS
        select * from student;
begin
    OPEN c_student;
    v_student;

    loop

        FETCH c_student INTO v_student;
        EXIT WHEN c_student%NOTFOUND;

    end loop;
    
end;
/

DECLARE
    CURSOR c_student IS
        SELECT *
        FROM student_info;

    v_student student_info%ROWTYPE;

BEGIN
    -- 1. UPDATE DATA
    UPDATE student_info
    SET marks = 95
    WHERE student_id = 1001;

    -- 2. OPEN CURSOR
    OPEN c_student;

    -- 3. FETCH DATA
    LOOP
        FETCH c_student INTO v_student;
        EXIT WHEN c_student%NOTFOUND;

        -- 4. DISPLAY DATA
        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || v_student.student_id ||
            ' | Name: ' || v_student.student_name ||
            ' | Marks: ' || v_student.marks
        );
    END LOOP;

    -- 5. CLOSE CURSOR
    CLOSE c_student;

END;
/


DECLARE
    CURSOR c_student IS
        SELECT * FROM student;

    v_student student%ROWTYPE;

BEGIN
    OPEN c_student;

    LOOP
        FETCH c_student INTO v_student;

        EXIT WHEN c_student%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(
            'ID: ' || v_student.student_id ||
            ' | Last Name: ' || v_student.last_name ||
            ' | First Name: ' || v_student.first_name ||
            ' | Programme: ' || v_student.programme ||
            ' | Phone: ' || v_student.phone ||
            ' | Join Date: ' || v_student.join_date
        );

    END LOOP;

    CLOSE c_student;
END;
/