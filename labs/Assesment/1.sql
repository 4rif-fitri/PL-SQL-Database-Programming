select * from countries
/

create or replace procedure COUNT_COUNTRIES_ELEVATION(
	p_region_id in number,
	p_elevation in number
)
is
	v_total number;
begin
	
	select count(*)
	into v_total
	from countries
	where REGION_ID = p_region_id AND HIGHEST_ELEVATION > p_elevation;

	DBMS_OUTPUT.PUT_LINE('Number of countries: ' || v_total);

end COUNT_COUNTRIES_ELEVATION;
/

begin
	COUNT_COUNTRIES_ELEVATION(5,2000);
end;
/

SELECT ARGUMENT_NAME, DATA_TYPE, IN_OUT
FROM USER_ARGUMENTS
WHERE OBJECT_NAME = 'COUNT_COUNTRIES_ELEVATION'
ORDER BY POSITION;
/


create or replace procedure COUNT_COUNTRIES_ELEVATION(
	p_region_id in number,
	p_elevation in number,
	p_letter in char
)
is
	v_total number;
begin
	
	select count(*)
	into v_total
	from countries
	where 
		REGION_ID = p_region_id AND 
		HIGHEST_ELEVATION > p_elevation AND
		SUBSTR(COUNTRY_NAME, 1, 1) = p_letter;

	DBMS_OUTPUT.PUT_LINE('Number of countries: ' || v_total);

end COUNT_COUNTRIES_ELEVATION;
/

BEGIN
    COUNT_COUNTRIES_ELEVATION(5, 2000, 'M');
END;
/

SELECT ARGUMENT_NAME, DATA_TYPE, IN_OUT, POSITION
FROM USER_ARGUMENTS
WHERE OBJECT_NAME = 'COUNT_COUNTRIES_ELEVATION'
ORDER BY POSITION;
/

DECLARE
    v_region_id NUMBER := 5;
    v_elevation NUMBER := 2000;
    v_area CHAR := 'B';
BEGIN
    COUNT_COUNTRIES_ELEVATION(v_region_id, v_elevation, v_area);
END;
/

DECLARE
    v_region_id NUMBER := 5;
    v_elevation NUMBER := 2000;
    v_area CHAR := 'B';
BEGIN
    COUNT_COUNTRIES_ELEVATION(v_region_id, v_area, v_elevation);
END;
/


-- ORA-06502: PL/SQL: value or conversion error: character to number conversion error

-- The execution produces a PLS-00306 error because the actual parameters are passed in a different order. 
-- Oracle matches parameters by their position when positional notation is used. 
-- The second parameter expects NUMBER, but receives CHAR, while the third parameter expects CHAR, but receives NUMBER.

-- ---------

CREATE USER STUDENT_A IDENTIFIED BY 123;
CREATE USER STUDENT_B IDENTIFIED BY 123;

GRANT CREATE SESSION, CREATE TABLE, CREATE PROCEDURE TO STUDENT_A;
GRANT CREATE SESSION, CREATE TABLE, CREATE PROCEDURE TO STUDENT_B;

GRANT UNLIMITED TABLESPACE TO STUDENT_A;
GRANT UNLIMITED TABLESPACE TO STUDENT_B;