SELECT * FROM JobConsol

SELECT JK_ConsolMode FROM JobConsol

SELECT JK_UniqueConsignRef FROM JobConsol
WHERE JK_TransportMode = 'AIR' OR JK_TransportMode = 'SEA'

SELECT JK_UniqueConsignRef, JK_AWBServiceLevel, JK_TransportMode, JK_ConsolMode, JK_AutoVersion, JK_ConsolCutOffDate    FROM JobConsol
WHERE JK_TransportMode != 'ROA' AND JK_AutoVersion > '16'
ORDER BY JK_ConsolCutOffDate
