CREATE TABLE Main (
    dateRep TEXT NOT NULL,
    countryterritoryCode TEXT NOT NULL,
    deaths INTEGER,
    cases INTEGER,
    PRIMARY KEY (dateRep,countryterritoryCode)
);

CREATE TABLE Dates (
    dateRep TEXT NOT NULL,
    day INTEGER,
    month INTEGER,
    year INTEGER,
    PRIMARY KEY (dateRep),
    FOREIGN KEY (dateRep) REFERENCES Main(dateRep)
);

CREATE TABLE CountryName (
    countryterritoryCode TEXT NOT NULL,
    countriesAndTerritories TEXT,
    PRIMARY KEY (countryterritoryCode),
    FOREIGN KEY (countryterritoryCode) REFERENCES Main(countryterritoryCode)
);

CREATE TABLE GeoID (
    countryterritoryCode TEXT NOT NULL,
    geoID TEXT,
    PRIMARY KEY (countryterritoryCode),
    FOREIGN KEY (countryterritoryCode) REFERENCES Main(countryterritoryCode)
);

CREATE TABLE Population (
    countryterritoryCode TEXT NOT NULL,
    popData2020 INTEGER,
    PRIMARY KEY (countryterritoryCode),
    FOREIGN KEY (countryterritoryCode) REFERENCES Main(countryterritoryCode)
);

CREATE TABLE Continent (
    countryterritoryCode TEXT NOT NULL,
    continentEXP TEXT,
    PRIMARY KEY (countryterritoryCode),
    FOREIGN KEY (countryterritoryCode) REFERENCES Main(countryterritoryCode)
);
