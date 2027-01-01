SELECT * FROM STUDENT;
SELECT * FROM EQUIPMENT;
SELECT * FROM EQUIPMENT_UNIT;
SELECT * FROM LOAN;
SELECT * FROM RESERVATION;

DROP TABLE STUDENT;
DROP TABLE EQUIPMENT;
DROP TABLE EQUIPMENT_UNIT;
DROP TABLE LOAN;
DROP TABLE RESERVATION;

CREATE TABLE STUDENT(
	STUDENT_ID NUMBER(10) NOT NULL,
	LAST_NAME VARCHAR2(25) NOT NULL,
	FIRST_NAME VARCHAR2(25) NOT NULL,
	PROGRAMME  VARCHAR2(30) NOT NULL,
	PHONE VARCHAR2(25) NULL,
	JOIN_DATE DATE NOT NULL,

	CONSTRAINT PK_STUDENT PRIMARY KEY (STUDENT_ID)
);
/

CREATE TABLE EQUIPMENT (
	EQUIPMENT_ID NUMBER(10) NOT NULL, 
	EQUIPMENT_NAME VARCHAR2(60) NOT NULL, 
	DESCRIPTION VARCHAR2(200) NOT NULL,
	CATEGORY VARCHAR2(25) NOT NULL,
	ACQUIRED_DATE DATE NOT NULL,

	CONSTRAINT PK_EQUIPMENT PRIMARY KEY (EQUIPMENT_ID)
);
/

CREATE TABLE EQUIPMENT_UNIT (
    UNIT_ID NUMBER(10) NOT NULL,
    EQUIPMENT_ID NUMBER(10) NOT NULL,
    STATUS VARCHAR2(15) NOT NULL,

    CONSTRAINT PK_EQUIPMENT_UNIT 
	 	PRIMARY KEY (EQUIPMENT_ID, UNIT_ID),

    CONSTRAINT FK_UNIT_EQUIPMENT
      FOREIGN KEY (EQUIPMENT_ID)
		REFERENCES EQUIPMENT(EQUIPMENT_ID)
);
/

CREATE TABLE LOAN (
   LOAN_DATE DATE NOT NULL,
   UNIT_ID NUMBER(10) NOT NULL,
   STUDENT_ID NUMBER(10) NOT NULL,
   EQUIPMENT_ID NUMBER(10) NOT NULL,
   ACT_RET_DATE DATE NULL,
   EXP_RET_DATE DATE NOT NULL,

   CONSTRAINT PK_LOAN
      PRIMARY KEY (EQUIPMENT_ID, UNIT_ID, LOAN_DATE),

   CONSTRAINT FK_LOAN_STUDENT
      FOREIGN KEY (STUDENT_ID)
      REFERENCES STUDENT(STUDENT_ID),

   CONSTRAINT FK_LOAN_UNIT
      FOREIGN KEY (EQUIPMENT_ID, UNIT_ID)
      REFERENCES EQUIPMENT_UNIT(EQUIPMENT_ID, UNIT_ID)
);
/

CREATE TABLE RESERVATION (
   RES_DATE DATE NOT NULL,
   STUDENT_ID NUMBER(10) NOT NULL,
   EQUIPMENT_ID NUMBER(10) NOT NULL,

   CONSTRAINT PK_RESERVATION
      PRIMARY KEY (RES_DATE, STUDENT_ID, EQUIPMENT_ID),

   CONSTRAINT FK_RES_STUDENT
      FOREIGN KEY (STUDENT_ID)
      REFERENCES STUDENT(STUDENT_ID),

   CONSTRAINT FK_RES_EQUIPMENT
      FOREIGN KEY (EQUIPMENT_ID)
      REFERENCES EQUIPMENT(EQUIPMENT_ID)
);

-- =====
SELECT * FROM STUDENT;

delete from STUDENT
where STUDENT_ID = 101;

