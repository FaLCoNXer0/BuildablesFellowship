SELECT TOP 500
JS_TotalPackageCount AS Packages,
JS_ShippedOnBoardDate AS OnBoardDate,  
JH_SystemCreateUser AS UserInitial, 
AH_InvoiceTerm AS Terms, 
AH_JobNumber AS JobID,
AVG(AH_InvoiceAmount) AS AvgAmount,
SUM(AH_OSTotal) AS TotalOSCost
FROM JobShipment
LEFT JOIN JobHeader ON JH_ParentID = JS_PK
LEFT JOIN AccTransactionHeader ON JH_PK = AH_JH
INNER JOIN AccTransactionLines ON JH_PK = AL_JH
WHERE 
JS_INCO IN ('FCA', 'FAS', 'FOB')
AND AH_InvoiceAmount < 500
AND JS_ShippedOnBoardDate IS NOT NULL 
AND JS_TotalPackageCount != '0'
GROUP BY
JS_PackingOrder, JS_TotalPackageCount, JS_AdditionalTerms, JS_ShippedOnBoardDate, JH_SystemCreateUser, AH_InvoiceTerm, AH_JobNumber, AH_Ledger
HAVING 
AH_Ledger = 'AR'