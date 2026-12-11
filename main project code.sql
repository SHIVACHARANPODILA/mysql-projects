create database hyd_rest_analytics;
use hyd_rest_analytics;

CREATE TABLE restaurant (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(255),
    links TEXT,
    cost VARCHAR(50),
    restaurant_collections TEXT,
    cuisines TEXT,
    timings TEXT
);

CREATE TABLE reviews (
	review_id int primary key auto_increment,
    restaurant_name varchar(50),
    reviewer varchar(50),
    review_text text,
    rating varchar(20),
    metadata varchar(20),
    review_time varchar(50),
    picture int
    );
 
 CREATE TABLE swiggy_restaurants (
    swiggy_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(255),
    cuisine_type TEXT,
    delivery_details VARCHAR(255)
);

show tables;

DESC restaurant;

SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Restaurant names and Metadata.csv'
INTO TABLE restaurant
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(name, links, cost, restaurant_collections, cuisines, timings);

DELETE FROM restaurant;
DESC restaurant;
SELECT COUNT(*) FROM restaurant;

DESC reviews;
ALTER TABLE reviews
MODIFY metadata VARCHAR(100);

SELECT COUNT(*) AS restaurant_count FROM restaurant;

SELECT COUNT(*) AS reviews_count FROM reviews;

SELECT COUNT(*) AS swiggy_count FROM swiggy_restaurants;
desc swiggy_restaurants;
select count(*) from swiggy_restaurants;
 SELECT COUNT(*) FROM restaurant;   
 SELECT * FROM restaurant LIMIT 5;
SELECT * FROM swiggy_restaurants LIMIT 5;

DELETE FROM reviews;
ALTER TABLE reviews
MODIFY reviewer VARCHAR(500);

ALTER TABLE reviews
MODIFY metadata VARCHAR(500);

ALTER TABLE reviews
MODIFY review_time VARCHAR(200);

SHOW VARIABLES LIKE 'secure_file_priv';

LOAD DATA INFILE
'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/Restaurant reviews clean.csv'
INTO TABLE reviews
CHARACTER SET latin1
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS
(
 restaurant_name,
 reviewer,
 review_text,
 rating,
 metadata,
 review_time,
 picture
);
 
 SELECT COUNT(*) FROM reviews;
 
SELECT * 
FROM restaurant
LIMIT 5; 

SELECT *
FROM swiggy_restaurants
LIMIT 5;

SELECT *
FROM reviews
LIMIT 5;

CREATE TABLE zomato_restaurants (
    restaurant_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(255),
    dining_rating DECIMAL(3,1),
    delivery_rating DECIMAL(3,1),
    dining_votes INT,
    delivery_votes INT,
    cuisine VARCHAR(255),
    place_name VARCHAR(255),
    city VARCHAR(100)
);

CREATE TABLE menu_items (
    item_id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(255),
    item_name VARCHAR(255),
    best_seller VARCHAR(100),
    votes INT,
    price DECIMAL(10,2)
);

CREATE TABLE locations (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    place_name VARCHAR(255),
    city VARCHAR(100)
);

INSERT INTO locations(place_name, city)
SELECT DISTINCT place_name, city
FROM zomato_restaurants;
select count(*) from menu_items;

-- question 1
-- Q1. Which restaurants have the highest average customer ratings in Hyderabad?

-- type 1
SELECT restaurant_name,
       ROUND(AVG(CAST(rating AS DECIMAL(3,1))),2) AS avg_rating
FROM reviews
GROUP BY restaurant_name
ORDER BY avg_rating DESC
LIMIT 10;


-- type 2 
SELECT restaurant_name,
       COUNT(*) AS total_reviews,
       ROUND(AVG(CAST(rating AS DECIMAL(3,1))),2) AS avg_rating
FROM reviews
GROUP BY restaurant_name
HAVING COUNT(*) >= 50
ORDER BY avg_rating DESC;

-- type 3
SELECT restaurant_name,
       avg_rating