BEGIN
	INSERT INTO STUDENT VALUES(101, 'Tan', 'Jia Wei', 'DIT', '010-0000101', TO_DATE('01-SEP-2026', 'DD-MON-YYYY'));
	INSERT INTO STUDENT VALUES(102, 'Lim', 'Mei Ling', 'DIT', '010-0000102', TO_DATE('01-SEP-2026', 'DD-MON-YYYY'));
	INSERT INTO STUDENT VALUES(103, 'Ahmad', 'Aiman', 'DIT', '010-0000103', TO_DATE('02-SEP-2026', 'DD-MON-YYYY'));
	INSERT INTO STUDENT VALUES(104, 'Tan', 'Yi Xin', 'DCS', '010-0000104', TO_DATE('02-SEP-2026', 'DD-MON-YYYY'));
	INSERT INTO STUDENT VALUES(105, 'Kumar', 'Arun', 'DCS', '010-0000105', TO_DATE('03-SEP-2026', 'DD-MON-YYYY'));
	INSERT INTO STUDENT VALUES(106, 'Hassan', 'Nurul', 'DIT', '010-0000106', TO_DATE('03-SEP-2026', 'DD-MON-YYYY'));
END;
/

SELECT * FROM EQUIPMENT;

BEGIN
	INSERT INTO EQUIPMENT VALUES(201, 'Laptop', 'Portable computer', 'COMPUTING', DATE '2026-07-01');
	INSERT INTO EQUIPMENT VALUES(202, 'Projector', 'Portable HD projector', 'AV', DATE '2026-07-01');
	INSERT INTO EQUIPMENT VALUES(203, 'Camera', 'Digital camera', 'MEDIA', DATE '2026-07-02');
	INSERT INTO EQUIPMENT VALUES(204, 'Tripod', 'Adjustable stand', 'MEDIA', DATE '2026-07-02');
	INSERT INTO EQUIPMENT VALUES(205, 'Tablet', 'Touchscreen device', 'COMPUTING', DATE '2026-07-03');
	INSERT INTO EQUIPMENT VALUES(206, 'Microphone', 'Wireless microphone', 'AV', DATE '2026-07-03');
END;
/

SELECT * FROM EQUIPMENT_UNIT;
BEGIN
	INSERT INTO EQUIPMENT_UNIT VALUES(1, 201, 'AVAILABLE');
	INSERT INTO EQUIPMENT_UNIT VALUES(2, 201, 'ON_LOAN');
	INSERT INTO EQUIPMENT_UNIT VALUES(1, 202, 'ON_LOAN');
	INSERT INTO EQUIPMENT_UNIT VALUES(2, 202, 'ON_LOAN');
	INSERT INTO EQUIPMENT_UNIT VALUES(1, 203, 'AVAILABLE');
	INSERT INTO EQUIPMENT_UNIT VALUES(2, 203, 'DAMAGED');
	INSERT INTO EQUIPMENT_UNIT VALUES(1, 204, 'AVAILABLE');
	INSERT INTO EQUIPMENT_UNIT VALUES(1, 205, 'ON_LOAN');
	INSERT INTO EQUIPMENT_UNIT VALUES(2, 205, 'AVAILABLE');
	INSERT INTO EQUIPMENT_UNIT VALUES(1, 206, 'DAMAGED');
END;
/

SELECT * FROM LOAN;

BEGIN
	INSERT INTO LOAN VALUES(DATE '2026-11-20', 2, 101, 201, NULL, DATE '2026-11-23');
	INSERT INTO LOAN VALUES(DATE '2026-11-20', 1, 102, 202, NULL, DATE '2026-11-23');
	INSERT INTO LOAN VALUES(DATE '2026-11-21', 2, 103, 202, NULL, DATE '2026-11-24');
	INSERT INTO LOAN VALUES(DATE '2026-11-21', 1, 104, 205, NULL, DATE '2026-11-24');
	INSERT INTO LOAN VALUES(DATE '2026-11-18', 1, 105, 204, DATE '2026-11-20', DATE '2026-11-21');
END;
/

SELECT * FROM RESERVATION;

BEGIN
	INSERT INTO RESERVATION VALUES (DATE '2026-11-21', 105, 202);
	INSERT INTO RESERVATION VALUES (DATE '2026-11-22', 106, 202);
END;
/

-- =====

SELECT TABLE_NAME
FROM USER_TABLES
ORDER BY TABLE_NAME;

DESC STUDENT;
DESC EQUIPMENT;
DESC EQUIPMENT_UNIT;
DESC LOAN;
DESC RESERVATION;

