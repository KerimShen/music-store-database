-- =============================================
-- MUSIC STORE - 03 QUERIES AND REPORTS
-- Only SELECTs: safe to run any number of times.
-- =============================================

-- All Products with Details (sorted by Artist and Year)
SELECT p.product_title, p.product_year, a.artist_name, g.genre_name, t.type_name, c.company_name
FROM m_product p
JOIN m_artist a       ON p.m_artist_ID_Artist = a.ID_Artist
JOIN m_genre g        ON p.m_genre_ID_Genre = g.ID_Genre
JOIN m_type t         ON p.m_type_ID_Type = t.ID_Type
JOIN m_musiccompany c ON p.m_musiccompany_ID_Company = c.ID_Company
ORDER BY a.artist_name, p.product_year;


-- Search: Products by Artist - Michael Jackson (sorted by Year)
SELECT p.product_title, p.product_year, a.artist_name, g.genre_name, t.type_name, c.company_name
FROM m_product p
JOIN m_artist a       ON p.m_artist_ID_Artist = a.ID_Artist
JOIN m_genre g        ON p.m_genre_ID_Genre = g.ID_Genre
JOIN m_type t         ON p.m_type_ID_Type = t.ID_Type
JOIN m_musiccompany c ON p.m_musiccompany_ID_Company = c.ID_Company
WHERE a.artist_name = 'Michael Jackson'
ORDER BY p.product_year;


-- Search: Universal Music Products Released After 2000 (sorted by Year)
SELECT p.product_title, p.product_year, a.artist_name, g.genre_name, t.type_name, c.company_name
FROM m_product p
JOIN m_artist a       ON p.m_artist_ID_Artist = a.ID_Artist
JOIN m_genre g        ON p.m_genre_ID_Genre = g.ID_Genre
JOIN m_type t         ON p.m_type_ID_Type = t.ID_Type
JOIN m_musiccompany c ON p.m_musiccompany_ID_Company = c.ID_Company
WHERE c.company_name = 'Universal Music' AND p.product_year > 2000
ORDER BY p.product_year;


-- Report 1: Last 5 Sales of Products Released in the Past Year (sorted by Employee)
SELECT * FROM (
    SELECT e.employee_name, s.sales_date, p.product_title, p.product_year, si.quantity_per_items
    FROM sales s
    JOIN Employee e           ON s.employee_ID_Employee = e.ID_Employee
    JOIN Sales_items si       ON si.sales_ID_Sales = s.ID_Sales
    JOIN Available_Product ap ON si.ID_Available_Product = ap.ID_Available_Product
    JOIN m_product p          ON ap.m_product_ID_Product = p.ID_Product
    WHERE p.product_year >= EXTRACT(YEAR FROM SYSDATE) - 1
    ORDER BY s.sales_date DESC
)
WHERE ROWNUM <= 5
ORDER BY employee_name;


-- Report 2: Items Purchased by Client (sorted by Type and Date)
SELECT cl.client_name, t.type_name, s.sales_date, p.product_title, si.quantity_per_items
FROM sales s
JOIN client cl            ON s.client_ID_Client = cl.ID_Client
JOIN Sales_items si       ON si.sales_ID_Sales = s.ID_Sales
JOIN Available_Product ap ON si.ID_Available_Product = ap.ID_Available_Product
JOIN m_product p          ON ap.m_product_ID_Product = p.ID_Product
JOIN m_type t             ON p.m_type_ID_Type = t.ID_Type
WHERE cl.client_name = 'Ivan Petrov'
ORDER BY t.type_name, s.sales_date;


-- Report 3: Items Sold During a Period (sorted by Client and Date)
SELECT cl.client_name, s.sales_date, p.product_title, si.quantity_per_items
FROM sales s
JOIN client cl            ON s.client_ID_Client = cl.ID_Client
JOIN Sales_items si       ON si.sales_ID_Sales = s.ID_Sales
JOIN Available_Product ap ON si.ID_Available_Product = ap.ID_Available_Product
JOIN m_product p          ON ap.m_product_ID_Product = p.ID_Product
WHERE s.sales_date BETWEEN DATE '2026-10-01' AND DATE '2026-10-31'
ORDER BY cl.client_name, s.sales_date;


-- Report 4: Total Sales by Genre and Company
SELECT g.genre_name, c.company_name,
       SUM(si.quantity_per_items) AS total_items,
       SUM(si.quantity_per_items * ap.unit_price) AS total_revenue
FROM Sales_items si
JOIN Available_Product ap ON si.ID_Available_Product = ap.ID_Available_Product
JOIN m_product p          ON ap.m_product_ID_Product = p.ID_Product
JOIN m_genre g            ON p.m_genre_ID_Genre = g.ID_Genre
JOIN m_musiccompany c     ON p.m_musiccompany_ID_Company = c.ID_Company
GROUP BY g.genre_name, c.company_name
ORDER BY g.genre_name, c.company_name;


-- Report 5: Top 5 Artists by Number of Items Sold
SELECT * FROM (
    SELECT a.artist_name, SUM(si.quantity_per_items) AS items_sold
    FROM Sales_items si
    JOIN Available_Product ap ON si.ID_Available_Product = ap.ID_Available_Product
    JOIN m_product p          ON ap.m_product_ID_Product = p.ID_Product
    JOIN m_artist a           ON p.m_artist_ID_Artist = a.ID_Artist
    GROUP BY a.artist_name
    ORDER BY items_sold DESC
)
WHERE ROWNUM <= 5;
