-- =============================================
-- MUSIC STORE - 04 PL/SQL (trigger, procedures, cursor)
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


-- Procedure with a cursor: prints every item a client bought (sorted by date)
-- and the total amount the client spent.
CREATE OR REPLACE PROCEDURE client_sales_report (p_client_id IN INTEGER) AS
    CURSOR c_sales IS
        SELECT s.sales_date, p.product_title, si.quantity_per_items, ap.unit_price
        FROM sales s
        JOIN Sales_items si       ON si.sales_ID_Sales = s.ID_Sales
        JOIN Available_Product ap ON si.ID_Available_Product = ap.ID_Available_Product
        JOIN m_product p          ON ap.m_product_ID_Product = p.ID_Product
        WHERE s.client_ID_Client = p_client_id
        ORDER BY s.sales_date;

    v_row   c_sales%ROWTYPE;
    v_total NUMBER(10,2) := 0;
BEGIN
    OPEN c_sales;
    LOOP
        FETCH c_sales INTO v_row;
        EXIT WHEN c_sales%NOTFOUND;

        DBMS_OUTPUT.PUT_LINE(TO_CHAR(v_row.sales_date, 'DD.MM.YYYY') || ' | ' ||
                             v_row.product_title || ' | ' ||
                             v_row.quantity_per_items || ' x ' || v_row.unit_price);

        v_total := v_total + v_row.quantity_per_items * v_row.unit_price;
    END LOOP;
    CLOSE c_sales;

    DBMS_OUTPUT.PUT_LINE('Total spent: ' || v_total);
END;
/