SELECT * FROM STUDENT;

DROP SEQUENCE STUDENT_ID_SEQ;

CREATE SEQUENCE STUDENT_ID_SEQ
START WITH 107
INCREMENT BY 1
NOCACHE;
/

INSERT INTO STUDENT (STUDENT_ID, LAST_NAME, FIRST_NAME, PROGRAMME, PHONE, JOIN_DATE)
VALUES (STUDENT_ID_SEQ.NEXTVAL, 'LOREM', 'Abu', 'DIT', '010-1234567', SYSDATE);
/

DESC STUDENT;
/

CREATE OR REPLACE PROCEDURE TIME_CHECK
	IS
    	v_day VARCHAR2(10);
    	v_time NUMBER;

	BEGIN
    	-- v_day := TO_CHAR(SYSDATE, 'DY', 'NLS_DATE_LANGUAGE=ENGLISH');
    	-- v_time := TO_NUMBER(TO_CHAR(SYSDATE, 'HH24MI'));

    	-- IF v_day IN ('MON', 'TUE', 'WED', 'THU', 'FRI') THEN

      --   	IF v_time < 800 OR v_time >= 1700 THEN
      --       RAISE_APPLICATION_ERROR(-20010,'Operation only allowed from 8 AM to 5 PM.');
      --   	END IF;

    	-- ELSIF v_day = 'SAT' THEN

      -- 	IF v_time < 800 OR v_time >= 1200 THEN
      --    	RAISE_APPLICATION_ERROR(-20011,'Saturday operation only allowed from 8 AM to 12 PM.');
      -- 	END IF;

    	-- ELSE
      --   RAISE_APPLICATION_ERROR(-20012,'System is closed on Sunday.');

    	-- END IF;

    DBMS_OUTPUT.PUT_LINE('Business hours verified.');

END TIME_CHECK;
/

CREATE OR REPLACE PACKAGE EQUIPMENT_PKG AS 
	
   PROCEDURE NEW_STUDENT (
      p_last_name IN STUDENT.LAST_NAME%TYPE,
      p_first_name IN STUDENT.FIRST_NAME%TYPE,
      p_programme IN STUDENT.PROGRAMME%TYPE,
      p_phone IN STUDENT.PHONE%TYPE
   );

   FUNCTION NEW_LOAN (
      p_equipment_id IN NUMBER,
      p_student_id IN NUMBER
   ) RETURN DATE;

   FUNCTION NEW_LOAN (
      p_equipment_id IN NUMBER,
      p_last_name IN VARCHAR2
   ) RETURN DATE;

	PROCEDURE RETURN_EQUIPMENT (
    	p_equipment_id IN NUMBER,
    	p_unit_id IN NUMBER,
    	p_new_status IN VARCHAR2
	);

END EQUIPMENT_PKG;
/

CREATE OR REPLACE PACKAGE BODY EQUIPMENT_PKG AS 
	
	PROCEDURE EXCEPTION_HANDLER (
    	p_error_code IN NUMBER,
    	p_program_name IN VARCHAR2
	) IS
	BEGIN

    	IF p_error_code = -1 THEN
        RAISE_APPLICATION_ERROR(-20001,p_program_name || ': Duplicate record.');

    	ELSIF p_error_code = -2291 THEN
        RAISE_APPLICATION_ERROR(-20002,p_program_name || ': Parent record does not exist.');

    	ELSIF p_error_code = -2292 THEN
        RAISE_APPLICATION_ERROR(-20003,p_program_name || ': Child records exist.');

    	ELSE
        RAISE_APPLICATION_ERROR(-20004,p_program_name || ': Unexpected error.');

    	END IF;

	END EXCEPTION_HANDLER;

	PROCEDURE NEW_STUDENT (
    	p_last_name IN STUDENT.LAST_NAME%TYPE,
    	p_first_name IN STUDENT.FIRST_NAME%TYPE,
    	p_programme IN STUDENT.PROGRAMME%TYPE,
    	p_phone IN STUDENT.PHONE%TYPE
	) IS
	BEGIN
    	INSERT INTO STUDENT (STUDENT_ID,LAST_NAME,FIRST_NAME,PROGRAMME,PHONE,JOIN_DATE)
    	VALUES (STUDENT_ID_SEQ.NEXTVAL,p_last_name,p_first_name,p_programme,p_phone,SYSDATE);

    	DBMS_OUTPUT.PUT_LINE('New student added successfully.');
	END NEW_STUDENT;
	
	PROCEDURE RESERVE_EQUIPMENT (
    	p_student_id IN NUMBER,
    	p_equipment_id IN NUMBER
	) IS
    	v_expected_date DATE;
	
	BEGIN
    	-- Insert reservation
   	INSERT INTO RESERVATION (RES_DATE,STUDENT_ID,EQUIPMENT_ID)
   	VALUES (SYSDATE,p_student_id,p_equipment_id);

    	-- Find earliest expected return date
    	SELECT MIN(EXP_RET_DATE)
    	INTO v_expected_date
    	FROM LOAN
    	WHERE EQUIPMENT_ID = p_equipment_id
    	AND ACT_RET_DATE IS NULL;

    	DBMS_OUTPUT.PUT_LINE('Reservation created successfully.');

    	DBMS_OUTPUT.PUT_LINE('Estimated availability date: ' || TO_CHAR(v_expected_date, 'DD-MON-YYYY'));

