declare
	v_num number := 1;
begin
	loop
		DBMS_OUTPUT.PUT_LINE(v_num || ' | ' || v_num * v_num);
		v_num := v_num + 1;
		exit WHEN v_num > 5;
	end loop;
end;
/

declare
	v_num number := 1;
begin
	while v_num <= 5 loop
		DBMS_OUTPUT.PUT_LINE(v_num || ' | ' || v_num * v_num);
		v_num := v_num + 1;
	end loop;
end;
/

declare
begin
	for v_num IN 1..5 loop

		if v_num <= 3 then 
			DBMS_OUTPUT.PUT_LINE(v_num || ' | ' || v_num * v_num);
		else 
			DBMS_OUTPUT.PUT_LINE(v_num);

		end if;

	end loop;
end;