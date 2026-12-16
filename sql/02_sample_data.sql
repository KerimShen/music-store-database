-- =============================================
-- MUSIC STORE - 02 SAMPLE DATA (DML)
-- Order: parents first, then children.
-- Run after 01_create_tables.sql (or after 00_reset_data.sql).
-- =============================================

-- City
INSERT INTO City (ID_City, city_name) VALUES (1, 'Varna');
INSERT INTO City (ID_City, city_name) VALUES (2, 'Sofia');
INSERT INTO City (ID_City, city_name) VALUES (3, 'Kircaali');

-- Street
INSERT INTO Street (ID_Street, street_name, City_ID_City) VALUES (1, 'Andrea saharov', 1);
INSERT INTO Street (ID_Street, street_name, City_ID_City) VALUES (2, 'Studentska', 1);
INSERT INTO Street (ID_Street, street_name, City_ID_City) VALUES (3, 'Vitosha', 2);
INSERT INTO Street (ID_Street, street_name, City_ID_City) VALUES (4, 'Bulgaria', 3);

-- Type
INSERT INTO m_type (ID_Type, type_name) VALUES (1, 'CD');
INSERT INTO m_type (ID_Type, type_name) VALUES (2, 'DVD');
INSERT INTO m_type (ID_Type, type_name) VALUES (3, 'Vinyl');
INSERT INTO m_type (ID_Type, type_name) VALUES (4, 'Cassette');

-- Genre
INSERT INTO m_genre (ID_Genre, genre_name) VALUES (1, 'Rock');
INSERT INTO m_genre (ID_Genre, genre_name) VALUES (2, 'Pop');
INSERT INTO m_genre (ID_Genre, genre_name) VALUES (3, 'Rap');
INSERT INTO m_genre (ID_Genre, genre_name) VALUES (4, 'Jazz');
INSERT INTO m_genre (ID_Genre, genre_name) VALUES (5, 'Soul');

-- Artist
INSERT INTO m_artist (ID_Artist, artist_name) VALUES (1, 'Eminem');
INSERT INTO m_artist (ID_Artist, artist_name) VALUES (2, 'Michael Jackson');
INSERT INTO m_artist (ID_Artist, artist_name) VALUES (3, 'Taylor Swift');
INSERT INTO m_artist (ID_Artist, artist_name) VALUES (4, 'Drake');
INSERT INTO m_artist (ID_Artist, artist_name) VALUES (5, 'Queen');
INSERT INTO m_artist (ID_Artist, artist_name) VALUES (6, 'Metallica');
INSERT INTO m_artist (ID_Artist, artist_name) VALUES (7, 'Tony Williams');
INSERT INTO m_artist (ID_Artist, artist_name) VALUES (8, 'James Brown');

-- Music Company
INSERT INTO m_musiccompany (ID_Company, company_name) VALUES (1, 'Sony Music');
INSERT INTO m_musiccompany (ID_Company, company_name) VALUES (2, 'Universal Music');
INSERT INTO m_musiccompany (ID_Company, company_name) VALUES (3, 'Warner Music');
INSERT INTO m_musiccompany (ID_Company, company_name) VALUES (4, 'BMG');

-- Position
INSERT INTO Position (ID_Position, position_name) VALUES (1, 'Manager');
INSERT INTO Position (ID_Position, position_name) VALUES (2, 'Cashier');
INSERT INTO Position (ID_Position, position_name) VALUES (3, 'Sales Assistant');

-- Client
INSERT INTO client (ID_Client, client_name, client_phone, client_street_number, client_block, client_floor, client_entrance, client_apartment, Street_ID_Street) VALUES (1, 'Ivan Petrov', '0888123456', '15', '102', '3', 'A', '12', 1);
INSERT INTO client (ID_Client, client_name, client_phone, client_street_number, client_block, client_floor, client_entrance, client_apartment, Street_ID_Street) VALUES (2, 'Maria Ivanova', '0899234567', '1', '5', '2', 'B', '7', 2);
INSERT INTO client (ID_Client, client_name, client_phone, client_street_number, client_block, client_floor, client_entrance, client_apartment, Street_ID_Street) VALUES (3, 'Georgi Dimitrov', '0877345678', '22', '14', '5', 'A', '25', 3);
INSERT INTO client (ID_Client, client_name, client_phone, client_street_number, client_block, client_floor, client_entrance, client_apartment, Street_ID_Street) VALUES (4, 'Ahmet Yilmaz', '0886456789', '8', '3', '1', 'C', '4', 4);

-- Employee
INSERT INTO Employee (ID_Employee, employee_name, employee_phone, Position_ID_Position) VALUES (1, 'Nikolay Georgiev', '0888111222', 1);
INSERT INTO Employee (ID_Employee, employee_name, employee_phone, Position_ID_Position) VALUES (2, 'Elena Stoyanova', '0899333444', 2);
INSERT INTO Employee (ID_Employee, employee_name, employee_phone, Position_ID_Position) VALUES (3, 'Petar Kolev', '0877555666', 3);

