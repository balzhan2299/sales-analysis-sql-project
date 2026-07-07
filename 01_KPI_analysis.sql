/* Общяя выручка */

SELECT SUM(sale_amount) AS total_sales
FROM public_sales; 
/* Ответ: общяя сумма продаж за весь период: 227 194 012 тг*/

/* Количество проданных товаров */
SELECT SUM(quantity) AS total_quantity
FROM public_sales;
/* Общее количество проданных товаров всего 16366 единиц*/

/* Общее количество заказов*/
SELECT COUNT(Distinct order_id) AS cnt_orders 
FROM public_sales;
/* Общее количество заказов было всего 1573*/

/*Средний чек*/
SELECT ROUND(avg(order_total),2) AS average_check
FROM(
SELECT order_id, SUM(sale_amount) AS order_total
FROM public_sales
GROUP BY order_id) AS orders;
/* Средний чек составляет 144 433.57 тг*/