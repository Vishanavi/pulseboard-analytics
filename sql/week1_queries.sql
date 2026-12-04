
-- QUERY 1: Top 10 countries by average life expectancy

SELECT
    country,
    ROUND(AVG(life_expectancy), 2) AS avg_life_expectancy
FROM life_expectancy_data
WHERE life_expectancy IS NOT NULL
GROUP BY country
ORDER BY avg_life_expectancy DESC
LIMIT 10;

-- QUERY 2: Bottom 10 countries by average life expectancy

SELECT
    country,
    ROUND(AVG(life_expectancy), 2) AS avg_life_expectancy
FROM life_expectancy_data
WHERE life_expectancy IS NOT NULL
GROUP BY country
ORDER BY avg_life_expectancy ASC
LIMIT 10;

-- QUERY 3: Yearly life expectancy trends
-- for India, China and United States

SELECT
    country,
    year,
    ROUND(AVG(life_expectancy), 2) AS avg_life_expectancy
FROM life_expectancy_data
WHERE country IN (
    'India',
    'China',
    'United States of America'
)
AND life_expectancy IS NOT NULL
GROUP BY country, year
ORDER BY country, year ASC;

-- QUERY 4: Developed vs Developing comparison

SELECT
    status,
    ROUND(AVG(life_expectancy), 2) AS avg_life_expectancy,
    COUNT(DISTINCT country) AS total_countries
FROM life_expectancy_data
WHERE life_expectancy IS NOT NULL
GROUP BY status
ORDER BY avg_life_expectancy DESC;

-- QUERY 5: Top 10 countries by average schooling

SELECT
    country,
    ROUND(AVG(schooling), 2) AS avg_schooling
FROM life_expectancy_data
WHERE schooling IS NOT NULL
GROUP BY country
ORDER BY avg_schooling DESC
LIMIT 10;

-- QUERY 6: Bottom 10 countries by average schooling

SELECT
    country,
    ROUND(AVG(schooling), 2) AS avg_schooling
FROM life_expectancy_data
WHERE schooling IS NOT NULL
GROUP BY country
ORDER BY avg_schooling ASC
LIMIT 10;

-- QUERY 7: Top 10 countries by GDP
-- and their average life expectancy

SELECT
    country,
    ROUND(AVG(gdp), 2) AS avg_gdp,
    ROUND(AVG(life_expectancy), 2) AS avg_life_expectancy
FROM life_expectancy_data
WHERE gdp IS NOT NULL
AND life_expectancy IS NOT NULL
GROUP BY country
ORDER BY avg_gdp DESC
LIMIT 10;

-- QUERY 8: Year with the biggest global
-- life expectancy increase

WITH yearly_avg AS (
    SELECT
        year,
        AVG(life_expectancy) AS global_avg
    FROM life_expectancy_data
    WHERE life_expectancy IS NOT NULL
    GROUP BY year
),
yearly_changes AS (
    SELECT
        year,
        global_avg,
        global_avg - LAG(global_avg)
        OVER (ORDER BY year) AS increase
    FROM yearly_avg
)
SELECT
    year,
    ROUND(global_avg, 2) AS avg_life_expectancy,
    ROUND(increase, 2) AS yearly_increase
FROM yearly_changes
WHERE increase IS NOT NULL
ORDER BY yearly_increase DESC
LIMIT 1;

-- QUERY 9: Countries with Hepatitis B
-- immunization coverage below 50%

SELECT
    country,
    ROUND(AVG(hepatitis_b), 2) AS avg_hepatitis_b
FROM life_expectancy_data
WHERE hepatitis_b IS NOT NULL
GROUP BY country
HAVING AVG(hepatitis_b) < 50
ORDER BY avg_hepatitis_b ASC;

-- QUERY 10: High life expectancy with
-- relatively low GDP

SELECT
    country,
    ROUND(AVG(gdp), 2) AS avg_gdp,
    ROUND(AVG(life_expectancy), 2) AS avg_life_expectancy
FROM life_expectancy_data
WHERE gdp IS NOT NULL
AND life_expectancy IS NOT NULL
GROUP BY country
HAVING AVG(gdp) < 5000
AND AVG(life_expectancy) > 70
ORDER BY avg_life_expectancy DESC;
