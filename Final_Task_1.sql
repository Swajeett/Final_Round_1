CREATE DATABASE Final_Task_1;
USE Final_Task_1;

# 1. Retrieve all the data.
SELECT * FROM cleaned_data_2;

# 2. Find the count of total data.
SELECT COUNT(*) AS Total_data_count FROM cleaned_data_2;

# 3. Find the total number of unique companies.
SELECT COUNT(DISTINCT company) AS Total_company FROM cleaned_data_2;

# 4. List all the company names.
SELECT DISTINCT company FROM cleaned_data_2;

# 5. Find average fare of trips.
SELECT AVG(fare) AS Average_Fare FROM cleaned_data_2;

# 6. Find average trip toal of trips.
SELECT AVG(trip_total) AS average_total FROM cleaned_data_2;

# 7. Find total trip revenue generated.
SELECT SUM(trip_total) AS Total_Revenue FROM cleaned_data_2;

# 8. Find Top 10 most revenue generated companies.
SELECT company, SUM(trip_total) AS Total_Revenue
FROM cleaned_data_2 GROUP BY company ORDER BY Total_Revenue DESC LIMIT 10;
 
# 9. Find Top 10 Pickup Community Areas.
 SELECT pickup_community_area, COUNT(pickup_community_area) AS Total_count 
 FROM cleaned_data_2 GROUP BY pickup_community_area ORDER BY Total_count DESC LIMIT 10;
 
# 10. Count the total number of payment types.
 SELECT payment_type, COUNT(payment_type) AS total_payment_type 
 FROM cleaned_data_2 GROUP BY payment_type;
 
# 11. Find total of fare, tips, tolls, extras by company.
SELECT company, SUM(fare) AS Total_fare, SUM(tips) AS Total_tips, SUM(tolls) AS Total_tolls, 
SUM(extras) AS Total_extras, SUM(trip_total) AS Total
FROM cleaned_data_2 GROUP BY company; 

# 12. Find total miles and seconds by company.
SELECT company, SUM(trip_miles) AS Total_miles, SUM(trip_seconds) AS Total_seconds
FROM cleaned_data_2 GROUP BY company;

# 13. Find the trips that made payments through credit card.
SELECT * FROM cleaned_data_2 WHERE payment_type = 'Credit Card';

# 14. Find trips which has fare higher than average fare.
SELECT * FROM cleaned_data_2 
WHERE fare > (SELECT AVG(fare) FROM cleaned_data_2);

# 15. Find companies that accepts credit card payments
SELECT DISTINCT company FROM cleaned_data_2
WHERE company IN (
    SELECT DISTINCT company
    FROM cleaned_data_2
    WHERE payment_type = 'Credit Card'
);
