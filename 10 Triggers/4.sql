select * from EMPLOYEE;
/

create or replace trigger trigger_secure_employee
before insert or update or delete on EMPLOYEE
begin

	if DELETING then	
		RAISE_APPLICATION_ERROR(-20501, 'Cannot DELETE');

	elsif INSERTING then	
		RAISE_APPLICATION_ERROR(-20502, 'Cannot INSERT');

	elsif UPDATING then
		RAISE_APPLICATION_ERROR(-20502, 'Cannot UPDATE');

	end if;

end;
/

update EMPLOYEE 
set BASIC_SALARY = 50
where EMP_ID = 1;
/

insert into EMPLOYEE
values (1, 'lorem', 10, 10);
/

delete EMPLOYEE 
where EMP_ID = 3;
/

select * from log_table;
/

create or replace trigger log_employee
after update of BASIC_SALARY on EMPLOYEE
for each row
begin

	insert into log_table
	values (user, SYSDATE);

end;
/

drop table AUDIT_EMP
/

CREATE TABLE AUDIT_EMP (
    ID NUMBER,
    USER_NAME VARCHAR2(30),
    TIME_STAMP DATE,
    OLD_SALARY NUMBER,
    NEW_SALARY NUMBER
);
/

select * from AUDIT_EMP;
/

create or replace trigger audit_employee_value
after delete or insert or update on EMPLOYEE
for each row
begin

	insert into AUDIT_EMP
	values(
		:OLD.EMP_ID,
		USER, 
		SYSDATE, 
		:OLD.BASIC_SALARY,
		:NEW.BASIC_SALARY
	);

end;
/

update EMPLOYEE
set BASIC_SALARY = 5000
where EMP_ID = 4;
/

select * from EMPLOYEE;
/

ALTER TRIGGER trigger_secure_employee DISABLE;
/

create or replace trigger restrict_salary
before insert or update of BASIC_SALARY on EMPLOYEE
for each row
begin

	if :NEW.BASIC_SALARY > 15000 then
		 RAISE_APPLICATION_ERROR(
            -20202, 'Employee cannot earn more than RM15000'
        );

	end if;

end;
/

UPDATE EMPLOYEE
set BASIC_SALARY = 50000
where EMP_ID = 4;
/

select * from EMPLOYEE;
/

create or replace trigger count_updated_employee
for update of BASIC_SALARY on Employee
compound trigger

	v_count NUMBER := 0;

	after each row is
	begin
		v_count := v_count + 1;
	END AFTER EACH ROW;

	after STATEMENT  is
	begin	
        DBMS_OUTPUT.PUT_LINE(
            'Total employee updated: ' || v_count
        );
	end after STATEMENT;
end count_updated_employee;
/

update EMPLOYEE
set BASIC_SALARY = BASIC_SALARY + 100;
/

select * from EMPLOYEE;
/

CREATE OR REPLACE TRIGGER prevent_drop_trigg
BEFORE DROP ON SCHEMA
BEGIN
    RAISE_APPLICATION_ERROR(
        -20203,
        'Attempted drop - failed'
    );
END;
/

drop table employee;
/

ALTER TRIGGER prevent_drop_trigg DISABLE;
/

CREATE TABLE log_trig_table (
    user_id VARCHAR2(30),
    log_date DATE,
    action VARCHAR2(30)
);
/

CREATE OR REPLACE TRIGGER logon_trig
AFTER LOGON ON SCHEMA
BEGIN
    INSERT INTO log_trig_table
    VALUES (
        USER,
        SYSDATE,
        'Logging on'
    );
END;
/

SELECT * FROM log_trig_table;
/

CREATE OR REPLACE PROCEDURE showmsg AS
BEGIN
    DBMS_OUTPUT.PUT_LINE('Showing message');
END;
/

CREATE OR REPLACE TRIGGER showmsg_trig
BEFORE INSERT ON EMPLOYEE
BEGIN
    showmsg;
END;
/

INSERT INTO EMPLOYEE 
VALUES (100, 'Ali', 3000, 200);
/

CREATE OR REPLACE TRIGGER check_salary
BEFORE UPDATE OF BASIC_SALARY ON EMPLOYEE
FOR EACH ROW
DECLARE
    v_min NUMBER;
BEGIN
    SELECT MIN(BASIC_SALARY)
    INTO v_min
    FROM EMPLOYEE;

    IF :NEW.BASIC_SALARY < v_min THEN
        RAISE_APPLICATION_ERROR(
            -20505,
            'Salary out of range'
        );
    END IF;
END;
/

UPDATE EMPLOYEE
SET BASIC_SALARY = 5000
WHERE EMP_ID = 100;
/

select * from EMPLOYEE;