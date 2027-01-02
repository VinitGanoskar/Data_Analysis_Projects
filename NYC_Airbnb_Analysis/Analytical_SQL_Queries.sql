create database AirbnbNYC

use AirbnbNYC

select count(*) from[listings]

select*from listings

SELECT * FROM listings WHERE 1=0;

ALTER TABLE listings
DROP COLUMN Column22, Column23, Column24, Column25, Column26, Column27, Column28, Column29, Column30, Column31, Column32, Column33, Column34;

select*from listings

SELECT * FROM listings WHERE 1=0;


---Business question: "Show me all listings in Manhattan priced above $200."


select* from listings
where neighbourhood_group='Manhattan' and price>200
order by price desc

--Business question: "What room types exist in this data?"

select Distinct(room_type) as room_type from listings



---Business question: "Which borough has the most listings?

select*from listings

select neighbourhood_group,count(*) as total_listings from listings
group by neighbourhood_group
order by [total_listings] desc


---Business question: "What's the average, lowest, and highest price per room type?"

select room_type,AVG(price) as Average_Price,MIN(price) as Minimum_Price,Max(price) as Highest_Price
From listings
group by room_type

--Which neighbourhoods have more than 500 listings?"

select neighbourhood,count(*) as Total_listings 
From listings 
group by neighbourhood
having count(*)>500
order by Total_listings desc


---How many listings fall into Budget, Mid-range, and Premium?

SELECT 
    CASE 
        WHEN price < 100 THEN 'Budget'
        WHEN price BETWEEN 100 AND 250 THEN 'Mid-range'
        ELSE 'Premium'
    END AS price_category,
    COUNT(*) AS total_listings
FROM listings
WHERE price > 0
GROUP BY 
    CASE 
        WHEN price < 100 THEN 'Budget'
        WHEN price BETWEEN 100 AND 250 THEN 'Mid-range'
        ELSE 'Premium'
    END;

---Business question: How many listings have never been reviewed?

select count(*) As Never_reviewed
From listings
Where last_review is Null

CREATE TABLE borough_region (
    neighbourhood_group NVARCHAR(50),
    region NVARCHAR(50)
);

INSERT INTO borough_region VALUES
('Manhattan', 'Core NYC'),
('Brooklyn', 'Core NYC'),
('Queens', 'Outer NYC'),
('Bronx', 'Outer NYC'),
('Staten Island', 'Outer NYC');

select*from borough_region

select b.region,count(*) as total_listings,AVG(l.price) as Average_Price
From Listings l
inner join
borough_region b 
on l.neighbourhood_group=b.neighbourhood_group
where l.price>0
group by b.region


--- How many listings are priced above the overall average price?


select count(*) as above_Average
From Listings 
Where Price>(
select AVG(Price) as Avg_price From Listings 
)


--- “Which 5 neighbourhoods have the most listings?”
WITH TOP5_neighbourhood
as (
select count(*) as total_listings, neighbourhood
From listings
group by neighbourhood)
select TOP 5 neighbourhood,total_listings From TOP5_neighbourhood
order by total_listings desc

--- In each borough, which host owns the most listings? Is the market spread 
--   across many small hosts, or are a few big companies controlling it?



with hostCounts as (
select count(*) as Tot_listing,neighbourhood_group,host_id,host_name
from listings
group by neighbourhood_group,host_id,host_name),
Ranked as (
select *,ROW_NUMBER() over ( partition by neighbourhood_group
order by tot_listing desc 
)
as host_rank from hostCounts
)
SELECT neighbourhood_group, host_name,Tot_listing
FROM ranked
WHERE host_rank = 1;

--For each borough, how many listings does it have, what is the average price,
--and on average how many days a year is a listing open?


SELECT neighbourhood_group,
       COUNT(*) AS total_listings,
       AVG(CASE WHEN price > 0 THEN price * 1.0 END) AS avg_price,
       AVG(availability_365 * 1.0) AS avg_availability
FROM listings
GROUP BY neighbourhood_group;

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'listings'


CREATE VIEW vw_borough_summary AS
SELECT neighbourhood_group,
       COUNT(*) AS total_listings,
       AVG(CASE WHEN price > 0 THEN price * 1.0 END) AS avg_price,
       AVG(CAST(availability_365 AS FLOAT)) AS avg_availability
FROM listings
GROUP BY neighbourhood_group;


select*from vw_borough_summary

--- question: For each room type, how many listings are there and what is the average price?
CREATE VIEW vw_room_type_summary AS
SELECT room_type,count(*) as Total_Listings,
AVG(CASE WHEN PRICE>0 THEN PRICE*1.0 END) as Avg_Price
FROM listings
GROUP BY room_type

select*from vw_room_type_summary





--FINAL BUSINESS QUESTIONs
--Q1. Which borough has the most listings?

Select Neighbourhood_group ,count(*) as Total_Listing
From Listings
Group By neighbourhood_group
Order By Total_Listing Desc

--Q2. Which room type has the highest average price?
Select Room_Type,AVG(Price*1.0) as Avg_Price
From listings
Where Price>0
Group by Room_type 
Order By Avg_Price DESC


--Q3. Which borough has the highest average price per night?
Select Neighbourhood_group, AVG(Price*1.0) as Avg_Price
From listings
where Price>0
Group by neighbourhood_group
Order by Avg_Price Desc

--Q4.For each borough, which month had the most last reviews?


--Q4a.Count reviews Per Borough
SELECT neighbourhood_group,
       YEAR(last_review) AS rev_year,
       MONTH(last_review) AS rev_month,
       COUNT(*) AS review_count
FROM listings
WHERE last_review IS NOT NULL
GROUP BY neighbourhood_group, YEAR(last_review), MONTH(last_review)
ORDER BY review_count DESC;


--Q4b.Rank the months inside each borough
WITH monthly AS (
    SELECT neighbourhood_group,
           YEAR(last_review) AS rev_year,
           MONTH(last_review) AS rev_month,
           COUNT(*) AS review_count
    FROM listings
    WHERE last_review IS NOT NULL
    GROUP BY neighbourhood_group, YEAR(last_review), MONTH(last_review)
),
ranked AS (
    SELECT *,
           ROW_NUMBER() OVER (
               PARTITION BY neighbourhood_group
               ORDER BY review_count DESC
           ) AS month_rank
    FROM monthly
)
SELECT neighbourhood_group, rev_year, rev_month, review_count
FROM ranked
WHERE month_rank = 1
ORDER BY review_count DESC;



Select*from listings