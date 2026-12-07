declare
	v_number number := 1; 
begin
	loop

		if v_number <= 3 then 
			DBMS_OUTPUT.PUT_LINE('COLD');
		elsif v_number <= 7 then 
			DBMS_OUTPUT.PUT_LINE('WARM');
		else 
			DBMS_OUTPUT.PUT_LINE('HOT');
		end if;
		
		v_number := v_number + 1;

		exit when v_number > 10; 
	end loop;
end;
/
COMMIT;
/
ROLLBACK;
/
DROP TABLE EMPLOYEE;

select * from EMPLOYEE;

DROP TABLE EMPLOYEE PURGE;