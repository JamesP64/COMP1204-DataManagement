SELECT
    CountryName.countriesAndTerritories,
    dateRep AS dateRecorded,
    cases AS numberOfCases,
    deaths AS numberOfDeaths
FROM
    Main
JOIN
    CountryName ON Main.countryterritoryCode = CountryName.countryterritoryCode
ORDER BY Main.countryterritoryCode, strftime('%d/%m/%Y', dateRep);