FROM (
      SELECT restaurant_name,
             ROUND(AVG(CAST(rating AS DECIMAL(3,1))),2) AS avg_rating
      FROM reviews
      GROUP BY restaurant_name
) AS rating_summary
ORDER BY avg_rating DESC
LIMIT 10;

-- type 4
WITH rating_summary AS
(
    SELECT restaurant_name,
           ROUND(AVG(CAST(rating AS DECIMAL(3,1))),2) AS avg_rating
    FROM reviews
    GROUP BY restaurant_name
)
SELECT *
FROM rating_summary
ORDER BY avg_rating DESC
LIMIT 10;

-- question 2 : Which Hyderabad localities have the highest concentration of restaurants?

-- type 1
SELECT place_name,
       COUNT(DISTINCT restaurant_name) AS total_restaurants
FROM zomato_restaurants
GROUP BY place_name
ORDER BY total_restaurants DESC
LIMIT 10;

-- type 2
SELECT place_name,
       COUNT(DISTINCT restaurant_name) AS total_restaurants,
       ROUND(AVG(dining_rating),2) AS avg_dining_rating
FROM zomato_restaurants
GROUP BY place_name
ORDER BY total_restaurants DESC;

-- type 3 
SELECT *
FROM
(
    SELECT place_name,
           COUNT(DISTINCT restaurant_name) AS total_restaurants
    FROM zomato_restaurants
    GROUP BY place_name
) AS locality_summary
ORDER BY total_restaurants DESC
LIMIT 10;

-- type 4
WITH locality_summary AS
(
    SELECT place_name,
           COUNT(DISTINCT restaurant_name) AS total_restaurants
    FROM zomato_restaurants
    GROUP BY place_name
)
SELECT *
FROM locality_summary
ORDER BY total_restaurants DESC
LIMIT 10;

-- q3 : Which cuisines dominate Hyderabad's restaurant market? 

-- type 1 
SELECT cuisine,
       COUNT(*) AS restaurant_count
FROM zomato_restaurants
GROUP BY cuisine
ORDER BY restaurant_count DESC
LIMIT 10;

-- type 2
SELECT cuisine,
       COUNT(*) AS restaurant_count,
       ROUND(AVG(dining_rating),2) AS avg_rating
FROM zomato_restaurants
GROUP BY cuisine
ORDER BY restaurant_count DESC;

-- type 3
SELECT *
FROM
(
    SELECT cuisine,
           COUNT(*) AS restaurant_count
    FROM zomato_restaurants
    GROUP BY cuisine
) AS cuisine_summary
ORDER BY restaurant_count DESC
LIMIT 10;

-- type 4
WITH cuisine_summary AS
(
    SELECT cuisine,
           COUNT(*) AS restaurant_count
    FROM zomato_restaurants
    GROUP BY cuisine
)
SELECT *
FROM cuisine_summary
ORDER BY restaurant_count DESC
LIMIT 10;

-- Q4 Which restaurants have the strongest customer engagement?

-- type 1
SELECT restaurant_name,
       SUM(votes) AS total_votes
FROM menu_items
GROUP BY restaurant_name
ORDER BY total_votes DESC
LIMIT 10;

-- type 2
SELECT restaurant_name,
       SUM(votes) AS total_votes,
       ROUND(AVG(price),2) AS avg_price
FROM menu_items
GROUP BY restaurant_name
ORDER BY total_votes DESC;

-- type 3
SELECT *
FROM
(
    SELECT restaurant_name,
           SUM(votes) AS total_votes
    FROM menu_items
    GROUP BY restaurant_name
) AS engagement_summary
ORDER BY total_votes DESC
LIMIT 10;

-- type 4
WITH engagement_summary AS
(
    SELECT restaurant_name,
           SUM(votes) AS total_votes
    FROM menu_items
    GROUP BY restaurant_name
)
SELECT *
FROM engagement_summary
ORDER BY total_votes DESC
LIMIT 10;

-- Q5 : Which restaurants have the best balance between quality and popularity?

-- type 1 
SELECT restaurant_name,
       ROUND(AVG(dining_rating),2) AS avg_rating,
       SUM(dining_votes) AS total_votes
