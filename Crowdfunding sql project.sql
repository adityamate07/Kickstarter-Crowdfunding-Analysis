-- Total no.of project based on outcome
USE demo;

SELECT state, COUNT(*) AS total_projects
FROM `crowdfunding final projects(autorecovered)`
GROUP BY state
ORDER BY total_projects DESC;


-- Total no.of projects based on locations

SELECT country, COUNT(*) AS total_projects
FROM `crowdfunding final projects(autorecovered)`
GROUP BY country
ORDER BY total_projects DESC;


--- Total no.of projects based on category

SELECT c.name AS category_name,
COUNT(p.Category_id) AS total_projects
FROM crowdfunding_category c
JOIN main_table p
ON p.category_id = c.id
GROUP BY c.name
ORDER BY total_projects DESC;

-- Total number of projects by Amount Raised

SELECT 
      name AS project_name,state,
      (goal * static_usd_rate) AS amount_raised
FROM main_table
WHERE state = "successful"
order by amount_raised DESC;


-- Total Number of Successful Projects By Backers --
SELECT 
    name AS project_name,
    state,
    backers_count
FROM 
    main_table
 WHERE 
state = 'successful'
ORDER BY 
    backers_count DESC;
    

-- Percentage of successful projects by category

SELECT 
    c.name AS category_name,
    CONCAT(
        ROUND(
            (COUNT(CASE WHEN m.state = 'successful' THEN 1 END) * 100.0) 
            / COUNT(*),
        2),
    '%') AS success_percentage
FROM main_table m
JOIN crowdfunding_category c
    ON m.category_id = c.id
GROUP BY c.name
ORDER BY success_percentage DESC;
 
    -- Percentage of Successful Projects Overall --
SELECT 
    CONCAT(
        ROUND(COUNT(CASE WHEN state = 'successful' THEN 1 END) * 100.0 / COUNT(*), 2),
        '%'
    ) AS successful_percentage
FROM 
    main_table;
   
 -- successful projects based on amount raised , no of backers , avgrage no pf days --  

SELECT 
    CONCAT(ROUND(SUM(goal * static_usd_rate)/1000000, 2), ' M') AS amountraised,
    COUNT(backers_count) AS noofbackers,
    ROUND(AVG(deadline - created_at)/86400, 0) AS averagedays
FROM main_table
WHERE state = 'successful';

-- Total Number of Projects Created By Year, Quarter & Month --

 SELECT 
YEAR(from_unixtime(created_at)) AS year,
QUARTER(from_unixtime(created_at)) AS quarter,
MONTHNAME(from_unixtime(created_at)) AS month,
COUNT(id) AS Totalnumprojects
FROM main_table
GROUP BY 
YEAR(from_unixtime(created_at)),
QUARTER(from_unixtime(created_at)),
MONTHNAME(from_unixtime(created_at))
ORDER BY 
YEAR(from_unixtime(created_at)),
QUARTER(from_unixtime(created_at)),
MONTHNAME(from_unixtime(created_at));  

-- Percentage of successful project by year and month    

SELECT 
    c.Year,
    c.MonthName,
    CONCAT(
        ROUND(
            (SUM(CASE 
                WHEN p.state = 'successful' THEN 1 
                ELSE 0 
            END) * 100) / COUNT(Category_id), 
        2), 
    '%') AS success_percentage
FROM `main_table` p
JOIN `crowdfunding final project` c
    ON DATE(p.Category_id) = DATE(c.id)
GROUP BY c.Year, c.MonthName
ORDER BY c.Year;

--- Percentage of successful projects by goal range

SELECT distinct
CONCAT(
    ROUND(SUM(LOWER(state) ='successful')*100/ COUNT(*), 2),
    '%'
) AS successpercentage_of_goalrange,

CASE 
   WHEN goal < 1000 THEN '0 - 999'
   WHEN goal BETWEEN 1000 AND 4999 THEN '1000 - 4999'
   WHEN goal BETWEEN 5000 AND 9999 THEN '5000 - 9999'
   WHEN goal BETWEEN 10000 AND 49999 THEN '10000 - 49999'
   WHEN goal >= 50000 THEN '50000 and above'
   ELSE 'unknown'
END AS goal_range

FROM main_table

GROUP BY 
CASE 
   WHEN goal < 1000 THEN '0 - 999'
   WHEN goal BETWEEN 1000 AND 4999 THEN '1000 - 4999'
   WHEN goal BETWEEN 5000 AND 9999 THEN '5000 - 9999'
   WHEN goal BETWEEN 10000 AND 49999 THEN '10000 - 49999'
   WHEN goal >= 50000 THEN '50000 and above'
   ELSE 'unknown'
END;


