SELECT 
 COUNT(JS_GoodsValue) AS TotalGoodsValue
FROM JobShipment

SELECT
 AVG(JS_GoodsValue) AS AvgGoodsValue,
 SUM(JS_GoodsValue) AS AllGoodsValueSum
FROM JobShipment
GROUP BY JS_GoodsDescription, JS_INCO
HAVING JS_GoodsDescription = 'COSMETICS'
 AND JS_INCO = 'EXW'

SELECT
 MAX(JS_GoodsValue) AS MAXGoodsValue,
 MIN(JS_GoodsValue) AS MINGoodsValue
FROM JobShipment
GROUP BY JS_GoodsDescription, JS_INCO
HAVING JS_GoodsDescription = 'COSMETICS' 
 AND  JS_INCO = 'DAP'




