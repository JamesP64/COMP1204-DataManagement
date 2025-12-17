SELECT
    dateRep AS dateRecorded,
    cases AS numberOfCases
FROM
    Main
WHERE countryterritoryCode = 'GBR'
ORDER BY strftime('%d/%m/%Y', dateRep);