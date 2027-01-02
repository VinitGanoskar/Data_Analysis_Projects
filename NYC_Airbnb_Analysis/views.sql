/* ==========================================================
   NYC Airbnb Listings Analytics - SQL Views (used by Power BI)
   Price averages exclude price = 0 listings; counts include them.
   ========================================================== */

CREATE OR ALTER VIEW vw_borough_summary AS
SELECT neighbourhood_group,
       COUNT(*) AS total_listings,
       AVG(CASE WHEN price > 0 THEN price * 1.0 END) AS avg_price,
       AVG(availability_365 * 1.0) AS avg_availability
FROM Listings
GROUP BY neighbourhood_group;
GO

CREATE OR ALTER VIEW vw_room_type_summary AS
SELECT room_type,
       COUNT(*) AS total_listings,
       AVG(CASE WHEN price > 0 THEN price * 1.0 END) AS avg_price
FROM Listings
GROUP BY room_type;
GO
