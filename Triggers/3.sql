create or replace trigger insert_trigger_employee
after insert on EMPLOYEE
begin
	DBMS_OUTPUT.PUT_LINE('New Data Added');
end;
/

insert into EMPLOYEE
values(100, 'lorem', 100, 100);
/

create or replace trigger delete_trigger_employee
after delete on EMPLOYEE
begin
	DBMS_OUTPUT.PUT_LINE('Data Deleted');
end;
/

delete EMPLOYEE 
where EMP_ID = 1;
/

create or replace trigger trigger_employee_change
after insert or update or delete on EMPLOYEE
begin
	DBMS_OUTPUT.PUT_LINE('Data Changed!');
end;
/

update EMPLOYEE
set BASIC_SALARY = 100
where EMP_ID = 2;
/

select * from EMPLOYEE;