-- Product
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (1, 2000, 'The Marshall Mathers LP', 1, 1, 3, 2);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (2, 1982, 'Thriller', 3, 2, 2, 1);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (3, 2014, '1989', 1, 3, 2, 2);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (4, 2018, 'Scorpion', 1, 4, 3, 2);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (5, 2025, 'The Life of a Showgirl', 3, 3, 2, 2);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (6, 1987, 'Bad', 2, 2, 2, 1);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (7, 2001, 'Invincible', 4, 2, 2, 1);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (8, 1999, 'Ultimate Tony Williams', 4, 7, 4, 2);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (9, 2000, 'Stan', 1, 1, 3, 2);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (10, 2008, 'Fearless', 2, 3, 2, 2);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (11, 1978, 'Bicycle Race', 3, 5, 1, 2);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (12, 1988, 'One', 3, 6, 1, 3);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (13, 1956, 'Please Please Please', 4, 8, 5, 2);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (14, 2001, 'Butterflies', 1, 2, 2, 1);
INSERT INTO m_product (ID_Product, product_year, product_title, m_type_ID_Type, m_artist_ID_Artist, m_genre_ID_Genre, m_musiccompany_ID_Company) VALUES (15, 1966, 'It''s A Man''s Man''s Man''s World', 3, 8, 5, 2);

-- Available Product (stock)
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (1, 19.99, 1, 15);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (2, 34.90, 2, 8);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (3, 17.50, 3, 20);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (4, 18.90, 4, 12);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (5, 39.90, 5, 10);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (6, 24.90, 6, 5);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (7, 99.99, 7, 2);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (8, 109.99, 8, 13);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (9, 99.99, 9, 2);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (10, 12.00, 10, 55);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (11, 28.30, 11, 28);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (12, 65.15, 12, 18);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (13, 121.90, 13, 5);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (14, 74.90, 14, 21);
INSERT INTO Available_Product (ID_Available_Product, unit_price, m_product_ID_Product, available_quantity) VALUES (15, 1500.00, 15, 1);

-- Sales
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (1, DATE '2026-09-05', 1, 2);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (2, DATE '2026-09-18', 2, 2);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (3, DATE '2026-10-02', 3, 3);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (4, DATE '2026-10-10', 1, 3);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (5, DATE '2026-10-21', 4, 2);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (6, DATE '2026-11-04', 2, 1);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (7, DATE '2026-10-30', 2, 2);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (8, DATE '2026-09-01', 4, 3);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (9, DATE '2026-08-12', 3, 2);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (10, DATE '2026-10-19', 1, 1);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (11, DATE '2026-10-30', 1, 2);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (12, DATE '2026-10-30', 2, 1);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (13, DATE '2026-11-03', 2, 2);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (14, DATE '2026-09-25', 3, 1);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (15, DATE '2026-09-28', 3, 2);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (16, DATE '2026-09-30', 3, 3);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (17, DATE '2026-07-12', 4, 1);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (18, DATE '2026-10-15', 2, 1);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (19, DATE '2026-10-30', 1, 3);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (20, DATE '2026-10-14', 2, 3);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (21, DATE '2026-09-18', 3, 3);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (22, DATE '2026-10-30', 4, 1);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (23, DATE '2026-10-31', 4, 2);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (24, DATE '2026-10-27', 4, 3);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (25, DATE '2026-09-30', 4, 3);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (26, DATE '2026-11-15', 2, 1);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (27, DATE '2026-05-11', 2, 3);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (28, DATE '2026-10-30', 2, 1);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (29, DATE '2026-08-18', 3, 2);
INSERT INTO sales (ID_Sales, sales_date, client_ID_Client, employee_ID_Employee) VALUES (30, DATE '2026-11-02', 1, 1);

-- Sales Items
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (1, 1, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (1, 2, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (1, 3, 2);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (2, 2, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (2, 5, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (3, 2, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (3, 4, 2);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (4, 2, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (4, 5, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (4, 6, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (4, 11, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (5, 1, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (5, 3, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (5, 4, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (5, 6, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (6, 5, 2);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (7, 8, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (8, 4, 2);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (8, 11, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (9, 10, 2);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (10, 13, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (11, 1, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (12, 3, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (12, 4, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (13, 6, 2);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (13, 7, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (14, 7, 2);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (14, 15, 2);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (15, 5, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (16, 5, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (16, 14, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (17, 3, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (17, 4, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (17, 5, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (17, 9, 2);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (18, 6, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (18, 12, 2);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (19, 2, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (19, 4, 2);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (19, 7, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (20, 7, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (20, 10, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (21, 12, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (22, 12, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (23, 11, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (24, 5, 2);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (25, 14, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (26, 9, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (27, 11, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (28, 1, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (29, 3, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (29, 7, 1);
INSERT INTO Sales_items (sales_ID_Sales, ID_Available_Product, quantity_per_items) VALUES (30, 15, 2);

COMMIT;
