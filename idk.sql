declare
	v_num number := 1;
begin
	for v_count IN 1..5 loop

		if v_count = 1 then
			DBMS_OUTPUT.PUT_LINE('qwe');
		
		elsif v_count > 3 then
			DBMS_OUTPUT.PUT_LINE('asd');
	
		end if;
	end loop; 

end;