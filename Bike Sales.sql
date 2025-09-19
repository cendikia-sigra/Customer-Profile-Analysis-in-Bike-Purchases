SELECT * FROM bikesales;

SELECT purchased_bike, income FROM bikesales;

UPDATE bikesales
SET income = REPLACE(REPLACE(REPLACE(income, '$', ''), '.', ''), ',00', '');

-- 1. Average Income of Purchased Bike
SELECT gender, purchased_bike, COUNT(purchased_bike) as count_purchased, round(avg(income),0) as avg_income
FROM bikesales
GROUP BY purchased_bike, gender;

-- 2. Customer Commute
SELECT commute_distance, purchased_bike, count(purchased_bike) AS count_purchased
FROM bikesales
GROUP BY commute_distance, purchased_bike;

-- 3. Age Bracket
SELECT age_bracket,  purchased_bike, count(purchased_bike) AS count_purchased, count(age_bracket) AS count_age_bracket
FROM bikesales
GROUP BY age_bracket, purchased_bike;


-- 4. Occupation
SELECT occupation, count(occupation) AS count_occupation,  purchased_bike, count(purchased_bike) AS count_purchased
FROM bikesales
GROUP BY occupation, purchased_bike;