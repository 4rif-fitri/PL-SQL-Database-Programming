/*
SALES_PKG - FULL PL/SQL PRACTICE FILE

Run sections in order.
Skip CREATE TABLE if SALES already exists.
Skip sample INSERT statements if the rows already exist.
*/

-- 1. Create SALES table (run only if it does not exist)
CREATE TABLE SALES (
    SALE_ID NUMBER(5) PRIMARY KEY,
    CUSTOMER_NAME VARCHAR2(50),
    TOTAL_AMOUNT NUMBER(8,2),
    DISCOUNT NUMBER(8,2),
    NET_AMOUNT NUMBER(8,2)
);

-- 2. Insert sample data
INSERT INTO SALES (SALE_ID, CUSTOMER_NAME, TOTAL_AMOUNT, DISCOUNT, NET_AMOUNT)
VALUES (1001, 'Ali', 500.00, 0.00, 0.00);

INSERT INTO SALES (SALE_ID, CUSTOMER_NAME, TOTAL_AMOUNT, DISCOUNT, NET_AMOUNT)
VALUES (1002, 'Siti', 800.00, 0.00, 0.00);

COMMIT;

-- 3. Package Specification
CREATE OR REPLACE PACKAGE SALES_PKG
IS
    -- Global discount rate (default 10%)
    g_discount_rate NUMBER := 0.10;

    PROCEDURE SET_DISCOUNT_RATE (
        p_rate IN NUMBER
    );

    PROCEDURE CALC_NET_AMOUNT (
        p_sale_id IN SALES.SALE_ID%TYPE
    );
END SALES_PKG;
/

-- 4. Package Body
CREATE OR REPLACE PACKAGE BODY SALES_PKG
IS
    PROCEDURE SET_DISCOUNT_RATE (
        p_rate IN NUMBER
    )
    IS
    BEGIN
        IF p_rate >= 0 AND p_rate <= 0.5 THEN
            g_discount_rate := p_rate;
            DBMS_OUTPUT.PUT_LINE('Discount rate updated successfully.');
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                'Error: Discount rate must be between 0 and 0.5.'
            );
        END IF;
    END SET_DISCOUNT_RATE;


    PROCEDURE CALC_NET_AMOUNT (
        p_sale_id IN SALES.SALE_ID%TYPE
    )
    IS
        v_total_amount SALES.TOTAL_AMOUNT%TYPE;
        v_discount SALES.DISCOUNT%TYPE;
        v_net_amount SALES.NET_AMOUNT%TYPE;
    BEGIN
        -- Read TOTAL_AMOUNT
        SELECT TOTAL_AMOUNT
        INTO v_total_amount
        FROM SALES
        WHERE SALE_ID = p_sale_id;

        -- Calculate DISCOUNT and NET_AMOUNT
        v_discount := v_total_amount * g_discount_rate;
        v_net_amount := v_total_amount - v_discount;

        -- Update SALES record
        UPDATE SALES
        SET DISCOUNT = v_discount,
            NET_AMOUNT = v_net_amount
        WHERE SALE_ID = p_sale_id;

        DBMS_OUTPUT.PUT_LINE('Sale ID: ' || p_sale_id);
        DBMS_OUTPUT.PUT_LINE('Discount: ' || v_discount);
        DBMS_OUTPUT.PUT_LINE('Net Amount: ' || v_net_amount);

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('Error: Sale ID not found.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('Error: ' || SQLERRM);
    END CALC_NET_AMOUNT;

END SALES_PKG;
/

-- 5. Set discount rate to 20%
BEGIN
    SALES_PKG.SET_DISCOUNT_RATE(0.20);
END;
/

-- 6. Calculate discount and net amount for sale 1001
BEGIN
    SALES_PKG.CALC_NET_AMOUNT(1001);
END;
/

-- 7. Calculate discount and net amount for sale 1002
BEGIN
    SALES_PKG.CALC_NET_AMOUNT(1002);
END;
/

-- 8. Test invalid discount rate (0.60 is not allowed)
BEGIN
    SALES_PKG.SET_DISCOUNT_RATE(0.60);
END;
/

-- 9. Test a sale ID that does not exist
BEGIN
    SALES_PKG.CALC_NET_AMOUNT(9999);
END;
/

-- 10. Display all sales records
SELECT * FROM SALES ORDER BY SALE_ID;

-- 11. Check package status
SELECT OBJECT_NAME, OBJECT_TYPE, STATUS
FROM USER_OBJECTS
WHERE OBJECT_NAME = 'SALES_PKG'
ORDER BY OBJECT_TYPE;

-- 12. Check compilation errors if package is invalid
SELECT NAME, TYPE, LINE, POSITION, TEXT
FROM USER_ERRORS
WHERE NAME = 'SALES_PKG'
ORDER BY SEQUENCE;

COMMIT;
