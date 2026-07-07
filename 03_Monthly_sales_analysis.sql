/* В какие месяцы продажи были максимальными? */

SELECT YEAR(sale_date) AS Year,
       Month(sale_date) AS Month,
       SUM(sale_amount) AS revenue
	FROM public_sales
    GROUP BY Year, Month 
    ORDER BY Year, Month ;
    /* Выводы: Пиковый уровень продаж наблюдался в октябре 2024 года, когда выручка достигла 21,1 млн ₸. Возможно, рост связан
    с сезонным спросом или маркетинговыми активностями. */
    /* С марта по ноябрь 2024 года выручка держалась примерно в диапазоне: 18–21 млн ₸ 
    После резкого роста в начале 2024 года компания стабилизировала продажи и поддерживала устойчивый уровень 
    ежемесячной выручки.
    Январь: 1,45 млн ₸
    В сравнении с февралем:
    17,46 млн ₸ Рост: ≈ в 12 раз
    В конце года наблюдается снижение продаж относительно октябрьского пика,
    что может быть связано с изменением покупательской активности.
    */
    
/* Анализ на изменение выручки по месяцам */

with monthly_sales AS (
    SELECT YEAR(sale_date) AS Year,
       Month(sale_date) AS Month,
       SUM(sale_amount) AS revenue
	FROM public_sales
    GROUP BY Year, Month)

SELECT Month, 
       Year,
       LAG(revenue) OVER(ORDER BY year, month) AS previous_month,
       ROUND((revenue - LAG(revenue) OVER(ORDER BY year, month))/LAG(revenue) OVER(ORDER BY year, month)*100,2)AS '%'
       FROM monthly_sales
       ORDER BY year, month;



/* Выводы: В феврале наблюдается аномально высокий рост относительно января (+1104%), что связано с низкой базой сравнения.
В марте наблюдается заметное увеличение продаж после резкого роста февраля, что говорит о сохранении положительного тренда.
В апреле 2024 наблюдалось снижение выручки на 7.5% после пикового значения марта, что требует анализа причин падения (сезонность, спрос, наличие товара,
маркетинговые активности */

/* Накопительная сумма*/
with monthly_sales AS (
    SELECT YEAR(sale_date) AS Year,
       Month(sale_date) AS Month,
       SUM(sale_amount) AS revenue
	FROM public_sales
    GROUP BY Year, Month)
    
    SELECT Year,
           Month,
           revenue,
           LAG(revenue)OVER(ORDER BY year, month) AS last_month,
           SUM(revenue)OVER(PARTITION BY year ORDER BY month) AS cumm_summ_month
	FROM monthly_sales
    ORDER BY year, month;