FROM zomato_restaurants
GROUP BY restaurant_name
ORDER BY avg_rating DESC, total_votes DESC
LIMIT 10;

-- type 2
SELECT restaurant_name,
       ROUND(AVG(dining_rating),2) AS avg_rating,
       SUM(dining_votes) AS total_votes,
       ROUND(AVG(delivery_rating),2) AS avg_delivery_rating
FROM zomato_restaurants
GROUP BY restaurant_name
ORDER BY avg_rating DESC, total_votes DESC;

-- type 3
SELECT *
FROM
(
    SELECT restaurant_name,
           ROUND(AVG(dining_rating),2) AS avg_rating,
           SUM(dining_votes) AS total_votes
    FROM zomato_restaurants
    GROUP BY restaurant_name
) AS restaurant_quality
ORDER BY avg_rating DESC, total_votes DESC
LIMIT 10;


-- type 4
WITH restaurant_quality AS
(
    SELECT restaurant_name,
           ROUND(AVG(dining_rating),2) AS avg_rating,
           SUM(dining_votes) AS total_votes
    FROM zomato_restaurants
    GROUP BY restaurant_name
)
SELECT *
FROM restaurant_quality
ORDER BY avg_rating DESC, total_votes DESC
LIMIT 10;

-- Q6: Which restaurants offer the best value for money in Hyderabad?

-- type 1 
SELECT restaurant_name,
       ROUND(AVG(price),2) AS avg_price
FROM menu_items
GROUP BY restaurant_name
ORDER BY avg_price ASC
LIMIT 10;

-- type 2
SELECT restaurant_name,
       ROUND(AVG(price),2) AS avg_price,
       SUM(votes) AS total_votes
FROM menu_items
GROUP BY restaurant_name
ORDER BY total_votes DESC;

-- type 3
SELECT *
FROM
(
    SELECT restaurant_name,
           ROUND(AVG(price),2) AS avg_price,
           SUM(votes) AS total_votes
    FROM menu_items
    GROUP BY restaurant_name
) AS value_summary
ORDER BY total_votes DESC, avg_price ASC
LIMIT 10;

-- type 4
WITH value_summary AS
(
    SELECT restaurant_name,
           ROUND(AVG(price),2) AS avg_price,
           SUM(votes) AS total_votes
    FROM menu_items
    GROUP BY restaurant_name
)
SELECT *
FROM value_summary
ORDER BY total_votes DESC, avg_price ASC
LIMIT 10;

-- Q7 - What are the most popular dishes in Hyderabad?

-- type 1
SELECT item_name,
       SUM(votes) AS total_votes
FROM menu_items
GROUP BY item_name
ORDER BY total_votes DESC
LIMIT 10;

-- type 2
SELECT item_name,
       SUM(votes) AS total_votes,
       ROUND(AVG(price),2) AS avg_price
FROM menu_items
GROUP BY item_name
ORDER BY total_votes DESC;

-- type 3
SELECT *
FROM
(
    SELECT item_name,
           SUM(votes) AS total_votes
    FROM menu_items
    GROUP BY item_name
) AS dish_popularity
ORDER BY total_votes DESC
LIMIT 10;

-- type 4
WITH dish_popularity AS
(
    SELECT item_name,
           SUM(votes) AS total_votes
    FROM menu_items
    GROUP BY item_name
)
SELECT *
FROM dish_popularity
ORDER BY total_votes DESC
LIMIT 10;

-- Q8 Which Hyderabad localities have the highest average restaurant quality?

-- type 1 
SELECT place_name,
       ROUND(AVG(dining_rating),2) AS avg_rating
FROM zomato_restaurants
GROUP BY place_name
ORDER BY avg_rating DESC
LIMIT 10;

-- type 2
SELECT place_name,
       ROUND(AVG(dining_rating),2) AS avg_rating,
       COUNT(DISTINCT restaurant_name) AS total_restaurants
FROM zomato_restaurants
GROUP BY place_name
ORDER BY avg_rating DESC;

