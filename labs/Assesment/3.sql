select * from employees;
/

create or replace package init_pkg is 
g_max_sal employees.salary%TYPE;

	procedure get_emp_sal (p_emp_id in employees.employee_id%TYPE);

end init_pkg;
/

create or replace package body init_pkg is

	procedure get_emp_sal 
		(p_emp_id in employees.employee_id%TYPE) is
		v_salary employees.salary%TYPE;

		begin

		select salary 
		INTO v_salary
		from EMPLOYEES
		where employee_id = p_emp_id;

		if v_salary > (g_max_sal / 2 ) then	
			DBMS_OUTPUT.PUT_LINE('This employee eams MORE then half of' || g_max_sal);
		else
			DBMS_OUTPUT.PUT_LINE('This employee eams LESS then half of' || g_max_sal);
		end if;

	end get_emp_sal;

begin
	select max(salary) 
	INTO g_max_sal
	from employees;

end init_pkg;
/

select * FROM EMPLOYEES;
/

begin
	DBMS_OUTPUT.PUT_LINE('g_max_sal is' || init_pkg.get_emp_sal(100));
end;
/

CREATE OR REPLACE PACKAGE time_conversion_cons AS

    c_day_to_hr  CONSTANT NUMBER := 24;
    c_day_to_min CONSTANT NUMBER := 1440;
    c_day_to_sec CONSTANT NUMBER := 86400;

    c_hr_to_day  CONSTANT NUMBER := 1/24;
    c_hr_to_min  CONSTANT NUMBER := 60;
    c_hr_to_sec  CONSTANT NUMBER := 3600;

    c_min_to_day CONSTANT NUMBER := 1/1440;
    c_min_to_hr  CONSTANT NUMBER := 1/60;
    c_min_to_sec CONSTANT NUMBER := 60;

    c_sec_to_day CONSTANT NUMBER := 1/86400;
    c_sec_to_hr  CONSTANT NUMBER := 1/3600;
    c_sec_to_min CONSTANT NUMBER := 1/60;

END time_conversion_cons;
/

DECLARE
    v_days    NUMBER := 2.5;
    v_hours   NUMBER := 1.8;
    v_minutes NUMBER := 13;
    v_seconds NUMBER := 720;

BEGIN

    DBMS_OUTPUT.PUT_LINE(
        v_days || ' days is ' ||
        (v_days * time_conversion_cons.c_day_to_hr) || ' hours, ' ||
        (v_days * time_conversion_cons.c_day_to_min) || ' minutes or ' ||
        (v_days * time_conversion_cons.c_day_to_sec) || ' seconds.'
    );

    DBMS_OUTPUT.PUT_LINE(
        v_hours || ' hours is ' ||
        (v_hours * time_conversion_cons.c_hr_to_day) || ' days, ' ||
        (v_hours * time_conversion_cons.c_hr_to_min) || ' minutes or ' ||
        (v_hours * time_conversion_cons.c_hr_to_sec) || ' seconds.'
    );

    DBMS_OUTPUT.PUT_LINE(
        v_minutes || ' minutes is ' ||
        (v_minutes * time_conversion_cons.c_min_to_day) || ' days, ' ||
        (v_minutes * time_conversion_cons.c_min_to_hr) || ' hours or ' ||
        (v_minutes * time_conversion_cons.c_min_to_sec) || ' seconds.'
    );

    DBMS_OUTPUT.PUT_LINE(
        v_seconds || ' seconds is ' ||
        (v_seconds * time_conversion_cons.c_sec_to_day) || ' days, ' ||
        (v_seconds * time_conversion_cons.c_sec_to_hr) || ' hours or ' ||
        (v_seconds * time_conversion_cons.c_sec_to_min) || ' minutes.'
    );

END;
/