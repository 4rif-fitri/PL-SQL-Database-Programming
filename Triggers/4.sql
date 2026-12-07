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