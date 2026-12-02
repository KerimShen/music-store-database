-- =============================================
-- MUSIC STORE - 05 PL/SQL TESTS
-- Everything is rolled back at the end, data stays unchanged.
-- =============================================

SET SERVEROUTPUT ON;

-- Test 1: sell 5 of a product that has only 1 in stock -> must fail
EXEC add_sale(32, 2, 2, 15, 5);
SELECT * FROM sales WHERE ID_Sales = 32;        -- expected: no rows

-- Test 2: sell 2 of a product with enough stock -> must succeed
SELECT available_quantity FROM Available_Product WHERE ID_Available_Product = 10;
EXEC add_sale(31, 1, 1, 10, 2);
SELECT * FROM Sales_items WHERE sales_ID_Sales = 31;
SELECT available_quantity FROM Available_Product WHERE ID_Available_Product = 10;  -- reduced by 2

ROLLBACK;

-- Test 3: cursor report for client 1 (Ivan Petrov)
EXEC client_sales_report(1);
