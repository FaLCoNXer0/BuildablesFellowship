SELECT DISTINCT

JS_GoodsValue AS GoodsValue, 
JS_ReleaseType AS Type, 
JS_PackingMode AS Mode, 
JH_IsActive AS CheckActive, 
JH_Status AS Status, 
AL_Desc AS Description, 
AL_LineAmount AS Amount,
JN_AutoVersion AS Version

FROM JobShipment
LEFT JOIN JobHeader ON JH_ParentID = JS_PK
RIGHT JOIN JobConShipLink ON JN_JS = JS_PK
INNER JOIN AccTransactionLines ON JH_PK = AL_JH




