create or replace package package_employee as

	tax_rate constant number := 0.5;
	company_name varchar(50) := 'Lorem Ipsum';

	procedure show_employee;
	procedure show_company;

	function get_bonus(salary number) return number;

end package_employee;
/

create or replace package body package_employee as

	procedure show_employee is
	begin
		DBMS_OUTPUT.PUT_LINE('Employee Details');
	end show_employee;

	procedure show_company is
	begin
		DBMS_OUTPUT.PUT_LINE(company_name);
	end;

	function get_bonus(salary number)
	return number is
	begin
		return salary * 0.2;
	end get_bonus;

end package_employee;
/

begin
	package_employee.show_employee;
end;
/

declare 
	v_bonus number;
begin
	v_bonus := package_employee.get_bonus(100);

	DBMS_OUTPUT.PUT_LINE('Bonus: ' || v_bonus);
end;
/

begin
	DBMS_OUTPUT.PUT_LINE(package_employee.tax_rate);
	DBMS_OUTPUT.PUT_LINE(package_employee.company_name);
end;