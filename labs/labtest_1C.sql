declare
begin
	for v_number IN 1..7 loop

		if v_number <= 5 then
			DBMS_OUTPUT.PUT_LINE('WEEKDAY');
		else
			DBMS_OUTPUT.PUT_LINE('WEEKEND');
		end if;

	end loop;
end;
/

create table BANK_ACCOUNT (
	ACC_NO NUMBER(6),
	ACC_NAME VARCHAR2(40),
	BALANCE NUMBER(10,2)
);

select * from BANK_ACCOUNT;

insert into BANK_ACCOUNT 
values(700101, 'Lorem', 67);

update BANK_ACCOUNT 
set BALANCE = 500
WHERE ACC_NO = 700101;
/

declare
	v_acc_no number := 700101;
	v_amount number := 200;
	v_balance number;

	ex_insufficient_funds EXCEPTION;
begin

	select BALANCE 
	into v_balance
	from BANK_ACCOUNT
	where ACC_NO = v_acc_no;

	IF v_balance < v_amount THEN
		RAISE ex_insufficient_funds;
	ELSE 
		v_balance := v_balance - v_amount;

		update BANK_ACCOUNT
		set BALANCE = v_balance
		WHERE ACC_NO = v_acc_no;

		DBMS_OUTPUT.PUT_LINE(
			'Withdrawal successful. New balance is RM ' || v_balance
		);
	END IF;

	exception 
		WHEN ex_insufficient_funds then
			DBMS_OUTPUT.PUT_LINE('Insufficient balance. Withdrawal not allowed.');
		WHEN NO_DATA_FOUND then
			DBMS_OUTPUT.PUT_LINE('Account not found');
		WHEN others then
			DBMS_OUTPUT.PUT_LINE('An unexpected error has occurred');

end;