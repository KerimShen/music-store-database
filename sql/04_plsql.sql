-- =============================================
-- MUSIC STORE - 04 PL/SQL (triggers, procedures)
-- Run after 01_create_tables.sql
-- =============================================


-- Trigger: checks stock before a sale item is inserted and reduces it.
-- If there is not enough stock, the sale item is rejected with an error.
CREATE OR REPLACE TRIGGER trg_sale_update_stock
BEFORE INSERT ON Sales_items
FOR EACH ROW
DECLARE
    v_stock INTEGER;
BEGIN
    SELECT available_quantity INTO v_stock
    FROM Available_Product
    WHERE ID_Available_Product = :NEW.ID_Available_Product;

    IF v_stock < :NEW.quantity_per_items THEN
        RAISE_APPLICATION_ERROR(-20001, 'Not enough stock! Available: ' || v_stock);
    END IF;

    UPDATE Available_Product
    SET available_quantity = available_quantity - :NEW.quantity_per_items
    WHERE ID_Available_Product = :NEW.ID_Available_Product;
END;
/


-- Procedure: records a sale (header + one item) in a single call.
-- If anything fails (e.g. not enough stock), the whole sale is rolled back.
CREATE OR REPLACE PROCEDURE add_sale (
    p_sale_id     IN INTEGER,
    p_client_id   IN INTEGER,
    p_employee_id IN INTEGER,
    p_product_id  IN INTEGER,
    p_quantity    IN INTEGER
) AS
BEGIN
    INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee)
    VALUES (p_sale_id, SYSDATE, p_client_id, p_employee_id);

    INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items)
    VALUES (p_sale_id, p_product_id, p_quantity);

    DBMS_OUTPUT.PUT_LINE('Sale ' || p_sale_id || ' added successfully.');
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Sale failed: ' || SQLERRM);
END;
/
