/*
============================================================
PL/SQL PACKAGE - COMPLETE PRACTICE FILE
============================================================
Environment: Oracle Database / Oracle APEX

A PACKAGE groups related procedures, functions, variables,
constants, cursors and exceptions.

Run the statements in order.
In Oracle APEX SQL Commands, execute each CREATE statement
and each PL/SQL block separately if necessary.

DBMS_OUTPUT messages may require enabling the DBMS Output panel.
============================================================
*/


/* ----------------------------------------------------------
   1. CREATE A SAMPLE TABLE
   Run this section only once.
---------------------------------------------------------- */

CREATE TABLE package_student (
    student_id NUMBER PRIMARY KEY,
    student_name VARCHAR2(100) NOT NULL,
    marks NUMBER(5,2)
);


/* ----------------------------------------------------------
   2. INSERT SAMPLE DATA
---------------------------------------------------------- */

INSERT INTO package_student (student_id, student_name, marks)
VALUES (1001, 'Ali', 80);

INSERT INTO package_student (student_id, student_name, marks)
VALUES (1002, 'Siti', 90);

COMMIT;


/* ----------------------------------------------------------
   3. PACKAGE SPECIFICATION
   The specification declares public procedures, functions,
   constants and variables that can be accessed from outside.
---------------------------------------------------------- */

CREATE OR REPLACE PACKAGE student_pkg
AS
    -- Public constant
    c_pass_mark CONSTANT NUMBER := 50;

    -- Public procedure declarations
    PROCEDURE display_message;

    PROCEDURE add_student (
        p_student_id IN NUMBER,
        p_name       IN VARCHAR2,
        p_marks      IN NUMBER
    );

    PROCEDURE update_marks (
        p_student_id IN NUMBER,
        p_marks      IN NUMBER
    );

    PROCEDURE display_student (
        p_student_id IN NUMBER
    );

    -- Public function declaration
    FUNCTION calculate_grade (
        p_marks IN NUMBER
    ) RETURN VARCHAR2;

    FUNCTION get_student_marks (
        p_student_id IN NUMBER
    ) RETURN NUMBER;
END student_pkg;
/


/* ----------------------------------------------------------
   4. PACKAGE BODY
   The package body contains the implementation of procedures
   and functions declared in the package specification.
---------------------------------------------------------- */

