INSERT OR IGNORE INTO Main (dateRep, countryterritoryCode, deaths, cases)
SELECT dateRep, countryterritoryCode, deaths, cases
FROM dataset;

INSERT OR IGNORE INTO Dates (dateRep, day, month, year)
SELECT dateRep, day, month, year
FROM dataset;

INSERT OR IGNORE INTO CountryName (countryterritoryCode, countriesAndTerritories)
SELECT countryterritoryCode, countriesAndTerritories
FROM dataset;

INSERT OR IGNORE INTO GeoID (countryterritoryCode, geoID)
SELECT countryterritoryCode, geoID
FROM dataset;

INSERT OR IGNORE INTO Population (countryterritoryCode, popData2020)
SELECT countryterritoryCode, popData2020
FROM dataset;

INSERT OR IGNORE INTO Continent (countryterritoryCode, continentEXP)
SELECT countryterritoryCode, continentEXP
FROM dataset;