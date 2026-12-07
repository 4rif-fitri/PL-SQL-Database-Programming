declare
	v_number number := 1;
begin 
	loop 

		if v_number <= 3 then
			DBMS_OUTPUT.PUT_LINE('REGULAR');

		else 
			DBMS_OUTPUT.PUT_LINE('FREQUENT');

		end if;

		v_number := v_number + 1;
		exit when v_number > 5;

	end loop;
end;
/

declare
	v_number number := 1;
begin
	while v_number <= 5 loop

		if v_number <= 3 then
			DBMS_OUTPUT.PUT_LINE('REGULAR');

		else
			DBMS_OUTPUT.PUT_LINE('FREQUENT');

		end if;

		v_number := v_number + 1;
	end loop;
end;
/

declare 
	v_number number := 1;
begin
	for v_num IN 1..5 loop

	if v_num < 3 then
		DBMS_OUTPUT.PUT_LINE('REGULAR');
	
	else 
		DBMS_OUTPUT.PUT_LINE('FREQUENT');
	
	end if;

	end loop;
end;
/

select * from BANK_ACCOUNT;

insert into BANK_ACCOUNT
values(1,'LOREM', 1000);

declare
	v_acc_no BANK_ACCOUNT.ACC_NO%TYPE := 700101;
	v_amount number := 200;
	v_balance number;

	-- kekurngan_baki exception;
begin

	select BALANCE
	into v_balance
	from BANK_ACCOUNT
	where ACC_NO = v_acc_no; 

	DBMS_OUTPUT.PUT_LINE('FREQUENT');


end;