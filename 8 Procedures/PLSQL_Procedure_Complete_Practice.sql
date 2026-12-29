/*
============================================================
PL/SQL PROCEDURE - COMPLETE PRACTICE FILE
============================================================
Environment: Oracle Database / Oracle APEX
Run the examples in order.

Note:
- Each procedure is created with CREATE OR REPLACE PROCEDURE.
- Run each anonymous PL/SQL block to test the procedure.
- If using Oracle APEX SQL Commands, execute one PL/SQL block
  at a time if the editor does not accept multiple statements.
- DBMS_OUTPUT messages may require enabling the DBMS Output panel.
============================================================
*/


/* ----------------------------------------------------------
   1. SIMPLE PROCEDURE
   Procedure without parameters.
---------------------------------------------------------- */

CREATE OR REPLACE PROCEDURE show_message
AS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Hello! This is my first procedure.');
END;
/

BEGIN
    show_message;
END;
/


/* ----------------------------------------------------------
   2. PROCEDURE WITH IN PARAMETER
   IN passes a value into the procedure.
---------------------------------------------------------- */

CREATE OR REPLACE PROCEDURE greet_student (
    p_name IN VARCHAR2
)
AS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Hello, ' || p_name);
END;
/

BEGIN
    greet_student('Ali');
END;
/


/* ----------------------------------------------------------
   3. PROCEDURE WITH MULTIPLE IN PARAMETERS
---------------------------------------------------------- */

CREATE OR REPLACE PROCEDURE display_student (
    p_student_id IN NUMBER,
    p_name       IN VARCHAR2,
    p_course     IN VARCHAR2
)
AS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Student ID: ' || p_student_id);
    DBMS_OUTPUT.PUT_LINE('Name      : ' || p_name);
    DBMS_OUTPUT.PUT_LINE('Course    : ' || p_course);
END;
/

BEGIN
    display_student(1001, 'Ali', 'Diploma in Computer Science');
END;
/


/* ----------------------------------------------------------
   4. PROCEDURE WITH OUT PARAMETER
   OUT sends a value back to the calling PL/SQL block.
---------------------------------------------------------- */

CREATE OR REPLACE PROCEDURE calculate_total (
    p_num1  IN  NUMBER,
    p_num2  IN  NUMBER,
    p_total OUT NUMBER
)
AS
BEGIN
    p_total := p_num1 + p_num2;
END;
/

DECLARE
    v_result NUMBER;
BEGIN
    calculate_total(10, 20, v_result);
    DBMS_OUTPUT.PUT_LINE('Total = ' || v_result);
END;
/


/* ----------------------------------------------------------
   5. PROCEDURE WITH IN OUT PARAMETER
   IN OUT receives a value and can return an updated value.
---------------------------------------------------------- */

CREATE OR REPLACE PROCEDURE add_bonus (
    p_salary IN OUT NUMBER
)
AS
BEGIN
    p_salary := p_salary + 500;
END;
/

DECLARE
    v_salary NUMBER := 3000;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Before bonus = ' || v_salary);

    add_bonus(v_salary);

    DBMS_OUTPUT.PUT_LINE('After bonus  = ' || v_salary);
END;
/


/* ----------------------------------------------------------
   6. CREATE A SAMPLE TABLE
   Run this section only once.
---------------------------------------------------------- */

CREATE TABLE student_info (
    student_id NUMBER PRIMARY KEY,
    student_name VARCHAR2(100) NOT NULL,
    course VARCHAR2(100),
    marks NUMBER(5,2)
);


/* ----------------------------------------------------------
   7. PROCEDURE TO INSERT DATA
---------------------------------------------------------- */

CREATE OR REPLACE PROCEDURE insert_student (
    p_student_id   IN NUMBER,
    p_student_name IN VARCHAR2,
    p_course       IN VARCHAR2,
    p_marks        IN NUMBER
)
AS
BEGIN
    INSERT INTO student_info (
        student_id,
        student_name,
        course,
        marks
    )
    VALUES (
        p_student_id,
        p_student_name,
        p_course,
        p_marks
    );

    DBMS_OUTPUT.PUT_LINE('Student inserted successfully.');
EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        DBMS_OUTPUT.PUT_LINE('Error: Student ID already exists.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

BEGIN
    insert_student(1001, 'Ali', 'DCS', 85);
    insert_student(1002, 'Siti', 'DCS', 90);
END;
/

SELECT * FROM student_info;


/* ----------------------------------------------------------
   8. PROCEDURE TO UPDATE DATA
---------------------------------------------------------- */

CREATE OR REPLACE PROCEDURE update_student_marks (
    p_student_id IN NUMBER,
    p_new_marks  IN NUMBER
)
AS
BEGIN
    UPDATE student_info
    SET marks = p_new_marks
    WHERE student_id = p_student_id;

    IF SQL%NOTFOUND THEN
        DBMS_OUTPUT.PUT_LINE('Student not found.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Student marks updated successfully.');
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

BEGIN
    update_student_marks(1001, 95);
    update_student_marks(9999, 70);
END;
/

SELECT * FROM student_info;


/* ----------------------------------------------------------
   9. PROCEDURE TO DELETE DATA
---------------------------------------------------------- */

CREATE OR REPLACE PROCEDURE delete_student (
    p_student_id IN NUMBER
)
AS
BEGIN
    DELETE FROM student_info
    WHERE student_id = p_student_id;

    IF SQL%NOTFOUND THEN
        DBMS_OUTPUT.PUT_LINE('Student not found. No record deleted.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Student deleted successfully.');
    END IF;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

BEGIN
    delete_student(1002);
    delete_student(9999);
END;
/

SELECT * FROM student_info;


/* ----------------------------------------------------------
   10. PROCEDURE TO RETRIEVE DATA USING SELECT INTO
---------------------------------------------------------- */

CREATE OR REPLACE PROCEDURE get_student_details (
    p_student_id IN NUMBER
)
AS
    v_name   student_info.student_name%TYPE;
    v_course student_info.course%TYPE;
    v_marks  student_info.marks%TYPE;
BEGIN
    SELECT student_name, course, marks
    INTO v_name, v_course, v_marks
    FROM student_info
    WHERE student_id = p_student_id;

    DBMS_OUTPUT.PUT_LINE('Student name: ' || v_name);
    DBMS_OUTPUT.PUT_LINE('Course      : ' || v_course);
    DBMS_OUTPUT.PUT_LINE('Marks       : ' || v_marks);

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('Error: Student ID not found.');
    WHEN TOO_MANY_ROWS THEN
        DBMS_OUTPUT.PUT_LINE('Error: More than one student record found.');
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
END;
/

BEGIN
    get_student_details(1001);
    get_student_details(9999);
END;
/


/* ----------------------------------------------------------
   11. PROCEDURE WITH VALIDATION AND USER-DEFINED EXCEPTION
---------------------------------------------------------- */

CREATE OR REPLACE PROCEDURE check_student_marks (
    p_marks IN NUMBER
)
AS
    e_invalid_marks EXCEPTION;
BEGIN
    IF p_marks < 0 OR p_marks > 100 THEN
        RAISE e_invalid_marks;
    END IF;

    DBMS_OUTPUT.PUT_LINE('Valid marks: ' || p_marks);

EXCEPTION
    WHEN e_invalid_marks THEN
        DBMS_OUTPUT.PUT_LINE('Invalid marks. Marks must be between 0 and 100.');
END;
/

BEGIN
    check_student_marks(80);
    check_student_marks(120);
END;
/


/* ----------------------------------------------------------
   12. COMMIT CHANGES
   Run COMMIT after checking the inserted/updated/deleted data
   if you want to save the changes permanently.
---------------------------------------------------------- */

COMMIT;


/* ----------------------------------------------------------
   END OF PL/SQL PROCEDURE PRACTICE FILE
---------------------------------------------------------- */