CREATE OR REPLACE PACKAGE BODY student_pkg
AS

    -- Private variable: accessible only inside this package body
    v_package_message VARCHAR2(100) := 'Student Package is running';

    /* Private procedure: not declared in package specification,
       so it cannot be called directly from outside the package. */
    PROCEDURE show_private_message
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Private message: ' || v_package_message);
    END show_private_message;


    /* Public procedure 1 */
    PROCEDURE display_message
    AS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Welcome to PL/SQL Package');
        show_private_message;
    END display_message;


    /* Public procedure 2: INSERT student */
    PROCEDURE add_student (
        p_student_id IN NUMBER,
        p_name       IN VARCHAR2,
        p_marks      IN NUMBER
    )
    AS
    BEGIN
        INSERT INTO package_student (
            student_id,
            student_name,
            marks
        )
        VALUES (
            p_student_id,
            p_name,
            p_marks
        );

        DBMS_OUTPUT.PUT_LINE('Student inserted successfully.');

    EXCEPTION
        WHEN DUP_VAL_ON_INDEX THEN
            DBMS_OUTPUT.PUT_LINE('Error: Student ID already exists.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
    END add_student;


    /* Public procedure 3: UPDATE marks */
    PROCEDURE update_marks (
        p_student_id IN NUMBER,
        p_marks      IN NUMBER
    )
    AS
    BEGIN
        UPDATE package_student
        SET marks = p_marks
        WHERE student_id = p_student_id;

        IF SQL%NOTFOUND THEN
            DBMS_OUTPUT.PUT_LINE('Student not found.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Marks updated successfully.');
        END IF;

    EXCEPTION
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
    END update_marks;


    /* Public procedure 4: DISPLAY student details */
    PROCEDURE display_student (
        p_student_id IN NUMBER
    )
    AS
        v_name  package_student.student_name%TYPE;
        v_marks package_student.marks%TYPE;
    BEGIN
        SELECT student_name, marks
        INTO v_name, v_marks
        FROM package_student
        WHERE student_id = p_student_id;

        DBMS_OUTPUT.PUT_LINE('Student ID: ' || p_student_id);
        DBMS_OUTPUT.PUT_LINE('Name      : ' || v_name);
        DBMS_OUTPUT.PUT_LINE('Marks     : ' || v_marks);
        DBMS_OUTPUT.PUT_LINE('Grade     : ' || calculate_grade(v_marks));

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('Error: Student not found.');
        WHEN TOO_MANY_ROWS THEN
            DBMS_OUTPUT.PUT_LINE('Error: More than one row returned.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
    END display_student;


    /* Public function 1: RETURN grade */
    FUNCTION calculate_grade (
        p_marks IN NUMBER
    ) RETURN VARCHAR2
    AS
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


    /* Public function 2: GET marks by student ID */
    FUNCTION get_student_marks (
        p_student_id IN NUMBER
    ) RETURN NUMBER
    AS
        v_marks package_student.marks%TYPE;
    BEGIN
        SELECT marks
        INTO v_marks
        FROM package_student
        WHERE student_id = p_student_id;

        RETURN v_marks;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RETURN NULL;
    END get_student_marks;

END student_pkg;
/


/* ----------------------------------------------------------
   5. CALL A PROCEDURE IN THE PACKAGE
   Syntax: package_name.procedure_name
---------------------------------------------------------- */

BEGIN
    student_pkg.display_message;
END;
/


/* ----------------------------------------------------------
   6. CALL PROCEDURE TO INSERT A STUDENT
---------------------------------------------------------- */

BEGIN
    student_pkg.add_student(1003, 'Kumar', 75);
END;
/

SELECT * FROM package_student;


/* ----------------------------------------------------------
   7. CALL PROCEDURE TO UPDATE MARKS
---------------------------------------------------------- */

BEGIN
    student_pkg.update_marks(1003, 85);
END;
/

SELECT * FROM package_student;


/* ----------------------------------------------------------
   8. CALL PROCEDURE TO DISPLAY STUDENT DETAILS
---------------------------------------------------------- */

BEGIN
    student_pkg.display_student(1001);
    student_pkg.display_student(1003);
    student_pkg.display_student(9999);
END;
/


/* ----------------------------------------------------------
   9. CALL FUNCTION IN A PL/SQL BLOCK
---------------------------------------------------------- */

DECLARE
    v_grade VARCHAR2(10);
BEGIN
    v_grade := student_pkg.calculate_grade(85);

    DBMS_OUTPUT.PUT_LINE('Grade = ' || v_grade);
END;
/


/* ----------------------------------------------------------
   10. CALL FUNCTION USING SELECT
---------------------------------------------------------- */

SELECT
    student_id,
    student_name,
    marks,
    student_pkg.calculate_grade(marks) AS grade
FROM package_student;


/* ----------------------------------------------------------
   11. CALL FUNCTION TO GET STUDENT MARKS
---------------------------------------------------------- */

DECLARE
    v_marks NUMBER;
BEGIN
    v_marks := student_pkg.get_student_marks(1001);

    IF v_marks IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('Student not found.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Student marks = ' || v_marks);
    END IF;
END;
/


/* ----------------------------------------------------------
   12. VIEW PACKAGE STATUS
   USER_OBJECTS shows whether the package specification and
   package body are VALID.
---------------------------------------------------------- */

SELECT object_name, object_type, status
FROM user_objects
WHERE object_name = 'STUDENT_PKG'
ORDER BY object_type;


/* ----------------------------------------------------------
   13. VIEW PACKAGE ERRORS IF INVALID
---------------------------------------------------------- */

SELECT name, type, line, position, text
FROM user_errors
WHERE name = 'STUDENT_PKG'
ORDER BY sequence;


/* ----------------------------------------------------------
   14. COMMIT CHANGES
---------------------------------------------------------- */

COMMIT;


/* ----------------------------------------------------------
   END OF PL/SQL PACKAGE PRACTICE FILE
---------------------------------------------------------- */
