create table MEMBERSHIP_PLANS (
	PLAN_ID varchar2(10) primary key,
	PLAN_NAME varchar2(50) not null,
	MONTHLY_FEE number(8,2) not null,
	ANNUAL_FEE number(8,2) 
)
/
insert into MEMBERSHIP_PLANS values('BASIC', 'Basic Plan', 50.00, 150.00);
insert into MEMBERSHIP_PLANS values('STD', 'Standard Plan ', 80.00, 240.00);
insert into MEMBERSHIP_PLANS values('STU', 'Student Plan', 30.00, 90.00);
/

select * from MEMBERSHIP_PLANS;
/

create or replace procedure NEW_PLAN (
	p_plan_id IN varchar2,
	p_plan_name IN varchar2,
	p_monthly_fee IN number
) 
IS
	v_selling_price number(8,2);
begin
	v_selling_price := p_monthly_fee * 3;

	insert into MEMBERSHIP_PLANS 
	values (p_plan_id, p_plan_name, p_monthly_fee, v_selling_price);
   
	DBMS_OUTPUT.PUT_LINE('New Membership Plan Added');
end NEW_PLAN;
/

begin
	NEW_PLAN('PREM', 'Premium Plan', 120.00);
end;
/

select * from MEMBERSHIP_PLANS;
/

delete from MEMBERSHIP_PLANS
where PLAN_ID = 'PREM';
/


create or replace function fn_calc_late_fee(
	p_days_late IN NUMBER,
	p_member_type IN varchar2
) 
RETURN NUMBER IS
	v_rate number;
	v_fee number;
begin 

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

end fn_calc_late_fee;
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

