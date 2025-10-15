# SQL Join exercise
#

#
# 1: Get the cities with a name starting with ping sorted by their population with the least populated cities first
# SELECT Name FROM city WHERE Name LIKE 'ping%' ORDER BY Population;
#
# 2: Get the cities with a name starting with ran sorted by their population with the most populated cities first
# SELECT Name FROM city WHERE Name LIKE 'ran%' ORDER BY Population DESC;
#
# 3: Count all cities
# SELECT COUNT(*) FROM city LIMIT 10000;
#
# 4: Get the average population of all cities
# SELECT AVG(Population) FROM city LIMIT 10000;
#
# 5: Get the biggest population found in any of the cities
# SELECT MAX(Population) FROM city LIMIT 10000;
#
# 6: Get the smallest population found in any of the cities
# SELECT MIN(Population) FROM city LIMIT 10000;
#
# 7: Sum the population of all cities with a population below 10000
# SELECT SUM(Population) FROM city WHERE Population < '10000' LIMIT 10000;
#
# 8: Count the cities with the countrycodes MOZ and VNM
# SELECT COUNT(CountryCode) FROM city WHERE CountryCode = 'VNM' OR CountryCode = 'MOZ' LIMIT 10000;
#
# 9: Get individual count of cities for the countrycodes MOZ and VNM
# SELECT COUNT(*), CountryCode FROM city WHERE CountryCode = 'VNM' OR CountryCode = 'MOZ' GROUP BY CountryCode;
#
# 10: Get average population of cities in MOZ and VNM
# SELECT AVG(Population), CountryCode FROM city WHERE CountryCode = 'VNM' OR CountryCode = 'MOZ' GROUP BY CountryCode;
#
# 11: Get the countrycodes with more than 200 cities
# SELECT CountryCode, COUNT(*) FROM city GROUP BY CountryCode HAVING COUNT(*) > 200;
#
# 12: Get the countrycodes with more than 200 cities ordered by city count
# SELECT CountryCode, COUNT(*) AS CityCount FROM city GROUP BY CountryCode HAVING CityCount > 200  ORDER BY CityCount;
#
# 13: What language(s) is spoken in the city with a population between 400 and 500 ?
# SELECT countrylanguage.Language
# FROM world.city
# JOIN world.countrylanguage ON city.CountryCode = countrylanguage.CountryCode
# WHERE city.Population BETWEEN 400 AND 500;
#
# 14: What are the name(s) of the cities with a population between 500 and 600 people and the language(s) spoken in them
# SELECT city.Name, countrylanguage.Language
# FROM world.city
# JOIN world.countrylanguage ON city.CountryCode = countrylanguage.CountryCode
# WHERE city.Population BETWEEN 500 AND 600;
#
# 15: What names of the cities are in the same country as the city with a population of 122199 (including the that city itself)
# SELECT Name FROM city WHERE CountryCode IN (SELECT CountryCode FROM city WHERE Population = '122199');
#
# 16: What names of the cities are in the same country as the city with a population of 122199 (excluding the that city itself)
# SELECT Name FROM city WHERE CountryCode IN (SELECT CountryCode FROM city WHERE Population = '122199') AND NOT Population = '122199';
#
# 17: What are the city names in the country where Luanda is capital?
# SELECT Name
# FROM city
# WHERE CountryCode IN (SELECT CountryCode FROM city WHERE Name = 'Luanda');
#
# 18: What are the names of the capital cities in countries in the same region as the city named Yaren
# SELECT city.Name
# FROM city
# JOIN country ON city.CountryCode = country.Code
# WHERE country.Region IN (
# SELECT country.Region FROM country 
# JOIN city ON country.Code = city.CountryCode 
# WHERE city.Name = 'Yaren') AND city.ID = country.Capital;
#
# 19: What unique languages are spoken in the countries in the same region as the city named Riga
# Puh en mardröm
#
# SELECT DISTINCT countrylanguage.Language, country.Name
# FROM countrylanguage
# JOIN country ON countrylanguage.CountryCode = country.Code
# WHERE country.Region IN (
#	SELECT country.Region FROM country
#	JOIN city ON country.Code = city.CountryCode
#	WHERE country.Region IN(
#		SELECT country.Region FROM country 
#		JOIN city ON country.Code = city.CountryCode 
#		WHERE city.Name = 'Riga'
#	)
#);
#
# 20: Get the name of the most populous city
# SELECT Name, Population
# FROM city 
# WHERE Population IN(SELECT Max(Population) FROM city)
# LIMIT 10000;
