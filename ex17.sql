SELECT
    CountryName.countriesAndTerritories AS countryName,
    ROUND(SUM(Main.cases) * 100.0 / Population.popData2020, 2) AS "%CasesOfPopulation",
    ROUND(SUM(Main.deaths) * 100.0 / Population.popData2020, 2) AS "%DeathsOfPopulation"
FROM
    Main
JOIN
    CountryName ON Main.countryterritoryCode = CountryName.countryterritoryCode
JOIN
    main.Population ON Main.countryterritoryCode = Population.countryterritoryCode
GROUP BY
    CountryName.countriesAndTerritories;