END RESERVE_EQUIPMENT;

	FUNCTION NEW_LOAN (
    	p_equipment_id IN NUMBER,
    	p_student_id IN NUMBER
	) RETURN DATE
	IS 
		v_count NUMBER;
		v_unit_id NUMBER;
		v_expected_date DATE;
		v_total_units NUMBER;
		v_on_loan NUMBER;
	BEGIN

		-- Check student
		SELECT COUNT(*)
    	INTO v_count
    	FROM STUDENT
    	WHERE STUDENT_ID = p_student_id;

		IF v_count = 0 THEN
      	RAISE_APPLICATION_ERROR(-20001,'Student does not exist.');
    	END IF;

		-- Check equipment
		SELECT COUNT(*)
    	INTO v_count
    	FROM EQUIPMENT
    	WHERE EQUIPMENT_ID = p_equipment_id;

    	IF v_count = 0 THEN
        	RAISE_APPLICATION_ERROR(-20002,'Equipment does not exist.');
    	END IF;

		-- Check available equipment unit
		SELECT MIN(UNIT_ID)
		INTO v_unit_id
		FROM EQUIPMENT_UNIT
		WHERE EQUIPMENT_ID = p_equipment_id
		AND STATUS = 'AVAILABLE';

		IF v_unit_id IS NOT NULL THEN
    		DBMS_OUTPUT.PUT_LINE('Available Unit ID: ' || v_unit_id);
		ELSE

    		-- Count total equipment units
    		SELECT COUNT(*)
    		INTO v_total_units
    		FROM EQUIPMENT_UNIT
    		WHERE EQUIPMENT_ID = p_equipment_id;

    		-- Count units that are ON_LOAN
    		SELECT COUNT(*)
    		INTO v_on_loan
    		FROM EQUIPMENT_UNIT
    		WHERE EQUIPMENT_ID = p_equipment_id
    		AND STATUS = 'ON_LOAN';

    		IF v_total_units > 0 AND v_on_loan = v_total_units THEN
				
				DBMS_OUTPUT.PUT_LINE('All units are currently on loan.');
				
				-- Call reservation procedure
				RESERVE_EQUIPMENT(p_student_id,p_equipment_id);
				
				RETURN NULL;

   		ELSE
        		DBMS_OUTPUT.PUT_LINE('No available unit. Some units may be damaged.');
        		RETURN NULL;
    		END IF;

		END IF;
	

		UPDATE EQUIPMENT_UNIT
		SET STATUS = 'ON_LOAN'
		WHERE EQUIPMENT_ID = p_equipment_id
		AND UNIT_ID = v_unit_id;
	
		v_expected_date := SYSDATE + 3;
			
		INSERT INTO LOAN (LOAN_DATE,UNIT_ID,STUDENT_ID,EQUIPMENT_ID,ACT_RET_DATE,EXP_RET_DATE)
		VALUES (SYSDATE,v_unit_id,p_student_id,p_equipment_id,NULL,v_expected_date);

		DBMS_OUTPUT.PUT_LINE('Loan created successfully.');
		DBMS_OUTPUT.PUT_LINE('Unit ID: ' || v_unit_id);
		DBMS_OUTPUT.PUT_LINE('Expected Return Date: ' || TO_CHAR(v_expected_date, 'DD-MON-YYYY'));

		RETURN v_expected_date;

	END NEW_LOAN;

	FUNCTION NEW_LOAN (
    	p_equipment_id IN NUMBER,
    	p_last_name IN VARCHAR2
	) RETURN DATE
	IS
	   CURSOR c_student IS
      SELECT STUDENT_ID, FIRST_NAME, LAST_NAME
      FROM STUDENT
      WHERE UPPER(LAST_NAME) = UPPER(p_last_name);

   	v_student_id NUMBER;
   	v_count NUMBER := 0;
   	v_expected_date DATE;

	BEGIN

   FOR rec IN c_student LOOP
      v_count := v_count + 1;
      v_student_id := rec.STUDENT_ID;

      DBMS_OUTPUT.PUT_LINE('Student Name: ' || rec.FIRST_NAME || ' ' || rec.LAST_NAME);
      DBMS_OUTPUT.PUT_LINE('Student ID: ' || rec.STUDENT_ID);

   END LOOP;

   IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20005,'Student not found.');

   ELSIF v_count > 1 THEN
      DBMS_OUTPUT.PUT_LINE('Multiple students found. Loan cancelled.');
      RETURN NULL;

   ELSE
      RETURN NEW_LOAN(p_equipment_id,v_student_id);
   END IF;

