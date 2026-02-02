/*Question 1 : Count how many cities are there in each country?*/
use world;
show tables;

select * from city;
select CountryCode, count(Name) from city
group by CountryCode;

/* Question 2 : Display all continents having more than 30 countries.*/
 select Continent, count(Name) from country
 group by Continent having count(Name)>30 ;
 
 /* Question 3 : List regions whose total population exceeds 200 million.*/
 
select Region, Population from country
 where population> 200000000;

/*Question 4 : Find the top 5 continents by average GNP per country.*/
SELECT 
    Continent,
    AVG(GNP) AS Avg_GNP
FROM Country
WHERE GNP IS NOT NULL
GROUP BY Continent
ORDER BY Avg_GNP DESC
LIMIT 5;

select * from country;
/*Question 5 : Find the total number of official languages spoken in each continent.*/

select Continent, count(Language)
 from country as a left join countrylanguage as b on a.code = b. CountryCode 
 group by Continent;
 
 /*Question 6 : Find the maximum and minimum GNP for each continent.*/
 
 select continent, max(GNP), min(GNP)
 from country
 group by continent;
 
 /*Question 7 : Find the country with the highest average city population*/
 
 SELECT 
    c.Name AS Country,
    AVG(ci.Population) AS AvgCityPopulation
FROM Country c JOIN City ci  ON c.Code = ci.CountryCode
GROUP BY c.Name
ORDER BY AvgCityPopulation DESC
LIMIT 1;

/* Question 8 : List continents where the average city population is greater than 200,000.*/


SELECT 
    co.Continent,
    AVG(ci.Population) AS AvgCityPopulation
FROM City ci
JOIN Country co
    ON ci.CountryCode = co.Code
GROUP BY co.Continent
HAVING AVG(ci.Population) > 200000;

/* Question 9 : Find the total population and average life expectancy for each continent, ordered by average life
expectancy descending.*/

SELECT 
    Continent,
    SUM(Population) AS TotalPopulation,
    AVG(LifeExpectancy) AS AvgLifeExpectancy
FROM Country
WHERE LifeExpectancy IS NOT NULL
GROUP BY Continent
ORDER BY AvgLifeExpectancy DESC;

/*Question 10 : Find the top 3 continents with the highest average life expectancy, but only include those where
the total population is over 200 million.*/

SELECT 
    Continent,
    SUM(Population) AS TotalPopulation,
    AVG(LifeExpectancy) AS AvgLifeExpectancy
FROM Country
WHERE LifeExpectancy IS NOT NULL
GROUP BY Continent
HAVING SUM(Population) > 200000000
ORDER BY AvgLifeExpectancy DESC
LIMIT 3;

