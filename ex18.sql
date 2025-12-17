SELECT
    CountryName.countriesAndTerritories AS countryName,
    ROUND(SUM(Main.deaths) * 100/ SUM(Main.cases), 2) AS "%deathsOfCountryCases"
FROM
    Main
JOIN
    CountryName ON Main.countryterritoryCode = CountryName.countryterritoryCode
GROUP BY
    CountryName.countriesAndTerritories
ORDER BY "%deathsOfCountryCases" DESC
LIMIT 10;