END NEW_LOAN;

	PROCEDURE RETURN_EQUIPMENT (
    	p_equipment_id IN NUMBER,
    	p_unit_id IN NUMBER,
    	p_new_status IN VARCHAR2
	) IS
		v_count NUMBER;
		v_reservation_count NUMBER;
	BEGIN
		IF UPPER(p_new_status) NOT IN ('AVAILABLE', 'DAMAGED') THEN
			RAISE_APPLICATION_ERROR(-20010,'Invalid status. Use AVAILABLE or DAMAGED.');
		END IF;

		SELECT COUNT(*)
		INTO v_count
		FROM LOAN
		WHERE EQUIPMENT_ID = p_equipment_id
		AND UNIT_ID = p_unit_id
		AND ACT_RET_DATE IS NULL;

		IF v_count = 0 THEN
			RAISE_APPLICATION_ERROR(-20011,'No active loan found for this equipment unit.');
		END IF;

		UPDATE LOAN
		SET ACT_RET_DATE = SYSDATE
		WHERE EQUIPMENT_ID = p_equipment_id
		AND UNIT_ID = p_unit_id
		AND ACT_RET_DATE IS NULL;

		UPDATE EQUIPMENT_UNIT
		SET STATUS = UPPER(p_new_status)
		WHERE EQUIPMENT_ID = p_equipment_id
		AND UNIT_ID = p_unit_id;

		SELECT COUNT(*)
		INTO v_reservation_count
		FROM RESERVATION
		WHERE EQUIPMENT_ID = p_equipment_id;

    	IF v_reservation_count > 0 THEN
        	DBMS_OUTPUT.PUT_LINE('This equipment has existing reservations.');

		ELSE
        	DBMS_OUTPUT.PUT_LINE('No reservation found.');
    	
		END IF;

    	DBMS_OUTPUT.PUT_LINE('Equipment returned successfully.');

	END RETURN_EQUIPMENT;

END EQUIPMENT_PKG;
/

CREATE OR REPLACE TRIGGER TRG_STUDENT_BUSINESS_HOURS
BEFORE INSERT OR UPDATE OR DELETE ON STUDENT
BEGIN
    TIME_CHECK;
END;
/

CREATE OR REPLACE TRIGGER TRG_EQUIPMENT_BUSINESS_HOURS
BEFORE INSERT OR UPDATE OR DELETE ON EQUIPMENT
BEGIN
    TIME_CHECK;
END;
/

CREATE OR REPLACE TRIGGER TRG_EQUIPMENT_UNIT_BUSINESS_HOURS
BEFORE INSERT OR UPDATE OR DELETE ON EQUIPMENT_UNIT
BEGIN
    TIME_CHECK;
