create or replace package package_employee as
	company_name VARCHAR2(50) := 'Lorem Ipsum';

	procedure show_employee;
	procedure show_company;

end package_employee;
/

create or replace package body package_employee as
	department_name VARCHAR2(50) := 'IT Department';

	procedure show_salary is
	begin
		DBMS_OUTPUT.PUT_LINE('Employee Salary: RM5000');
	end;

	procedure show_company is
	begin
		DBMS_OUTPUT.PUT_LINE(company_name);
		DBMS_OUTPUT.PUT_LINE(department_name);

	end;

	procedure show_employee is
	begin
		DBMS_OUTPUT.PUT_LINE('Employee Details');

		show_salary;
	end;

end package_employee;
/

begin
	package_employee.show_employee();
end;
/

BEGIN
    package_employee.show_company;
END;
/

BEGIN
    DBMS_OUTPUT.PUT_LINE(package_employee.department_name);
END;
/

create or replace package package_salary as	
	max_salary_raise constant number := 0.5;

	procedure update_salary(
		employee_id number,
		new_salary number
	);

end package_salary;
/

create or replace package body package_salary as

	function validate_raise(
		old_salary number,
		new_salary number
	) return boolean is
	begin
		if new_salary > (old_salary * (1 + max_salary_raise )) then
			return FALSE;
		else
			return TRUE;
		end if;
	end validate_raise;

	procedure update_salary(
		employee_id number,
		new_salary number
	) is
		old_salary number;
	begin
		select basic_salary
		into old_salary
		from EMPLOYEE
		where EMP_ID = employee_id;

		if validate_raise(old_salary, new_salary) then	
			update EMPLOYEE
			set BASIC_SALARY = new_salary
			where EMP_ID = employee_id;

			DBMS_OUTPUT.PUT_LINE('Salary updated successfully');

		else
			RAISE_APPLICATION_ERROR(-20210, 'Salary increase exceeds 20%');
		end if;

	end update_salary;

end package_salary;
/

select * from EMPLOYEE;
/

begin
	package_salary.UPDATE_SALARY(55, 1);
end;
/

SELECT *
FROM EMPLOYEE
WHERE EMP_ID = 55;

SELECT COUNT(*)
FROM EMPLOYEE
WHERE EMP_ID = 55;
/

DROP PACKAGE package_employee;

DROP PACKAGE BODY package_employee;

SELECT text
FROM USER_SOURCE
WHERE name = 'PACKAGE_EMPLOYEE'
AND type = 'PACKAGE'
ORDER BY line;

SELECT text
FROM USER_SOURCE
WHERE name = 'PACKAGE_EMPLOYEE'
AND type = 'PACKAGE BODY'
ORDER BY line;

SELECT line, position, text
FROM USER_ERRORS
WHERE name = 'PACKAGE_EMPLOYEE'
AND type = 'PACKAGE BODY'
ORDER BY sequence;