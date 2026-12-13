create table PRODUCTS (
	PRODUCT_ID varchar2(10) primary key,
	PRODUCT_NAME varchar2(60) not null,
	COST_PRICE number(8,2) NOT NULL,
	SELLING_PRICE number(8,2)
);
/ 

drop table PRODUCTS;
/

select * from PRODUCTS;
/

create or replace procedure NEW_PRODUCT (
	p_product_id IN varchar2,
	p_product_name IN varchar2,
	p_cost_price  IN number
) 
IS 
	v_selling_price number;
begin
	v_selling_price := p_cost_price  * 3;

	insert into PRODUCTS
	values (
		p_product_id, 
		p_product_name, 
		p_cost_price , 
		v_selling_price
	);

	DBMS_OUTPUT.PUT_LINE('New Product Added');

end NEW_PRODUCT;
/

begin
	NEW_PRODUCT('PRD200', 'Bluetooth Speaker', 150.00 );
end;
/

select * from PRODUCTS;
/

CREATE OR REPLACE function fn_calc_late_fee ( 
  	p_days_late IN NUMBER, 
  	p_member_type IN VARCHAR2 
) 
return number IS 
  v_rate number; 
  v_fee number; 

BEGIN 
  	if p_member_type = 'STUDENT' THEN 
    	v_rate := 0.50; 
   elsif p_member_type = 'ADULT' THEN 
    	v_rate := 1.00; 
	else
    	v_rate := 2.00; 
  	end if; 
 
  	if p_days_late > 14 THEN 
    	v_fee := p_days_late * v_rate + 10; 
	else
    	v_fee := p_days_late * v_rate; 
  	end if;

  	return v_fee; 
END fn_calc_late_fee; 
/

DECLARE 
  	v_days1 NUMBER := 20; 
  	v_days2 NUMBER := 5; 
  	v_f1 NUMBER; 
  	v_f2 NUMBER; 
BEGIN 
  v_f1 := fn_calc_late_fee(v_days1, 'STUDENT'); 
  v_f2 := fn_calc_late_fee(v_days2, 'ADULT'); 
  DBMS_OUTPUT.PUT_LINE('Late Fee 1 = ' || v_f1); 
  DBMS_OUTPUT.PUT_LINE('Late Fee 2 = ' || v_f2); 
END; 
/ 