END;
/

CREATE OR REPLACE TRIGGER TRG_LOAN_BUSINESS_HOURS
BEFORE INSERT OR UPDATE OR DELETE ON LOAN
BEGIN
    TIME_CHECK;
END;
/

CREATE OR REPLACE TRIGGER TRG_RESERVATION_BUSINESS_HOURS
BEFORE INSERT OR UPDATE OR DELETE ON RESERVATION
BEGIN
    TIME_CHECK;
END;
/

SELECT TRIGGER_NAME, TABLE_NAME, STATUS
FROM USER_TRIGGERS
WHERE TRIGGER_NAME LIKE 'TRG_%BUSINESS_HOURS';

-- TESTING --

BEGIN
    TIME_CHECK;
END;
/

INSERT INTO STUDENT
VALUES (STUDENT_ID_SEQ.NEXTVAL,'Test','Student','DIT','0101234567',SYSDATE);
/

BEGIN
    EQUIPMENT_PKG.NEW_STUDENT('ALI','AHMAD','DCS','0123456789');
END;
/

DECLARE
    v_date DATE;
BEGIN
    v_date := EQUIPMENT_PKG.NEW_LOAN(201, 101);

    DBMS_OUTPUT.PUT_LINE('Expected Return Date: ' || TO_CHAR(v_date, 'DD-MON-YYYY'));
END;
/

DECLARE
    v_date DATE;
BEGIN
    v_date := EQUIPMENT_PKG.NEW_LOAN(203, 'Lim');

    DBMS_OUTPUT.PUT_LINE(
        'Expected Return: ' ||
        TO_CHAR(v_date, 'DD-MON-YYYY')
    );

    COMMIT;
END;
/

DECLARE
    v_date DATE;
BEGIN
    v_date := EQUIPMENT_PKG.NEW_LOAN(201, 'Tan');

    IF v_date IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('Loan cancelled.');
    END IF;
END;
/

BEGIN
	EQUIPMENT_PKG.RETURN_EQUIPMENT(202, 1, 'AVAILABLE');
END;
/

SELECT * FROM LOAN
ORDER BY LOAN_DATE;

SELECT * FROM EQUIPMENT_UNIT
ORDER BY EQUIPMENT_ID, UNIT_ID;

SELECT * FROM RESERVATION;


SET SERVEROUTPUT ON;

BEGIN
    EQUIPMENT_PKG.RETURN_EQUIPMENT(
        202,
        1,
        'AVAILABLE'
    );

    COMMIT;
END;
/

BEGIN
    TIME_CHECK;
END;
/

-- ==== Test Case 1: Register New Student ==== 
BEGIN
    EQUIPMENT_PKG.NEW_STUDENT(
        p_last_name  => 'Test',
        p_first_name => 'Student',
        p_programme  => 'DIT',
        p_phone      => '0101234567'
    );
END;
/

SELECT *
FROM STUDENT
ORDER BY STUDENT_ID DESC;

-- === Test Case 2 – New Loan menggunakan STUDENT_ID ===

DECLARE
    v_expected_date DATE;
BEGIN
    v_expected_date := EQUIPMENT_PKG.NEW_LOAN(
        p_equipment_id => 201,
        p_student_id   => 101
    );

    DBMS_OUTPUT.PUT_LINE(
        'Expected Return Date: ' ||
        TO_CHAR(v_expected_date, 'DD/MM/YYYY')
    );
END;
/

SELECT *
FROM EQUIPMENT_UNIT
WHERE EQUIPMENT_ID = 201;

SELECT *
FROM LOAN
WHERE EQUIPMENT_ID = 201
ORDER BY LOAN_DATE DESC;

-- === Test Case 3 – NEW_LOAN menggunakan LAST_NAME ===

DECLARE
    v_expected_date DATE;
BEGIN
    v_expected_date := EQUIPMENT_PKG.NEW_LOAN(
        p_equipment_id => 203,
        p_last_name    => 'Kumar'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Expected Return Date: ' ||
        TO_CHAR(v_expected_date, 'DD/MM/YYYY')
    );
