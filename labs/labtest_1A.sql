declare
	v_number number := 1;
begin
	loop
		if v_number = 1 OR v_number = 2 OR v_number = 3 then
			DBMS_OUTPUT.PUT_LINE('REGULAR');
		
		elsif v_number = 4 OR v_number = 5 then
			DBMS_OUTPUT.PUT_LINE('FREQUENT');
		
		end if;

		exit WHEN v_number = 5;
		
		v_number := v_number + 1;
	end loop; 
end;
/

insert into ORDER_INFO
values('5001', 'Ali', '', 5500);

declare
	v_prod_id number(6) := 500;
	v_customer_name varchar(20);
	v_total_amount number(8,2);

begin
	select CUST_NAME, TOTAL_AMOUNT
	into v_customer_name, v_total_amount
	from ORDER_INFO
	where ORDER_ID = v_prod_id;

	if v_total_amount > 500 then
		DBMS_OUTPUT.PUT_LINE(
			'Order ' || v_prod_id || ' by ' || v_customer_name || ' is a HIGH VALUE order.'
		);

	else
		DBMS_OUTPUT.PUT_LINE(
			'Order ' || v_prod_id || ' by ' || v_customer_name || ' is a NORMAL order.'
		);

	end if;

	exception
		WHEN NO_DATA_FOUND THEN
			DBMS_OUTPUT.PUT_LINE('Order not found.');
		WHEN TOO_MANY_ROWS THEN
			DBMS_OUTPUT.PUT_LINE('More than one order found with ID.');
		WHEN OTHERS THEN
			DBMS_OUTPUT.PUT_LINE('An unexpected error has occurred.');
end;