-- type 3
SELECT *
FROM
(
    SELECT place_name,
           ROUND(AVG(dining_rating),2) AS avg_rating
    FROM zomato_restaurants
    GROUP BY place_name
) AS locality_quality
ORDER BY avg_rating DESC
LIMIT 10;

-- type 4
WITH locality_quality AS
(
    SELECT place_name,
           ROUND(AVG(dining_rating),2) AS avg_rating
    FROM zomato_restaurants
    GROUP BY place_name
)
SELECT *
FROM locality_quality
ORDER BY avg_rating DESC
LIMIT 10;

-- Q9. How does delivery performance compare with dining performance?

-- type 1
SELECT restaurant_name,
       ROUND(AVG(dining_rating),2) AS dining_rating,
       ROUND(AVG(delivery_rating),2) AS delivery_rating
FROM zomato_restaurants
GROUP BY restaurant_name
ORDER BY delivery_rating DESC
LIMIT 10;

-- type 2
SELECT restaurant_name,
       ROUND(AVG(dining_rating),2) AS dining_rating,
       ROUND(AVG(delivery_rating),2) AS delivery_rating,
       SUM(delivery_votes) AS total_delivery_votes
FROM zomato_restaurants
GROUP BY restaurant_name
ORDER BY delivery_rating DESC;

-- type 3
SELECT *
FROM
(
    SELECT restaurant_name,
           ROUND(AVG(dining_rating),2) AS dining_rating,
           ROUND(AVG(delivery_rating),2) AS delivery_rating
    FROM zomato_restaurants
    GROUP BY restaurant_name
) AS performance_summary
ORDER BY delivery_rating DESC
LIMIT 10;

-- type 4
WITH performance_summary AS
(
    SELECT restaurant_name,
           ROUND(AVG(dining_rating),2) AS dining_rating,
           ROUND(AVG(delivery_rating),2) AS delivery_rating
    FROM zomato_restaurants
    GROUP BY restaurant_name
)
SELECT *
FROM performance_summary
ORDER BY delivery_rating DESC
LIMIT 10;

-- Q10. Which restaurants are the overall top performers in Hyderabad?

-- type 1
SELECT restaurant_name,
       ROUND(AVG(dining_rating),2) AS dining_rating,
       ROUND(AVG(delivery_rating),2) AS delivery_rating,
       SUM(dining_votes) AS total_votes
FROM zomato_restaurants
GROUP BY restaurant_name
ORDER BY dining_rating DESC,
         delivery_rating DESC,
         total_votes DESC
LIMIT 10;

-- type 2
SELECT restaurant_name,
       ROUND(AVG(dining_rating),2) AS dining_rating,
       ROUND(AVG(delivery_rating),2) AS delivery_rating,
       SUM(dining_votes) AS total_votes,
       COUNT(*) AS menu_entries
FROM zomato_restaurants
GROUP BY restaurant_name
ORDER BY dining_rating DESC,
         delivery_rating DESC,
         total_votes DESC;
         
-- type 3
SELECT *
FROM
(
    SELECT restaurant_name,
           ROUND(AVG(dining_rating),2) AS dining_rating,
           ROUND(AVG(delivery_rating),2) AS delivery_rating,
           SUM(dining_votes) AS total_votes
    FROM zomato_restaurants
    GROUP BY restaurant_name
) AS overall_performance
ORDER BY dining_rating DESC,
         delivery_rating DESC,
         total_votes DESC
LIMIT 10;

-- type 4
WITH overall_performance AS
(
    SELECT restaurant_name,
           ROUND(AVG(dining_rating),2) AS dining_rating,
           ROUND(AVG(delivery_rating),2) AS delivery_rating,
           SUM(dining_votes) AS total_votes
    FROM zomato_restaurants
    GROUP BY restaurant_name
)
SELECT *
FROM overall_performance
ORDER BY dining_rating DESC,
         delivery_rating DESC,
         total_votes DESC
LIMIT 10;

DESC restaurant;

DESC reviews;

DESC swiggy_restaurants;

DESC zomato_restaurants;

DESC menu_items;

DESC locations;