create database if not exists zomato_resturant;
USE zomato_resturant;

show tables;

select * from zomato;

-- Which cities have restaurants with very low average ratings?
SELECT city, ROUND(AVG(rating), 1) AS avg_rating
FROM zomato
GROUP BY city
HAVING AVG(rating) < 2.5;

-- Which restaurant has the highest rating in each city with minimum cost? 
SELECT city, restaurantid, res_identify, rating, average_cost_for_two
FROM (
    SELECT city, restaurantid, res_identify, rating, average_cost_for_two,
           RANK() OVER (PARTITION BY city 
                        ORDER BY rating DESC, average_cost_for_two ASC) AS rnk
    FROM zomato
) t
WHERE rnk = 1;

-- Which restaurants have table booking but no online delivery and low ratings?
SELECT restaurantid, res_identify, rating
FROM zomato
WHERE has_table_booking = 'yes'
  AND has_online_delivery = 'no'
  AND rating < 2.5;

-- Which cities have at least three highly rated restaurants (rating ≥ 4.9)?
SELECT city, COUNT(*) AS restaurant_count
FROM zomato
WHERE rating >= 4.9
GROUP BY city
HAVING COUNT(*) >= 3;

-- What are the top 5 countries with the most Zomato restaurants?
SELECT c.country, COUNT(*) AS total_restaurants
FROM zomato z
JOIN countrytable c
ON z.countrycode = c.countrycode
GROUP BY c.country
ORDER BY total_restaurants DESC
LIMIT 5;

-- How many restaurants fall into each price category?
WITH cost_group AS (
    SELECT restaurantid,
           CASE
               WHEN average_cost_for_two <= 1000 THEN 'Average'
               WHEN average_cost_for_two <= 5000 THEN 'Medium High'
               WHEN average_cost_for_two <= 10000 THEN 'High'
               ELSE 'Expensive'
           END AS price_category
    FROM zomato
)
SELECT price_category, COUNT(*) AS total
FROM cost_group
GROUP BY price_category;


-- Which are the top 5 restaurants based on rating and votes?
SELECT restaurantid, res_identify, rating, votes
FROM zomato
ORDER BY rating DESC, votes DESC
LIMIT 5;

-- Best online delivery restaurant in Kolkata?
SELECT restaurantid, res_identify, rating
FROM zomato
WHERE city = 'Kolkata'
  AND has_online_delivery = 'yes'
ORDER BY rating DESC, average_cost_for_two ASC
LIMIT 1;

-- Best rated pizza restaurant in New Delhi?
SELECT restaurantid, res_identify, rating
FROM zomato
WHERE city = 'New Delhi'
  AND cuisines LIKE '%Pizza%'
ORDER BY rating DESC
LIMIT 1;


-- Total number of restaurants in each city?
SELECT city, COUNT(*) AS total_restaurants
FROM zomato
GROUP BY city;


-- Find restaurants that received zero votes
SELECT restaurantid, res_identify
FROM zomato
WHERE votes = 0;

-- List restaurants with rating higher than overall average rating
SELECT restaurantid, res_identify, rating
FROM zomato
WHERE rating > (
    SELECT AVG(rating)
    FROM zomato
);

-- Display city names in uppercase with restaurant count
SELECT UPPER(city) AS city_name, COUNT(*) AS total_restaurants
FROM zomato
GROUP BY city;

-- Show only distinct cuisines available on Zomato
SELECT DISTINCT cuisines
FROM zomato;

-- Find restaurants where online delivery information is missing
SELECT restaurantid, res_identify
FROM zomato
WHERE has_online_delivery IS NULL;



select count(*) from zomato;