/* Топ 10 товаров по выручке */
SELECT * FROM public_items;

SELECT pi.item_name, SUM(ps.sale_amount) AS revenue 
FROM public_items pi 
JOIN public_sales ps
ON pi.item_id = ps. item_id 
GROUP BY pi.item_name
ORDER BY revenue DESC 
LIMIT 10;
/* Итого топ 10 товаров: 
  Планшет - 21 874 620.53 тг
  Джинсы -  19 500 094.54 тг
  Обувь -   18 052 299.93 тг
  Фотоаппарат - 17 682 567.52 тг
  Куртка - 14 314 813.22 тг
  Пылесос - 14 040 347.50 тг
  Кровать - 13 486 346.51 тг
  Стиральная машина - 13 484 021.44 тг
  Морозильник - 13 449 322.53 тг
  Формочки - 13 171 998.38 тг
*/

/* Топ 10 товаров по выручке, также количество продаж и доля от общей выручки */

SELECT pi.item_name, 
SUM(ps.sale_amount) AS revenue,
SUM(ps.quantity) AS total_amount,
ROUND(SUM(ps.sale_amount)/(
SELECT SUM(sale_amount) FROM public_sales) * 100,2) AS '%'
FROM public_items pi 
JOIN public_sales ps
ON pi.item_id = ps. item_id 
GROUP BY pi.item_name
ORDER BY revenue DESC 
LIMIT 10;