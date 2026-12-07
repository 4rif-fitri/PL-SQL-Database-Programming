create or replace package employee_package AS 

	procedure show_list_employee;

end employee_package;
/

CREATE OR REPLACE PACKAGE BODY employee_package AS

    PROCEDURE show_list_employee IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE('Employee Details');
    END show_list_employee;

END employee_package;
/

BEGIN
    employee_package.show_list_employee;
END;