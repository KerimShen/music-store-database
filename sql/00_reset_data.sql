-- =============================================
-- MUSIC STORE - 00 RESET DATA
-- Deletes ALL rows from every table (tables stay).
-- Order: children first, then parents (because of FKs).
-- Then run 02_sample_data.sql to refill.
-- =============================================

DELETE FROM Sales_items;
DELETE FROM sales;
DELETE FROM Available_Product;
DELETE FROM m_product;
DELETE FROM client;
DELETE FROM Employee;
DELETE FROM Street;
DELETE FROM City;
DELETE FROM m_type;
DELETE FROM m_genre;
DELETE FROM m_artist;
DELETE FROM m_musiccompany;
DELETE FROM Position;

COMMIT;
