SELECT
    Main.dateRep AS date,
    SUM(cases) OVER (ORDER BY year, month, day) as cumulativeUKCases,
    SUM(deaths) OVER (ORDER BY year, month, day) as cumulativeUKDeaths
FROM Main
JOIN Dates ON Main.dateRep = Dates.dateRep
WHERE countryterritoryCode = 'GBR'
ORDER BY year, month, day;





