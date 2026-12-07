select * from employee;
/

INSERT into employee values (1, 'lorem', 2000, 500);
INSERT into employee values (2, 'ipsum', 2000, 500);
INSERT into employee values (3, 'dolor', 2000, 500);
/

select * from log_table; 

drop table log_table;

create table log_table(
	user_id VARCHAR2(30),
	log_date date
);
/

create or replace trigger trigger_log
after update of BASIC_SALARY ON employee
begin 
	insert into log_table(user_id, log_date)
	values (USER, SYSDATE);
end;
/

INSERT into employee values (4, 'dolor', 2000, 500);

select * from employee;

select * from log_table; 

update employee 
set BASIC_SALARY = 2500
where EMP_ID = 1;
/

drop TABLE log_table;

CREATE TABLE log_table (
    user_id VARCHAR2(30),
    logon_date DATE
);
/

CREATE OR REPLACE TRIGGER logon_trigg
AFTER LOGON ON DATABASE
BEGIN
    INSERT INTO log_table (user_id, logon_date)
    VALUES (USER, SYSDATE);
END;
/

select * from log_table;

create or replace trigger insert_trigger
after insert on employee
for each row
begin
	DBMS_OUTPUT.PUT_LINE('Employee Added');
end;
/

create or replace trigger slary_triggerrr
after update of BASIC_SALARY ON employee
for each row
begin

	DBMS_OUTPUT.PUT_LINE('Old salary: ' || :Old.BASIC_SALARY);
	DBMS_OUTPUT.PUT_LINE('New salary: ' || :New.BASIC_SALARY);

end;
/

select * from employee;
/

update employee
set BASIC_SALARY = 3000
where EMP_ID = 1;
/

SELECT line, position, text
FROM user_errors
WHERE name = 'TRIGGER_LOG'
AND type = 'TRIGGER'
ORDER BY sequence;

SELECT trigger_name, status, triggering_event, table_name
FROM user_triggers
WHERE table_name = 'EMPLOYEE';

ALTER TRIGGER TRIGGER_LOG COMPILE;

UPDATE EMPLOYEE
SET BASIC_SALARY = 3000
WHERE EMP_ID = 1;