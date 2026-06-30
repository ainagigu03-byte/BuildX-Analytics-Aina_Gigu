-- Finding all restaurants that accept online orders
-- This helps identify digitally active restaurants
SELECT restaurant_name, area, cuisine, rating, cost_for_two
FROM cleaned_dataset
WHERE online_order = 'Yes';


-- Analyzing which restaurant type performs best on average
-- Helps a business owner decide what type of restaurant to open
SELECT restaurant_type,
       COUNT(*) AS total_restaurants,
       ROUND(AVG(rating)::numeric, 2) AS avg_rating,
       ROUND(AVG(cost_for_two)::numeric, 2) AS avg_cost,
       ROUND(AVG(num_ratings)::numeric, 0) AS avg_reviews
FROM cleaned_dataset
GROUP BY restaurant_type
ORDER BY avg_rating DESC;


-- Finding the top 10 most reviewed restaurants
-- High num_ratings means high customer engagement
SELECT restaurant_name, area, cuisine, rating, num_ratings
FROM cleaned_dataset
ORDER BY num_ratings DESC
LIMIT 10;


-- Finding cuisines that have more than 50 restaurants
-- Helps identify the most popular cuisine types in the city
SELECT cuisine,
       COUNT(*) AS total_restaurants,
       ROUND(AVG(rating)::numeric, 2) AS avg_rating
FROM cleaned_dataset
GROUP BY cuisine
HAVING COUNT(*) > 50
ORDER BY total_restaurants DESC;


-- Finding budget-friendly restaurants (cost between 200 and 400)
-- that also have table booking available
-- Useful for planning affordable dining experiences
SELECT restaurant_name, area, cuisine, 
       rating, cost_for_two, table_booking
FROM cleaned_dataset
WHERE cost_for_two BETWEEN 200 AND 400
AND table_booking = 'Yes'
ORDER BY rating DESC
LIMIT 20;


-- Finding the best value restaurants for customers
-- Combines WHERE, AND, BETWEEN and ORDER BY together
-- value_score was created in Python: (rating x num_ratings) / cost_for_two
-- Higher value_score = highly rated, popular, and affordable restaurant
SELECT restaurant_name, area, cuisine, rating, cost_for_two, 
       num_ratings, value_score
FROM cleaned_dataset
WHERE online_order = 'Yes'
  AND rating >= 4.0
  AND cost_for_two BETWEEN 200 AND 700
  AND value_score > 1
ORDER BY value_score DESC
LIMIT 15;