END;
/

SELECT *
FROM EQUIPMENT_UNIT
WHERE EQUIPMENT_ID = 203;

SELECT *
FROM LOAN
WHERE EQUIPMENT_ID = 203
ORDER BY LOAN_DATE DESC;

SELECT *
FROM LOAN
WHERE EQUIPMENT_ID = 203
ORDER BY LOAN_DATE;

SELECT *
FROM EQUIPMENT_UNIT
WHERE EQUIPMENT_ID = 203;

SELECT STUDENT_ID, FIRST_NAME, LAST_NAME
FROM STUDENT
WHERE STUDENT_ID IN (102, 105);

SELECT *
FROM LOAN
WHERE EQUIPMENT_ID = 205
ORDER BY LOAN_DATE DESC;


SET SERVEROUTPUT ON;

DECLARE
    v_expected_date DATE;
BEGIN
    v_expected_date := EQUIPMENT_PKG.NEW_LOAN(
        p_equipment_id => 205,
        p_last_name    => 'Kumar'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Expected Return Date: ' ||
        TO_CHAR(v_expected_date, 'DD/MM/YYYY')
    );
END;
/

-- === Test Case 4 – Duplicate Last Name ===

DECLARE
    v_expected_date DATE;
BEGIN
    v_expected_date := EQUIPMENT_PKG.NEW_LOAN(
        p_equipment_id => 204,
        p_last_name    => 'Tan'
    );
END;
/

-- === Test Case 5 – Reservation ===

DECLARE
    v_expected_date DATE;
BEGIN
    v_expected_date := EQUIPMENT_PKG.NEW_LOAN(
        p_equipment_id => 202,
        p_student_id   => 105
    );

    DBMS_OUTPUT.PUT_LINE(
        'Expected Return Date: ' ||
        NVL(TO_CHAR(v_expected_date, 'DD/MM/YYYY'), 'NULL')
    );
END;
/

SELECT *
FROM RESERVATION
WHERE EQUIPMENT_ID = 202
ORDER BY RES_DATE DESC;

-- === Test Case 6 – Equipment Tidak Available (DAMAGED) ===

DECLARE
    v_expected_date DATE;
BEGIN
    v_expected_date := EQUIPMENT_PKG.NEW_LOAN(
        p_equipment_id => 206,
        p_student_id   => 101
    );

    DBMS_OUTPUT.PUT_LINE(
        'Expected Return Date: ' ||
        NVL(TO_CHAR(v_expected_date, 'DD/MM/YYYY'), 'NULL')
    );
END;
/

-- === Test Case 7 – Return Equipment ===

BEGIN
    EQUIPMENT_PKG.RETURN_EQUIPMENT(
        p_equipment_id => 202,
        p_unit_id      => 1,
        p_new_status   => 'AVAILABLE'
    );
END;
/

SELECT *
FROM LOAN
WHERE EQUIPMENT_ID = 202
AND UNIT_ID = 1
ORDER BY LOAN_DATE DESC;

SELECT *
FROM EQUIPMENT_UNIT
WHERE EQUIPMENT_ID = 202;

-- === Test Case 8 – Invalid Return Status ===

BEGIN
    EQUIPMENT_PKG.RETURN_EQUIPMENT(
        p_equipment_id => 202,
        p_unit_id      => 1,
        p_new_status   => 'BROKEN'
    );
END;
/

-- === Test Case 9 – Return Unit Without Active Loan ===

BEGIN
    EQUIPMENT_PKG.RETURN_EQUIPMENT(
        p_equipment_id => 202,
        p_unit_id      => 1,
        p_new_status   => 'AVAILABLE'
    );
END;
/

-- === Test Case 10 – Student Does Not Exist ===

DECLARE
    v_expected_date DATE;
BEGIN
    v_expected_date := EQUIPMENT_PKG.NEW_LOAN(
        p_equipment_id => 201,
        p_student_id   => 999
    );
END;
/

-- === Test Case 11 – Equipment Does Not Exist ===

DECLARE
    v_expected_date DATE;
BEGIN
    v_expected_date := EQUIPMENT_PKG.NEW_LOAN(
        p_equipment_id => 999,
        p_student_id   => 101
    );
END;
/