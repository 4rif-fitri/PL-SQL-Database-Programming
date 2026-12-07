drop table employeeLogs;

CREATE TABLE employeeLogs (
    id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    employeeId INT,
    logMassage VARCHAR2(255),
    logDate DATE
);
/

select * from Employee;
/

CREATE OR REPLACE TRIGGER trg_after_insert_employee
AFTER INSERT ON EMPLOYEE
FOR EACH ROW
BEGIN
    INSERT INTO employeeLogs (
        employeeId,
        logMassage,
        logDate
    )
    VALUES (
        :NEW.EMP_ID,
        'New Employee Added = ' || TO_CHAR(:NEW.EMP_ID),
        SYSDATE
    );
END;
/

INSERT INTO EMPLOYEE (EMP_ID,EMP_NAME,BASIC_SALARY,BONUS)
VALUES (1,'Ali',3000,0);

select * from employeeLogs