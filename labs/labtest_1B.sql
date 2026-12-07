declare
	v_number number := 1;
begin
	while v_number <= 10 loop
		
		if v_number <= 5 then
			DBMS_OUTPUT.PUT_LINE('BASIC');
		else
			DBMS_OUTPUT.PUT_LINE('ADVANCE');
		end if;
		
		v_number := v_number + 1;
	end LOOP;
end;
/

CREATE table PRODUCT (
	Prod_ID Number (5),
	Prod_Name Varchar2(50),
	Total_Sales Number (10,2),
	Months_Sold Number (3)
);
/

select * from PRODUCT;
/

delete PRODUCT where Prod_ID = 3001;
/

insert into PRODUCT 
values(3001, 'Labtop', 5000, 2);

declare
	v_prod_id number := 3001;
	TOTAL_SALES number;
	MONTHS_SOLD number;
	v_avg_sales number;
begin
	select Total_Sales, Months_Sold
	into TOTAL_SALES, MONTHS_SOLD
	from PRODUCT
	where Prod_ID = v_prod_id; 
	
	v_avg_sales := TOTAL_SALES / MONTHS_SOLD;

	DBMS_OUTPUT.PUT_LINE('Product ' || v_prod_id || ' has average monthly sales RM' || v_avg_sales);

	DBMS_OUTPUT.PUT_LINE(TOTAL_SALES);
	DBMS_OUTPUT.PUT_LINE(MONTHS_SOLD);
	DBMS_OUTPUT.PUT_LINE(v_avg_sales);

	exception 
		WHEN NO_DATA_FOUND then
			DBMS_OUTPUT.PUT_LINE('Product not found.');
		WHEN ZERO_DIVIDE then
			DBMS_OUTPUT.PUT_LINE('Months sold is zero. Cannot calculate average sales.');
		-- WHEN OTHERS then
		-- 	DBMS_OUTPUT.PUT_LINE('An unexpected error has occurred');
end;